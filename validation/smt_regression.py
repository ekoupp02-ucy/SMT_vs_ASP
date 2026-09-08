#!/usr/bin/env python3
"""Regression harness for the SMT encoding, adjudicated by the reference semantics.

Why this exists.  The out-of-causal SMT encoding has been changed six times, and
the cross-validation disagreement count went 12 -> 3 -> 12 -> 16 -> 16 -> 8 -> 21
-> 20 -> 4 -> 1 across those rounds.  That is not convergence; several "fixes"
made it worse while looking like progress.  Two reasons:

  * every round was measured against ASP agreement, and ASP was itself defective
    at the time, so the target moved;
  * n was 72, small enough that a regression could hide inside the noise.

This measures against rpn_reference.py - an independent implementation of Defs 3,
6, 7 and 21 - and it measures the thing that matters: is the witness the encoding
produces a LEGAL run.  Agreement with ASP is not the criterion.  A witness is
legal or it is not.

Procedure per instance: encode, solve, extract the action sequence from the
model, replay it through the oracle.  Three outcomes:

  LEGAL       the encoding produced a run the semantics permits
  ILLEGAL     it produced one the semantics forbids  <- the defect
  NO_WITNESS  timeout, memory, or unsat; not evidence either way

Run it before touching the encoding to get a baseline, then after.  The stopping
rule: a change is kept only if ILLEGAL strictly decreases and nothing that was
LEGAL becomes ILLEGAL or NO_WITNESS.  Anything else is reverted.

Usage
-----
  python validation/smt_regression.py --instances validation/smt_regression_set.txt \\
      --label before --out results/smt_regression.csv
  # ... change the encoder ...
  python validation/smt_regression.py --instances validation/smt_regression_set.txt \\
      --label after --out results/smt_regression.csv
  python validation/smt_regression.py --compare results/smt_regression.csv
"""
from __future__ import annotations

import argparse
import csv
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
ENCODER = ROOT / "rpn_smt" / "PetriSMT_understanding.py"
ORACLE = HERE / "rpn_reference.py"

# From the model: (fires|reversesOC)_t<N>_<time> assigned true.
ACTION = re.compile(r"\(define-fun (fires|reversesOC)_(t\d+)_(\d+) \(\) Bool\s+true\)")
DECL = re.compile(r"\(declare-const ((?:fires|reversesOC)_t\d+_\d+) Bool\)")

FIELDS = ["label", "model", "mode", "verdict", "detail", "seed", "seeds_tried",
          "encode_secs", "solve_secs", "smt2_bytes", "path"]


def run(cmd, timeout, **kw):
    try:
        return subprocess.run(cmd, timeout=timeout, **kw)
    except subprocess.TimeoutExpired:
        return None


def encode(model: Path, reach: Path, mode: str, timeout: int, workdir: Path):
    """Emit the formula once.  Returns (smt2_path_or_None, detail, secs, bytes)."""
    smt2 = workdir / f"{model.stem}_{mode}.smt2"
    t0 = time.perf_counter()
    with smt2.open("wb") as fh:
        p = run([sys.executable, str(ENCODER), str(model), str(reach),
                 "-s", mode, "--get-model"],
                timeout, stdout=fh, stderr=subprocess.PIPE)
    enc = time.perf_counter() - t0
    if p is None:
        return None, "ENCODE_TIMEOUT", enc, 0
    if p.returncode != 0:
        err = (p.stderr or b"").decode("utf-8", "ignore").strip()[-120:]
        return None, f"ENCODE_FAILED {err}", enc, 0
    return smt2, "", enc, smt2.stat().st_size


def enumerate_paths(smt2: Path, z3_bin: str, max_models: int,
                    per_check_ms: int, budget_s: float):
    """Yield genuinely distinct action sequences, one per round.

    Randomising z3's seed does not work here: measured on randomPN_48, seeds 1-7
    all returned the identical model and only the default configuration differed,
    so twenty "samples" were two.  Enumeration does not depend on the solver
    feeling adventurous.  After each model we assert that this exact assignment
    to the action variables must not recur, so the next answer is different by
    construction, and `unsat` means the witness space is genuinely exhausted.

    One z3 process over stdin, so the formula is parsed once rather than once per
    round - which matters when the median out-of-causal formula is 113 MB.
    """
    text = smt2.read_text(errors="ignore")
    cut = text.rfind("(check-sat)")
    body = text[:cut] if cut >= 0 else text
    avars = sorted(set(DECL.findall(text)))
    if not avars:
        return [], "NO_ACTION_VARS"

    proc = subprocess.Popen([z3_bin, "-in"], stdin=subprocess.PIPE,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                            text=True, bufsize=1)
    out, note = [], ""
    t0 = time.perf_counter()

    def send(s):
        proc.stdin.write(s)
        proc.stdin.flush()

    def read_sexpr():
        """Read one balanced s-expression (the model) off z3's stdout."""
        buf, depth, started = [], 0, False
        while True:
            line = proc.stdout.readline()
            if not line:
                return "".join(buf)
            buf.append(line)
            for ch in line:
                if ch == "(":
                    depth += 1
                    started = True
                elif ch == ")":
                    depth -= 1
            if started and depth <= 0:
                return "".join(buf)

    try:
        send("(set-option :produce-models true)\n")
        send(f"(set-option :timeout {per_check_ms})\n")
        send(body + "\n")
        for _ in range(max_models):
            if time.perf_counter() - t0 > budget_s:
                note = "BUDGET"
                break
            send("(check-sat)\n")
            status = (proc.stdout.readline() or "").strip()
            if status != "sat":
                note = "EXHAUSTED" if status == "unsat" else f"STOP({status[:24]})"
                break
            send("(get-model)\n")
            model = read_sexpr()
            trues = {f"{k}_{t}_{ts}" for k, t, ts in ACTION.findall(model)}
            steps = {int(ts): f"{k}({t})" for k, t, ts in ACTION.findall(model)}
            if not steps:
                note = "NO_ACTIONS_IN_MODEL"
                break
            out.append(";".join(f"{t}:{steps[t]}" for t in sorted(steps)))
            lits = " ".join(v if v in trues else f"(not {v})" for v in avars)
            send(f"(assert (not (and {lits})))\n")
    except (BrokenPipeError, OSError) as exc:
        note = note or f"PIPE({type(exc).__name__})"
    finally:
        try:
            proc.stdin.close()
        except OSError:
            pass
        proc.terminate()
        try:
            proc.wait(timeout=10)
        except subprocess.TimeoutExpired:
            proc.kill()
    return out, note or "OK"


def solve_once(smt2: Path, z3_bin: str, timeout: int, seed: int):
    """One solve.  seed=0 is z3's default; seed>0 randomises which model we get.

    Model diversity is the whole point.  A single solve tells you what z3 felt
    like returning; an under-constrained encoding looks sound until the search
    happens to enter the branch that is missing a constraint.  phase_selection=5
    picks phases at random, so different seeds really do land on different models
    rather than the same one via a different route.
    """
    cmd = [z3_bin]
    if seed:
        cmd += [f"smt.random_seed={seed}", f"sat.random_seed={seed}",
                "smt.phase_selection=5"]
    cmd.append(str(smt2))
    t0 = time.perf_counter()
    q = run(cmd, timeout, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    secs = time.perf_counter() - t0
    if q is None:
        return None, "SOLVE_TIMEOUT", secs
    out = (q.stdout or b"").decode("utf-8", "ignore")
    first = out.strip().split("\n", 1)[0].strip()
    if first != "sat":
        return None, f"NOT_SAT({first[:40]})", secs
    steps = {}
    for kind, trans, t in ACTION.findall(out):
        steps[int(t)] = f"{kind}({trans})"
    if not steps:
        return None, "NO_ACTIONS_IN_MODEL", secs
    return ";".join(f"{t}:{steps[t]}" for t in sorted(steps)), "", secs


def adjudicate(model: Path, reach: Path, path: str, timeout: int):
    p = run([sys.executable, str(ORACLE), "replay", "--model", str(model),
             "--reachability", str(reach), "--path", path],
            timeout, capture_output=True, text=True)
    if p is None:
        return "NO_WITNESS", "ORACLE_TIMEOUT"
    out = p.stdout or ""
    if "path: ACCEPTED" in out:
        met = "target: MET" in out
        return "LEGAL", "target MET" if met else "target NOT MET"
    for line in out.splitlines():
        if "FAIL" in line:
            return "ILLEGAL", line.strip()[:110]
    return "ILLEGAL", (out.strip().splitlines() or ["rejected"])[-1][:110]


def read_instances(path: Path):
    """Lines of: <mode> <model.lp>   - same shape as the reachability target lists."""
    out = []
    with path.open(errors="ignore") as fh:
        for line in fh:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            parts = line.split()
            mode, model = (parts[0], parts[1]) if len(parts) > 1 else ("noncausal", parts[0])
            out.append((mode, Path(model)))
    return out


def reach_for(model: Path, mode: str, horizon: int | None):
    tag = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}[mode]
    cands = [model.with_name(f"reachability_{tag}_{model.name}")]
    if horizon:
        cands.insert(0, model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"))
    for c in cands:
        if c.exists():
            return c
    return None


def compare(path: Path):
    rows = list(csv.DictReader(path.open(newline="", errors="ignore")))
    by = defaultdict(dict)
    for r in rows:
        by[(r["model"], r["mode"])][r["label"]] = r
    labels = sorted({r["label"] for r in rows})
    if len(labels) < 2:
        print(f"only one label present ({labels}); nothing to compare")
        return 1
    a, b = labels[-2], labels[-1]
    print(f"comparing '{a}' -> '{b}'\n")
    counts = defaultdict(int)
    regressions, fixes = [], []
    for key, v in sorted(by.items()):
        if a not in v or b not in v:
            continue
        va, vb = v[a]["verdict"], v[b]["verdict"]
        counts[(va, vb)] += 1
        name = Path(key[0]).name
        if va == "LEGAL" and vb != "LEGAL":
            regressions.append(f"{name} [{key[1]}]  LEGAL -> {vb}: {v[b]['detail']}")
        if va == "ILLEGAL" and vb == "LEGAL":
            fixes.append(f"{name} [{key[1]}]  ILLEGAL -> LEGAL")
    for k in sorted(counts):
        print(f"  {k[0]:<11} -> {k[1]:<11} {counts[k]}")
    print(f"\n  fixed       : {len(fixes)}")
    for f in fixes:
        print("      " + f)
    print(f"  REGRESSIONS : {len(regressions)}")
    for r in regressions:
        print("      " + r)
    ill_a = sum(n for (x, _), n in counts.items() if x == "ILLEGAL")
    ill_b = sum(n for (_, y), n in counts.items() if y == "ILLEGAL")
    print(f"\n  illegal witnesses: {ill_a} -> {ill_b}")
    ok = (ill_b < ill_a) and not regressions
    print(f"\n  VERDICT: {'KEEP the change' if ok else 'REVERT the change'}")
    if regressions:
        print("  (a change that breaks a previously-legal instance is not a fix,")
        print("   whatever it does to the totals)")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--instances", default=str(HERE / "smt_regression_set.txt"))
    ap.add_argument("--label", default=time.strftime("%Y%m%d_%H%M"))
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--out", default="results/smt_regression.csv")
    ap.add_argument("--compare", default=None, metavar="CSV")
    ap.add_argument("--models", type=int, default=1, metavar="K",
                    help="enumerate up to K DISTINCT witnesses per instance by "
                         "blocking each one found, and adjudicate every one "
                         "(default 1). Randomising z3's seed does not work: "
                         "measured, seeds 1-7 all returned the same model.")
    ap.add_argument("--budget", type=float, default=600.0, metavar="SECS",
                    help="wall-clock cap on enumeration per instance (default 600)")
    ap.add_argument("--seeds", type=int, default=None,
                    help=argparse.SUPPRESS)  # retired; use --models
    ap.add_argument("--illegal-out", default="results/smtreg/illegal_paths.csv",
                    help="where to record any illegal witness path found, so it "
                         "becomes a permanent deterministic regression test")
    args = ap.parse_args()
    if args.seeds is not None:      # old flag, new meaning, so nothing silently no-ops
        print("note: --seeds is retired (z3 returned identical models across seeds); "
              f"treating it as --models {args.seeds}")
        args.models = args.seeds

    if args.compare:
        return compare(Path(args.compare))

    insts = read_instances(Path(args.instances))
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    new = not out.exists() or out.stat().st_size == 0
    work = Path(tempfile.mkdtemp(prefix="smtreg_", dir=os.environ.get("TMPDIR") or None))

    print(f"label '{args.label}': {len(insts)} instances\n", flush=True)
    fh = out.open("a", newline="", encoding="utf-8")
    w = csv.DictWriter(fh, fieldnames=FIELDS, extrasaction="ignore")
    if new:
        w.writeheader()
    tally = defaultdict(int)
    illegal: list[dict] = []
    try:
        for i, (mode, model) in enumerate(insts, 1):
            reach = reach_for(model, mode, args.horizon)
            if reach is None:
                verdict, detail, path = "NO_WITNESS", "NO_TARGET", ""
                enc = solve = 0.0
                nbytes = 0
                seed = used = 0
            else:
                smt2, detail, enc, nbytes = encode(
                    model, reach, mode, args.timeout, work)
                verdict, path, solve, seed, used = "NO_WITNESS", "", 0.0, 0, 0
                if smt2 is not None:
                    t0 = time.perf_counter()
                    paths, note = enumerate_paths(
                        smt2, args.z3_bin, args.models,
                        args.timeout * 1000, args.budget)
                    solve = time.perf_counter() - t0
                    used = len(paths)
                    # Adjudicate every distinct witness.  Stop at the first illegal
                    # one: a single counterexample settles it, and it is the object
                    # we actually want out of this run.
                    for k, p in enumerate(paths):
                        v, d = adjudicate(model, reach, p, args.timeout)
                        verdict, detail, path, seed = v, d, p, k
                        if v == "ILLEGAL":
                            illegal.append({"model": str(model), "mode": mode,
                                            "path": p, "seed": k,
                                            "oracle_detail": d})
                            break
                    if not paths:
                        verdict, detail = "NO_WITNESS", note
                    elif verdict != "ILLEGAL":
                        detail = f"{detail} ({used} distinct, {note})"
                    try:
                        smt2.unlink()
                    except OSError:
                        pass
            tally[verdict] += 1
            w.writerow({"label": args.label, "model": str(model), "mode": mode,
                        "verdict": verdict, "detail": detail, "seed": seed,
                        "seeds_tried": used,
                        "encode_secs": round(enc, 2), "solve_secs": round(solve, 2),
                        "smt2_bytes": nbytes, "path": path or ""})
            fh.flush()
            print(f"  [{i}/{len(insts)}] {model.name:<18} {verdict:<11} "
                  f"[{used} seed{'s' if used != 1 else ''}] {detail[:60]}",
                  flush=True)
    finally:
        fh.close()
        shutil.rmtree(work, ignore_errors=True)

    if illegal:
        ip = Path(args.illegal_out)
        ip.parent.mkdir(parents=True, exist_ok=True)
        first = not ip.exists() or ip.stat().st_size == 0
        with ip.open("a", newline="", encoding="utf-8") as g:
            wi = csv.DictWriter(g, fieldnames=["model", "mode", "path", "seed",
                                               "oracle_detail"])
            if first:
                wi.writeheader()
            wi.writerows(illegal)
        print(f"\n  {len(illegal)} illegal witness path(s) saved -> {ip}")
        print("  these are now permanent regression tests; check them with:")
        print(f"    python validation/smt_force_path.py --set {ip}")

    print("\n" + "  ".join(f"{k}={v}" for k, v in sorted(tally.items())))
    print(f"-> {out}   (run again with a new --label after changing the encoder,")
    print(f"   then: python {Path(__file__).name} --compare {out})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
