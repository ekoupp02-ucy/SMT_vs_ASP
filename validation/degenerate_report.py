#!/usr/bin/env python3
"""Where the vacuous instances are, not just how many.

degenerate_targets.py reports a global rate. That rate is misleading on its own:
the instances are walked in directory order and the counters move in jumps, so
the degeneracies are concentrated in particular cells rather than spread evenly.
A cell at 15% matters even when the benchmark set as a whole sits near 1.5%,
because that cell's median and coverage figures are computed over instances a
sixth of which pose no question.

Prints the overall rate, then the breakdown by net size, rule set, bonds and
token types, and finally the worst individual cells.

Usage
-----
  python validation/degenerate_report.py results/degenerate/*.csv
"""
from __future__ import annotations

import argparse
import csv
import sys
from collections import defaultdict


def rate(n, d):
    return f"{100*n/d:5.2f}%" if d else "    -"


def group(rows, key, label, out=sys.stdout):
    buckets = defaultdict(lambda: [0, 0, 0])
    for r in rows:
        b = buckets[key(r)]
        b[0] += 1
        b[1] += r["target_at_0"] == "1"
        b[2] += r["dead_at_0"] == "1"
    print(f"\n{label:<16}{'n':>8}{'target@0':>12}{'dead@0':>10}", file=out)
    def sortkey(k):
        return (int(k) if str(k).isdigit() else 10**9, str(k))
    for k in sorted(buckets, key=sortkey):
        n, t, d = buckets[k]
        print(f"  {str(k):<14}{n:>8}{rate(t,n):>12}{rate(d,n):>10}", file=out)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("csvs", nargs="+")
    ap.add_argument("--top", type=int, default=15,
                    help="how many worst cells to list")
    ap.add_argument("--flag-above", type=float, default=None, metavar="PCT",
                    help="also write the cells above this degeneracy rate to "
                         "--flag-out, as a regeneration worklist")
    ap.add_argument("--flag-out", default="results/degenerate/rerun_cells.txt")
    args = ap.parse_args()

    rows = []
    for p in args.csvs:
        with open(p, newline="", errors="ignore") as fh:
            rows.extend(csv.DictReader(fh))
    if not rows:
        print("no rows", file=sys.stderr)
        return 2

    n = len(rows)
    t = sum(r["target_at_0"] == "1" for r in rows)
    d = sum(r["dead_at_0"] == "1" for r in rows)
    bad = sum(bool(r["note"]) for r in rows)
    print(f"instances                  {n}")
    print(f"target already true at t=0 {t:>7}  {rate(t,n)}")
    print(f"net deadlocked at t=0      {d:>7}  {rate(d,n)}")
    if bad:
        print(f"probe did not conclude     {bad:>7}  {rate(bad,n)}")

    group(rows, lambda r: r["mode"], "mode")
    group(rows, lambda r: r["places"], "places")
    group(rows, lambda r: r["bondtype"], "bonds")
    group(rows, lambda r: r["token_types"], "token types")
    group(rows, lambda r: r["rules"], "rule set")

    cells = defaultdict(lambda: [0, 0])
    for r in rows:
        k = (r["mode"], r["places"], r["rules"], r["bondtype"], r["token_types"])
        cells[k][0] += 1
        cells[k][1] += r["target_at_0"] == "1"
    ranked = sorted(((c[1]/c[0], c[1], c[0], k) for k, c in cells.items()
                     if c[0] >= 5), reverse=True)
    print(f"\nworst {args.top} cells by target@0 rate "
          f"(of {len(cells)} cells, min 5 instances)")
    print(f"  {'rate':>7}{'deg':>6}{'n':>6}  cell")
    for f, deg, tot, k in ranked[: args.top]:
        print(f"  {100*f:6.1f}%{deg:>6}{tot:>6}  {'/'.join(k)}")
    if ranked and ranked[0][0] == 0:
        print("  (none)")

    if args.flag_above is not None:
        thr = args.flag_above / 100.0
        hot = [(f, deg, tot, k) for f, deg, tot, k in ranked if f >= thr]
        import os
        os.makedirs(os.path.dirname(args.flag_out) or ".", exist_ok=True)
        with open(args.flag_out, "w") as fh:
            fh.write(f"# cells with target@0 rate >= {args.flag_above}%\n")
            fh.write("# mode places rules bondtype token_types "
                     "rate n_degenerate n_total\n")
            for f, deg, tot, k in hot:
                fh.write(f"{' '.join(k)} {100*f:.1f} {deg} {tot}\n")
        print(f"\n{len(hot)} cells at or above {args.flag_above}% "
              f"-> {args.flag_out}")
        if not hot:
            print("  nothing to regenerate; filtering alone is sufficient")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
