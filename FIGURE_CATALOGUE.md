# Figure catalogue — 5 September 2026

Every figure the current data supports, what it shows, and what it can't be used
to claim. Nothing here is selected yet; the point is to see them all before
deciding which the paper needs.

All files in `figures/`, vector PDF plus PNG.

---

## Result 1 — Extending the horizon (ASP)

### `F_asp_horizon`
Two panels: median total time against horizon per mode (with IQR band), and
percentage of instances that complete.

| mode | h10 | h13 | h16 | h19 | completed at h19 |
|---|---|---|---|---|---|
| Forward | 0.11 s | 0.17 s | 0.25 s | 0.35 s | 100% |
| Causal | 4.44 s | 8.60 s | 14.17 s | 18.82 s | 97.3% |
| Out-of-causal | 4.24 s | 7.65 s | 11.16 s | 16.57 s | 85.5% |

**Shows:** all three modes scale gently in time, but out-of-causal loses coverage
steadily — 99.6% → 85.5%. Failures are memory exhaustion during grounding.

**Cannot claim:** that out-of-causal is *faster* than causal. The two modes use
different targets in the campaign, and the medians are over survivors. Use
`F_mode_ratio` for any cross-mode statement.

### `F_coverage_heatmap`
Completion percentage for out-of-causal ASP, net size against horizon.

**Shows:** where the method stops working, and that it is driven jointly by size
and horizon rather than by either alone.

---

## Result 2 — Cost of out-of-causal reversibility (same target)

### `F_mode_ratio`
Paired runtime ratio, out-of-causal over causal, both encodings run on the *same*
target file, back to back. Left panel causal targets, right panel out-of-causal
targets.

| horizon | causal targets | out-of-causal targets |
|---|---|---|
| 10 | 0.948 | 0.926 |
| 13 | 0.971 | 1.009 |
| 16 | 1.040 | 1.059 |
| 19 | 1.118 | 1.207 |

**Shows:** the median crosses 1.0 between h13 and h16. Out-of-causal is
marginally cheaper at short horizons and 12–21% more expensive at h19. The cost
is a function of horizon, not of the semantics alone — consistent with relocation
machinery that scales with history length.

**Caveat:** the distributions are wide (roughly 0.1× to 3× at every horizon), so
this is a shift in a noisy distribution, not a separation. h16 and h19 are from
partial runs.

### `F_expressiveness_gap`
Percentage of out-of-causal targets that the causal encoding proves unreachable.

13.2% (h10), 16.2% (h13), 17.6% (h16), 9.2% (h19).

**Shows:** out-of-causal reversibility reaches states causal order cannot, and
this is measured rather than argued.

**Do not use as-is:** the h19 point is almost certainly an artefact. h16 and h19
are partial, and causal timeouts are excluded from the denominator — but it is
the *hard* unreachability proofs that time out first, which biases the gap
downward exactly where it should rise. Regenerate when those jobs finish.

---

## Result 3 — ASP versus SMT

### `F_asp_vs_smt_h10`
Paired ratio distribution (log scale) and cumulative solved-within-t curves,
horizon 10, all three modes.

| mode | paired n | median SMT/ASP |
|---|---|---|
| Forward | 48,000 | **24.1×** |
| Causal | 48,000 | **5.2×** |
| Out-of-causal | 22,716 | **96.4×** |

**Shows:** ASP is faster on every mode, by between one and two orders of
magnitude, on identical instances and identical targets. The cumulative curves
show the same thing distributionally rather than at the median.

**Caveat:** the out-of-causal figure rests on the 22,716 instances SMT completed
of 48,000, so it is survivorship-biased in SMT's favour — the true gap is wider.
Forward and Causal are complete and clean.

### `F_size_scaling`
Median total time against net size at horizon 10, both engines, all modes.

**Shows:** how the gap develops with instance size rather than only at the
aggregate median.

---

## Result 4 — Where the time goes

### `F_construction_share`
Median share of total time spent before search begins: grounding for ASP,
formula construction for SMT.

| | Forward | Causal | Out-of-causal |
|---|---|---|---|
| ASP | 100.0% | 98.8% | 99.1% |
| SMT | 40.4% | 41.3% | 47.9% |

**Shows:** the two engines fail differently. ASP is grounding-bound — search is
free, and the limit is whether the ground program can be built at all, which is
exactly why its failures are memory exhaustion. SMT splits its effort roughly
evenly between building and solving.

This is arguably the most explanatory figure in the set: it accounts for the
coverage cliff in Result 1 and the shape of the gap in Result 3.

**Caveat:** the SMT panel has only h10 and h13, and out-of-causal only h10.

---

## Result 5 — What makes an instance hard

### `F_bonds`
Median runtime of bonded over unbonded instances, ASP, by mode and horizon.

| mode | h10 | h13 | h16 | h19 |
|---|---|---|---|---|
| Forward | 1.10 | 1.08 | 1.05 | 1.08 |
| Causal | 1.90 | 2.29 | 1.99 | 1.96 |
| Out-of-causal | 3.12 | 2.33 | 1.49 | 1.25 |

**Shows:** bonds barely matter for forward execution, roughly double the cost
under causal reversal, and are most expensive under out-of-causal.

**Caveat, and it matters:** the out-of-causal row falls from 3.12 to 1.25 as the
horizon grows. That is almost certainly survivorship — the expensive bonded
instances stop completing, so they leave the median. The honest version of this
figure needs the coverage per cell alongside it, or restriction to instances
solved at every horizon.

---

## Methodology

### `F_verification_cost`
Time to prove the token-uniqueness invariant per instance, by net size, with the
inconclusive rate on the second axis. Median 24 s; 1,893 of 2,000 proved;
26.4 core-hours for the whole set.

**Shows:** the invariant can be *proved* per instance at a cost that makes it
routine, rather than sampled.

---

## Internal only — justify the data, not results

### `F1_asp_timing_ab`
Paired solve times before and after the ASP corrections. Median ratio 0.9966
across 1,956 instances; 280 more than 10% slower, 294 more than 10% faster.

**Purpose:** evidence that the campaign timings collected before the corrections
remain valid. Belongs in an appendix or a footnote, not in the results.

### `F2_uniqueness_by_size`, `F_verification_coverage`
To be deleted. The first charts how often the previous encoding was wrong, which
is not a result. The second is two numbers drawn as a bar chart.

---

## Not yet buildable

- ASP vs SMT at h13/h16/h19 — SMT cells missing
- UNSAT runtime comparison — needs the `mode_ab` non-causal runs to finish
- Cross-validation agreement by mode and horizon — run still in progress
- Solver-configuration matrix — data on the cluster, not yet pulled
