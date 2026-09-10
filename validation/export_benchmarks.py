#!/usr/bin/env python3
"""Package the benchmark set for someone else to run, minus the bad instances.

A target that comes back UNSAT is a defect, not a hard problem: every target was
produced by running the net and recording a state it actually reached, so an
UNSAT means the target file no longer matches its encoding. Handing those to a
collaborator wastes their time and invites questions about results that are
artefacts.

This reads the campaign output, finds every instance that any solver reported
UNSAT for, and excludes that net together with all of its targets. Excluding the
whole net rather than the single offending target keeps the exported set simple
to describe: everything in it is known good under every semantics.

Optionally also excludes degenerate instances, where the net is deadlocked in its
initial marking so the target is the initial state. Those are legitimate but
vacuous, and a newcomer running them would see suspiciously instant results.

Usage
-----
  python validation/export_benchmarks.py --out /tmp/benchmarks_clean.tar.gz
  python validation/export_benchmarks.py --out ... --sample-per-cell 5
  python validation/export_benchmarks.py --out ... --exclude-degenerate results/degenerate/causal.csv
"""
from __future__ import annotations

import argparse
import csv
import glob
import os
import random
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

PATH_RE = re.compile(
    r"OUTPUT_compare_h(?P<horizon>\d+)[^/]*/(?P<solver>ASP|SMT)/.*?/places_to_stop/"
    r"(?P<mode>Forward|Causal|NonCausal)/(?P<places>\d+)/(?P<rules>[^/]+)/"
    r"(?P<bondtype>bonds|no_bonds)/token_types_(?P<tt>\d+)_")


def unsat_nets(roots, bench: Path):
    """Set of net paths for which some solver reported UNSAT."""
    bad, why = set(), Counter()
    for root in roots:
        for dirpath, _, files in os.walk(root):
            for fn in files:
                if not fn.endswith("_performance_detailed.csv"):
                    continue
                p = os.path.join(dirpath, fn)
                m = PATH_RE.search(p)
                if not m:
                    continue
                try:
                    fh = open(p, newline="", errors="ignore")
                except OSError:
                    continue
                with fh:
                    for r in csv.DictReader(fh):
                        if (r.get("Status") or "").strip().upper() != "UNSAT":
                            continue
                        name = r.get("Filename") or ""
                        if not name:
                            continue
                        net = (bench / "places_to_stop" / m.group("places")
                               / m.group("rules") / m.group("bondtype")
                               / f"token_types_{m.group('tt')}" / name)
                        bad.add(net)
                        why[(m.group("solver"), m.group("mode"),
                             int(m.group("horizon")))] += 1
    return bad, why


def degenerate_nets(paths):
    bad = set()
    for p in paths:
        with open(p, newline="", errors="ignore") as fh:
            for r in csv.DictReader(fh):
                if r.get("target_at_0") == "1" or r.get("dead_at_0") == "1":
                    bad.add(Path(r["model"]))
    return bad


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmarks", default="benchmarks")
    ap.add_argument("--roots", nargs="*", default=None)
    ap.add_argument("--out", required=True)
    ap.add_argument("--sample-per-cell", type=int, default=0,
                    help="export only N nets per cell instead of all 50")
    ap.add_argument("--exclude-degenerate", nargs="*", default=None,
                    metavar="CSV", help="results/degenerate/*.csv")
    ap.add_argument("--unsat-manifest", nargs="*", default=None, metavar="CSV",
                    help="results/unsat/*.csv from find_unsat.py. The running "
                         "campaign has not reached every cell, so scanning it "
                         "alone misses UNSATs the previous complete campaign "
                         "already found.")
    ap.add_argument("--seed", type=int, default=20260910)
    args = ap.parse_args()

    bench = Path(args.benchmarks)
    roots = args.roots or sorted(glob.glob("OUTPUT_compare_h*"))
    bad, why = unsat_nets(roots, bench)
    print(f"nets with an UNSAT target: {len(bad)}")
    for k in sorted(why):
        print(f"   {k[0]:<4} {k[1]:<10} h{k[2]:<3} {why[k]}")

    if args.unsat_manifest:
        extra = set()
        for mp in args.unsat_manifest:
            with open(mp, newline="", errors="ignore") as fh:
                for r in csv.DictReader(fh):
                    extra.add(bench / "places_to_stop" / r["places"] / r["rules"]
                              / r["bondtype"] / f"token_types_{r['token_types']}"
                              / r["name"])
        print(f"from manifests, additional  : {len(extra - bad)}")
        bad |= extra

    if args.exclude_degenerate:
        d = degenerate_nets(args.exclude_degenerate)
        print(f"degenerate nets excluded  : {len(d)}")
        bad |= d

    cells = sorted(p for p in (bench / "places_to_stop").glob("*/*/*/*")
                   if p.is_dir())
    rng = random.Random(args.seed)
    keep, skipped = [], 0
    for cell in cells:
        nets = sorted(p for p in cell.glob("randomPN_*.lp")
                      if not p.name.startswith("reachability"))
        nets = [n for n in nets if n not in bad]
        skipped += len([1 for n in cell.glob("randomPN_*.lp")
                        if n in bad])
        if args.sample_per_cell:
            rng.shuffle(nets)
            nets = sorted(nets[: args.sample_per_cell])
        for n in nets:
            keep.append(n)
            # every target belonging to that net, whatever the horizon
            keep.extend(sorted(cell.glob(f"reachability_*_{n.name}")))

    if not keep:
        print("nothing to export", file=sys.stderr)
        return 2

    nets_n = sum(1 for p in keep if not p.name.startswith("reachability"))
    print(f"\nexporting {nets_n} nets and {len(keep)-nets_n} targets "
          f"({len(keep)} files) from {len(cells)} cells")

    listing = Path(args.out).with_suffix(".filelist")
    listing.write_text("\n".join(str(p) for p in keep) + "\n")
    subprocess.run(["tar", "czf", args.out, "-T", str(listing)], check=True)
    size = os.path.getsize(args.out)
    print(f"-> {args.out}  ({size/1e6:.0f} MB)")
    print(f"   file list kept at {listing}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
