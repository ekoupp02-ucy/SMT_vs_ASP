#!/usr/bin/env python3
"""Does the size of what each engine builds explain how long each engine takes?

The observation that needs explaining. Across net sizes at horizon 10, the
SMT/ASP time ratio behaves differently per semantics:

    Forward        7.8x  ->   34x     diverging
    Causal         5.1x  ->  6.7x     flat
    Out-of-causal   28x  ->  298x     diverging fast

Describing that is not explaining it.

The hypothesis. Grounding prunes and formula construction cannot. gringo only
grounds a rule whose body can be satisfied by the facts, so the ground program
tracks what is structurally POSSIBLE in the net. The SMT encoder must emit
constraints covering every (place, token, timestep) combination, because the
formula has to hold for all assignments, not only reachable ones - so it tracks
the whole STATE SPACE.

Where the possible is far smaller than the space (forward execution: few
transitions enabled, sparse reachable structure) ASP grounds almost nothing while
SMT still builds the full frame machinery, and the gap widens with size. Where
everything is live because every fired transition can be reversed (causal), the
two objects grow alike and the ratio flattens. Out-of-causal is the same but
worse for SMT, which additionally encodes relocation and component membership
over token pairs at every step.

The prediction, stated so it can fail. The time ratio should be predicted by the
size ratio, per mode and per size:

    SMT_time / ASP_time   ~   formula_bytes / ground_bytes

If time ratios diverge where size ratios do not, the hypothesis is wrong and the
difference lies in search behaviour rather than in construction.

What this measures. For each sampled instance, both objects are built and
neither is solved, which is cheap in comparison and isolates construction:

  * clingo --mode=gringo  -> ground program, streamed to a temp file, counting
    bytes and aspif rule statements (lines beginning "1 ")
  * PetriSMT_understanding.py -> SMT-LIB text, bytes and assertion count

Both outputs are streamed and deleted; a ground program or formula of several GB
never sits in memory and never accumulates on disk.

Usage
-----
  python validation/size_ratio_probe.py --per-cell 3 --horizon 10 \\
      --out results/size_ratio/h10.csv
"""
from __future__ import annotations

import argparse
import csv
import os
import random
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ENCODING = {"Forward": "forwardCycles.lp", "Causal": "causalCycles.lp",
            "NonCausal": "nonCausalCycles.lp"}
SMT_SEMANTICS = {"Forward": "forward", "Causal": "causal",
                 "NonCausal": "noncausal"}
TAG = {"Forward": "forward", "Causal": "causal", "NonCausal": "nonCausal"}
FIELDS = ["mode", "horizon", "places", "rules", "bondtype", "token_types",
          "name", "model",
          "ground_bytes", "ground_rules", "ground_secs",
          "formula_bytes", "formula_asserts", "translate_secs", "note"]


def target_for(model: Path, mode: str, horizon: int):
    tag = TAG[mode]
    cands = ([model.with_name(f"reachability_{tag}_{model.name}")] if horizon == 10
             else [model.with_name(f"reachability_{tag}_h{horizon}_{model.name}")])
    for c in cands:
        if c.exists():
            return c
    return None


def ground_size(model: Path, target: Path, mode: str, asp_dir: Path,
                clingo: str, timeout: int, work: Path):
    """Bytes and rule statements of the ground program, streamed not buffered."""
    out = work / "g.aspif"
    cmd = [clingo, "--mode=gringo", "--warn=none",
           "-c", "avoid_immediate_reverse=0",
           str(model), str(asp_dir / ENCODING[mode]), str(target)]
    t0 = time.perf_counter()
    try:
        with out.open("wb") as fh:
            p = subprocess.run(cmd, stdout=fh, stderr=subprocess.PIPE,
                               timeout=timeout)
    except subprocess.TimeoutExpired:
        out.unlink(missing_ok=True)
        return None, None, None, "GROUND_TIMEOUT"
    secs = round(time.perf_counter() - t0, 3)
    if p.returncode != 0 and not out.exists():
        return None, None, secs, "GROUND_ERROR"
    nbytes = out.stat().st_size
    nrules = 0
    with out.open("rb") as fh:
        for line in fh:
            if line.startswith(b"1 "):
                nrules += 1
    out.unlink(missing_ok=True)
    return nbytes, nrules, secs, ""


def formula_size(model: Path, target: Path, mode: str, encoder: Path,
                 general: Path, timeout: int, work: Path):
    out = work / "f.smt2"
    # The translator takes -s, not --mode, and its choices are lowercase.  With
    # no -o it writes SMT-LIB to stdout, which is what is being streamed here.
    cmd = [sys.executable, str(encoder), str(model), str(target), str(general),
           "-s", SMT_SEMANTICS[mode]]
    t0 = time.perf_counter()
    try:
        with out.open("wb") as fh:
            p = subprocess.run(cmd, stdout=fh, stderr=subprocess.PIPE,
                               timeout=timeout)
    except subprocess.TimeoutExpired:
        out.unlink(missing_ok=True)
        return None, None, None, "TRANSLATE_TIMEOUT"
    secs = round(time.perf_counter() - t0, 3)
    if p.returncode != 0:
        out.unlink(missing_ok=True)
        return None, None, secs, "TRANSLATE_ERROR:" + \
            (p.stderr or b"")[-120:].decode("utf-8", "ignore").replace("\n", " ")
    nbytes = out.stat().st_size
    nasserts = 0
    with out.open("rb") as fh:
        for line in fh:
            if line.lstrip().startswith(b"(assert"):
                nasserts += 1
    out.unlink(missing_ok=True)
    return nbytes, nasserts, secs, ""


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmarks", default="benchmarks/places_to_stop")
    ap.add_argument("--asp-dir", default="asp")
    ap.add_argument("--encoder", default="rpn_smt/PetriSMT_understanding.py")
    ap.add_argument("--general-rules", default="asp/general_rules.lp")
    ap.add_argument("--modes", default="Forward,Causal,NonCausal")
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--per-cell", type=int, default=2,
                    help="instances per (mode, places, rules, bonds, tt) cell")
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--seed", type=int, default=20260908)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    modes = [m.strip() for m in args.modes.split(",") if m.strip()]
    rng = random.Random(args.seed)

    out = Path(args.out); out.parent.mkdir(parents=True, exist_ok=True)
    done = set()
    if out.exists():                      # resumable
        with out.open(newline="", errors="ignore") as fh:
            for r in csv.DictReader(fh):
                done.add((r["mode"], r["model"]))
    fh = out.open("a", newline="", encoding="utf-8")
    w = csv.DictWriter(fh, fieldnames=FIELDS)
    if not done:
        w.writeheader()

    cells = sorted(Path(args.benchmarks).glob("*/*/*/*"))
    work = Path(tempfile.mkdtemp(prefix="sizeprobe_"))
    n = 0
    try:
        for cell in cells:
            models = [p for p in sorted(cell.glob("randomPN_*.lp"))
                      if not p.name.startswith("reachability")]
            if not models:
                continue
            rng.shuffle(models)
            for model in models[: args.per_cell]:
                for mode in modes:
                    if (mode, str(model)) in done:
                        continue
                    tgt = target_for(model, mode, args.horizon)
                    if tgt is None:
                        continue
                    gb, gr, gs, gnote = ground_size(
                        model, tgt, mode, Path(args.asp_dir), args.clingo_bin,
                        args.timeout, work)
                    fb, fa, fs, fnote = formula_size(
                        model, tgt, mode, Path(args.encoder),
                        Path(args.general_rules), args.timeout, work)
                    parts = model.parts; j = parts.index("places_to_stop")
                    w.writerow({
                        "mode": mode, "horizon": args.horizon,
                        "places": parts[j+1], "rules": parts[j+2],
                        "bondtype": parts[j+3],
                        "token_types": parts[j+4].split("_")[-1],
                        "name": model.name, "model": str(model),
                        "ground_bytes": gb, "ground_rules": gr,
                        "ground_secs": gs, "formula_bytes": fb,
                        "formula_asserts": fa, "translate_secs": fs,
                        "note": ";".join(x for x in (gnote, fnote) if x)})
                    fh.flush(); n += 1
                    if n % 25 == 0:
                        print(f"  {n} rows", flush=True)
    finally:
        fh.close(); shutil.rmtree(work, ignore_errors=True)
    print(f"\n{n} new rows -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
