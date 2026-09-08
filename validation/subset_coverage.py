#!/usr/bin/env python3
"""Report target coverage against the SUBSET you actually need, not all 48,000.

Why this exists.  The raw progress table counts every net the generator ever
emitted, so it reports 70% on h19 nonCausal with 14,394 files to go.  But the
comparison was scoped to a fixed stratified subset (select_subset.py), and the
subset was drawn before the hard tail was reached - so coverage ON THE SUBSET is
typically far higher than the headline number.

The residual is survivorship-biased: every easy instance finished long ago, so
what remains is exactly the set that previously timed out or backtracked.  The
per-file cost is now much higher than the average, and the completion rate keeps
falling.  Waiting for 100% of the full population does not converge.  Waiting for
100% of the subset usually already happened.

This prints, per (mode, horizon), how much of the subset has a target - and, when
something IS missing, which cells it sits in, so a short targeted rerun can close
the gap instead of a campaign-wide one.

Usage
-----
  # coverage for one cell
  python validation/subset_coverage.py --subset results/subset_10.txt \\
      --mode NonCausal --horizon 19

  # the whole grid at once
  python validation/subset_coverage.py --subset results/subset_10.txt --all

  # write the missing subset targets out, for a targeted regeneration
  python validation/subset_coverage.py --subset results/subset_10.txt \\
      --mode NonCausal --horizon 19 --out results/targets_h19_nc_subset_missing.txt
"""
from __future__ import annotations

import argparse
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _common import PROJECT_ROOT, derive_reachability  # noqa: E402

MODES = ["Forward", "Causal", "NonCausal"]
HORIZONS = [10, 13, 16, 19]

_PATH_RE = None


def load_subset(path: Path) -> list[Path]:
    out = []
    for line in path.read_text().splitlines():
        line = line.strip()
        if not line:
            continue
        p = Path(line)
        out.append(p if p.is_absolute() else (PROJECT_ROOT / p))
    return out


def cell_of(model: Path) -> tuple:
    """(places, rules, bondtype, token_types) read off the path."""
    parts = model.parent.parts
    try:
        i = parts.index("places_to_stop")
    except ValueError:
        return ("?", "?", "?", "?")
    seg = parts[i + 1:]
    if len(seg) < 4:
        return ("?", "?", "?", "?")
    tt = seg[3].replace("token_types_", "")
    return (seg[0], seg[1], seg[2], tt)


def coverage(models: list[Path], mode: str, horizon: int):
    have, missing = [], []
    for m in models:
        if not m.exists():
            missing.append(m)
            continue
        (have if derive_reachability(m, mode, horizon).exists() else missing).append(m)
    return have, missing


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--subset", required=True, help="output of select_subset.py")
    ap.add_argument("--mode", choices=MODES)
    ap.add_argument("--horizon", type=int)
    ap.add_argument("--all", action="store_true", help="every mode x horizon")
    ap.add_argument("--out", default=None, help="write missing MODEL paths here")
    ap.add_argument("--show-cells", type=int, default=12,
                    help="how many short cells to list (0 = none)")
    args = ap.parse_args()

    models = load_subset(Path(args.subset))
    absent = [m for m in models if not m.exists()]
    print(f"subset: {len(models)} nets from {args.subset}")
    if absent:
        print(f"  WARNING: {len(absent)} subset models do not exist on disk")
    print()

    if args.all:
        print(f"{'MODE':<11}{'H':>4}{'HAVE':>9}{'NEED':>8}{'':>3}{'%':>7}{'MISSING':>10}")
        print("-" * 54)
        for mode in MODES:
            for h in HORIZONS:
                have, miss = coverage(models, mode, h)
                pct = 100 * len(have) / len(models) if models else 0
                flag = "  <-- done" if not miss else ""
                print(f"{mode:<11}{h:>4}{len(have):>9}{len(models):>8}{'':>3}"
                      f"{pct:>6.1f}%{len(miss):>10}{flag}")
        print("\nRead: these percentages are what the comparison actually needs.")
        print("The headline 48,000-file numbers include nets outside the subset.")
        return 0

    if not (args.mode and args.horizon):
        raise SystemExit("give --mode and --horizon, or --all")

    have, miss = coverage(models, args.mode, args.horizon)
    pct = 100 * len(have) / len(models) if models else 0
    print(f"{args.mode} h{args.horizon}: {len(have)}/{len(models)} ({pct:.1f}%), "
          f"{len(miss)} missing")

    if miss and args.show_cells:
        by_cell = defaultdict(int)
        for m in miss:
            by_cell[cell_of(m)] += 1
        print(f"\nmissing concentrated in {len(by_cell)} cells:")
        for cell, n in sorted(by_cell.items(), key=lambda kv: -kv[1])[: args.show_cells]:
            places, rules, bond, tt = cell
            print(f"  {places:>4}p  {bond:<9} tt={tt:<4} {rules:<28} {n}")

    if args.out:
        out = Path(args.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text("\n".join(str(m) for m in miss) + ("\n" if miss else ""))
        print(f"\nwrote {len(miss)} missing model paths to {out}")
        print("Feed this to the generator to close the subset instead of the "
              "whole population.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
