#!/usr/bin/env python3
"""Rows written since the last call, as a rate and an ETA.

`LAST UPDATE` tells you something happened; it does not tell you whether the
campaign will finish tonight or on Thursday.  This snapshots the row count per
(solver, mode, horizon), diffs it against the previous snapshot, and reports
rows/min plus a projected completion time.

The first call only records a baseline - a rate needs two points.  Run it again a
few minutes later.

  python validation/progress_rate.py              # delta since last call
  python validation/progress_rate.py --reset      # start a fresh baseline
  watch -n 300 'python validation/progress_rate.py'
"""
from __future__ import annotations

import argparse
import csv
import glob
import json
import time
from collections import defaultdict
from pathlib import Path

SNAP = Path("results/.progress_snapshot.json")
TARGET = 48000


def collect() -> dict[str, int]:
    counts: dict[str, int] = defaultdict(int)
    for f in glob.glob("OUTPUT_compare_h*/**/*_performance_detailed.csv", recursive=True):
        norm = f.replace("\\", "/")
        if "/places_to_stop/" not in norm:
            continue
        try:
            horizon = norm.split("OUTPUT_compare_h")[1].split("/")[0].split("_")[0]
            mode = norm.split("/places_to_stop/")[1].split("/")[0]
        except IndexError:
            continue
        try:
            with open(f, newline="", errors="ignore") as fh:
                for row in csv.DictReader(fh):
                    solver = (row.get("Solver") or "?").strip()
                    counts[f"h{horizon} {solver} {mode}"] += 1
        except OSError:
            continue
    return dict(counts)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--reset", action="store_true", help="discard the old baseline")
    ap.add_argument("--target", type=int, default=TARGET)
    args = ap.parse_args()

    now = time.time()
    counts = collect()

    prev = None
    if SNAP.exists() and not args.reset:
        try:
            prev = json.loads(SNAP.read_text())
        except Exception:
            prev = None

    SNAP.parent.mkdir(parents=True, exist_ok=True)
    SNAP.write_text(json.dumps({"t": now, "counts": counts}))

    if prev is None:
        print(f"baseline recorded for {len(counts)} cells at "
              f"{time.strftime('%H:%M:%S')}.  Run again in a few minutes.")
        return 0

    dt = (now - prev["t"]) / 60.0
    if dt <= 0:
        print("no time elapsed since the last snapshot")
        return 0

    print(f"interval: {dt:.1f} min\n")
    print(f"{'CELL':<26}{'ROWS':>9}{'NEW':>8}{'ROWS/MIN':>10}{'REMAINING':>11}{'ETA':>12}")
    print("-" * 76)

    total_new = 0
    for key in sorted(set(counts) | set(prev["counts"])):
        cur = counts.get(key, 0)
        was = prev["counts"].get(key, 0)
        new = cur - was
        total_new += max(0, new)
        rate = new / dt
        remaining = max(0, args.target - cur)
        if new > 0 and remaining:
            mins = remaining / rate
            eta = f"{mins/60:.1f} h" if mins >= 60 else f"{mins:.0f} min"
        elif not remaining:
            eta = "done"
        else:
            eta = "-"
        print(f"{key:<26}{cur:>9}{new:>8}{rate:>10.1f}{remaining:>11}{eta:>12}")

    print(f"\ntotal new rows: {total_new}  ({total_new/dt:.1f}/min overall)")
    print("\nETA assumes the current rate holds.  It will not: large nets are slower,")
    print("and cells are processed roughly in size order, so expect the rate to fall.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
