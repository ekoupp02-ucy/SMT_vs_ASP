#!/usr/bin/env python3
"""Drop failed rows from result CSVs and quarantine their reachability files.

Two things in one pass, so they cannot drift apart:

  1. remove the failed ROWS from each result CSV (the rest of the file is kept)
  2. move the reachability file each of those rows points at, so the generator -
     which skips files that already exist - refills exactly those instances

Dry run by default: it reports what it would do and writes nothing.

Columns are auto-detected, since the result CSVs differ between campaigns:
  status  - first column whose name contains 'status' (override with --status-col)
  target  - first column whose name looks like a reachability path, else derived
            from the model column, else derived from the OUTPUT_compare path
            plus the row's Filename (override with --reach-col / --model-col)

Usage
-----
  # look
  python validation/drop_failed_rows.py --csv 'OUTPUT_compare*/**/*_performance_detailed.csv'

  # act: rewrite the CSVs in place (keeping .bak) and quarantine the targets
  python validation/drop_failed_rows.py --csv 'OUTPUT_compare*/**/*_performance_detailed.csv' \\
      --move backups/contaminated_targets_20260812 --apply
"""
from __future__ import annotations

import argparse
import csv
import glob
import re
import shutil
from collections import Counter
from pathlib import Path

# Statuses that mean "this instance must be regenerated".  TIMEOUT is deliberately
# absent: a timeout is a legitimate measurement of solver performance, not a broken
# target, and dropping timeouts would bias the campaign toward easy instances.
DEFAULT_FAILED = {
    "FAILED", "FAILED_HAS_MODEL_AND_REACH", "UNSAT", "UNSATISFIABLE",
    "invalid_unsat", "invalid_unsat_asp_only",
    "static_empty_target", "static_wrong_target_time", "static_inconsistent_time",
    "static_token_two_places", "static_holds_and_bonded", "static_tokens_missing",
    "static_unknown_place", "static_unknown_token", "static_unreachable_distance",
}

MODE_TO_TAG = {"Forward": "forward", "Causal": "causal", "NonCausal": "nonCausal"}
CSV_PATH_RE = re.compile(
    r"(?:^|/)places_to_stop/"
    r"(?P<mode>Forward|Causal|NonCausal)/"
    r"(?P<places>\d+)/"
    r"(?P<rules>r[\w_]+)/"
    r"(?P<bond>bonds|no_bonds)/"
    r"token_types_(?P<tt>\d+)_(?:bonds|no_bonds)"
    r"(?:_h(?P<h_name>\d+))?_performance_detailed\.csv$"
)
ROOT_H_RE = re.compile(r"OUTPUT_(?:compare_)?h(?P<horizon>\d+)")


def pick(fieldnames, wanted, explicit=None):
    if explicit:
        return explicit
    for f in fieldnames or []:
        if wanted in f.lower():
            return f
    return None


def horizon_from(path: Path, row: dict) -> int | None:
    raw = str(row.get("Horizon") or "").strip()
    if raw and raw.lstrip("-").isdigit() and int(raw) > 0:
        return int(raw)
    match = CSV_PATH_RE.search(str(path).replace("\\", "/"))
    if match and match.group("h_name"):
        return int(match.group("h_name"))
    for part in path.parts:
        match = ROOT_H_RE.search(part)
        if match:
            return int(match.group("horizon"))
    return None


def reach_from_model(model: Path, mode_tag: str, horizon: int | None) -> Path:
    if horizon == 10 or horizon is None:
        legacy = model.with_name(f"reachability_{mode_tag}_{model.name}")
        qualified = model.with_name(f"reachability_{mode_tag}_h10_{model.name}")
        if legacy.exists() or not qualified.exists():
            return legacy
        return qualified
    return model.with_name(f"reachability_{mode_tag}_h{horizon}_{model.name}")


def model_from_output_path(csv_path: Path, row: dict, benchmarks: Path) -> Path | None:
    filename = (row.get("Filename") or row.get("File") or "").strip()
    if not filename:
        return None
    match = CSV_PATH_RE.search(str(csv_path).replace("\\", "/"))
    if not match:
        return None
    return (
        benchmarks
        / "places_to_stop"
        / match.group("places")
        / match.group("rules")
        / match.group("bond")
        / f"token_types_{match.group('tt')}"
        / filename
    )


def reach_for(row, csv_path, reach_col, model_col, mode_tag, benchmarks):
    if reach_col and row.get(reach_col):
        return Path(row[reach_col])
    if model_col and row.get(model_col):
        m = Path(row[model_col])
        return reach_from_model(m, mode_tag, horizon_from(csv_path, row))
    m = model_from_output_path(csv_path, row, benchmarks)
    if m is not None:
        mode = (row.get("Mode") or "").strip()
        tag = MODE_TO_TAG.get(mode, mode_tag)
        return reach_from_model(m, tag, horizon_from(csv_path, row))
    return None


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--csv", action="append", required=True,
                    help="glob of result CSVs; repeatable")
    ap.add_argument("--status-col", default=None)
    ap.add_argument("--reach-col", default=None)
    ap.add_argument("--model-col", default=None)
    ap.add_argument("--mode-tag", default="nonCausal",
                    help="used only when deriving the target path from the model")
    ap.add_argument("--failed", action="append", default=None,
                    help="status value counting as failed; repeatable, replaces defaults")
    ap.add_argument("--move", metavar="DIR", default=None,
                    help="quarantine the targets of dropped rows there")
    ap.add_argument("--benchmarks", default="benchmarks")
    ap.add_argument("--apply", action="store_true",
                    help="actually rewrite CSVs and move files")
    args = ap.parse_args()

    failed = {s.upper() for s in (args.failed if args.failed else DEFAULT_FAILED)}
    files = sorted({p for pat in args.csv for p in glob.glob(pat, recursive=True)})
    if not files:
        raise SystemExit("no CSVs matched")

    bench = Path(args.benchmarks).resolve()
    move_root = Path(args.move) if args.move else None
    total_kept = total_dropped = 0
    targets: set[Path] = set()
    unresolved = []
    by_status = Counter()
    plans = []

    for path in files:
        p = Path(path)
        with p.open(newline="", errors="ignore") as fh:
            rd = csv.DictReader(fh)
            rows = list(rd)
            fields = rd.fieldnames
        if not rows:
            continue

        scol = pick(fields, "status", args.status_col)
        if not scol:
            print(f"  {p}: no status column, skipped")
            continue
        rcol = args.reach_col or next(
            (f for f in fields if "reach" in f.lower()), None)
        mcol = args.model_col or next(
            (f for f in fields if f.lower() in ("model", "modelfile", "instance")), None)

        keep, drop = [], []
        for r in rows:
            status = (r.get(scol) or "").strip()
            (drop if status.upper() in failed else keep).append(r)
        if not drop:
            continue

        for r in drop:
            by_status[(r.get(scol) or "").strip()] += 1
            t = reach_for(r, p, rcol, mcol, args.mode_tag, bench)
            if t is not None:
                targets.add(t)
            else:
                unresolved.append((p, r.get("Filename") or r.get("File") or "", r.get(scol) or ""))

        total_kept += len(keep)
        total_dropped += len(drop)
        print(f"  {p}: drop {len(drop)}, keep {len(keep)}")
        plans.append((p, fields, keep))

    print(f"\nrows dropped: {total_dropped}   rows kept: {total_kept}")
    print("by status:", dict(by_status.most_common()))
    print(f"distinct reachability files implicated: {len(targets)}")
    if unresolved:
        print(f"rows whose reachability path could not be derived: {len(unresolved)}")
        for p, filename, status in unresolved[:20]:
            print(f"  unresolved: {p} :: {filename} :: {status}")
        if args.apply and move_root:
            raise SystemExit("refusing to apply: some dropped rows have no derived reachability target")

    if args.apply:
        for p, fields, keep in plans:
            shutil.copy2(p, p.with_suffix(p.suffix + ".bak"))
            with p.open("w", newline="", encoding="utf-8") as fh:
                w = csv.DictWriter(fh, fieldnames=fields)
                w.writeheader()
                w.writerows(keep)

    if move_root and targets:
        moved = missing = 0
        for t in sorted(targets):
            if not t.exists():
                missing += 1
                continue
            try:
                rel = t.resolve().relative_to(bench)
            except ValueError:
                rel = Path(t.name)
            dest = move_root / rel
            if args.apply:
                dest.parent.mkdir(parents=True, exist_ok=True)
                shutil.move(str(t), str(dest))
            moved += 1
        print(f"targets to quarantine: {moved} (already absent: {missing})")

    if not args.apply:
        print("\nDRY RUN - nothing written.  Re-run with --apply to act.")
        print("CSVs are backed up to <name>.bak before being rewritten.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
