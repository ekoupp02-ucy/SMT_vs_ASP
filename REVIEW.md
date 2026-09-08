# Encodings for review

Two independent encodings of Reversing Petri Nets with bonds: one in ASP for
clingo, one in SMT-LIB for z3. They implement the same semantics from Philippou
and Psara, *JLAMP* 124 (2022) 100718, and are used to answer bounded reachability
questions over the same nets and the same targets.

This document says which files to read and which to ignore, because both
directories contain superseded versions.

---

## The six files that are live

| file | what it is |
|---|---|
| `asp/general_rules.lp` | shared declarations, included by all three encodings and by the SMT translator |
| `asp/forwardCycles_include.lp` | the forward transition rules, included by both reversible encodings |
| `asp/forwardCycles.lp` | forward execution only |
| `asp/causalCycles.lp` | forward plus causal reversal (`reversesC`) |
| `asp/nonCausalCycles.lp` | forward plus out-of-causal-order reversal (`reversesOC`) |
| `rpn_smt/PetriSMT_understanding.py` | the SMT encoder: reads the same `.lp` net and target, emits SMT-LIB |

**The inclusion structure matters for reading them.** The two reversible
encodings are the forward encoding plus reversal rules, not independent
rewrites:

```prolog
% causalCycles.lp and nonCausalCycles.lp both begin
#include "general_rules.lp".
#include "forwardCycles_include.lp".
```

So a difference in behaviour between forward and either reversible semantics
comes from the added rules alone. Everything the three have in common is in
those two included files, and nothing is duplicated between them.

Anything superseded has been moved to `attic/`, which is not used by the
experiments and is kept only so results produced before the current encodings
remain reproducible. It holds five diagnostic scratch `.lp` files and seven
earlier SMT encoders.

Verify which encoding produced a given result by md5 rather than by filename:

```
asp/nonCausalCycles.lp   5dc5f9adffbe62832e75294f6238c4a8
```

---

## Where the semantics actually lives

Forward execution and causal reversal are direct transcriptions of Definitions
3.1 to 3.4 and are short. **Out-of-causal reversal is where the difficulty is**,
and it is worth concentrating there.

### `asp/nonCausalCycles.lp`

The file is commented against the paper's definitions. The parts that carry the
semantics:

- **Bond breaking, ~lines 22 to 65.** Definition 21 tests
  `post(t) ∩ C`, where `C` is the whole connected component, not a single token.
  The comment at line 41 explains why, and line 59 gives the concrete case that
  distinguishes the two readings.

- **`lastT` and `lastP` over `H'`, ~lines 68 to 120.** Definition 7 evaluates
  `lastP` against the history with the *reversed occurrence* removed, not with
  the reversing *transition* removed. That distinction matters when a transition
  fired more than once; the comment at line 80 sets out the difference and line
  89 records the three instances where it changes the answer.

- **The `lastT = ⊥` branch, ~lines 128 to 160.** Definition 6's bottom case,
  deliberately restricted to tokens not currently inside a bond. The scope
  restriction is stated at line 136 with the reason.

- **Relocation, `componentRelocTarget`.** This is the rule most worth checking:

  ```prolog
  componentRelocTarget(P,Q,TS) :- relocTarget(P,Q,TS).
  componentRelocTarget(P,Q,TS) :- relocTarget(P,Qr,TS), stillConnected(_,Qr,Q,TS).
  ```

  `lastP(C,H) = { x ∈ lastT• | F(lastT,x) ∩ C ≠ ∅ }` is defined **per connected
  component**, not per token. A token joined to a relocating token by a surviving
  bond must move with it.

### `rpn_smt/PetriSMT_understanding.py`

Same semantics, different formalism. The corresponding places:

- `build_index()` at line 143, the state variables and frame conditions
- line 413, Definition 21 and the component intersection
- line 472, the `lastT = ⊥` branch
- `_group_component_roots()` at line 554, which ties the `lastP` of roots in one
  component together, the SMT counterpart of `componentRelocTarget`

---

## How to run a single instance

Each net is a `.lp` file; its reachability target is a sibling file naming the
state to reach and fixing the horizon.

```bash
# ASP
clingo --models=1 -c avoid_immediate_reverse=0 \
    benchmarks/places_to_stop/30/r1_r2_r3/bonds/token_types_4/randomPN_0.lp \
    asp/nonCausalCycles.lp \
    benchmarks/places_to_stop/30/r1_r2_r3/bonds/token_types_4/reachability_nonCausal_randomPN_0.lp

# SMT: translate, then solve
python3 rpn_smt/PetriSMT_understanding.py \
    <net.lp> <reachability.lp> asp/general_rules.lp --mode noncausal > /tmp/f.smt2
z3 -st /tmp/f.smt2
```

`avoid_immediate_reverse=0` relaxes a constraint that forbids reversing a
transition immediately after firing it. The SMT encoding does not implement that
restriction, so it is switched off whenever the two are compared, ensuring both
admit the same set of executions.

The target file fixes the horizon in three places, which must agree:

```prolog
time(0..10).  history(0..11).  :- not holds(p0,a1,11).
```

---

## How the encodings were checked

Two independent methods, both by proof rather than by inspecting samples.

**Token uniqueness.** For each net, the solver is asked whether *any* run
reaching the target can place one token in two places at once, by adding

```prolog
dup(Q,TS) :- holds(P1,Q,TS), holds(P2,Q,TS), P1 < P2.
anydup :- dup(_,_).
:- not anydup.
```

and solving to exhaustion. UNSAT proves the invariant for that instance. Result:
1,893 of 2,000 proved, 107 inconclusive on budget, **0 violations**.

Worth noting on method: sampling models found 24 of the 52 cases that proving
found, so sampling missed more than half.

**Cross-validation between the encodings.** Each encoding's witness path is
forced into the other and re-solved. Agreement means both accept the same run.
Result over 4,678 instances: 3,134 agree, 1,544 inconclusive, **0
disagreements**. The inconclusive cases are reported by cause rather than folded
into a percentage: 1,231 are z3 exceeding its time budget while clingo answered,
309 produced no checker output, 4 are the forced-path check itself timing out.
None is a contradiction; in each, the two encodings were never actually compared.

Scripts: `validation/check_token_uniqueness.py`, `validation/crossvalidate_encodings.py`,
`validation/crossval_report.py`, `validation/recheck_instance.py`.

---

## Files worth a look beyond the encodings

| file | why |
|---|---|
| `running_experiments/run_experiments_horizon_11.py` | the campaign runner: how each instance is invoked, timed and recorded |
| `ProduceReachabilities/extract_reachability_all.py` | how reachability targets are generated |
| `PAPER_CLAIMS.md` | each claim, its evidence, its figure, and what is still open |
