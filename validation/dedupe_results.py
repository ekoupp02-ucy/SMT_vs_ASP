#!/usr/bin/env python3
"""Find and remove duplicate instance rows in result CSVs.

h13 ASP Causal reports 51,649 rows for 48,000 instances (107.6%) across 1,067 CSVs
for 960 cells.  Both numbers are wrong in the same direction, and neither
self-corrects: the runner only tops a cell up when it has FEWER than 50 rows
(run_experiments_horizon_11.py:826), so a cell that has too many is never revisited.

Where the extras come from: the runner opens each cell CSV with `open(..., "w")`,
which truncates, but `fill_incompleted_files` appends.  A cell that is filled more
than once, or filled while another task holds a stale handle, accumulates repeats
of the same Filename.  The extra CSVs are usually paths that no longer match the
current cell layout - renamed rule sets, or a horizon suffix that moved.

Why it matters: a duplicated instance is counted twice in every aggregate.  For a
mean solve time that is a silent weighting error, and it biases toward whichever
instances happened to be re-run - which are exactly the slow ones.

Dry run by default.

  # look
  python validation/dedupe_results.py --csv 'OUTPUT_compare_h13/ASP/**/*_performance_detailed.csv'

  # act (keeps <name>.bak)
  python validation/dedupe_results.py --csv '...' --apply
"""
from __future__ import annotations

import argparse
import csv
import glob
import re
import shutil
import time
from collections import Counter, defaultdict
from pathlib import Path

CELL_RE = re.compile(
    r"places_to_stop/(?P<mode>Forward|Causal|NonCausal)/(?P<places>\d+)/"
    r"(?P<rules>r[\w_]+)/(?P<bond>bonds|no_bonds)/"
    r"token_types_(?P<tt>\d+)_(?:bonds|no_bonds)"
    r"(?:_h\d+)?_performance_detailed\.csv$"
)

KEY = "Filename"


def cmd_naming(args) -> int:
    """Pair `<cell>_hN_performance_detailed.csv` with `<cell>_performance_detailed.csv`.

    Two naming conventions coexist for the same cell.  Nothing reconciles them, so a
    cell written under both is counted twice: h19 ASP Causal reports 798 CSVs and
    81.7% complete, but those are 601 distinct cells plus 197 duplicates - real
    coverage is 62.6%.  The percentage counts duplication as progress.

    Three outcomes per pair, and they need different handling:

      identical  the two files hold the same instances.  Keep the newer, archive the
                 older.  Nothing is lost.
      partial /  each file holds instances the other lacks.  Merging would splice
      disjoint   timings from two campaigns into one cell, which is the provenance
                 mixing that makes a performance comparison unciteable.  Archive BOTH
                 so the runner rebuilds the cell in one pass - for ASP that is
                 seconds per instance.
    """
    root = Path(args.root)
    horizon = args.horizon
    pairs: dict[str, set[Path]] = defaultdict(set)
    for f in root.rglob("*_performance_detailed.csv"):
        canon = str(f).replace(f"_h{horizon}_performance", "_performance")
        pairs[canon].add(f)

    both = {k: v for k, v in pairs.items() if len(v) > 1}
    verdicts = Counter()
    actions: list[tuple[str, list[Path]]] = []

    def keys(p: Path) -> set[str]:
        with p.open(newline="", errors="ignore") as fh:
            return {r.get(args.key) for r in csv.DictReader(fh)}

    for canon, group in sorted(both.items()):
        files = sorted(group, key=lambda p: p.stat().st_mtime)  # oldest first
        older, newer = files[0], files[-1]
        same = keys(older) == keys(newer)
        verdicts["identical" if same else "mixed"] += 1
        actions.append(("archive_older", [older]) if same
                       else ("archive_both", [older, newer]))

    distinct = len(pairs)
    print(f"root            : {root}")
    print(f"csv files       : {sum(len(v) for v in pairs.values())}")
    print(f"distinct cells  : {distinct}")
    print(f"cells with both : {len(both)}")
    for k, v in verdicts.most_common():
        print(f"   {k:<12} {v}")

    if not args.apply:
        print("\nDRY RUN.  --apply archives duplicates under backups/ and empties the")
        print("mixed cells so the runner rebuilds them with uniform provenance.")
        return 0

    stamp = time.strftime("%Y%m%d_%H%M")
    arch = Path("backups") / f"csv_naming_h{horizon}_{stamp}"
    arch.mkdir(parents=True, exist_ok=True)
    moved = rebuilt = 0
    for kind, files in actions:
        for f in files:
            shutil.move(str(f), str(arch / str(f).replace("/", "_")))
            moved += 1
        if kind == "archive_both":
            rebuilt += 1
    print(f"archived {moved} files to {arch}")
    print(f"{rebuilt} cells emptied - re-run that (solver, mode, horizon) to rebuild them")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--naming", action="store_true",
                    help="reconcile _hN_ vs unsuffixed CSV names instead of row dedupe")
    ap.add_argument("--root", default=None, help="naming mode: OUTPUT_compare_hN dir")
    ap.add_argument("--horizon", type=int, default=None, help="naming mode: N")
    ap.add_argument("--csv", action="append", help="glob; repeatable")
    ap.add_argument("--key", default=KEY, help="column identifying an instance")
    ap.add_argument("--keep", choices=["first", "last"], default="last",
                    help="which copy of a duplicated instance to keep")
    ap.add_argument("--expect-rows", type=int, default=50,
                    help="rows per full cell; cells above this are flagged")
    ap.add_argument("--apply", action="store_true")
    args = ap.parse_args()

    if args.naming:
        if not (args.root and args.horizon):
            raise SystemExit("--naming needs --root and --horizon")
        return cmd_naming(args)
    if not args.csv:
        raise SystemExit("need --csv, or --naming with --root/--horizon")

    files = sorted({p for pat in args.csv for p in glob.glob(pat, recursive=True)})
    if not files:
        raise SystemExit("no CSVs matched")

    unmatched, over, plans = [], [], []
    total_rows = total_dupes = 0
    by_cell = defaultdict(list)

    for path in files:
        p = Path(path)
        norm = str(p).replace("\\", "/")
        m = CELL_RE.search(norm)
        if not m:
            unmatched.append(p)
        else:
            by_cell[m.groups()].append(p)

        with p.open(newline="", errors="ignore") as fh:
            rd = csv.DictReader(fh)
            rows = list(rd)
            fields = rd.fieldnames
        if not rows or args.key not in (fields or []):
            continue

        total_rows += len(rows)
        counts = Counter(r.get(args.key) for r in rows)
        dupes = sum(v - 1 for v in counts.values() if v > 1)
        if len(rows) > args.expect_rows:
            over.append((p, len(rows), dupes))
        if not dupes:
            continue
        total_dupes += dupes

        seen, keep = set(), []
        src = reversed(rows) if args.keep == "last" else rows
        for r in src:
            k = r.get(args.key)
            if k in seen:
                continue
            seen.add(k)
            keep.append(r)
        if args.keep == "last":
            keep.reverse()
        plans.append((p, fields, keep, len(rows)))

    print(f"CSVs matched        : {len(files)}")
    print(f"total rows          : {total_rows}")
    print(f"duplicate rows      : {total_dupes}")
    print(f"cells over {args.expect_rows} rows : {len(over)}")
    print(f"CSVs not matching the cell layout: {len(unmatched)}")

    dup_cells = {c: ps for c, ps in by_cell.items() if len(ps) > 1}
    if dup_cells:
        print(f"\ncells written by MORE THAN ONE csv path: {len(dup_cells)}")
        for cell, ps in list(dup_cells.items())[:10]:
            print(f"  {'/'.join(cell)}")
            for q in ps:
                print(f"      {q}")

    if unmatched:
        print("\nunmatched paths (first 10) - these are counted in totals but are not "
              "a recognised cell:")
        for q in unmatched[:10]:
            print(f"  {q}")

    if over:
        print(f"\nover-full cells (first 10 of {len(over)}):")
        for q, n, d in over[:10]:
            print(f"  {n:>4} rows ({d} dup)  {q}")

    if args.apply:
        for p, fields, keep, before in plans:
            shutil.copy2(p, p.with_suffix(p.suffix + ".bak"))
            with p.open("w", newline="", encoding="utf-8") as fh:
                w = csv.DictWriter(fh, fieldnames=fields)
                w.writeheader()
                w.writerows(keep)
        print(f"\nrewrote {len(plans)} CSVs (originals kept as .bak)")
    else:
        print("\nDRY RUN - nothing written.  Re-run with --apply.")
        print("Note: --apply only removes duplicate rows.  Extra CSV PATHS and "
              "unmatched files are reported, never deleted - decide those by hand.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
