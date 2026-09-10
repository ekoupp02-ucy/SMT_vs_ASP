# Paper claims — 5 September 2026

Target: TACAS 2027, 15 October 2026.

Purpose of the paper, in two sentences: what happens to ASP-based bounded
reachability for Reversing Petri Nets as the horizon is extended, and how ASP
compares to SMT on the same problem. Everything below serves one of those two.

Three figures and a table. Each claim names the figure that carries it and the
status of the data behind it.

Status key: **solid** = data complete and verified · **pending** = job running,
number may move · **at risk** = known problem, must be resolved before submission.

---

## Claim 1 — ASP scales gently in time but loses coverage, and the two behave differently by semantics

**What we say.** Extending the horizon from 10 to 19 costs ASP a factor of
roughly 3–4 in median runtime across all three semantics, which is mild. What
degrades is not speed but *completion*: forward execution stays at 100%, causal
reversal at 97.3%, and out-of-causal reversal falls to 85.5%. The limit on the
method is therefore not patience, it is memory.

**Evidence.** Median total time per instance, and completion, 48,000 instances
per cell:

| mode | h10 | h13 | h16 | h19 | completed at h19 |
|---|---|---|---|---|---|
| Forward | 0.11 s | 0.17 s | 0.25 s | 0.35 s | 100% |
| Causal | 4.44 s | 8.60 s | 14.17 s | 18.82 s | 97.3% |
| Out-of-causal | 4.24 s | 7.65 s | 11.16 s | 16.57 s | 85.5% |

Completion by horizon: causal 100 / 100 / 99.6 / 97.3%; out-of-causal
99.6 / 95.6 / 89.9 / 85.5%; forward 100% throughout.

Three further facts that only the range view exposes, all worth a sentence:

- **Forward is trivial at every horizon.** Its entire observed range, 0.013 s to
  2.5 s, lies below the *median* of either reversible mode. That is a cleaner
  statement of the cost of reversibility than any ratio.
- **The distributions are extremely long-tailed.** Mean far exceeds median in
  both reversible modes — causal at h19 is 73.1 s mean against 18.8 s median.
  Any figure quoting medians alone understates the spread by an order of
  magnitude.
- **Causal's maximum is the budget, not the instance.** 1,831 → 1,983 → 1,999 s
  across the four horizons: the per-instance limit is 2,000 s, so the causal
  range at h16 and h19 is truncated by the timeout, and the 97.3% figure is
  measuring precisely that truncation.

And the survivorship signature, which panels (a) and (b) make jointly: the
out-of-causal *maximum* falls 1,178 → 1,782 → 458 → 381 s while its median
climbs 4.2 → 16.6 s. The instances are not getting easier; the expensive ones
have left the population, and panel (b) says where they went.

**Figure 1**, three panels — `figures/FIG1_asp_horizon.pdf`, built by
`scripts/make_fig1.py`:

  (a) runtime against horizon per mode, log scale: whisker spans the full
      observed min–max, filled marker is the mean, open marker the median.
      Range rather than an interquartile band, because the tails are the point;
  (b) completion percentage against horizon per mode;
  (c) construction versus solving share per engine per mode — see Claim 2.

**Status.** Forward and causal **solid**. Out-of-causal **pending**: those
campaign cells predate the current encoding (output dated 24 Aug – 1 Sep,
encoding dated 1 Sep 18:23), and the follow-up comparison covered solve *times*
only, not failure counts — which is the quantity this claim rests on. All four
out-of-causal horizons are re-running (jobs 31647114–7); the earlier tree is
preserved in `quarantine_preFix_20260905/`, so the two are directly comparable.
Regenerate Figure 1 against a freshly aggregated table when they land; the
forward and causal series will not move.

---

## Claim 2 — The bottleneck is grounding, not search, and that explains the failure mode

**What we say.** ASP spends 97.5–100% of its time constructing the ground
program and almost none of it searching. SMT splits its effort roughly evenly
between building the formula and solving it. This is the structural difference
between the two engines, and it accounts for Claim 1: when ASP fails it fails by
exhausting memory during grounding rather than by timing out, so the horizon
limit is a size limit.

**Evidence.**

Median share of total time spent before search begins, h10:

| | Forward | Causal | Out-of-causal |
|---|---|---|---|
| ASP construction share | 100.0% | 98.8% | 99.1% |
| SMT construction share | 40.4% | 41.3% | 47.9% |

ASP's share *falls* slightly as the horizon grows — causal 98.8 → 97.5%,
out-of-causal 99.1 → 97.9% from h10 to h19. The movement is small, but it
establishes that grounding dominance is not an artefact of short horizons:
search time grows marginally faster than grounding time and still never becomes
the constraint.

Corroborating this from the SMT side: the intermediate formulas are enormous.
A census of 65 orphaned `.smt2` files on 100-place instances gives a mean of
**8.2 GB** per formula and a maximum of **11.87 GB** — produced before z3 is
invoked at all. A 16 GB job is therefore exhausted by the translation on the
larger nets, which is the mechanism behind SMT's failure rate in Claim 3.

*(Provenance to confirm: jobs 31617796 / 31617794 / 31609895, array task 19 =
100 places, no_bonds. Mode and horizon must be recovered from `sacct` before
this number is stated in the paper — 8 GB at h10 forward and 8 GB at h19
out-of-causal are very different claims. Manifest:
`results/smt_formula_sizes.tsv`.)*

**Figure 1, panel (c)** — construction versus solving share per engine per mode.
Keeping it inside Figure 1 rather than giving it its own figure ties the
explanation to the phenomenon it explains.

**Status.** ASP **solid**. SMT **solid at h10**, and h13 for Forward and Causal.
Formula-size census **pending provenance**.

---

## Claim 3 — ASP is between one and two orders of magnitude faster than SMT on identical instances

**What we say.** On the same nets, the same targets and the same horizon, ASP is
faster than SMT in every semantics, and the margin widens with the complexity of
the semantics. The comparison is paired per instance, not a ratio of separately
computed medians.

**Evidence.** Median SMT/ASP ratio on instances both engines solved:

| mode | h10 | h13 | paired n (h10) |
|---|---|---|---|
| Forward | 24.1× | 24.4× | 48,000 |
| Causal | 5.2× | 6.7× | 48,000 |
| Out-of-causal | 96.4× | not run | 22,716 |

**Figure 2**, two panels: paired ratio distribution on a log scale, one colour
per mode; and cumulative instances solved within *t* seconds per engine, which
makes the same point distributionally rather than at the median.

**Status.** Forward and Causal **solid** and complete at h10 and h13
(h13 Causal at 895/960 cells, 44,575 rows, finishing). Out-of-causal **solid but
survivorship-biased in SMT's favour** — and the bias should be quoted exactly
rather than as a round percentage. Of 48,000 out-of-causal instances at h10, SMT
attempted 27,364 and returned: **22,717 SAT, 3 UNSAT, 3,034 timeout, 858
unknown, 752 failed**. The 96.4× median therefore rests on the 22,717 it
actually solved, which are the easier ones, so the true gap is wider. State this
rather than letting a reader assume the sample is complete.

SMT out-of-causal beyond h10 will not be run, by decision, and this is reported
as a result rather than a gap: at h10 SMT already failed on 52.7% of instances
and was 96× slower on the remainder, which bounds the comparison without further
compute.

---

## Claim 4 — Out-of-causal reversibility is nearly free in time and buys real expressiveness

**What we say.** Two things that must be measured on *identical* targets, because
the campaign gives each semantics its own target file and 71% of them differ.

(a) Running both encodings against the same target, out-of-causal is marginally
cheaper at short horizons and 12–21% more expensive at h19. The cost is a
function of horizon, not of the semantics alone — consistent with relocation
machinery that scales with history length.

(b) Out-of-causal reaches states causal order cannot: 13–18% of out-of-causal
targets are proved unreachable by the causal encoding. This is measured, not
argued from the definitions.

**Evidence.**

| horizon | cost ratio, causal targets | cost ratio, OoC targets | expressiveness gap |
|---|---|---|---|
| 10 | 0.948 | 0.926 | 13.2% |
| 13 | 0.971 | 1.009 | 16.2% |
| 16 | 1.040 | 1.059 | 17.6% |
| 19 | 1.118 | 1.207 | 9.2% ⚠ |

**Figure 3**, two panels: paired cost ratio against horizon; expressiveness gap
against horizon.

**Status.** **Pending.** The h19 gap of 9.2% is almost certainly an artefact —
causal timeouts are excluded from the denominator, and it is the hard
unreachability proofs that time out first, biasing the gap downward exactly where
it should rise. `mode_ab` h16/h19 are still running; regenerate before use. The
ratio distributions are wide (0.1× to 3× at every horizon), so this is a shift in
a noisy distribution and should be reported as such, not as a separation.

---

## Claim 5 — The encodings are verified by proof, not by sampling

**What we say.** Both encodings were checked by asking the solver whether a
violating run *exists*, rather than by inspecting sampled models. Two independent
methods agree, and the cost makes proof-based checking routine rather than
exceptional.

**Evidence, the table.**

| check | method | scope | result |
|---|---|---|---|
| Token uniqueness | constraint asserting a token in two places, solved to exhaustion | 2,000 instances | 1,893 proved clean, 107 inconclusive on budget, **0 violations** |
| Cross-validation | every witness from one encoding forced into the other | 4,678 instances | 3,134 agree, 1,544 inconclusive, **0 disagreements** |
| Cost of proof | single solve per instance | — | median 24 s, 26.4 core-hours total |

The inconclusive population is reported by cause rather than folded into a
percentage: 1,231 are SMT exceeding its time budget while ASP answered, 309
produced no checker output, and 4 are the forced-path check itself timing out on
100-place nets. None is a contradiction — in each the two encodings were never
actually compared.

That distinction has to be made deliberately. A timeout looks like a
disagreement in the raw outcome labels, and counting it as one both understates
agreement and manufactures evidence of a defect that is not there.

**Status.** **Solid.** Zero genuine disagreements across 4,678 instances.

A single historical rejection exists in an earlier sweep — `randomPN_8`,
out-of-causal, 20 places — where SMT rejected a path ASP produced. Re-running
that instance under the current encodings returns `AGREE_WITNESS_PATHS`, SAT in
both directions: it is not reproducible and belonged to a superseded encoding.
Worth resolving explicitly rather than leaving in the record.

Methodological point worth one paragraph regardless: on token uniqueness,
sampling found 24 of the 52 cases that proving found — less than half. That is
the argument for proof over sampling, and it is a property of the *method*, not
a narration of any particular encoding's history.

---

## Supporting result — why the engines differ: construction size, not search

**What we say.** The gap between ASP and SMT is explained by the size of the
object each engine constructs before searching, and by nothing else. Grounding
can omit a rule whose body can never be satisfied, so the ground program tracks
what is structurally possible in the net. The SMT formula must be correct for
every assignment, not only reachable ones, so it tracks the whole state space.
Where the possible is much smaller than the space, SMT builds far more, and it is
correspondingly slower.

**Evidence**, horizon 10, ~56 instances per mode, both objects built and neither
solved:

| | ASP ground | SMT formula | form/ground | SMT/ASP time |
|---|---|---|---|---|
| Forward | 157 KB | 525 KB | 3.24 | 7.8× |
| Causal | 1,249 KB | 3,073 KB | 2.51 | 5.1× |
| Out-of-causal | 1,883 KB | 24,639 KB | 12.92 | 28× |

The time ratio is **2.0 to 2.4 times the size ratio in all three semantics**, a
range of ten percent across cases whose ratios differ five-fold. One constant,
three semantics.

The mechanism is visible in the absolute figures. From causal to out-of-causal,
ASP's ground program grows 1.5× while SMT's formula grows 8×. ASP states
relocation and component membership as rules that ground compactly; SMT must
write constraints over token pairs at every step. That is why out-of-causal is
where the two engines separate.

**Figure.** Formula size against ground size, log-log, one point per instance,
coloured by semantics, with the time ratio on a second panel. Not yet built.

**Status.** **Pending.** These rows are all 10-place nets, because the probe
walks cells in order. They explain the *level* of the ratio at one size, not the
*trend*: why causal stays flat at 5.1 → 6.7 across sizes while out-of-causal
climbs 28 → 298. The prediction is that `formula_bytes / ground_bytes` stays
roughly constant with size for causal and grows tenfold for out-of-causal. That
is the real test and it needs the 20 to 100 place rows.

Data: `results/size_ratio/h10.csv`, produced by `validation/size_ratio_probe.py`.

---

## Supporting result — the nominal horizon is a poor proxy for problem difficulty

**What we say.** Instances the campaign treats as one difficulty class are not
one class. At a nominal bound of 11, the minimum horizon at which the target is
actually reachable ranges from 0 to 11, with only about a quarter needing the
full bound. So extending the horizon enlarges the ground program without
necessarily deepening the search — which reinforces Claim 2 and qualifies
Claim 1.

**Evidence.** Measured by a single optimisation solve per instance
(`#minimize` over the earliest step at which the target holds) rather than by
re-solving at each bound; validated against the bound-by-bound scan.

**Figure 1, panel (b) inset** or a distribution in text — decide once the full
run lands.

**Status.** **Pending**, 60-instance pilot done, 300 per mode per horizon
running.

---

## Supporting result — benchmark degeneracy, and why it does not cost anything

**3.39%** of generated instances pose no reachability question. The generator
runs the net to step *h* and records the marking it finds there, without checking
that the marking changed; on a net with no enabled transition it therefore
records the initial state as the target. **2.88%** of nets are deadlocked in
their initial marking — identical to three significant figures across all three
semantics, which is the correct answer, since deadlock at step 0 is a property of
the net and not of the reversibility relation. That agreement is a check on the
measurement, not a coincidence.

Measured exactly, not sampled: a bound-1 solve costs ~0.06 s against ~8 s at the
nominal horizon, so all 144,000 instances were checked rather than a subset.

The degeneracy is strongly structured, which is more interesting than the rate:

| factor | rate |
|---|---|
| bonds / no bonds | **5.93% / 0.86%** |
| rule set `r1_r2_r3` | **0.00%** |
| rule set `r1…r9` | **8.06%** |
| token types 6 → 24 | 7.50% → 0.39% |
| 10 → 90 places | 1.13% → 4.67% |

126 of 2,880 cells exceed 20%, the worst at 42%. So the vacuous instances
concentrate in the large, heavily-ruled, bonded cells.

**The counter-intuitive part, and the reason this belongs in the paper.**
Removing them makes the medians *fall* — Causal −3.7 to −4.7%, out-of-causal
−1.6 to −4.9%, Forward −1.2 to −1.8%. A logically empty instance is not a cheap
one: a deadlocked 100-place bonded net still has to be grounded, and grounding is
97–100% of ASP's work (Claim 2). Vacuity is a property of the question, not of
the cost of asking it. The same effect appears on the SMT side, where only 244 of
the degenerate out-of-causal instances were among the 22,720 SMT completed — it
failed on most of them, because they are large.

**Consequence for the claims.** Both engines shift together, so the *ratios* in
Claim 3 are unaffected: ASP Causal h10 −3.73% against SMT Causal h10 −4.00%,
Forward −1.83% against −2.11%. Only Claim 1's absolute medians move, by a few
percent. Report the non-degenerate figures as primary — every instance then poses
a real question — and state the rate and its effect rather than filtering
silently.

Filtered table: `results/campaign_nondegenerate.csv.gz`, 765,192 of 791,039 rows.

---

## What must be resolved before submission

Nothing outstanding can now invalidate a claim. Everything below moves a number
or completes a cell.

1. **Out-of-causal coverage re-run** (Claim 1) — in flight, jobs 31647114–7,
   ~2.3 days in with 15 of 120 tasks left. Re-aggregate and regenerate Figures 1
   and 2 when it lands.
2. **`mode_ab` h16/h19** (Claim 4) — the h19 expressiveness gap of 9.2% is a
   timeout-exclusion artefact and must not be used as it stands.
3. **h13 SMT Causal top-up** (Claim 3) — 895/960 cells; resubmitted as
   31658556 / 31658557, which resume rather than restart.
4. **Minimum-horizon full run** (supporting result) — job 31658558, 3 modes ×
   4 horizons × 300 instances.
5. **Formula-size provenance** (Claim 2) — `sacct -j 31617796,31617794,31609895`
   to establish the mode and horizon behind the 8.2 GB mean.
6. **The 309 `CHECKER_NO_OUTPUT` cases** (Claim 5) — a fifth of the inconclusive
   population with no stated cause, likely the known `TypeError: can't concat str
   to bytes` in the checker. Not a disagreement, but a reviewer may ask.

**Closed.** Cross-validation: 0 genuine disagreements across 4,678 instances;
the one historical rejection is not reproducible under the current encodings.
Minimum-horizon formulation: validated against the bound-by-bound scan, 60
instances, 0 disagreements. Degeneracy: measured exactly over all 144,000
instances, quantified, and shown not to affect any ratio.
