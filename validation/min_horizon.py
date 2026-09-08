#!/usr/bin/env python3
"""At what step does the target FIRST become reachable?

The campaign solves every instance at a fixed bound - 10, 13, 16, 19 - but the
target may be reachable far earlier. Path length cannot answer this: the action
policy forces one action per step whenever something is enabled, so every model
uses the whole horizon and counting actions just returns the bound.

Two ways to ask.

  optimisation (default)
      Keep the nominal horizon, drop the fixed-step goal constraints, and define

          reached(T) :- step(T), holds(p0,a1,T), holds(p20,a0,T).
          :- not reached(_).
          minAt(M)   :- M = #min{ T : reached(T) }.
          #minimize{ M : minAt(M) }.

      One ground program, one optimisation solve, and the answer is the true
      minimum rather than the first bound that happens to work.

      This is exact, and the reason is the deadlock rule:

          :- firing(Q,TS), Q=0, enabled(T,TS).

      An action is forced only while something is enabled, so any prefix that
      reaches the goal at step T extends to the full horizon - it either keeps
      moving or genuinely deadlocks, and both are legal. Nothing is lost by
      leaving the horizon at its nominal value.

  scan (--scan)
      Rewrite the bound in the target file and re-solve from 1 upward:

          time(0..10).  history(0..11).  :- not holds(p0,a1,11).

      Needs no auxiliary rules, but pays the grounding cost at every bound - up
      to h solves per instance instead of one. Kept as an independent check on
      the optimisation formulation; the two must agree.

Reachability here is not monotone in the bound, since the policy forbids idling,
so the scan goes upward rather than bisecting.

Why it matters. If targets are typically reachable in a handful of steps, then
running the campaign at horizon 19 mostly inflates the ground program without
deepening the search - so the horizon results measure the cost of a larger
encoding rather than a harder problem. That is a different claim, and it is
consistent with ASP spending 97-100% of its time grounding and failing on memory
rather than time.

Usage
-----
  python validation/min_horizon.py --sample 200 --mode causal --horizon 19 \\
      --out results/min_horizon/causal_h19.csv
  python validation/min_horizon.py --instances FILE --scan --out ...   # check
"""
from __future__ import annotations

import argparse
import csv
import random
import re
import shutil
import subprocess
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent

ENCODING = {"forward": "forwardCycles.lp", "causal": "causalCycles.lp",
            "noncausal": "nonCausalCycles.lp"}
TAG = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}
FIELDS = ["model", "places", "rules", "bondtype", "token_types", "mode",
          "nominal_h", "min_h", "solves", "secs", "note"]

TIME_RE = re.compile(r"\btime\(0\.\.(\d+)\)")
GOALATOM_RE = re.compile(r":-\s*not\s+(holds(?:bonds)?\([^)]*?),(\d+)\)\s*\.")
OPT_RE = re.compile(r"^Optimization:\s*(-?\d+)", re.M)
HIST_RE = re.compile(r"\bhistory\(0\.\.(\d+)\)")
GOAL_RE = re.compile(r"(holds(?:bonds)?\([^)]*?),(\d+)\)")


def as_optimisation(text: str, h: int) -> str:
    """Keep the full horizon; ask for the EARLIEST step the target holds.

    The scan version re-solves at every bound, paying the grounding cost each
    time.  This grounds once and lets clingo optimise, which is one solve instead
    of up to h - and it returns the true minimum rather than the first bound that
    happens to work.

    The goal constraints `:- not holds(P,Q,H).` become a conjunction defining
    reached(T) at any state step, and the minimum such T is minimised.
    """
    atoms = GOALATOM_RE.findall(text)
    if not atoms:
        return ""
    body = ", ".join(f"{a},T)" for a, _ in atoms)
    keep = "\n".join(l for l in text.splitlines()
                     if not GOALATOM_RE.match(l.strip()))
    return (f"{keep}\n"
            f"step(0..{h}).\n"
            f"reached(T) :- step(T), {body}.\n"
            f":- not reached(_).\n"
            f"minAt(M) :- M = #min{{ T : reached(T) }}.\n"
            f"#minimize{{ M : minAt(M) }}.\n"
            f"#show minAt/1.\n")


def retarget(text: str, h: int) -> str:
    """Rewrite a target file to bound h: actions 0..h-1, state asserted at h."""
    text = TIME_RE.sub(f"time(0..{h-1})", text)
    text = HIST_RE.sub(f"history(0..{h})", text)
    return GOAL_RE.sub(lambda m: f"{m.group(1)},{h})", text)


def nominal_h(text: str):
    m = TIME_RE.search(text)
    return int(m.group(1)) + 1 if m else None


def target_for(model: Path, mode: str, horizon: int):
    tag = TAG[mode]
    for c in (model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"),
              model.with_name(f"reachability_{tag}_{model.name}")):
        if c.exists():
            return c
    return None


def solve(model: Path, target_text: str, mode: str, asp_dir: Path,
          clingo: str, timeout: int, work: Path):
    f = work / "t.lp"
    f.write_text(target_text)
    cmd = [clingo, "--models=1", "--outf=0", "-V0", "--warn=none",
           "-c", "avoid_immediate_reverse=0",
           str(model), str(asp_dir / ENCODING[mode]), str(f)]
    try:
        p = subprocess.run(cmd, timeout=timeout, capture_output=True, text=True)
    except subprocess.TimeoutExpired:
        return "TIMEOUT"
    out = p.stdout or ""
    if "UNSATISFIABLE" in out:
        return "UNSAT"
    if "SATISFIABLE" in out:
        return "SAT"
    return "ERROR"


def solve_optimal(model: Path, text: str, mode: str, asp_dir: Path,
                  clingo: str, timeout: int, work: Path):
    """Return (status, earliest_step). Status SAT means an optimum was proved."""
    f = work / "opt.lp"
    f.write_text(text)
    cmd = [clingo, "--models=0", "--outf=0", "-V0", "--warn=none",
           "-c", "avoid_immediate_reverse=0",
           str(model), str(asp_dir / ENCODING[mode]), str(f)]
    try:
        p = subprocess.run(cmd, timeout=timeout, capture_output=True, text=True)
    except subprocess.TimeoutExpired:
        return "TIMEOUT", None
    out = p.stdout or ""
    if "UNSATISFIABLE" in out:
        return "UNSAT", None
    m = OPT_RE.findall(out)
    if m:
        return ("SAT" if "OPTIMUM FOUND" in out else "SUBOPT"), int(m[-1])
    return ("SAT" if "SATISFIABLE" in out else "ERROR"), None


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--instances")
    ap.add_argument("--sample", type=int, default=0)
    ap.add_argument("--benchmarks", default="benchmarks/places_to_stop")
    ap.add_argument("--mode", default="causal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10,
                    help="which target file to take as the nominal bound")
    ap.add_argument("--max-h", type=int, default=None,
                    help="stop scanning here (default: the nominal bound)")
    ap.add_argument("--asp-dir", default="asp")
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--scan", action="store_true",
                    help="re-solve at each bound instead of optimising (slow)")
    ap.add_argument("--seed", type=int, default=20260905)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    if args.instances:
        models = [Path(l.strip()) for l in open(args.instances)
                  if l.strip() and not l.startswith("#")]
    else:
        allm = [p for p in Path(args.benchmarks).glob("*/*/*/*/randomPN_*.lp")
                if not p.name.startswith("reachability")]
        random.Random(args.seed).shuffle(allm)
        models = allm[: args.sample]

    out = Path(args.out); out.parent.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix="minh_"))
    fh = out.open("w", newline="", encoding="utf-8")
    w = csv.DictWriter(fh, fieldnames=FIELDS); w.writeheader()
    print(f"{len(models)} instances, mode={args.mode}\n", flush=True)

    for i, m in enumerate(models, 1):
        tgt = target_for(m, args.mode, args.horizon)
        if tgt is None:
            continue
        text = tgt.read_text(errors="ignore")
        nom = nominal_h(text)
        if nom is None:
            continue
        top = args.max_h or nom
        parts = m.parts; j = parts.index("places_to_stop")
        t0 = time.perf_counter(); found = None; solves = 0; note = ""
        if args.scan:
            for h in range(0, top + 1):
                solves += 1
                st = solve(m, retarget(text, h), args.mode, Path(args.asp_dir),
                           args.clingo_bin, args.timeout, work)
                if st == "SAT":
                    found = h; break
                if st in ("TIMEOUT", "ERROR"):
                    note = f"{st}@h{h}"; break
        else:
            solves = 1
            prog = as_optimisation(text, nom)
            if not prog:
                note = "NO_GOAL_ATOMS"
            else:
                st, step = solve_optimal(m, prog, args.mode, Path(args.asp_dir),
                                         args.clingo_bin, args.timeout, work)
                found = step
                if st != "SAT":
                    note = st
        secs = time.perf_counter() - t0
        w.writerow({"model": str(m), "places": parts[j+1], "rules": parts[j+2],
                    "bondtype": parts[j+3], "token_types": parts[j+4].split("_")[-1],
                    "mode": args.mode, "nominal_h": nom, "min_h": "" if found is None else found,
                    "solves": solves, "secs": round(secs, 2), "note": note})
        fh.flush()
        print(f"  [{i}/{len(models)}] {m.name:<16} nominal h{nom}  "
              f"min h{'-' if found is None else found}  ({solves} solves, {secs:.1f}s) {note}",
              flush=True)

    fh.close(); shutil.rmtree(work, ignore_errors=True)
    rows = list(csv.DictReader(open(out, newline="")))
    got = [int(r["min_h"]) for r in rows if r["min_h"] != ""]
    if got:
        import collections
        print(f"\nminimum horizon found for {len(got)}/{len(rows)}")
        for k, v in sorted(collections.Counter(got).items()):
            print(f"  h{k:<3} {v:5d}")
    print(f"-> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
