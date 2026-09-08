# Bounded reachability for Reversing Petri Nets: ASP and SMT

Two independent encodings of Reversing Petri Nets with bonds, and the experiments
that compare them on bounded reachability.

The semantics is that of Philippou and Psara, *Reversible Computation in Petri
Nets*, JLAMP 124 (2022) 100718: forward execution, causal reversal, and
out-of-causal-order reversal. Each is encoded twice, once in ASP for clingo and
once in SMT-LIB for z3, and both are run on the same nets, the same reachability
targets and the same horizons.

**Reviewing the encodings: start with [`REVIEW.md`](REVIEW.md).** It names the six
files that are live, says what to ignore and why, points at where each definition
from the paper is implemented, and shows how to run a single instance by hand.

**What the experiments claim: [`PAPER_CLAIMS.md`](PAPER_CLAIMS.md).** Each claim,
the evidence behind it, the figure that carries it, and what is still open.

## Layout

| path | what it holds |
|---|---|
| `asp/` | the three ASP encodings and their shared includes |
| `rpn_smt/` | the SMT encoder |
| `RandomPetriNetsGenerator/` | generates the benchmark nets |
| `ProduceReachabilities/` | generates a reachability target per net |
| `running_experiments/` | the campaign runner and its SLURM wrappers |
| `validation/` | correctness checks and analysis, described below |
| `scripts/`, `slurm/` | figure generation and job scripts |
| `attic/` | superseded encodings, kept only for reproducing older results |

Benchmarks and results are not in the repository: `benchmarks/` alone is 2 GB and
both are reproducible from the generator and the runners. The measured CSVs ship
as a paper artifact instead.

## How the encodings are checked

Two independent methods, both by proof rather than by inspecting samples.

**Token uniqueness** asks the solver whether *any* run reaching the target can
place one token in two places at once. UNSAT proves the invariant for that
instance. Over 2,000 instances: 1,893 proved, 107 inconclusive on budget, zero
violations. Sampling models, by comparison, found 24 of the 52 cases proving
found.

**Cross-validation** forces each encoding's witness path into the other and
re-solves. Over 4,678 instances: 3,134 agree, 1,544 inconclusive, zero
disagreements. The inconclusive cases are reported by cause rather than folded
into a percentage, because a solver timeout is not a disagreement: in those the
two encodings were never actually compared.

Entry points: `validation/check_token_uniqueness.py`,
`validation/crossvalidate_encodings.py`, `validation/crossval_report.py`,
`validation/recheck_instance.py`.

## Reproducing a single instance

```bash
# ASP
clingo --models=1 -c avoid_immediate_reverse=0 \
    <net.lp> asp/nonCausalCycles.lp <reachability.lp>

# SMT
python3 rpn_smt/PetriSMT_understanding.py \
    <net.lp> <reachability.lp> asp/general_rules.lp --mode noncausal > f.smt2
z3 -st f.smt2
```

`avoid_immediate_reverse=0` relaxes a constraint the SMT encoding does not
implement, so that both admit the same set of executions when compared.

## Acknowledgement

Computational resources were provided by the High Performance Computing facility
of the University of Cyprus (UCY HPC).
