#!/usr/bin/env bash
set -uo pipefail

PROJECT_ROOT="${PROJECT_ROOT:-/home/ekoupp02/PhD/SMT_vs_ASP}"
cd "$PROJECT_ROOT" || exit 1

date
echo

echo "=== QUEUE ==="
# The job-name filter previously listed names individually and omitted
# "rpn-compare", so the table reported "no relevant jobs" while a hundred solving
# tasks were running - which made a working campaign look stalled.  Matching "rpn"
# covers rpn-compare, rpn-smtcfg, rpn-status, rpn-hpop, rpn-stale and rpn-feas at
# once, so a new job type cannot silently vanish from this view again.
squeue -u "$USER" -h -o "%F|%j|%t|%M|%C|%m|%R" 2>/dev/null \
  | awk -F'|' '
      # Match on the pieces every job name in this project contains rather than
      # listing names: the h13-asp-nc-fix / h10-smt-nc-fix / regen-h13-nc family
      # was invisible here for two days because the filter named "h10-smt" only.
      $2 ~ /reach|petri|rpn|asp|smt|crossval|ground|regen|delta|xval/ {
        key=$1 "|" $2 "|" $3 "|" $5 "|" $6 "|" $7
        count[key]++
        latest[key]=$4
      }
      END {
        if (length(count) == 0) {
          print "no relevant jobs"
          exit
        }
        for (k in count) {
          split(k, a, "|")
          printf "%-10s %-24s %-2s cpus=%-3s mem=%-8s count=%3d latest=%10s reason=%s\n",
                 a[1], a[2], a[3], a[4], a[5], count[k], latest[k], a[6]
        }
      }' \
  | sort

echo
echo "=== RESULT CSVs ==="
python3 - <<'PY'
from pathlib import Path
import csv
import time
from collections import Counter

configs = [
    ("h10 ASP Forward", "OUTPUT_compare_h10_forward", "ASP", "Forward"),
    ("h10 SMT Forward", "OUTPUT_compare_h10_forward", "SMT", "Forward"),
    ("h10 ASP Causal", "OUTPUT_compare_h10", "ASP", "Causal"),
    ("h10 SMT Causal", "OUTPUT_compare_h10", "SMT", "Causal"),
    ("h10 ASP NonCausal", "OUTPUT_compare_h10", "ASP", "NonCausal"),
    ("h10 SMT NonCausal", "OUTPUT_compare_h10", "SMT", "NonCausal"),
    ("h13 ASP Forward", "OUTPUT_compare_h13", "ASP", "Forward"),
    ("h13 SMT Forward", "OUTPUT_compare_h13", "SMT", "Forward"),
    ("h13 ASP Causal", "OUTPUT_compare_h13", "ASP", "Causal"),
    ("h13 SMT Causal", "OUTPUT_compare_h13", "SMT", "Causal"),
    ("h13 ASP NonCausal", "OUTPUT_compare_h13", "ASP", "NonCausal"),
    ("h13 SMT NonCausal", "OUTPUT_compare_h13", "SMT", "NonCausal"),
    ("h16 ASP Forward", "OUTPUT_compare_h16", "ASP", "Forward"),
    ("h16 SMT Forward", "OUTPUT_compare_h16", "SMT", "Forward"),
    ("h16 ASP Causal", "OUTPUT_compare_h16", "ASP", "Causal"),
    ("h16 SMT Causal", "OUTPUT_compare_h16", "SMT", "Causal"),
    ("h16 ASP NonCausal", "OUTPUT_compare_h16", "ASP", "NonCausal"),
    ("h16 SMT NonCausal", "OUTPUT_compare_h16", "SMT", "NonCausal"),
    ("h19 ASP Forward", "OUTPUT_compare_h19", "ASP", "Forward"),
    ("h19 ASP Causal", "OUTPUT_compare_h19", "ASP", "Causal"),
    ("h19 ASP NonCausal", "OUTPUT_compare_h19", "ASP", "NonCausal"),
]

# A cell with no directory at all is not an error - the SMT rows at h13/h16 only
# exist once those runs are submitted - so rows with zero CSVs print as "-" rather
# than 0.0%, to keep "not started" visually distinct from "started and empty".

print("RUN                              ROWS      %     SAT   UNSAT  TIMEOUT  UNKNOWN   FAILED   CSV  CELLS  LAST UPDATE")
print("-" * 126)
for label, root, solver, mode in configs:
    base = Path(root) / solver
    rows = []
    csvs = []
    last = None
    if base.exists():
        for f in base.rglob("*_performance_detailed.csv"):
            if mode not in f.parts:
                continue
            csvs.append(f)
            try:
                mt = f.stat().st_mtime
                last = mt if last is None else max(last, mt)
            except OSError:
                pass
    for f in csvs:
        try:
            with f.open(newline="", errors="ignore") as fh:
                rows.extend(csv.DictReader(fh))
        except Exception:
            pass
    # DISTINCT cells, not file count.  Two naming conventions coexisted
    # (<cell>_hN_performance_detailed.csv and <cell>_performance_detailed.csv), so
    # counting files reported h19 ASP Causal at 798/960 when it held 601 real cells
    # and 197 duplicates - progress inflated by duplication.  Stripping the horizon
    # tag before counting makes that impossible to miss again.
    import re as _re
    cells = {_re.sub(r"_h\d+_performance", "_performance", str(f)) for f in csvs}
    c = Counter((r.get("Status") or r.get("status") or "").strip().upper() for r in rows)
    total = 48000
    if not csvs:
        print(f"{label:<25} {'not started':>11}")
        continue
    pct = 100.0 * len(rows) / total
    last_s = "-" if last is None else time.strftime("%m-%d %H:%M", time.localtime(last))
    flag = "" if len(cells) == len(csvs) else " DUP!"
    print(
        f"{label:<25} {len(rows):5d}/{total:<5d} {pct:6.1f}% "
        f"{c.get('SAT',0):7d} {c.get('UNSAT',0):7d} {c.get('TIMEOUT',0):8d} "
        f"{c.get('UNKNOWN',0):8d} {c.get('FAILED',0):8d} {len(csvs):5d} {len(cells):6d}{flag}  {last_s}"
    )
PY

echo
echo "=== REACHABILITY FILES ==="
python3 - <<'PY'
from pathlib import Path
import os
import re
import time

base = Path("benchmarks/places_to_stop")
now = time.time()
total = 48000
stats = {
    (h, mode): {"n": 0, "r10": 0, "r60": 0, "last": None}
    for h in [10, 13, 16, 19]
    for mode in ["forward", "causal", "nonCausal"]
}
pat = re.compile(r"^reachability_(forward|causal|nonCausal)(?:_h(13|16|19))?_randomPN_.*\.lp$")
wrong_h10_pat = re.compile(r"^reachability_(forward|causal|nonCausal)_h10_randomPN_.*\.lp$")
wrong_h10 = 0

if base.exists():
    for root, _, files in os.walk(base):
        for name in files:
            if wrong_h10_pat.match(name):
                wrong_h10 += 1
                continue
            m = pat.match(name)
            if not m:
                continue
            mode = m.group(1)
            h = int(m.group(2) or 10)
            path = Path(root) / name
            try:
                mt = path.stat().st_mtime
            except OSError:
                continue
            s = stats[(h, mode)]
            s["n"] += 1
            age = now - mt
            if age <= 600:
                s["r10"] += 1
            if age <= 3600:
                s["r60"] += 1
            s["last"] = mt if s["last"] is None else max(s["last"], mt)

print("RUN                         FILES       %  MISSING   REC10   REC60  LAST UPDATE")
print("-" * 84)
hidden_complete = []
show_complete = os.environ.get("SHOW_COMPLETE_REACH", "0") == "1"
for h in [10, 13, 16, 19]:
    for mode in ["forward", "causal", "nonCausal"]:
        s = stats[(h, mode)]
        if not show_complete and s["n"] >= total:
            hidden_complete.append(f"h{h} {mode}")
            continue
        pct = 100.0 * s["n"] / total
        last = "-" if s["last"] is None else time.strftime("%m-%d %H:%M", time.localtime(s["last"]))
        print(
            f"h{h:<2} {mode:<10} {s['n']:6d}/{total:<6d} {pct:5.1f}% "
            f"{total - s['n']:8d} {s['r10']:7d} {s['r60']:7d}  {last}"
        )
if hidden_complete:
    print()
    print("Complete reachability rows hidden:", ", ".join(hidden_complete))
    print("Set SHOW_COMPLETE_REACH=1 to show them again.")
if wrong_h10:
    print()
    print(f"WARNING: {wrong_h10} h10 reachability files have an _h10_ suffix and are not counted.")
    print("         h10 experiments expect reachability_<mode>_randomPN_N.lp, without _h10_.")
PY

echo
echo "=== SMT CONFIG MATRIX ==="
python3 - <<'PY'
import csv, glob, os, re, statistics, time
from collections import defaultdict, Counter

# Reruns land in results/smtconfig_r2 etc, so glob the family rather than one path -
# otherwise a rerun looks like no progress at all.
files = []
for d in sorted(glob.glob(os.environ.get("SMTCFG_DIR", "results/smtconfig*"))):
    files += glob.glob(os.path.join(d, "*.csv"))
files = sorted(files)
d = os.environ.get("SMTCFG_DIR", "results/smtconfig*")
rows = []
for f in files:
    try:
        with open(f, newline="", errors="ignore") as fh:
            rows.extend(csv.DictReader(fh))
    except OSError:
        pass

if not rows:
    print(f"no rows yet in {d} ({len(files)} shard files)")
else:
    by = defaultdict(list)
    for r in rows:
        by[(r.get("config") or "?", r.get("mode") or "?")].append(r)

    print(f"{'CONFIG':<16}{'MODE':<11}{'ROWS':>7}{'SAT':>7}{'UNSAT':>7}"
          f"{'TMO':>6}{'UNK':>6}{'ERR':>6}{'MEDIAN s':>10}")
    print("-" * 76)
    for key in sorted(by):
        rs = by[key]
        st = Counter((r.get("status") or "?").strip().lower() for r in rs)
        secs = []
        for r in rs:
            if (r.get("status") or "").strip().lower() in ("sat", "unsat"):
                try:
                    secs.append(float(r.get("seconds") or 0))
                except ValueError:
                    pass
        med = f"{statistics.median(secs):.2f}" if secs else "-"
        other = sum(v for k, v in st.items()
                    if k not in ("sat", "unsat", "timeout", "unknown"))
        print(f"{key[0]:<16}{key[1]:<11}{len(rs):>7}{st['sat']:>7}{st['unsat']:>7}"
              f"{st['timeout']:>6}{st['unknown']:>6}{other:>6}{med:>10}")

    newest = max((os.path.getmtime(f) for f in files), default=0)
    print(f"\n{len(rows)} rows in {len(files)} shards   "
          f"last write {time.strftime('%m-%d %H:%M', time.localtime(newest))}")

    # z3 and cvc5 read the SAME .smt2, so a differing verdict is not a performance
    # result - it is a bug in one of them or in the encoding.  Checking it here means
    # it surfaces on every refresh instead of being noticed weeks later.
    seen = defaultdict(dict)
    for r in rows:
        st = (r.get("status") or "").strip().lower()
        if st in ("sat", "unsat"):
            k = (r.get("mode"), r.get("horizon"), r.get("places"), r.get("rules"),
                 r.get("bondtype"), r.get("token_types"), r.get("name"))
            seen[k][r.get("config")] = st
    bad = [k for k, v in seen.items() if len(set(v.values())) > 1]
    if bad:
        print(f"\n*** {len(bad)} INSTANCES WITH DISAGREEING VERDICTS ***")
        for k in bad[:5]:
            print(f"    {k[0]} {k[2]}p {k[4]} tt={k[5]} {k[6]}  ->  {seen[k]}")
    else:
        print("verdict agreement across configs: OK")
PY

echo
echo "=== CROSSVALIDATION ==="
python3 - <<'PY'
import csv, glob, os, time
from collections import Counter
found = False
for d in sorted(glob.glob("results/crossval*"), key=os.path.getmtime, reverse=True)[:2]:
    # Per-instance checker CSVs appear long before the shard files, so read those:
    # waiting for shards makes a working run look dead for the first hour.
    files = glob.glob(os.path.join(d, "work_*", "checker_*.csv"))
    shards = glob.glob(os.path.join(d, "crossval_shard_*.csv"))
    if not files and not shards:
        continue
    found = True
    c = Counter()
    for f in files:
        try:
            with open(f, newline="", errors="ignore") as fh:
                for r in csv.DictReader(fh):
                    c[(r.get("outcome") or "?")] += 1
        except OSError:
            pass
    n = sum(c.values())
    newest = max((os.path.getmtime(f) for f in files + shards), default=0)
    print(f"{d}: {n} instances checked, {len(shards)} shard files, "
          f"last write {time.strftime('%m-%d %H:%M', time.localtime(newest))}")
    for k, v in c.most_common(6):
        # TIMEOUT on either side is a budget outcome, not an encoding disagreement -
        # the checker labels it *_MISMATCH, which reads like a bug and is not one.
        print(f"     {k:<45} {v}")
if not found:
    print("no crossvalidation results yet")
PY

echo
echo "=== GROUNDING CENSUS ==="
python3 - <<'PY'
import csv, glob, os, time
tot = 0
for H in (10, 13, 16, 19):
    files = glob.glob(f"results/grounding/h{H}/*.csv")
    n = 0
    for f in files:
        try:
            with open(f, newline="", errors="ignore") as fh:
                n += sum(1 for _ in fh) - 1
        except OSError:
            pass
    n = max(0, n)
    tot += n
    newest = max((os.path.getmtime(f) for f in files), default=0)
    last = time.strftime("%m-%d %H:%M", time.localtime(newest)) if newest else "-"
    print(f"  h{H:<3} {n:>7} rows in {len(files):>3} shards   last {last}")
print(f"  total {tot}")
PY

echo
echo "=== CLASP CONFIGURATIONS ==="
python3 - <<'PY'
import csv, glob, statistics
from collections import defaultdict
by = defaultdict(list)
for f in glob.glob("OUTPUT_claspcfg_h10/**/*_performance_detailed.csv", recursive=True):
    # OUTPUT_claspcfg_h10 / ASP / <config> / places_to_stop / ...
    # so the config is index 2, not 3 - index 3 is literally "places_to_stop",
    # which is why every row collapsed into one bogus config of that name.
    parts = f.split("/")
    cfg = parts[2] if len(parts) > 2 else "?"
    try:
        with open(f, newline="", errors="ignore") as fh:
            for r in csv.DictReader(fh):
                if (r.get("Status") or "").strip() == "SAT":
                    try:
                        by[cfg].append(float(r.get("TotalTime(s)") or 0))
                    except ValueError:
                        pass
    except OSError:
        pass
if not by:
    print("  no rows yet")
else:
    # Grounding is identical across clasp configurations - only the search differs.
    # So if these medians are flat, that is positive evidence the ASP side is
    # grounding-bound rather than search-bound.
    print(f"  {'CONFIG':<12}{'SAT ROWS':>10}{'MEDIAN s':>11}{'MEAN s':>10}")
    for cfg in sorted(by):
        v = by[cfg]
        print(f"  {cfg:<12}{len(v):>10}{statistics.median(v):>11.3f}{statistics.mean(v):>10.3f}")
PY

echo
echo "=== HOUSEKEEPING ==="
python3 - <<'PY'
import os, subprocess
def sh(c):
    try:
        return subprocess.check_output(c, shell=True, text=True,
                                       stderr=subprocess.DEVNULL).strip()
    except Exception:
        return "?"
# temp/ is where run_smt writes each .smt2.  A killed job never reaches its cleanup,
# so orphans accumulate: 123 GB of them filled the volume on 2026-08-19 and silently
# broke the crossvalidation with ENOSPC.  Watch it rather than rediscover it.
# Commands live in variables because Python 3.9 forbids backslashes inside f-strings.
c_temp   = "du -sh temp 2>/dev/null | cut -f1"
c_orph   = 'find temp -name "*.smt2" -mmin +240 2>/dev/null | wc -l'
c_logsz  = "du -sh logs 2>/dev/null | cut -f1"
c_logn   = "ls logs 2>/dev/null | wc -l"
c_res    = "du -sh results 2>/dev/null | cut -f1"
c_home   = "df -h ~ | awk 'NR==2{print $4}'"
c_bee    = "df -h /mnt/beegfs | awk 'NR==2{print $4}'"
print("  temp/            %s   orphans>4h: %s" % (sh(c_temp), sh(c_orph)))
print("  logs/            %s   files: %s" % (sh(c_logsz), sh(c_logn)))
print("  results/         %s" % sh(c_res))
print("  $HOME free       %s" % sh(c_home))
print("  beegfs free      %s" % sh(c_bee))
PY

echo
echo "=== ACTIVE REPAIR JOB OUTPUTS ==="
python3 - <<'PY'
from pathlib import Path
import csv
import glob
import os
import re
import subprocess
import time
from collections import Counter

def active_jobs():
    try:
        out = subprocess.check_output(
            ["squeue", "-u", os.environ.get("USER", ""), "-h", "-o", "%i|%F|%j"],
            text=True,
            stderr=subprocess.DEVNULL,
        )
    except Exception:
        return []
    jobs = []
    for line in out.splitlines():
        if not line.strip() or "|" not in line:
            continue
        job, array_root, name = line.split("|", 2)
        root_job = array_root.strip() or re.split(r"[_\[]", job.strip(), 1)[0]
        if not root_job or root_job == "N/A":
            root_job = re.split(r"[_\[]", job.strip(), 1)[0]
        name_l = name.lower()
        if "reach" in name_l or "repair" in name_l:
            jobs.append((root_job, name.strip()))
    seen = set()
    uniq = []
    for job, name in jobs:
        if job not in seen:
            seen.add(job)
            uniq.append((job, name))
    return uniq

def parse_log_identity(job):
    fields = {}
    for path in glob.glob(f"logs/*{job}*.out"):
        try:
            text = Path(path).read_text(errors="ignore")
        except OSError:
            continue
        for key in [
            "OUT_DIR",
            "TARGETS_FILE",
            "HORIZON",
            "REACHABILITY_REPAIR_METHOD",
            "STEPWISE_RETRIES",
            "REACHABILITY_STEP_TIMEOUT",
            "FULL_HORIZON_FALLBACK",
        ]:
            for m in re.finditer(rf"^{key}=(.*)$", text, re.M):
                fields[key] = m.group(1).strip()
    return fields

def count_targets(path):
    if not path:
        return 0
    p = Path(path)
    if not p.exists():
        return 0
    try:
        return sum(1 for line in p.open(errors="ignore") if line.strip() and not line.startswith("#"))
    except OSError:
        return 0

def read_tasks(out_dir):
    p = Path(out_dir)
    rows = []
    latest = None
    if not p.exists():
        return rows, latest
    for f in sorted(p.glob("task_*.csv")):
        try:
            mt = f.stat().st_mtime
            latest = mt if latest is None else max(latest, mt)
            with f.open(newline="", errors="ignore") as fh:
                rows.extend(csv.DictReader(fh))
        except Exception:
            pass
    return rows, latest

jobs = active_jobs()
items = []
for job, name in jobs:
    ident = parse_log_identity(job)
    out_dir = ident.get("OUT_DIR", "")
    if not out_dir:
        continue
    rows, latest = read_tasks(out_dir)
    targets = count_targets(ident.get("TARGETS_FILE", ""))
    c = Counter(r.get("status", "") for r in rows)
    success_existing = 0
    success_missing = 0
    for r in rows:
        if r.get("status") != "success":
            continue
        out_file = r.get("out_file", "")
        if out_file and Path(out_file).exists():
            success_existing += 1
        else:
            success_missing += 1
    failed = sum(n for status, n in c.items() if status not in {"success", "exists"})
    items.append((job, name, ident, targets, rows, c, success_existing, success_missing, failed, latest))

if not items:
    print("no active reach/repair jobs with OUT_DIR in logs")
else:
    print("JOB        NAME              H   TARGETS  DONE  SUCCESS  EXISTED  FAILED  BAD_SUCCESS  LAST TASK UPDATE")
    print("-" * 112)
    for job, name, ident, targets, rows, c, success_existing, success_missing, failed, latest in sorted(items):
        h = ident.get("HORIZON", "?")
        last = "-" if latest is None else time.strftime("%m-%d %H:%M", time.localtime(latest))
        print(
            f"{job:<10} {name:<17} h{h:<2} {targets:8d} {len(rows):5d} "
            f"{success_existing:8d} {c.get('exists', 0):8d} {failed:7d} "
            f"{success_missing:11d}  {last}"
        )
        print(f"           OUT_DIR={ident.get('OUT_DIR', '-')}")
        print(f"           TARGETS={ident.get('TARGETS_FILE', '-')}")
        details = {
            "method": ident.get("REACHABILITY_REPAIR_METHOD", ""),
            "retries": ident.get("STEPWISE_RETRIES", ""),
            "step_timeout": ident.get("REACHABILITY_STEP_TIMEOUT", ""),
            "fallback": ident.get("FULL_HORIZON_FALLBACK", ""),
        }
        details = " ".join(f"{k}={v}" for k, v in details.items() if v)
        if details:
            print(f"           {details}")
        if c:
            print(f"           status={dict(c)}")
PY

echo
echo "=== RECENT REACHABILITY WRITES BY RUN ==="
python3 - <<'PY'
from pathlib import Path
import os
import re
import time

base = Path("benchmarks/places_to_stop")
now = time.time()
pat = re.compile(r"^reachability_(forward|causal|nonCausal)(?:_h(13|16|19))?_randomPN_.*\.lp$")

stats = {
    (h, mode): {"n": 0, "r30": 0, "r60": 0, "last": None, "path": ""}
    for h in [10, 13, 16, 19]
    for mode in ["forward", "causal", "nonCausal"]
}

if base.exists():
    for root, _, files in os.walk(base):
        for name in files:
            m = pat.match(name)
            if not m:
                continue
            mode = m.group(1)
            h = int(m.group(2) or 10)
            path = Path(root) / name
            try:
                mt = path.stat().st_mtime
            except OSError:
                continue
            s = stats[(h, mode)]
            s["n"] += 1
            if now - mt <= 1800:
                s["r30"] += 1
            if now - mt <= 3600:
                s["r60"] += 1
            if s["last"] is None or mt > s["last"]:
                s["last"] = mt
                s["path"] = str(path)

print("RUN                  REC30  REC60  LAST         LATEST FILE")
print("-" * 110)
for h in [10, 13, 16, 19]:
    for mode in ["forward", "causal", "nonCausal"]:
        s = stats[(h, mode)]
        if os.environ.get("SHOW_COMPLETE_REACH", "0") != "1" and s["n"] >= 48000:
            continue
        last = "-" if s["last"] is None else time.strftime("%m-%d %H:%M", time.localtime(s["last"]))
        path = "-" if not s["path"] else s["path"]
        print(f"h{h:<2} {mode:<10} {s['r30']:6d} {s['r60']:6d}  {last:<12} {path}")
PY

echo
echo "=== RECENT RESULT CSV WRITES ==="
find OUTPUT_compare_h10 OUTPUT_compare_h10_forward OUTPUT_compare_h13 OUTPUT_compare_h16 OUTPUT_compare_h19 \
  -type f -name "*_performance_detailed.csv" -mmin -60 \
  -printf "%TH:%TM %s %p\n" 2>/dev/null | sort | tail -12
