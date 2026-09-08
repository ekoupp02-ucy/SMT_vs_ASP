#!/usr/bin/env python3
"""Repair generated RPN benchmark directories before running experiments.

The script scans each leaf benchmark directory, quarantines instances whose
initial marking is inconsistent, removes reachability files that may have been
produced from those bad instances, and regenerates valid instances until each
category has the requested number of model files.
"""

from __future__ import annotations

import argparse
import contextlib
import csv
import io
import os
import re
import shutil
import sys
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[2]
if str(PROJECT_ROOT) not in sys.path:
    sys.path.insert(0, str(PROJECT_ROOT))

from RandomPetriNetsGenerator import load_config
from RandomPetriNetsGenerator.modules import _functions as generator_functions
from RandomPetriNetsGenerator.modules import _rules


MODEL_RE = re.compile(r"^randomPN_(\d+)\.lp$")
DONT_USE_RE = re.compile(r"^randomPN_(\d+)_dont_use\.lp$")
TOKEN_ATOM = re.compile(r"holds\(([^,]+),([^,]+),0\)\.")
BOND_ATOM = re.compile(r"holdsbonds\(([^,]+),([^,]+),([^,]+),0\)\.")


def csv_values(raw: str) -> set[str]:
    return {item.strip() for item in raw.split(",") if item.strip()}


def parse_args() -> argparse.Namespace:
    generator_root = Path(os.environ.get("GENERATOR_ROOT", "RandomPetriNetsGenerator"))
    results = os.environ.get("RESULTS", "RESULTS_full")
    experiment = os.environ.get("EXPERIMENT", "places_to_stop")
    default_results_root = generator_root / results / experiment

    parser = argparse.ArgumentParser(description="Repair generated RPN benchmark instances")
    parser.add_argument("--results-root", default=os.environ.get("RESULTS_ROOT", str(default_results_root)))
    parser.add_argument("--experiment", default=experiment)
    parser.add_argument("--target-count", type=int, default=int(os.environ.get("TARGET_COUNT", "50")))
    parser.add_argument("--values", default=os.environ.get("VALUES", ""))
    parser.add_argument("--rules", default=os.environ.get("RULES", ""))
    parser.add_argument("--bond-modes", default=os.environ.get("BOND_TYPES", "bonds,no_bonds"))
    parser.add_argument("--apply", action="store_true", help="actually move files and regenerate missing instances")
    parser.add_argument("--keep-reachability", action="store_true", help="do not quarantine reachability files")
    parser.add_argument("--quarantine-root", default=os.environ.get("QUARANTINE_ROOT", "invalid_initial_marking"))
    parser.add_argument("--report", default=os.environ.get("REPAIR_REPORT", "results/repair_instances.csv"))
    parser.add_argument("--manifest", default=os.environ.get("VALID_MANIFEST", "results/valid_instances_manifest.csv"))
    parser.add_argument("--max-attempts", type=int, default=int(os.environ.get("REPAIR_MAX_ATTEMPTS", "20")))
    parser.add_argument("--verbose-generator", action="store_true", help="show generator output while repairing")
    return parser.parse_args()


def model_index(path: Path) -> int | None:
    match = MODEL_RE.match(path.name)
    return int(match.group(1)) if match else None


def dont_use_index(path: Path) -> int | None:
    match = DONT_USE_RE.match(path.name)
    return int(match.group(1)) if match else None


def is_model_file(path: Path) -> bool:
    return model_index(path) is not None


def is_dont_use_model_file(path: Path) -> bool:
    return dont_use_index(path) is not None


def initial_marking_errors(path: Path) -> list[str]:
    free_tokens: dict[str, set[str]] = {}
    bonds: list[tuple[str, str, str]] = []

    with path.open() as handle:
        for raw in handle:
            line = raw.strip()
            token_match = TOKEN_ATOM.fullmatch(line)
            if token_match:
                place, token = token_match.group(1), token_match.group(2)
                free_tokens.setdefault(token, set()).add(place)
                continue

            bond_match = BOND_ATOM.fullmatch(line)
            if bond_match:
                place, left, right = bond_match.group(1), bond_match.group(2), bond_match.group(3)
                bonds.append((place, left, right))

    errors = []
    for token, places in free_tokens.items():
        if len(places) > 1:
            errors.append(f"token {token} is free in multiple places: {sorted(places)}")

    bond_places: dict[str, set[str]] = {}
    for bond_place, left, right in bonds:
        for token in (left, right):
            bond_places.setdefault(token, set()).add(bond_place)

    for token, places in bond_places.items():
        if len(places) > 1:
            errors.append(f"token {token} is bonded in multiple places: {sorted(places)}")

    for bond_place, left, right in bonds:
        for token in (left, right):
            free_places = sorted(free_tokens.get(token, set()))
            if free_places:
                errors.append(f"token {token} is free at {free_places} and bonded at {bond_place}")

    return errors


def filtered_dir(path: Path, results_root: Path, values: set[str], rules: set[str], bond_modes: set[str]) -> bool:
    try:
        parts = path.relative_to(results_root).parts
    except ValueError:
        return False

    if len(parts) < 4:
        return False

    value = parts[0]
    rule = parts[1]
    if values and value not in values:
        return False
    if rules and rule not in rules:
        return False
    if not any(part in bond_modes for part in parts):
        return False
    return True


def benchmark_dirs(results_root: Path, values: set[str], rules: set[str], bond_modes: set[str]) -> list[Path]:
    dirs = set()
    for path in results_root.rglob("token_types_*"):
        if path.is_dir() and filtered_dir(path, results_root, values, rules, bond_modes):
            dirs.add(path)

    for path in results_root.rglob("randomPN_*.lp"):
        if (
            (is_model_file(path) or is_dont_use_model_file(path))
            and filtered_dir(path.parent, results_root, values, rules, bond_modes)
        ):
            dirs.add(path.parent)
    return sorted(dirs)


def safe_move(path: Path, quarantine_root: Path, rel_root: Path, apply: bool) -> Path:
    rel = path.relative_to(rel_root)
    target = quarantine_root / rel
    if not apply:
        return target

    target.parent.mkdir(parents=True, exist_ok=True)
    if target.exists():
        stem = target.stem
        suffix = target.suffix
        counter = 1
        while True:
            candidate = target.with_name(f"{stem}.{counter}{suffix}")
            if not candidate.exists():
                target = candidate
                break
            counter += 1
    shutil.move(str(path), str(target))
    return target


def purge_reachability_files(directory: Path, quarantine_root: Path, results_root: Path, apply: bool) -> list[tuple[Path, Path]]:
    moved = []
    for path in sorted(directory.glob("reachability_*.lp")):
        target = safe_move(path, quarantine_root / "reachability", results_root, apply)
        moved.append((path, target))
    return moved


def split_param_folder(folder_name: str) -> tuple[str, int | str]:
    name, raw_value = folder_name.rsplit("_", 1)
    try:
        return name, int(raw_value)
    except ValueError:
        return name, raw_value


def generate_types(count: int) -> list[str]:
    return [f"a{i}" for i in range(count)]


def generation_params(directory: Path, results_root: Path, experiment: str) -> tuple[dict, str]:
    parts = directory.relative_to(results_root).parts
    if len(parts) < 4:
        raise ValueError(f"Cannot infer category from {directory}")

    value = parts[0]
    rules = parts[1]
    bond_mode = next((part for part in parts if part in {"bonds", "no_bonds"}), None)
    if bond_mode is None:
        raise ValueError(f"Cannot infer bond mode from {directory}")

    parameter_name, parameter_value = split_param_folder(parts[-1])
    params = load_config().copy()
    params["add_bonds"] = bond_mode == "bonds"
    params[experiment] = int(value) if value.isdigit() else value

    for part in parts:
        if part.startswith("max_bonds_"):
            params["max_bond_arcs"] = int(part.rsplit("_", 1)[1])

    if not params["add_bonds"]:
        params["max_bond_arcs"] = 0

    if parameter_name == "token_types":
        params["token_types"] = generate_types(int(parameter_value))
    elif parameter_name == "number_of_tokens":
        params["token_types"] = generate_types(int(parameter_value))
        params["extra_tokens"] = max(0, int(parameter_value) // 2)
    else:
        params[parameter_name] = parameter_value

    return params, rules


def generate_instance(target: Path, params: dict, rules: str, max_attempts: int, verbose: bool) -> bool:
    for _ in range(max_attempts):
        if target.exists():
            target.unlink()

        output = contextlib.nullcontext() if verbose else contextlib.redirect_stdout(io.StringIO())
        with output:
            _rules.generateRandPN(
                params["places_to_stop"],
                params["graph_degree"],
                params["places_par"],
                params["trans_par"],
                params["arcs_par"],
                params["time_instances"],
                params["token_types"],
                params["extra_tokens"],
                params["max_bond_arcs"],
                str(target),
                rules,
            )

        output = contextlib.nullcontext() if verbose else contextlib.redirect_stdout(io.StringIO())
        with output:
            is_wellformed = target.exists() and generator_functions.check_wellformed(str(target))

        if target.exists() and not initial_marking_errors(target) and is_wellformed:
            return True

    return False


def category_metadata(directory: Path, results_root: Path) -> dict[str, str]:
    parts = directory.relative_to(results_root).parts
    bond_mode = next((part for part in parts if part in {"bonds", "no_bonds"}), "")
    parameter_name, parameter_value = split_param_folder(parts[-1])
    return {
        "value": parts[0] if len(parts) > 0 else "",
        "rule": parts[1] if len(parts) > 1 else "",
        "bond_mode": bond_mode,
        "parameter": parameter_name,
        "parameter_value": str(parameter_value),
        "category": str(directory.relative_to(results_root)),
    }


def write_csv(path: Path, rows: list[dict], fieldnames: list[str]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def main() -> None:
    args = parse_args()
    results_root = Path(args.results_root).resolve()
    quarantine_root = Path(args.quarantine_root).resolve()
    report_path = Path(args.report).resolve()
    manifest_path = Path(args.manifest).resolve()
    values = csv_values(args.values)
    rules = csv_values(args.rules)
    bond_modes = csv_values(args.bond_modes)

    if not results_root.exists():
        raise FileNotFoundError(f"Results root does not exist: {results_root}")

    report_rows = []
    manifest_rows = []

    directories = benchmark_dirs(results_root, values, rules, bond_modes)
    total_directories = len(directories)

    for dir_no, directory in enumerate(directories, start=1):
        print(
            f"[REPAIR] category {dir_no}/{total_directories}: "
            f"{directory.relative_to(results_root)}",
            flush=True,
        )
        category_changed = False
        metadata = category_metadata(directory, results_root)
        invalid_indices = set()

        dont_use_files = sorted(
            (p for p in directory.iterdir() if is_dont_use_model_file(p)),
            key=lambda p: dont_use_index(p) or -1,
        )
        for path in dont_use_files:
            target = safe_move(path, quarantine_root / "dont_use", results_root, args.apply)
            report_rows.append({
                **metadata,
                "action": "quarantine_dont_use",
                "file": str(path),
                "target": str(target),
                "reason": "previous reachability generation marked this model unusable",
            })

        model_files = sorted((p for p in directory.iterdir() if is_model_file(p)), key=lambda p: model_index(p) or -1)
        for path in model_files:
            errors = initial_marking_errors(path)
            if not errors:
                continue

            category_changed = True
            invalid_indices.add(model_index(path))
            target = safe_move(path, quarantine_root, results_root, args.apply)
            report_rows.append({
                **metadata,
                "action": "quarantine_invalid",
                "file": str(path),
                "target": str(target),
                "reason": "; ".join(errors),
            })

        valid_files = [
            path for path in directory.iterdir()
            if is_model_file(path) and model_index(path) not in invalid_indices
        ]
        valid_indices = {model_index(path) for path in valid_files}
        missing_indices = [idx for idx in range(args.target_count) if idx not in valid_indices]

        if missing_indices:
            category_changed = True

        print(
            f"[REPAIR] valid={len(valid_indices)} missing={len(missing_indices)} "
            f"invalid={len(invalid_indices)} changed={category_changed}",
            flush=True,
        )

        if category_changed and not args.keep_reachability:
            for source, target in purge_reachability_files(directory, quarantine_root, results_root, args.apply):
                report_rows.append({
                    **metadata,
                    "action": "quarantine_reachability",
                    "file": str(source),
                    "target": str(target),
                    "reason": "category changed; reachability must be regenerated",
                })

        if missing_indices and args.apply:
            params, rule_string = generation_params(directory, results_root, args.experiment)
            for idx in missing_indices:
                target = directory / f"randomPN_{idx}.lp"
                ok = generate_instance(target, params, rule_string, args.max_attempts, args.verbose_generator)
                report_rows.append({
                    **metadata,
                    "action": "regenerate" if ok else "regenerate_failed",
                    "file": str(target),
                    "target": str(target),
                    "reason": "" if ok else f"failed after {args.max_attempts} attempts",
                })
        elif missing_indices:
            for idx in missing_indices:
                target = directory / f"randomPN_{idx}.lp"
                report_rows.append({
                    **metadata,
                    "action": "would_regenerate",
                    "file": str(target),
                    "target": str(target),
                    "reason": "missing valid model index",
                })

        final_valid = sorted((p for p in directory.iterdir() if is_model_file(p)), key=lambda p: model_index(p) or -1)
        for path in final_valid:
            if not initial_marking_errors(path):
                manifest_rows.append({
                    **metadata,
                    "file": str(path),
                    "index": str(model_index(path)),
                })

    write_csv(
        report_path,
        report_rows,
        ["category", "value", "rule", "bond_mode", "parameter", "parameter_value", "action", "file", "target", "reason"],
    )
    write_csv(
        manifest_path,
        manifest_rows,
        ["category", "value", "rule", "bond_mode", "parameter", "parameter_value", "index", "file"],
    )

    print(f"apply={args.apply}")
    print(f"results_root={results_root}")
    print(f"repair_report={report_path}")
    print(f"valid_manifest={manifest_path}")
    print(f"repair_rows={len(report_rows)}")
    print(f"valid_instances={len(manifest_rows)}")


if __name__ == "__main__":
    main()
