#!/usr/bin/env python3
"""Figure 1 - ASP under an extending horizon.

Panel (a) runtime. Whiskers span the full observed range, min to max, over every
instance the solver completed; the filled marker is the mean and the open marker
the median. Showing the range rather than an interquartile band is the honest
choice here because the distributions are extremely long-tailed - the mean sits
an order of magnitude above the median in both reversible modes - and a band
would hide exactly the behaviour that matters.

Panel (b) completion. The proportion of instances the solver finished at all.

Panel (c) where the time goes. Median share of total time spent before search
begins - grounding for ASP, formula construction for SMT. This is the mechanism
behind the other two panels: ASP is grounding-bound, so its limit is whether the
ground program can be built at all, which is why it fails by exhausting memory
rather than by running out of time. SMT splits its effort roughly evenly.

Read together the two panels make the point: runtime grows mildly with the
horizon, and what actually degrades is whether the problem can be built at all.
The out-of-causal maximum *falls* between h10 and h19 while its median rises,
which is not the instances getting easier - it is the expensive ones dropping
out of the population, and panel (b) is where they went.

Usage
-----
  python scripts/make_fig1.py --campaign pulled/campaign_all.csv.gz \\
      --out figures/FIG1_asp_horizon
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

MODES = ["Forward", "Causal", "NonCausal"]
LABEL = {"Forward": "Forward", "Causal": "Causal",
         "NonCausal": "Out-of-causal"}
COLOR = {"Forward": "#2a6f97", "Causal": "#c1121f", "NonCausal": "#588157"}
MARK = {"Forward": "o", "Causal": "s", "NonCausal": "^"}
HS = [10, 13, 16, 19]
DONE = ("SAT", "UNSAT")


def load(path, solver="ASP"):
    times = collections.defaultdict(list)
    ok = collections.Counter()
    tot = collections.Counter()
    share = collections.defaultdict(list)
    op = gzip.open if str(path).endswith(".gz") else open
    with op(path, "rt", newline="", encoding="utf-8", errors="ignore") as fh:
        for r in csv.DictReader(fh):
            if r.get("solver") != solver:
                continue
            k = (r["mode"], int(r["horizon"]))
            tot[k] += 1
            if r.get("status") in DONE:
                ok[k] += 1
                try:
                    times[k].append(float(r["total_s"]))
                except (TypeError, ValueError):
                    pass
    return times, ok, tot


def load_share(path, horizon=10):
    """Median share of total time spent before search, per solver and mode."""
    share = collections.defaultdict(list)
    op = gzip.open if str(path).endswith(".gz") else open
    with op(path, "rt", newline="", encoding="utf-8", errors="ignore") as fh:
        for r in csv.DictReader(fh):
            if int(r["horizon"]) != horizon or r.get("status") not in DONE:
                continue
            try:
                pre, tot_s = float(r["prep_s"]), float(r["total_s"])
            except (TypeError, ValueError):
                continue
            if tot_s <= 0:
                continue
            share[(r["solver"], r["mode"])].append(100 * pre / tot_s)
    return share


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--campaign", default="pulled/campaign_all.csv.gz")
    ap.add_argument("--out", default="figures/FIG1_asp_horizon")
    ap.add_argument("--share-horizon", type=int, default=10,
                    help="horizon for panel (c); 10 is where both engines are "
                         "complete in all three modes")
    args = ap.parse_args()

    times, ok, tot = load(args.campaign)
    if not times:
        print("no ASP rows found", file=sys.stderr)
        return 2

    share = load_share(args.campaign, horizon=args.share_horizon)
    fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(15.2, 4.2))

    # ---- panel (a): range, mean, median -------------------------------------
    for i, m in enumerate(MODES):
        dx = (i - 1) * 0.22               # nudge so whiskers do not overlap
        xs, lo, hi, mu, md = [], [], [], [], []
        for h in HS:
            v = times.get((m, h))
            if not v:
                continue
            xs.append(h + dx)
            lo.append(min(v)); hi.append(max(v))
            mu.append(statistics.mean(v)); md.append(statistics.median(v))
        if not xs:
            continue
        for x, a, b in zip(xs, lo, hi):
            ax1.plot([x, x], [a, b], color=COLOR[m], lw=1.1, alpha=.75,
                     solid_capstyle="butt", zorder=1)
            ax1.plot([x - .07, x + .07], [a, a], color=COLOR[m], lw=1.1, zorder=1)
            ax1.plot([x - .07, x + .07], [b, b], color=COLOR[m], lw=1.1, zorder=1)
        ax1.plot(xs, mu, MARK[m], color=COLOR[m], ms=6, zorder=3,
                 label=LABEL[m])
        ax1.plot(xs, md, MARK[m], mfc="white", mec=COLOR[m], mew=1.3, ms=6,
                 zorder=3)

    ax1.set_yscale("log")
    ax1.set_xlabel("horizon")
    ax1.set_ylabel("total time per instance (s)")
    ax1.set_title("(a)  runtime: full range, mean and median", fontsize=10.5,
                  loc="left")
    ax1.set_xticks(HS)
    ax1.grid(axis="y", ls=":", lw=.6, alpha=.6)
    ax1.set_ylim(top=1.1e4)
    ax1.legend(fontsize=8, ncol=3, framealpha=.9, loc="upper center",
               handletextpad=.4, columnspacing=1.1, borderpad=.4)
    ax1.text(.015, .015,
             "whisker: min–max    filled marker: mean    open marker: median",
             transform=ax1.transAxes, fontsize=7.2, color="#444")

    # ---- panel (b): completion ----------------------------------------------
    for m in MODES:
        xs = [h for h in HS if tot.get((m, h))]
        ys = [100 * ok[(m, h)] / tot[(m, h)] for h in xs]
        ax2.plot(xs, ys, MARK[m] + "-", color=COLOR[m], ms=6, lw=1.6,
                 label=LABEL[m])
        for x, y in zip(xs, ys):
            if y < 99.9:
                ax2.annotate(f"{y:.1f}", (x, y), textcoords="offset points",
                             xytext=(0, -13), ha="center", fontsize=7.2,
                             color=COLOR[m])
    ax2.set_xlabel("horizon")
    ax2.set_ylabel("instances completed (%)")
    ax2.set_title("(b)  completion rate", fontsize=10.5, loc="left")
    ax2.set_xticks(HS)
    ax2.set_ylim(80, 101)
    ax2.grid(axis="y", ls=":", lw=.6, alpha=.6)
    ax2.legend(fontsize=8, loc="lower left")

    # ---- panel (c): construction vs solving ---------------------------------
    w = 0.36
    xs = range(len(MODES))
    for j, (solver, hatch, face) in enumerate(
            [("ASP", "", "#2a6f97"), ("SMT", "///", "#e9c46a")]):
        vals, pos = [], []
        for i, m in enumerate(MODES):
            v = share.get((solver, m))
            if not v:
                continue
            vals.append(statistics.median(v))
            pos.append(i + (j - .5) * w)
        ax3.bar(pos, vals, width=w, color=face, edgecolor="#333", lw=.7,
                hatch=hatch, label=solver, zorder=2)
        for x, y in zip(pos, vals):
            ax3.annotate(f"{y:.1f}%", (x, y), textcoords="offset points",
                         xytext=(0, 3), ha="center", fontsize=8)
    ax3.set_xticks(list(xs))
    ax3.set_xticklabels([LABEL[m] for m in MODES])
    ax3.set_ylabel("time before search begins (% of total)")
    ax3.set_ylim(0, 128)
    ax3.set_title(f"(c)  construction vs solving, h{args.share_horizon}\n"
                  f"grounding for ASP, formula construction for SMT",
                  fontsize=10.5, loc="left")
    ax3.grid(axis="y", ls=":", lw=.6, alpha=.6)
    ax3.legend(fontsize=8, loc="upper right", framealpha=.95)

    fig.tight_layout()
    for ext in ("pdf", "png"):
        fig.savefig(f"{args.out}.{ext}", dpi=200, bbox_inches="tight")
    print(f"-> {args.out}.pdf / .png")

    print(f"\n{'mode':<14}{'h':>4}{'n':>8}{'done%':>8}{'min':>9}"
          f"{'mean':>10}{'median':>9}{'max':>10}")
    for m in MODES:
        for h in HS:
            v = times.get((m, h))
            if not v:
                continue
            print(f"{LABEL[m]:<14}{h:>4}{tot[(m,h)]:>8}"
                  f"{100*ok[(m,h)]/tot[(m,h)]:>7.1f}%{min(v):>9.3f}"
                  f"{statistics.mean(v):>10.3f}{statistics.median(v):>9.3f}"
                  f"{max(v):>10.2f}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
