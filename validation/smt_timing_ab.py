#!/usr/bin/env python3
"""Paired A/B of two SMT encoder versions: does the fix change timings or verdicts?

The ASP equivalent of this question was answered by comparing the two uniqueness
sweeps and came back at 0.997 median, which is what let the ASP campaign timings
stand as collected.  The SMT side needs the same answer before deciding how much
of the SMT NonCausal campaign has to be re-run, because every row in it predates
the 2026-08-30 claimed_bonded fix and the 2026-09-01 orphan_home fix.

Two things are measured per instance, on the same machine back to back:

  total time   encode + solve, which is what the campaign records
  status       SAT / UNSAT / TIMEOUT

The status column matters as much as the time.  orphan_home was a COMPLETENESS
fix - it makes the encoding accept runs it used to reject - so an instance that
was UNSAT under the old encoder and is SAT under the new one is the fix working,
and is also a campaign row that was simply wrong.  h10 SMT NonCausal has 3 UNSAT
rows on targets that are reachable by construction; this will say whether they
were this.

Usage
-----
  python validation/smt_timing_ab.py --instances results/uniqsweep/part_00 \\
      --old rpn_smt/PetriSMT_understanding.py.bak_20260830_1314 \\
      --out results/smt_ab/part_00.csv
"""
from __future__ import annotations

import argparse
import csv
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent

TAG = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}
FIELDS = ["model", "places", "old_status", "new_status", "old_secs", "new_secs",
          "ratio", "changed"]


def reach_for(model: Path, mode: str, horizon: int | None):
    tag = TAG[mode]
    cands = []
    if horizon:
        cands.append(model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"))
    cands.append(model.with_name(f"reachability_{tag}_{model.name}"))
    for c in cands:
        if c.exists():
            return c
    return None


def run_one(encoder: str, model: Path, reach: Path, mode: str,
            z3_bin: str, timeout: int, work: Path):
    """Encode then solve; return (status, total_seconds)."""
    smt2 = work / "f.smt2"
    t0 = time.perf_counter()
    try:
        with smt2.open("wb") as fh:
            p = subprocess.run([sys.executable, encoder, str(model), str(reach),
                                "-s", mode],
                               stdout=fh, stderr=subprocess.PIPE, timeout=timeout)
        if p.returncode != 0:
            return "ENCODE_FAIL", time.perf_counter() - t0
        q = subprocess.run([z3_bin, str(smt2)], timeout=timeout,
                           capture_output=True, text=True)
        first = (q.stdout or "").strip().split("\n", 1)[0].strip()
    except subprocess.TimeoutExpired:
        return "TIMEOUT", time.perf_counter() - t0
    except MemoryError:
        return "MEMORY", time.perf_counter() - t0
    finally:
        smt2.unlink(missing_ok=True)
    total = time.perf_counter() - t0
    return {"sat": "SAT", "unsat": "UNSAT"}.get(first, first[:12] or "ERROR"), total


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--instances", required=True)
    ap.add_argument("--old", required=True, help="previous encoder (.bak copy)")
    ap.add_argument("--new", default=str(ROOT / "rpn_smt" / "PetriSMT_understanding.py"))
    ap.add_argument("--mode", default="noncausal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    models = [Path(l.strip()) for l in open(args.instances)
              if l.strip() and not l.startswith("#")]
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix="smtab_"))

    print(f"{len(models)} instances  old={Path(args.old).name}  "
          f"new={Path(args.new).name}\n", flush=True)
    fh = out.open("w", newline="", encoding="utf-8")
    w = csv.DictWriter(fh, fieldnames=FIELDS)
    w.writeheader()
    changed = 0
    try:
        for i, m in enumerate(models, 1):
            reach = reach_for(m, args.mode, args.horizon)
            if reach is None:
                continue
            places = m.parts[m.parts.index("places_to_stop") + 1] \
                if "places_to_stop" in m.parts else ""
            olds, oldt = run_one(args.old, m, reach, args.mode,
                                 args.z3_bin, args.timeout, work)
            news, newt = run_one(args.new, m, reach, args.mode,
                                 args.z3_bin, args.timeout, work)
            ch = olds != news
            changed += ch
            w.writerow({"model": str(m), "places": places,
                        "old_status": olds, "new_status": news,
                        "old_secs": round(oldt, 2), "new_secs": round(newt, 2),
                        "ratio": round(newt / oldt, 3) if oldt > 0 else "",
                        "changed": "YES" if ch else ""})
            fh.flush()
            flag = f"   <-- {olds} -> {news}" if ch else ""
            print(f"  [{i}/{len(models)}] {m.name:<16} {olds:<8}{oldt:>8.1f}s   "
                  f"{news:<8}{newt:>8.1f}s{flag}", flush=True)
    finally:
        fh.close()
        shutil.rmtree(work, ignore_errors=True)

    print(f"\nstatus changes: {changed} / {len(models)}")
    print(f"-> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
