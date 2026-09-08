#!/usr/bin/env python3
"""What the cross-validation actually shows, separating disagreement from budget.

`classify()` in crossvalidate_encodings.py applies its own rule - that a timeout
is not a disagreement - only to STATUS_MISMATCH rows. The PATH_MISMATCH_*
outcomes fall through to "disagree" whether the forced-path check returned UNSAT
or simply ran out of time. On the h10 data that turns four timeouts on 100-place
nets into four apparent rejections, which is the difference between a claim of
agreement and a claim of a bug.

This re-reads the raw columns and applies the rule uniformly:

  agree         both sides answered and answered compatibly
  inconclusive  a side did not answer - TIMEOUT, UNKNOWN, ERROR, or blank -
                so nothing was compared
  disagree      both sides answered and contradicted each other, or one
                explicitly rejected a witness path the other produced

Only the third number bears on correctness, and it is the one that has to be
zero. The breakdown by status pair is printed too, because "1,111 status
mismatches" means nothing until it is split into ASP=SAT/SMT=TIMEOUT (harmless)
and ASP=SAT/SMT=UNSAT (fatal).

Usage
-----
  python validation/crossval_report.py results/crossval_v3 results/crossval_final
"""
from __future__ import annotations

import argparse
import csv
import glob
import os
import sys
from collections import Counter, defaultdict

NO_ANSWER = {"", "TIMEOUT", "UNKNOWN", "ERROR", "OOM", "NA", "MEMOUT",
             "CHECKER_NO_OUTPUT"}

PATH_COL = {
    "PATH_MISMATCH_ASP_PATH_REJECTED_BY_SMT": "asp_path_accepted_by_smt",
    "PATH_MISMATCH_SMT_PATH_REJECTED_BY_ASP": "smt_path_accepted_by_asp",
}


def verdict(r: dict):
    """(class, reason). class in agree / inconclusive / disagree."""
    out = (r.get("outcome") or "").strip()
    if out.startswith("AGREE"):
        return "agree", out
    if out in ("INCONCLUSIVE", "CHECKER_NO_OUTPUT"):
        return "inconclusive", out
    if out == "STATUS_MISMATCH":
        a = (r.get("asp_status") or "").strip().upper()
        s = (r.get("smt_status") or "").strip().upper()
        if a in NO_ANSWER or s in NO_ANSWER:
            return "inconclusive", f"status {a}/{s}"
        return "disagree", f"status {a}/{s}"
    col = PATH_COL.get(out)
    if col:
        v = (r.get(col) or "").strip().upper()
        if v in NO_ANSWER:
            return "inconclusive", f"{col}={v or 'blank'}"
        if v == "UNSAT":
            return "disagree", f"{col}=UNSAT"
        return "agree", f"{col}={v}"
    return "inconclusive", out or "unlabelled"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("dirs", nargs="+")
    ap.add_argument("--list-disagreements", action="store_true", default=True)
    args = ap.parse_args()

    for d in args.dirs:
        files = sorted(glob.glob(os.path.join(d, "*.csv")))
        rows = []
        for f in files:
            with open(f, newline="", errors="ignore") as fh:
                rows.extend(csv.DictReader(fh))
        if not rows:
            print(f"\n{d}: no rows")
            continue

        cls = Counter()
        reasons = defaultdict(Counter)
        bad = []
        for r in rows:
            c, why = verdict(r)
            cls[c] += 1
            reasons[c][why] += 1
            if c == "disagree":
                bad.append((r, why))

        n = len(rows)
        print(f"\n{'='*72}\n{d}   {n} instances, {len(files)} shards")
        for c in ("agree", "inconclusive", "disagree"):
            print(f"  {c:<13}{cls[c]:>7}  {100*cls[c]/n:5.1f}%")

        print("\n  why inconclusive (top 10)")
        for why, k in reasons["inconclusive"].most_common(10):
            print(f"    {k:>7}  {why}")

        if bad:
            print(f"\n  GENUINE DISAGREEMENTS: {len(bad)}")
            for r, why in bad:
                print(f"    {r.get('mode'):<10} h{r.get('horizon'):<3} "
                      f"{r.get('places'):>4}pl {r.get('bondtype'):<9} "
                      f"tt{r.get('token_types'):<3} {r.get('name'):<16} {why}")
                print(f"      {r.get('model')}")
        else:
            print("\n  GENUINE DISAGREEMENTS: 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
