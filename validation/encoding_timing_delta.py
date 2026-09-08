#!/usr/bin/env python3
"""Measure what the H' lastT fix costs in runtime, and whether it flips any verdict.

The fix adds rules (histAfter, usesCommon, claimMax, claimantAtMax), so the grounded
program is bigger and solve times move.  That matters here for one specific reason:
the paper compares ASP against SMT on runtime, and a table mixing pre-fix and post-fix
ASP timings is not measuring one system.  Re-running every ASP NonCausal cell at four
horizons is days of compute, so the question worth answering first is how large the
delta actually is.

This runs the SAME instances under both encodings back to back on the same node and
reports the paired difference.  Small delta -> keep the existing SAT rows, re-run only
the UNSAT ones, and state the encoding change in the paper.  Large delta -> the
h13/h16/h19 cells need redoing and now there is a number saying why.

Verdict flips are reported separately.  Every target here is reachable by construction,
so SAT->UNSAT would mean the fixed encoding is too strict and is a stop-everything
result; UNSAT->SAT means the old encoding was wrongly refusing reachable targets, which
is the defect this fix was written for.

Usage
-----
  python validation/encoding_timing_delta.py \
      --old asp/nonCausalCycles.lp.prefix_20260823 \
      --new asp/nonCausalCycles.lp \
      --general-rules asp/general_rules.lp \
      --horizon 13 --sample 150 --timeout 300
"""
from __future__ import annotations

import argparse
import collections
import csv
import glob
import os
import random
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
import time
from pathlib import Path

CELL_RE = re.compile(
    r"places_to_stop/NonCausal/(\d+)/(r[\w_]+)/(bonds|no_bonds)/token_types_(\d+)_"
)


def campaign_instances(horizon: int, benchmarks: Path, status_filter: str) -> list[tuple[Path, Path]]:
    """Recover (model, reachability) pairs from the campaign CSVs.

    Going through the result CSVs rather than walking benchmarks/ keeps the sample tied
    to instances the campaign actually ran, so the comparison is against real recorded
    timings rather than a different population.
    """
    out = []
    pattern = f"OUTPUT_compare_h{horizon}/ASP/**/NonCausal/**/*_performance_detailed.csv"
    for f in glob.glob(pattern, recursive=True):
        m = CELL_RE.search(f)
        if not m:
            continue
        places, rules, bondtype, tt = m.groups()
        cell = benchmarks / "places_to_stop" / places / rules / bondtype / f"token_types_{tt}"
        try:
            fh = open(f, newline="", errors="ignore")
        except OSError:
            continue
        with fh:
            for row in csv.DictReader(fh):
                status = (row.get("Status") or row.get("status") or "").strip().upper()
                if status_filter != "ANY" and status != status_filter:
                    continue
                name = row.get("Filename") or row.get("filename") or ""
                if not name:
                    continue
                model = cell / name
                reach = cell / f"reachability_nonCausal_h{horizon}_{name}"
                if not reach.exists():
                    # h10 predates horizon-qualified target names.
                    alt = cell / f"reachability_nonCausal_{name}"
                    if alt.exists():
                        reach = alt
                    else:
                        continue
                if model.exists():
                    out.append((model, reach))
    return out


def stage(base_dir: Path, encoding: Path, root: Path, tag: str) -> Path:
    """Copy the whole encoding directory, then swap in the variant under test.

    nonCausalCycles.lp includes general_rules.lp AND forwardCycles_include.lp by
    relative path, and those pull in further files.  Copying only the two files this
    script knew about produced 360 silent ERROR rows: clingo died on the missing
    include in 9 ms and the failure was recorded as a verdict, which then read as
    "zero disagreements".  Copying the directory wholesale removes the guesswork
    about what the encoding depends on.
    """
    d = root / tag
    if d.exists():
        shutil.rmtree(d)
    shutil.copytree(base_dir, d)
    shutil.copy(encoding, d / "nonCausalCycles.lp")
    return d


def run_once(clingo: str, stage_dir: Path, model: Path, reach: Path,
             timeout: int) -> tuple[str, float, str]:
    """Returns (status, seconds, error_tail).

    The error tail is carried out rather than discarded so a broken invocation shows
    up in the CSV instead of masquerading as a solver result.
    """
    cmd = [clingo, "--quiet=2", "--models=1",
           str(model.resolve()), "nonCausalCycles.lp", str(reach.resolve())]
    t0 = time.perf_counter()
    try:
        p = subprocess.run(cmd, cwd=stage_dir, stdout=subprocess.PIPE,
                           stderr=subprocess.PIPE, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return "TIMEOUT", float(timeout), ""
    dt = time.perf_counter() - t0
    out = (p.stdout or "") + (p.stderr or "")
    upper = out.upper()
    # Order matters: "UNSATISFIABLE" contains "SATISFIABLE".
    if "UNSATISFIABLE" in upper:
        return "UNSAT", dt, ""
    if "SATISFIABLE" in upper:
        return "SAT", dt, ""
    tail = " | ".join(l.strip() for l in out.splitlines()
                      if l.strip() and "warning" not in l.lower())[-200:]
    return "ERROR", dt, tail


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--old", required=True, help="pre-fix nonCausalCycles.lp")
    ap.add_argument("--new", required=True, help="post-fix nonCausalCycles.lp")
    ap.add_argument("--asp-dir", default="asp",
                    help="encoding directory copied wholesale so every #include resolves")
    ap.add_argument("--general-rules", default=None,
                    help="accepted and ignored; the whole --asp-dir is staged now")
    ap.add_argument("--benchmarks", default="benchmarks")
    ap.add_argument("--horizon", type=int, action="append", required=True,
                    help="repeatable")
    ap.add_argument("--sample", type=int, default=150, help="instances per horizon")
    ap.add_argument("--status", default="SAT", choices=["SAT", "UNSAT", "ANY"],
                    help="which campaign rows to sample; UNSAT targets the 541 suspects")
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--clingo-bin", default=shutil.which("clingo") or "clingo")
    ap.add_argument("--seed", type=int, default=20260823)
    ap.add_argument("--out", default="results/encoding_timing_delta.csv")
    args = ap.parse_args()

    random.seed(args.seed)
    tmp = Path(tempfile.mkdtemp(prefix="encdelta_", dir=os.environ.get("TMPDIR") or None))
    old_dir = stage(Path(args.asp_dir), Path(args.old), tmp, "old")
    new_dir = stage(Path(args.asp_dir), Path(args.new), tmp, "new")

    rows = []
    consecutive_errors = 0
    try:
        for horizon in args.horizon:
            pool = campaign_instances(horizon, Path(args.benchmarks), args.status)
            if not pool:
                print(f"h{horizon}: no {args.status} instances found", flush=True)
                continue
            pool = random.sample(pool, min(args.sample, len(pool)))
            print(f"h{horizon}: {len(pool)} instances", flush=True)

            for i, (model, reach) in enumerate(pool, 1):
                # Same node, back to back, old first - any drift from machine load hits
                # both sides rather than systematically favouring one encoding.
                o_st, o_t, o_err = run_once(args.clingo_bin, old_dir, model, reach, args.timeout)
                n_st, n_t, n_err = run_once(args.clingo_bin, new_dir, model, reach, args.timeout)
                rows.append({"horizon": horizon, "model": str(model),
                             "old_status": o_st, "new_status": n_st,
                             "old_seconds": round(o_t, 3), "new_seconds": round(n_t, 3),
                             "flipped": "YES" if o_st != n_st else "",
                             "error": (o_err or n_err)[:200]})

                # A broken invocation fails in milliseconds on every instance, which
                # previously looked identical to a clean run with no disagreements.
                # Stopping after five in a row makes that impossible to mistake for
                # a result.
                if "ERROR" in (o_st, n_st):
                    consecutive_errors += 1
                    if consecutive_errors >= 5:
                        raise SystemExit(
                            "\nABORTING: 5 consecutive ERROR results - the clingo "
                            f"invocation is broken, not the encoding.\nlast error: "
                            f"{o_err or n_err}\n")
                else:
                    consecutive_errors = 0

                if o_st != n_st:
                    print(f"  FLIP {o_st}->{n_st}  {model}", flush=True)
                if i % 25 == 0:
                    print(f"  {i}/{len(pool)}", flush=True)
    finally:
        out = Path(args.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=["horizon", "model", "old_status",
                                               "new_status", "old_seconds",
                                               "new_seconds", "flipped", "error"],
                               extrasaction="ignore")
            w.writeheader()
            w.writerows(rows)
        shutil.rmtree(tmp, ignore_errors=True)

    print(f"\nwrote {len(rows)} rows -> {args.out}\n")
    if not rows:
        return 1

    # Printed before the medians so an all-ERROR or all-TIMEOUT run is impossible to
    # read as a clean result.  The empty median table was what hid the broken include.
    pairs = collections.Counter(f"{r['old_status']}/{r['new_status']}" for r in rows)
    print("status pairs (old/new):", ", ".join(f"{k}={v}" for k, v in pairs.most_common()))
    usable = sum(v for k, v in pairs.items() if k == "SAT/SAT")
    if not usable:
        print("\n!! no SAT/SAT rows - nothing to compare.  Check the 'error' column.")
        return 1

    flips = [r for r in rows if r["flipped"]]
    print()
    print(f"{'h':>4} {'n':>5} {'old med':>9} {'new med':>9} {'delta':>8} {'ratio':>7}")
    print("-" * 48)
    for horizon in sorted({r["horizon"] for r in rows}):
        sub = [r for r in rows
               if r["horizon"] == horizon
               and r["old_status"] == r["new_status"] == "SAT"]
        if not sub:
            continue
        o = statistics.median(r["old_seconds"] for r in sub)
        n = statistics.median(r["new_seconds"] for r in sub)
        print(f"{horizon:>4} {len(sub):>5} {o:>9.3f} {n:>9.3f} "
              f"{n-o:>+8.3f} {(n/o if o else 0):>7.2f}x")

    print(f"\nverdict flips: {len(flips)}")
    for r in flips[:20]:
        print(f"  {r['old_status']}->{r['new_status']}  h{r['horizon']}  {r['model']}")
    if any(r["old_status"] == "SAT" and r["new_status"] == "UNSAT" for r in flips):
        print("\n!! SAT->UNSAT found.  Targets are reachable by construction, so the")
        print("   fixed encoding is refusing a reachable target.  Stop and investigate")
        print("   before re-running anything.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
