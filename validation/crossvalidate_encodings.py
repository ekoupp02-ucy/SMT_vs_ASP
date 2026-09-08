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
    asp_dir: str | None = None,
    sink=None,
) -> list[dict]:
    """Invoke the existing checker on explicit model/reachability pairs.

    The checker's batch mode derives reachability paths internally, which is unsafe
    for this repository because h10 uses legacy non-horizon-qualified filenames.
    Passing each pair explicitly keeps the validation tied to the exact files used
    in the experiment.
    """
    workdir.mkdir(parents=True, exist_ok=True)
    rows = []

    def emit(row):
        """Record a row AND hand it to the sink immediately.

        Why not just return the list.  Job 31631877 ran 20 tasks for 12 hours,
        hit the wall, and wrote nothing at all: the caller appended to the shard
        CSV only after a whole mode/horizon block finished, so a task killed at
        instance 239 of 240 lost all 239.  Writing per instance costs one file
        open per row and makes the wall clock cost you one instance instead of a
        night - and since load_done_keys reads the shard CSV, resume now works at
        instance granularity too.
        """
        rows.append(row)
        if sink:
            sink(row)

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
        # Lets a candidate encoding be validated from a parallel directory (e.g.
        # asp_hprime/) while a campaign keeps running against asp/.  Overwriting the
        # live encoding to test it would change the semantics under jobs already in
        # flight and silently mix pre- and post-fix rows in the same CSV.
        # general_rules travels with it: the candidate directory is a full copy, and
        # taking the encoding from one place and its includes from another is exactly
        # the sort of split that is easy to do and hard to notice.
        if asp_dir:
            cmd += ["--asp-dir", asp_dir,
                    "--general-rules", str(Path(asp_dir) / "general_rules.lp")]
        if exhaustive:
            cmd.append("--exhaustive")

        print("[crossval] " + " ".join(cmd), flush=True)
        proc = subprocess.run(cmd, text=True)
        if proc.returncode not in (0, 1):  # 1 = disagreements found, still a valid run
            print(f"[crossval] checker exited {proc.returncode}", file=sys.stderr)

        if not checker_csv.exists():
            emit(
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
                emit(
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


INCONCLUSIVE_STATUSES = ("TIMEOUT", "UNKNOWN", "MEMOUT", "ERROR", "FAILED")


def load_retry_pool(src_dir: Path) -> list[Instance]:
    """Rebuild Instances for every inconclusive row in a previous run.

    Re-running the whole grid at a longer timeout would cost days to change the
    status of a few percent of instances.  This re-runs only the ones where no
    comparison happened, using the model and reachability paths recorded at the
    time, so the retry is tied to the same files rather than to whatever
    enumeration would pick today.
    """
    pool, seen = [], set()
    for shard_csv in sorted(src_dir.glob("crossval_shard_*.csv")):
        with shard_csv.open(newline="", encoding="utf-8") as fh:
            for r in csv.DictReader(fh):
                if classify(r) != "inconclusive":
                    continue
                key = (r.get("mode"), r.get("horizon"), r.get("model"))
                if key in seen:
                    continue
                seen.add(key)
                try:
                    pool.append(Instance(
                        model=Path(r["model"]),
                        reachability=Path(r["reachability"]),
                        mode=r["mode"],
                        horizon=int(r["horizon"]),
                        places=int(r["places"]),
                        rules=r["rules"],
                        bondtype=r["bondtype"],
                        token_types=int(r["token_types"]),
                        name=r["name"],
                    ))
                except (KeyError, ValueError):
                    continue
    return pool


def classify(row: dict) -> str:
    """agree / disagree / inconclusive.

    The distinction that matters for the paper: a TIMEOUT is not a disagreement.
    If SMT exceeded the checker's budget and ASP did not, the two encodings have
    not contradicted each other - nothing was compared at all.  Counting that as
    a disagreement understates agreement AND overstates the evidence of a bug;
    the first h10 sample was 10 STATUS_MISMATCH rows, every one of them
    ASP=SAT / SMT=TIMEOUT.

    A genuine disagreement is both sides answering and giving incompatible
    answers, or one side rejecting a witness path the other produced.  That is
    the number that has to be zero.
    """
    outcome = (row.get("outcome") or "").strip()
    if outcome.startswith("AGREE"):
        return "agree"
    if outcome in ("INCONCLUSIVE", "CHECKER_NO_OUTPUT"):
        return "inconclusive"
    if outcome == "STATUS_MISMATCH":
        a = (row.get("asp_status") or "").upper()
        s = (row.get("smt_status") or "").upper()
        if any(t in a or t in s for t in INCONCLUSIVE_STATUSES):
            return "inconclusive"
    return "disagree"


def merge(out_dirs) -> None:
    """Merge one or more result directories; later directories win on conflicts.

    That ordering is what makes a top-up pass work: re-run only the inconclusive
    instances with a longer timeout into a fresh directory, then merge
    `base topup` and each retried instance replaces its earlier row instead of
    appearing twice.
    """
    if isinstance(out_dirs, (str, Path)):
        out_dirs = [Path(out_dirs)]
    out_dirs = [Path(d) for d in out_dirs]

    by_key: dict[tuple, dict] = {}
    order: list[tuple] = []
    for d in out_dirs:
        for shard_csv in sorted(d.glob("crossval_shard_*.csv")):
            with shard_csv.open(newline="", encoding="utf-8") as fh:
                for r in csv.DictReader(fh):
                    key = (r.get("mode"), r.get("horizon"), r.get("model"))
                    if key not in by_key:
                        order.append(key)
                    by_key[key] = r
    rows = [by_key[k] for k in order]
    out_dir = out_dirs[-1]
    if not rows:
        raise SystemExit(f"no shard CSVs under {', '.join(str(d) for d in out_dirs)}")

    merged = out_dir / "crossval_all.csv"
    with merged.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)

    print(f"\nmerged {len(rows)} rows -> {merged}\n")
    print(f"{'mode':<10} {'h':>3} {'n':>7} {'agree':>7} {'disagree':>9} "
          f"{'inconcl':>8} {'agree% of concl':>16}")
    print("-" * 70)
    summary = []
    cells = sorted({(r["mode"], int(r["horizon"] or 0)) for r in rows})
    for mode, horizon in cells:
        sub = [r for r in rows if r["mode"] == mode and int(r["horizon"] or 0) == horizon]
        k = Counter(classify(r) for r in sub)
        agree, dis, inc = k["agree"], k["disagree"], k["inconclusive"]
        concl = agree + dis
        pct = 100.0 * agree / concl if concl else 0.0
        print(f"{mode:<10} {horizon:>3} {len(sub):>7} {agree:>7} {dis:>9} {inc:>8} "
              f"{pct:>15.2f}%")
        summary.append({"mode": mode, "horizon": horizon, "n": len(sub),
                        "agree": agree, "disagree": dis, "inconclusive": inc,
                        "conclusive": concl, "agree_pct_of_conclusive": round(pct, 3)})

    with (out_dir / "crossval_summary.csv").open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=["mode", "horizon", "n", "agree", "disagree",
                                                "inconclusive", "conclusive",
                                                "agree_pct_of_conclusive"])
        writer.writeheader()
        writer.writerows(summary)

    bad = [r for r in rows if classify(r) == "disagree"]
    inconclusive = [r for r in rows if classify(r) == "inconclusive"]

    if inconclusive:
        print(f"\n{len(inconclusive)} inconclusive (no comparison possible, not a disagreement):")
        print("   " + str(Counter((r.get("asp_status"), r.get("smt_status"))
                                  for r in inconclusive).most_common(6)))
        # Written so a top-up pass can re-run exactly these with a longer budget.
        with (out_dir / "crossval_inconclusive.csv").open("w", newline="", encoding="utf-8") as fh:
            writer = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
            writer.writeheader()
            writer.writerows(inconclusive)
        print(f"   -> {out_dir / 'crossval_inconclusive.csv'}")

    if bad:
        print(f"\n!! {len(bad)} DISAGREEMENTS -- these are encoding bugs, not performance data")
        print("   " + str(Counter(r["outcome"] for r in bad).most_common(10)))
        with (out_dir / "crossval_disagreements.csv").open("w", newline="", encoding="utf-8") as fh:
            writer = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
            writer.writeheader()
            writer.writerows(bad)
    else:
        print("\nno disagreements: on every instance where both encodings produced an "
              "answer,\neach accepted the other's witness path")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--merge", metavar="DIR", action="append",
                    help="merge shard CSVs in DIR and print the summary; repeatable, "
                         "later directories win on conflicts (base first, top-up second)")
    ap.add_argument("--retry-from", metavar="DIR", default=None,
                    help="re-run only the INCONCLUSIVE instances of a previous run "
                         "(pair with a larger --timeout and a fresh --out)")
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
    ap.add_argument("--asp-dir", default=None,
                    help="validate a candidate encoding from another directory "
                         "(e.g. asp_hprime) without disturbing a running campaign")
    ap.add_argument("--out", default=str(PROJECT_ROOT / "results" / "crossval"))
    ap.add_argument("--task-id", type=int, default=None)
    ap.add_argument("--num-tasks", type=int, default=None)
    args = ap.parse_args()

    if args.merge:
        merge([Path(d) for d in args.merge])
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

    retry_pool = None
    if args.retry_from:
        retry_pool = load_retry_pool(Path(args.retry_from))
        modes = sorted({i.mode for i in retry_pool}) or modes
        horizons = sorted({i.horizon for i in retry_pool}) or horizons
        print(f"[crossval] retry mode: {len(retry_pool)} inconclusive instances from "
              f"{args.retry_from}, timeout={args.timeout}s", flush=True)

    for mode in modes:
        for horizon in horizons:
            if retry_pool is not None:
                pool = [i for i in retry_pool
                        if i.mode == mode and i.horizon == horizon]
            else:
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
            run_checker(mine, mode, horizon, args.timeout, clingo_bin, z3_bin,
                        args.exhaustive, workdir, args.asp_dir,
                        sink=lambda row: append_csv(shard_csv, [row], FIELDS))

    print(f"[crossval] wrote {shard_csv}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
