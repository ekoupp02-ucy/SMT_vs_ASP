#!/usr/bin/env python3
"""Blame a rejected-but-legal path on specific lastP constraints, via unsat core.

When the reference semantics accepts a path and the SMT encoding refuses it, the
encoding is incomplete.  Section-level blame narrows that to a block; this narrows
it to the individual assertions.  Every lastP constraint is emitted named
(`--name-lastp` on the encoder), the path is pinned, and z3 is asked for an unsat
core - the subset of named assertions that cannot all hold.  Each name decodes to
the tuple that produced it:

    lastp__<target_place>__<source_place>__<root>__<reverse_t>__<timestep>

so the output says which component, which reversal and which instant, and the
branch structure of the emitter can be read against that directly.

Written for randomPN_8 (20 places, bonds, tt=22), where the oracle accepts ASP's
path with the target met, both the current encoder and the pre-2026-08-30 backup
reject it, and the rejection localises to reversesOC(t15) at step 6 - the second
reversal of a transition that fired, was reversed, and fired again.

Usage
-----
  python validation/smt_lastp_core.py MODEL --path "0:fires(t10);..." [--encoder ...]
"""
from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
import time
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent

DECL = re.compile(r"\(declare-const ((?:fires|reversesOC)_t\d+_(\d+)) Bool\)")
STEP = re.compile(r"^(\d+):(fires|reversesOC)\((t\d+)\)$")
NAME = re.compile(r"lastp__([^_\s()]+)__([^_\s()]+)__([^_\s()]+)__([^_\s()]+)__(\d+)")


def parse_path(path: str):
    want = {}
    for chunk in path.split(";"):
        chunk = chunk.strip()
        if not chunk:
            continue
        m = STEP.match(chunk)
        if not m:
            raise ValueError(f"cannot parse step {chunk!r}")
        want[int(m.group(1))] = f"{m.group(2)}_{m.group(3)}_{m.group(1)}"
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


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("model")
    ap.add_argument("--path", required=True)
    ap.add_argument("--mode", default="noncausal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--encoder",
                    default=str(ROOT / "rpn_smt" / "PetriSMT_understanding.py"))
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--timeout", type=int, default=1800)
    ap.add_argument("--loose", action="store_true")
    args = ap.parse_args()

    model = Path(args.model)
    reach = reach_for(model, args.mode, args.horizon)
    if reach is None:
        print("no reachability target found", file=sys.stderr)
        return 2

    work = Path(tempfile.mkdtemp(prefix="core_"))
    smt2 = work / "named.smt2"
    with smt2.open("wb") as fh:
        p = subprocess.run([sys.executable, args.encoder, str(model), str(reach),
                            "-s", args.mode, "--name-lastp"],
                           stdout=fh, stderr=subprocess.PIPE)
    if p.returncode != 0:
        print((p.stderr or b"").decode()[-400:], file=sys.stderr)
        return 2

    text = smt2.read_text(errors="ignore")
    if ":named lastp__" not in text:
        print("encoder produced no named lastP assertions - is --name-lastp wired?",
              file=sys.stderr)
        return 2

    want = parse_path(args.path)
    by_ts = {}
    for nm, ts in DECL.findall(text):
        by_ts.setdefault(int(ts), []).append(nm)
    asserts = []
    for ts, names in sorted(by_ts.items()):
        target = want.get(ts)
        if target is None:
            if not args.loose:
                asserts += [f"(assert (not {n}))" for n in names]
            continue
        if target not in names:
            raise SystemExit(f"{target} not declared (horizon too short?)")
        asserts.append(f"(assert {target})")
        asserts += [f"(assert (not {n}))" for n in names if n != target]

    i = text.rfind("(check-sat)")
    pinned = work / "pinned.smt2"
    pinned.write_text(text[:i] + "\n" + "\n".join(asserts) + "\n\n" + text[i:])

    t0 = time.perf_counter()
    q = subprocess.run([args.z3_bin, str(pinned)], timeout=args.timeout,
                       capture_output=True, text=True)
    secs = time.perf_counter() - t0
    out = q.stdout or ""
    status = out.strip().split("\n", 1)[0].strip()
    print(f"{model.name}  status={status}  ({secs:.1f}s)\n")
    if status != "unsat":
        print("not unsat - the encoding accepts this path, nothing to blame")
        shutil.rmtree(work, ignore_errors=True)
        return 0

    names = NAME.findall(out)
    if not names:
        print("no core returned.  z3 emits one only if the conflict involves named\n"
              "assertions; if it is empty the rejection comes from unnamed blocks\n"
              "(marking update, enabledness) rather than lastP.")
        print(out[:400])
        shutil.rmtree(work, ignore_errors=True)
        return 0

    print(f"unsat core: {len(names)} lastP assertions\n")
    print(f"{'target':>10} {'source':>10} {'root':>8} {'reverse_t':>10} {'ts':>4}")
    print("-" * 48)
    for tp, sp, root, rt, ts in sorted(names, key=lambda r: (int(r[4]), r[3], r[2])):
        print(f"{tp:>10} {sp:>10} {root:>8} {rt:>10} {ts:>4}")
    print()
    print("by timestep :", dict(Counter(int(n[4]) for n in names)))
    print("by reversal :", dict(Counter(n[3] for n in names)))
    print("by root     :", dict(Counter(n[2] for n in names)))
    shutil.rmtree(work, ignore_errors=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
