#!/usr/bin/env python3
"""Run the SMT encoding under several solvers and configurations.

Purpose: show the SMT baseline was tuned rather than strawmanned.  Since no
independently developed RPN reachability solver exists (bonds and named tokens
put RPNs outside plain P/T semantics), robustness across solvers and drive
strategies is the substitute for a third-party comparison.

Configurations
--------------
  z3_default      z3 on the emitted .smt2, default settings
  z3_tuned        z3 with an alternative arithmetic solver / tactic
  cvc5_default    cvc5 on the same .smt2
  logic_<L>       same instance re-emitted with set-logic L
  oneshot         single solve at the full horizon (this is what the main runs did)
  iterdeepen      solve at bound 1..H, stop at the first SAT, fresh solver each bound
  incremental     z3 Python API, push/pop across bounds, solver state reused

`oneshot` is the baseline used in the paper; the other two drive strategies exist
because "you should have solved incrementally" is the most predictable reviewer
objection to a BMC-style comparison.

Usage
-----
  python validation/smt_config_matrix.py \
      --benchmarks benchmarks --mode Causal --horizon 10 \
      --per-cell 3 --configs z3_default,cvc5_default,incremental \
      --out results/smtconfig

  python validation/smt_config_matrix.py --merge results/smtconfig
"""
from __future__ import annotations

import argparse
import csv
import os
import re
import statistics
import sys
import tempfile
from pathlib import Path

from _common import (  # noqa: E402
    MODES,
    MODE_TO_SMT,
    PROJECT_ROOT,
    Instance,
    append_csv,
    enumerate_instances,
    load_done_keys,
    run_command,
    shard,
    slurm_shard_ids,
    stratify,
    which_or_die,
)

from rpn_smt.PetriSMT_understanding import build_index, build_smt, parse_lp  # noqa: E402

FIELDS = [
    "config", "solver", "logic", "drive", "mode", "horizon",
    "places", "rules", "bondtype", "token_types", "name",
    "status", "seconds", "bound_reached", "smt2_bytes", "note",
]

STATUS_RE = re.compile(r"^\s*(sat|unsat|unknown)\s*$", re.M | re.I)

DEFAULT_CONFIGS = ["z3_default", "z3_tuned", "cvc5_default", "iterdeepen", "incremental"]


GOAL_LISTS = ("goal_holds", "goal_present", "goal_bonds",
              "forbid_holds", "forbid_bonds")


def emit_smt2(inst: Instance, horizon: int | None, logic: str | None, path: Path,
              remap_goals: bool = False) -> int:
    """Build the .smt2 for one instance at a given bound. Returns byte size.

    Two horizon conventions meet here and disagreeing about them is why every task
    died with "goal holdsbonds(...,11) is beyond horizon 10".

    A reachability file says `time(0..10). history(0..11).` and states its goals at
    t=11, so parse_lp sets rpn.time_horizon = 11 - the number of STATES, not the
    number of steps.  The campaign horizon we talk about is 10.  Passing that 10
    straight into build_index leaves the goal a state beyond the encoding.

    So `horizon=None` means "use the horizon the reachability file itself declares",
    which is what the main runner does and what every oneshot config wants.

    `remap_goals` is for iterative deepening.  The goals are stored with ABSOLUTE
    times, so solving at bound b < 11 would still assert them at t=11 and fail at
    every bound rather than deepening.  Rewriting them to the bound's final state is
    what makes the question "is the target reachable within b steps?" - which is the
    question iterative deepening is supposed to ask.
    """
    semantics = MODE_TO_SMT[inst.mode]
    rpn = parse_lp([str(inst.model), str(inst.reachability)])
    hzn = rpn.time_horizon if horizon is None else horizon
    if remap_goals:
        for name in GOAL_LISTS:
            items = getattr(rpn, name, None)
            if items:
                setattr(rpn, name, [t[:-1] + (hzn,) for t in items])
    try:
        build_index(rpn, horizon=hzn, semantics=semantics)
    except TypeError:  # older encoder copies take (rpn, horizon) only
        build_index(rpn, hzn)
    text = build_smt(rpn, semantics)
    # build_smt returns a LIST of lines: the encoder was changed to stream output
    # because "\n".join() materialised a second copy of the whole encoding, and at
    # ~17 MB per NonCausal instance that doubled peak memory for no reason.  Accept
    # either shape so this keeps working against older encoder copies too.
    if not isinstance(text, str):
        text = "\n".join(text) + "\n"
    if logic:
        text = re.sub(r"\(set-logic\s+[A-Z_0-9]+\)", f"(set-logic {logic})", text, count=1)
    path.write_text(text, encoding="utf-8")
    return len(text.encode("utf-8"))


def parse_status(stdout: str) -> str:
    hits = STATUS_RE.findall(stdout or "")
    if not hits:
        return "ERROR"
    return hits[-1].lower()


def solve_oneshot(binary: str, extra: list[str], smt2: Path, timeout: int):
    rc, out, err, secs = run_command([binary, *extra, str(smt2)], timeout)
    if rc == -9:
        return "timeout", secs, ""
    if rc == -127:
        return "MISSING_BINARY", secs, err[:200]
    return parse_status(out), secs, (err[:200] if rc not in (0, 1) else "")


def solve_iterdeepen(binary: str, extra: list[str], inst: Instance, horizon: int,
                     logic: str | None, timeout: int, tmpdir: Path):
    """Fresh solver per bound, 1..H, stop at first sat. Total time is the sum."""
    import time

    # +1: a reachability file saying `time(0..10)` places its goals at t=11, so
    # parse_lp reports time_horizon = 11 - the number of STATES, not steps.  Looping
    # to `horizon` (10) stops one bound short of the only bound where the goal can be
    # satisfied, and iterative deepening then reports UNSAT on instances every
    # oneshot config solves.  That produced 64 verdict disagreements where z3,
    # z3_tuned and cvc5 all said sat and only iterdeepen dissented.
    total = 0.0
    for bound in range(1, horizon + 2):
        smt2 = tmpdir / f"{inst.name}_b{bound}.smt2"
        try:
            # remap_goals: ask "reachable within `bound` steps?", not "reachable at
            # the file's original time?" - without it every bound below the file's
            # horizon fails on a goal beyond the encoding, and nothing deepens.
            emit_smt2(inst, bound, logic, smt2, remap_goals=True)
        except Exception as exc:  # noqa: BLE001
            return "ERROR", total, bound, f"emit failed: {exc}"[:200]
        remaining = int(max(1, timeout - total))
        status, secs, note = solve_oneshot(binary, extra, smt2, remaining)
        total += secs
        if status == "sat":
            return "sat", total, bound, note
        if status in ("timeout", "MISSING_BINARY", "ERROR"):
            return status, total, bound, note
        if total >= timeout:
            return "timeout", total, bound, ""
    return "unsat", total, horizon, ""


def solve_incremental(inst: Instance, horizon: int, timeout: int):
    """z3 Python API, push/pop across bounds, solver state (and lemmas) reused."""
    import time

    try:
        import z3
    except ImportError:
        return "MISSING_BINARY", 0.0, 0, "z3 python bindings not importable"

    semantics = MODE_TO_SMT[inst.mode]
    start = time.perf_counter()
    solver = z3.Solver()
    solver.set("timeout", int(timeout * 1000))
    with tempfile.TemporaryDirectory(prefix="rpn_inc_") as tmp:
        tmpdir = Path(tmp)
        for bound in range(1, horizon + 2):  # +1, same off-by-one as solve_iterdeepen
            smt2 = tmpdir / f"b{bound}.smt2"
            try:
                emit_smt2(inst, bound, None, smt2, remap_goals=True)
                formulas = z3.parse_smt2_file(str(smt2))
            except Exception as exc:  # noqa: BLE001
                return "ERROR", time.perf_counter() - start, bound, f"parse failed: {exc}"[:200]
            solver.push()
            solver.add(formulas)
            res = solver.check()
            elapsed = time.perf_counter() - start
            if res == z3.sat:
                return "sat", elapsed, bound, ""
            solver.pop()
            if elapsed >= timeout:
                return "timeout", elapsed, bound, ""
            if res == z3.unknown:
                return "unknown", elapsed, bound, str(solver.reason_unknown())[:120]
    return "unsat", time.perf_counter() - start, horizon, ""


def build_config_table(names: list[str], z3_bin: str | None, cvc5_bin: str | None,
                       logics: list[str]) -> list[dict]:
    table = []
    for name in names:
        if name == "z3_default":
            table.append({"config": name, "solver": "z3", "binary": z3_bin, "extra": [],
                          "logic": None, "drive": "oneshot"})
        elif name == "z3_tuned":
            table.append({"config": name, "solver": "z3", "binary": z3_bin,
                          "extra": ["smt.arith.solver=2", "smt.relevancy=0"],
                          "logic": None, "drive": "oneshot"})
        elif name == "cvc5_default":
            table.append({"config": name, "solver": "cvc5", "binary": cvc5_bin,
                          "extra": ["--lang=smt2"], "logic": None, "drive": "oneshot"})
        elif name == "iterdeepen":
            table.append({"config": name, "solver": "z3", "binary": z3_bin, "extra": [],
                          "logic": None, "drive": "iterdeepen"})
        elif name == "incremental":
            table.append({"config": name, "solver": "z3api", "binary": None, "extra": [],
                          "logic": None, "drive": "incremental"})
        elif name == "logics":
            for logic in logics:
                table.append({"config": f"logic_{logic}", "solver": "z3", "binary": z3_bin,
                              "extra": [], "logic": logic, "drive": "oneshot"})
        else:
            raise SystemExit(f"unknown config: {name}")
    return table


def merge(out_dir: Path) -> None:
    rows = []
    for shard_csv in sorted(out_dir.glob("smtconfig_shard_*.csv")):
        with shard_csv.open(newline="", encoding="utf-8") as fh:
            rows.extend(list(csv.DictReader(fh)))
    if not rows:
        raise SystemExit(f"no shard CSVs under {out_dir}")

    merged = out_dir / "smtconfig_all.csv"
    with merged.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)
    print(f"merged {len(rows)} rows -> {merged}\n")

    print(f"{'config':<16} {'mode':<10} {'h':>3} {'n':>6} {'sat':>6} {'to':>4} {'median s':>10} {'mean s':>10}")
    print("-" * 72)
    summary = []
    keys = sorted({(r["config"], r["mode"], int(r["horizon"] or 0)) for r in rows})
    for config, mode, horizon in keys:
        sub = [r for r in rows if r["config"] == config and r["mode"] == mode
               and int(r["horizon"] or 0) == horizon]
        solved = [float(r["seconds"]) for r in sub if r["status"] == "sat"]
        timeouts = sum(1 for r in sub if r["status"] == "timeout")
        med = statistics.median(solved) if solved else float("nan")
        mean = statistics.mean(solved) if solved else float("nan")
        print(f"{config:<16} {mode:<10} {horizon:>3} {len(sub):>6} {len(solved):>6} "
              f"{timeouts:>4} {med:>10.3f} {mean:>10.3f}")
        summary.append({"config": config, "mode": mode, "horizon": horizon, "n": len(sub),
                        "sat": len(solved), "timeout": timeouts,
                        "median_s": round(med, 4) if solved else "",
                        "mean_s": round(mean, 4) if solved else ""})

    with (out_dir / "smtconfig_summary.csv").open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=["config", "mode", "horizon", "n", "sat",
                                                "timeout", "median_s", "mean_s"])
        writer.writeheader()
        writer.writerows(summary)
    print("\nCompare the configs against the ASP medians from the main runs. "
          "If ASP leads across all of them, the baseline-strawman objection is closed.")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--merge", metavar="DIR")
    ap.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    ap.add_argument("--mode", choices=MODES, action="append")
    ap.add_argument("--horizon", type=int, action="append")
    ap.add_argument("--per-cell", type=int, default=3)
    ap.add_argument("--configs", default=",".join(DEFAULT_CONFIGS),
                    help="comma list from: " + ", ".join(DEFAULT_CONFIGS + ["logics"]))
    ap.add_argument("--logics", default="QF_LIA,QF_UFLIA,QF_AUFLIA",
                    help="used when 'logics' is among --configs")
    ap.add_argument("--timeout", type=int, default=600)
    ap.add_argument("--z3-bin", default=None)
    ap.add_argument("--cvc5-bin", default=None)
    ap.add_argument("--out", default=str(PROJECT_ROOT / "results" / "smtconfig"))
    ap.add_argument("--task-id", type=int, default=None)
    ap.add_argument("--num-tasks", type=int, default=None)
    args = ap.parse_args()

    if args.merge:
        merge(Path(args.merge))
        return 0

    modes = args.mode or MODES
    horizons = args.horizon or [10]
    names = [c.strip() for c in args.configs.split(",") if c.strip()]

    needs_z3 = any(n in ("z3_default", "z3_tuned", "iterdeepen", "logics") for n in names)
    needs_cvc5 = "cvc5_default" in names
    z3_bin = which_or_die("z3", args.z3_bin) if needs_z3 else None
    cvc5_bin = which_or_die("cvc5", args.cvc5_bin) if needs_cvc5 else None

    configs = build_config_table(names, z3_bin, cvc5_bin,
                                 [x.strip() for x in args.logics.split(",") if x.strip()])

    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks

    out_dir = Path(args.out)
    shard_csv = out_dir / f"smtconfig_shard_{task_id:04d}.csv"
    done = load_done_keys(shard_csv, ["config", "mode", "horizon", "name"])

    with tempfile.TemporaryDirectory(prefix="rpn_smtcfg_") as tmp:
        tmpdir = Path(tmp)
        for mode in modes:
            for horizon in horizons:
                pool = stratify(enumerate_instances(Path(args.benchmarks), mode, horizon),
                                args.per_cell)
                mine = shard(pool, task_id, num_tasks)
                print(f"[smtcfg] {mode} h{horizon}: {len(mine)} instances x {len(configs)} configs",
                      flush=True)
                batch = []
                for inst in mine:
                    for cfg in configs:
                        key = (cfg["config"], mode, str(horizon), inst.name)
                        if key in done:
                            continue
                        base = {
                            "config": cfg["config"], "solver": cfg["solver"],
                            "logic": cfg["logic"] or "", "drive": cfg["drive"],
                            "mode": mode, "horizon": horizon, "places": inst.places,
                            "rules": inst.rules, "bondtype": inst.bondtype,
                            "token_types": inst.token_types, "name": inst.name,
                        }
                        try:
                            if cfg["drive"] == "incremental":
                                status, secs, bound, note = solve_incremental(inst, horizon, args.timeout)
                                size = ""
                            elif cfg["drive"] == "iterdeepen":
                                status, secs, bound, note = solve_iterdeepen(
                                    cfg["binary"], cfg["extra"], inst, horizon,
                                    cfg["logic"], args.timeout, tmpdir)
                                size = ""
                            else:
                                smt2 = tmpdir / f"{cfg['config']}_{inst.name}.smt2"
                                # None = use the horizon the reachability file
                                # declares, matching what the main campaign runs.
                                size = emit_smt2(inst, None, cfg["logic"], smt2)
                                status, secs, note = solve_oneshot(
                                    cfg["binary"], cfg["extra"], smt2, args.timeout)
                                bound = horizon
                        except Exception as exc:  # noqa: BLE001
                            status, secs, bound, note, size = "ERROR", 0.0, 0, str(exc)[:200], ""
                        base.update({"status": status, "seconds": round(secs, 4),
                                     "bound_reached": bound, "smt2_bytes": size, "note": note})
                        batch.append(base)
                        if len(batch) >= 25:
                            append_csv(shard_csv, batch, FIELDS)
                            batch = []
                append_csv(shard_csv, batch, FIELDS)

    print(f"[smtcfg] wrote {shard_csv}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
