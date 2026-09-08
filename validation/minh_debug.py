#!/usr/bin/env python3
"""Raw clingo output for ONE instance, both formulations, for a disagreement.

min_horizon.py reports a number; when the optimisation and the scan disagree the
number is not enough to tell which is wrong. This prints the generated program
and the unfiltered solver output for both, so the disagreement can be read
directly rather than inferred.

Usage
-----
  python validation/minh_debug.py benchmarks/.../randomPN_43.lp --mode causal
"""
from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from min_horizon import (ENCODING, as_optimisation, nominal_h,  # noqa: E402
                         retarget, target_for)


def run(model, prog_text, mode, asp_dir, clingo, timeout, work, name):
    f = work / f"{name}.lp"
    f.write_text(prog_text)
    cmd = [clingo, "--models=0", "--outf=0", "--warn=none",
           "-c", "avoid_immediate_reverse=0",
           str(model), str(Path(asp_dir) / ENCODING[mode]), str(f)]
    print(f"\n$ {' '.join(cmd)}")
    try:
        p = subprocess.run(cmd, timeout=timeout, capture_output=True, text=True)
    except subprocess.TimeoutExpired:
        print("  TIMEOUT")
        return
    print(p.stdout.rstrip() or "(no stdout)")
    if p.stderr.strip():
        print("--- stderr ---\n" + p.stderr.rstrip())


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("model")
    ap.add_argument("--mode", default="causal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--bounds", default="0,1,2",
                    help="which fixed bounds to try with the scan formulation")
    ap.add_argument("--asp-dir", default="asp")
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--timeout", type=int, default=900)
    args = ap.parse_args()

    model = Path(args.model)
    tgt = target_for(model, args.mode, args.horizon)
    if tgt is None:
        print("no target file for that model/mode/horizon", file=sys.stderr)
        return 2
    text = tgt.read_text(errors="ignore")
    nom = nominal_h(text)
    work = Path(tempfile.mkdtemp(prefix="minhdbg_"))

    print(f"model   {model}")
    print(f"target  {tgt.name}")
    print(f"nominal horizon {nom}")

    prog = as_optimisation(text, nom)
    print("\n================ OPTIMISATION program (goal part) ================")
    print("\n".join(l for l in prog.splitlines()
                    if l.startswith(("step(", "reached(", ":- not reached",
                                     "minAt(", "#minimize", "#show", "time(",
                                     "history("))))
    run(model, prog, args.mode, args.asp_dir, args.clingo_bin,
        args.timeout, work, "opt")

    for h in [int(x) for x in args.bounds.split(",")]:
        print(f"\n================ SCAN at bound h={h} ================")
        rt = retarget(text, h)
        print("\n".join(l for l in rt.splitlines()
                        if "time(0.." in l or "history(0.." in l
                        or l.strip().startswith(":- not holds")))
        run(model, rt, args.mode, args.asp_dir, args.clingo_bin,
            args.timeout, work, f"scan{h}")

    shutil.rmtree(work, ignore_errors=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
