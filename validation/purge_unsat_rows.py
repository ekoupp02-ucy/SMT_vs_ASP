#!/usr/bin/env python3
"""Remove UNSAT rows from the ASP NonCausal campaign so they get re-run.

Every target in this campaign is reachable by construction, so an UNSAT verdict is
not a result - it is a row that needs redoing.  There are 541 of them across h13/h16/
h19 and none at h10.

Deleting the row is also how the re-run is scheduled: the campaign runner treats
{SAT, UNSAT, TIMEOUT, UNKNOWN} as completed and skips those instances, so removing an
UNSAT row is exactly what makes the next submission pick it up again.  FAILED is not
in that set and is already retried automatically, which is why FAILED rows are left
alone here.

The matching grounding rows go too: a grounding measurement belongs to the instance
that produced it, and leaving it behind would pair old grounding numbers with new
solve numbers in the merged output.

Every file is backed up before it is rewritten, and nothing is written at all without
--apply.

Usage
-----
  python validation/purge_unsat_rows.py --horizon 13 --horizon 16 --horizon 19
  python validation/purge_unsat_rows.py --horizon 13 --horizon 16 --horizon 19 --apply
"""
from __future__ import annotations

import argparse
import csv
import glob
import re
import shutil
import time
from collections import Counter
from pathlib import Path

CELL_RE = re.compile(
    r"places_to_stop/(?P<mode>NonCausal|Causal|Forward)/(?P<places>\d+)/"
    r"(?P<rules>r[\w_]+)/(?P<bondtype>bonds|no_bonds)/token_types_(?P<tt>\d+)_"
)


def status_of(row: dict) -> str:
    return (row.get("Status") or row.get("status") or "").strip().upper()


def name_of(row: dict) -> str:
    return (row.get("Filename") or row.get("filename") or "").strip()


def purge_results(horizons, mode, apply_changes, stamp, target="UNSAT", solver="ASP"):
    """Drop rows with the target status; return the set of purged instance keys.

    Two statuses are worth purging, for different reasons.  UNSAT means a broken
    target, since every instance is reachable by construction.  FAILED means the
    task ran out of memory - the runner does retry FAILED automatically, but only
    at whatever allocation the next submission carries, and re-running without
    first removing the row leaves the old failure in the CSV beside the new result.
    Deleting it makes the re-run unambiguous.
    """
    victims = set()
    counts = Counter()
    touched = 0

    for horizon in horizons:
        pattern = f"OUTPUT_compare_h{horizon}/{solver}/**/{mode}/**/*_performance_detailed.csv"
        for path in sorted(glob.glob(pattern, recursive=True)):
            m = CELL_RE.search(path)
            if not m:
                continue
            with open(path, newline="", errors="ignore") as fh:
                reader = csv.DictReader(fh)
                fields = reader.fieldnames
                rows = list(reader)
            if not fields:
                continue

            keep = [r for r in rows if status_of(r) != target]
            dropped = len(rows) - len(keep)
            if not dropped:
                continue

            for r in rows:
                if status_of(r) == target:
                    victims.add((mode, str(horizon), m.group("places"), m.group("rules"),
                                 m.group("bondtype"), m.group("tt"), name_of(r)))
            counts[horizon] += dropped
            touched += 1

            if apply_changes:
                shutil.copy(path, f"{path}.bak_{stamp}")
                with open(path, "w", newline="", encoding="utf-8") as fh:
                    w = csv.DictWriter(fh, fieldnames=fields, extrasaction="ignore")
                    w.writeheader()
                    w.writerows(keep)

    print(f"campaign CSVs: {touched} files, {sum(counts.values())} {target} rows")
    for h in sorted(counts):
        print(f"   h{h}: {counts[h]}")
    return victims


def purge_grounding(grounding_root: Path, victims, apply_changes, stamp):
    """Drop the grounding rows belonging to purged instances."""
    if not grounding_root.exists():
        print(f"\ngrounding: {grounding_root} not found, skipping")
        return 0

    keys = {(v[0], v[1], v[2], v[3], v[4], v[5], v[6]) for v in victims}
    removed = 0
    touched = 0

    for path in sorted(grounding_root.glob("h*/grounding_shard_*.csv")):
        with open(path, newline="", errors="ignore") as fh:
            reader = csv.DictReader(fh)
            fields = reader.fieldnames
            rows = list(reader)
        if not fields:
            continue

        keep = []
        for r in rows:
            key = (
                (r.get("mode") or "").strip(),
                (r.get("horizon") or "").strip(),
                (r.get("places") or "").strip(),
                (r.get("rules") or "").strip(),
                (r.get("bondtype") or "").strip(),
                (r.get("token_types") or "").strip(),
                (r.get("name") or "").strip(),
            )
            if key in keys:
                removed += 1
            else:
                keep.append(r)

        if len(keep) == len(rows):
            continue
        touched += 1
        if apply_changes:
            shutil.copy(path, f"{path}.bak_{stamp}")
            with open(path, "w", newline="", encoding="utf-8") as fh:
                w = csv.DictWriter(fh, fieldnames=fields, extrasaction="ignore")
                w.writeheader()
                w.writerows(keep)

    print(f"\ngrounding CSVs: {touched} files, {removed} rows matched")
    if removed < len(keys):
        print(f"   note: {len(keys) - removed} purged instances had no grounding row "
              f"(not every instance has been grounded yet)")
    return removed


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--horizon", type=int, action="append", required=True)
    ap.add_argument("--mode", default="NonCausal")
    ap.add_argument("--solver", default="ASP", choices=["ASP", "SMT"])
    ap.add_argument("--status", default="UNSAT", choices=["UNSAT", "FAILED"],
                    help="UNSAT = broken target; FAILED = out of memory")
    ap.add_argument("--grounding-root", default="results/grounding")
    ap.add_argument("--skip-grounding", action="store_true",
                    help="use while the grounding job is still running")
    ap.add_argument("--manifest", default="results/purged_unsat_manifest.csv")
    ap.add_argument("--apply", action="store_true",
                    help="without this, nothing is written")
    args = ap.parse_args()

    stamp = time.strftime("%Y%m%d_%H%M%S")
    if not args.apply:
        print(">>> DRY RUN - nothing will be modified.  Re-run with --apply.\n")

    victims = purge_results(args.horizon, args.mode, args.apply, stamp,
                            target=args.status, solver=args.solver)

    if args.skip_grounding:
        print("\ngrounding: skipped (--skip-grounding)")
    else:
        purge_grounding(Path(args.grounding_root), victims, args.apply, stamp)

    if args.apply and victims:
        man = Path(args.manifest)
        man.parent.mkdir(parents=True, exist_ok=True)
        with man.open("w", newline="", encoding="utf-8") as fh:
            w = csv.writer(fh)
            w.writerow(["mode", "horizon", "places", "rules", "bondtype",
                        "token_types", "name"])
            w.writerows(sorted(victims))
        print(f"\nmanifest -> {man}")

    print(f"\n{len(victims)} instances will be re-run on the next campaign submission")
    if not args.apply:
        print("nothing was changed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
