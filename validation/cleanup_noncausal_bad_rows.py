#!/usr/bin/env python3
"""Clean bad NonCausal result rows and quarantine ASP-rejected targets.

Policy:

* ASP NonCausal UNSAT/FAILED means the reachability target is bad for that
  mode/horizon.  Drop rows for that exact reachability target from ASP and SMT
  CSVs, and move the reachability file to a backup directory.
* SMT NonCausal UNSAT/FAILED/UNKNOWN/TIMEOUT is dropped from SMT CSVs only.
  It does not move/delete the reachability target unless ASP also rejected it.

The script is dry-run by default.  Use --apply to rewrite CSVs and move files.
Touched CSVs are copied into the backup directory before rewriting.
"""
from __future__ import annotations

import argparse
import csv
import re
import shutil
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path

HORIZONS = (10, 13, 16, 19)
SOLVERS = ("ASP", "SMT")
ASP_BAD = {"UNSAT", "UNSATISFIABLE", "FAILED"}
SMT_DROP_ONLY = {"UNSAT", "UNSATISFIABLE", "FAILED", "UNKNOWN", "TIMEOUT"}
TOKEN_RE = re.compile(r"token_types_(\d+)")


@dataclass(frozen=True)
class RowInfo:
    csv_path: Path
    solver: str
    horizon: int
    status: str
    filename: str
    reach: Path
    model: Path


def parse_args() -> argparse.Namespace:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root", default=".", help="project root")
    ap.add_argument("--backup", required=True, help="backup/quarantine directory")
    ap.add_argument("--apply", action="store_true", help="rewrite CSVs and move files")
    return ap.parse_args()


def status_of(row: dict[str, str]) -> str:
    return (row.get("Status") or row.get("status") or "").strip().upper()


def filename_of(row: dict[str, str]) -> str:
    return (row.get("Filename") or row.get("filename") or "").strip()


def horizon_from_output(path: Path) -> int | None:
    for part in path.parts:
        m = re.fullmatch(r"OUTPUT_compare_h(\d+)", part)
        if m:
            return int(m.group(1))
    return None


def row_info(root: Path, csv_path: Path, row: dict[str, str]) -> RowInfo | None:
    parts = csv_path.parts
    try:
        mode_i = parts.index("NonCausal")
    except ValueError:
        return None
    if mode_i + 4 >= len(parts):
        return None

    horizon = horizon_from_output(csv_path)
    if horizon is None:
        return None

    solver = "ASP" if "ASP" in parts else "SMT" if "SMT" in parts else "?"
    places, rules, bond_type = parts[mode_i + 1 : mode_i + 4]
    token_match = TOKEN_RE.search(csv_path.name)
    if not token_match:
        return None
    token_dir = f"token_types_{token_match.group(1)}"
    filename = filename_of(row)
    if not filename:
        return None

    model = root / "benchmarks/places_to_stop" / places / rules / bond_type / token_dir / filename
    if horizon == 10:
        reach = model.with_name(f"reachability_nonCausal_{filename}")
    else:
        reach = model.with_name(f"reachability_nonCausal_h{horizon}_{filename}")

    return RowInfo(
        csv_path=csv_path,
        solver=solver,
        horizon=horizon,
        status=status_of(row),
        filename=filename,
        reach=reach,
        model=model,
    )


def noncausal_csvs(root: Path):
    for h in HORIZONS:
        for solver in SOLVERS:
            base = root / f"OUTPUT_compare_h{h}" / solver / "auto/places_to_stop/NonCausal"
            if base.exists():
                yield from sorted(base.rglob("*_performance_detailed.csv"))


def read_rows(path: Path) -> tuple[list[str], list[dict[str, str]]]:
    with path.open(newline="", errors="ignore") as fh:
        reader = csv.DictReader(fh)
        fieldnames = list(reader.fieldnames or [])
        return fieldnames, list(reader)


def write_rows(path: Path, fieldnames: list[str], rows: list[dict[str, str]]) -> None:
    with path.open("w", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def copy_csv_backup(root: Path, backup: Path, csv_path: Path) -> None:
    dst = backup / "csvs" / csv_path.relative_to(root)
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(csv_path, dst)


def move_reach(root: Path, backup: Path, reach: Path) -> bool:
    if not reach.exists():
        return False
    dst = backup / "reachability" / reach.relative_to(root / "benchmarks")
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.move(str(reach), str(dst))
    return True


def write_manifest(path: Path, rows: list[dict[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if rows:
        fields = list(rows[0].keys())
    else:
        fields = ["note"]
        rows = [{"note": "empty"}]
    with path.open("w", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=fields, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def main() -> int:
    args = parse_args()
    root = Path(args.root).resolve()
    backup = Path(args.backup)
    if not backup.is_absolute():
        backup = root / backup

    rows_by_csv: dict[Path, tuple[list[str], list[dict[str, str]]]] = {}
    infos: list[RowInfo] = []
    asp_bad_reaches: set[Path] = set()
    asp_bad_rows: list[dict[str, object]] = []
    smt_bad_rows: list[dict[str, object]] = []

    for csv_path in noncausal_csvs(root):
        fieldnames, rows = read_rows(csv_path)
        rows_by_csv[csv_path] = (fieldnames, rows)
        for row in rows:
            info = row_info(root, csv_path, row)
            if info is None:
                continue
            infos.append(info)
            if info.solver == "ASP" and info.status in ASP_BAD:
                asp_bad_reaches.add(info.reach)
                asp_bad_rows.append(
                    {
                        "solver": info.solver,
                        "horizon": info.horizon,
                        "status": info.status,
                        "csv": str(csv_path.relative_to(root)),
                        "filename": info.filename,
                        "model": str(info.model.relative_to(root)),
                        "reach": str(info.reach.relative_to(root)),
                    }
                )
            elif info.solver == "SMT" and info.status in SMT_DROP_ONLY:
                smt_bad_rows.append(
                    {
                        "solver": info.solver,
                        "horizon": info.horizon,
                        "status": info.status,
                        "csv": str(csv_path.relative_to(root)),
                        "filename": info.filename,
                        "model": str(info.model.relative_to(root)),
                        "reach": str(info.reach.relative_to(root)),
                    }
                )

    asp_status_by_reach: dict[Path, set[str]] = defaultdict(set)
    smt_status_by_reach: dict[Path, set[str]] = defaultdict(set)
    for info in infos:
        if info.solver == "ASP":
            asp_status_by_reach[info.reach].add(info.status)
        elif info.solver == "SMT":
            smt_status_by_reach[info.reach].add(info.status)

    disagreements = []
    for reach, smt_statuses in smt_status_by_reach.items():
        if smt_statuses & {"UNSAT", "UNSATISFIABLE"} and "SAT" in asp_status_by_reach.get(reach, set()):
            disagreements.append(
                {
                    "reach": str(reach.relative_to(root)),
                    "asp_statuses": ";".join(sorted(asp_status_by_reach[reach])),
                    "smt_statuses": ";".join(sorted(smt_statuses)),
                }
            )

    touched: dict[Path, tuple[list[str], list[dict[str, str]], Counter]] = {}
    for csv_path, (fieldnames, rows) in rows_by_csv.items():
        kept = []
        dropped = Counter()
        for row in rows:
            info = row_info(root, csv_path, row)
            drop_reason = None
            if info is not None and info.reach in asp_bad_reaches:
                drop_reason = "asp_bad_target"
            elif info is not None and info.solver == "SMT" and info.status in SMT_DROP_ONLY:
                drop_reason = "smt_bad_row_only"

            if drop_reason:
                dropped[drop_reason] += 1
            else:
                kept.append(row)

        if dropped:
            touched[csv_path] = (fieldnames, kept, dropped)

    moved = 0
    missing_reach = 0
    for reach in sorted(asp_bad_reaches):
        if reach.exists():
            moved += 1
        else:
            missing_reach += 1

    print("ASP-bad targets:", len(asp_bad_reaches))
    print("ASP bad rows:", len(asp_bad_rows))
    print("SMT bad rows dropped from SMT only:", len(smt_bad_rows))
    print("SMT UNSAT while ASP SAT disagreements:", len(disagreements))
    print("CSVs touched:", len(touched))
    print("reachability files to move:", moved)
    print("reachability already missing:", missing_reach)
    print("backup:", backup)
    print("APPLY:", args.apply)
    print()

    for csv_path, (_fieldnames, kept, dropped) in sorted(touched.items()):
        original = len(rows_by_csv[csv_path][1])
        print(
            f"{csv_path.relative_to(root)}: drop {sum(dropped.values())}, "
            f"keep {len(kept)} status={dict(dropped)} original={original}"
        )

    if not args.apply:
        print("\nDRY RUN - nothing changed. Re-run with --apply to act.")
        return 0

    backup.mkdir(parents=True, exist_ok=True)
    write_manifest(backup / "asp_bad_rows.csv", asp_bad_rows)
    write_manifest(backup / "smt_bad_rows_dropped_only.csv", smt_bad_rows)
    write_manifest(backup / "smt_unsat_asp_sat_disagreements.csv", disagreements)

    for csv_path, (fieldnames, kept, _dropped) in touched.items():
        copy_csv_backup(root, backup, csv_path)
        write_rows(csv_path, fieldnames, kept)

    moved_actual = 0
    for reach in sorted(asp_bad_reaches):
        if move_reach(root, backup, reach):
            moved_actual += 1

    print(f"\nAPPLIED. reachability moved: {moved_actual}")
    print(f"manifests written under: {backup}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
