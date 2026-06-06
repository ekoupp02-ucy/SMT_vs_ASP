# How the SMT BMC Encoder Works

This document explains the SMT encoder in `src/core/bmc_encoder.py` from
first principles. The goal is to make it understandable when you return
to the code after time away.

## What problem are we solving?

Given:
- a Petri net `N` with initial marking `M0`
- a target marking `M*`
- a horizon `k` (a bound on the number of firing steps)

Question: *Is there a firing sequence of length at most `k` that leads
from `M0` to `M*`?*

This is **bounded reachability**. "Bounded" because we only look up to
`k` steps. If the answer is no for some `k`, the target might still be
reachable in `k+1` or more steps. If the answer is yes, we get a
concrete witness (the firing sequence).

## Why SMT?

SMT (Satisfiability Modulo Theories) solvers like Z3 take a logical
formula with arithmetic, booleans, and other theories, and decide
whether the formula is satisfiable. If yes, they produce a model — an
assignment to all variables that makes the formula true.

We encode bounded reachability as: *find values for marking variables
and firing variables at each step, such that all PN rules hold and the
final marking matches `M*`*. If the formula is SAT, the model gives us
the firing sequence.

## The encoding, piece by piece

### Variables

For each place `p` and each time step `t ∈ {0, 1, ..., k}`:
- `m[p, t]`: integer variable, tokens at `p` at step `t`

For each transition `tr` and each time step `t ∈ {0, 1, ..., k-1}`:
- `fire[tr, t]`: boolean variable, true if `tr` fires between step `t`
  and step `t+1`

Note the asymmetry: `k+1` marking snapshots but only `k` firing slots.
Each firing connects two consecutive markings.

### Constraints

**1. Initial marking.** For each place `p`:
m[p, 0] == M0(p)

**2. At most one transition fires per step (interleaving).** For each
step `t`:
sum of fire[tr, t] over all transitions tr  ≤  1
Encoded as `PbLe` (Pseudo-Boolean Less-or-Equal) in Z3.

**3. Enabledness.** If a transition fires, each input place has enough
tokens. For each transition `tr`, each input place `p` with arc weight
`w`, each step `t`:
fire[tr, t]  →  m[p, t] ≥ w

**4. Token flow (the heart of the encoding).** For each place `p` and
each step `t`:
m[p, t+1] = m[p, t] - consumed + produced
where `consumed` and `produced` are sums over all transitions that
touch `p`, using `If(fire[tr, t], weight, 0)` to count only firing
transitions.

**5. Non-negativity.** For each place `p` and each step `t ≥ 1`:
m[p, t] ≥ 0
Redundant given enabledness, but a safety net against bugs.

### Adding a reachability query

The encoder by itself just describes the dynamics. To ask a question,
add a target constraint outside the encoder:
```python
solver.add(m[(p_target, k)] == target_count)
```
Now ask the solver: SAT or UNSAT?

## Where does "grounding" happen?

In **ASP**, you write rules with variables (e.g. `holds(P, Q, TS+1)`)
and the solver (clingo) grounds them — instantiates the variables over
their domains automatically.

In **SMT**, there is no automatic grounding. Z3 takes concrete
constraints over concrete variables. The Python code in `encode_bmc`
**is** the grounder: the nested loops over places, transitions, and
time steps emit one constraint per combination.

This is a key difference between the two approaches. When measuring
performance:
- clingo time = grounding + solving (both inside clingo)
- Z3 time = solving only (grounding happens in Python beforehand,
  practically free)

## Interleaving vs maximal-step semantics

The encoder uses **interleaving** semantics: at most one transition
fires per step. This matches:
- the SMT-friendly choice for direct comparison with ASP variant a5'/a6'
- the active clingo pipeline used in this project

It does **not** match:
- the maximal-step semantics in the PNSE 2026 paper (multiple
  transitions can fire in one step, subject to overconsumption rules)

To change to maximal-step semantics, remove the `PbLe(..., 1)`
constraint and add an overconsumption constraint instead.

## Limitations of this encoder

- **Ordinary PNs only.** No typed tokens, no bonds, no colours.
- **No reversibility.** Forward execution only.
- **No structural reductions.** Real SMT tools like SMPT apply
  polyhedral reductions before encoding; we do not. This means our
  encoder is a "naive" baseline — useful for understanding the raw
  SMT/ASP comparison, but not state-of-the-art SMT engineering.

## How this becomes a CPN encoder (future work)

Two paths:
1. **Unfolding**: convert CPN to an exponentially larger ordinary PN
   (one place per (place, colour) pair), then use this encoder. This
   is what SMPT does via the external `mcc` unfolder tool.
2. **Native**: extend variables to carry colour information (e.g.,
   `m[p, c, t]` for tokens of colour `c` at place `p` at step `t`).
   Whether this is feasible — and how it compares to unfolding — is
   an open research question for Phase 3.

## See also

- `src/core/bmc_encoder.py` — the actual code
- `asp/ordinary_pn.lp` — the corresponding ASP encoder
- `tests/run_cross_validation.py` — proof both encoders agree