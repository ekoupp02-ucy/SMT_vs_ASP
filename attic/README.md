# Superseded files

Kept so that results produced before the current encodings remain reproducible,
and for no other reason. Nothing here is used by the experiments.

`asp/` — diagnostic scratch from isolating individual rules while establishing
the out-of-causal semantics. Each file is a copy of an encoding with one rule
changed or removed.

`rpn_smt/` — earlier SMT encoders. The live one is
`rpn_smt/PetriSMT_understanding.py`; these are its predecessors, dated by
filename. Campaign results written before 1 September 2026 were produced by one
of these rather than by the current encoder.

Identify which encoding produced a given result by md5, not by filename.

`asp/*.VERIFIED_*`, `*.local_backup_*`, `*.rewrite_too_broad_*` and
`rpn_smt/*.after_smt_revert_*` are dated snapshots taken while the out-of-causal
relocation defect was being isolated. The names record what each one was, and
they sat beside the live encodings where they were easy to mistake for them.

`smt_output/` holds hand-made SMT-LIB probes from the same period. The
experiments neither produce nor read them.

`rpn_smt_dev/` holds minimal hand-written nets used while debugging specific
behaviours (`BUG_persist_minimal.lp` and similar). Useful as small reproductions,
not part of the benchmark set.
