#!/usr/bin/env python3
"""Count reachability files by benchmark cell.

The benchmark tree is organized as:

    benchmarks/places_to_stop/<places>/<rules>/<bonds|no_bonds>/token_types_<n>/

This script reports, for each such cell, how many reachability targets exist
for each mode/horizon.  It counts both raw files and unique covered randomPNs,
so duplicate target names (for example both h10-suffixed and unsuffixed h10
files) are visible instead of silently inflating coverage.

Examples
--------
  # h10 NonCausal counts per cell
  python3 validation/reachability_cell_counts.py --mode NonCausal --horizon 10

  # all report horizons, only incomplete cells
  python3 validation/reachability_cell_counts.py --only-incomplete

  # write a CSV for sorting/filtering
  python3 validation/reachability_cell_counts.py --csv results/reach_counts.csv

  # summary without printing thousands of rows
  python3 validation/reachability_cell_counts.py --summary-only
"""
from __future__ import annotations

import argparse
import csv
import re
from collections import defaultdict
from pathlib import Path

MODES = ("Forward", "Causal", "NonCausal")
DEFAULT_HORIZONS = (10, 13, 16, 19)

MODE_FROM_FILE = {
    "forward": "Forward",
    "causal": "Causal",
    "nonCausal": "NonCausal",
}

REACH_RE = re.compile(
    r"^reachability_(forward|causal|nonCausal)(?:_h(\d+))?_randomPN_(\d+)\.lp$"
)


def parse_args() -> argparse.Namespace:
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    ap.add_argument(
        "--benchmarks",
        default="benchmarks/places_to_stop",
        help="places_to_stop directory, or benchmarks root containing it",
    )
    ap.add_argument(
        "--mode",
        action="append",
        choices=MODES,
        help="mode to show; repeatable; default: all modes",
    )
    ap.add_argument(
        "--horizon",
        action="append",
        type=int,
        help="horizon to show; repeatable; default: 10,13,16,19",
    )
    ap.add_argument(
        "--all-horizons",
        action="store_true",
        help="show every horizon discovered in filenames, not just report horizons",
    )
    ap.add_argument(
        "--unsuffixed-horizon",
        type=int,
        default=10,
        help="treat unsuffixed reachability_<mode>_randomPN_N.lp files as this horizon",
    )
    ap.add_argument(
        "--only-incomplete",
        action="store_true",
        help="hide rows where every model in the cell has a unique target",
    )
    ap.add_argument(
        "--only-nonzero",
        action="store_true",
        help="hide rows with zero reachability files",
    )
    ap.add_argument(
        "--summary-only",
        action="store_true",
        help="do not print the per-cell table",
    )
    ap.add_argument(
        "--csv",
        default=None,
        help="write the full long-form table to this CSV path",
    )
    ap.add_argument(
        "--limit",
        type=int,
        default=None,
        help="print at most this many table rows to stdout",
    )
    return ap.parse_args()


def places_root(path: Path) -> Path:
    if path.name == "places_to_stop":
        return path
    candidate = path / "places_to_stop"
    if candidate.exists():
        return candidate
    return path


def cell_key(cell_dir: Path, root: Path) -> tuple[str, str, str, str]:
    rel = cell_dir.relative_to(root)
    if len(rel.parts) < 4:
        return ("?", "?", "?", "?")
    return (rel.parts[0], rel.parts[1], rel.parts[2], rel.parts[3])


def sort_num(text: str) -> tuple[int, str]:
    m = re.search(r"\d+", text)
    return (int(m.group(0)) if m else 10**9, text)


def row_sort_key(row: dict[str, object]) -> tuple:
    return (
        sort_num(str(row["places"])),
        str(row["rules"]),
        str(row["bond_type"]),
        sort_num(str(row["token_types"])),
        str(row["mode"]),
        int(row["horizon"]),
    )


def collect(root: Path, unsuffixed_horizon: int):
    models_by_cell: dict[tuple[str, str, str, str], set[str]] = defaultdict(set)
    targets: dict[tuple[tuple[str, str, str, str], str, int], list[str]] = defaultdict(list)
    discovered_horizons: set[int] = set()

    for model in root.rglob("randomPN_*.lp"):
        if not model.is_file():
            continue
        key = cell_key(model.parent, root)
        models_by_cell[key].add(model.name)

    for reach in root.rglob("reachability_*.lp"):
        if not reach.is_file():
            continue
        m = REACH_RE.match(reach.name)
        if not m:
            continue
        raw_mode, raw_horizon, pn_id = m.groups()
        mode = MODE_FROM_FILE[raw_mode]
        horizon = int(raw_horizon) if raw_horizon else unsuffixed_horizon
        discovered_horizons.add(horizon)
        key = cell_key(reach.parent, root)
        targets[(key, mode, horizon)].append(f"randomPN_{pn_id}.lp")

    return models_by_cell, targets, discovered_horizons


def build_rows(
    models_by_cell: dict[tuple[str, str, str, str], set[str]],
    targets: dict[tuple[tuple[str, str, str, str], str, int], list[str]],
    modes: list[str],
    horizons: list[int],
) -> list[dict[str, object]]:
    rows: list[dict[str, object]] = []
    for key in sorted(models_by_cell):
        places, rules, bond_type, token_types = key
        models = models_by_cell[key]
        model_count = len(models)
        for mode in modes:
            for horizon in horizons:
                files = targets.get((key, mode, horizon), [])
                unique = set(files)
                file_count = len(files)
                unique_count = len(unique)
                missing = max(0, model_count - unique_count)
                duplicates = max(0, file_count - unique_count)

                rows.append(
                    {
                        "places": places,
                        "rules": rules,
                        "bond_type": bond_type,
                        "token_types": token_types,
                        "mode": mode,
                        "horizon": horizon,
                        "models": model_count,
                        "files": file_count,
                        "unique_targets": unique_count,
                        "missing": missing,
                        "duplicates": duplicates,
                    }
                )
    rows.sort(key=row_sort_key)
    return rows


def filter_rows(
    rows: list[dict[str, object]],
    only_incomplete: bool,
    only_nonzero: bool,
) -> list[dict[str, object]]:
    out = []
    for row in rows:
        if only_incomplete and int(row["missing"]) == 0 and int(row["duplicates"]) == 0:
            continue
        if only_nonzero and int(row["files"]) == 0:
            continue
        out.append(row)
    return out


def print_table(rows: list[dict[str, object]], limit: int | None) -> None:
    fields = [
        "places",
        "rules",
        "bond_type",
        "token_types",
        "mode",
        "horizon",
        "models",
        "files",
        "unique_targets",
        "missing",
        "duplicates",
    ]
    labels = {
        "places": "PLACES",
        "rules": "RULES",
        "bond_type": "BOND",
        "token_types": "TOKENS",
        "mode": "MODE",
        "horizon": "H",
        "models": "MODELS",
        "files": "FILES",
        "unique_targets": "UNIQUE",
        "missing": "MISSING",
        "duplicates": "DUP",
    }
    shown = rows if limit is None else rows[:limit]
    widths = {
        f: max(len(labels[f]), *(len(str(r[f])) for r in shown)) if shown else len(labels[f])
        for f in fields
    }
    print(" ".join(labels[f].ljust(widths[f]) for f in fields))
    print(" ".join("-" * widths[f] for f in fields))
    for r in shown:
        print(" ".join(str(r[f]).ljust(widths[f]) for f in fields))
    if limit is not None and len(rows) > limit:
        print(f"\n... {len(rows) - limit} more rows hidden by --limit")


def print_summary(rows: list[dict[str, object]]) -> None:
    totals: dict[tuple[str, int], dict[str, int]] = defaultdict(lambda: defaultdict(int))
    for r in rows:
        key = (str(r["mode"]), int(r["horizon"]))
        for field in ("models", "files", "unique_targets", "missing", "duplicates"):
            totals[key][field] += int(r[field])

    print("\nSUMMARY BY MODE/HORIZON")
    print("MODE        H   MODELS   FILES  UNIQUE  MISSING  DUP      %")
    print("------------------------------------------------------------")
    for mode, horizon in sorted(totals, key=lambda k: (k[0], k[1])):
        t = totals[(mode, horizon)]
        pct = 100 * t["unique_targets"] / t["models"] if t["models"] else 0
        print(
            f"{mode:<10} {horizon:>2} "
            f"{t['models']:>8} {t['files']:>7} {t['unique_targets']:>7} "
            f"{t['missing']:>8} {t['duplicates']:>4} {pct:>6.1f}%"
        )


def write_csv(path: Path, rows: list[dict[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields = [
        "places",
        "rules",
        "bond_type",
        "token_types",
        "mode",
        "horizon",
        "models",
        "files",
        "unique_targets",
        "missing",
        "duplicates",
    ]
    with path.open("w", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def main() -> int:
    args = parse_args()
    root = places_root(Path(args.benchmarks))
    if not root.exists():
        raise SystemExit(f"benchmark root not found: {root}")

    models_by_cell, targets, discovered_horizons = collect(root, args.unsuffixed_horizon)
    modes = args.mode or list(MODES)
    if args.all_horizons:
        horizons = sorted(discovered_horizons)
    else:
        horizons = args.horizon or list(DEFAULT_HORIZONS)

    all_rows = build_rows(
        models_by_cell,
        targets,
        modes,
        horizons,
    )
    display_rows = filter_rows(all_rows, args.only_incomplete, args.only_nonzero)

    print(f"benchmark root: {root}")
    print(f"cells: {len(models_by_cell)}")
    print(f"modes: {', '.join(modes)}")
    print(f"horizons: {', '.join(map(str, horizons))}")
    print(f"unsuffixed reachability files counted as h{args.unsuffixed_horizon}")
    if args.only_incomplete or args.only_nonzero:
        print(f"displayed rows: {len(display_rows)} of {len(all_rows)} selected rows")
    print()
    if not args.summary_only:
        print_table(display_rows, args.limit)
    print_summary(all_rows)

    if args.csv:
        write_csv(Path(args.csv), all_rows)
        print(f"\nwrote CSV: {args.csv}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
