#!/usr/bin/env python3
"""Ask the SMT encoding a yes/no question: do you accept THIS action sequence?

Why this exists.  smt_regression.py asks "solve it and check the witness".  That
depends on which model z3 happens to return, and z3 returns different models on
different runs, so a defect can hide for many runs and then appear.  A baseline of
106 clean solves does not mean the encoding is sound; it means z3 did not walk into
the bad branch that day.

This asks the deterministic question instead.  Given a concrete path that the
reference semantics REJECTS, we pin every action variable to that path and solve.

  SAT    the encoding admits a run the semantics forbids  <- the defect, reproducibly
  UNSAT  the encoding rejects it too                      <- correct

No dependence on z3's search: the path is fully constrained, so the answer is a
property of the formula, not of the solver run.  That makes it a regression test
you can re-run after every change and get the same answer.

Usage
-----
  # is this path (which the oracle rejects) accepted by the encoder?
  python validation/smt_force_path.py nets/randomPN_19.lp \\
      --mode noncausal --path "0:fires(t1);1:fires(t4);2:reversesOC(t4)"

  # a whole stored test set (CSV with columns model,mode,path)
  python validation/smt_force_path.py --set results/smtreg/illegal_paths.csv
"""
from __future__ import annotations

import argparse
import csv
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
ENCODER = ROOT / "rpn_smt" / "PetriSMT_understanding.py"
ORACLE = HERE / "rpn_reference.py"

DECL = re.compile(r"\(declare-const ((?:fires|reversesOC)_t\d+_(\d+)) Bool\)")
STEP = re.compile(r"^(\d+):(fires|reversesOC)\((t\d+)\)$")


def parse_path(path: str):
    """'0:fires(t1);1:reversesOC(t4)' -> {0: 'fires_t1_0', 1: 'reversesOC_t4_1'}"""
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


def encode(model: Path, reach: Path, mode: str, timeout: int, workdir: Path):
    smt2 = workdir / f"{model.stem}_{mode}.smt2"
    with smt2.open("wb") as fh:
        p = subprocess.run([sys.executable, str(ENCODER), str(model), str(reach),
                            "-s", mode],
                           timeout=timeout, stdout=fh, stderr=subprocess.PIPE)
    if p.returncode != 0:
        err = (p.stderr or b"").decode("utf-8", "ignore").strip()[-160:]
        raise RuntimeError(f"encode failed: {err}")
    return smt2


def pin(smt2: Path, want: dict, exact: bool, out: Path):
    """Rewrite smt2 with the path pinned: named actions true, all rivals false."""
    text = smt2.read_text(errors="ignore")
    by_ts = {}
    for name, ts in DECL.findall(text):
        by_ts.setdefault(int(ts), []).append(name)
    if not by_ts:
        raise RuntimeError("no action variables found in the formula")

    asserts, pinned = [], 0
    for ts, names in sorted(by_ts.items()):
        target = want.get(ts)
        if target is None:
            if exact:
                # beyond the path: nothing may happen
                asserts += [f"(assert (not {n}))" for n in names]
            continue
        if target not in names:
            raise RuntimeError(f"{target} not declared (horizon too short?)")
        asserts.append(f"(assert {target})")
        asserts += [f"(assert (not {n}))" for n in names if n != target]
        pinned += 1
    if pinned != len(want):
        raise RuntimeError(f"pinned {pinned} of {len(want)} steps")

    marker = "(check-sat)"
    i = text.rfind(marker)
    if i < 0:
        raise RuntimeError("no (check-sat) in the formula")
    body = (text[:i] + "\n; ---- path pinned by smt_force_path.py ----\n"
            + "\n".join(asserts) + "\n\n" + text[i:])
    out.write_text(body)
    return len(asserts)


def oracle_says(model: Path, reach: Path, path: str, timeout: int):
    try:
        p = subprocess.run([sys.executable, str(ORACLE), "replay",
                            "--model", str(model), "--reachability", str(reach),
                            "--path", path],
                           timeout=timeout, capture_output=True, text=True)
    except subprocess.TimeoutExpired:
        return "TIMEOUT"
    return "ACCEPTS" if "path: ACCEPTED" in (p.stdout or "") else "REJECTS"


def one(model: Path, mode: str, path: str, horizon: int, z3_bin: str,
        timeout: int, exact: bool, work: Path):
    reach = reach_for(model, mode, horizon)
    if reach is None:
        return {"result": "NO_TARGET", "oracle": "", "secs": 0.0, "detail": ""}
    smt2 = encode(model, reach, mode, timeout, work)
    pinned = work / f"{model.stem}_{mode}_pinned.smt2"
    n = pin(smt2, parse_path(path), exact, pinned)

    t0 = time.perf_counter()
    try:
        q = subprocess.run([z3_bin, str(pinned)], timeout=timeout,
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        first = (q.stdout or b"").decode("utf-8", "ignore").strip().split("\n", 1)[0]
    except subprocess.TimeoutExpired:
        first = "timeout"
    secs = time.perf_counter() - t0

    for f in (smt2, pinned):
        try:
            f.unlink()
        except OSError:
            pass

    res = {"sat": "ACCEPTED", "unsat": "REJECTED"}.get(first.strip(), first.strip()[:30])
    return {"result": res, "oracle": oracle_says(model, reach, path, timeout),
            "secs": round(secs, 2), "detail": f"{n} assertions pinned"}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("model", nargs="?")
    ap.add_argument("--mode", default="noncausal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--path")
    ap.add_argument("--set", dest="testset", help="CSV with columns model,mode,path")
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--loose", action="store_true",
                    help="allow extra actions after the path (default: exact)")
    ap.add_argument("--encoder", default=None,
                    help="use a different PetriSMT_understanding.py (e.g. a .bak "
                         "copy) so a candidate can be compared against the version "
                         "that preceded it without touching the live file")
    ap.add_argument("--out", default=None)
    args = ap.parse_args()

    global ENCODER
    if args.encoder:
        ENCODER = Path(args.encoder)

    cases = []
    if args.testset:
        with open(args.testset, newline="", errors="ignore") as fh:
            for r in csv.DictReader(fh):
                if r.get("path"):
                    cases.append((Path(r["model"]), r.get("mode") or "noncausal",
                                  r["path"]))
    elif args.model and args.path:
        cases.append((Path(args.model), args.mode, args.path))
    else:
        ap.error("give a model and --path, or --set CSV")

    work = Path(tempfile.mkdtemp(prefix="smtforce_"))
    rows, bad = [], 0
    try:
        for i, (model, mode, path) in enumerate(cases, 1):
            try:
                r = one(model, mode, path, args.horizon, args.z3_bin,
                        args.timeout, not args.loose, work)
            except Exception as exc:                       # noqa: BLE001
                r = {"result": "ERROR", "oracle": "", "secs": 0.0,
                     "detail": str(exc)[:120]}
            flag = ""
            if r["result"] == "ACCEPTED" and r["oracle"] == "REJECTS":
                flag = "  <-- DEFECT: encoding admits an illegal run"
                bad += 1
            print(f"  [{i}/{len(cases)}] {model.name:<18} {mode:<9} "
                  f"encoding={r['result']:<9} oracle={r['oracle']:<8} "
                  f"{r['secs']:>7.2f}s{flag}", flush=True)
            rows.append({"model": str(model), "mode": mode, "path": path,
                         "encoding": r["result"], "oracle": r["oracle"],
                         "secs": r["secs"], "detail": r["detail"]})
    finally:
        shutil.rmtree(work, ignore_errors=True)

    if args.out:
        out = Path(args.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=["model", "mode", "path", "encoding",
                                               "oracle", "secs", "detail"])
            w.writeheader()
            w.writerows(rows)
        print(f"\n-> {out}")

    print(f"\n  paths the encoding wrongly accepts: {bad} / {len(cases)}")
    print("  (0 is the goal; each one is a concrete, reproducible unsoundness)")
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
