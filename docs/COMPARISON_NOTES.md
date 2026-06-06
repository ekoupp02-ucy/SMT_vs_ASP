# Methodological Notes for the SMT vs ASP Comparison

This document records the decisions taken so far, the reasoning behind
them, and the open questions that need supervisor input. Update as the
project evolves.

## Decisions taken

### 1. Semantics: interleaving

Both encoders use interleaving firing semantics (at most one transition
per step).

**Why:** matches the active clingo pipeline in this project (Chiariello
-style, with the `:- fires(T1,TS), fires(T2,TS), T1 != T2.` constraint).
Also matches the ASP variant explicitly described in Anwar/Baral/Inoue
2013, footnote 9 (rules a5', a6').

**Trade-off:** does *not* match the maximal-step semantics in the PNSE
2026 paper. If we later want to compare against that, the encoder needs
one extra constraint added (overconsumption) and one removed (PbLe).

### 2. Three-way comparison plan (pending supervisor confirmation)

The comparison will involve **three** systems, not two:
- clingo (ASP encoding)
- our own SMT encoder (naive baseline, written in Python with Z3)
- SMPT (engineered SMT tool from LAAS/CNRS)

**Why three:** comparing only clingo against our naive SMT encoder
risks the criticism that our encoder is weak. Adding SMPT shows that
even engineered SMT engineering does/does not close the gap. The naive
encoder gives encoding-level insight; SMPT gives system-level insight.

**Status:** waiting for supervisor confirmation before investing time
in SMPT integration.

### 3. Phase order

1. Ordinary PNs first (current phase), to validate the pipeline.
2. CPNs next (the actual research interest).

**Why:** if we jump straight to CPN, we cannot tell whether bugs are in
basic BMC logic or colour handling. Ordinary PN is the controlled
baseline.

### 4. ASP encoder source

The ASP encoder is adapted from Anwar, Baral, Inoue (TPLP 2013),
using the **interleaving variant** from footnote 9. This is a
published, citable encoder — not ad-hoc.

**Why this matters:** reviewers will not accept "we wrote our own ASP
encoder" as a comparison baseline. Using a published encoder gives the
comparison scientific weight.

## Decisions still open

### A. Benchmark instances: MCC, custom generator, or both?

- **MCC instances:** standard, recognized, breadth of size and class,
  but PNML format requires parser, and for CPNs we cannot control
  colour-domain growth parametrically.
- **Custom generator (based on van Hee & Liu refinement):** gives
  parametric control over each dimension we vary — ideal for showing
  *why* SMT degrades — but bespoke.

Likely answer: both. MCC for breadth, generator for depth.

**Status:** to confirm with supervisors.

### B. CPN encoding strategy

Two options:
1. **Unfold to ordinary PN** (what SMPT does), then encode.
2. **Native SMT encoding** using arrays or datatypes to represent
   colours directly.

The interesting research question is whether (2) is feasible and how
it compares to (1). If (2) is not feasible, *that itself is a finding*
about SMT's limitations relative to ASP for CPNs.

**Status:** to investigate in Phase 3.

### C. What does "fair" timing mean?

Current `benchmark_fair.py`:
- both encoders run in-process (no subprocess overhead)
- timing wraps the full encode + solve cycle

Possible refinements:
- separate grounding/encoding time from solving time
- use clingo's reported solving time and Z3's `statistics` for the same

**Status:** good enough for early phase; refine when instances grow.

## Risks to watch

- **Naive-encoder critique:** A reviewer may say our SMT encoder is
  too simple. Mitigation: three-way comparison including SMPT.
- **Semantics mismatch:** If we later add comparisons with the PNSE
  encoder, the interleaving / maximal-step difference must be made
  explicit in the paper.
- **CPN feasibility:** Native CPN in SMT may turn out to be too
  expressive for SMT theories. If so, frame as a finding, not a
  failure.

## To-do before scaling up

- [ ] Send email to supervisors confirming the three-way comparison plan.
- [ ] Ask about MCC vs custom generator preference.
- [ ] Decide on PNML parser if going MCC.
- [ ] First scaling experiment: chains of length 5, 10, 20, 50, 100
      places, simple reachability queries.