#!/usr/bin/env python3
"""Check the one invariant that both ASP out-of-causal bugs violated.

A token occupies exactly one place at any instant.  Nothing about reversibility,
bonds or Definition 21 changes that - it is the base well-formedness condition of
a marking.  Yet:

  * randomPN_10: after reversal the component {a3,a9} held at BOTH its initial
    place p6 and the reversing transition's output place p15, because the orphan
    addBond rule was not exclusive with the relocTarget bottom branch;
  * randomPN_22: the chain a10-a12-a19 held at p5 and p12 at once, because
    relocTarget is per token and only a10 had a tokenOutArc from the claimant, so
    a12 and a19 fell through to the orphan rules and went elsewhere;
  * the h16 target generator rejected 5 instances with "token aN appears in
    multiple places", which we set aside as a sliding-window artifact.  It was
    this same defect.

Cross-validation found the first two only after days of compute, and only because
SMT happened to disagree.  This finds them in one clingo call per instance, with
no second solver and no oracle - if a model puts a token in two places, the
encoding is wrong, full stop.

Usage
-----
  python validation/check_token_uniqueness.py --instances FILE [--asp-dir asp]
  python validation/check_token_uniqueness.py --sample 200 --asp-dir asp_orphanfix
"""
from __future__ import annotations

import argparse
import csv
import random
import re
import shutil
import subprocess
import tempfile
import sys
import time
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent

ENCODING = {"forward": "forwardCycles.lp", "causal": "causalCycles.lp",
            "noncausal": "nonCausalCycles.lp"}
TAG = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}

HOLDS = re.compile(r"\bholds\(([^,()]+),([^,()]+),(\d+)\)")
BONDS = re.compile(r"\bholdsbonds\(([^,()]+),([^,()]+),([^,()]+),(\d+)\)")


def reach_for(model: Path, mode: str, horizon: int | None):
    tag = TAG[mode]
    cands = []
    if horizon:
        cands.append(model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"))
    cands.append(model.with_name(f"reachability_{tag}_{model.name}"))
    for c in cands:
        if c.exists():
            return c
    return None


def violations(model_text: str):
    """Return {(token, ts): {places}} for tokens in more than one place."""
    where = defaultdict(set)
    for p, q, ts in HOLDS.findall(model_text):
        where[(q, int(ts))].add(p)
    for p, q1, q2, ts in BONDS.findall(model_text):
        where[(q1, int(ts))].add(p)
        where[(q2, int(ts))].add(p)
    return {k: v for k, v in where.items() if len(v) > 1}


# Asking "is a duplication POSSIBLE" instead of "did this model have one".
#
# Sampling one model per instance only ever gives a lower bound: randomPN_26 and
# randomPN_24 returned OK at h10 under the defective encoding and still failed at
# h16, because the run clingo happened to pick did not take the branch.  Adding a
# constraint that DEMANDS a duplication turns the question into one clingo answers
# exactly: SAT means the encoding admits a token in two places on some run that
# still reaches the target, UNSAT means it cannot on any of them.
PROVE_PROGRAM = """
dup(Q,TS) :- holds(P1,Q,TS), holds(P2,Q,TS), P1 < P2.
dup(Q,TS) :- holdsbonds(P1,Q,_,TS), holdsbonds(P2,Q,_,TS), P1 < P2.
dup(Q,TS) :- holdsbonds(P1,_,Q,TS), holdsbonds(P2,_,Q,TS), P1 < P2.
dup(Q,TS) :- holds(P1,Q,TS), holdsbonds(P2,Q,_,TS), P1 != P2.
dup(Q,TS) :- holds(P1,Q,TS), holdsbonds(P2,_,Q,TS), P1 != P2.
anydup :- dup(_,_).
:- not anydup.
#show dup/2.
"""


def check(model: Path, mode: str, horizon: int, asp_dir: Path,
          clingo: str, timeout: int, prove_file: Path | None = None):
    reach = reach_for(model, mode, horizon)
    if reach is None:
        return "NO_TARGET", {}, 0.0
    cmd = [clingo, "--models=1", "--outf=0", "-V0", "--warn=none"]
    if mode in ("causal", "noncausal"):
        # match how cross-validation runs ASP; without it the search is narrower
        # than the semantics allows and some legal runs are never explored
        cmd += ["-c", "avoid_immediate_reverse=0"]
    cmd += [str(model), str(asp_dir / ENCODING[mode]), str(reach)]
    if prove_file is not None:
        cmd.append(str(prove_file))
    t0 = time.perf_counter()
    try:
        p = subprocess.run(cmd, timeout=timeout, capture_output=True, text=True)
    except subprocess.TimeoutExpired:
        return "TIMEOUT", {}, time.perf_counter() - t0
    secs = time.perf_counter() - t0
    out = p.stdout or ""
    if prove_file is not None:
        # UNSAT here is the GOOD answer: no run reaching the target can duplicate
        # a token.  SAT means the encoding admits one, whether or not any
        # particular solve happens to find it.
        if "UNSATISFIABLE" in out:
            return "PROVEN_CLEAN", {}, secs
        if "SATISFIABLE" not in out:
            return "ERROR", {}, secs
        return "ADMITS_DUPLICATE", violations(out), secs
    if "UNSATISFIABLE" in out:
        return "UNSAT", {}, secs
    if "SATISFIABLE" not in out:
        return "ERROR", {}, secs
    bad = violations(out)
    return ("VIOLATION" if bad else "OK"), bad, secs


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--instances", help="file of model .lp paths, one per line")
    ap.add_argument("--sample", type=int, default=0,
                    help="instead: sample N bonded models from benchmarks/")
    ap.add_argument("--benchmarks", default="benchmarks/places_to_stop")
    ap.add_argument("--mode", default="noncausal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--asp-dir", default="asp")
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--seed", type=int, default=20260831)
    ap.add_argument("--out", default=None)
    ap.add_argument("--prove", action="store_true",
                    help="ask whether a duplication is POSSIBLE (exact) rather "
                         "than whether one model happened to have it (lower bound)")
    args = ap.parse_args()

    prove_file = None
    if args.prove:
        prove_file = Path(tempfile.mkdtemp(prefix="prove_")) / "prove.lp"
        prove_file.write_text(PROVE_PROGRAM, encoding="utf-8")

    if args.instances:
        models = [Path(l.strip()) for l in open(args.instances)
                  if l.strip() and not l.startswith("#")]
    elif args.sample:
        # bonded cells only: the defect needs a surviving bond to show itself
        allm = sorted(Path(args.benchmarks).glob("*/*/bonds/*/randomPN_*.lp"))
        allm = [m for m in allm if not m.name.startswith("reachability")]
        random.Random(args.seed).shuffle(allm)
        models = allm[: args.sample]
    else:
        ap.error("give --instances FILE or --sample N")

    rows, bad_n = [], 0
    print(f"{len(models)} instances, mode={args.mode} h{args.horizon}, "
          f"encoding={args.asp_dir}\n", flush=True)
    for i, m in enumerate(models, 1):
        status, bad, secs = check(m, args.mode, args.horizon,
                                  Path(args.asp_dir), args.clingo_bin, args.timeout,
                                  prove_file)
        if status in ("VIOLATION", "ADMITS_DUPLICATE"):
            bad_n += 1
            detail = "; ".join(f"{q}@{ts} in {sorted(ps)}"
                               for (q, ts), ps in sorted(bad.items())[:3])
        else:
            detail = ""
        rows.append({"model": str(m), "status": status, "secs": round(secs, 2),
                     "detail": detail})
        flag = "   <-- TOKEN IN TWO PLACES" if status in ("VIOLATION", "ADMITS_DUPLICATE") else ""
        print(f"  [{i}/{len(models)}] {m.name:<18} {status:<10} {secs:>7.1f}s{flag}",
              flush=True)
        if detail:
            print(f"        {detail}", flush=True)

    if args.out:
        out = Path(args.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=["model", "status", "secs", "detail"])
            w.writeheader()
            w.writerows(rows)
        print(f"\n-> {out}")

    seen = defaultdict(int)
    for r in rows:
        seen[r["status"]] += 1
    print("\n" + "  ".join(f"{k}={v}" for k, v in sorted(seen.items())))
    print(f"\ninvariant violations: {bad_n} / {len(models)}")
    print("(any number above zero is an encoding bug, independent of SMT)")
    return 1 if bad_n else 0


if __name__ == "__main__":
    raise SystemExit(main())
