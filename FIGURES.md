# Figure inventory — one per claim

Method: build the figure from the data, then read what it says. Claims below are
placeholders for what each figure is *for*, not conclusions already decided.

Nothing here narrates the development of the encodings. The encodings are
correct; the paper shows that they are and how that was established.

---

## Claim 1 — The two encodings are verified, not merely tested

**Fig 1a — Verification coverage.** `figures/F_verification_coverage.pdf` **READY**
Per instance, the solver was asked whether any run reaching the target can place
one token in two places. 1,893 of 2,000 proved impossible, 107 inconclusive on
budget, none possible. Broken down by net size.
*Data: `results/uniqsweep/prove_asp_orphanfix_*.csv` — pulled.*

**Fig 1b — Cross-validation agreement.** *blocked: run in flight*
Every witness produced by one encoding, forced into the other. Agreement by mode
and horizon, with the non-conclusive population shown separately by cause
(solver budget vs formula emission) rather than folded into a percentage.
*Data: `results/crossval_v3/crossval_shard_*.csv`.*

## Claim 2 — The verification method is cheap enough to be routine

**Fig 2 — Cost per instance by verification method.** *needs one small run*
Seconds per instance for: the invariant check (single solve), and
cross-validation (four solves plus two forced re-solves). If the invariant check
is two orders of magnitude cheaper, that is the argument for using it as the
primary check and cross-validation as confirmation.
*Data: `secs` column already in the uniqueness CSVs; cross-validation per-instance
timings need extracting from `asp_seconds`/`smt_seconds`.*

## Claim 3 — ASP versus SMT on bounded reachability

**Fig 3a — Runtime distributions per mode.** *blocked: SMT cells*
Survival/CDF curves, ASP and SMT, one panel per mode, at a fixed horizon.
Reads directly as "which engine solves more instances within t seconds".

**Fig 3b — Paired ratio SMT/ASP per mode.** *blocked: SMT cells*
Per-instance ratio on instances both engines solve. Median and IQR per mode.
Paired, not a ratio of separately-computed medians.

**Fig 3c — Scaling with horizon.** *blocked: SMT cells*
Median runtime against horizon (10/13/16/19), per engine per mode, with the
proportion of unsolved instances on a second axis. This is the figure that
carries the comparison; it is also the one with the largest data gap.

## Claim 4 — Where the time actually goes

**Fig 4 — Construction versus solving.** *needs campaign data pulled*
Stacked share of total time: grounding vs solving for ASP, formula construction
vs solving for SMT, per mode. If one engine spends nearly all its time before
the search starts, that is a structural finding, not a tuning detail.
*Data: campaign CSVs plus `results/grounding/`.*

## Claim 5 — What makes an instance hard

**Fig 5a — Bonds.** *needs campaign data pulled*
Paired runtime ratio, bonded against unbonded, matched on size and rule set.

**Fig 5b — Runtime against construction size.** *needs campaign data + SMT sizes*
Scatter with correlation, both engines. Tests whether difficulty is explained by
the size of the object built rather than by search.

## Claim 6 — Sensitivity to solver and configuration

**Fig 6 — Configuration matrix.** *data exists, not yet pulled*
Median time and solved count per configuration per mode: clasp frumpy / jumpy /
trendy, and z3 default / tuned / cvc5 / iterative deepening. Verdict agreement
across configurations is already confirmed.
*Data: `results/smtconfig/`, `results/clasp_configs/`.*

---

## What to pull next, smallest set first

Already local: `pulled/` (uniqueness sweeps, prove runs, SMT witnesses).

**For Fig 6 and Fig 2** — small:
```
results/smtconfig/*.csv
results/clasp_configs/*.csv          (or wherever the clasp matrix lives)
```

**For Figs 4, 5a, 5b** — the campaign, and this is the large one. Only the
per-instance timing columns are needed, not the whole tree:
```
OUTPUT_compare_h{10,13,16,19}/{ASP,SMT}/**/ *_performance_detailed.csv
results/grounding/h*/grounding_shard_*.csv
```
Better to aggregate on the cluster first and pull the summary, rather than move
the whole tree.

**For Figs 1b, 3a–3c** — waiting on jobs, plus the missing SMT cells.
