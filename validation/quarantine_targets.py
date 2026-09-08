#!/usr/bin/env python3
"""Move the reachability targets named in a purge manifest out of the way.

Why this is not an os.unlink one-liner.  On 2026-08-23 a deletion snippet built
the target path without the horizon prefix and removed the LEGACY filename
`reachability_nonCausal_<name>` alongside the h13 one.  At h13 the legacy name IS
h10's target, so 265 h10 targets were destroyed, there was no backup, and the Mac
copy had already drifted.  Two rules follow from that, and this script enforces
both:

  * every path must contain the horizon marker `_h<H>_`; anything else is a bug
    in the path construction and aborts the run before a single file moves;
  * nothing is deleted.  Files are MOVED to a timestamped quarantine directory,
    so a mistake costs a `mv` back rather than a regeneration campaign.

Usage
-----
  python validation/quarantine_targets.py --manifest results/purged_unsat_h16.csv \\
      --horizon 16                      # dry run, lists what it would move
  python validation/quarantine_targets.py --manifest results/purged_unsat_h16.csv \\
      --horizon 16 --apply
"""
from __future__ import annotations

import argparse
import csv
import shutil
import sys
import time
from pathlib import Path

TAG = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}


def target_path(bench: Path, row: dict, horizon: int, tag: str) -> Path:
    cell = (bench / "places_to_stop" / row["places"] / row["rules"]
            / row["bondtype"] / f"token_types_{row['token_types']}")
    return cell / f"reachability_{tag}_h{horizon}_{row['name']}"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--manifest", required=True)
    ap.add_argument("--horizon", type=int, required=True)
    ap.add_argument("--mode", default="NonCausal")
    ap.add_argument("--benchmarks", default="benchmarks")
    ap.add_argument("--quarantine", default=None)
    ap.add_argument("--apply", action="store_true")
    args = ap.parse_args()

    tag = TAG[args.mode.lower()]
    marker = f"_h{args.horizon}_"
    bench = Path(args.benchmarks)

    with open(args.manifest, newline="", errors="ignore") as fh:
        rows = [r for r in csv.DictReader(fh)
                if str(r.get("horizon", "")).strip() == str(args.horizon)]
    if not rows:
        print(f"manifest has no rows for horizon {args.horizon}")
        return 1

    paths, missing = [], 0
    for r in rows:
        p = target_path(bench, r, args.horizon, tag)
        # Refuse to proceed on any path lacking the horizon marker.  This is the
        # exact failure that cost 265 targets; it must abort, not warn.
        if marker not in p.name:
            print(f"FATAL: constructed path without {marker!r}: {p}", file=sys.stderr)
            return 2
        if p.exists():
            paths.append(p)
        else:
            missing += 1

    print(f"manifest rows for h{args.horizon}: {len(rows)}")
    print(f"targets present : {len(paths)}")
    print(f"already absent  : {missing}")
    for p in paths[:5]:
        print(f"   {p}")
    if len(paths) > 5:
        print(f"   ... and {len(paths) - 5} more")

    if not args.apply:
        print("\nDRY RUN - nothing moved.  Re-run with --apply.")
        return 0

    stamp = time.strftime("%Y%m%d_%H%M%S")
    qdir = Path(args.quarantine or f"results/quarantine_targets_h{args.horizon}_{stamp}")
    qdir.mkdir(parents=True, exist_ok=True)
    index = qdir / "index.csv"
    with index.open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["original_path", "quarantined_as"])
        for i, p in enumerate(paths):
            dest = qdir / f"{i:05d}__{p.name}"
            shutil.move(str(p), str(dest))
            w.writerow([str(p), str(dest)])

    print(f"\nmoved {len(paths)} targets -> {qdir}")
    print(f"index: {index}")
    print("restore with:")
    print(f"  python3 -c \"import csv,shutil;"
          f"[shutil.move(r[1],r[0]) for r in list(csv.reader(open('{index}')))[1:]]\"")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
