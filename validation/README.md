# Validation campaigns

Three campaigns that close the two reviewer objections the main benchmark cannot
answer on its own, plus the grounding measurement that explains *why* ASP wins.

No independently developed RPN reachability solver exists — bonds and named tokens
put reversing Petri nets outside plain P/T semantics, so tools like SMPT do not
apply. Both encodings are therefore ours, and the fairness of the comparison has to
be argued rather than delegated. That is what (1) and (2) are for.

| Script | Answers | Cost |
|---|---|---|
| `crossvalidate_encodings.py` | "How do we know both encodings are correct?" | low |
| `smt_config_matrix.py` | "How do we know the SMT baseline wasn't strawmanned?" | medium |
| `collect_grounding_stats.py` | "Why is ASP faster, and where will it break?" | high (full pass) |

All three shard over a SLURM array, resume cleanly after a requeue (finished rows are
skipped by key), and write per-task CSVs that a `--merge` step aggregates.

---

## 1. Cross-validation of the two encodings

Wraps the existing `running_experiments/check_action_path_agreement.py`, which already
performs the right check: get a witness path from each solver, then force each
solver's path into the other and confirm acceptance. This driver runs it at scale.

```bash
sbatch validation/crossvalidate_array.sbatch
# when the array is done
python validation/crossvalidate_encodings.py --merge results/crossval
```

Outputs `crossval_summary.csv` (agreement rate per mode and horizon) and, if anything
disagrees, `crossval_disagreements.csv`. A disagreement is an encoding bug, not
performance data — fix it before trusting any timing row for that cell.

Paper sentence this produces: *on N instances per mode, the two encodings agreed on
status in 100% of cases, and every witness path produced by one was accepted by the
other.*

`--exhaustive` compares full projected path **sets** rather than one witness each.
Only use it on small instances; the number of legal paths explodes.

## 2. SMT configuration matrix

Runs the same instances under several solvers and drive strategies:

| config | what varies |
|---|---|
| `z3_default` | baseline, matches the main runs |
| `z3_tuned` | `smt.arith.solver=2`, `smt.relevancy=0` |
| `cvc5_default` | independent solver, same `.smt2` |
| `logics` | `set-logic` rewritten (`QF_LIA`, `QF_UFLIA`, `QF_AUFLIA`) |
| `iterdeepen` | bound 1..H, fresh solver per bound, stop at first SAT |
| `incremental` | z3 Python API, push/pop across bounds, solver state reused |

```bash
export CVC5_BIN=/path/to/cvc5          # or drop cvc5_default from CONFIGS
source .venv-z3/bin/activate           # needed for the incremental config
sbatch validation/smt_config_array.sbatch
python validation/smt_config_matrix.py --merge results/smtconfig
```

`oneshot` is what the main campaign used. `incremental` matters most: "you should have
solved incrementally" is the predictable objection to any BMC-style comparison, and
this answers it with data. If ASP still leads across all configurations, the
strawman objection is closed.

## 3. ASP grounding statistics

The h10 decomposition shows ASP spends 96–100% of its time grounding and ~0.04 s
solving, in every mode. This campaign measures the ground program itself so the
claim becomes quantitative and the failure mode gets named: a grounding-bound solver
breaks on size, not on search.

Runs clingo with `--solve-limit=0`, so grounding happens and search does not. That is
still the dominant cost of the original runs — budget it like a second ASP campaign.

```bash
HORIZON=10 sbatch validation/grounding_array.sbatch    # one submission per horizon
python validation/collect_grounding_stats.py merge \
    --out results/grounding/h10 --output-root OUTPUT_compare_h10 --horizon 10 --dry-run
# check the matched/missing counts, then rerun without --dry-run
```

Adds four columns to every `*_performance_detailed.csv` under the ASP side of the
output root, plus `GroundStatus`:

- `GroundTime(s)` — wall time to ground, no search
- `GroundRules`, `GroundAtoms` — from `clingo --stats`, always populated
- `GroundBytes` — only when `--keep-ground DIR` is passed; the ground program text is
  large, so enable it on a subsample if you want size in bytes

Originals are backed up to `*.csv.bak` on first write, and the merge is idempotent.
Rows with no collected stats get `GroundStatus=NOT_COLLECTED` rather than blank, so a
partial pass is visible instead of silent.

---

## Notes

- `--per-cell N` samples N instances per (places, rules, bondtype, token_types) cell.
  `0` means every instance. Campaigns 1 and 2 default to small samples on purpose:
  they establish correctness and robustness, not performance distributions.
- Sharding is deterministic round-robin on the sorted instance list, so a requeued
  array task redoes exactly its own work.
- Instances are only enumerated when their reachability target exists, so these
  campaigns cannot reproduce the `MISSING_REACHABILITY` contamination that affected
  the h19 NonCausal run.
