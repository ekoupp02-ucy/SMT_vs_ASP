#!/usr/bin/env python3
"""Which block of the SMT encoding rejects a path the semantics accepts?

smt_force_path answers "does the encoding accept this path".  When the answer is
no and the oracle says the path is legal, the encoding is INCOMPLETE - it forbids
a run the semantics permits - and the next question is which constraints are
responsible.

randomPN_8 (20 places, bonds, tt=22) is the case this was written for: the oracle
accepts ASP's path with the target met, and both the current SMT encoder and the
pre-claimed_bonded backup reject it, so the defect is older than the 2026-08-30
work and is not the claimed_bonded branch.

Method: the encoder emits comment headers per block ("; enabledness",
"; out-of-causal lastP definitions", ...).  Pin the path, then drop one block at a
time and re-solve.  If removing a block turns UNSAT into SAT, that block contains
the constraint doing the rejecting.  Blocks whose removal changes nothing are not
involved.  This is coarse on purpose - it narrows hundreds of thousands of
assertions to one function in a couple of minutes, and the per-assertion hunt can
start from there.

Note the goals block is never dropped: without it the path trivially satisfies
nothing and every answer would be SAT.

Usage
-----
  python validation/smt_blame_section.py MODEL --path "0:fires(t1);..." \\
      [--encoder rpn_smt/PetriSMT_understanding.py.bak_20260830_1314]
"""
from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
ORACLE = HERE / "rpn_reference.py"

SECTION = re.compile(r"^;\s+(.*)$")
DECL = re.compile(r"\(declare-const ((?:fires|reversesOC)_t\d+_(\d+)) Bool\)")
STEP = re.compile(r"^(\d+):(fires|reversesOC)\((t\d+)\)$")

# Removing these would make the question meaningless rather than informative.
NEVER_DROP = {"variable declarations", "reachability constraints", "initial marking"}


def parse_path(path: str):
    want = {}
    for chunk in path.split(";"):
        chunk = chunk.strip()
        if not chunk:
            continue
        m = STEP.match(chunk)
        if not m:
            raise ValueError(f"cannot parse step {chunk!r}")
        ts, kind, trans = int(m.group(1)), m.group(2), m.group(3)
        want[ts] = f"{kind}_{trans}_{ts}"
    return want


def reach_for(model: Path, mode: str, horizon: int | None):
    tag = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}[mode]
    cands = [model.with_name(f"reachability_{tag}_{model.name}")]
    if horizon:
        cands.insert(0, model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"))
    for c in cands:
        if c.exists():
            return c
    return None


def split_sections(text: str):
    """[(section_name, [lines])] in emission order."""
    out, name, buf = [], "preamble", []
    for line in text.splitlines():
        m = SECTION.match(line.strip())
        if m and not line.strip().startswith(";;"):
            cand = m.group(1).strip()
            # only treat known block headers as separators, not inline comments
            if cand and len(cand) < 60 and not cand.startswith("-"):
                out.append((name, buf))
                name, buf = cand, [line]
                continue
        buf.append(line)
    out.append((name, buf))
    return out


def pin_lines(text: str, want: dict, exact: bool):
    by_ts = {}
    for nm, ts in DECL.findall(text):
        by_ts.setdefault(int(ts), []).append(nm)
    asserts = []
    for ts, names in sorted(by_ts.items()):
        target = want.get(ts)
        if target is None:
            if exact:
                asserts += [f"(assert (not {n}))" for n in names]
            continue
        if target not in names:
            raise RuntimeError(f"{target} not declared")
        asserts.append(f"(assert {target})")
        asserts += [f"(assert (not {n}))" for n in names if n != target]
    return asserts


def solve(smt2_text: str, z3_bin: str, timeout: int, work: Path, tag: str):
    f = work / f"{tag}.smt2"
    f.write_text(smt2_text)
    t0 = time.perf_counter()
    try:
        p = subprocess.run([z3_bin, str(f)], timeout=timeout,
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        first = (p.stdout or b"").decode("utf-8", "ignore").strip().split("\n", 1)[0]
    except subprocess.TimeoutExpired:
        first = "timeout"
    f.unlink(missing_ok=True)
    return first.strip(), time.perf_counter() - t0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("model")
    ap.add_argument("--path", required=True)
    ap.add_argument("--mode", default="noncausal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--encoder", default=str(ROOT / "rpn_smt" / "PetriSMT_understanding.py"))
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--loose", action="store_true")
    args = ap.parse_args()

    model = Path(args.model)
    reach = reach_for(model, args.mode, args.horizon)
    if reach is None:
        print("no reachability target found", file=sys.stderr)
        return 2

    work = Path(tempfile.mkdtemp(prefix="blame_"))
    base = work / "base.smt2"
    with base.open("wb") as fh:
        p = subprocess.run([sys.executable, args.encoder, str(model), str(reach),
                            "-s", args.mode], stdout=fh, stderr=subprocess.PIPE)
    if p.returncode != 0:
        print((p.stderr or b"").decode()[-400:], file=sys.stderr)
        return 2

    text = base.read_text(errors="ignore")
    want = parse_path(args.path)
    pins = pin_lines(text, want, not args.loose)
    sections = split_sections(text)
    print(f"{model.name}  encoder={Path(args.encoder).name}")
    print(f"sections: {[n for n, _ in sections]}\n")

    def assemble(drop: str | None):
        body = []
        for name, lines in sections:
            if name == drop:
                continue
            body.extend(lines)
        joined = "\n".join(body)
        i = joined.rfind("(check-sat)")
        return joined[:i] + "\n" + "\n".join(pins) + "\n\n" + joined[i:]

    status, secs = solve(assemble(None), args.z3_bin, args.timeout, work, "full")
    print(f"  full formula          -> {status}  ({secs:.1f}s)")
    if status != "unsat":
        print("\n  not UNSAT with everything in - nothing to blame.")
        shutil.rmtree(work, ignore_errors=True)
        return 0

    culprits = []
    for name, _ in sections:
        if name in NEVER_DROP or name == "preamble":
            continue
        st, sc = solve(assemble(name), args.z3_bin, args.timeout, work, "drop")
        flag = ""
        if st == "sat":
            culprits.append(name)
            flag = "   <-- REMOVING THIS ALLOWS THE PATH"
        print(f"  without '{name}'".ljust(46) + f"-> {st}  ({sc:.1f}s){flag}")

    shutil.rmtree(work, ignore_errors=True)
    print()
    if culprits:
        print(f"blocks responsible: {culprits}")
    else:
        print("no single block is responsible - the rejection needs two or more "
              "together, so bisect within the likely block instead")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
