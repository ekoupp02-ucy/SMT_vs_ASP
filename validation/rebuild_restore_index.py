#!/usr/bin/env python3
"""Reconstruct a quarantine restore index from what is actually on disk.

quarantine_campaign.py wrote the index fresh on every invocation, so calling it
once per (solver, mode) left an index describing only the last tree moved. The
moves themselves are intact; only the record of them was lost.

The layout is deterministic, so the index can be rebuilt by walking it:

    <label>/<OUTPUT_tree>/<SOLVER>/<MODE>
        was
    <OUTPUT_tree>/<SOLVER>/auto/places_to_stop/<MODE>

Verifies each reconstructed source path is currently absent before recording it,
so a half-restored state cannot be silently overwritten.

Usage
-----
  python validation/rebuild_restore_index.py quarantine_16GB_20260908
  python validation/rebuild_restore_index.py quarantine_16GB_20260908 --apply
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

SOLVERS = {"ASP", "SMT"}
MODES = {"Forward", "Causal", "NonCausal"}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("label")
    ap.add_argument("--apply", action="store_true")
    args = ap.parse_args()

    root = Path(args.label)
    if not root.is_dir():
        print(f"no such quarantine: {root}", file=sys.stderr)
        return 2

    entries, occupied = [], []
    for tree in sorted(root.iterdir()):
        if not tree.is_dir() or not tree.name.startswith("OUTPUT_compare_h"):
            continue
        for solver in sorted(tree.iterdir()):
            if solver.name not in SOLVERS:
                continue
            for mode in sorted(solver.iterdir()):
                if mode.name not in MODES:
                    continue
                original = (Path(tree.name) / solver.name / "auto" /
                            "places_to_stop" / mode.name)
                n = sum(1 for _ in mode.rglob("*_performance_detailed.csv"))
                entries.append({"original": str(original),
                                "moved_to": str(mode), "cells": n})
                if original.exists():
                    occupied.append(str(original))

    print(f"{'cells':>7}  moved_to -> original")
    for e in entries:
        print(f"{e['cells']:>7}  {e['moved_to']}\n         -> {e['original']}")
    print(f"\n{len(entries)} trees, "
          f"{sum(e['cells'] for e in entries)} cell files")

    if occupied:
        print(f"\nWARNING: {len(occupied)} original path(s) already exist; a "
              f"restore would refuse them:")
        for o in occupied[:5]:
            print(f"   {o}")

    if not args.apply:
        print("\nDRY RUN. add --apply to write the index")
        return 0

    idx = root / "restore_index.json"
    idx.write_text(json.dumps(entries, indent=2))
    print(f"\nwrote {idx}")
    print(f"restore with:  python validation/quarantine_campaign.py --restore {root}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
