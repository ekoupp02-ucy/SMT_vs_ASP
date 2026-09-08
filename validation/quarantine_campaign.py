#!/usr/bin/env python3
"""Move campaign output aside so a corrected re-run actually runs.

The runner skips any cell whose CSV exists and is non-empty (run_experiments_
horizon_11.py, the FileLock block). That is what makes resuming free, and it is
also what makes a re-run silently do nothing: submit against a populated tree and
the job exits clean in seconds having measured nothing.

So the old output has to be moved before resubmitting. Moved, not deleted - the
pre-correction numbers are themselves evidence, since comparing old against new
coverage says whether the correction changed the failure profile, which is a
result rather than an embarrassment.

Guards, because moving the wrong tree costs weeks:
  * the path must match OUTPUT_compare_h<N>/<SOLVER>/.../places_to_stop/<MODE>
  * solver and mode must be the ones named on the command line
  * nothing moves without --apply; the default is a dry run
  * a restore index is written, so the move is reversible in one command

Usage
-----
  python validation/quarantine_campaign.py --mode NonCausal --solver ASP \\
      --horizons 10 13 16 19                     # dry run, prints the plan
  python validation/quarantine_campaign.py ... --apply
  python validation/quarantine_campaign.py --restore quarantine_preFix_20260905
"""
from __future__ import annotations

import argparse
import json
import re
import shutil
import sys
from datetime import date
from pathlib import Path

PATH_RE = re.compile(
    r"^OUTPUT_compare_h(?P<h>\d+)[^/]*/(?P<solver>ASP|SMT)/[^/]+/places_to_stop/"
    r"(?P<mode>Forward|Causal|NonCausal)$")


def count_csvs(p: Path) -> int:
    return sum(1 for _ in p.rglob("*_performance_detailed.csv"))


def do_restore(root: Path) -> int:
    idx = root / "restore_index.json"
    if not idx.exists():
        print(f"no restore index at {idx}", file=sys.stderr)
        return 2
    entries = json.loads(idx.read_text())
    for e in entries:
        src, dst = Path(e["moved_to"]), Path(e["original"])
        if not src.exists():
            print(f"  missing, skipped: {src}")
            continue
        if dst.exists():
            print(f"  destination occupied, skipped: {dst}")
            continue
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.move(str(src), str(dst))
        print(f"  restored {dst}")
    print("done")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--mode", default="NonCausal",
                    choices=["Forward", "Causal", "NonCausal"])
    ap.add_argument("--solver", default="ASP", choices=["ASP", "SMT"])
    ap.add_argument("--horizons", nargs="+", type=int, default=[10, 13, 16, 19])
    ap.add_argument("--label", default=None,
                    help="quarantine dir name (default quarantine_preFix_<date>)")
    ap.add_argument("--apply", action="store_true", help="actually move")
    ap.add_argument("--restore", metavar="DIR",
                    help="undo a previous quarantine")
    args = ap.parse_args()

    if args.restore:
        return do_restore(Path(args.restore))

    label = args.label or f"quarantine_preFix_{date.today():%Y%m%d}"
    root = Path(label)

    plan = []
    for h in args.horizons:
        for cand in sorted(Path(".").glob(f"OUTPUT_compare_h{h}*")):
            src = cand / args.solver / "auto" / "places_to_stop" / args.mode
            if not src.is_dir():
                continue
            rel = src.as_posix()
            m = PATH_RE.match(rel)
            if not m:
                print(f"REFUSED, unexpected shape: {rel}", file=sys.stderr)
                return 3
            if m.group("solver") != args.solver or m.group("mode") != args.mode:
                print(f"REFUSED, solver/mode mismatch: {rel}", file=sys.stderr)
                return 3
            plan.append((src, root / cand.name / args.solver / args.mode,
                         count_csvs(src)))

    if not plan:
        print("nothing matched; check --horizons and the output tree names")
        return 1

    total = sum(n for _, _, n in plan)
    print(f"{'cells':>7}  source -> quarantine")
    for src, dst, n in plan:
        print(f"{n:>7}  {src}\n         -> {dst}")
    print(f"\n{total} cell files across {len(plan)} trees")

    if not args.apply:
        print("\nDRY RUN. nothing moved. re-run with --apply")
        return 0

    root.mkdir(parents=True, exist_ok=True)
    # Append rather than overwrite.  This is called once per (solver, mode), so a
    # fresh write on each call silently discards every earlier move and leaves a
    # restore index that recovers only the last tree.
    idx = root / "restore_index.json"
    entries = json.loads(idx.read_text()) if idx.exists() else []
    for src, dst, n in plan:
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.move(str(src), str(dst))
        entries.append({"original": str(src), "moved_to": str(dst), "cells": n})
        print(f"moved {src}")
    idx.write_text(json.dumps(entries, indent=2))
    print(f"\nrestore index -> {idx}  ({len(entries)} trees recorded)")
    print(f"undo with:  python validation/quarantine_campaign.py --restore {root}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
