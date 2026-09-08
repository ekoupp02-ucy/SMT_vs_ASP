#!/usr/bin/env python3
"""Replay both encodings' witness paths through the reference semantics.

When ASP and SMT disagree about whether a path is legal, neither is authority -
they are two implementations of the same definitions by the same author, and this
week they twice agreed while both were wrong.  rpn_reference.py is a third,
independent implementation, so it is what decides.

For each disagreeing instance this replays the ASP path and the SMT path and
reports which the oracle accepts:

  ASP path accepted, SMT path rejected  -> the SMT encoding admits an illegal trace
  SMT path accepted, ASP path rejected  -> the ASP encoding admits an illegal trace
  both accepted                         -> the REJECTING encoding is too strict;
                                           the path is legal and it refused it
  neither accepted                      -> both encodings are wrong, or the target
                                           is unreachable and both found nothing

"both accepted" is the most likely outcome and the least intuitive: encoding X
rejecting a path that the semantics permits is over-strictness in X, not a bug in
whichever encoding produced the path.

Usage
-----
  python validation/adjudicate_disagreements.py --json /tmp/disagree.json
  python validation/adjudicate_disagreements.py --crossval results/crossval_r3
"""
from __future__ import annotations

import argparse
import csv
import glob
import json
import subprocess
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
REF = HERE / "rpn_reference.py"


def collect(crossval_dir: Path) -> list[dict]:
    out = []
    for f in glob.glob(str(crossval_dir / "work_*" / "checker_*.csv")):
        try:
            with open(f, newline="", errors="ignore") as fh:
                for r in csv.DictReader(fh):
                    if r.get("asp_accepts_smt_path") == "UNSAT" \
                       or r.get("smt_accepts_asp_path") == "UNSAT":
                        out.append(r)
        except OSError:
            pass
    return out


def replay(model: str, reach: str, path: str) -> tuple[str, str]:
    """Returns (ACCEPTED|REJECTED|ERROR, detail)."""
    if not path:
        return "NO_PATH", ""
    try:
        proc = subprocess.run(
            [sys.executable, str(REF), "replay",
             "--model", model, "--reachability", reach, "--path", path],
            capture_output=True, text=True, timeout=600)
    except subprocess.TimeoutExpired:
        return "TIMEOUT", ""
    text = proc.stdout
    if "path: ACCEPTED" in text:
        met = "target: MET" in text
        return "ACCEPTED", "target MET" if met else "target NOT MET"
    for line in text.splitlines():
        if "rejected" in line.lower() or "illegal" in line.lower():
            return "REJECTED", line.strip()[:100]
    return ("REJECTED", "") if text else ("ERROR", (proc.stderr or "")[-120:])


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--json", default=None, help="rows dumped from the crossval CSVs")
    ap.add_argument("--crossval", default=None, help="crossval output dir to scan")
    args = ap.parse_args()

    if args.json:
        rows = json.loads(Path(args.json).read_text())
    elif args.crossval:
        rows = collect(Path(args.crossval))
    else:
        raise SystemExit("give --json or --crossval")

    print(f"{len(rows)} disagreeing instances\n")
    verdicts = Counter()
    for r in rows:
        model, reach = r.get("model", ""), r.get("reachability", "")
        a_out, a_det = replay(model, reach, r.get("asp_path", ""))
        s_out, s_det = replay(model, reach, r.get("smt_path", ""))

        if a_out == "ACCEPTED" and s_out == "ACCEPTED":
            # Both traces are legal, so whichever encoding said UNSAT is too strict.
            culprit = "SMT too strict" if r.get("smt_accepts_asp_path") == "UNSAT" \
                      else "ASP too strict"
        elif a_out == "ACCEPTED" and s_out == "REJECTED":
            culprit = "SMT ADMITS ILLEGAL PATH"
        elif s_out == "ACCEPTED" and a_out == "REJECTED":
            culprit = "ASP ADMITS ILLEGAL PATH"
        else:
            culprit = f"unclear ({a_out}/{s_out})"
        verdicts[culprit] += 1

        short = model.split("places_to_stop/")[-1] if "places_to_stop/" in model else model
        print(f"{culprit}")
        print(f"   {short}")
        print(f"   oracle on ASP path: {a_out} {a_det}")
        print(f"   oracle on SMT path: {s_out} {s_det}\n")

    print("=" * 60)
    for k, v in verdicts.most_common():
        print(f"  {v:>4}  {k}")
    print("\n'too strict' means the path is legal and one encoding refused it -")
    print("over-approximation of the constraints, not an unsound trace.")
    print("'ADMITS ILLEGAL PATH' is the serious one: that encoding accepts a run")
    print("the semantics forbids, so its SAT answers cannot be trusted.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
