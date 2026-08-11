#!/usr/bin/env python3
"""Name the SMT constraint that rejects a legal path.

The SMT-side mirror of state_diff.py.  The adjudicator says SMT is too strict on
an instance; this says WHERE and WHICH constraint.

Two stages:

  1. Prefix bisect.  Force the path into SMT one timestep at a time, leaving the
     suffix free, and find the first prefix that turns UNSAT.  That timestep is
     where SMT's disagreement with the semantics becomes unsatisfiable, which is
     at or after the step whose constraint is wrong.

  2. Unsat core.  Re-emit that prefix with every top-level assertion named, ask z3
     for the core, and report it grouped by variable family and timestep.  The core
     is the set of assertions that cannot hold together, so the wrong constraint is
     in it by construction - no guessing about which branch fired.

Two failed SMT patches today came from reasoning about which branch was active
instead of measuring it.  This measures it.

The goal constraints are dropped (rpn.goal_holds/goal_bonds cleared after
build_index, which reads goal_bonds for bond key registration).  Keeping them
would make every prefix UNSAT on any instance whose target is unreachable within
the remaining steps, which says nothing about whether the prefix is legal - the
same trap state_diff.py hit on the ASP side.

Usage
-----
  python validation/smt_blame.py one \\
      --model MODEL.lp --reachability REACH.lp --mode NonCausal
      # path defaults to ASP's witness

  python validation/smt_blame.py batch \\
      --adjudication results/adjudication_smtfix3.csv \\
      --crossval results/crossval_h10_smtfix3_20260811_2037 \\
      --out results/smt_blame.csv
"""
from __future__ import annotations

import argparse
import csv
import re
import subprocess
import sys
import tempfile
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent / "running_experiments"))

import rpn_reference as ref  # noqa: E402

from check_action_path_agreement import (  # noqa: E402
    MODE_TO_SMT,
    Action,
    action_var_names,
    build_index_for_semantics,
    build_smt_for_semantics,
    run_asp,
)
from rpn_smt.PetriSMT_understanding import parse_lp  # noqa: E402

VAR_RE = re.compile(r"[A-Za-z][A-Za-z0-9]*_[A-Za-z0-9_]*")
TS_RE = re.compile(r"_(\d+)$")

# variable-name prefixes, mapped to the encoder function that emits them
FAMILY = {
    "lastP": "assert_noncausal_last_place_definitions (lastP / relocation target)",
    "lastK": "assert_noncausal_last_place_definitions (lastK / max history key)",
    "postI": "post_intersects_component_expr",
    "outI": "output_place_intersects_component_expr",
    "outOnly": "output_place_intersects_component_expr (exclusive)",
    "initP": "initial_component_subset_place_expr",
    "hb": "marking (bond)",
    "h": "marking (token)",
    "fires": "action variable",
    "reversesOC": "action variable",
    "reversesC": "action variable",
    "enF": "forward_enabled_expr",
    "enC": "causal_enabled_expr",
    "enO": "oc_enabled_expr",
    "live": "live / history",
    "dep": "dependency",
}


def group_sexprs(lines: list[str]) -> list[str]:
    """Group emitted lines into complete top-level s-expressions.

    The encoder currently writes one assertion per line, but nothing guarantees
    that, and a half-captured assertion would be renamed into a syntax error.
    """
    out: list[str] = []
    buf: list[str] = []
    depth = 0
    for ln in lines:
        s = ln.strip()
        if not buf and (not s or s.startswith(";")):
            out.append(ln)
            continue
        buf.append(ln)
        depth += s.count("(") - s.count(")")
        if depth <= 0:
            out.append("\n".join(buf))
            buf, depth = [], 0
    if buf:
        out.append("\n".join(buf))
    return out


def name_assertions(chunks: list[str], prefix: str = "A") -> tuple[list[str], dict[str, str]]:
    """Rewrite (assert X) as (assert (! X :named A<n>)) and return the name map."""
    out: list[str] = []
    mapping: dict[str, str] = {}
    n = 0
    for chunk in chunks:
        s = chunk.strip()
        if s.startswith("(assert ") and s.endswith(")"):
            body = s[len("(assert "):-1].strip()
            key = f"{prefix}{n}"
            n += 1
            mapping[key] = body
            out.append(f"(assert (! {body} :named {key}))")
        else:
            out.append(chunk)
    return out, mapping


def base_lines(model: Path, reach: Path, mode: str, general_rules: Path) -> tuple[list[str], object]:
    """SMT encoding of the instance with the goal constraints removed."""
    files = [str(model), str(reach)]
    if general_rules.exists():
        files.append(str(general_rules))
    rpn = parse_lp(files)
    build_index_for_semantics(rpn, None, MODE_TO_SMT[mode])
    # after build_index, which consumes goal_bonds for bond key registration
    rpn.goal_holds = []
    rpn.goal_bonds = []
    return build_smt_for_semantics(rpn, MODE_TO_SMT[mode], emit_model=False), rpn


def force_prefix_assertions(rpn, mode: str, path: tuple[Action, ...], upto: int,
                            named: bool = False) -> tuple[list[str], dict[str, str]]:
    """Pin every action variable at ts < upto; leave the suffix free."""
    expected = set(path)
    out: list[str] = []
    mapping: dict[str, str] = {}
    for name, action in action_var_names(rpn, mode).items():
        if action.ts >= upto:
            continue
        value = "true" if action in expected else "false"
        body = f"(= {name} {value})"
        if named:
            key = f"F_{name}"
            mapping[key] = body
            out.append(f"(assert (! {body} :named {key}))")
        else:
            out.append(f"(assert {body})")
    return out, mapping


def emit(lines: list[str], forced: list[str], path: Path, cores: bool) -> None:
    body = list(lines)
    try:
        idx = len(body) - 1 - list(reversed(body)).index("(check-sat)")
    except ValueError as exc:
        raise RuntimeError("encoder output has no (check-sat)") from exc
    body[idx:idx] = forced
    if cores:
        body.insert(1, "(set-option :produce-unsat-cores true)")
        idx = len(body) - 1 - list(reversed(body)).index("(check-sat)")
        body.insert(idx + 1, "(get-unsat-core)")
    path.write_text("\n".join(body) + "\n", encoding="utf-8")


def run_z3(z3_bin: str, smt: Path, timeout: int) -> tuple[str, str]:
    try:
        proc = subprocess.run([z3_bin, str(smt)], stdout=subprocess.PIPE,
                              stderr=subprocess.PIPE, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return "TIMEOUT", ""
    out = proc.stdout or ""
    first = out.strip().splitlines()[0].strip().lower() if out.strip() else ""
    if first in {"sat", "unsat", "unknown"}:
        return first.upper(), out
    return "ERROR", out + (proc.stderr or "")


def first_blocking_step(model, reach, mode, path, general_rules, z3_bin, timeout):
    """Smallest prefix length that SMT cannot satisfy.  None if it accepts the path."""
    lines, rpn = base_lines(model, reach, mode, general_rules)
    horizon = rpn.horizon
    with tempfile.TemporaryDirectory(prefix="smt_blame_") as tmp:
        for k in range(1, horizon + 1):
            forced, _ = force_prefix_assertions(rpn, mode, path, k)
            f = Path(tmp) / f"prefix_{k}.smt2"
            emit(lines, forced, f, cores=False)
            status, _ = run_z3(z3_bin, f, timeout)
            if status == "UNSAT":
                return k - 1, rpn, lines
            if status not in {"SAT"}:
                return f"z3 {status} at prefix {k}", rpn, lines
    return None, rpn, lines


def unsat_core(model, reach, mode, path, upto, general_rules, z3_bin, timeout,
               lines, rpn, keep: Path | None = None):
    chunks = group_sexprs(lines)
    named, amap = name_assertions(chunks)
    forced, fmap = force_prefix_assertions(rpn, mode, path, upto, named=True)
    amap.update(fmap)
    with tempfile.TemporaryDirectory(prefix="smt_core_") as tmp:
        f = keep if keep is not None else Path(tmp) / "core.smt2"
        emit(named, forced, f, cores=True)
        status, out = run_z3(z3_bin, f, timeout)
    if status != "UNSAT":
        return status, [], {}
    m = re.search(r"\(([^()]*)\)\s*$", out.strip())
    names = m.group(1).split() if m else []
    return status, [(n, amap.get(n, "?")) for n in names], amap


def classify(body: str) -> tuple[str, str]:
    """(family, timestep) for a core assertion, from its leading variable name."""
    v = VAR_RE.search(body)
    if not v:
        return "?", "?"
    name = v.group(0)
    head = name.split("_", 1)[0]
    ts = TS_RE.search(name)
    return FAMILY.get(head, head), (ts.group(1) if ts else "?")


def analyse(model: Path, reach: Path, mode: str, path, general_rules: Path,
            z3_bin: str, timeout: int, keep: Path | None = None) -> dict:
    actions = tuple(Action(ts, kind, t) for ts, kind, t in path)
    step, rpn, lines = first_blocking_step(model, reach, mode, actions,
                                           general_rules, z3_bin, timeout)
    row = {
        "model": str(model),
        "mode": mode,
        "path_len": len(actions),
        "smt_blocks_at_ts": "" if step is None else step,
        "core_size": "",
        "core_families": "",
        "note": "",
    }
    if step is None:
        row["note"] = "SMT accepts the path once goal constraints are dropped: " \
                      "the rejection is the goal, not the transition relation"
        return row, []
    if isinstance(step, str):
        row["note"] = step
        return row, []

    status, core, _ = unsat_core(model, reach, mode, actions, step + 1,
                                 general_rules, z3_bin, timeout, lines, rpn, keep)
    if status != "UNSAT":
        row["note"] = f"core extraction returned {status}"
        return row, []

    fam = Counter()
    for _n, body in core:
        f, ts = classify(body)
        fam[f"{f}@{ts}"] += 1
    row["core_size"] = len(core)
    row["core_families"] = "; ".join(f"{k}x{v}" for k, v in fam.most_common(6))
    return row, core


def cmd_one(args) -> int:
    model, reach = Path(args.model), Path(args.reachability)
    if args.path:
        path = ref.parse_path(args.path)
    else:
        res = run_asp(model, reach, args.mode, Path(args.asp_dir), args.clingo_bin,
                      args.timeout, False)
        if res.status != "SAT":
            print(f"ASP returned {res.status}; supply --path explicitly")
            return 1
        path = [(a.ts, a.kind, a.transition) for a in res.path]

    keep = Path(args.keep_smt) if args.keep_smt else None
    row, core = analyse(model, reach, args.mode, path, Path(args.general_rules),
                        args.z3_bin, args.timeout, keep)

    print(f"model            : {row['model']}")
    print(f"path length      : {row['path_len']}")
    if row["smt_blocks_at_ts"] == "":
        print(f"result           : {row['note']}")
        return 0
    print(f"first UNSAT at   : ts={row['smt_blocks_at_ts']} "
          f"(prefix 0..{row['smt_blocks_at_ts']} forced, suffix free)")
    if row["note"]:
        print(f"note             : {row['note']}")
        return 0
    print(f"unsat core       : {row['core_size']} assertions")
    print(f"families         : {row['core_families']}")
    print()
    by_family = defaultdict(list)
    for _n, body in core:
        f, ts = classify(body)
        by_family[f].append((ts, body))
    for f in sorted(by_family, key=lambda k: -len(by_family[k])):
        items = by_family[f]
        print(f"--- {f}  ({len(items)})")
        for ts, body in sorted(items)[: args.show]:
            print(f"    ts={ts}  {body[:200]}")
    if keep:
        print(f"\nkept: {keep}")
    return 0


def cmd_batch(args) -> int:
    adj = list(csv.DictReader(Path(args.adjudication).open(newline="", errors="ignore")))
    paths: dict[tuple, dict] = {}
    for f in sorted(Path(args.crossval).glob("work_*/*.csv")):
        for row in csv.DictReader(f.open(newline="", errors="ignore")):
            paths.setdefault((row.get("mode"), row.get("model")), row)

    out = []
    for a in adj:
        row = paths.get((a["mode"], a["model"]))
        if not row:
            print(f"[skip] no stored path for {a['model']}")
            continue
        path = ref.parse_path(row.get("asp_path") or "")
        if not path:
            continue
        try:
            r, _core = analyse(Path(a["model"]), Path(row["reachability"]), a["mode"],
                               path, Path(args.general_rules), args.z3_bin, args.timeout)
        except Exception as exc:  # noqa: BLE001
            r = {"model": a["model"], "mode": a["mode"], "note": f"ERROR {exc}"}
        out.append(r)
        print(f"{Path(a['model']).parent.parent.name:<9} {Path(a['model']).name:<16} "
              f"ts={r.get('smt_blocks_at_ts','-')} core={r.get('core_size','-')} "
              f"{r.get('core_families') or r.get('note','')}")

    if out and args.out:
        cols = sorted({k for r in out for k in r})
        with Path(args.out).open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=cols)
            w.writeheader()
            w.writerows(out)
        print(f"\nwrote {args.out}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--z3-bin", default="z3")
    ap.add_argument("--clingo-bin", default="clingo")
    ap.add_argument("--asp-dir", default=str(HERE.parent / "asp"))
    ap.add_argument("--general-rules", default=str(HERE.parent / "asp" / "general_rules.lp"))
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--show", type=int, default=6, help="assertions printed per family")
    sub = ap.add_subparsers(dest="cmd", required=True)

    o = sub.add_parser("one")
    o.add_argument("--model", required=True)
    o.add_argument("--reachability", required=True)
    o.add_argument("--mode", default="NonCausal")
    o.add_argument("--path", default=None, help="default: ASP's witness path")
    o.add_argument("--keep-smt", default=None)
    o.set_defaults(fn=cmd_one)

    b = sub.add_parser("batch")
    b.add_argument("--adjudication", required=True)
    b.add_argument("--crossval", required=True)
    b.add_argument("--out", default=None)
    b.set_defaults(fn=cmd_batch)

    args = ap.parse_args()
    return args.fn(args)


if __name__ == "__main__":
    raise SystemExit(main())
