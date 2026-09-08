#!/usr/bin/env python3
"""Re-run the cross-validation on named instances, under the current encodings.

crossvalidate_encodings.py samples cells; there is no way to ask it about one
instance. That is what is needed when a single disagreement survives a sweep and
has to be either reproduced or shown to belong to a superseded encoding.

The one open case: randomPN_8, out-of-causal, 20 places, bonds, 22 token types.
It appears in results/crossval_final (written 1 Sep 18:38) with
asp_path_accepted_by_smt=UNSAT - a path ASP produced and SMT rejected. The
encoding is dated 1 Sep 18:23, fifteen minutes earlier, so that run may or may
not have used it. results/crossval_v3, which post-dates the encoding by days,
contains no such rejection in 4,678 instances. Re-running the instance settles
which encoding produced the disagreement instead of inferring it from timestamps.

Usage
-----
  python validation/recheck_instance.py \\
      benchmarks/places_to_stop/20/r1_r2_r3_r4_r5_r6/bonds/token_types_22/randomPN_8.lp \\
      --mode NonCausal --horizon 10
"""
from __future__ import annotations

import argparse
import shutil
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _common import PROJECT_ROOT, Instance  # noqa: E402
from crossvalidate_encodings import classify, run_checker  # noqa: E402

TAG = {"Forward": "forward", "Causal": "causal", "NonCausal": "nonCausal"}


def reachability_for(model: Path, mode: str, horizon: int) -> Path | None:
    """Same rule the campaign runner uses: h10 has no horizon in the filename."""
    tag = TAG[mode]
    cands = ([model.with_name(f"reachability_{tag}_{model.name}")] if horizon == 10
             else [model.with_name(f"reachability_{tag}_h{horizon}_{model.name}")])
    for c in cands:
        if c.exists():
            return c
    return None


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("models", nargs="+")
    ap.add_argument("--mode", default="NonCausal",
                    choices=["Forward", "Causal", "NonCausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--timeout", type=int, default=1800,
                    help="generous on purpose: a timeout here proves nothing")
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--asp-dir", default=None)
    ap.add_argument("--exhaustive", action="store_true")
    args = ap.parse_args()

    insts = []
    for m in args.models:
        model = Path(m)
        if not model.exists():
            print(f"missing model: {model}", file=sys.stderr)
            return 2
        reach = reachability_for(model, args.mode, args.horizon)
        if reach is None:
            print(f"no target for {model.name} at h{args.horizon} "
                  f"({args.mode})", file=sys.stderr)
            return 2
        parts = model.parts
        j = parts.index("places_to_stop")
        insts.append(Instance(
            mode=args.mode, horizon=args.horizon, places=parts[j + 1],
            rules=parts[j + 2], bondtype=parts[j + 3],
            token_types=parts[j + 4].split("_")[-1],
            name=model.name, model=str(model), reachability=str(reach)))
        print(f"  {model.name}  <-  {reach.name}")

    work = Path(tempfile.mkdtemp(prefix="recheck_"))
    try:
        rows = run_checker(insts, args.mode, args.horizon, args.timeout,
                           args.clingo_bin, args.z3_bin, args.exhaustive,
                           work, asp_dir=args.asp_dir)
    finally:
        shutil.rmtree(work, ignore_errors=True)

    print()
    verdicts = []
    for r in rows:
        v = classify(r)
        verdicts.append(v)
        print(f"{r.get('name')}")
        print(f"  outcome                    {r.get('outcome')}")
        print(f"  asp_status / smt_status    {r.get('asp_status')} / "
              f"{r.get('smt_status')}")
        print(f"  asp_path_accepted_by_smt   {r.get('asp_path_accepted_by_smt')}")
        print(f"  smt_path_accepted_by_asp   {r.get('smt_path_accepted_by_asp')}")
        if r.get("note"):
            print(f"  note                       {r.get('note')}")
        print(f"  -> {v.upper()}")

    if "disagree" in verdicts:
        print("\nREPRODUCED under the current encodings. This is a live defect "
              "and outranks everything else.")
        return 1
    print("\nNot reproduced. The earlier rejection belongs to a superseded "
          "encoding; the current pair agrees on this instance.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
