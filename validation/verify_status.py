#!/usr/bin/env python3
"""Check whether a reported SAT is actually a SAT.

Cross-validation compares the two encodings to each other, so a defect that only
one of them has shows up as a disagreement - but only when the solver happens to
return the offending witness.  This asks a stronger and simpler question of each
encoding on its own: take the witness it produced, replay it under the reference
semantics, and confirm BOTH that every step is legal AND that the target actually
holds at the end.

The second half is the part cross-validation misses.  On randomPN_24 (h10,
NonCausal) SMT returned SAT with a witness that the semantics accepts step by
step but that never reaches the goal: SMT relocated a token to p2 where the
semantics puts it at p4, and p2 happened to satisfy the target.  A wrong
relocation that lands on the goal turns into a false SAT, and no amount of
comparing SMT against ASP finds it unless ASP is asked about that exact path.

Control group
------------
ASP is measured the same way in the same run.  ASP's relocation defect was fixed
and its witnesses now conform to the semantics, so if ASP's rows come back
CONFIRMED_SAT across the board while SMT's do not, target_met is doing its job
and the SMT failures are real.  If BOTH encodings report unmet targets at similar
rates, suspect target_met itself before believing anything else here.

What this cannot see
--------------------
False UNSAT.  An encoding that wrongly refuses a reachable instance produces no
witness, so there is nothing to replay.  Detecting that needs the oracle to
search, which it does not do.

Causal mode is reported UNSUPPORTED: rpn_reference.py deliberately does not
implement causal reversal.

Usage
-----
  python validation/verify_status.py run --mode NonCausal --horizon 10 \\
      --per-cell 0 --out results/status_audit/h10

  python validation/verify_status.py summarize --out results/status_audit/h10
"""
from __future__ import annotations

import argparse
import csv
import sys
import time
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent / "running_experiments"))

import rpn_reference as ref  # noqa: E402

from _common import (  # noqa: E402
    MODES,
    PROJECT_ROOT,
    append_csv,
    enumerate_instances,
    load_done_keys,
    shard,
    slurm_shard_ids,
    stratify,
    which_or_die,
)
from check_action_path_agreement import run_asp, run_smt  # noqa: E402

FIELDS = [
    "mode", "horizon", "places", "rules", "bondtype", "token_types", "name",
    "model", "solver", "status", "seconds", "path_len",
    "ref_legal", "ref_fail_step", "ref_fail_reason",
    "target_met", "target_unmet", "verdict",
]


def judge(rpn, path) -> dict:
    """Replay a witness under the semantics and classify the reported SAT."""
    steps = list(ref.replay(rpn, path))
    bad = next(((ts, why) for ts, _a, ok, why, _s in steps if not ok), None)
    if bad is not None:
        return {
            "ref_legal": False,
            "ref_fail_step": bad[0],
            "ref_fail_reason": bad[1],
            "target_met": "",
            "target_unmet": "",
            "verdict": "FALSE_SAT_ILLEGAL_PATH",
        }

    final = steps[-1][4] if steps else ref.initial_state(rpn)
    if not rpn.targets:
        return {"ref_legal": True, "ref_fail_step": "", "ref_fail_reason": "",
                "target_met": "", "target_unmet": "", "verdict": "NO_TARGET_DECLARED"}

    met, unmet = ref.target_met(rpn, final)
    return {
        "ref_legal": True,
        "ref_fail_step": "",
        "ref_fail_reason": "",
        "target_met": met,
        "target_unmet": "; ".join(unmet),
        "verdict": "CONFIRMED_SAT" if met else "FALSE_SAT_TARGET_UNMET",
    }


def check_one(inst, solver: str, args, clingo_bin: str, z3_bin: str) -> dict:
    row = {
        "mode": inst.mode, "horizon": inst.horizon, "places": inst.places,
        "rules": inst.rules, "bondtype": inst.bondtype,
        "token_types": inst.token_types, "name": inst.name,
        "model": str(inst.model), "solver": solver,
    }

    start = time.perf_counter()
    if solver == "smt":
        res = run_smt(inst.model, inst.reachability, inst.mode,
                      Path(args.general_rules), z3_bin, args.timeout, get_model=True)
    else:
        res = run_asp(inst.model, inst.reachability, inst.mode, Path(args.asp_dir),
                      clingo_bin, args.timeout, False)
    row["seconds"] = round(time.perf_counter() - start, 3)
    row["status"] = res.status

    if res.status != "SAT":
        row["verdict"] = res.status
        return row
    if not res.path and inst.mode != "Causal":
        # SAT with an EMPTY action path is a legitimate answer: the target already
        # holds in the initial marking, so no transition needs to fire.  Treating it
        # as "no witness" hides an instance that still deserves checking - the empty
        # path is trivially legal, but the target claim is not.
        row["path_len"] = 0
        try:
            rpn = ref.parse_lp([str(inst.model), str(inst.reachability)])
            row.update(judge(rpn, []))
            if row["verdict"] == "CONFIRMED_SAT":
                row["verdict"] = "CONFIRMED_SAT_EMPTY_PATH"
            elif row["verdict"] == "FALSE_SAT_TARGET_UNMET":
                row["verdict"] = "FALSE_SAT_EMPTY_PATH_TARGET_UNMET"
        except Exception as exc:  # noqa: BLE001
            row["verdict"] = f"ORACLE_ERROR: {exc}"
        return row
    if inst.mode == "Causal":
        row["path_len"] = len(res.path)
        row["verdict"] = "UNSUPPORTED_BY_ORACLE"
        return row

    path = [(a.ts, a.kind, a.transition) for a in res.path]
    row["path_len"] = len(path)
    try:
        rpn = ref.parse_lp([str(inst.model), str(inst.reachability)])
        row.update(judge(rpn, path))
    except Exception as exc:  # noqa: BLE001
        row["verdict"] = f"ORACLE_ERROR: {exc}"
    return row


def cmd_run(args) -> int:
    clingo_bin = which_or_die("clingo", args.clingo_bin)
    z3_bin = which_or_die("z3", args.z3_bin)
    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks

    out_dir = Path(args.out)
    shard_csv = out_dir / f"status_shard_{task_id:04d}.csv"
    done = load_done_keys(shard_csv, ["mode", "horizon", "model", "solver"])

    solvers = args.solver or ["asp", "smt"]
    for mode in (args.mode or MODES):
        for horizon in (args.horizon or [10]):
            pool = enumerate_instances(Path(args.benchmarks), mode, horizon)
            pool = stratify(pool, args.per_cell)
            if args.limit is not None:
                pool = pool[: args.limit]
            mine = shard(pool, task_id, num_tasks)
            print(f"[status] {mode} h{horizon}: {len(mine)} instances on task {task_id}",
                  flush=True)
            batch = []
            for inst in mine:
                for solver in solvers:
                    if (mode, str(horizon), str(inst.model), solver) in done:
                        continue
                    row = check_one(inst, solver, args, clingo_bin, z3_bin)
                    batch.append(row)
                    print(f"  {solver:3} {inst.name:<16} {row['status']:<8} "
                          f"{row.get('verdict','')}", flush=True)
                    if len(batch) >= args.flush_every:
                        append_csv(shard_csv, batch, FIELDS)
                        batch = []
            append_csv(shard_csv, batch, FIELDS)

    print(f"[status] wrote {shard_csv}")
    return 0


def cmd_summarize(args) -> int:
    rows = []
    for f in sorted(Path(args.out).glob("status_shard_*.csv")):
        with f.open(newline="", errors="ignore") as fh:
            rows.extend(csv.DictReader(fh))
    if not rows:
        raise SystemExit(f"no shard CSVs under {args.out}")

    print(f"{len(rows)} rows\n")
    # Split by bond type: the two known relocation defects live in different
    # regions (bonded component relocation vs the reversing transition competing
    # on a pre-retraction history) and a pooled rate hides both.
    per = defaultdict(Counter)
    for r in rows:
        per[(r["solver"], r["mode"], r["horizon"], r["bondtype"])][r["verdict"]] += 1

    print(f"{'solver':<7}{'mode':<11}{'h':>3} {'bonds':<9} {'SAT':>6} {'confirmed':>10} "
          f"{'unmet':>7} {'illegal':>8}  {'false%':>7}")
    print("-" * 76)
    for key in sorted(per):
        c = per[key]
        conf = c["CONFIRMED_SAT"]
        unmet = c["FALSE_SAT_TARGET_UNMET"]
        illegal = c["FALSE_SAT_ILLEGAL_PATH"]
        sat = conf + unmet + illegal
        pct = 100.0 * (unmet + illegal) / sat if sat else 0.0
        print(f"{key[0]:<7}{key[1]:<11}{key[2]:>3} {key[3]:<9} {sat:>6} {conf:>10} "
              f"{unmet:>7} {illegal:>8}  {pct:>6.2f}%")

    bad = [r for r in rows if r["verdict"].startswith("FALSE_SAT")]
    if bad:
        print(f"\n!! {len(bad)} reported SAT results are not SAT")
        out = Path(args.out) / "false_sat.csv"
        with out.open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
            w.writeheader()
            w.writerows(bad)
        print(f"   wrote {out}")
        for r in bad[:10]:
            print(f"   {r['solver']:3} {r['mode']:<10} {r['bondtype']:<9} "
                  f"{Path(r['model']).name:<16} {r['verdict']:<26} "
                  f"{(r['target_unmet'] or r['ref_fail_reason'])[:40]}")

        asp_bad = {(r["mode"], r["model"]) for r in bad if r["solver"] == "asp"}
        smt_bad = {(r["mode"], r["model"]) for r in bad if r["solver"] == "smt"}
        both = asp_bad & smt_bad
        if not asp_bad:
            print("\n   ASP: zero false SAT -> target_met is behaving and the SMT "
                  "failures are SMT's own.")
        elif both:
            print(f"\n   {len(both)} instances fail for BOTH encodings -> almost certainly"
                  " CONTAMINATED TARGETS, not solver defects.")
            print("   ProduceReachabilities generates each target by solving the model"
                  " with the ASP encoding under test and recording the final marking,")
            print("   so a target encodes wherever that encoding put the tokens. Where"
                  " the encoding's relocation disagrees with Definition 21, the target")
            print("   names a state that is unreachable under the semantics and the"
                  " instance is correctly UNSAT. Regenerate targets after fixing the")
            print("   encodings; until then these rows measure benchmark contamination,"
                  " not solver correctness.")
        smt_only = smt_bad - asp_bad
        if smt_only:
            print(f"   {len(smt_only)} instances fail for SMT only -> SMT-specific defect.")
    else:
        print("\nevery reported SAT was confirmed against the semantics")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    ap.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    ap.add_argument("--general-rules", default=str(PROJECT_ROOT / "asp" / "general_rules.lp"))
    ap.add_argument("--clingo-bin", default=None)
    ap.add_argument("--z3-bin", default=None)
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--out", default=str(PROJECT_ROOT / "results" / "status_audit"))
    sub = ap.add_subparsers(dest="cmd", required=True)

    r = sub.add_parser("run")
    r.add_argument("--mode", choices=MODES, action="append")
    r.add_argument("--horizon", type=int, action="append")
    r.add_argument("--solver", choices=["asp", "smt"], action="append")
    r.add_argument("--per-cell", type=int, default=0, help="0 = every instance")
    r.add_argument("--limit", type=int, default=None)
    r.add_argument("--flush-every", type=int, default=20)
    r.add_argument("--task-id", type=int, default=None)
    r.add_argument("--num-tasks", type=int, default=None)
    r.set_defaults(fn=cmd_run)

    s = sub.add_parser("summarize")
    s.set_defaults(fn=cmd_summarize)

    args = ap.parse_args()
    return args.fn(args)


if __name__ == "__main__":
    raise SystemExit(main())
