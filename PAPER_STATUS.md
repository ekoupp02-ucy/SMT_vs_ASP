# Paper status — 4 September 2026

What the data establishes, what is still open, and what we can claim.

Numbers marked **[verified]** were read directly from the cluster during the
2026-08-30 to 2026-09-04 work and are trustworthy. Numbers marked
**[needs re-derivation]** were computed before the encoding fixes and no longer
describe the encodings we would ship. Numbers marked **[in flight]** are from
jobs still running.

---

## 1. What the data tells us

### 1.1 Both encodings were wrong, in opposite directions, and both are now fixed

Five defects were found in the out-of-causal encodings between 30 August and
1 September. Each was found from a concrete witness and each fix was verified
against that witness.

**ASP — three defects, all the same underlying mistake.** Relocation after a
reversal was computed per token, while Definition 21 defines it per component.
Three separate rules could each place a token, and nothing made them mutually
exclusive, so a component could be placed in two places at once. ASP then
accepted runs the reference semantics rejects.

- the orphan `addBond` rule was not exclusive with the `relocTarget` bottom branch
- `relocTarget` is keyed on the root, so a chain `a10–a12–a19` had a target for
  `a10` only and the other two leaked elsewhere
- the orphan free-token `add` rule had the same non-exclusivity, missed on the
  first pass because the first fix only touched the bonded rules

**SMT — two defects, opposite symptom.**

- `claimed_bonded`: a claimed, still-bonded component matched no branch and never
  moved. SMT accepted illegal runs. **[verified]** by two pinned counterexamples
  on `randomPN_19`.
- `orphan_home` was missing the `lastK != 0` guard that its sibling
  `orphan_bond_out` already carried, so a token freed by its own reversal and
  claimed by nobody could never return to its initial place. SMT *rejected legal
  runs*. **[verified]** on `randomPN_8`, which both the current and the
  pre-30-August encoder refused and the oracle accepts.

The symmetry is worth stating in the paper: ASP was unsound (accepted illegal
runs), SMT was incomplete (rejected legal ones), and both came from the same
conceptual error — treating relocation as a per-token operation.

### 1.2 The ASP fix is complete and costs nothing

**[verified from `pulled/results/uniqsweep/`]** Token uniqueness — no token may
occupy two places at one instant — asked as "does a violating run *exist*",
not "did this model happen to violate":

| method | encoding | attempted | conclusive | affected |
|---|---|---|---|---|
| prove  | before | 2,000 | 1,881 | **52 (2.76%)** |
| prove  | after  | 2,000 | 1,893 | **0** |
| sample | before | 2,000 | 1,984 | 24 (1.21%) |
| sample | after (two-guard, superseded) | 2,000 | 1,982 | 1 |

On the seven instances known to be affected, 6/7 → 0/7.

The rate is size-dependent, and not in the direction one might guess:

| places | affected | conclusive | rate |
|---|---|---|---|
| 10 | 16 | 190 | 8.4% |
| 20 | 8 | 189 | 4.2% |
| 30 | 5 | 194 | 2.6% |
| 40 | 9 | 206 | 4.4% |
| 50 | 7 | 194 | 3.6% |
| 60 | 1 | 196 | 0.5% |
| 70 | 2 | 169 | 1.2% |
| 80 | 2 | 182 | 1.1% |
| 90 | 2 | 175 | 1.1% |
| 100 | 0 | 186 | 0.0% |

Small nets are the most affected. Caveat for the write-up: 102 of the 2,000
timed out, concentrated in the larger sizes, and for a large net proving *no*
violation exists is the harder direction — so the large-net rates rest on fewer
and easier instances than the small-net ones.

**[verified]** Timings are unchanged: median ratio fixed/old **0.9966** across
1,956 paired instances (1,672 with old ≥ 1 s), quartiles 0.948 / 0.997 / 1.051,
median 9.57 s → 9.43 s. 280 instances more than 10% slower, 294 more than 10%
faster — symmetric, i.e. run-to-run noise. The ASP campaign timings therefore
stand as collected.

**The methodology point, concretely.** Sampling one model per instance found 24
affected; proving found 52 — sampling missed more than half. Worse, sampling
passed the two-guard candidate as clean at 1/2,000 when proving showed it still
admitted violations on 3 of the 7 known-bad instances, which is how the third
defect was found. Had we trusted the sweep, an incomplete fix would have shipped.

### 1.3 Cross-validation now shows zero genuine disagreements

**[in flight]** `results/crossval_v3`, out-of-causal at horizon 10, on both
corrected encodings:

| outcome | count |
|---|---|
| `AGREE_WITNESS_PATHS` | 2,242 |
| `STATUS_MISMATCH` (all `ASP=SAT / SMT=TIMEOUT`) | 1,052 |
| `CHECKER_NO_OUTPUT` (out of memory at 16 GB) | 308 |
| **genuine disagreements** | **0** |

Every non-agreement has a named cause. Nothing is unexplained. The comparison
run before the fixes (`crossval_hprime`, n = 4,306) showed 496 status mismatches
and 48 path rejections; we now know those were measuring the two defects above,
not a real semantic difference.

### 1.4 The ASP campaign is complete

**[verified]** All four horizons × three modes, 48,000 rows each. Out-of-causal
failure counts rise with horizon as expected: 172 (h10), 2,107 (h13), 4,848
(h16), 6,975 (h19). Broken reachability targets at h16 (267) and h19 (171) were
purged, regenerated and re-run; both cells now show zero UNSAT.

---

## 2. What is still open

### 2.1 The SMT campaign is largely missing — this is the main gap

| cell | state |
|---|---|
| h10 SMT Forward, Causal | complete |
| h13 SMT Forward | complete |
| h13 SMT Causal | 89.5% **[in flight]** |
| h10 SMT NonCausal | 57%, spanning three encoder versions |
| h13 SMT NonCausal | not started |
| h16 SMT (all three) | not started |
| h19 SMT (all three) | not started |

As it stands we can compare ASP against SMT properly at h10 forward and h10
causal only. The out-of-causal comparison — the paper's subject — rests on the
least complete cell, and the horizon dimension is absent for SMT above h13.

### 2.2 Do the existing SMT rows transfer across the fixes?

**[in flight]** A paired A/B of the current encoder against the 30 August backup
over 400 instances is running (job 31647071). Two outcomes:

- median ratio ≈ 1.0 and no status changes → existing SMT rows are comparable,
  and the missing cells only need *finishing*
- any `UNSAT → SAT` → the old encoder was wrongly rejecting reachable targets,
  h10 SMT NonCausal must be re-collected from zero, and the schedule changes

This is the single number that decides how much compute the rest of the paper
needs. Nothing else should be planned until it lands.

### 2.3 Analyses computed before the fixes

Everything in this group used at least one defective encoding and must be
re-derived from post-fix data before it can be published. **[needs
re-derivation]**

- the H′ comparison and the claim that the PNSE26 out-of-causal result reverses
  (previously 2.84 / 2.74 / 2.92 → 1.00 / 1.00 / 1.03 paired)
- the bonds mechanism (bonded 1.23–1.42× and slower in 64–73% of instances;
  unbonded 0.81–0.91× and slower in 28–39%)
- the construction-share split (ASP 97–100% grounding; SMT 41–48% construction)
- runtime-versus-construction-size correlations (ASP ρ 0.917–0.959; SMT
  ρ 0.94–0.997)
- SMT formula sizes (14.6 MB / 113.6 MB / 466.4 MB median by mode; max 6.19 GB)

Some of these will be unchanged — the ASP timing A/B suggests the ASP-side
numbers will barely move — but each needs re-running rather than assuming.

### 2.4 Coverage bias, which must be stated honestly

Cross-validation agreement is demonstrated on the instances where *both*
encodings finish, and that population skews small: 1,052 of the non-agreements
are SMT timeouts at 300 s, concentrated in the larger bonded nets. A further ~50
out-of-causal instances fail at SMT formula emission and can never be conclusive
at any timeout. The honest form is "zero disagreements across N conclusive
instances, M inconclusive, with the size distribution of M reported" — never a
blended percentage.

### 2.5 Housekeeping

- commit `dfa10c93` still claims "zero genuine disagreements"; wrong when written
  and differently wrong now
- `PAPER_BRIEF.md` is stale
- Philippou has not been told about the PNSE26 correction
- three occurrences of `TypeError: can't concat str to bytes` in the checker

---

## 3. Claims the paper can make

**C1 — Two independent encodings of Reversing Petri Nets, cross-validated.**
Zero genuine disagreements across N conclusive instances; every non-agreement
attributable to a stated resource limit. *(Strength: strong. Needs the current
run to finish.)*

**C2 — Verification methodology that finds real defects.** Five defects in
encodings that had already been through cross-validation, found by asking
solvers whether a violating run *exists* rather than sampling models, and by
taking unsat cores when a legal run was rejected. The sampling-versus-proving
distinction is concrete: sampling reported 1.2% affected and passed a fix that
proving showed was incomplete. *(Strength: strong, and this may be the most
transferable contribution.)*

**C3 — Correctness costs nothing.** ASP timings unchanged at 0.997 median across
1,956 paired instances. *(Strength: strong for ASP; SMT pending §2.2.)*

**C4 — ASP versus SMT on bounded reachability.** *(Strength: incomplete — see
§2.1. Currently supportable at h10 forward and causal only.)*

**C5 — The out-of-causal result corrects PNSE26.** *(Strength: pending
re-derivation, §2.3.)*

**C6 — Solver-configuration sensitivity.** clasp `frumpy`/`jumpy`/`trendy` and
z3/cvc5/iterative-deepening matrices already collected. *(Strength: usable;
verdict agreement across configurations already reported OK.)*

---

## 4. Figures and tables

| # | Content | Data source | Status |
|---|---|---|---|
| T1 | Defects found, symptom, witness instance, fix | this document | ready |
| T2 | Token uniqueness before/after, prove vs sample | `results/uniqsweep/` | ready |
| T3 | Cross-validation outcomes by mode/horizon | `results/crossval_v3/` | in flight |
| F1 | ASP timing A/B scatter, fixed vs old | `results/uniqsweep/*.csv` | ready |
| F2 | SMT timing A/B scatter | `results/smt_ab/` | in flight |
| F3 | ASP vs SMT runtime by horizon, per mode | campaign CSVs | blocked on §2.1 |
| F4 | Runtime vs construction size, both engines | grounding census + SMT sizes | needs re-derivation |
| F5 | Bonded vs unbonded paired ratios | campaign CSVs | needs re-derivation |
| T4 | Coverage: conclusive / timeout / emission-failure by size | `results/crossval_v3/` | in flight |
| T5 | Solver-configuration matrix | `results/smtconfig/` | ready |

---

## 5. Data pulled and verified

`pulled/` now holds 166 files from the cluster. Everything in §1.2 above has been
recomputed from those files rather than from terminal scrollback, and the figures
in this document are now the file values. Two corrections came out of that:

- the affected rate is **2.76% of conclusive instances**, not 2.6% of attempted —
  102 timeouts and 17 errors belong in the denominator discussion, not silently
  in it
- the "after" sample sweep (1 violation in 2,000) was the **two-guard candidate**,
  not the final encoding; the final encoding's result is the prove sweep at 0

Still to pull once the in-flight jobs finish:

```
results/crossval_v3/crossval_shard_*.csv     cross-validation (T3, T4)
results/smt_ab/part_*.csv                    SMT timing A/B (F2, and §2.2)
```

## 6. Original pull list (kept for reference)

To draft text and build T1–T2, F1, T5 now, without waiting:

```
results/uniqsweep/asp_*.csv                  ASP timing + uniqueness, before
results/uniqsweep/asp_orphanfix_*.csv        ASP timing + uniqueness, after
results/uniqsweep/prove_asp_*.csv            prove-mode, before
results/uniqsweep/prove_asp_orphanfix_*.csv  prove-mode, after
results/prove_known_asp.csv                  known-bad set, before
results/prove_known2.csv                     known-bad set, after
results/smtreg/tests_illegal.csv             SMT soundness witnesses
results/smtreg/tests_legal.csv               SMT completeness witness
results/fullcore_pm8.txt                     unsat core for the randomPN_8 defect
```

Once the in-flight jobs finish, also:

```
results/crossval_v3/crossval_shard_*.csv     cross-validation (T3, T4)
results/smt_ab/part_*.csv                    SMT timing A/B (F2, and §2.2)
```

These are all small CSVs and text. The campaign `OUTPUT_compare_h*` trees are
far larger and only needed once §2.1 is resolved — no point pulling them while
the SMT cells are incomplete.
