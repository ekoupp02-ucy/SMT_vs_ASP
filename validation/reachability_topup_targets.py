#!/usr/bin/env python3
"""Build paired reachability-generation target lists up to a per-cell threshold.

For each benchmark cell

    benchmarks/places_to_stop/<places>/<rules>/<bonds|no_bonds>/token_types_<n>/

the script selects the same --min-per-cell randomPNs for every selected
mode/horizon.  It then writes target lists only for the reachability files that
are missing from that paired set.

The selected set is chosen to minimize new work: within each cell, nets that
already have more selected mode/horizon reachability files are preferred.

This is intentionally non-destructive: it creates target lists and manifests,
but never deletes, moves, or rewrites benchmark/result files.
"""
from __future__ import annotations

import argparse
import csv
import random
import re
from collections import defaultdict
from pathlib import Path

MODES = ("Forward", "Causal", "NonCausal")
DEFAULT_HORIZONS = (10, 13, 16, 19)

TARGET_MODE = {
    "Forward": "forward",
    "Causal": "causal",
    "NonCausal": "nonCausal",
}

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
        "--out-dir",
        required=True,
        help="directory where target lists and manifest CSV will be written",
    )
    ap.add_argument(
        "--min-per-cell",
        type=int,
        default=40,
        help="target number of unique reachability files per cell",
    )
    ap.add_argument(
        "--mode",
        action="append",
        choices=MODES,
        help="mode to include; repeatable; default: all modes",
    )
    ap.add_argument(
        "--horizon",
        action="append",
        type=int,
        help="horizon to include; repeatable; default: 10,13,16,19",
    )
    ap.add_argument(
        "--unsuffixed-horizon",
        type=int,
        default=10,
        help="treat unsuffixed reachability_<mode>_randomPN_N.lp files as this horizon",
    )
    ap.add_argument(
        "--seed",
        type=int,
        default=20260816,
        help="seed used when shuffling missing models inside each cell",
    )
    ap.add_argument(
        "--random-tie-break",
        action="store_true",
        help="shuffle models with equal existing coverage before selecting",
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


def cell_sort_key(key: tuple[str, str, str, str]) -> tuple:
    places, rules, bond_type, token_types = key
    return (sort_num(places), rules, bond_type, sort_num(token_types))


def model_sort_key(path: Path) -> tuple[int, str]:
    return sort_num(path.name)


def collect(root: Path, unsuffixed_horizon: int):
    models_by_cell: dict[tuple[str, str, str, str], list[Path]] = defaultdict(list)
    targets: dict[tuple[tuple[str, str, str, str], str, int], set[str]] = defaultdict(set)

    for model in root.rglob("randomPN_*.lp"):
        if model.is_file():
            models_by_cell[cell_key(model.parent, root)].append(model)

    for models in models_by_cell.values():
        models.sort(key=model_sort_key)

    for reach in root.rglob("reachability_*.lp"):
        if not reach.is_file():
            continue
        m = REACH_RE.match(reach.name)
        if not m:
            continue
        raw_mode, raw_horizon, pn_id = m.groups()
        mode = MODE_FROM_FILE[raw_mode]
        horizon = int(raw_horizon) if raw_horizon else unsuffixed_horizon
        key = cell_key(reach.parent, root)
        targets[(key, mode, horizon)].add(f"randomPN_{pn_id}.lp")

    return models_by_cell, targets


def reach_name(mode: str, horizon: int, model_name: str, unsuffixed_horizon: int) -> str:
    stem = model_name.removesuffix(".lp")
    raw_mode = TARGET_MODE[mode]
    if horizon == unsuffixed_horizon:
        return f"reachability_{raw_mode}_{stem}.lp"
    return f"reachability_{raw_mode}_h{horizon}_{stem}.lp"


def write_targets(path: Path, lines: list[str]) -> None:
    path.write_text("\n".join(lines) + ("\n" if lines else ""))


def main() -> int:
    args = parse_args()
    root = places_root(Path(args.benchmarks))
    out_dir = Path(args.out_dir)
    if not root.exists():
        raise SystemExit(f"benchmark root not found: {root}")

    out_dir.mkdir(parents=True, exist_ok=True)
    models_by_cell, targets = collect(root, args.unsuffixed_horizon)
    modes = args.mode or list(MODES)
    horizons = args.horizon or list(DEFAULT_HORIZONS)

    rng = random.Random(args.seed)
    lines_by_key: dict[tuple[str, int], list[str]] = defaultdict(list)
    manifest_rows: list[dict[str, object]] = []
    selected_rows: list[dict[str, object]] = []

    for cell in sorted(models_by_cell, key=cell_sort_key):
        models = models_by_cell[cell]
        coverage = {}
        for model in models:
            have = 0
            for mode in modes:
                for horizon in horizons:
                    existing = targets.get((cell, mode, horizon), set())
                    if model.name in existing:
                        have += 1
            coverage[model] = have

        ranked = list(models)
        if args.random_tie_break:
            rng.shuffle(ranked)
        ranked.sort(key=lambda m: (-coverage[m], model_sort_key(m)))
        selected = ranked[: args.min_per_cell]

        places, rules, bond_type, token_types = cell
        for model in selected:
            selected_rows.append(
                {
                    "places": places,
                    "rules": rules,
                    "bond_type": bond_type,
                    "token_types": token_types,
                    "model": str(model),
                    "existing_selected_reachability": coverage[model],
                }
            )

        for mode in modes:
            for horizon in horizons:
                existing = targets.get((cell, mode, horizon), set())
                missing = [m for m in selected if m.name not in existing]
                lines_by_key[(mode, horizon)].extend(
                    f"{TARGET_MODE[mode]} {m}" for m in missing
                )
                have_in_selected = len(selected) - len(missing)
                manifest_rows.append(
                    {
                        "mode": mode,
                        "horizon": horizon,
                        "places": places,
                        "rules": rules,
                        "bond_type": bond_type,
                        "token_types": token_types,
                        "models": len(models),
                        "paired_threshold": args.min_per_cell,
                        "have_in_paired_set": have_in_selected,
                        "missing_in_paired_set": len(missing),
                    }
                )

    manifest = out_dir / "paired_missing_by_cell.csv"
    with manifest.open("w", newline="") as fh:
        fields = [
            "mode",
            "horizon",
            "places",
            "rules",
            "bond_type",
            "token_types",
            "models",
            "paired_threshold",
            "have_in_paired_set",
            "missing_in_paired_set",
        ]
        writer = csv.DictWriter(fh, fieldnames=fields)
        writer.writeheader()
        writer.writerows(manifest_rows)

    selected_manifest = out_dir / "paired_selected_models.csv"
    with selected_manifest.open("w", newline="") as fh:
        fields = [
            "places",
            "rules",
            "bond_type",
            "token_types",
            "model",
            "existing_selected_reachability",
        ]
        writer = csv.DictWriter(fh, fieldnames=fields)
        writer.writeheader()
        writer.writerows(selected_rows)

    print(f"benchmark root: {root}")
    print(f"out dir: {out_dir}")
    print(f"paired threshold: {args.min_per_cell} models per cell")
    print(f"selected models: {len(selected_rows)}")
    print(f"manifest: {manifest}")
    print(f"paired models: {selected_manifest}")
    print()

    for mode in modes:
        for horizon in horizons:
            lines = lines_by_key.get((mode, horizon), [])
            target = out_dir / f"targets_h{horizon}_{TARGET_MODE[mode]}_to{args.min_per_cell}.txt"
            write_targets(target, lines)
            if lines:
                print(f"{mode:<10} h{horizon:<2} targets {len(lines):>6} -> {target}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
