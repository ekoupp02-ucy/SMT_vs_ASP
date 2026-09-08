#!/usr/bin/env python3
"""Measure the forward depth of each net: the longest trace with no idle step.

Why this matters for the mode comparison.  The forward encoding forbids doing
nothing only while something is enabled:

    :- firing(Q,TS), Q=0, enabled(T,TS).

so once the net is dead, idling is legal and a forward run reaches any horizon by
stopping early.  The out-of-causal encoding adds

    :- firing(Q,TS), Q=0, enabledOC(T,TS).
    enabledOC(T,TS) :- transHistory(T,H,TS), H>0, not irreversible(T).

and enabledOC holds forever after the first firing, so a NonCausal run must act at
every single step.  At the same nominal horizon the two modes therefore contain
different amounts of work: an h19 Forward instance may be an 8-action problem padded
with idling, while an h19 NonCausal instance is a genuine 19-action problem.

Forward depth is the honest measure of how much a net can actually do, and it is a
natural covariate for the analysis: plot difficulty against actions taken, not only
against nominal horizon.

Method: binary search on k for the largest k <= max-horizon where

    time(0..k).  history(0..k+1).  :- firing(0,TS), time(TS).

is satisfiable.  The added constraint forbids idle steps outright, so a model exists
exactly when the net supports k+1 consecutive actions.

Usage
-----
  python validation/forward_depth.py --per-cell 2 --max-horizon 19 \\
      --out results/forward_depth.csv

  python validation/forward_depth.py --summarize results/forward_depth.csv
"""
from __future__ import annotations

import argparse
import csv
import json
import subprocess
import sys
import tempfile
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _common import (  # noqa: E402
    PROJECT_ROOT,
    append_csv,
    enumerate_instances,
    shard,
    slurm_shard_ids,
    stratify,
    which_or_die,
)

FIELDS = ["places", "rules", "bondtype", "token_types", "name", "model",
          "forward_depth", "max_horizon", "capped", "seconds"]


def no_idle_sat(model: Path, encoding: Path, k: int, clingo: str, timeout: int) -> bool | None:
    """Is there a trace of k+1 steps with an action at EVERY step?  None = unknown."""
    with tempfile.NamedTemporaryFile("w", suffix=".lp", delete=False) as fh:
        fh.write(f"time(0..{k}).\nhistory(0..{k+1}).\n")
        fh.write(":- firing(0,TS), time(TS).\n")   # no idle steps
        tmp = fh.name
    try:
        proc = subprocess.run(
            [clingo, "--warn=none", "--models=1", "--outf=2",
             str(model), str(encoding), tmp],
            capture_output=True, text=True, timeout=timeout)
        try:
            result = str(json.loads(proc.stdout).get("Result", "")).upper()
        except Exception:
            return None
        if result == "SATISFIABLE":
            return True
        if result == "UNSATISFIABLE":
            return False
        return None
    except subprocess.TimeoutExpired:
        return None
    finally:
        Path(tmp).unlink(missing_ok=True)


def forward_depth(model: Path, encoding: Path, max_h: int, clingo: str,
                  timeout: int) -> tuple[int | None, bool]:
    """Largest k with a no-idle trace of k+1 steps.  Returns (depth, capped)."""
    if no_idle_sat(model, encoding, max_h, clingo, timeout):
        return max_h, True          # the net can act for the whole budget
    lo, hi, best = 0, max_h, None
    while lo <= hi:                  # binary search: SAT is downward closed in k
        mid = (lo + hi) // 2
        got = no_idle_sat(model, encoding, mid, clingo, timeout)
        if got is None:
            return best, False
        if got:
            best, lo = mid, mid + 1
        else:
            hi = mid - 1
    return best, False


def cmd_run(args) -> int:
    import time
    clingo = which_or_die("clingo", args.clingo_bin)
    encoding = Path(args.asp_dir) / "forwardCycles.lp"
    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks

    pool = enumerate_instances(Path(args.benchmarks), "Forward", 10,
                               require_reachability=False)
    pool = stratify(pool, args.per_cell)
    if args.limit is not None:
        pool = pool[: args.limit]
    mine = shard(pool, task_id, num_tasks)
    print(f"[depth] {len(mine)} nets on task {task_id}", flush=True)

    out = Path(args.out)
    batch = []
    for inst in mine:
        t0 = time.perf_counter()
        depth, capped = forward_depth(inst.model, encoding, args.max_horizon,
                                      clingo, args.timeout)
        batch.append({
            "places": inst.places, "rules": inst.rules, "bondtype": inst.bondtype,
            "token_types": inst.token_types, "name": inst.name,
            "model": str(inst.model),
            "forward_depth": "" if depth is None else depth,
            "max_horizon": args.max_horizon,
            "capped": capped,
            "seconds": round(time.perf_counter() - t0, 3),
        })
        print(f"  {inst.places:>3}p {inst.bondtype:<8} {inst.name:<16} "
              f"depth={depth}{' (capped)' if capped else ''}", flush=True)
        if len(batch) >= 20:
            append_csv(out, batch, FIELDS); batch = []
    append_csv(out, batch, FIELDS)
    print(f"[depth] wrote {out}")
    return 0


def cmd_summarize(args) -> int:
    rows = list(csv.DictReader(Path(args.summarize).open(newline="", errors="ignore")))
    if not rows:
        raise SystemExit("no rows")
    depths = [int(r["forward_depth"]) for r in rows if r["forward_depth"] != ""]
    capped = sum(1 for r in rows if r["capped"] == "True")
    maxh = rows[0]["max_horizon"]

    print(f"{len(rows)} nets, max horizon {maxh}\n")
    print(f"  median forward depth : {sorted(depths)[len(depths)//2]}")
    print(f"  mean                 : {sum(depths)/len(depths):.1f}")
    print(f"  min / max            : {min(depths)} / {max(depths)}")
    print(f"  reached the cap      : {capped} ({100*capped/len(rows):.1f}%)")

    print("\nby places:")
    by = defaultdict(list)
    for r in rows:
        if r["forward_depth"] != "":
            by[int(r["places"])].append(int(r["forward_depth"]))
    for p in sorted(by):
        d = sorted(by[p])
        print(f"  {p:>4} places  n={len(d):<5} median={d[len(d)//2]:<4} max={max(d)}")

    print("\nReading: where median depth is well below the nominal horizon, Forward "
          "instances at that\nhorizon are shorter problems padded with idle steps, "
          "while NonCausal instances are not.\nReport difficulty against depth as well "
          "as against horizon.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--summarize", metavar="CSV")
    ap.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    ap.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    ap.add_argument("--clingo-bin", default=None)
    ap.add_argument("--max-horizon", type=int, default=19)
    ap.add_argument("--per-cell", type=int, default=2)
    ap.add_argument("--limit", type=int, default=None)
    ap.add_argument("--timeout", type=int, default=120)
    ap.add_argument("--out", default=str(PROJECT_ROOT / "results" / "forward_depth.csv"))
    ap.add_argument("--task-id", type=int, default=None)
    ap.add_argument("--num-tasks", type=int, default=None)
    args = ap.parse_args()
    return cmd_summarize(args) if args.summarize else cmd_run(args)


if __name__ == "__main__":
    raise SystemExit(main())
