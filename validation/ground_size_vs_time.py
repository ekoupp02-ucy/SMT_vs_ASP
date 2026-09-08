#!/usr/bin/env python3
"""Ground-program size and grounding time, measured the way the campaign grounds.

Why this exists rather than results/grounding (the census):

  * The census grounds with --text, which writes the whole program in
    human-readable form.  Dividing its GroundTime by the campaign's TotalTime
    gives 247% - it claims grounding alone took longer than the campaign took to
    ground AND solve.  It is not measuring the same operation.
  * Its out-of-causal rows straddle the 2026-08-23 16:41 encoding swap.
  * Its rule ratio (out-of-causal / causal) is 6.69.  Measured here, with the
    campaign's own invocation, the same ratio is 1.48 median / 3.67 mean.  The
    census figure is wrong by a factor of four and should not be cited.

How this measures instead:

  `clingo --mode=gringo` emits the ground program to stdout in aspif and prints NO
  stats block at all - an earlier version of this script parsed for "Rules :" and
  silently discarded all 200 instances because clingo never writes it.  So the
  output itself is the measurement: in aspif one statement is one line and rule
  statements begin with "1 ", giving rule count directly, and the byte count gives
  program size.  Output goes to a temp file and is streamed, so a multi-gigabyte
  ground program never sits in memory.

Rows are appended as they are produced and completed work is skipped on restart,
so a task killed by the wall clock leaves usable output and can be resubmitted.

Usage
-----
  # sample, quick
  python validation/ground_size_vs_time.py --sample 200 --out results/probe.csv

  # every campaign instance, sharded over a SLURM array
  python validation/ground_size_vs_time.py --all --horizon 10 \
      --task-id $SLURM_ARRAY_TASK_ID --num-tasks 20 \
      --out results/ground_h10_$SLURM_ARRAY_TASK_ID.csv

  # summarise whatever has been written so far
  python validation/ground_size_vs_time.py --summarise 'results/ground_h10_*.csv'
"""
from __future__ import annotations

import argparse
import csv
import glob
import os
import random
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
import time
from collections import defaultdict
from pathlib import Path

# mode -> (encoding file, the tag used in reachability filenames)
MODES = {"Forward": ("forwardCycles.lp", "forward"),
         "Causal": ("causalCycles.lp", "causal"),
         "NonCausal": ("nonCausalCycles.lp", "nonCausal")}

FIELDS = ["horizon", "mode", "places", "rules_set", "bondtype", "token_types",
          "name", "ground_rules", "ground_statements", "ground_bytes",
          "ground_seconds", "campaign_seconds", "status"]


def ground(clingo, model: Path, enc: Path, reach: Path, timeout: int):
    """Returns (rules, statements, bytes, seconds, status)."""
    cmd = [clingo, "--mode=gringo", str(model), str(enc), str(reach)]
    tmp = tempfile.NamedTemporaryFile(mode="wb", delete=False,
                                      dir=os.environ.get("TMPDIR") or None,
                                      suffix=".aspif")
    try:
        t0 = time.perf_counter()
        try:
            p = subprocess.run(cmd, stdout=tmp, stderr=subprocess.PIPE, timeout=timeout)
        except subprocess.TimeoutExpired:
            return None, None, None, float(timeout), "TIMEOUT"
        dt = time.perf_counter() - t0
        tmp.flush(); tmp.close()
        nbytes = os.path.getsize(tmp.name)
        if nbytes == 0:
            err = (p.stderr or b"").decode("utf-8", "ignore").strip()[-100:]
            return None, None, None, dt, f"EMPTY rc={p.returncode} {err}"
        rules = stmts = 0
        with open(tmp.name, "rb") as fh:
            for line in fh:
                if not line.strip():
                    continue
                stmts += 1
                if line.startswith(b"1 "):
                    rules += 1
        return rules, stmts, nbytes, dt, "OK"
    finally:
        try:
            os.unlink(tmp.name)
        except OSError:
            pass


CELL = re.compile(r"/(ASP|SMT)/.*/(Forward|Causal|NonCausal)/(\d+)/(r[\w_]+)/"
                  r"(bonds|no_bonds)/token_types_(\d+)_")


def campaign_times(horizon):
    """Campaign TotalTime keyed per instance, so ground size can be correlated
    against the runtime the paper reports rather than against a re-measurement."""
    out = {}
    for f in glob.glob(f"OUTPUT_compare_h{horizon}*/**/*_performance_detailed.csv",
                       recursive=True):
        if "STRICT_WRONG" in f:
            continue
        m = CELL.search(f)
        if not m or m.group(1) != "ASP":
            continue
        try:
            fh = open(f, newline="", errors="ignore")
        except OSError:
            continue
        with fh:
            for r in csv.DictReader(fh):
                if (r.get("Status") or "") != "SAT":
                    continue
                try:
                    out[(m.group(2), m.group(3), m.group(4), m.group(5),
                         m.group(6), r.get("Filename"))] = float(r["TotalTime(s)"])
                except (ValueError, KeyError, TypeError):
                    pass
    return out


def reach_for(model: Path, tag: str, horizon: int):
    """h10 predates horizon-qualified target names, so both layouts are tried."""
    for cand in (model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"),
                 model.with_name(f"reachability_{tag}_{model.name}")):
        if cand.exists():
            return cand
    return None


def enumerate_nets(benchmarks: Path):
    return sorted(Path(benchmarks).glob("places_to_stop/*/*/*/*/randomPN_*.lp"))


def key_of(model: Path, mode: str, horizon: int):
    return (str(horizon), mode, model.parts[-5], model.parts[-4], model.parts[-3],
            model.parts[-2].replace("token_types_", ""), model.name)


def load_done(path: Path):
    if not path.exists():
        return set()
    done = set()
    try:
        with path.open(newline="", errors="ignore") as fh:
            for r in csv.DictReader(fh):
                done.add((r.get("horizon"), r.get("mode"), r.get("places"),
                          r.get("rules_set"), r.get("bondtype"),
                          r.get("token_types"), r.get("name")))
    except OSError:
        pass
    return done


def summarise(pattern):
    rows = []
    for f in glob.glob(pattern):
        try:
            fh = open(f, newline="", errors="ignore")
        except OSError:
            continue
        with fh:
            rows.extend(list(csv.DictReader(fh)))
    rows = [r for r in rows if r.get("status") == "OK"]
    if not rows:
        print("no OK rows")
        return 1
    print(f"{len(rows):,} measured groundings\n")

    def num(r, k):
        try:
            return float(r[k])
        except (ValueError, KeyError, TypeError):
            return None

    idx = defaultdict(dict)
    for r in rows:
        idx[(r["horizon"], r["places"], r["rules_set"], r["bondtype"],
             r["token_types"], r["name"])][r["mode"]] = r

    print(f"{'horizon':>7} {'metric':<12} {'causal med':>14} {'noncausal med':>15} "
          f"{'ratio med':>10} {'ratio mean':>11} {'n':>7}")
    print("-" * 82)
    for h in sorted({r["horizon"] for r in rows}, key=int):
        pairs = [v for k, v in idx.items()
                 if k[0] == h and "Causal" in v and "NonCausal" in v]
        if not pairs:
            continue
        for col, label in (("ground_rules", "rules"),
                           ("ground_bytes", "bytes"),
                           ("ground_seconds", "seconds")):
            c = [num(p["Causal"], col) for p in pairs]
            n = [num(p["NonCausal"], col) for p in pairs]
            rr = sorted(b / a for a, b in zip(c, n) if a and b and a > 0)
            if not rr:
                continue
            print(f"{h:>7} {label:<12} {statistics.median(x for x in c if x):>14,.1f} "
                  f"{statistics.median(x for x in n if x):>15,.1f} "
                  f"{statistics.median(rr):>10.2f} {statistics.fmean(rr):>11.2f} "
                  f"{len(rr):>7}")

    print("\nground size vs campaign runtime (Spearman rho)")
    print(f"{'horizon':>7} {'mode':<12}{'n':>8}{'rho(rules,t)':>15}{'rho(bytes,t)':>15}")
    def rank(v):
        o = sorted(range(len(v)), key=lambda i: v[i]); rk = [0.0] * len(v)
        for p, i in enumerate(o):
            rk[i] = p
        return rk
    def rho(xs, ys):
        rx, ry = rank(xs), rank(ys)
        mx, my = statistics.fmean(rx), statistics.fmean(ry)
        num_ = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
        den = (sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry)) ** 0.5
        return num_ / den if den else float("nan")
    for h in sorted({r["horizon"] for r in rows}, key=int):
        for mode in MODES:
            pts = [(num(r, "ground_rules"), num(r, "ground_bytes"),
                    num(r, "campaign_seconds"))
                   for r in rows if r["horizon"] == h and r["mode"] == mode]
            pts = [p for p in pts if all(x is not None and x > 0 for x in p)]
            if len(pts) < 30:
                continue
            print(f"{h:>7} {mode:<12}{len(pts):>8}"
                  f"{rho([p[0] for p in pts], [p[2] for p in pts]):>15.3f}"
                  f"{rho([p[1] for p in pts], [p[2] for p in pts]):>15.3f}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmarks", default="benchmarks")
    ap.add_argument("--asp-dir", default="asp")
    ap.add_argument("--horizon", type=int, action="append",
                    help="repeatable; default 10")
    ap.add_argument("--modes", default="Forward,Causal,NonCausal")
    ap.add_argument("--all", action="store_true",
                    help="every net, not a sample")
    ap.add_argument("--sample", type=int, default=200,
                    help="stratified sample size when --all is not given")
    ap.add_argument("--task-id", type=int, default=None)
    ap.add_argument("--num-tasks", type=int, default=None)
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--seed", type=int, default=20260829)
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--out", default="results/ground_probe.csv")
    ap.add_argument("--summarise", default=None, metavar="GLOB")
    args = ap.parse_args()

    if args.summarise:
        return summarise(args.summarise)

    horizons = args.horizon or [10]
    modes = [m for m in args.modes.split(",") if m in MODES]
    task_id = args.task_id if args.task_id is not None else \
        int(os.environ.get("SLURM_ARRAY_TASK_ID", 0))
    num_tasks = args.num_tasks if args.num_tasks is not None else \
        int(os.environ.get("SLURM_ARRAY_TASK_COUNT", 1))

    nets = enumerate_nets(Path(args.benchmarks))
    if not args.all:
        random.seed(args.seed)
        by_places = defaultdict(list)
        for n in nets:
            by_places[int(n.parts[-5])].append(n)
        per = max(1, args.sample // max(1, len(by_places)))
        nets = []
        for p in sorted(by_places):
            nets += random.sample(by_places[p], min(per, len(by_places[p])))
    # Deterministic shard: the same net always lands on the same task, so a
    # resubmitted array picks up exactly where it left off.
    nets = [n for i, n in enumerate(sorted(nets)) if i % num_tasks == task_id]

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    done = load_done(out)
    new_file = not out.exists() or out.stat().st_size == 0

    camp = {h: campaign_times(h) for h in horizons}
    total = len(nets) * len(horizons) * len(modes)
    print(f"task {task_id}/{num_tasks}: {len(nets)} nets x {len(horizons)} horizons "
          f"x {len(modes)} modes = {total} groundings, {len(done)} already done",
          flush=True)

    fh = out.open("a", newline="", encoding="utf-8")
    w = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
    if new_file:
        w.writeheader()
        fh.flush()

    i = skipped = 0
    for model in nets:
        for h in horizons:
            for mode in modes:
                i += 1
                k = key_of(model, mode, h)
                if k in done:
                    skipped += 1
                    continue
                encfile, tag = MODES[mode]
                reach = reach_for(model, tag, h)
                if reach is None:
                    w.writerow({"horizon": h, "mode": mode, "places": k[2],
                                "rules_set": k[3], "bondtype": k[4],
                                "token_types": k[5], "name": k[6],
                                "status": "NO_TARGET"})
                    fh.flush()
                    continue
                r, s, b, dt, st = ground(args.clingo_bin, model,
                                         Path(args.asp_dir) / encfile,
                                         reach, args.timeout)
                w.writerow({
                    "horizon": h, "mode": mode, "places": k[2], "rules_set": k[3],
                    "bondtype": k[4], "token_types": k[5], "name": k[6],
                    "ground_rules": r, "ground_statements": s, "ground_bytes": b,
                    "ground_seconds": round(dt, 4),
                    "campaign_seconds": camp[h].get((mode, k[2], k[3], k[4], k[5], k[6])),
                    "status": st})
                fh.flush()   # partial output must survive a wall-clock kill
                if i % 200 == 0:
                    print(f"  {i}/{total} ({skipped} skipped)", flush=True)
    fh.close()
    print(f"\ndone: {i} considered, {skipped} already present -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
