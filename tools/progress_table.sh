#!/usr/bin/env bash
set -uo pipefail

PROJECT_ROOT="${PROJECT_ROOT:-/home/ekoupp02/PhD/SMT_vs_ASP}"
cd "$PROJECT_ROOT" || exit 1

date
echo

echo "=== QUEUE ==="
squeue -u "$USER" -h -o "%F|%j|%t|%M|%C|%m|%R" 2>/dev/null \
  | awk -F'|' '
      $2 ~ /reach|petri|h10-smt|rpn-status|crossval|ground/ {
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
    ("h13 ASP Causal", "OUTPUT_compare_h13", "ASP", "Causal"),
    ("h13 ASP NonCausal", "OUTPUT_compare_h13", "ASP", "NonCausal"),
    ("h16 ASP Forward", "OUTPUT_compare_h16", "ASP", "Forward"),
    ("h16 ASP Causal", "OUTPUT_compare_h16", "ASP", "Causal"),
    ("h16 ASP NonCausal", "OUTPUT_compare_h16", "ASP", "NonCausal"),
    ("h19 ASP Forward", "OUTPUT_compare_h19", "ASP", "Forward"),
    ("h19 ASP Causal", "OUTPUT_compare_h19", "ASP", "Causal"),
    ("h19 ASP NonCausal", "OUTPUT_compare_h19", "ASP", "NonCausal"),
]

print("RUN                              ROWS      %     SAT   UNSAT  TIMEOUT  UNKNOWN   FAILED   CSV  LAST UPDATE")
print("-" * 118)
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
    c = Counter((r.get("Status") or r.get("status") or "").strip().upper() for r in rows)
    total = 48000
    pct = 100.0 * len(rows) / total
    last_s = "-" if last is None else time.strftime("%m-%d %H:%M", time.localtime(last))
    print(
        f"{label:<25} {len(rows):5d}/{total:<5d} {pct:6.1f}% "
        f"{c.get('SAT',0):7d} {c.get('UNSAT',0):7d} {c.get('TIMEOUT',0):8d} "
        f"{c.get('UNKNOWN',0):8d} {c.get('FAILED',0):8d} {len(csvs):5d}  {last_s}"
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
