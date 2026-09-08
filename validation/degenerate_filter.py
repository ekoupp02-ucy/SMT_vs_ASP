#!/usr/bin/env python3
"""Recompute the campaign headline numbers with degenerate instances removed.

An instance is degenerate when its target already holds in the initial marking:
the campaign records it as SAT with an ordinary runtime, but no reachability
question was asked. degenerate_targets.py identifies these by name, so removing
their effect is a filter over the aggregated campaign table - arithmetically the
same as never having run them, and free, where a recampaign is weeks.

This prints both columns, kept and filtered, side by side. Reporting the pair is
the point: a benchmark set quietly pruned of awkward instances invites the
question of what else was pruned, whereas "1.5% are degenerate and here is the
difference it makes" is checkable.

Join key is (mode, places, rules, bondtype, token_types, name), verified against
pulled/campaign_all.csv.gz.

Usage
-----
  python validation/degenerate_filter.py \\
      --campaign pulled/campaign_all.csv.gz \\
      --degenerate results/degenerate/*.csv \\
      --out results/campaign_nondegenerate.csv.gz
"""
from __future__ import annotations

import argparse
import csv
import gzip
import statistics
import sys
from collections import defaultdict
from pathlib import Path

MODE = {"forward": "Forward", "causal": "Causal", "noncausal": "NonCausal"}


def opener(p, mode="rt"):
    return gzip.open(p, mode, encoding="utf-8", newline="") \
        if str(p).endswith(".gz") else open(p, mode, encoding="utf-8", newline="")


def load_exclusions(paths, field):
    """Set of join keys whose instance is degenerate under `field`."""
    ex = set()
    for p in paths:
        with open(p, newline="", errors="ignore") as fh:
            for r in csv.DictReader(fh):
                if r.get(field) != "1":
                    continue
                ex.add((MODE.get(r["mode"], r["mode"]), r["places"], r["rules"],
                        r["bondtype"], r["token_types"],
                        Path(r["model"]).name))
    return ex


def key(r):
    return (r["mode"], r["places"], r["rules"], r["bondtype"],
            r["token_types"], r["name"])


def med(v):
    return statistics.median(v) if v else None


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--campaign", required=True)
    ap.add_argument("--degenerate", nargs="+", required=True)
    ap.add_argument("--field", default="target_at_0",
                    choices=["target_at_0", "dead_at_0"],
                    help="which degeneracy to exclude on")
    ap.add_argument("--out", help="write the filtered table here (optional)")
    args = ap.parse_args()

    ex = load_exclusions(args.degenerate, args.field)
    print(f"{len(ex)} degenerate instances ({args.field})\n")

    kept = defaultdict(list)
    allr = defaultdict(list)
    kept_ok = defaultdict(int)
    all_ok = defaultdict(int)
    n_in = n_drop = 0

    out_fh = w = None
    with opener(args.campaign) as fh:
        rd = csv.DictReader(fh)
        if args.out:
            Path(args.out).parent.mkdir(parents=True, exist_ok=True)
            out_fh = opener(args.out, "wt")
            w = csv.DictWriter(out_fh, fieldnames=rd.fieldnames)
            w.writeheader()
        for r in rd:
            n_in += 1
            g = (r["solver"], r["mode"], int(r["horizon"]))
            try:
                t = float(r["total_s"])
            except (TypeError, ValueError):
                t = None
            ok = r["status"] in ("SAT", "UNSAT")
            all_ok[g] += ok
            if t is not None and ok:
                allr[g].append(t)
            if key(r) in ex:
                n_drop += 1
                continue
            kept_ok[g] += ok
            if t is not None and ok:
                kept[g].append(t)
            if w:
                w.writerow(r)
    if out_fh:
        out_fh.close()
        print(f"wrote {n_in - n_drop} rows -> {args.out}")

    print(f"campaign rows {n_in}, dropped {n_drop} "
          f"({100*n_drop/n_in:.2f}%)\n")
    hdr = (f"{'solver':<7}{'mode':<11}{'h':>4}{'n_all':>9}{'n_kept':>9}"
           f"{'med_all':>10}{'med_kept':>10}{'delta':>9}")
    print(hdr)
    print("-" * len(hdr))
    for g in sorted(allr):
        a, k = med(allr[g]), med(kept[g])
        d = f"{100*(k-a)/a:+.2f}%" if a and k else "-"
        print(f"{g[0]:<7}{g[1]:<11}{g[2]:>4}{len(allr[g]):>9}{len(kept[g]):>9}"
              f"{a if a is None else round(a,3):>10}"
              f"{k if k is None else round(k,3):>10}{d:>9}")

    print("\nIf every delta is well under a percent, the degeneracies do not "
          "affect the reported medians and one sentence in the paper covers it.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
