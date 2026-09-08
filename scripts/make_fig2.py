#!/usr/bin/env python3
"""Figure 2 - ASP against SMT on identical instances.

Panel (a) puts the two engines side by side rather than showing their ratio. A
ratio is one number and hides both distributions; seeing ASP's whisker sit an
order of magnitude below SMT's makes the same point and also shows how much of
each population overlaps. Whisker is the full min-max range over the paired set,
filled marker the mean, open marker the median - the same convention as Figure 1.
The x-value printed above each pair is the median of the per-instance ratios,
which is not the ratio of the two medians and is the honest paired statistic.

Only instances BOTH engines completed are included, so the comparison is paired.
That favours SMT wherever it failed on the hard instances, which is stated in the
caption rather than hidden: the out-of-causal cell rests on the 22,717 of 48,000
that SMT finished.

Panel (b) is the same comparison distributionally: proportion of instances solved
within t seconds, at h10 where both engines have all three modes. ASP solid, SMT
dashed.

Usage
-----
  python scripts/make_fig2.py --campaign pulled/campaign_all.csv.gz \\
      --out figures/FIG2_asp_vs_smt
"""
from __future__ import annotations

import argparse
import collections
import csv
import gzip
import statistics
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

LABEL = {"Forward": "Forward", "Causal": "Causal", "NonCausal": "Out-of-causal"}
CMODE = {"Forward": "#2a6f97", "Causal": "#c1121f", "NonCausal": "#588157"}
ASP_C, SMT_C = "#22577a", "#e07a1f"
DONE = ("SAT", "UNSAT")


def load(path):
    """key -> {solver: seconds}, keyed on the full cell plus instance name."""
    d = collections.defaultdict(dict)
    op = gzip.open if str(path).endswith(".gz") else open
    with op(path, "rt", newline="", encoding="utf-8", errors="ignore") as fh:
        for r in csv.DictReader(fh):
            if r.get("status") not in DONE:
                continue
            try:
                t = float(r["total_s"])
            except (TypeError, ValueError):
                continue
            k = (r["mode"], int(r["horizon"]), r["places"], r["rules"],
                 r["bondtype"], r["token_types"], r["name"])
            d[k][r["solver"]] = t
    return d


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--campaign", default="pulled/campaign_all.csv.gz")
    ap.add_argument("--out", default="figures/FIG2_asp_vs_smt")
    ap.add_argument("--cdf-horizon", type=int, default=10)
    args = ap.parse_args()

    d = load(args.campaign)
    pairs = collections.defaultdict(list)          # (mode,h) -> [(asp,smt)]
    for k, v in d.items():
        if "ASP" in v and "SMT" in v:
            pairs[(k[0], k[1])].append((v["ASP"], v["SMT"]))
    if not pairs:
        print("no paired instances", file=sys.stderr)
        return 2

    cells = sorted(pairs, key=lambda x: (["Forward", "Causal",
                                          "NonCausal"].index(x[0]), x[1]))

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12.4, 4.6))

    # ---- panel (a): the two engines side by side ---------------------------
    w = 0.19
    for i, cell in enumerate(cells):
        pv = pairs[cell]
        for j, (solver, col) in enumerate([("ASP", ASP_C), ("SMT", SMT_C)]):
            v = [p[j] for p in pv]
            x = i + (j - .5) * (w * 2.1)
            ax1.plot([x, x], [min(v), max(v)], color=col, lw=1.2, alpha=.8,
                     zorder=1)
            for y in (min(v), max(v)):
                ax1.plot([x - .06, x + .06], [y, y], color=col, lw=1.2, zorder=1)
            ax1.plot([x], [statistics.mean(v)], "o", color=col, ms=6.5, zorder=3,
                     label=solver if i == 0 else None)
            ax1.plot([x], [statistics.median(v)], "o", mfc="white", mec=col,
                     mew=1.4, ms=6.5, zorder=3)
        ratio = statistics.median([p[1] / p[0] for p in pv if p[0] > 0])
        ax1.annotate(f"{ratio:.0f}×", (i, 1.0), xycoords=("data", "axes fraction"),
                     textcoords="offset points", xytext=(0, -14), ha="center",
                     fontsize=10, fontweight="bold")


    ax1.set_xticks(range(len(cells)))
    ax1.set_xticklabels([f"{LABEL[m]}\nh{h}\nn={len(pairs[(m,h)]):,}"
                         for m, h in cells], fontsize=8.6)
    ax1.set_yscale("log")
    ax1.set_ylabel("total time per instance (s)")
    ax1.set_title("(a)  ASP against SMT on the same instances", fontsize=10.5,
                  loc="left")
    ax1.set_ylim(1e-3, 10 ** 4.6)
    ax1.grid(axis="y", ls=":", lw=.6, alpha=.6)
    ax1.legend(fontsize=8.5, loc="lower left", ncol=2, framealpha=.95)
    ax1.text(.985, .035, "whisker: min–max   filled: mean   open: median\n"
                         "bold figure: median of per-instance ratios",
             transform=ax1.transAxes, fontsize=7.2, color="#444",
             ha="right", va="bottom")

    # ---- panel (b): solved within t ----------------------------------------
    H = args.cdf_horizon
    for m in ["Forward", "Causal", "NonCausal"]:
        pv = pairs.get((m, H))
        if not pv:
            continue
        for j, (solver, ls) in enumerate([("ASP", "-"), ("SMT", "--")]):
            v = sorted(p[j] for p in pv)
            ys = [100 * (i + 1) / len(v) for i in range(len(v))]
            ax2.plot(v, ys, ls, color=CMODE[m], lw=1.8 if j == 0 else 1.4,
                     alpha=1 if j == 0 else .85,
                     label=f"{LABEL[m]} — {solver}")
    ax2.set_xscale("log")
    ax2.set_xlabel("total time (s)")
    ax2.set_ylabel("paired instances solved (%)")
    ax2.set_title(f"(b)  solved within t, h{H}   (ASP solid, SMT dashed)",
                  fontsize=10.5, loc="left")
    ax2.grid(ls=":", lw=.6, alpha=.6)
    ax2.legend(fontsize=7.8, loc="lower right", framealpha=.95)

    fig.tight_layout()
    for ext in ("pdf", "png"):
        fig.savefig(f"{args.out}.{ext}", dpi=200, bbox_inches="tight")
    print(f"-> {args.out}.pdf / .png\n")

    print(f"{'mode':<14}{'h':>4}{'paired n':>10}{'ASP med':>10}"
          f"{'SMT med':>10}{'median ratio':>14}")
    for cell in cells:
        pv = pairs[cell]
        print(f"{LABEL[cell[0]]:<14}{cell[1]:>4}{len(pv):>10}"
              f"{statistics.median([p[0] for p in pv]):>10.3f}"
              f"{statistics.median([p[1] for p in pv]):>10.3f}"
              f"{statistics.median([p[1]/p[0] for p in pv if p[0]>0]):>13.1f}×")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
