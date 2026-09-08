#!/usr/bin/env python3
"""Compare all ASP/SMT models after projecting them to action paths.

One projected action path is the sorted set of visible action atoms:

    fires(T,TS)
    reversesC(T,TS)
    reversesOC(T,TS)

All helper variables and marking variables are ignored.  This is the expensive,
strong check: enumerate all projected ASP paths, enumerate all projected SMT
paths, then compare the two sets.

Use this on small/debug instances first.  On large nets, the number of legal
paths can be enormous.
"""

from __future__ import annotations

import argparse
import csv
import os
import sys
import tempfile
import time
from pathlib import Path
from shutil import which


SCRIPT_DIR = Path(__file__).resolve().parent
PROJECT_ROOT = Path(os.environ.get("PROJECT_ROOT", SCRIPT_DIR.parent)).resolve()
sys.path.insert(0, str(SCRIPT_DIR))
sys.path.insert(0, str(PROJECT_ROOT))

from check_action_path_agreement import (  # noqa: E402
    MODE_TO_ASP_TAG,
    MODE_TO_SMT,
    SolverResult,
    action_var_names,
    asp_encoding,
    asp_extra_args,
    build_index_for_semantics,
    build_smt_for_semantics,
    extract_smt_path,
    parse_clingo_json,
    path_string,
    run_command,
    write_show_file,
)
from rpn_smt.PetriSMT_understanding import parse_lp  # noqa: E402


def enumerate_asp_paths(
    model: Path,
    reachability: Path,
    mode: str,
    asp_dir: Path,
    clingo_bin: str,
    timeout: int,
    strict_reverse: bool,
    max_paths: int,
) -> tuple[SolverResult, set[tuple], bool]:
    with tempfile.TemporaryDirectory(prefix="rpn_all_asp_") as tmp:
        tmpdir = Path(tmp)
        show_file = tmpdir / "show_actions.lp"
        write_show_file(show_file)

        models_arg = "0" if max_paths == 0 else str(max_paths)
        cmd = [
            clingo_bin,
            "--warn=none",
            f"--models={models_arg}",
            "--outf=2",
            "--project",
            *asp_extra_args(mode, strict_reverse),
            str(model),
            str(asp_encoding(mode, asp_dir)),
            str(reachability),
            str(show_file),
        ]

        returncode, stdout, stderr = run_command(cmd, timeout)
        if returncode is None:
            return SolverResult("TIMEOUT", error=stderr), set(), False
        if returncode not in {0, 10, 20, 30}:
            return SolverResult("ERROR", error=(stderr or stdout)[-1000:]), set(), False

        status, paths, error = parse_clingo_json(stdout)
        path_set = set(paths)
        complete = True
        if max_paths != 0 and status == "SAT" and len(path_set) >= max_paths:
            complete = False
        return SolverResult(status, error=error), path_set, complete


def base_smt_lines(
    model: Path,
    reachability: Path,
    general_rules: Path,
    mode: str,
    depth: int | None,
):
    files = [str(model), str(reachability)]
    if general_rules.exists():
        files.append(str(general_rules))
    semantics = MODE_TO_SMT[mode]
    rpn = parse_lp(files)
    build_index_for_semantics(rpn, depth, semantics)
    lines = build_smt_for_semantics(rpn, semantics, emit_model=False)
    if not lines or lines[-1] != "(check-sat)":
        raise RuntimeError("SMT encoder output did not end with (check-sat)")
    return rpn, lines[:-1]


def smt_projection_block(action_names: dict[str, object], path: tuple) -> str:
    true_actions = set(path)
    terms = []
    for name, action in action_names.items():
        terms.append(f"(not {name})" if action in true_actions else name)
    if not terms:
        return "(assert false)"
    if len(terms) == 1:
        return f"(assert {terms[0]})"
    return f"(assert (or {' '.join(terms)}))"


def enumerate_smt_paths_cli(
    model: Path,
    reachability: Path,
    mode: str,
    general_rules: Path,
    z3_bin: str,
    timeout: int,
    max_paths: int,
    depth: int | None,
) -> tuple[SolverResult, set[tuple], bool]:
    rpn, prefix = base_smt_lines(model, reachability, general_rules, mode, depth)
    action_names = action_var_names(rpn, mode)
    paths: set[tuple] = set()
    blocks: list[str] = []

    with tempfile.TemporaryDirectory(prefix="rpn_all_smt_") as tmp:
        tmpdir = Path(tmp)
        complete = False
        while max_paths == 0 or len(paths) < max_paths:
            smt_file = tmpdir / f"iteration_{len(paths)}.smt2"
            smt_file.write_text(
                "\n".join([*prefix, *blocks, "(check-sat)", "(get-model)"]) + "\n",
                encoding="utf-8",
            )

            status, output = run_z3_once(z3_bin, smt_file, timeout)
            if status == "UNSAT":
                complete = True
                return SolverResult("SAT" if paths else "UNSAT"), paths, complete
            if status != "SAT":
                return SolverResult(status, error=output), paths, complete

            path = extract_smt_path(output)
            if path in paths:
                return (
                    SolverResult("ERROR", error="SMT enumeration repeated a projected path"),
                    paths,
                    complete,
                )
            paths.add(path)
            blocks.append(smt_projection_block(action_names, path))

        return SolverResult("SAT" if paths else "UNSAT"), paths, complete


def run_z3_once(z3_bin: str, smt_file: Path, timeout: int) -> tuple[str, str]:
    returncode, stdout, stderr = run_command([z3_bin, str(smt_file)], timeout)
    combined = (stdout or "") + "\n" + (stderr or "")
    if returncode is None:
        return "TIMEOUT", combined[-1000:]
    first = (stdout or "").strip().splitlines()
    first_word = first[0].strip().lower() if first else ""
    if first_word == "sat":
        return "SAT", stdout
    if first_word == "unsat":
        return "UNSAT", stdout
    if first_word == "unknown":
        return "UNKNOWN", combined[-1000:]
    return "ERROR", combined[-1000:]


def derive_reachability(model: Path, mode: str, horizon: int | None) -> Path:
    tag = MODE_TO_ASP_TAG[mode]
    if horizon is None:
        return model.with_name(f"reachability_{tag}_{model.name}")
    return model.with_name(f"reachability_{tag}_h{horizon}_{model.name}")


def write_paths(path: Path, paths: set[tuple]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["path_id", "actions"])
        for idx, action_path in enumerate(sorted(paths), start=1):
            writer.writerow([idx, path_string(action_path)])


def print_difference(label: str, paths: set[tuple], max_items: int) -> None:
    print(f"{label}: {len(paths)}")
    for path in sorted(paths)[:max_items]:
        print(f"  {path_string(path) or '<empty>'}")


def compare_one(args, model: Path, reachability: Path) -> int:
    clingo_bin = args.clingo_bin or which("clingo")
    z3_bin = args.z3_bin or which("z3")
    if not clingo_bin:
        raise SystemExit("clingo not found; set --clingo-bin or CLINGO_BIN")
    if not z3_bin:
        raise SystemExit("z3 not found; set --z3-bin or Z3_BIN")

    print(f"[INSTANCE] {model}")
    print(f"[REACH]    {reachability}")
    print(f"[MODE]     {args.mode}")
    if args.max_paths:
        print(f"[LIMIT]    max projected paths per solver = {args.max_paths}")
    else:
        print("[LIMIT]    all projected paths")

    t0 = time.perf_counter()
    asp_result, asp_paths, asp_complete = enumerate_asp_paths(
        model,
        reachability,
        args.mode,
        Path(args.asp_dir),
        clingo_bin,
        args.timeout,
        args.strict_asp_reverse,
        args.max_paths,
    )
    t1 = time.perf_counter()
    print(
        f"[ASP] status={asp_result.status} paths={len(asp_paths)} "
        f"complete={asp_complete} time={t1 - t0:.3f}s"
    )
    if asp_result.error:
        print(f"[ASP ERROR] {asp_result.error}")

    smt_result, smt_paths, smt_complete = enumerate_smt_paths_cli(
        model,
        reachability,
        args.mode,
        Path(args.general_rules),
        z3_bin,
        args.timeout,
        args.max_paths,
        args.depth,
    )
    t2 = time.perf_counter()
    print(
        f"[SMT] status={smt_result.status} paths={len(smt_paths)} "
        f"complete={smt_complete} time={t2 - t1:.3f}s"
    )
    if smt_result.error:
        print(f"[SMT ERROR] {smt_result.error}")

    asp_only = asp_paths - smt_paths
    smt_only = smt_paths - asp_paths
    equal = asp_result.status == smt_result.status and asp_paths == smt_paths

    print(f"[EQUAL] {equal}")
    print_difference("ASP-only paths", asp_only, args.show)
    print_difference("SMT-only paths", smt_only, args.show)

    if args.output_prefix:
        prefix = Path(args.output_prefix)
        write_paths(prefix.with_suffix(".asp_paths.csv"), asp_paths)
        write_paths(prefix.with_suffix(".smt_paths.csv"), smt_paths)
        write_paths(prefix.with_suffix(".asp_only.csv"), asp_only)
        write_paths(prefix.with_suffix(".smt_only.csv"), smt_only)
        print(f"[WROTE] {prefix.with_suffix('.asp_paths.csv')}")
        print(f"[WROTE] {prefix.with_suffix('.smt_paths.csv')}")
        print(f"[WROTE] {prefix.with_suffix('.asp_only.csv')}")
        print(f"[WROTE] {prefix.with_suffix('.smt_only.csv')}")

    if not asp_complete or not smt_complete:
        print("[WARNING] enumeration hit the configured max-path limit before proving completeness")
        return 3
    return 0 if equal else 2


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("model", help="model .lp")
    parser.add_argument("reachability", nargs="?", help="reachability .lp")
    parser.add_argument("--mode", required=True, choices=["Forward", "Causal", "NonCausal"])
    parser.add_argument("--horizon", type=int, help="derive reachability filename for this horizon")
    parser.add_argument("--depth", type=int, help="override SMT action horizon")
    parser.add_argument("--timeout", type=int, default=300, help="timeout per solver call")
    parser.add_argument(
        "--max-paths",
        type=int,
        default=0,
        help="0 means enumerate all paths; positive values stop after this many",
    )
    parser.add_argument("--show", type=int, default=20, help="show first N differing paths")
    parser.add_argument("--output-prefix", help="write path sets to PREFIX.*.csv")
    parser.add_argument(
        "--strict-asp-reverse",
        action="store_true",
        help="do not pass -c avoid_immediate_reverse=0 to causal/nonCausal ASP",
    )
    parser.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    parser.add_argument("--general-rules", default=str(PROJECT_ROOT / "asp" / "general_rules.lp"))
    parser.add_argument("--clingo-bin", default=os.environ.get("CLINGO_BIN"))
    parser.add_argument("--z3-bin", default=os.environ.get("Z3_BIN"))
    args = parser.parse_args()

    model = Path(args.model)
    reachability = Path(args.reachability) if args.reachability else derive_reachability(
        model, args.mode, args.horizon
    )
    if not reachability.exists():
        raise SystemExit(f"reachability file does not exist: {reachability}")

    return compare_one(args, model, reachability)


if __name__ == "__main__":
    raise SystemExit(main())
