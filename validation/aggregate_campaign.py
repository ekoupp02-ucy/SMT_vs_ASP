#!/usr/bin/env python3
"""Collapse the campaign trees into one gzipped CSV, one row per instance.

The OUTPUT_compare_h* trees are thousands of small files spread over four
horizons, two solvers, three modes and 960 cells each - fine for a runner
appending results, useless for plotting. This walks them once and writes a single
table with the cell coordinates recovered from the directory path, so figures can
be built locally without moving the tree.

Columns: solver, mode, horizon, places, rules, bondtype, token_types, name,
status, prep_s, solve_s, total_s

prep and solve are kept separate on purpose: for ASP prep is grounding and for
SMT it is formula construction, and the split between them is a result in its own
right rather than an implementation detail.

Usage
-----
  python validation/aggregate_campaign.py --out results/campaign_all.csv.gz
  python validation/aggregate_campaign.py --solver ASP --out results/campaign_asp.csv.gz
"""
from __future__ import annotations

import argparse
import csv
import glob
import gzip
import os
import re
import sys
from collections import Counter

FIELDS = ["solver", "mode", "horizon", "places", "rules", "bondtype",
          "token_types", "name", "status", "prep_s", "solve_s", "total_s"]

# .../OUTPUT_compare_h13/ASP/auto/places_to_stop/Causal/50/r1_r2_r3/bonds/token_types_6_bonds_performance_detailed.csv
PATH_RE = re.compile(
    r"OUTPUT_compare_h(?P<horizon>\d+)[^/]*/(?P<solver>ASP|SMT)/.*?/places_to_stop/"
    r"(?P<mode>Forward|Causal|NonCausal)/(?P<places>\d+)/(?P<rules>[^/]+)/"
    r"(?P<bondtype>bonds|no_bonds)/token_types_(?P<tt>\d+)_")


def num(v):
    try:
        return float(v)
    except (TypeError, ValueError):
        return ""


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--roots", nargs="*", default=None,
                    help="default: every OUTPUT_compare_h* in the cwd")
    ap.add_argument("--solver", default=None, choices=["ASP", "SMT"])
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    roots = args.roots or sorted(glob.glob("OUTPUT_compare_h*"))
    if not roots:
        print("no OUTPUT_compare_h* directories found", file=sys.stderr)
        return 2

    seen = Counter()
    skipped = 0
    n = 0
    opener = gzip.open if args.out.endswith(".gz") else open
    with opener(args.out, "wt", newline="", encoding="utf-8") as out:
        w = csv.DictWriter(out, fieldnames=FIELDS)
        w.writeheader()
        for root in roots:
            for dirpath, _, files in os.walk(root):
                for fn in files:
                    if not fn.endswith("_performance_detailed.csv"):
                        continue
                    p = os.path.join(dirpath, fn)
                    m = PATH_RE.search(p)
                    if not m:
                        skipped += 1
                        continue
                    if args.solver and m.group("solver") != args.solver:
                        continue
                    try:
                        fh = open(p, newline="", errors="ignore")
                    except OSError:
                        skipped += 1
                        continue
                    with fh:
                        for r in csv.DictReader(fh):
                            if not r.get("Filename"):
                                continue
                            w.writerow({
                                "solver": m.group("solver"),
                                "mode": m.group("mode"),
                                "horizon": int(m.group("horizon")),
                                "places": int(m.group("places")),
                                "rules": m.group("rules"),
                                "bondtype": m.group("bondtype"),
                                "token_types": int(m.group("tt")),
                                "name": r.get("Filename", ""),
                                "status": (r.get("Status") or "").strip(),
                                "prep_s": num(r.get("PrepTime(s)")),
                                "solve_s": num(r.get("SolveTime(s)")),
                                "total_s": num(r.get("TotalTime(s)")),
                            })
                            n += 1
                            seen[(m.group("solver"), m.group("mode"),
                                  int(m.group("horizon")))] += 1

    print(f"wrote {n} rows -> {args.out}   ({skipped} files skipped)")
    print(f"{'solver':<7}{'mode':<11}{'h':>4}{'rows':>9}")
    for k in sorted(seen):
        print(f"{k[0]:<7}{k[1]:<11}{k[2]:>4}{seen[k]:>9}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
