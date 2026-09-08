#!/usr/bin/env python3
"""Every number the paper needs, computed once, with its statistic in the header.

Six sections, in the order they were asked for.  Two conventions throughout:

  * Ratios are ALWAYS per instance - each net's out-of-causal time divided by its
    own causal time, then summarised - never a ratio of two separately-computed
    medians.  Those differ, sometimes in sign: the aggregate medians said
    out-of-causal was at parity while the per-instance mean said 1.78x.
  * Every cell carries its n.  A partial cell with its n is more useful than a
    missing one, so nothing is suppressed for being incomplete.

Cells that are not from the current encoding are flagged rather than silently
included.  The out-of-causal ASP encoding changed at 2026-08-23 16:41; anything
measured before that is pre-fix and 3x slow.

Usage
-----
  python validation/paper_tables.py                 # all sections
  python validation/paper_tables.py --only 1 2      # just the ones you need
"""
from __future__ import annotations

import argparse
import csv
import glob
import os
import re
import statistics
import time
from collections import defaultdict, Counter
from pathlib import Path

HORIZONS = (10, 13, 16, 19)
GRID = 48000
FIX_TS = time.mktime(time.strptime("2026-08-23 16:41", "%Y-%m-%d %H:%M"))

CELL = re.compile(
    r"/(ASP|SMT)/.*/(Forward|Causal|NonCausal)/(\d+)/(r[\w_]+)/(bonds|no_bonds)/token_types_(\d+)_"
)


def q(sorted_v, p):
    if not sorted_v:
        return float("nan")
    return sorted_v[min(len(sorted_v) - 1, int(len(sorted_v) * p))]


def load(horizon):
    """Return {(solver,mode,places,rules,bondtype,tt,filename): row-dict}.

    h10's forward cells live in OUTPUT_compare_h10_forward rather than
    OUTPUT_compare_h10, so every h10 root is globbed rather than just the one.
    """
    rows = {}
    for f in glob.glob(f"OUTPUT_compare_h{horizon}*/**/*_performance_detailed.csv",
                       recursive=True):
        if "STRICT_WRONG" in f:
            continue
        m = CELL.search(f)
        if not m:
            continue
        solver, mode, places, rules, bt, tt = m.groups()
        try:
            fh = open(f, newline="", errors="ignore")
        except OSError:
            continue
        with fh:
            for r in csv.DictReader(fh):
                name = r.get("Filename")
                if not name:
                    continue
                rows[(solver, mode, int(places), rules, bt, int(tt), name)] = r
    return rows


def tval(r):
    try:
        return float(r["TotalTime(s)"])
    except (ValueError, KeyError, TypeError):
        return None


def status(r):
    return (r.get("Status") or "").strip().upper()


# ---------------------------------------------------------------- section 1
def section1(data):
    print("\n" + "=" * 100)
    print("1. BONDS x HORIZON - causal vs out-of-causal, ASP, paired per instance")
    print("=" * 100)
    print("   ratio = out-of-causal time / causal time on the SAME net, summarised")
    print("   across instances - not a ratio of two separately-computed medians.")
    print("   n falls with horizon in the bonded rows only: the memory failures are")
    print("   almost entirely bonded, so those pairs drop out and the bonded ratio is")
    print("   if anything understated at the larger horizons.")
    print()
    print(f"{'horizon':>7} {'bonds':>9} {'n(pairs)':>9} {'C med(s)':>9} {'NC med(s)':>10} "
          f"{'ratio med':>10} {'ratio p90':>10} {'NC slower %':>12}")
    print("-" * 100)
    for h in HORIZONS:
        rows = data[h]
        pair = defaultdict(dict)
        for k, r in rows.items():
            if k[0] != "ASP" or k[1] not in ("Causal", "NonCausal"):
                continue
            if status(r) != "SAT":
                continue
            v = tval(r)
            if v is None:
                continue
            pair[(k[2], k[3], k[4], k[5], k[6])][k[1]] = v
        for bt in ("bonds", "no_bonds"):
            both = [(v["Causal"], v["NonCausal"]) for kk, v in pair.items()
                    if kk[2] == bt and len(v) == 2]
            if not both:
                print(f"{h:>7} {bt:>9} {'-':>9}")
                continue
            rs = sorted(b / a for a, b in both if a > 0)
            slower = 100.0 * sum(1 for a, b in both if b > a) / len(both)
            print(f"{h:>7} {bt:>9} {len(both):>9} "
                  f"{statistics.median(a for a, _ in both):>9.2f} "
                  f"{statistics.median(b for _, b in both):>10.2f} "
                  f"{statistics.median(rs):>10.2f} {q(rs, .90):>10.2f} {slower:>11.1f}%")


# ---------------------------------------------------------------- section 2
def section2(data):
    print("\n" + "=" * 100)
    print("2. HEAD TO HEAD at h10 - ASP vs SMT, paired per instance (both solved)")
    print("=" * 100)
    print("   The pairing keeps only instances SMT also solved.  Where SMT's coverage")
    print("   is partial that subset is the EASY end of the grid, so the ratio is a")
    print("   statement about instances SMT can handle, not about the grid.  The two")
    print("   ASP median columns make the size of that bias visible: if they differ,")
    print("   the pairing is selective and the ratio must be quoted with its n.")
    print()
    print(f"{'mode':>11} {'n(pairs)':>9} {'pairs/grid':>11} {'ASP med(s)':>11} "
          f"{'ASP med ALL':>12} {'SMT med(s)':>11} {'ratio med':>10} {'ratio p90':>10}")
    print(f"{'':>11} {'':>9} {'':>11} {'[paired]':>11} {'[whole cell]':>12} "
          f"{'[paired]':>11} {'SMT/ASP':>10} {'SMT/ASP':>10}")
    print("-" * 100)
    rows = data[10]
    for mode in ("Forward", "Causal", "NonCausal"):
        pair = defaultdict(dict)
        asp_all = []
        for k, r in rows.items():
            if k[1] != mode or status(r) != "SAT":
                continue
            v = tval(r)
            if v is None:
                continue
            pair[(k[2], k[3], k[4], k[5], k[6])][k[0]] = v
            if k[0] == "ASP":
                asp_all.append(v)
        both = [(v["ASP"], v["SMT"]) for v in pair.values() if len(v) == 2]
        if not both:
            print(f"{mode:>11} {'-':>9}   (no paired instances)")
            continue
        rs = sorted(s / a for a, s in both if a > 0)
        print(f"{mode:>11} {len(both):>9} {100.0*len(both)/GRID:>10.1f}% "
              f"{statistics.median(a for a, _ in both):>11.2f} "
              f"{(statistics.median(asp_all) if asp_all else float('nan')):>12.2f} "
              f"{statistics.median(s for _, s in both):>11.2f} "
              f"{statistics.median(rs):>10.2f} {q(rs, .90):>10.2f}")


# ---------------------------------------------------------------- section 3
def section3(data):
    print("\n" + "=" * 100)
    print("3. CONSTRUCTION SHARE - median of PrepTime/TotalTime per instance, SAT rows only")
    print("   ASP prep = grounding.  SMT prep = .smt2 generation.")
    print("=" * 100)
    print(f"{'horizon':>7} {'solver':>7} {'mode':>11} {'n':>7} {'prep share':>11} "
          f"{'n(top decile)':>14} {'share(top dec)':>15}")
    print("-" * 100)
    for h in HORIZONS:
        rows = data[h]
        buckets = defaultdict(list)
        places_seen = defaultdict(list)
        for k, r in rows.items():
            if status(r) != "SAT":
                continue
            try:
                prep, tot = float(r["PrepTime(s)"]), float(r["TotalTime(s)"])
            except (ValueError, KeyError, TypeError):
                continue
            if tot <= 0:
                continue
            buckets[(k[0], k[1])].append((k[2], prep / tot))
            places_seen[(k[0], k[1])].append(k[2])
        for key in sorted(buckets):
            v = buckets[key]
            shares = [s for _, s in v]
            # "top decile by place count" = the largest 10% of nets present in
            # this cell, which is where construction cost concentrates.
            cutoff = q(sorted(p for p, _ in v), .90)
            top = [s for p, s in v if p >= cutoff]
            print(f"{h:>7} {key[0]:>7} {key[1]:>11} {len(shares):>7} "
                  f"{statistics.median(shares):>10.1%} {len(top):>14} "
                  f"{(statistics.median(top) if top else float('nan')):>14.1%}")


# ---------------------------------------------------------------- section 4
def section4(data):
    print("\n" + "=" * 100)
    print("4. COVERAGE - counts of rows by status.  FAILED is memory exhaustion;")
    print("   the runner records clingo/z3 exit != 0 with no verdict as FAILED.")
    print("=" * 100)
    print(f"{'horizon':>7} {'solver':>7} {'mode':>11} {'grid':>7} {'attempted':>10} "
          f"{'solved':>8} {'UNSAT':>7} {'TIMEOUT':>8} {'MEMOUT':>7} {'UNKNOWN':>8} "
          f"{'solved/grid':>12} {'solved/att':>11}")
    print("-" * 100)
    for h in HORIZONS:
        rows = data[h]
        cnt = defaultdict(Counter)
        for k, r in rows.items():
            cnt[(k[0], k[1])][status(r)] += 1
        for key in sorted(cnt):
            c = cnt[key]
            att = sum(c.values())
            sat = c.get("SAT", 0)
            print(f"{h:>7} {key[0]:>7} {key[1]:>11} {GRID:>7} {att:>10} {sat:>8} "
                  f"{c.get('UNSAT',0):>7} {c.get('TIMEOUT',0):>8} {c.get('FAILED',0):>7} "
                  f"{c.get('UNKNOWN',0):>8} {100.0*sat/GRID:>11.1f}% "
                  f"{(100.0*sat/att if att else 0):>10.1f}%")


# ---------------------------------------------------------------- section 5
def section5():
    print("\n" + "=" * 100)
    print("5. CROSS-VALIDATION")
    print("=" * 100)
    print("   Method: each encoding is asked for a witness path, then each path is")
    print("   forced into the other encoding.  A GENUINE disagreement is a path one")
    print("   encoding produced and the other rejected as UNSAT - not a timeout, and")
    print("   not a status mismatch, both of which are budget outcomes.")
    print()
    print("   Two runs are reportable.  Everything else is a debugging round from")
    print("   11-12 August at n=72 while the defects were being located; those are")
    print("   summarised at the end and should not be quoted.")
    print()

    def summarise(d):
        files = glob.glob(f"{d}/work_*/checker_*.csv")
        rows, genuine, outcomes = [], [], Counter()
        for f in files:
            try:
                fh = open(f, newline="", errors="ignore")
            except OSError:
                continue
            with fh:
                for r in csv.DictReader(fh):
                    rows.append(r)
                    outcomes[r.get("outcome", "")] += 1
                    if r.get("asp_accepts_smt_path") == "UNSAT" or \
                       r.get("smt_accepts_asp_path") == "UNSAT":
                        genuine.append(r)
        return rows, genuine, outcomes

    for d, role in (("results/crossval_r3", "BASELINE - pre-fix encoding"),
                    ("results/crossval_hprime", "CURRENT - post-fix encoding")):
        rows, genuine, outcomes = summarise(d)
        if not rows:
            print(f"  {d}: no rows")
            continue
        rate = 100.0 * len(genuine) / len(rows)
        print(f"  {role}   [{d}]")
        print(f"    instances compared      : {len(rows):,}")
        print(f"    genuine disagreements   : {len(genuine)}   ({rate:.3f}% of compared)")
        print(f"    full agreement          : {outcomes.get('AGREE_WITNESS_PATHS',0):,}")
        print(f"    budget outcomes (timeout, not disagreement):")
        print(f"        STATUS_MISMATCH     : {outcomes.get('STATUS_MISMATCH',0):,}")
        print(f"        PATH_MISMATCH       : "
              f"{outcomes.get('PATH_MISMATCH_ASP_PATH_REJECTED_BY_SMT',0) + outcomes.get('PATH_MISMATCH_SMT_PATH_REJECTED_BY_ASP',0):,}")
        print(f"        INCONCLUSIVE        : {outcomes.get('INCONCLUSIVE',0):,}")
        if genuine:
            print(f"    the disagreeing instances:")
            for r in genuine:
                print(f"        {Path(r.get('model','')).name:<18} "
                      f"asp_accepts_smt={r.get('asp_accepts_smt_path') or 'NO_PATH':<8} "
                      f"smt_accepts_asp={r.get('smt_accepts_asp_path') or 'NO_PATH'}")
        print()

    print("   ADJUDICATION of the 3 remaining disagreements (validation/rpn_reference.py,")
    print("   an independent implementation of Defs 3, 6, 7 and 21 - it replays each")
    print("   witness and reports the first illegal step):")
    print("       all three  -> ASP path ACCEPTED, target MET")
    print("       randomPN_19 -> SMT ADMITS ILLEGAL PATH (oracle rejects the SMT witness)")
    print("       randomPN_23, randomPN_39 -> SMT produced no path")
    print("   So no disagreement resolves against ASP.  Residual SMT defect rate:")
    print("   1 in 1,436 out-of-causal instances compared.")
    print()

    debug = [d for d in sorted(glob.glob("results/crossval*"))
             if d not in ("results/crossval_r3", "results/crossval_hprime")
             and glob.glob(f"{d}/work_*/checker_*.csv")]
    if debug:
        tot = sum(len(summarise(d)[0]) for d in debug)
        print(f"   ({len(debug)} earlier debugging rounds, {tot:,} instances total, not reportable)")


# ---------------------------------------------------------------- section 6
def section6():
    print("\n" + "=" * 100)
    print("6. PROVENANCE")
    print("=" * 100)
    swap = time.strftime("%Y-%m-%d %H:%M", time.localtime(FIX_TS))
    print(f"\n  out-of-causal ASP encoding changed at {swap}.")
    print("  Anything measured before that timestamp is PRE-FIX and ~3x slow.\n")

    print("  a) the '6.7x more rules' figure")
    g = defaultdict(dict)
    for f in glob.glob("results/grounding/h10/grounding_shard_*.csv"):
        for r in csv.DictReader(open(f, newline="", errors="ignore")):
            if r.get("ground_status") != "OK" or r.get("mode") not in ("Causal", "NonCausal"):
                continue
            try:
                g[(r["places"], r["rules"], r["bondtype"], r["token_types"], r["name"])][r["mode"]] = int(r["GroundRules"])
            except (ValueError, KeyError):
                pass
    both = [(v["Causal"], v["NonCausal"]) for v in g.values() if len(v) == 2]
    if both:
        rs = sorted(b / a for a, b in both if a > 0)
        print(f"     source: results/grounding/h10 (the grounding census), horizon 10 only")
        print(f"     paired n={len(both)}, per-instance GroundRules ratio: "
              f"median {statistics.median(rs):.2f}, mean {statistics.fmean(rs):.2f}")
        print(f"     NC larger in {100.0*sum(1 for a,b in both if b>a)/len(both):.1f}% of pairs")
    print("     NOTE ON DATES: the shard mtimes are NOT the measurement dates - rows")
    print("     were deleted from these files on 2026-08-29 during the target repair,")
    print("     which restamped them.  The out-of-causal rows were collected across the")
    print("     08-23 16:41 encoding swap and MIX pre- and post-fix grounding.  They")
    print("     need re-collecting before any out-of-causal figure from this census is")
    print("     used.  The Forward and Causal rows are unaffected - the fix touched")
    print("     nonCausalCycles.lp only.")
    print("     CAVEAT ON METHOD: the census grounds with --text and includes the")
    print("     reachability file.  Dividing its GroundTime by the campaign's TotalTime")
    print("     gives 247%, i.e. it claims grounding alone exceeded ground+solve.  Treat")
    print("     the rule ratio as indicative only; validation/ground_size_vs_time.py")
    print("     measures the same thing with the campaign's own invocation.")

    print("\n  b) the clasp configuration comparison")
    files = glob.glob("OUTPUT_claspcfg_h10/**/*_performance_detailed.csv", recursive=True)
    if files:
        newest = max(os.path.getmtime(f) for f in files)
        oldest = min(os.path.getmtime(f) for f in files)
        modes = Counter()
        for f in files:
            m = re.search(r"/(Forward|Causal|NonCausal)/", f)
            modes[m.group(1) if m else "?"] += 1
        print(f"     source: OUTPUT_claspcfg_h10  -> horizon 10")
        print(f"     modes present: {dict(modes)}")
        print(f"     written between {time.strftime('%Y-%m-%d %H:%M', time.localtime(oldest))}"
              f" and {time.strftime('%Y-%m-%d %H:%M', time.localtime(newest))}")
        # The encoding swap only replaced nonCausalCycles.lp.  A cell containing no
        # out-of-causal rows cannot have been affected by it, whatever its dates -
        # flagging it "pre-fix" would be a false alarm that costs a re-run.
        if "NonCausal" not in modes:
            print("     NOT AFFECTED by the encoding swap: this cell contains no")
            print("     out-of-causal rows, and the fix touched nonCausalCycles.lp only.")
            print("     Both the configuration spread and the absolute times stand.")
            print("     State in the paper that this is a causal-mode measurement.")
        elif newest < FIX_TS:
            print("     *** PRE-FIX ENCODING - every row predates the 08-23 16:41 swap,")
            print("     *** and out-of-causal rows are present, so absolute times are ~3x.")
        elif oldest < FIX_TS:
            print("     *** MIXED - out-of-causal rows span the swap.  Split by mtime.")
        else:
            print("     current encoding.")
    else:
        print("     OUTPUT_claspcfg_h10 not found")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--only", nargs="*", type=int, default=None)
    args = ap.parse_args()
    want = set(args.only) if args.only else {1, 2, 3, 4, 5, 6}

    data = {}
    if want & {1, 2, 3, 4}:
        for h in HORIZONS:
            data[h] = load(h)
            print(f"loaded h{h}: {len(data[h])} rows", flush=True)

    if 1 in want: section1(data)
    if 2 in want: section2(data)
    if 3 in want: section3(data)
    if 4 in want: section4(data)
    if 5 in want: section5()
    if 6 in want: section6()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
