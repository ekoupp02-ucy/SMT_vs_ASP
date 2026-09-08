#!/usr/bin/env python3
"""Watch ASP/SMT experiment CSVs and report semantic disagreements early.

This script is intentionally separate from the timing runner.  It reads the
partial CSVs as they are written and compares completed rows by instance:

    SAT vs SAT     -> agreement
    UNSAT vs UNSAT -> agreement
    SAT vs UNSAT   -> semantic disagreement
    TIMEOUT/FAILED/UNKNOWN/missing -> tracked, but not counted as semantic
                                     disagreement
"""

from __future__ import annotations

import argparse
import csv
import re
import time
from dataclasses import dataclass
from pathlib import Path


DECISIVE = {"SAT", "UNSAT"}
INCONCLUSIVE = {"TIMEOUT", "FAILED", "UNKNOWN", "ERROR", ""}
HORIZON_IN_NAME = re.compile(r"_h(\d+)_performance_detailed\.csv$")


@dataclass(frozen=True, order=True)
class InstanceKey:
    mode: str
    value: str
    rules: str
    bond: str
    token_dir: str
    filename: str
    horizon: int


@dataclass
class Row:
    key: InstanceKey
    status: str
    csv_path: Path


def parse_horizon(value: str, csv_path: Path, default_horizon: int) -> int:
    try:
        h = int(float(value))
        if h >= 0:
            return h
    except (TypeError, ValueError):
        pass

    match = HORIZON_IN_NAME.search(csv_path.name)
    if match:
        return int(match.group(1))

    return default_horizon


def token_dir_from_csv(csv_path: Path, bond: str) -> str:
    name = csv_path.name
    name = re.sub(r"_performance_detailed\.csv$", "", name)
    name = re.sub(r"_h\d+$", "", name)
    suffix = f"_{bond}"
    if name.endswith(suffix):
        name = name[: -len(suffix)]
    return name


def read_solver_rows(root: Path, solver: str, mode: str, default_horizon: int) -> dict[InstanceKey, Row]:
    base = root / solver / "auto" / "places_to_stop" / mode
    rows: dict[InstanceKey, Row] = {}
    if not base.exists():
        return rows

    for csv_path in base.rglob("*_performance_detailed.csv"):
        rel = csv_path.relative_to(base)
        if len(rel.parts) < 4:
            continue
        value, rules, bond = rel.parts[:3]
        token_dir = token_dir_from_csv(csv_path, bond)

        try:
            with csv_path.open(newline="", encoding="utf-8") as f:
                reader = csv.DictReader(f)
                for raw in reader:
                    filename = (raw.get("Filename") or raw.get("File") or "").strip()
                    if not filename:
                        continue
                    horizon = parse_horizon(raw.get("Horizon", ""), csv_path, default_horizon)
                    status = (raw.get("Status") or "").strip().upper()
                    key = InstanceKey(mode, value, rules, bond, token_dir, filename, horizon)
                    rows[key] = Row(key, status, csv_path)
        except (OSError, csv.Error, UnicodeDecodeError):
            # The writer may be flushing the file at this exact moment.  The next
            # watch tick will read it again.
            continue

    return rows


def compare_once(root: Path, mode: str, default_horizon: int):
    asp = read_solver_rows(root, "ASP", mode, default_horizon)
    smt = read_solver_rows(root, "SMT", mode, default_horizon)
    common_keys = sorted(set(asp) & set(smt))

    agreements = []
    disagreements = []
    inconclusive = []
    for key in common_keys:
        a = asp[key]
        s = smt[key]
        if a.status in DECISIVE and s.status in DECISIVE:
            if a.status == s.status:
                agreements.append((key, a, s))
            else:
                disagreements.append((key, a, s))
        else:
            inconclusive.append((key, a, s))

    return {
        "asp_rows": len(asp),
        "smt_rows": len(smt),
        "matched_rows": len(common_keys),
        "agreements": agreements,
        "disagreements": disagreements,
        "inconclusive": inconclusive,
        "missing_smt": len(set(asp) - set(smt)),
        "missing_asp": len(set(smt) - set(asp)),
    }


def print_report(result, max_items: int):
    print(
        "rows: "
        f"ASP={result['asp_rows']} SMT={result['smt_rows']} "
        f"matched={result['matched_rows']} "
        f"agree={len(result['agreements'])} "
        f"DISAGREE={len(result['disagreements'])} "
        f"inconclusive={len(result['inconclusive'])} "
        f"missing_smt={result['missing_smt']} "
        f"missing_asp={result['missing_asp']}",
        flush=True,
    )

    if result["disagreements"]:
        print("\n*** ASP/SMT SEMANTIC DISAGREEMENT FOUND ***", flush=True)
        for key, asp, smt in result["disagreements"][:max_items]:
            print(
                f"{key.mode} h{key.horizon} "
                f"{key.value}/{key.rules}/{key.bond}/{key.token_dir}/{key.filename}: "
                f"ASP={asp.status} SMT={smt.status}",
                flush=True,
            )
            print(f"  ASP csv: {asp.csv_path}", flush=True)
            print(f"  SMT csv: {smt.csv_path}", flush=True)

    if result["inconclusive"] and max_items:
        print("\nInconclusive matched rows (not semantic disagreement):", flush=True)
        for key, asp, smt in result["inconclusive"][:max_items]:
            print(
                f"{key.mode} h{key.horizon} "
                f"{key.value}/{key.rules}/{key.bond}/{key.token_dir}/{key.filename}: "
                f"ASP={asp.status} SMT={smt.status}",
                flush=True,
            )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-root", required=True, help="experiment output root")
    parser.add_argument("--mode", default="Forward", choices=["Forward", "Causal", "NonCausal"])
    parser.add_argument("--default-horizon", type=int, default=10)
    parser.add_argument("--watch", type=int, default=0, help="repeat every N seconds")
    parser.add_argument("--stop-on-disagreement", action="store_true")
    parser.add_argument("--max-items", type=int, default=10)
    args = parser.parse_args()

    root = Path(args.output_root)

    while True:
        if args.watch:
            print("\033c", end="")
            print(time.strftime("%a %d %b %H:%M:%S %Z %Y"), flush=True)
        result = compare_once(root, args.mode, args.default_horizon)
        print_report(result, args.max_items)

        if result["disagreements"] and args.stop_on_disagreement:
            return 2
        if not args.watch:
            return 2 if result["disagreements"] else 0
        time.sleep(args.watch)


if __name__ == "__main__":
    raise SystemExit(main())
