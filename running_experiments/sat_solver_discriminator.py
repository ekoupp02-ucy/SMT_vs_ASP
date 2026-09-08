#!/usr/bin/env python3
"""Run a SAT-solver discriminator on Boolean SMT encodings.

The experiment samples instances from existing ASP/SMT result CSVs, translates
the same model+reachability pair to SMT-LIB, converts pure Boolean SMT to
DIMACS CNF with z3py, and solves the CNF with kissat/CaDiCaL.
"""

from __future__ import annotations

import argparse
import csv
import os
import random
import re
import shutil
import subprocess
import sys
import tempfile
import time
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path


MODE_TO_TAG = {
    "Forward": "forward",
    "Causal": "causal",
    "NonCausal": "nonCausal",
}

MODE_TO_SMT = {
    "Forward": "forward",
    "Causal": "causal",
    "NonCausal": "noncausal",
}


@dataclass(frozen=True)
class Instance:
    mode: str
    horizon: int
    place_value: str
    rules: str
    bond_type: str
    param_folder: str
    filename: str
    model_path: Path
    reachability_path: Path
    asp_total: str = ""
    smt_total: str = ""


def parse_args() -> argparse.Namespace:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output-root", required=True, help="existing result root, e.g. OUTPUT_compare_h10_forward")
    ap.add_argument("--bench-root", default="benchmarks", help="benchmark root containing places_to_stop")
    ap.add_argument("--mode", required=True, choices=sorted(MODE_TO_TAG))
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--samples-per-place", type=int, default=10)
    ap.add_argument("--places", default="10,20,30,40,50,60,70,80,90,100")
    ap.add_argument("--seed", type=int, default=20260720)
    ap.add_argument("--sat-solver-bin", default="", help="kissat/cadical binary; auto-detected if omitted")
    ap.add_argument("--timeout", type=int, default=2000)
    ap.add_argument("--smt-encoder", default="rpn_smt/PetriSMT_understanding.py")
    ap.add_argument("--general-rules", default="asp/general_rules.lp")
    ap.add_argument("--z3-bin", default=os.environ.get("Z3_BIN", "z3"))
    ap.add_argument("--out", required=True)
    ap.add_argument("--tmp-root", default=os.environ.get("RPN_TEMP_ROOT", "results/sat_discriminator/tmp"))
    ap.add_argument("--keep-temp", action="store_true")
    ap.add_argument("--allow-asp-only", action="store_true", help="sample ASP SAT rows even if no matching SMT SAT row exists")
    return ap.parse_args()


def csv_param_folder(csv_path: Path, bond_type: str) -> str:
    name = csv_path.name
    if not name.endswith("_performance_detailed.csv"):
        raise ValueError(f"unexpected CSV name: {csv_path}")
    stem = name[: -len("_performance_detailed.csv")]
    stem = re.sub(r"_h\d+$", "", stem)
    suffix = f"_{bond_type}"
    if stem.endswith(suffix):
        stem = stem[: -len(suffix)]
    return stem


def rows_for(output_root: Path, solver: str, mode: str, horizon: int, bench_root: Path) -> dict[tuple, dict]:
    base = output_root / solver / "auto" / "places_to_stop" / mode
    rows: dict[tuple, dict] = {}
    if not base.exists():
        return rows

    for csv_path in base.rglob("*_performance_detailed.csv"):
        parts = csv_path.relative_to(base).parts
        if len(parts) < 4:
            continue
        place_value, rules, bond_type = parts[0], parts[1], parts[2]
        param_folder = csv_param_folder(csv_path, bond_type)

        with csv_path.open(newline="", errors="ignore") as handle:
            for row in csv.DictReader(handle):
                if (row.get("Status") or "").strip() != "SAT":
                    continue
                row_horizon = int(float(row.get("Horizon") or horizon))
                if row_horizon != horizon:
                    continue
                filename = (row.get("Filename") or row.get("File") or "").strip()
                if not filename:
                    continue

                model_path = bench_root / "places_to_stop" / place_value / rules / bond_type / param_folder / filename
                tag = MODE_TO_TAG[mode]
                if horizon == 10:
                    reach_name = f"reachability_{tag}_{filename}"
                else:
                    reach_name = f"reachability_{tag}_h{horizon}_{filename}"
                reachability_path = model_path.with_name(reach_name)

                key = (mode, horizon, place_value, rules, bond_type, param_folder, filename)
                rows[key] = {
                    "mode": mode,
                    "horizon": horizon,
                    "place_value": place_value,
                    "rules": rules,
                    "bond_type": bond_type,
                    "param_folder": param_folder,
                    "filename": filename,
                    "model_path": model_path,
                    "reachability_path": reachability_path,
                    "total": row.get("TotalTime(s)") or "",
                }
    return rows


def sample_instances(args: argparse.Namespace) -> list[Instance]:
    output_root = Path(args.output_root)
    bench_root = Path(args.bench_root)
    allowed_places = {p.strip() for p in args.places.split(",") if p.strip()}

    asp_rows = rows_for(output_root, "ASP", args.mode, args.horizon, bench_root)
    smt_rows = rows_for(output_root, "SMT", args.mode, args.horizon, bench_root)

    keys = set(asp_rows)
    if not args.allow_asp_only:
        keys &= set(smt_rows)
    keys = {k for k in keys if k[2] in allowed_places}

    by_place: dict[str, list[tuple]] = defaultdict(list)
    for key in keys:
        rec = asp_rows[key]
        if rec["model_path"].exists() and rec["reachability_path"].exists():
            by_place[key[2]].append(key)

    rng = random.Random(args.seed)
    selected: list[Instance] = []
    for place in sorted(by_place, key=lambda x: int(x)):
        keys_here = by_place[place]
        rng.shuffle(keys_here)
        for key in keys_here[: args.samples_per_place]:
            asp = asp_rows[key]
            smt = smt_rows.get(key, {})
            selected.append(
                Instance(
                    mode=args.mode,
                    horizon=args.horizon,
                    place_value=asp["place_value"],
                    rules=asp["rules"],
                    bond_type=asp["bond_type"],
                    param_folder=asp["param_folder"],
                    filename=asp["filename"],
                    model_path=asp["model_path"],
                    reachability_path=asp["reachability_path"],
                    asp_total=asp.get("total", ""),
                    smt_total=smt.get("total", ""),
                )
            )
    return selected


def find_sat_solver(requested: str) -> str:
    if requested:
        found = shutil.which(requested) or requested
        if Path(found).exists() or shutil.which(found):
            return found
        raise FileNotFoundError(f"SAT solver not found: {requested}")
    for name in ("kissat", "cadical"):
        found = shutil.which(name)
        if found:
            return found
    raise FileNotFoundError("Could not find kissat or cadical in PATH. Set --sat-solver-bin.")


def run_command(cmd: list[str], timeout: int) -> tuple[str, float, str]:
    start = time.perf_counter()
    try:
        proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=timeout)
    except subprocess.TimeoutExpired as exc:
        elapsed = time.perf_counter() - start
        return "TIMEOUT", elapsed, (exc.stdout or "") + "\n" + (exc.stderr or "")
    elapsed = time.perf_counter() - start
    returncode = proc.returncode
    output = (proc.stdout or "") + "\n" + (proc.stderr or "")
    if returncode != 0:
        return "ERROR", elapsed, output[-1000:]
    return "OK", elapsed, output


def translate_to_smt(args: argparse.Namespace, inst: Instance, smt_path: Path) -> tuple[str, float, str]:
    cmd = [
        sys.executable,
        args.smt_encoder,
        str(inst.model_path),
        str(inst.reachability_path),
        args.general_rules,
        "-s",
        MODE_TO_SMT[inst.mode],
        "-o",
        str(smt_path),
    ]
    status, elapsed, output = run_command(cmd, args.timeout + 10)
    if status != "OK" or not smt_path.exists():
        return "TRANSLATE_FAILED", elapsed, output
    return "OK", elapsed, ""


def pure_boolean_smt(smt_path: Path) -> bool:
    non_bool = re.compile(r"^\(declare-const\s+\S+\s+(?!Bool\))")
    with smt_path.open(errors="ignore") as handle:
        for line in handle:
            if non_bool.search(line.strip()):
                return False
    return True


def ast_name(expr) -> str:
    return str(expr.decl().name())


def write_dimacs_with_z3py(smt_path: Path, cnf_path: Path) -> tuple[int, int, float]:
    start = time.perf_counter()
    import z3  # imported here so --help works without z3py

    formulas = z3.parse_smt2_file(str(smt_path))
    goal = z3.Goal()
    goal.add(*formulas)
    tactic = z3.Then("simplify", "propagate-values", "tseitin-cnf")
    result = tactic(goal)
    if len(result) != 1:
        raise ValueError(f"expected one CNF subgoal, got {len(result)}")

    var_ids: dict[str, int] = {}
    clauses: list[list[int]] = []

    def lit_to_int(expr) -> int | None:
        if z3.is_true(expr):
            return None
        if z3.is_false(expr):
            return 0
        sign = 1
        if z3.is_not(expr):
            sign = -1
            expr = expr.arg(0)
        if expr.num_args() != 0 or expr.sort().kind() != z3.Z3_BOOL_SORT:
            raise ValueError(f"non-literal in CNF: {expr}")
        name = ast_name(expr)
        if name not in var_ids:
            var_ids[name] = len(var_ids) + 1
        return sign * var_ids[name]

    for formula in result[0]:
        if z3.is_true(formula):
            continue
        if z3.is_false(formula):
            clauses.append([])
            continue
        if z3.is_or(formula):
            clause = []
            tautology = False
            seen = set()
            for child in formula.children():
                lit = lit_to_int(child)
                if lit is None:
                    tautology = True
                    break
                if lit == 0:
                    continue
                if -lit in seen:
                    tautology = True
                    break
                seen.add(lit)
                clause.append(lit)
            if not tautology:
                clauses.append(clause)
        else:
            lit = lit_to_int(formula)
            if lit is None:
                continue
            clauses.append([] if lit == 0 else [lit])

    with cnf_path.open("w") as handle:
        handle.write(f"p cnf {len(var_ids)} {len(clauses)}\n")
        for clause in clauses:
            handle.write(" ".join(str(x) for x in clause) + " 0\n")

    return len(var_ids), len(clauses), time.perf_counter() - start


def solve_dimacs(solver_bin: str, cnf_path: Path, timeout: int) -> tuple[str, float, str]:
    start = time.perf_counter()
    try:
        proc = subprocess.run(
            [solver_bin, str(cnf_path)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=timeout,
        )
    except subprocess.TimeoutExpired as exc:
        elapsed = time.perf_counter() - start
        output = (exc.stdout or "") + "\n" + (exc.stderr or "")
        return "TIMEOUT", elapsed, output[-500:]

    elapsed = time.perf_counter() - start
    output = (proc.stdout or "") + "\n" + (proc.stderr or "")

    # Kissat/CaDiCaL/MiniSAT convention: 10 = SAT, 20 = UNSAT.
    if proc.returncode == 10:
        return "SAT", elapsed, ""
    if proc.returncode == 20:
        return "UNSAT", elapsed, ""

    text = output.upper()
    if "UNSATISFIABLE" in text:
        return "UNSAT", elapsed, ""
    if "SATISFIABLE" in text:
        return "SAT", elapsed, ""
    return "UNKNOWN" if proc.returncode == 0 else "ERROR", elapsed, output[-500:]


def solve_z3(z3_bin: str, smt_path: Path, timeout: int) -> tuple[str, float, str]:
    status, elapsed, output = run_command([z3_bin, str(smt_path)], timeout)
    text = output.lower()
    if "unsat" in text:
        return "UNSAT", elapsed, ""
    if "sat" in text:
        return "SAT", elapsed, ""
    if status == "TIMEOUT":
        return "TIMEOUT", elapsed, output[-500:]
    return "UNKNOWN" if status == "OK" else "ERROR", elapsed, output[-500:]


def main() -> int:
    args = parse_args()
    sat_solver = find_sat_solver(args.sat_solver_bin)
    instances = sample_instances(args)
    if not instances:
        print("No sample instances found. Check output root/mode/horizon and reachability files.", file=sys.stderr)
        return 2

    out_path = Path(args.out)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    tmp_root = Path(args.tmp_root)
    tmp_root.mkdir(parents=True, exist_ok=True)

    fieldnames = [
        "mode",
        "horizon",
        "place_value",
        "rules",
        "bond_type",
        "param_folder",
        "filename",
        "model_path",
        "reachability_path",
        "asp_total_csv",
        "smt_total_csv",
        "smt_translate_status",
        "smt_translate_time",
        "pure_boolean",
        "cnf_status",
        "cnf_time",
        "cnf_vars",
        "cnf_clauses",
        "sat_solver",
        "sat_status",
        "sat_time",
        "z3_status",
        "z3_time",
        "note",
    ]

    with out_path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()

        for idx, inst in enumerate(instances, start=1):
            workdir_obj = tempfile.TemporaryDirectory(dir=tmp_root, prefix=f"satdisc_{idx}_")
            workdir = Path(workdir_obj.name)
            smt_path = workdir / "instance.smt2"
            cnf_path = workdir / "instance.cnf"

            row = {
                "mode": inst.mode,
                "horizon": inst.horizon,
                "place_value": inst.place_value,
                "rules": inst.rules,
                "bond_type": inst.bond_type,
                "param_folder": inst.param_folder,
                "filename": inst.filename,
                "model_path": str(inst.model_path),
                "reachability_path": str(inst.reachability_path),
                "asp_total_csv": inst.asp_total,
                "smt_total_csv": inst.smt_total,
                "sat_solver": Path(sat_solver).name,
                "note": "",
            }

            print(f"[{idx}/{len(instances)}] {inst.mode} h{inst.horizon} {inst.model_path}", flush=True)
            tr_status, tr_time, tr_note = translate_to_smt(args, inst, smt_path)
            row["smt_translate_status"] = tr_status
            row["smt_translate_time"] = round(tr_time, 6)
            if tr_status != "OK":
                row["note"] = tr_note[-300:]
                writer.writerow(row)
                handle.flush()
                if not args.keep_temp:
                    workdir_obj.cleanup()
                continue

            row["pure_boolean"] = pure_boolean_smt(smt_path)
            if not row["pure_boolean"]:
                row["cnf_status"] = "SKIPPED_NON_BOOLEAN"
                writer.writerow(row)
                handle.flush()
                if not args.keep_temp:
                    workdir_obj.cleanup()
                continue

            try:
                cnf_vars, cnf_clauses, cnf_time = write_dimacs_with_z3py(smt_path, cnf_path)
                row["cnf_status"] = "OK"
                row["cnf_time"] = round(cnf_time, 6)
                row["cnf_vars"] = cnf_vars
                row["cnf_clauses"] = cnf_clauses
            except Exception as exc:
                row["cnf_status"] = "CNF_FAILED"
                row["note"] = repr(exc)
                writer.writerow(row)
                handle.flush()
                if not args.keep_temp:
                    workdir_obj.cleanup()
                continue

            sat_status, sat_time, sat_note = solve_dimacs(sat_solver, cnf_path, args.timeout)
            row["sat_status"] = sat_status
            row["sat_time"] = round(sat_time, 6)
            if sat_note:
                row["note"] = sat_note[-300:]

            z3_status, z3_time, z3_note = solve_z3(args.z3_bin, smt_path, args.timeout)
            row["z3_status"] = z3_status
            row["z3_time"] = round(z3_time, 6)
            if z3_note and not row["note"]:
                row["note"] = z3_note[-300:]

            writer.writerow(row)
            handle.flush()
            if not args.keep_temp:
                workdir_obj.cleanup()

    print(f"Wrote {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
