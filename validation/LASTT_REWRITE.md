# lastT / lastP conformance to Definitions 21 & 22

Updated 2026-08-12 03:10. Source: Philippou & Psara, *Reversible computation in nets
with bonds*, JLAMP 124 (2022) 100718, Definitions 21 (`lastT`/`lastP`), 22 (out-of-causal
reversal), and `eff(t) = post(t) − pre(t)`.

```
lastT(C,H) = t,  if ∃t, post(t) ∩ C ≠ ∅, and ∀t′, post(t′) ∩ C ≠ ∅, max(H(t)) ≥ max(H(t′))
             ⊥,  otherwise
lastP(C,H) = x,  if t = lastT(C,H), {x} = { y ∈ t• | F(t,y) ∩ C ≠ ∅ }
                 or, if ⊥ = lastT(C,H), C ⊆ M₀(x)
             ⊥,  otherwise
```

Three consequences drive everything below: the post-set test is against the **whole
component**; `lastP` is always an **output** place of `lastT` or the **initial** place,
never an input place; and reversal destroys **exactly** `eff(t)`, so a bond that a
transition merely transports survives.

---

## SMT — conforming

`rpn_smt/PetriSMT_understanding.py`. Six changes:

1. `eff_bonds` instead of `post_bonds` at all nine reversal sites. `eff_bonds` was
   already computed and never used.
2. `oc_pair_class` admits a candidate whose post-set meets the component
   (`static_reachable(root)`), not one sharing an out-token with the reversing transition.
3. `posti` defined over `post(candidate) ∩ C`, same fix one level down.
4. New `claimed_unbonded` / `claimed_unbonded_to_target`. **Every** claimant branch
   previously required `broken_incident`, so in a bond-free net no claimant branch could
   fire and `stay_case` was the only true disjunct.
5. `reversing_wins` narrowed to `max(H′(t))` via `reversing_still_claims_expr`, given
   priority over `bottom_applies`, and routed to **stay** rather than `in_place`.
6. `winner_hosts_*` use `output_place_intersects_component_expr`: the winner need only
   have produced *some* component member, and the place is where that member went.

**Verified:** 59/59 confirmed against the reference semantics on h10 NonCausal
(28 bonds, 31 no_bonds), 0 target-unmet, 0 illegal.

**Cost:** encoding 5.77 → 17.02 MB (+195%) on `randomPN_24` at h10. ASP expresses the
same component-wide comparison in one propagation rule. This is a mechanism for the
performance gap, not merely a measurement of it.

**Interaction worth remembering:** change 5 was *masking* change 4. `in_place` frequently
coincides with the claimant's output place, so fixing `reversing_wins` alone looked like
a regression. Neither is correct without the other.

---

## RESOLVED 2026-08-12 04:20 — see "Final state" at the end of this file.

The `preBond` "false UNSAT" was not a defect in either encoding. It was a
**target-language mismatch**: `holds/3` means "at p AND free" in ASP (the frame axiom
omits bonded tokens) and "at p, bonded or not" in SMT (`hb ⇒ h`). Once bonds stopped
being destroyed on reversal, a target written as `holds(p,q,t)` became satisfiable in
SMT and not in ASP. Fixed by narrowing SMT's goal reading; both encodings now conform
and agree.

---

## ASP — history of the investigation

1. **APPLIED.** `reversalUsesToken` propagates across the connected component. The
   claimant search was seeded per token, so a transition that produced a sibling never
   entered the comparison. (The rule already existed, commented out, at line 30.)

2. **REVERTED — `preBond`.** `breakBond` tests `tparcb` alone and so destroys transported
   bonds; `eff(t) = post(t) − pre(t)` says they survive. Definitionally correct and it
   drove target-unmet 3 → 0, but it introduces **false UNSAT** on bonded instances:
   `randomPN_21`, `_44` become UNSAT while SMT produces a path the oracle certifies as
   legal *and* target-meeting.
   Cause, as far as diagnosed: with the bond surviving, the component must relocate as a
   unit, and the relocation rules do not cover "component whose bonds all survive".
   `add/3` is gated on `not stillConnected`, so it cannot fire; something else deletes the
   component and nothing re-adds it. Two hypotheses tested and rejected:
   - extending `relocTarget` to bonded components (retiring the `tokenInArc` destinations)
   - adding `initialPlace(P,Q) :- holdsbonds(P,Q,_,0)` for tokens that start bonded
     (a bonded token has no `holds/3` atom, so the ⊥ branch had no target — real gap,
     but not the cause here)
   Saved as `asp/nonCausalCycles.lp.prebond_false_unsat_0300`.

3. **REVERTED — bonded relocation via `relocTarget`.** Bundled with 2; same revert.

**Verified at the current (change 1 only) state:** 120 h10 NonCausal instances,
3 target-unmet, 0 illegal, `no_bonds` 0.00%. Turing confirmed 97/97 at this stage.
`randomPN_21`, `_44`, `_13` SAT; `_46` UNSAT and SMT agrees.

---

## Known asymmetry

SMT has `eff_bonds`; ASP does not have `preBond`. They will therefore disagree on any
reversal that transports a bond — SMT keeps it, ASP breaks it. Expect crossval
STATUS_MISMATCH on bonded instances until ASP change 2 lands. **SMT is the correct one
here.**

## Next

1. Find why a component whose bonds all survive is deleted rather than relocated in ASP.
   Instrument: force SMT's certified-legal path into ASP with `state_diff.py`; on
   `randomPN_21` it accepts 4 of 11 steps and at ts=4 has lost `a1`, `a7` and `a1–a7`
   entirely — they are at no place at all, so a `delBond` fires with no matching `addBond`.
2. Re-apply `preBond` + bonded relocation, verify with **both** instruments.
3. Only then regenerate NonCausal targets (ASP generates them, so ASP must be right
   first), back up the old ones, and re-run the NonCausal campaign.

## Instruments

- `verify_status.py` — replays each encoding's own witness against the semantics. Catches
  illegal paths and unmet targets. **Blind to false UNSAT.**
- `crossvalidate_encodings.py` — catches false UNSAT, because the other encoding produces
  a witness. This is how `randomPN_21` surfaced.
- `state_diff.py` — first marking divergence for ASP. `smt_blame.py` — unsat core for SMT.
- `rpn_reference.py` — the oracle. Neither encoding is evidence about the other.

---

# Final state (2026-08-12 04:20)

## ASP — conforming. `asp/nonCausalCycles.lp`, four changes

1. `reversalUsesToken` propagates across the connected component — Def 21 tests
   `post(t) ∩ C`, and the claimant search was seeded per token. (The rule existed,
   commented out, at line 30.)
2. `preBond`: `breakBond` excludes transported bonds, since `eff(t) = post(t) − pre(t)`.
3. Bonded components relocate via `relocTarget`; the `tokenInArc` destinations are
   retired — Def 21 allows only the claimant's output place or the initial place.
4. `initialPlace(P,Q) :- holdsbonds(P,Q,_,0).` and the symmetric rule. A token that
   starts life bonded has no `holds/3` atom, so the ⊥ branch previously had no target
   for it and the component was deleted with nowhere to go.

**Verified:** 120 h10 NonCausal instances — 94/94 confirmed, 0 target-unmet, 0 illegal,
both bond types.

## SMT — conforming. `rpn_smt/PetriSMT_understanding.py`, seven changes

1–6 as listed above (eff_bonds; component-wide `oc_pair_class`; component-wide `posti`;
`claimed_unbonded`; `reversing_wins` on `H′` routed to stay; `winner_hosts_*` via
`output_place_intersects_component_expr`), plus:

7. `assert_goals` reads a `holds(p,q,t)` goal as "q at p **and free**" —
   `h(p,q,ts) ∧ ¬∃partner. hb(p,q,partner,ts)` — matching the ASP frame axiom the
   targets were generated from.

**Verified:** 60/60 confirmed, 0 unmet, 0 illegal. Encoding +195% vs the start of the
session.

## Cross-encoding

22 instances checked for SAT/UNSAT agreement: **22 agree, 0 mismatch.** `randomPN_21`,
`_44`, `_46` are UNSAT in both — their targets say "free at p" for a token that under
Def 22 stays bonded, so they are contaminated targets, not disagreements.

## The `holds/3` ambiguity — worth a paragraph in the paper

`M : P → 2^(A∪B)` puts a bonded base in `M(x)` together with its bond, so "q is at p" and
"q is at p and free" are different predicates. ASP's frame axiom encodes the second and
calls it `holds`; SMT's `hb ⇒ h` encodes the first and also calls it `holds`. The targets
are generated from ASP's atom set, so the ASP reading is the intended one. This was
invisible for as long as reversal destroyed transported bonds, because a token was almost
never bonded at the moment a target was recorded.

## Next

1. Regenerate NonCausal targets (back up the old ones first — they are what the existing
   results were measured against).
2. Re-run the NonCausal campaign. ~14% of instances flip SAT→UNSAT.
3. Forward and Causal are untouched and their numbers stand.

---

# Addendum (04:55) — `present/3`, the target language

Narrowing SMT's `holds` goal made the two encodings agree, but the underlying problem
was that the target language was ambiguous. Fixed properly by introducing a predicate
that means what the paper means:

- **ASP** `asp/nonCausalCycles.lp`: `present(P,Q,TS) :- holds(P,Q,TS).` plus the two
  `holdsbonds/4` rules. A NEW predicate, deliberately — widening `holds/3` itself lets
  bonded tokens satisfy firing preconditions via `notenabled/2` and `del/3` (measured:
  7 illegal paths).
- **SMT**: `present` goals assert `h` (the wide reading, since `hb ⇒ h`). `holds` goals
  keep the narrow reading, so existing benchmark files stay valid.
- **Oracle** `rpn_reference.py`: `target_met` distinguishes the two — `present` is
  `q ∈ M(p)`, `holds` additionally requires q not be in a bond at p.
- **Generator** `ProduceReachabilities/extract_reachability_all_asp_multi.py`: writes
  `:- not present(...)` for tokens. `holdsbonds/4` targets are unchanged, so present +
  holdsbonds still determines whether a token is bonded — no information is lost.

Demonstrated on `randomPN_21`: with the `holds` target both encodings say UNSAT; with
the same state expressed via `present`, both say SAT and the oracle confirms the path is
legal and the target met.

Regression after adding `present/3`: ASP 94/94 confirmed, SMT clean on the sample.
