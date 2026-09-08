#!/usr/bin/env python3
"""How many benchmark instances pose a vacuous reachability question?

Two degeneracies, both discovered while validating the minimum-horizon
measurement on randomPN_43 (70 places, bonds, 22 token types):

  target_at_0   the target state is the initial marking, so the instance is
                solved before any action is taken. The campaign still grounds
                the full horizon to answer it.

  dead_at_0     no transition is enabled at time 0, forward or in reverse, so
                the net cannot move at all. Every horizon gives the same answer.

Neither is visible in the campaign CSVs: both come back SAT with a plausible
runtime, indistinguishable from a real solve. They matter because they enter
every median and every coverage percentage as if they were ordinary instances.

Cost. Both are decided at bound 1, which grounds one time step instead of
eleven - about 0.06 s per instance against 8 s. The whole benchmark set is
therefore measurable exactly, rather than estimated from a sample.

Method. The goal constraints are stripped from the target and replaced by two
witness atoms evaluated at time 0:

    targetAt0  :- holds(p0,a18,0), ..., holdsbonds(p6,a11,a17,0).
    anyEnabled :- enabled(_,0).
    anyEnabled :- enabledC(_,0).

so a single answer set reports both properties. Nothing is asserted, so the
solve cannot fail on account of the target being unreachable.

Usage
-----
  python validation/degenerate_targets.py --all --mode causal \\
      --out results/degenerate/causal.csv
  python validation/degenerate_targets.py --sample 500 --mode noncausal --out ...
"""
from __future__ import annotations

import argparse
import csv
import random
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from min_horizon import ENCODING, GOALATOM_RE, TAG, target_for  # noqa: E402

FIELDS = ["model", "places", "rules", "bondtype", "token_types", "mode",
          "nominal_h", "n_goal_atoms", "target_at_0", "dead_at_0",
          "secs", "note"]

TIME_RE = re.compile(r"\btime\(0\.\.(\d+)\)")
HIST_RE = re.compile(r"\bhistory\(0\.\.(\d+)\)")


def probe_program(text: str):
    """Bound-1 program that reports both degeneracies and asserts nothing."""
    atoms = GOALATOM_RE.findall(text)
    if not atoms:
        return None, 0
    body = ", ".join(f"{a},0)" for a, _ in atoms)
    keep = "\n".join(l for l in text.splitlines()
                     if not GOALATOM_RE.match(l.strip()))
    keep = TIME_RE.sub("time(0..0)", keep)
    keep = HIST_RE.sub("history(0..1)", keep)
    return (f"{keep}\n"
            f"targetAt0 :- {body}.\n"
            f"anyEnabled :- enabled(_,0).\n"
            f"anyEnabled :- enabledC(_,0).\n"
            f"#show targetAt0/0.\n"
            f"#show anyEnabled/0.\n"), len(atoms)


def probe(model: Path, prog: str, mode: str, asp_dir: Path, clingo: str,
          timeout: int, work: Path):
    f = work / "probe.lp"
    f.write_text(prog)
    cmd = [clingo, "--models=1", "--outf=0", "-V0", "--warn=none",
           "-c", "avoid_immediate_reverse=0",
           str(model), str(Path(asp_dir) / ENCODING[mode]), str(f)]
    try:
        p = subprocess.run(cmd, timeout=timeout, capture_output=True, text=True)
    except subprocess.TimeoutExpired:
        return None, None, "TIMEOUT"
    out = p.stdout or ""
    if "UNSATISFIABLE" in out:
        # the net cannot even take one legal step
        return None, None, "UNSAT_AT_BOUND_1"
    if "SATISFIABLE" not in out:
        return None, None, "ERROR"
    atoms = set()
    for line in out.splitlines():
        if line.startswith(("targetAt0", "anyEnabled")) or " targetAt0" in line \
           or " anyEnabled" in line:
            atoms.update(line.split())
    return ("targetAt0" in atoms), ("anyEnabled" not in atoms), ""


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--instances")
    ap.add_argument("--sample", type=int, default=0)
    ap.add_argument("--all", action="store_true", help="every instance found")
    ap.add_argument("--benchmarks", default="benchmarks/places_to_stop")
    ap.add_argument("--mode", default="causal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--asp-dir", default="asp")
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--timeout", type=int, default=120)
    ap.add_argument("--seed", type=int, default=20260905)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    if args.instances:
        models = [Path(l.strip()) for l in open(args.instances)
                  if l.strip() and not l.startswith("#")]
    else:
        models = [p for p in Path(args.benchmarks).glob("*/*/*/*/randomPN_*.lp")
                  if not p.name.startswith("reachability")]
        if not args.all:
            random.Random(args.seed).shuffle(models)
            models = models[: args.sample]

    out = Path(args.out); out.parent.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix="degen_"))
    fh = out.open("w", newline="", encoding="utf-8")
    w = csv.DictWriter(fh, fieldnames=FIELDS); w.writeheader()
    print(f"{len(models)} instances, mode={args.mode}, bound 1\n", flush=True)

    n_t0 = n_dead = n_done = 0
    for i, m in enumerate(models, 1):
        tgt = target_for(m, args.mode, args.horizon)
        if tgt is None:
            continue
        text = tgt.read_text(errors="ignore")
        nm = TIME_RE.search(text)
        nom = int(nm.group(1)) + 1 if nm else ""
        prog, natoms = probe_program(text)
        t0 = time.perf_counter()
        if prog is None:
            t_at0 = dead = None; note = "NO_GOAL_ATOMS"
        else:
            t_at0, dead, note = probe(m, prog, args.mode, args.asp_dir,
                                      args.clingo_bin, args.timeout, work)
        secs = time.perf_counter() - t0
        parts = m.parts; j = parts.index("places_to_stop")
        w.writerow({"model": str(m), "places": parts[j+1], "rules": parts[j+2],
                    "bondtype": parts[j+3],
                    "token_types": parts[j+4].split("_")[-1],
                    "mode": args.mode, "nominal_h": nom,
                    "n_goal_atoms": natoms,
                    "target_at_0": "" if t_at0 is None else int(t_at0),
                    "dead_at_0": "" if dead is None else int(dead),
                    "secs": round(secs, 3), "note": note})
        fh.flush()
        n_done += 1
        n_t0 += bool(t_at0); n_dead += bool(dead)
        if i % 200 == 0 or i == len(models):
            print(f"  [{i}/{len(models)}]  target_at_0 {n_t0}  "
                  f"dead_at_0 {n_dead}", flush=True)

    fh.close(); shutil.rmtree(work, ignore_errors=True)
    print(f"\nchecked {n_done}")
    if n_done:
        print(f"  target already true at t=0 : {n_t0:6d}  ({100*n_t0/n_done:.2f}%)")
        print(f"  net deadlocked at t=0      : {n_dead:6d}  ({100*n_dead/n_done:.2f}%)")
    print(f"-> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
