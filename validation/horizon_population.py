#!/usr/bin/env python3
"""Decide, per net, the largest horizon it can actually sustain.

The problem this solves.  A net whose forward depth is 7 cannot produce a
19-action trace.  Asking the generator for an h19 target on it is not slow - it is
impossible, and the job burns a node until it times out.  That is most of the h19
backlog: at 10-30 places, 0/7 sampled `r1_r2_r3` nets and 0/7 `r1_r2_r3_r4_r5`
nets could sustain 19 actions, while 6/8 `r1..r6` and 7/8 `r1..r9` could.

Rule count is only a proxy for that, and an imperfect one.  The property that
actually matters is measurable directly: is there a trace of k+1 steps with an
action at EVERY step?  Add

    time(0..k).  history(0..k+1).  :- firing(0,TS), time(TS).

to the forward encoding and ask for one model.  SAT means the net sustains k+1
actions.  Idling is forbidden outright, so this is not confounded by the forward
encoding's ability to stop early once the net is dead.

Output is one row per net with the largest horizon in HORIZONS it sustains, so a
single census scopes every campaign at once.

Why this keeps the science clean.  The horizon study must hold the population
CONSTANT and vary only the horizon - otherwise a difference between h10 and h19 is
confounded with which nets happened to be feasible.  So the horizon study runs on
the `sustains >= 19` population AT EVERY HORIZON, including h10.  That population
is a subset of the full h10 grid, so its h10 numbers come free by filtering the
h10 campaign; no extra h10 run is needed.

The separate SMT-vs-ASP comparison keeps the FULL grid at h10.  Two experiments,
two populations, each internally paired.  Never mix them: do not compare full-grid
h10 against filtered h19.

Usage
-----
  # one SLURM array task
  python validation/horizon_population.py census --out results/horizon_pop

  # after the array finishes
  python validation/horizon_population.py merge --out results/horizon_pop
  # -> results/horizon_pop/population_h19.txt, _h16.txt, _h13.txt, _h10.txt
"""
from __future__ import annotations

import argparse
import csv
import glob
import json
import subprocess
import sys
import tempfile
import time
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _common import PROJECT_ROOT, append_csv, shard, slurm_shard_ids, which_or_die  # noqa: E402

HORIZONS = [19, 16, 13, 10]
FIELDS = ["model", "places", "rules", "bondtype", "token_types", "max_horizon", "seconds"]


def sustains(model: Path, encoding: Path, k: int, clingo: str, timeout: int) -> bool | None:
    """Is there a trace of k+1 steps with an action at EVERY step?  None = unknown."""
    with tempfile.NamedTemporaryFile("w", suffix=".lp", delete=False) as fh:
        fh.write(f"time(0..{k}).\nhistory(0..{k+1}).\n:- firing(0,TS), time(TS).\n")
        tmp = fh.name
    try:
        proc = subprocess.run(
            [clingo, "--warn=none", "--models=1", "--outf=2",
             str(model), str(encoding), tmp],
            capture_output=True, text=True, timeout=timeout)
        result = str(json.loads(proc.stdout).get("Result", "")).upper()
        if result == "SATISFIABLE":
            return True
        if result == "UNSATISFIABLE":
            return False
        return None
    except Exception:
        return None
    finally:
        Path(tmp).unlink(missing_ok=True)


def max_horizon(model: Path, encoding: Path, clingo: str, timeout: int) -> int | None:
    """Largest h in HORIZONS the net sustains.  0 = sustains none.  None = unknown.

    Descending with early exit: sustaining k implies sustaining every smaller k,
    so the first SAT is the answer and most nets cost one or two calls.
    """
    unknown = False
    for h in HORIZONS:
        got = sustains(model, encoding, h, clingo, timeout)
        if got:
            return h
        if got is None:
            unknown = True
    return None if unknown else 0


def cell_of(model: Path):
    parts = model.parent.parts
    i = parts.index("places_to_stop")
    seg = parts[i + 1:]
    return seg[0], seg[1], seg[2], seg[3].replace("token_types_", "")


def cmd_census(args) -> int:
    clingo = which_or_die("clingo", args.clingo_bin)
    encoding = Path(args.asp_dir) / "forwardCycles.lp"

    pool = sorted(
        Path(p) for p in glob.glob(
            str(Path(args.benchmarks) / "places_to_stop/*/*/*/*/randomPN_*.lp"))
        if "reachability" not in p)

    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks
    mine = shard(pool, task_id, num_tasks)

    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)
    out_csv = out_dir / f"census_{task_id:05d}.csv"

    done = set()
    if out_csv.exists() and not args.restart:
        done = {r["model"] for r in csv.DictReader(out_csv.open(newline=""))}
        print(f"[pop] resuming, {len(done)} already done", flush=True)

    print(f"[pop] {len(mine)} nets on task {task_id}", flush=True)
    batch, seen = [], Counter()
    t0 = time.perf_counter()
    for n, model in enumerate(mine, 1):
        if str(model) in done:
            continue
        places, rules, bondtype, tt = cell_of(model)
        t1 = time.perf_counter()
        h = max_horizon(model, encoding, clingo, args.timeout)
        seen[h] += 1
        batch.append({
            "model": str(model), "places": places, "rules": rules,
            "bondtype": bondtype, "token_types": tt,
            "max_horizon": "" if h is None else h,
            "seconds": round(time.perf_counter() - t1, 3),
        })
        if len(batch) >= 50:
            append_csv(out_csv, batch, FIELDS); batch = []
        if n % 250 == 0:
            print(f"  {n}/{len(mine)}  {n/(time.perf_counter()-t0):.1f}/s  {dict(seen)}",
                  flush=True)
    append_csv(out_csv, batch, FIELDS)
    print(f"[pop] wrote {out_csv}  {dict(seen)}")
    return 0


def cmd_merge(args) -> int:
    out_dir = Path(args.out)
    rows = []
    for f in sorted(out_dir.glob("census_*.csv")):
        rows.extend(csv.DictReader(f.open(newline="")))
    if not rows:
        raise SystemExit(f"no census_*.csv under {out_dir}")

    by = Counter()
    for r in rows:
        by[r["max_horizon"] or "unknown"] += 1

    total = len(rows)
    print(f"{total} nets\n")
    print(f"{'sustains':<12}{'nets':>8}{'':>3}{'%':>7}")
    print("-" * 30)
    for key in ["19", "16", "13", "10", "0", "unknown"]:
        if by.get(key):
            print(f"{key:<12}{by[key]:>8}{'':>3}{100*by[key]/total:>6.1f}%")

    for h in HORIZONS:
        keep = [r["model"] for r in rows
                if r["max_horizon"].isdigit() and int(r["max_horizon"]) >= h]
        p = out_dir / f"population_h{h}.txt"
        p.write_text("\n".join(sorted(keep)) + ("\n" if keep else ""))
        print(f"  wrote {p}  ({len(keep)} nets)")

    print("\nBy rules, fraction sustaining 19 - this is the number that explains")
    print("the h19 backlog:")
    per = Counter(); ok = Counter()
    for r in rows:
        per[r["rules"]] += 1
        if r["max_horizon"].isdigit() and int(r["max_horizon"]) >= 19:
            ok[r["rules"]] += 1
    for rules in sorted(per):
        pct = 100 * ok[rules] / per[rules] if per[rules] else 0
        print(f"  {rules:<30} {ok[rules]:>6}/{per[rules]:<6} {pct:>5.1f}%")

    print("\nUse population_h19.txt as the FIXED population for the horizon study,")
    print("at every horizon including h10.  Keep the full grid for the h10")
    print("SMT-vs-ASP comparison.  Do not mix the two.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)

    c = sub.add_parser("census")
    c.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    c.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    c.add_argument("--clingo-bin", default=None)
    c.add_argument("--timeout", type=int, default=60)
    c.add_argument("--out", default=str(PROJECT_ROOT / "results" / "horizon_pop"))
    c.add_argument("--task-id", type=int, default=None)
    c.add_argument("--num-tasks", type=int, default=None)
    c.add_argument("--restart", action="store_true")
    c.set_defaults(fn=cmd_census)

    m = sub.add_parser("merge")
    m.add_argument("--out", default=str(PROJECT_ROOT / "results" / "horizon_pop"))
    m.set_defaults(fn=cmd_merge)

    args = ap.parse_args()
    return args.fn(args)


if __name__ == "__main__":
    raise SystemExit(main())
