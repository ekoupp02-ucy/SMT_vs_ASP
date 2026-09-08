# Experiment plan — 2026-08-17

Written against the queue and CSV state at `Mon 17 Aug 13:10 EEST`.

---

## 0. The one fact that decides everything

Both SMT fixes live inside `assert_noncausal_last_place_definitions`, which returns
early for other semantics, and the ASP fix touched only `nonCausalCycles.lp`.
Verified by byte-comparing the emitted encodings:

```
SMT forward : IDENTICAL  (2,162,729 bytes)
SMT causal  : IDENTICAL  (32,317,156 bytes)
```

**The blast radius is NonCausal only.** Forward and Causal results — ASP and SMT,
every horizon — are unaffected and do not need re-running.

| cell | rows | verdict |
|------|------|---------|
| h10 ASP Forward | 48,000 | **KEEP** |
| h10 SMT Forward | 48,000 | **KEEP** |
| h10 ASP Causal | 48,000 | **KEEP** |
| h10 SMT Causal | 47,950 | **KEEP** (let the fill job finish the last 50) |
| h13/h16/h19 ASP Forward | 48,000 each | **KEEP** |
| h13/h16/h19 ASP Causal | 44,274 / 40,602 / 37,669 | **KEEP** |
| h10 ASP NonCausal | 46,513 | **DISCARD** |
| h10 SMT NonCausal | 4,720 | **DISCARD** |
| h13/h16/h19 ASP NonCausal | 36,878 / 22,057 / 10,442 | **DISCARD** |

Roughly 360,000 rows survive. Only NonCausal is re-run.

---

## 1. Kill now

Everything below is producing rows that will be discarded, or targets for nets
that cannot sustain the horizon.

```bash
# NonCausal target generation - the encoding that produced these has changed
scancel 31384451          # reach-h10-nonCausal
scancel 31384453          # reach-h13-nonCausal
scancel 31384455          # reach-h16-nonCausal
scancel 31384553          # reach-h19-nonCausal

# higher-horizon target generation - unscoped, attempting nets that cannot
# sustain the horizon at all (see section 3)
scancel 31384452          # reach-h13-causal
scancel 31384454          # reach-h16-causal
scancel 31384456          # reach-h19-causal

# SMT NonCausal fill - running the PRE-fix encoding, every row invalid
scancel 31384628          # h10-smt-nc-fill
```

**Keep running:**

```
31384623   h10-smt-causal-fill   # causal SMT is byte-identical; 50 rows left
```

---

## 2. Sync and freeze

Nothing else starts until this is done, or you will be re-running a fourth time.

```bash
# from the Mac
cd ~/Desktop/PHD/CURRENT/CODE/SMT_vs_ASP
rsync -av asp/nonCausalCycles.lp rpn_smt/PetriSMT_understanding.py \
          validation/ \
    ekoupp02@turing1.ucy.ac.cy:/home/ekoupp02/PhD/SMT_vs_ASP/

# on Turing
cd ~/PhD/SMT_vs_ASP
git add -A && git commit -m "post-break component fixes: SMT lastP claimants, ASP claim spreading"
git rev-parse --short HEAD          # record this; it goes in the CSVs
clingo --version | head -1
z3 --version
```

Delete the scratch file `asp/_causal_patched_tmp.lp` — an inert experiment copy,
not referenced by anything.

Also fix the 25 stray `_h10_`-suffixed reachability files the status script warns
about; h10 expects `reachability_<mode>_randomPN_N.lp` with no horizon tag.

---

## 3. Horizon population census — run this FIRST, it unblocks everything

This is why h19 is crawling. Sampled at 10–30 places, asking only "can this net
sustain 19 actions with no idle step":

| rules | sustains 19 |
|-------|-------------|
| `r1_r2_r3` | **0/7** |
| `r1_r2_r3_r4_r5` | **0/7** |
| `r1_r2_r3_r4_r5_r6` | 6/8 |
| `r1_r2_r3_r4_r5_r6_r7_r8_r9` | 7/8 |

The generator is not slow on the low-rule nets — it is being asked for a trace
that does not exist, and burns a node until it times out. That is the bulk of the
14,807 missing h19 NonCausal targets.

Note the cut is between **r1–r5 and r1–r6**, not at r1–r9. Selecting only r1–r9
would discard r1–r6, which mostly works.

Do not select on rules, though — select on the measured property:

```bash
sbatch validation/horizon_population_array.sbatch
# when the array finishes:
python validation/horizon_population.py merge --out results/horizon_pop
```

One forward-encoding SAT check per (net, horizon), descending with early exit, so
most nets cost one or two calls. Output: `population_h19.txt`, `_h16`, `_h13`,
`_h10`.

---

## 4. The two experiments

They have different populations on purpose. Keep the tables separate and state
which population each uses.

### Experiment 1 — SMT vs ASP

- **Horizon:** h10 only
- **Population:** the FULL grid, all characteristics
- **Question:** which encoding is faster across the space
- Forward and Causal are already done. Only NonCausal is re-run.

### Experiment 2 — effect of horizon

- **Horizons:** h10, h13, h16, h19
- **Population:** `population_h19.txt`, held CONSTANT at every horizon
- **Question:** how does cost scale with horizon
- ASP only (SMT NonCausal does not reach these sizes — see section 6)

Holding the population constant is what makes "vary only the horizon" true. A
net that appears at h10 but not at h19 turns a horizon effect into a population
effect.

**This costs no extra h10 work:** `population_h19.txt` is a subset of the full
h10 grid, so Experiment 2's h10 row comes from filtering Experiment 1's results.

**Never** compare full-grid h10 against filtered h19.

---

## 5. Target hygiene, before any solving

NonCausal targets were generated by the defective ASP encoding, so some assert
states that are unreachable under the corrected semantics. Both corrected
encodings will report UNSAT on those forever.

Causal and Forward targets are unaffected — those encodings did not change.

```bash
python validation/find_stale_targets.py --horizon 10 \
    --old asp/nonCausalCycles.lp.before_postbreak_claims_20260816_1523 \
    --out results/stale_targets_h10.txt
```

Incidence measured on 140 instances: 0 verdict changes, but three known cases do
flip, so it is low — under a few percent — not zero. The script separates
`CONTAMINATED_BY_CLAIM_DEFECT` (regenerate) from `UNREACHABLE_BEFORE_AND_AFTER`
(the older step-by-step generator bug).

Quarantine the flagged targets, then regenerate only those plus the genuinely
missing ones. **Do not regenerate all 48,000** — targets are inputs, not
measurements, and the good ones are still good.

---

## 6. Restart order

1. `horizon_population` census → populations (section 3)
2. `find_stale_targets` on h10 NonCausal → quarantine flagged (section 5)
3. Regenerate h10 NonCausal targets: flagged + the 1,472 missing
4. Regenerate h13/h16/h19 targets **restricted to `population_h19.txt`**, all
   modes — this is where the backlog collapses
5. Re-run **ASP NonCausal** h10 (full grid) — grounding averages 7.6 s/instance,
   so ~100 CPU-hours, under 2 h on a 64-task array
6. Re-run **ASP NonCausal** h13/h16/h19 on `population_h19.txt`
7. Re-run **SMT NonCausal** h10 — see the caveat below
8. Grounding census (`collect_grounding_stats.py`) — independent of targets, can
   run any time after section 2

### SMT NonCausal h10 will not complete on the full grid

At 10 places the NonCausal SMT files are 30–170 MB; the translator's own comment
says it exhausts a 16 GB job on larger instances before z3 is ever invoked. Your
grid goes to 100 places.

Run it on the 10-per-cell subset with a hard wall-clock timeout **and** a memory
cap, recording `TIMEOUT` and `MEMOUT` as outcomes distinct from `FAILED`. Then
report **coverage as a function of net size** — that curve is the finding for
this cell. Do the paired timing comparison only where both solvers completed, and
report the non-completion rate separately rather than folding it in.

---

## 7. Add provenance to the CSVs

"Stale rows" only became a category because nothing in the data recorded which
encoding produced it, which is why 35 rows had to be adjudicated by hand.

Add to every result row: encoding git SHA, clingo version, z3 version. Then a
mixed-encoding CSV is a `WHERE` clause instead of a forensic exercise.
