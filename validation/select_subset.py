#!/usr/bin/env python3
"""Choose a fixed, stratified subset of nets and restrict all work to it.

The 50 instances per cell were whatever the net generator happened to emit, not a
designed sample size.  For a performance comparison that is far more than needed: the
quantity of interest is a difference in solve time between two encodings, and with 960
cells even 10 nets per cell gives thousands of paired observations.  Choosing the
sample deliberately costs a sentence in the setup and buys a 5x reduction in
generation and campaign work.

The subset is chosen ONCE and used for every mode and every horizon.  That is the
part that matters: the same nets everywhere makes the comparisons paired, so
mode-to-mode and horizon-to-horizon differences are not confounded by which instances
happened to finish.

Selection is deterministic (seeded), so this can be re-run and will produce the same
subset.

Usage
-----
  python validation/select_subset.py --per-cell 10 --out results/subset_10.txt
  python validation/select_subset.py --subset results/subset_10.txt \\
      --missing results/targets_h19_missing.txt --out results/targets_h19_subset.txt
"""
from __future__ import annotations

import argparse
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _common import PROJECT_ROOT, enumerate_instances, stratify  # noqa: E402


def cmd_select(args) -> int:
    pool = enumerate_instances(Path(args.benchmarks), "Forward", 10,
                               require_reachability=False)
    chosen = stratify(pool, args.per_cell, seed=args.seed)

    by_cell = defaultdict(int)
    for inst in chosen:
        by_cell[(inst.places, inst.rules, inst.bondtype, inst.token_types)] += 1

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text("\n".join(sorted(str(i.model) for i in chosen)) + "\n")

    total_cells = len({(i.places, i.rules, i.bondtype, i.token_types) for i in pool})
    print(f"pool           : {len(pool)} nets in {total_cells} cells")
    print(f"selected       : {len(chosen)} nets ({args.per_cell} per cell, seed {args.seed})")
    print(f"cells covered  : {len(by_cell)}")
    short = {c: n for c, n in by_cell.items() if n < args.per_cell}
    if short:
        print(f"cells with fewer than {args.per_cell}: {len(short)} "
              f"(that cell simply has fewer nets)")
    print(f"wrote          : {out}")
    print("\nUse this same file for every mode and horizon - that is what makes the "
          "comparisons paired.")
    return 0


def cmd_filter(args) -> int:
    subset = {
        str((PROJECT_ROOT / l.strip()).resolve()
            if not Path(l.strip()).is_absolute()
            else Path(l.strip()).resolve())
        for l in Path(args.subset).read_text().splitlines()
        if l.strip()
    }
    kept, dropped = [], 0
    for line in Path(args.missing).read_text().splitlines():
        line = line.strip()
        if not line:
            continue
        # a missing-list line may be a bare model path or "mode path"
        model = line.split()[-1]
        model_key = str((PROJECT_ROOT / model).resolve()
                        if not Path(model).is_absolute()
                        else Path(model).resolve())
        if model_key in subset:
            kept.append(line)
        else:
            dropped += 1

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text("\n".join(kept) + ("\n" if kept else ""))
    total = len(kept) + dropped
    print(f"{args.missing}: {total} missing -> {len(kept)} in subset "
          f"({100*len(kept)/total if total else 0:.1f}%), {dropped} out of scope")
    print(f"wrote {out}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    ap.add_argument("--per-cell", type=int, default=10)
    ap.add_argument("--seed", type=int, default=20260813)
    ap.add_argument("--subset", default=None,
                    help="filter mode: an existing subset file")
    ap.add_argument("--missing", default=None,
                    help="filter mode: a missing-targets list to restrict")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    if args.subset and args.missing:
        return cmd_filter(args)
    return cmd_select(args)


if __name__ == "__main__":
    raise SystemExit(main())
