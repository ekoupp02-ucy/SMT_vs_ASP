#!/usr/bin/env python3
"""Cross-validate the ASP and SMT encodings against each other.

This does NOT reimplement the check.  running_experiments/check_action_path_agreement.py
already performs the right one: ask each solver for a witness path, then force each
solver's path into the other and confirm it is accepted.  This driver runs that check
at benchmark scale, shards it over a SLURM array, and aggregates the outcomes.

What the paper needs from this: a table saying "on N instances per mode and horizon,
ASP and SMT agreed on status in 100% of cases, and every witness path produced by one
encoding was accepted by the other".  That is the correctness argument that stands in
for a third-party baseline, since no independent RPN reachability solver exists.

Usage
-----
  # single shard, locally
  python validation/crossvalidate_encodings.py \
      --benchmarks benchmarks --mode Causal --horizon 10 \
      --per-cell 5 --out results/crossval

  # merge shards and print the summary table
  python validation/crossvalidate_encodings.py --merge results/crossval
"""
from __future__ import annotations

import argparse
import csv
import json
import subprocess
import sys
from collections import Counter
from pathlib import Path

from _common import (  # noqa: E402
    MODES,
    PROJECT_ROOT,
    Instance,
    append_csv,
    enumerate_instances,
    load_done_keys,
    shard,
    slurm_shard_ids,
    stratify,
    which_or_die,
)

CHECKER = PROJECT_ROOT / "running_experiments" / "check_action_path_agreement.py"

FIELDS = [
    "mode", "horizon", "places", "rules", "bondtype", "token_types", "name",
    "model", "reachability",
    "outcome", "asp_status", "smt_status", "asp_path_accepted_by_smt",
    "smt_path_accepted_by_asp", "asp_seconds", "smt_seconds", "note",
]


def run_checker(
    instances: list[Instance],
    mode: str,
    horizon: int,
    timeout: int,
    clingo_bin: str,
    z3_bin: str,
    exhaustive: bool,
    workdir: Path,
) -> list[dict]:
    """Invoke the existing checker on explicit model/reachability pairs.

    The checker's batch mode derives reachability paths internally, which is unsafe
    for this repository because h10 uses legacy non-horizon-qualified filenames.
    Passing each pair explicitly keeps the validation tied to the exact files used
    in the experiment.
    """
    workdir.mkdir(parents=True, exist_ok=True)
    rows = []
    for index, inst in enumerate(instances):
        checker_csv = workdir / f"checker_{mode}_h{horizon}_{index:05d}.csv"
        cmd = [
            sys.executable, str(CHECKER),
            "--mode", mode,
            str(inst.model),
            str(inst.reachability),
            "--timeout", str(timeout),
            "--clingo-bin", clingo_bin,
            "--z3-bin", z3_bin,
            "--output-csv", str(checker_csv),
        ]
        if exhaustive:
            cmd.append("--exhaustive")

        print("[crossval] " + " ".join(cmd), flush=True)
        proc = subprocess.run(cmd, text=True)
        if proc.returncode not in (0, 1):  # 1 = disagreements found, still a valid run
            print(f"[crossval] checker exited {proc.returncode}", file=sys.stderr)

        if not checker_csv.exists():
            rows.append(
                {
                    "mode": mode,
                    "horizon": horizon,
                    "places": inst.places,
                    "rules": inst.rules,
                    "bondtype": inst.bondtype,
                    "token_types": inst.token_types,
                    "name": inst.name,
                    "model": str(inst.model),
                    "reachability": str(inst.reachability),
                    "outcome": "CHECKER_NO_OUTPUT",
                    "note": f"checker return code {proc.returncode}",
                }
            )
            continue

        with checker_csv.open(newline="", encoding="utf-8") as fh:
            for raw in csv.DictReader(fh):
                model_name = Path(raw.get("model", "")).name or inst.name
                rows.append(
                    {
                        "mode": mode,
                        "horizon": horizon,
                        "places": inst.places,
                        "rules": inst.rules,
                        "bondtype": inst.bondtype,
                        "token_types": inst.token_types,
                        "name": model_name,
                        "model": str(inst.model),
                        "reachability": str(inst.reachability),
                        "outcome": raw.get("outcome", ""),
                        "asp_status": raw.get("asp_status", ""),
                        "smt_status": raw.get("smt_status", ""),
                        "asp_path_accepted_by_smt": raw.get(
                            "smt_accepts_asp_path",
                            raw.get("asp_path_in_smt", raw.get("asp_path_accepted_by_smt", "")),
                        ),
                        "smt_path_accepted_by_asp": raw.get(
                            "asp_accepts_smt_path",
                            raw.get("smt_path_in_asp", raw.get("smt_path_accepted_by_asp", "")),
                        ),
                        "asp_seconds": raw.get("asp_seconds", ""),
                        "smt_seconds": raw.get("smt_seconds", ""),
                        "note": raw.get("note", ""),
                    }
                )
    return rows


def merge(out_dir: Path) -> None:
    rows = []
    for shard_csv in sorted(out_dir.glob("crossval_shard_*.csv")):
        with shard_csv.open(newline="", encoding="utf-8") as fh:
            rows.extend(list(csv.DictReader(fh)))
    if not rows:
        raise SystemExit(f"no shard CSVs under {out_dir}")

    merged = out_dir / "crossval_all.csv"
    with merged.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)

    print(f"\nmerged {len(rows)} rows -> {merged}\n")
    print(f"{'mode':<10} {'h':>3} {'n':>7} {'agree':>7} {'agree%':>8} {'disagree':>9}")
    print("-" * 50)
    summary = []
    cells = sorted({(r["mode"], int(r["horizon"] or 0)) for r in rows})
    for mode, horizon in cells:
        sub = [r for r in rows if r["mode"] == mode and int(r["horizon"] or 0) == horizon]
        agree = sum(1 for r in sub if r["outcome"].startswith("AGREE"))
        pct = 100.0 * agree / len(sub) if sub else 0.0
        print(f"{mode:<10} {horizon:>3} {len(sub):>7} {agree:>7} {pct:>7.2f}% {len(sub)-agree:>9}")
        summary.append({"mode": mode, "horizon": horizon, "n": len(sub),
                        "agree": agree, "agree_pct": round(pct, 3),
                        "disagree": len(sub) - agree})

    with (out_dir / "crossval_summary.csv").open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=["mode", "horizon", "n", "agree", "agree_pct", "disagree"])
        writer.writeheader()
        writer.writerows(summary)

    bad = [r for r in rows if not r["outcome"].startswith("AGREE")]
    if bad:
        print(f"\n!! {len(bad)} disagreements -- these are encoding bugs, not performance data")
        print(Counter(r["outcome"] for r in bad).most_common(10))
        with (out_dir / "crossval_disagreements.csv").open("w", newline="", encoding="utf-8") as fh:
            writer = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
            writer.writeheader()
            writer.writerows(bad)
    else:
        print("\nno disagreements: every witness path produced by one encoding was accepted by the other")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--merge", metavar="DIR", help="merge shard CSVs in DIR and print the summary")
    ap.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    ap.add_argument("--mode", choices=MODES, action="append",
                    help="repeatable; default is all three modes")
    ap.add_argument("--horizon", type=int, action="append",
                    help="repeatable; default 10")
    ap.add_argument("--per-cell", type=int, default=5,
                    help="instances sampled per (places, rules, bondtype, token_types) cell; 0 = all")
    ap.add_argument("--limit", type=int, default=None,
                    help="optional cap per mode/horizon after stratified sampling")
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--exhaustive", action="store_true",
                    help="compare full projected path SETS; only for small instances")
    ap.add_argument("--clingo-bin", default=None)
    ap.add_argument("--z3-bin", default=None)
    ap.add_argument("--out", default=str(PROJECT_ROOT / "results" / "crossval"))
    ap.add_argument("--task-id", type=int, default=None)
    ap.add_argument("--num-tasks", type=int, default=None)
    args = ap.parse_args()

    if args.merge:
        merge(Path(args.merge))
        return 0

    if not CHECKER.exists():
        raise SystemExit(f"checker not found: {CHECKER}")

    modes = args.mode or MODES
    horizons = args.horizon or [10]
    clingo_bin = which_or_die("clingo", args.clingo_bin)
    z3_bin = which_or_die("z3", args.z3_bin)

    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks

    out_dir = Path(args.out)
    shard_csv = out_dir / f"crossval_shard_{task_id:04d}.csv"
    done = load_done_keys(shard_csv, ["mode", "horizon", "model"])
    workdir = out_dir / f"work_{task_id:04d}"

    for mode in modes:
        for horizon in horizons:
            pool = enumerate_instances(Path(args.benchmarks), mode, horizon)
            pool = stratify(pool, args.per_cell)
            if args.limit is not None:
                pool = pool[: args.limit]
            mine = shard(pool, task_id, num_tasks)
            mine = [i for i in mine if (mode, str(horizon), str(i.model)) not in done]
            if not mine:
                print(f"[crossval] {mode} h{horizon}: nothing to do for task {task_id}", flush=True)
                continue
            print(f"[crossval] {mode} h{horizon}: {len(mine)} instances on task {task_id}", flush=True)
            rows = run_checker(mine, mode, horizon, args.timeout, clingo_bin, z3_bin,
                               args.exhaustive, workdir)
            append_csv(shard_csv, rows, FIELDS)

    print(f"[crossval] wrote {shard_csv}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
