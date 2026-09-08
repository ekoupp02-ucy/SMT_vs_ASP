#!/usr/bin/env python3
"""Build consolidated ASP/SMT experiment result CSVs.

This script merges the current experiment output folders with per-instance
structural metadata from the benchmark tree and generator analysis CSVs.
"""

from __future__ import annotations

import argparse
import ast
import csv
import re
from collections import Counter, defaultdict
from pathlib import Path


CURRENT_OUTPUTS = [
    "OUTPUT_compare_h10_forward",
    "OUTPUT_compare_h10",
    "OUTPUT_compare_h15",
]

MODE_TO_TAG = {
    "Forward": "forward",
    "Causal": "causal",
    "NonCausal": "nonCausal",
}


def int_or_none(value):
    try:
        if value in (None, ""):
            return None
        return int(float(value))
    except (TypeError, ValueError):
        return None


def float_or_none(value):
    try:
        if value in (None, ""):
            return None
        return float(value)
    except (TypeError, ValueError):
        return None


def suffix_from_any_path(value: str) -> str | None:
    """Normalize any absolute/old path to places_to_stop/.../randomPN_N.lp."""
    value = str(value).replace("\\", "/")
    marker = "places_to_stop/"
    if marker not in value:
        return None
    return value[value.index(marker):]


def parse_category_from_csv_path(csv_path: Path):
    parts = csv_path.parts
    # OUTPUT/SOLVER/auto/places_to_stop/MODE/value/rules/bond/file.csv
    try:
        idx = parts.index("places_to_stop")
    except ValueError:
        return None
    if idx + 5 >= len(parts):
        return None

    mode = parts[idx + 1]
    if mode not in MODE_TO_TAG:
        return None

    value = parts[idx + 2]
    rules = parts[idx + 3]
    bond_mode = parts[idx + 4]
    csv_name = parts[idx + 5]
    token_dir = csv_name.split("_performance_detailed.csv")[0]
    token_dir = re.sub(r"_h\d+$", "", token_dir)
    if token_dir.endswith(f"_{bond_mode}"):
        token_dir = token_dir[: -(len(bond_mode) + 1)]

    return {
        "mode": mode,
        "places_dir": value,
        "rule_set": rules,
        "bond_mode": bond_mode,
        "token_dir": token_dir,
    }


def rule_flags(rule_set: str):
    enabled = set(re.findall(r"r(\d+)", rule_set or ""))
    data = {"rule_set_count": len(enabled)}
    for i in range(1, 10):
        data[f"uses_r{i}"] = 1 if str(i) in enabled else 0
    return data


def parse_generator_output_csvs(bench_root: Path):
    """Read token_types_*_output.csv files produced by analysePetriNets."""
    metrics = {}
    for csv_path in bench_root.rglob("*_output.csv"):
        try:
            with csv_path.open(newline="", errors="ignore") as handle:
                reader = csv.DictReader(handle)
                for row in reader:
                    suffix = suffix_from_any_path(row.get("Filename", ""))
                    if not suffix:
                        continue
                    parsed = {
                        "generator_places": int_or_none(row.get("Places")),
                        "generator_transitions": int_or_none(row.get("Transitions")),
                        "generator_ptarcs": int_or_none(row.get("ptarcs")),
                        "generator_tparcs": int_or_none(row.get("tparcs")),
                        "generator_in_degree_avg": float_or_none(row.get("In_Degree")),
                        "generator_out_degree_avg": float_or_none(row.get("Out_Degree")),
                        "generator_tokens": int_or_none(row.get("Tokens")),
                        "generator_has_bonds": int_or_none(row.get("Bonds")),
                        "max_bond_degree": float_or_none(row.get("Max_bond_degree")),
                        "mean_bond_degree": float_or_none(row.get("Mean_bond_degree")),
                        "sd_bond_degree": float_or_none(row.get("Sd_bond_degree")),
                        "initial_free_tokens": int_or_none(row.get("Tokens_Initial")),
                        "initial_bonds": int_or_none(row.get("Initial_Bonds")),
                        "bond_creating_transitions": int_or_none(row.get("bonds_created")),
                        "bond_destroying_transitions": int_or_none(row.get("bonds_destroyed")),
                        "bond_arc_count_generator": int_or_none(row.get("Bond_Arcs")),
                    }
                    rules_raw = row.get("Rules_set_Active")
                    if rules_raw:
                        try:
                            rule_counts = ast.literal_eval(rules_raw)
                            for i in range(1, 10):
                                parsed[f"R{i}_count"] = int(rule_counts.get(f"R{i}", 0))
                        except (ValueError, SyntaxError, AttributeError):
                            pass
                    metrics[suffix] = parsed
        except OSError:
            continue
    return metrics


def pair(a, b):
    return tuple(sorted((a, b)))


def parse_lp_metrics(model_path: Path):
    places = set()
    transitions = set()
    tokens = set()
    initial_free = set()
    initial_bonds = set()
    ptarc_count = tparc_count = ptarcb_count = tparcb_count = 0
    input_bonds_by_transition = defaultdict(set)
    output_bonds_by_transition = defaultdict(set)
    input_arc_count_by_transition = Counter()
    output_arc_count_by_transition = Counter()

    fact_re = re.compile(r"^(\w+)\(([^)]*)\)\.")

    try:
        lines = model_path.read_text(errors="ignore").splitlines()
    except OSError:
        return {}

    for raw in lines:
        line = raw.strip()
        m = fact_re.match(line)
        if not m:
            continue
        pred = m.group(1)
        args = [part.strip() for part in m.group(2).split(",")]

        if pred == "ptarc" and len(args) == 3:
            p, t, q = args
            places.add(p)
            transitions.add(t)
            tokens.add(q)
            ptarc_count += 1
            input_arc_count_by_transition[t] += 1
        elif pred == "tparc" and len(args) == 3:
            t, p, q = args
            places.add(p)
            transitions.add(t)
            tokens.add(q)
            tparc_count += 1
            output_arc_count_by_transition[t] += 1
        elif pred == "ptarcb" and len(args) == 4:
            p, t, q1, q2 = args
            places.add(p)
            transitions.add(t)
            tokens.update((q1, q2))
            bond = pair(q1, q2)
            input_bonds_by_transition[t].add(bond)
            ptarcb_count += 1
            input_arc_count_by_transition[t] += 1
        elif pred == "tparcb" and len(args) == 4:
            t, p, q1, q2 = args
            places.add(p)
            transitions.add(t)
            tokens.update((q1, q2))
            bond = pair(q1, q2)
            output_bonds_by_transition[t].add(bond)
            tparcb_count += 1
            output_arc_count_by_transition[t] += 1
        elif pred == "holds" and len(args) == 3 and args[2] == "0":
            p, q, _ = args
            places.add(p)
            tokens.add(q)
            initial_free.add(q)
        elif pred == "holdsbonds" and len(args) == 4 and args[3] == "0":
            p, q1, q2, _ = args
            places.add(p)
            tokens.update((q1, q2))
            initial_bonds.add(pair(q1, q2))

    all_bond_transitions = set(input_bonds_by_transition) | set(output_bonds_by_transition)
    creators = 0
    destroyers = 0
    all_arc_bonds = set()
    for t in all_bond_transitions:
        ins = input_bonds_by_transition.get(t, set())
        outs = output_bonds_by_transition.get(t, set())
        all_arc_bonds.update(ins)
        all_arc_bonds.update(outs)
        if outs - ins:
            creators += 1
        if ins - outs:
            destroyers += 1

    return {
        "lp_places": len(places),
        "lp_transitions": len(transitions),
        "lp_token_types": len(tokens),
        "lp_initial_total_tokens": len(initial_free | {q for bond in initial_bonds for q in bond}),
        "lp_initial_free_tokens": len(initial_free),
        "lp_initial_bonds": len(initial_bonds),
        "ptarc_count": ptarc_count,
        "tparc_count": tparc_count,
        "ptarcb_count": ptarcb_count,
        "tparcb_count": tparcb_count,
        "token_arc_count": ptarc_count + tparc_count,
        "bond_arc_count": ptarcb_count + tparcb_count,
        "total_arc_count": ptarc_count + tparc_count + ptarcb_count + tparcb_count,
        "transitions_with_input_bonds": len(input_bonds_by_transition),
        "transitions_with_output_bonds": len(output_bonds_by_transition),
        "lp_bond_creating_transitions": creators,
        "lp_bond_destroying_transitions": destroyers,
        "distinct_bonds_in_arcs": len(all_arc_bonds),
        "max_input_arcs_per_transition": max(input_arc_count_by_transition.values(), default=0),
        "max_output_arcs_per_transition": max(output_arc_count_by_transition.values(), default=0),
    }


def status_class(row):
    status = row.get("Status", "")
    solver = row.get("Solver", "")
    mode = row.get("Mode", "")
    if status == "SAT":
        return "sat"
    if status == "UNSAT" and solver == "SMT" and mode == "Causal":
        return "smt_unsat_check_asp_witness"
    if status == "UNSAT":
        return "unsat"
    if status in {"UNKNOWN", "FAILED", "TIMEOUT", "ERROR"}:
        return "resource_or_error"
    return "other"


def intended_horizon(output_root: str, result_horizon):
    parsed = int_or_none(result_horizon)
    if parsed and parsed > 0:
        return parsed
    m = re.search(r"h(\d+)", output_root)
    if m:
        return int(m.group(1))
    return parsed


def build_rows(outputs, bench_root: Path, generator_metrics):
    lp_cache = {}
    rows = []

    for output in outputs:
        output_root = Path(output)
        if not output_root.exists():
            continue

        for csv_path in output_root.rglob("*_performance_detailed.csv"):
            category = parse_category_from_csv_path(csv_path)
            if not category:
                continue

            parts = csv_path.parts
            solver = parts[1] if len(parts) > 1 else ""
            mode = category["mode"]
            tag = MODE_TO_TAG.get(mode, mode)

            try:
                with csv_path.open(newline="", errors="ignore") as handle:
                    reader = csv.DictReader(handle)
                    for result in reader:
                        filename = result.get("Filename", "")
                        model_rel = Path(
                            "places_to_stop",
                            category["places_dir"],
                            category["rule_set"],
                            category["bond_mode"],
                            category["token_dir"],
                            filename,
                        )
                        model_path = bench_root.parent / model_rel
                        model_suffix = str(model_rel)

                        if model_suffix not in lp_cache:
                            lp_cache[model_suffix] = parse_lp_metrics(model_path)

                        horizon = intended_horizon(output, result.get("Horizon"))
                        if horizon == 10:
                            reachability_name = f"reachability_{tag}_{filename}"
                        else:
                            reachability_name = f"reachability_{tag}_h{horizon}_{filename}"

                        out_row = {
                            "output_root": output,
                            "source_csv": str(csv_path),
                            "solver": solver,
                            "mode": mode,
                            "horizon": horizon,
                            "status": result.get("Status"),
                            "status_class": status_class(
                                {"Status": result.get("Status"), "Solver": solver, "Mode": mode}
                            ),
                            "filename": filename,
                            "model_path": str(model_path),
                            "reachability_path": str(model_path.with_name(reachability_name)),
                            "places_category": int_or_none(category["places_dir"]),
                            "rule_set": category["rule_set"],
                            "bond_mode": category["bond_mode"],
                            "token_dir": category["token_dir"],
                            "token_types_category": int_or_none(
                                category["token_dir"].rsplit("_", 1)[-1]
                            ),
                            "prep_time_s": float_or_none(result.get("PrepTime(s)")),
                            "solve_time_s": float_or_none(result.get("SolveTime(s)")),
                            "total_time_s": float_or_none(result.get("TotalTime(s)")),
                            "csv_places": int_or_none(result.get("Places")),
                            "csv_transitions": int_or_none(result.get("Transitions")),
                            "csv_token_types": int_or_none(result.get("TokenTypes")),
                            "csv_bonds": int_or_none(result.get("Bonds")),
                        }
                        out_row.update(rule_flags(category["rule_set"]))
                        out_row.update(generator_metrics.get(model_suffix, {}))
                        out_row.update(lp_cache[model_suffix])
                        rows.append(out_row)
            except OSError:
                continue

    return rows


def write_csv(path: Path, rows):
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames = sorted({key for row in rows for key in row})
    preferred = [
        "output_root",
        "solver",
        "mode",
        "horizon",
        "status",
        "status_class",
        "filename",
        "model_path",
        "reachability_path",
        "places_category",
        "rule_set",
        "bond_mode",
        "token_types_category",
        "prep_time_s",
        "solve_time_s",
        "total_time_s",
    ]
    fieldnames = [f for f in preferred if f in fieldnames] + [
        f for f in fieldnames if f not in preferred
    ]
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def write_summary(path: Path, rows):
    grouped = defaultdict(lambda: {"rows": 0, "statuses": Counter(), "total_time": []})
    for row in rows:
        key = (row["output_root"], row["solver"], row["mode"], row["horizon"])
        grouped[key]["rows"] += 1
        grouped[key]["statuses"][row.get("status", "")] += 1
        total = row.get("total_time_s")
        if isinstance(total, (int, float)):
            grouped[key]["total_time"].append(float(total))

    summary = []
    for (output, solver, mode, horizon), data in sorted(grouped.items()):
        times = sorted(data["total_time"])
        mean_time = sum(times) / len(times) if times else None
        median_time = times[len(times) // 2] if times else None
        row = {
            "output_root": output,
            "solver": solver,
            "mode": mode,
            "horizon": horizon,
            "rows": data["rows"],
            "mean_total_time_s": mean_time,
            "median_total_time_s": median_time,
        }
        row.update({f"status_{k}": v for k, v in data["statuses"].items() if k})
        summary.append(row)
    write_csv(path, summary)


def write_paired_results(path: Path, rows):
    by_instance = defaultdict(dict)
    metadata = {}
    structural_prefixes = (
        "places_category",
        "rule_set",
        "bond_mode",
        "token_dir",
        "token_types_category",
        "rule_set_count",
        "uses_r",
        "R",
        "csv_",
        "generator_",
        "lp_",
        "ptarc_count",
        "tparc_count",
        "ptarcb_count",
        "tparcb_count",
        "token_arc_count",
        "bond_arc_count",
        "total_arc_count",
        "transitions_with_",
        "distinct_bonds_in_arcs",
        "max_",
        "mean_",
        "sd_",
        "initial_",
        "bond_creating_transitions",
        "bond_destroying_transitions",
    )

    for row in rows:
        key = (row["output_root"], row["mode"], row["horizon"], row["model_path"])
        solver = row["solver"].lower()
        by_instance[key][solver] = row
        if key not in metadata:
            metadata[key] = {
                k: v
                for k, v in row.items()
                if k
                in {
                    "output_root",
                    "mode",
                    "horizon",
                    "filename",
                    "model_path",
                    "reachability_path",
                }
                or k.startswith(structural_prefixes)
            }

    paired = []
    for key, solvers in sorted(by_instance.items()):
        row = dict(metadata[key])
        asp = solvers.get("asp")
        smt = solvers.get("smt")
        row["has_asp"] = 1 if asp else 0
        row["has_smt"] = 1 if smt else 0
        for label, source in [("asp", asp), ("smt", smt)]:
            if not source:
                continue
            row[f"{label}_status"] = source.get("status")
            row[f"{label}_status_class"] = source.get("status_class")
            row[f"{label}_prep_time_s"] = source.get("prep_time_s")
            row[f"{label}_solve_time_s"] = source.get("solve_time_s")
            row[f"{label}_total_time_s"] = source.get("total_time_s")
            row[f"{label}_source_csv"] = source.get("source_csv")

        row["status_agreement"] = (
            1
            if asp
            and smt
            and asp.get("status") == smt.get("status")
            else 0
            if asp and smt
            else ""
        )
        row["both_sat"] = (
            1
            if asp
            and smt
            and asp.get("status") == "SAT"
            and smt.get("status") == "SAT"
            else 0
            if asp and smt
            else ""
        )
        asp_total = asp.get("total_time_s") if asp else None
        smt_total = smt.get("total_time_s") if smt else None
        if isinstance(asp_total, (int, float)) and asp_total > 0 and isinstance(smt_total, (int, float)):
            row["smt_over_asp_total_time"] = smt_total / asp_total
        paired.append(row)

    write_csv(path, paired)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--bench-root", default="benchmarks/places_to_stop")
    parser.add_argument("--outputs", nargs="*", default=CURRENT_OUTPUTS)
    parser.add_argument(
        "--out-dir",
        default="results/final_analysis",
        help="Directory for final CSV artifacts.",
    )
    args = parser.parse_args()

    bench_root = Path(args.bench_root)
    out_dir = Path(args.out_dir)

    print("reading generator metrics...", flush=True)
    generator_metrics = parse_generator_output_csvs(bench_root)
    print(f"generator metric rows: {len(generator_metrics)}", flush=True)

    print("building final rows...", flush=True)
    rows = build_rows(args.outputs, bench_root, generator_metrics)
    print(f"final result rows: {len(rows)}", flush=True)

    final_path = out_dir / "rpn_asp_smt_final_results.csv"
    summary_path = out_dir / "rpn_asp_smt_summary_by_solver_mode_horizon.csv"
    paired_path = out_dir / "rpn_asp_smt_paired_results.csv"
    write_csv(final_path, rows)
    write_summary(summary_path, rows)
    write_paired_results(paired_path, rows)

    print(f"wrote {final_path}", flush=True)
    print(f"wrote {summary_path}", flush=True)
    print(f"wrote {paired_path}", flush=True)


if __name__ == "__main__":
    main()
