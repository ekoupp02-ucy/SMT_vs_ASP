#!/usr/bin/env python3
"""Check ASP/SMT agreement on projected execution paths.

The timing CSVs only tell us SAT/UNSAT.  This checker looks at the thing we
actually care about when debugging the encodings: the visible action path,
projected to fires/reverses atoms.

Default check for each instance:
  1. Ask ASP for one witness path.
  2. Ask SMT for one witness path.
  3. Force the ASP path in SMT and check it is accepted.
  4. Force the SMT path in ASP and check it is accepted.

Optional exhaustive mode compares the set of projected action paths for small
instances only.  It intentionally projects away all helper variables.
"""

from __future__ import annotations

import argparse
import csv
import inspect
import json
import os
import re
import subprocess
import sys
import tempfile
from dataclasses import dataclass
from pathlib import Path
from shutil import which
from typing import Iterable


PROJECT_ROOT = Path(
    os.environ.get("PROJECT_ROOT", Path(__file__).resolve().parents[1])
).resolve()
sys.path.insert(0, str(PROJECT_ROOT))

from rpn_smt.PetriSMT_understanding import (  # noqa: E402
    build_index,
    build_smt,
    fi,
    parse_lp,
    rc,
    ro,
)


MODE_TO_ASP_TAG = {"Forward": "forward", "Causal": "causal", "NonCausal": "nonCausal"}
MODE_TO_SMT = {"Forward": "forward", "Causal": "causal", "NonCausal": "noncausal"}
MODE_TO_ENCODING = {
    "Forward": "forwardCycles.lp",
    "Causal": "causalCycles.lp",
    "NonCausal": "nonCausalCycles.lp",
}

ASP_ACTION_RE = re.compile(r"^(fires|reversesC|reversesOC)\(([^,()]+),(\d+)\)$")
DEFINE_BOOL_RE = re.compile(
    r"\(define-fun\s+([^\s()]+)\s+\(\)\s+Bool\s+(true|false)\s*\)",
    re.DOTALL,
)


def build_index_for_semantics(rpn, horizon=None, semantics="noncausal"):
    """Call PetriSMT_understanding.build_index across encoder versions.

    Older copies accepted only (rpn, horizon).  Newer optimized copies also
    accept semantics, which avoids building noncausal helper structures for
    forward/causal.  The checker should run with either copy.
    """
    params = inspect.signature(build_index).parameters
    if "semantics" in params:
        return build_index(rpn, horizon, semantics)
    if horizon is None:
        return build_index(rpn)
    return build_index(rpn, horizon)


def build_smt_for_semantics(rpn, semantics, emit_model=False):
    """Call PetriSMT_understanding.build_smt across encoder versions."""
    params = inspect.signature(build_smt).parameters
    if "emit_model" in params:
        return build_smt(rpn, semantics, emit_model=emit_model)
    lines = build_smt(rpn, semantics)
    if emit_model and "(get-model)" not in lines:
        lines = [*lines, "(get-model)"]
    if not emit_model:
        lines = [line for line in lines if line != "(get-model)"]
    return lines


@dataclass(frozen=True, order=True)
class Action:
    ts: int
    kind: str
    transition: str

    def asp_atom(self) -> str:
        return f"{self.kind}({self.transition},{self.ts})"

    def pretty(self) -> str:
        return f"{self.ts}:{self.kind}({self.transition})"


@dataclass
class SolverResult:
    status: str
    path: tuple[Action, ...] = ()
    error: str = ""


def run_command(cmd: list[str], timeout: int) -> tuple[int | None, str, str]:
    try:
        proc = subprocess.run(
            cmd,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=timeout,
        )
        return proc.returncode, proc.stdout or "", proc.stderr or ""
    except subprocess.TimeoutExpired as exc:
        return None, exc.stdout or "", "TIMEOUT"


def parse_asp_action(atom: str) -> Action | None:
    match = ASP_ACTION_RE.match(atom)
    if not match:
        return None
    kind, transition, ts = match.groups()
    return Action(int(ts), kind, transition)


def parse_smt_action(name: str) -> Action | None:
    for kind in ("reversesOC", "reversesC", "fires"):
        prefix = f"{kind}_"
        if not name.startswith(prefix):
            continue
        rest = name[len(prefix) :]
        if "_" not in rest:
            return None
        transition, ts = rest.rsplit("_", 1)
        if not ts.isdigit():
            return None
        return Action(int(ts), kind, transition)
    return None


def path_key(actions: Iterable[Action]) -> tuple[Action, ...]:
    return tuple(sorted(actions))


def path_string(actions: Iterable[Action]) -> str:
    items = [a.pretty() for a in sorted(actions)]
    return ";".join(items)


def asp_extra_args(mode: str, strict_reverse: bool) -> list[str]:
    if mode in {"Causal", "NonCausal"} and not strict_reverse:
        return ["-c", "avoid_immediate_reverse=0"]
    return []


def asp_encoding(mode: str, asp_dir: Path) -> Path:
    return asp_dir / MODE_TO_ENCODING[mode]


def write_show_file(path: Path) -> None:
    path.write_text(
        "#show fires/2.\n"
        "#show reversesC/2.\n"
        "#show reversesOC/2.\n",
        encoding="utf-8",
    )


def parse_clingo_json(stdout: str) -> tuple[str, list[tuple[Action, ...]], str]:
    try:
        data = json.loads(stdout)
    except json.JSONDecodeError as exc:
        return "ERROR", [], f"could not parse clingo JSON: {exc}"

    result = str(data.get("Result", "")).upper()
    if result == "UNSATISFIABLE":
        return "UNSAT", [], ""
    if result not in {"SATISFIABLE", "OPTIMUM FOUND"}:
        return "UNKNOWN", [], f"clingo result was {result or '<missing>'}"

    paths: list[tuple[Action, ...]] = []
    for call in data.get("Call", []):
        for witness in call.get("Witnesses", []):
            atoms = witness.get("Value", [])
            actions = [a for atom in atoms if (a := parse_asp_action(atom))]
            paths.append(path_key(actions))

    return "SAT", paths, ""


def run_asp(
    model: Path,
    reachability: Path,
    mode: str,
    asp_dir: Path,
    clingo_bin: str,
    timeout: int,
    strict_reverse: bool,
    force_path: tuple[Action, ...] | None = None,
    all_models: bool = False,
    project: bool = False,
    max_models: int = 1,
) -> SolverResult | tuple[SolverResult, set[tuple[Action, ...]], bool]:
    with tempfile.TemporaryDirectory(prefix="rpn_path_") as tmp:
        tmpdir = Path(tmp)
        show_file = tmpdir / "show_actions.lp"
        write_show_file(show_file)

        force_file = None
        if force_path is not None:
            rpn = parse_lp([str(model), str(reachability)])
            build_index_for_semantics(rpn, semantics=MODE_TO_SMT[mode])
            force_file = tmpdir / "force_path.lp"
            force_file.write_text(
                asp_force_path_program(rpn.transitions, rpn.horizon, mode, force_path),
                encoding="utf-8",
            )

        models_arg = "0" if all_models and max_models == 0 else str(max_models)
        cmd = [clingo_bin, "--warn=none", f"--models={models_arg}", "--outf=2"]
        if project:
            cmd.append("--project")
        cmd.extend(asp_extra_args(mode, strict_reverse))
        cmd.extend([str(model), str(asp_encoding(mode, asp_dir)), str(reachability), str(show_file)])
        if force_file is not None:
            cmd.append(str(force_file))

        returncode, stdout, stderr = run_command(cmd, timeout)
        if returncode is None:
            result = SolverResult("TIMEOUT", error=stderr)
        elif returncode not in {0, 10, 20, 30}:
            result = SolverResult("ERROR", error=(stderr or stdout)[-1000:])
        else:
            status, paths, error = parse_clingo_json(stdout)
            result = SolverResult(status, paths[0] if paths else (), error=error)

        if not all_models:
            return result

        status, paths, error = parse_clingo_json(stdout)
        path_set = set(paths)
        more_raw = ""
        try:
            more_raw = str(json.loads(stdout).get("Models", {}).get("More", "")).lower()
        except json.JSONDecodeError:
            pass
        complete = status != "SAT" or more_raw not in {"yes", "true", "1"}
        return SolverResult(status, error=error), path_set, complete


def asp_force_path_program(
    transitions: Iterable[str],
    horizon: int,
    mode: str,
    force_path: tuple[Action, ...],
) -> str:
    expected = {(a.kind, a.transition, a.ts) for a in force_path}
    reverse_kind = None
    if mode == "Causal":
        reverse_kind = "reversesC"
    elif mode == "NonCausal":
        reverse_kind = "reversesOC"

    lines = ["% exact projected action path forced by check_action_path_agreement.py"]
    for ts in range(horizon):
        for t in transitions:
            fire = ("fires", t, ts) in expected
            lines.append(f":- {'not ' if fire else ''}fires({t},{ts}).")
            if reverse_kind is not None:
                rev = (reverse_kind, t, ts) in expected
                lines.append(f":- {'not ' if rev else ''}{reverse_kind}({t},{ts}).")

    return "\n".join(lines) + "\n"


def action_var_names(rpn, mode: str) -> dict[str, Action]:
    names: dict[str, Action] = {}
    for ts in range(rpn.horizon):
        for t in rpn.transitions:
            names[fi(t, ts)] = Action(ts, "fires", t)
            if mode == "Causal":
                names[rc(t, ts)] = Action(ts, "reversesC", t)
            elif mode == "NonCausal":
                names[ro(t, ts)] = Action(ts, "reversesOC", t)
    return names


def smt_force_assertions(rpn, mode: str, force_path: tuple[Action, ...]) -> list[str]:
    expected = {a for a in force_path}
    assertions = ["; exact projected action path forced by check_action_path_agreement.py"]
    for name, action in action_var_names(rpn, mode).items():
        value = "true" if action in expected else "false"
        assertions.append(f"(assert (= {name} {value}))")
    return assertions


def build_smt_file(
    model: Path,
    reachability: Path,
    general_rules: Path,
    mode: str,
    out_file: Path,
    force_path: tuple[Action, ...] | None = None,
    emit_model: bool = False,
    depth: int | None = None,
):
    files = [str(model), str(reachability)]
    if general_rules.exists():
        files.append(str(general_rules))

    semantics = MODE_TO_SMT[mode]
    rpn = parse_lp(files)
    build_index_for_semantics(rpn, depth, semantics)
    lines = build_smt_for_semantics(rpn, semantics, emit_model=False)

    if force_path is not None:
        try:
            check_sat_index = len(lines) - 1 - list(reversed(lines)).index("(check-sat)")
        except ValueError as exc:
            raise RuntimeError("SMT encoder output did not contain (check-sat)") from exc
        lines[check_sat_index:check_sat_index] = smt_force_assertions(rpn, mode, force_path)

    if emit_model:
        lines.append("(get-model)")

    out_file.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return rpn


def run_z3(z3_bin: str, smt_file: Path, timeout: int) -> tuple[str, str]:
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


def extract_smt_path(z3_stdout: str) -> tuple[Action, ...]:
    actions = []
    for name, value in DEFINE_BOOL_RE.findall(z3_stdout):
        if value != "true":
            continue
        action = parse_smt_action(name)
        if action is not None:
            actions.append(action)
    return path_key(actions)


def run_smt(
    model: Path,
    reachability: Path,
    mode: str,
    general_rules: Path,
    z3_bin: str,
    timeout: int,
    force_path: tuple[Action, ...] | None = None,
    get_model: bool = False,
    keep_smt: Path | None = None,
    depth: int | None = None,
) -> SolverResult:
    with tempfile.TemporaryDirectory(prefix="rpn_path_smt_") as tmp:
        smt_file = keep_smt if keep_smt is not None else Path(tmp) / "instance.smt2"
        build_smt_file(
            model,
            reachability,
            general_rules,
            mode,
            smt_file,
            force_path=force_path,
            emit_model=get_model,
            depth=depth,
        )
        status, output = run_z3(z3_bin, smt_file, timeout)
        path = extract_smt_path(output) if status == "SAT" and get_model else ()
        return SolverResult(status, path, "" if status in {"SAT", "UNSAT"} else output)


def enumerate_smt_paths(
    model: Path,
    reachability: Path,
    mode: str,
    general_rules: Path,
    timeout: int,
    max_paths: int,
    depth: int | None = None,
) -> tuple[SolverResult, set[tuple[Action, ...]], bool]:
    try:
        import z3  # type: ignore
    except Exception as exc:  # pragma: no cover - depends on the machine
        return SolverResult("SKIPPED", error=f"python z3 module is unavailable: {exc}"), set(), False

    with tempfile.TemporaryDirectory(prefix="rpn_path_enum_") as tmp:
        smt_file = Path(tmp) / "instance.smt2"
        rpn = build_smt_file(model, reachability, general_rules, mode, smt_file, depth=depth)

        formulas = z3.parse_smt2_file(str(smt_file))
        solver = z3.Solver()
        solver.set(timeout=timeout * 1000)
        solver.add(formulas)

        action_vars = {
            name: (z3.Bool(name), action)
            for name, action in action_var_names(rpn, mode).items()
        }

        paths: set[tuple[Action, ...]] = set()
        complete = False
        while max_paths == 0 or len(paths) < max_paths:
            check = solver.check()
            if check == z3.unsat:
                complete = True
                break
            if check == z3.unknown:
                return SolverResult("UNKNOWN", error=str(solver.reason_unknown())), paths, complete
            model_z3 = solver.model()
            values = {}
            true_actions = []
            for name, (var, action) in action_vars.items():
                is_true = z3.is_true(model_z3.eval(var, model_completion=True))
                values[name] = is_true
                if is_true:
                    true_actions.append(action)
            paths.add(path_key(true_actions))

            block_terms = []
            for name, (var, _action) in action_vars.items():
                block_terms.append(z3.Not(var) if values[name] else var)
            solver.add(z3.Or(block_terms))

        return SolverResult("SAT" if paths else "UNSAT"), paths, complete


def derive_reachability(model: Path, mode: str, horizon: int | None) -> Path:
    tag = MODE_TO_ASP_TAG[mode]
    if horizon is None:
        name = f"reachability_{tag}_{model.name}"
    else:
        name = f"reachability_{tag}_h{horizon}_{model.name}"
    return model.with_name(name)


def iter_instances(args) -> list[tuple[Path, Path]]:
    if args.model:
        if not args.reachability:
            raise SystemExit("single-instance mode needs both MODEL and REACHABILITY")
        return [(Path(args.model), Path(args.reachability))]

    models: list[Path] = []
    if args.models_file:
        models = [
            Path(line.strip())
            for line in Path(args.models_file).read_text(encoding="utf-8").splitlines()
            if line.strip()
        ]
    elif args.results_root:
        root = Path(args.results_root)
        models = sorted(
            p
            for p in root.rglob("randomPN_*.lp")
            if "reachability" not in p.name
            and "ground" not in p.name
            and "_dont_use" not in p.name
        )
    else:
        raise SystemExit("provide MODEL REACHABILITY, --models-file, or --results-root")

    if args.limit is not None:
        models = models[: args.limit]

    return [(model, derive_reachability(model, args.mode, args.horizon)) for model in models]


def classify(
    asp_result: SolverResult,
    smt_result: SolverResult,
    smt_accepts_asp: SolverResult | None,
    asp_accepts_smt: SolverResult | None,
) -> str:
    if asp_result.status != smt_result.status:
        return "STATUS_MISMATCH"
    if asp_result.status == "UNSAT":
        return "AGREE_UNSAT"
    if asp_result.status != "SAT":
        return "INCONCLUSIVE"
    if smt_accepts_asp and smt_accepts_asp.status != "SAT":
        return "PATH_MISMATCH_ASP_PATH_REJECTED_BY_SMT"
    if asp_accepts_smt and asp_accepts_smt.status != "SAT":
        return "PATH_MISMATCH_SMT_PATH_REJECTED_BY_ASP"
    return "AGREE_WITNESS_PATHS"


def check_instance(args, model: Path, reachability: Path) -> dict[str, str]:
    clingo_bin = args.clingo_bin or which("clingo")
    z3_bin = args.z3_bin or which("z3")
    if not clingo_bin:
        raise SystemExit("clingo not found; set --clingo-bin or CLINGO_BIN")
    if not z3_bin and not args.exhaustive:
        raise SystemExit("z3 not found; set --z3-bin or Z3_BIN")

    asp_dir = Path(args.asp_dir)
    general_rules = Path(args.general_rules)
    strict_reverse = args.strict_asp_reverse

    asp_result = run_asp(
        model,
        reachability,
        args.mode,
        asp_dir,
        clingo_bin,
        args.timeout,
        strict_reverse,
    )
    assert isinstance(asp_result, SolverResult)

    smt_result = SolverResult("SKIPPED")
    if z3_bin:
        smt_result = run_smt(
            model,
            reachability,
            args.mode,
            general_rules,
            z3_bin,
            args.timeout,
            get_model=True,
            depth=args.depth,
        )

    smt_accepts_asp = None
    asp_accepts_smt = None
    if asp_result.status == "SAT" and z3_bin:
        smt_accepts_asp = run_smt(
            model,
            reachability,
            args.mode,
            general_rules,
            z3_bin,
            args.timeout,
            force_path=asp_result.path,
            depth=args.depth,
        )
    if smt_result.status == "SAT":
        asp_accepts_smt_raw = run_asp(
            model,
            reachability,
            args.mode,
            asp_dir,
            clingo_bin,
            args.timeout,
            strict_reverse,
            force_path=smt_result.path,
        )
        assert isinstance(asp_accepts_smt_raw, SolverResult)
        asp_accepts_smt = asp_accepts_smt_raw

    outcome = classify(asp_result, smt_result, smt_accepts_asp, asp_accepts_smt)

    row = {
        "model": str(model),
        "reachability": str(reachability),
        "mode": args.mode,
        "asp_status": asp_result.status,
        "smt_status": smt_result.status,
        "outcome": outcome,
        "asp_path": path_string(asp_result.path),
        "smt_path": path_string(smt_result.path),
        "smt_accepts_asp_path": smt_accepts_asp.status if smt_accepts_asp else "",
        "asp_accepts_smt_path": asp_accepts_smt.status if asp_accepts_smt else "",
        "asp_error": asp_result.error,
        "smt_error": smt_result.error,
    }

    if args.exhaustive:
        asp_enum_result, asp_paths, asp_complete = run_asp(
            model,
            reachability,
            args.mode,
            asp_dir,
            clingo_bin,
            args.timeout,
            strict_reverse,
            all_models=True,
            project=True,
            max_models=args.max_paths,
        )
        assert isinstance(asp_enum_result, SolverResult)
        smt_enum_result, smt_paths, smt_complete = enumerate_smt_paths(
            model,
            reachability,
            args.mode,
            general_rules,
            args.timeout,
            args.max_paths,
            depth=args.depth,
        )
        row.update(
            {
                "asp_projected_paths": str(len(asp_paths)),
                "smt_projected_paths": str(len(smt_paths)),
                "asp_enumeration_complete": str(asp_complete),
                "smt_enumeration_complete": str(smt_complete),
                "projected_path_sets_equal": str(asp_paths == smt_paths),
                "asp_only_paths": str(len(asp_paths - smt_paths)),
                "smt_only_paths": str(len(smt_paths - asp_paths)),
                "smt_enumeration_status": smt_enum_result.status,
                "smt_enumeration_error": smt_enum_result.error,
            }
        )

    return row


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("model", nargs="?", help="single model .lp")
    parser.add_argument("reachability", nargs="?", help="single reachability .lp")
    parser.add_argument("--mode", required=True, choices=["Forward", "Causal", "NonCausal"])
    parser.add_argument("--models-file", help="file containing model paths, one per line")
    parser.add_argument("--results-root", help="root to scan for randomPN_*.lp files")
    parser.add_argument("--horizon", type=int, help="derive reachability_{mode}_hHORIZON_*.lp")
    parser.add_argument("--depth", type=int, help="override SMT action horizon")
    parser.add_argument("--limit", type=int, help="limit number of derived instances")
    parser.add_argument("--timeout", type=int, default=300)
    parser.add_argument("--max-paths", type=int, default=100)
    parser.add_argument("--exhaustive", action="store_true", help="compare projected path sets")
    parser.add_argument(
        "--strict-asp-reverse",
        action="store_true",
        help="do not pass -c avoid_immediate_reverse=0 to causal/nonCausal ASP",
    )
    parser.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    parser.add_argument("--general-rules", default=str(PROJECT_ROOT / "asp" / "general_rules.lp"))
    parser.add_argument("--clingo-bin", default=os.environ.get("CLINGO_BIN"))
    parser.add_argument("--z3-bin", default=os.environ.get("Z3_BIN"))
    parser.add_argument("--output-csv", default=None)
    args = parser.parse_args()

    rows = []
    for model, reachability in iter_instances(args):
        print(f"[CHECK] {args.mode} {model}", flush=True)
        if not reachability.exists():
            row = {
                "model": str(model),
                "reachability": str(reachability),
                "mode": args.mode,
                "asp_status": "SKIPPED",
                "smt_status": "SKIPPED",
                "outcome": "MISSING_REACHABILITY",
                "asp_path": "",
                "smt_path": "",
                "smt_accepts_asp_path": "",
                "asp_accepts_smt_path": "",
                "asp_error": "",
                "smt_error": "",
            }
        else:
            row = check_instance(args, model, reachability)
        print(
            f"  {row['outcome']} asp={row['asp_status']} smt={row['smt_status']}",
            flush=True,
        )
        rows.append(row)

    if args.output_csv:
        out = Path(args.output_csv)
        out.parent.mkdir(parents=True, exist_ok=True)
        fieldnames = sorted({key for row in rows for key in row})
        with out.open("w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(rows)
        print(f"[WROTE] {out}", flush=True)

    bad = [row for row in rows if not row["outcome"].startswith("AGREE")]
    print(f"[SUMMARY] checked={len(rows)} non_agree={len(bad)}", flush=True)
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
