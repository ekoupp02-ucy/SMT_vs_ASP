#!/usr/bin/env python3
"""Find every UNSAT in the campaign and isolate the targets that produced them.

Campaign targets are reachable by construction: the generator runs the net and
records a state it actually reached. An UNSAT therefore does not mean the
instance is hard, it means the target file is wrong - so an UNSAT row is a defect
in the benchmark, not a measurement.

This scans every per-cell CSV, lists the UNSAT rows, writes a manifest per
horizon in the format quarantine_targets.py expects, and can move the offending
targets aside so they can be regenerated.

Two things it does that the existing tool cannot:

  * h10 targets have no horizon in the filename (reachability_nonCausal_X.lp,
    not reachability_nonCausal_h10_X.lp). quarantine_targets.py always builds the
    suffixed form, so h10 rows silently register as "already absent" and nothing
    moves. Both conventions are handled here.

  * because it reads every row rather than a sample, comparing which instances
    ASP calls UNSAT against which SMT calls UNSAT is an exhaustive cross-engine
    disagreement check. An instance UNSAT for one engine and SAT for the other is
    not a broken target - it is the two encodings disagreeing, which is a
    different and more serious thing.

Targets are moved, never deleted, and a restore index is written.

Usage
-----
  python validation/find_unsat.py                      # report only
  python validation/find_unsat.py --manifest-dir results/unsat
  python validation/find_unsat.py --manifest-dir results/unsat --move --apply
"""
from __future__ import annotations

import argparse
import csv
import json
import os
import re
import shutil
import sys
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path

PATH_RE = re.compile(
    r"OUTPUT_compare_h(?P<horizon>\d+)[^/]*/(?P<solver>ASP|SMT)/.*?/places_to_stop/"
    r"(?P<mode>Forward|Causal|NonCausal)/(?P<places>\d+)/(?P<rules>[^/]+)/"
    r"(?P<bondtype>bonds|no_bonds)/token_types_(?P<tt>\d+)_")

TAG = {"Forward": "forward", "Causal": "causal", "NonCausal": "nonCausal"}
FIELDS = ["solver", "mode", "horizon", "places", "rules", "bondtype",
          "token_types", "name", "target"]


def target_for(bench: Path, mode: str, horizon: int, places, rules, bondtype,
               tt, name) -> Path:
    """h10 uses the legacy unsuffixed filename; later horizons carry _h<H>_."""
    cell = bench / "places_to_stop" / str(places) / rules / bondtype / f"token_types_{tt}"
    tag = TAG[mode]
    suffixed = cell / f"reachability_{tag}_h{horizon}_{name}"
    plain = cell / f"reachability_{tag}_{name}"
    if horizon == 10:
        return plain if plain.exists() else suffixed
    return suffixed if suffixed.exists() else plain


def scan_all(roots):
    """Every row's status, keyed by instance, so a counterpart can be looked up.

    Set membership is not enough: "UNSAT for ASP only" could mean SMT answered
    SAT (a disagreement) or that SMT never ran that cell at all (nothing). SMT
    NonCausal exists only at h10, so most ASP UNSATs have no counterpart and
    inferring one is simply wrong.
    """
    status = defaultdict(dict)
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
                        name = r.get("Filename") or ""
                        if not name:
                            continue
                        k = (m.group("mode"), int(m.group("horizon")),
                             m.group("places"), m.group("rules"),
                             m.group("bondtype"), m.group("tt"), name)
                        status[k][m.group("solver")] = \
                            (r.get("Status") or "").strip().upper()
    return status


def scan(roots, bench: Path):
    rows = []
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
                        h = int(m.group("horizon"))
                        rows.append({
                            "solver": m.group("solver"), "mode": m.group("mode"),
                            "horizon": h, "places": m.group("places"),
                            "rules": m.group("rules"),
                            "bondtype": m.group("bondtype"),
                            "token_types": m.group("tt"), "name": name,
                            "target": str(target_for(
                                bench, m.group("mode"), h, m.group("places"),
                                m.group("rules"), m.group("bondtype"),
                                m.group("tt"), name)),
                        })
    return rows


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--roots", nargs="*", default=None,
                    help="default: every OUTPUT_compare_h* in the cwd")
    ap.add_argument("--benchmarks", default="benchmarks")
    ap.add_argument("--manifest-dir", default=None)
    ap.add_argument("--move", action="store_true",
                    help="move the offending targets aside")
    ap.add_argument("--quarantine", default=None)
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--include-disagreements", action="store_true",
                    help="also move targets where the engines disagree. Off by "
                         "default: a disagreement is evidence about the "
                         "encodings, and regenerating the target erases it.")
    args = ap.parse_args()

    import glob
    roots = args.roots or sorted(glob.glob("OUTPUT_compare_h*"))
    if not roots:
        print("no OUTPUT_compare_h* directories", file=sys.stderr)
        return 2

    rows = scan(roots, Path(args.benchmarks))
    if not rows:
        print("no UNSAT rows found — nothing to do")
        return 0

    by = Counter((r["solver"], r["mode"], r["horizon"]) for r in rows)
    print(f"{len(rows)} UNSAT rows\n")
    print(f"{'solver':<7}{'mode':<11}{'h':>4}{'count':>7}")
    for k in sorted(by):
        print(f"{k[0]:<7}{k[1]:<11}{k[2]:>4}{by[k]:>7}")

    # what did the OTHER engine actually return for this instance?
    status = scan_all(roots)
    buckets = defaultdict(list)
    for r in rows:
        k = (r["mode"], r["horizon"], r["places"], r["rules"],
             r["bondtype"], r["token_types"], r["name"])
        other = "SMT" if r["solver"] == "ASP" else "ASP"
        got = status.get(k, {}).get(other)
        if got is None:
            b = "NOT_RUN"
        elif got == "UNSAT":
            b = "BOTH_UNSAT"
        elif got == "SAT":
            b = "DISAGREE"
        else:
            b = f"OTHER_{got}"
        buckets[b].append((r, got))

    print("\ncounterpart verdict for each UNSAT")
    order = ["BOTH_UNSAT", "DISAGREE", "NOT_RUN"]
    for b in order + sorted(set(buckets) - set(order)):
        if b not in buckets:
            continue
        meaning = {
            "BOTH_UNSAT": "target genuinely unreachable - regenerate",
            "DISAGREE":   "one engine SAT, the other UNSAT - CORRECTNESS ISSUE",
            "NOT_RUN":    "no counterpart exists; nothing can be concluded",
        }.get(b, "counterpart neither SAT nor UNSAT")
        print(f"  {b:<14}{len(buckets[b]):>5}   {meaning}")

    if buckets.get("DISAGREE"):
        print("\n  DISAGREEMENTS - one engine proves unreachable what the other "
              "reaches:")
        for r, got in buckets["DISAGREE"]:
            print(f"    h{r['horizon']:<3} {r['mode']:<10} {r['places']:>4}pl "
                  f"{r['rules']:<28} {r['bondtype']:<9} tt{r['token_types']:<3} "
                  f"{r['name']:<16}  {r['solver']}=UNSAT other={got}")

    if buckets.get("NOT_RUN"):
        print("\n  no counterpart (the other engine never ran that cell):")
        for r, _ in buckets["NOT_RUN"][:20]:
            print(f"    h{r['horizon']:<3} {r['mode']:<10} {r['places']:>4}pl "
                  f"{r['rules']:<28} {r['bondtype']:<9} tt{r['token_types']:<3} "
                  f"{r['name']:<16}  {r['solver']}=UNSAT")

    missing = [r for r in rows if not Path(r["target"]).exists()]
    if missing:
        print(f"\n{len(missing)} targets already absent from disk")

    if args.manifest_dir:
        d = Path(args.manifest_dir)
        d.mkdir(parents=True, exist_ok=True)
        for h in sorted({r["horizon"] for r in rows}):
            out = d / f"unsat_h{h}.csv"
            sub = [r for r in rows if r["horizon"] == h]
            with out.open("w", newline="", encoding="utf-8") as fh:
                w = csv.DictWriter(fh, fieldnames=FIELDS)
                w.writeheader()
                w.writerows(sub)
            print(f"-> {out}  ({len(sub)} rows)")

    if args.move:
        root = Path(args.quarantine or f"quarantine_unsat_targets_{date.today():%Y%m%d}")
        skip = set()
        if not args.include_disagreements:
            for r, _ in buckets.get("DISAGREE", []):
                skip.add(r["target"])
        movable = [r for r in rows
                   if Path(r["target"]).exists() and r["target"] not in skip]
        if skip:
            print(f"\nholding back {len(skip)} target(s) where the engines "
                  f"disagree; pass --include-disagreements to move them anyway")
        uniq = sorted({r["target"] for r in movable})
        print(f"\n{len(uniq)} distinct target files to move -> {root}")
        for t in uniq[:8]:
            print(f"   {t}")
        if not args.apply:
            print("\nDRY RUN. nothing moved. add --apply")
            return 0
        entries = []
        for t in uniq:
            src = Path(t)
            dst = root / src.relative_to(Path(args.benchmarks).parent)
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.move(str(src), str(dst))
            entries.append({"original": str(src), "moved_to": str(dst)})
        (root / "restore_index.json").write_text(json.dumps(entries, indent=2))
        print(f"moved {len(entries)}; restore index -> {root/'restore_index.json'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
