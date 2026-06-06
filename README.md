# SMT vs ASP: Comparing Solvers for Petri Net Reachability

This project compares two declarative approaches to bounded reachability
checking in Petri nets:

- **SMT-based encoding** using Z3 (Python API)
- **ASP-based encoding** using clingo (Python API), based on
  Anwar, Baral, Inoue (TPLP 2013)

Both encoders use **interleaving firing semantics** (at most one
transition fires per step) so that comparisons are like-for-like.

## Project structure

SMT_vs_ASP/
├── README.md
├── asp/
│   └── ordinary_pn.lp        # ASP encoder (Anwar/Baral/Inoue style)
├── src/
│   ├── core/
│   │   ├── petri_net.py      # PetriNet data structure
│   │   └── bmc_encoder.py    # SMT BMC encoder (Z3)
│   ├── io/
│   │   └── asp_writer.py     # PetriNet -> ASP facts
│   └── examples/
│       ├── example_net.py    # Simple 3-place chain
│       └── test_nets.py      # Branching, weighted, deadlock nets
├── scripts/
│   ├── run_example.py        # Run SMT encoder on simple net
│   ├── run_asp_example.py    # Run ASP via subprocess (legacy)
│   ├── run_asp_inprocess.py  # Run ASP via Python API
│   ├── benchmark.py          # Naive benchmark (subprocess; biased)
│   └── benchmark_fair.py     # Fair benchmark (both in-process)
├── tests/
│   ├── run_tests.py          # Validate SMT encoder
│   └── run_cross_validation.py  # SMT vs ASP agreement check
└── docs/
└── SMT_ENCODER.md        # How the SMT encoder works

## Requirements

- Python ≥ 3.10
- Z3: `pip install z3-solver`
- clingo: `pip install clingo` (Python API) + clingo binary (≥ 5.8)

## How to run

All commands run from the project root.

**Validate the SMT encoder on test nets:**
```bash
python3 -m tests.run_tests
```

**Cross-validate SMT and ASP (should all AGREE):**
```bash
python3 -m tests.run_cross_validation
```

**Fair timing comparison:**
```bash
python3 -m scripts.benchmark_fair
```

## Status

- [x] Phase 1: SMT BMC encoder for ordinary PNs (validated)
- [x] Phase 2: ASP encoder + cross-validation + fair benchmark
- [ ] Phase 2 (cont.): scale up with larger benchmark instances
- [ ] Phase 3: extend to Coloured Petri Nets (with unfolding)
- [ ] Phase 3 (cont.): native CPN encoding (research question)
- [ ] Phase 4: full benchmarking + workshop paper

## Open methodological questions

See `docs/COMPARISON_NOTES.md` (to be written).

- Should we add SMPT as a third comparison point (engineered SMT tool)?
- Should benchmark instances come from MCC, our own generator, or both?
- For CPN: unfolded SMT (like SMPT) vs native SMT — is native feasible?

## References

- Anwar, Baral, Inoue. *Encoding Petri Nets in Answer Set Programming
  for Simulation Based Reasoning.* TPLP 13 (2013).
  arXiv: 1306.3542.
- Amat, Dal Zilio et al. *SMPT: a Symbolic Model-checker for Petri Nets.*
  https://github.com/nicolasAmat/SMPT
- Demopoulos, Kouppari, Philippou, Psara (2026). *ASP encoding of
  Reversing Petri Nets.* PNSE 2026.