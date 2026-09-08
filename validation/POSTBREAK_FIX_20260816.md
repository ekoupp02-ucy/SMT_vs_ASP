# SMT post-break component fix — 2026-08-16

## What was wrong

`assert_noncausal_last_place_definitions` resolved the claimant of a component
using the bond set at time `ts` — *including the bond the reversal itself
destroys*. Definition 22 applies `eff(t)` first and only then resolves
`lastT`/`lastP`, so a token the reversal **detaches** must not inherit its former
bond partner's claimant.

### Worked example: `10/r1..r9/bonds/token_types_2/randomPN_19`

Two tokens. Path `t3, t7, t4, t6` then `reversesOC(t4)`.
At that point `a0` and `a1` sit bonded at `p2`; reversing `t4` breaks `a0-a1`.

Correct (ASP, and the reference semantics):

| token | claimant | destination |
|-------|----------|-------------|
| `a0`  | `t6` (history 4, `post(t6) = {a0}`) | `p2` |
| `a1`  | `t7` (history 2, `post(t7) = {a1}`) | `p5` |

What SMT did, read out of the model with the prefix forced:

```
live_t6_4_4         = true      t6 is the max-history transition
lastK_t4_p2_a1_4    = 4         a1 given t6's history, via the dying bond
lastP_t4_p2_a0_p2_4 = true      a0 relocates correctly
lastP_t4_p2_a1_*_4  = (nothing) a1 has NO relocation target
```

`a1` walked `hb_p2_a0_a1_4` to reach `t6`, but `post(t6) = {a0}`, so `t6`'s output
place hosts nothing of `a1`'s post-break component. No `lastP` could be asserted,
`a1` was lost, conservation failed, and the reversal was rejected outright —
**SMT reported UNSAT on an instance whose ASP witness the oracle accepts.**

## The change

One site, `rpn_smt/PetriSMT_understanding.py`, in the `oc_post_intersects_set`
loop:

```python
excluded = tuple(sorted(rpn.eff_bonds[reverse_t]))
...
connected_expr(rpn, source_place, q_post, root, ts, excluded)
```

`eff_bonds[t] = post_bonds[t] - pre_bonds[t]` is exactly the set the reversal
removes. It was already the exclusion used at the nine `lastP` relocation sites;
this site never got it.

Backup: `PetriSMT_understanding.py.before_postbreak_20260816_1417`

## Verification

| check | result |
|-------|--------|
| `randomPN_19` (was UNSAT) | **sat**, `a1` at `p5` |
| `randomPN_41` (was UNSAT) | **sat** |
| SMT witness replayed through `rpn_reference` | ACCEPTED, target MET |
| 13 other previously-adjudicated instances | unchanged (4 sat, 9 unsat as before) |
| fresh crossval, 28 bonded NonCausal h10 | 15 AGREE_SAT, 12 AGREE_UNSAT, 1 mismatch |
| encoding size | slightly **smaller** — a tightening, not a loosening |

## The 35 anomalous h10 SMT rows, adjudicated

All 35 are `bonds`. **Zero** are `no_bonds` — which is why generic target
contamination was never the explanation.

Of the 16 adjudicated before the fix:

- **9 stale rows** — recorded pre-fix; current ASP and SMT both say SAT
- **5 genuinely unsatisfiable targets** — both say UNSAT (step-by-step encoder
  casualties, already regenerated)
- **2 real SMT defects** — now fixed by the change above

The remaining 19 (20/30/40-place) need Turing; local RAM is 3 GB.

## Defect B — ALSO FIXED

### What was wrong

`bottom_applies` was guarded by `not broken_incident`. That excluded a root which
**loses one bond but keeps another**, and such a root fell through to
`orphan_bond_out`, which sends it to the reversing transition's *output* place.

On `10/r1_r2_r3_r4_r5/bonds/token_types_24/randomPN_38`, `fires(t4)` then
`reversesOC(t4)`: the reversal breaks `a0-a3` while `a0-a16` survives — that bond
is *transported* by `t4`, so it is in `pre_bonds` and not in `eff_bonds`.

ASP, which is right here:

```
relocTarget(p5,a0,1)   relocTarget(p5,a16,1)   relocTarget(p5,a3,1)
holdsbonds(p5,a0,a16,2)   initialPlace(p5,a0)   initialPlace(p5,a16)
lastTrans(t4,a0,1)
```

All three to `p5`, the initial place, because the only claimant is `t4` itself, so
`lastT = ⊥`. SMT sent `a16` to `p5` but `a0` to `p9` — **one bonded component split
across two places.**

### The change

```python
orphaned_by_break = smt_and([broken_incident, free_after_break])
bottom_applies = smt_and([
    f"(= {lk} 0)", h(source_place, root, ts),
    smt_not(orphaned_by_break),          # was: smt_not(broken_incident)
    smt_not(reversing_wins),
])

orphan_bond_out = smt_and([
    smt_not(reversing_wins), smt_not(winner_hosts_component),
    smt_not(f"(= {lk} 0)"),              # NEW: lk = 0 is lastT = bottom, not orphan
    broken_incident, smt_not(free_after_break),
])
```

The guard only ever needed to keep the bottom branch exclusive with `orphan_home`,
`claimed_free` and `claimed_free_to_target` — all three require `broken_incident`
**and** `free_after_break`, so excluding that conjunction is sufficient.
Exclusivity with `orphan_bond_out` is restored on that branch instead, by
requiring a claimant to exist.

### Verification

| check | result |
|-------|--------|
| `randomPN_38` a0 / a16 / a3 | all -> `p5`, matching ASP exactly |
| `randomPN_38` full ASP path | accepted by SMT |
| crossval, same 28 bonded nets | **28/28 agree** (16 SAT, 12 UNSAT) — was 27/28 |
| 14 of 15 known instances | unchanged |

## Open — but it now looks like an ASP defect, not an SMT one

`10/r1_r2_r3_r4_r5_r6/bonds/token_types_18/randomPN_28` flipped to UNSAT under
fix B. It is **not** an SMT regression:

```
$ validation/state_diff.py one --model randomPN_28.lp ...
semantics accepts    : True
ASP accepts prefix   : 11 of 11
marking divergence   : first at TS=10
  -a0@p0 -a0-a7@p0 -a7@p0 +a0@p6 +a0-a7@p6 +a7@p6
```

At `TS=10` the action is `reversesOC(t6)`, and **`t6` has nothing to do with `a0`
or `a7`** — its only arcs are `ptarc(p6,t6,a13)` and `tparc(t6,p3,a13)`. Yet ASP
teleports the whole `a0-a7` component from `p3` to `p6`, which is `t6`'s *input*
place. `initialPlace(p0,a0)` and `initialPlace(p0,a7)` are both derived correctly,
and there is no `relocTarget` for either token at `TS=10`.

The target of this instance is `holdsbonds(p6,a0,a7,11)` — i.e. the target asserts
exactly the state ASP reaches only by way of this divergence. Since the target was
generated by ASP, that is consistent with a contaminated target.

So on this instance: **SMT (post-fix-B) agrees with the reference semantics and
ASP does not.** Note this is a `holdsbonds` goal, so it is not covered by the
`holds` / `present` narrowing.

This has not been chased further. It is a third front and it belongs to the ASP
encoding, so it is Eleftheria's call whether to open it.

## Superseded section (kept for the record)

`10/r1_r2_r3_r4_r5/bonds/token_types_24/randomPN_38`, at `fires(t4)` then
`reversesOC(t4)`:

```
lastP_t4_p9_a16_p5_1 = true    a16 -> p5   correct
lastP_t4_p9_a0_p9_1  = true    a0  -> p9   WRONG — same component as a16
```

`a0` and `a16` are bonded to each other by `holdsbonds(p5,a0,a16,0)` and that bond
is *transported* by `t4` (it is in `pre_bonds`, not `eff_bonds`), so reversal must
return them to `p5` **together**. SMT splits them.

Neither token has any `holds(...,0)` fact — their initial position lives entirely
in `holdsbonds`. This is the SMT analogue of the ASP `initialPlace` fix:

```prolog
initialPlace(P,Q) :- holdsbonds(P,Q,_,0).
initialPlace(P,Q) :- holdsbonds(P,_,Q,0).
```

`parse_lp` does record `rpn.initial_bonds`, so the parser is not the problem — the
fault is downstream, in the `lastK = 0` / bottom branch (`init_case` vs
`stay_case`), which is the region already marked `KNOWN DEFECT` in the source with
two reverted attempts on 2026-08-11.

**Impact is milder than the first defect:** on this instance SMT still returns SAT
via a different path. It rejects legal paths without changing the reported status,
so it does not corrupt SAT/UNSAT counts — but it does mean SMT explores a strictly
smaller space than ASP, which matters if you report path-level results.

**Recommendation:** do not attempt this one blind. Reproduce it first with the
prefix-forcing probe (below), then patch against the measurement.

## Tooling notes

- **`validation/smt_blame.py` has a bug in its prefix bisect.** On `randomPN_19` it
  reported the first blocking step as `ts=10`; direct linear scan shows `ts=4`. Its
  unsat cores are still useful, but do not trust its step numbers.
- The crossval harness passes `-c avoid_immediate_reverse=0` on purpose — that
  constraint is a search heuristic ASP has and SMT does not. Any local ASP run
  meant to reproduce a harness path must pass it too, or the path will look UNSAT.
- Prefix-forcing probe used here: force every action variable at `ts < upto`, drop
  the goal constraints (`rpn.goal_holds = rpn.goal_bonds = []` after `build_index`),
  then scan `upto` upward for the first UNSAT and read `lastK_*` / `lastP_*` out of
  the model with `(get-model)`.

## Next

1. Sync the patched encoder to Turing.
2. Re-run h10 NonCausal for **both** solvers from scratch — existing CSVs mix
   pre- and post-fix rows and cannot be appended to.
3. Adjudicate the remaining 19 anomalous instances there.
4. Decide whether to chase the second defect before or after the campaign.
