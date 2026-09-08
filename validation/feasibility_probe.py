#!/usr/bin/env python3
"""For each MISSING target, decide once: impossible, or just unfinished?

The problem this closes.  `step_by_step_grounding` returns a bare `False` for
UNSAT, for timeout, for backtrack exhaustion and for OOM alike, so the caller
records all four as `grounding_empty`.  26,508 of 26,569 recorded failures carry
that one uninformative status.  The consequence is that a net which genuinely
cannot perform 19 out-of-causal steps is retried on every pass, forever, and is
indistinguishable from one that merely needed more time.

The question has a direct answer.  Load the mode's own encoding with

    time(0..H).  history(0..H+1).

and NO target constraint, then ask for one model:

  * UNSAT -> no H-step run exists.  Not a gap; a property of the net.  Record it
    and never attempt this (net, mode, horizon) again.
  * SAT   -> a run exists, so a target is findable.  The earlier failure was
    search effort, not impossibility.
  * TIMEOUT/UNKNOWN -> undecided; report separately rather than guessing.

Note this uses the MODE'S OWN encoding, not the forward one.  Causal and
out-of-causal count reversals as actions, so a net with a short forward depth can
still fill a long horizon by firing and reversing.  Measuring forward depth and
using it to scope these modes understates feasibility badly: forward depth >= 19
holds for ~32% of nets, while h19 Causal targets already exist for ~94%.

Optionally emits the target when SAT (`--emit-target`).  That is off by default
on purpose: a direct full-horizon solve samples final states differently from the
stepwise walk, and mixing the two changes the difficulty distribution of the
benchmark.  Turn it on only if you intend the whole (mode, horizon) cell to use
this policy, and record it in the target header as the generator does.

Usage
-----
  python validation/feasibility_probe.py \\
      --subset results/subset_10.txt --mode NonCausal --horizon 19 \\
      --out results/feasibility

  python validation/feasibility_probe.py summarize --out results/feasibility
"""
from __future__ import annotations

import argparse
import csv
import subprocess
import sys
import tempfile
import time
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _common import (  # noqa: E402
    MODE_TO_ASP_TAG,
    PROJECT_ROOT,
    append_csv,
    derive_reachability,
    shard,
    slurm_shard_ids,
    which_or_die,
)

MODE_TO_ENCODING = {
    "Forward": "forwardCycles.lp",
    "Causal": "causalCycles.lp",
    "NonCausal": "nonCausalCycles.lp",
}
FIELDS = ["model", "mode", "horizon", "verdict", "seconds"]


def probe(model: Path, encoding: Path, horizon: int, clingo: str,
          timeout: int, emit: Path | None) -> str:
    """FEASIBLE / INFEASIBLE / TIMEOUT / UNKNOWN."""
    with tempfile.NamedTemporaryFile("w", suffix=".lp", delete=False) as fh:
        fh.write(f"time(0..{horizon}).\nhistory(0..{horizon+1}).\n")
        tmp = fh.name
    try:
        args = [clingo, "--warn=none", "--models=1",
                "-c", "avoid_immediate_reverse=0",
                str(model), str(encoding), tmp]
        proc = subprocess.run(args, capture_output=True, text=True, timeout=timeout)
        out = proc.stdout
        # "SATISFIABLE" is a substring of "UNSATISFIABLE" - check the negative first.
        if "UNSATISFIABLE" in out:
            return "INFEASIBLE"
        if "SATISFIABLE" not in out:
            return "UNKNOWN"
        if emit is not None:
            _write_target(out, horizon, emit)
        return "FEASIBLE"
    except subprocess.TimeoutExpired:
        return "TIMEOUT"
    except Exception:
        return "UNKNOWN"
    finally:
        Path(tmp).unlink(missing_ok=True)


def _write_target(stdout: str, horizon: int, dest: Path) -> None:
    """Turn the model's final marking into a reachability constraint file."""
    atoms = []
    for line in stdout.splitlines():
        if line.startswith("holds(") or " holds(" in line or line.startswith("holdsbonds("):
            atoms = line.split()
            break
    end = horizon + 1
    keep = [a for a in atoms
            if (a.startswith("holds(") or a.startswith("holdsbonds("))
            and a.rstrip(")").rsplit(",", 1)[-1] == str(end)]
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open("w") as f:
        f.write("% generation_policy: direct_full_horizon_probe\n")
        for a in sorted(keep):
            f.write(f":- not {a}.\n")
        f.write(f"time(0..{horizon}).\nhistory(0..{end}).\n")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--summarize", metavar="DIR", default=None)
    ap.add_argument("--subset", default=None, help="select_subset.py output")
    ap.add_argument("--mode", choices=list(MODE_TO_ENCODING))
    ap.add_argument("--horizon", type=int)
    ap.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    ap.add_argument("--clingo-bin", default=None)
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--emit-target", action="store_true",
                    help="write the target when FEASIBLE (changes generation policy)")
    ap.add_argument("--all", action="store_true",
                    help="probe every subset net, not just the ones missing a target")
    ap.add_argument("--out", default=str(PROJECT_ROOT / "results" / "feasibility"))
    ap.add_argument("--task-id", type=int, default=None)
    ap.add_argument("--num-tasks", type=int, default=None)
    args = ap.parse_args()

    if args.summarize:
        return summarize(Path(args.summarize))
    if not (args.subset and args.mode and args.horizon):
        raise SystemExit("need --subset, --mode and --horizon (or --summarize DIR)")

    clingo = which_or_die("clingo", args.clingo_bin)
    encoding = Path(args.asp_dir) / MODE_TO_ENCODING[args.mode]
    tag = MODE_TO_ASP_TAG[args.mode]

    models = [Path(l.strip()) for l in Path(args.subset).read_text().splitlines() if l.strip()]
    todo = []
    for m in models:
        reach = derive_reachability(m, args.mode, args.horizon)
        if args.all or not reach.exists():
            todo.append((m, reach))

    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks
    mine = shard(todo, task_id, num_tasks)

    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)
    out_csv = out_dir / f"feas_{args.mode}_h{args.horizon}_{task_id:05d}.csv"

    print(f"[feas] {args.mode} h{args.horizon}: {len(todo)} missing, "
          f"{len(mine)} on task {task_id}  (encoding: {encoding.name})", flush=True)

    seen, batch = Counter(), []
    t0 = time.perf_counter()
    for n, (model, reach) in enumerate(mine, 1):
        t1 = time.perf_counter()
        verdict = probe(model, encoding, args.horizon, clingo, args.timeout,
                        reach if args.emit_target else None)
        seen[verdict] += 1
        batch.append({"model": str(model), "mode": args.mode, "horizon": args.horizon,
                      "verdict": verdict, "seconds": round(time.perf_counter() - t1, 3)})
        if len(batch) >= 25:
            append_csv(out_csv, batch, FIELDS); batch = []
        if n % 100 == 0:
            print(f"  {n}/{len(mine)}  {n/(time.perf_counter()-t0):.2f}/s  {dict(seen)}",
                  flush=True)
    append_csv(out_csv, batch, FIELDS)
    print(f"[feas] wrote {out_csv}  {dict(seen)}")
    return 0


def summarize(out_dir: Path) -> int:
    rows = []
    for f in sorted(out_dir.glob("feas_*.csv")):
        rows.extend(csv.DictReader(f.open(newline="")))
    if not rows:
        raise SystemExit(f"no feas_*.csv under {out_dir}")

    cells = {}
    for r in rows:
        cells.setdefault((r["mode"], int(r["horizon"])), Counter())[r["verdict"]] += 1

    print(f"{'MODE':<12}{'H':>4}{'PROBED':>9}{'INFEASIBLE':>12}{'FEASIBLE':>10}"
          f"{'TIMEOUT':>9}{'UNKNOWN':>9}")
    print("-" * 65)
    for (mode, h) in sorted(cells):
        c = cells[(mode, h)]
        n = sum(c.values())
        print(f"{mode:<12}{h:>4}{n:>9}{c['INFEASIBLE']:>12}{c['FEASIBLE']:>10}"
              f"{c['TIMEOUT']:>9}{c['UNKNOWN']:>9}")

    print("\nINFEASIBLE is not a gap - no run of that length exists for that net.")
    print("Report it as the denominator: 'n of 9600 nets admit an H-step run'.")
    print("FEASIBLE is real remaining work: a target exists and can be generated.")
    print("TIMEOUT stays undecided; raise --timeout or report it as undecided.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
