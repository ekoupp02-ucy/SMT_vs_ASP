#!/bin/bash
# Progress of the SMT solver/configuration matrix, in the same shape as the other
# sections of the monitoring table.
#
# Call it from progress_table.sh with a single line:
#     bash validation/smtconfig_progress.sh
#
# Reports, per config: rows produced, the status split, and the median solve time.
# The status split is the number that matters - a config whose rows are mostly
# TIMEOUT is not a comparison, it is an absence of one, and reporting its mean
# solve time over the instances it happened to finish would be a survivorship
# artefact.
set -u
DIR="${SMTCFG_DIR:-results/smtconfig}"

echo "=== SMT CONFIG MATRIX ==="
if [ ! -d "$DIR" ] || [ -z "$(ls -A "$DIR" 2>/dev/null)" ]; then
    echo "no results yet in $DIR"
    exit 0
fi

python3 - "$DIR" <<'EOF'
import csv, glob, os, statistics, sys, time
from collections import defaultdict, Counter

d = sys.argv[1]
files = sorted(glob.glob(os.path.join(d, "*.csv")))
rows = []
for f in files:
    try:
        with open(f, newline="", errors="ignore") as fh:
            rows.extend(csv.DictReader(fh))
    except OSError:
        pass

if not rows:
    print(f"{len(files)} shard files, no rows yet")
    raise SystemExit

by_cfg = defaultdict(list)
for r in rows:
    by_cfg[(r.get("config") or "?", r.get("mode") or "?")].append(r)

print(f"{'CONFIG':<16}{'MODE':<11}{'ROWS':>7}{'SAT':>7}{'UNSAT':>7}"
      f"{'TMO':>6}{'UNK':>6}{'ERR':>6}{'MEDIAN s':>10}")
print("-" * 76)
for key in sorted(by_cfg):
    rs = by_cfg[key]
    st = Counter((r.get("status") or "?").strip().lower() for r in rs)
    secs = []
    for r in rs:
        if (r.get("status") or "").strip().lower() in ("sat", "unsat"):
            try:
                secs.append(float(r.get("seconds") or 0))
            except ValueError:
                pass
    med = f"{statistics.median(secs):.2f}" if secs else "-"
    other = sum(v for k, v in st.items()
                if k not in ("sat", "unsat", "timeout", "unknown"))
    print(f"{key[0]:<16}{key[1]:<11}{len(rs):>7}{st['sat']:>7}{st['unsat']:>7}"
          f"{st['timeout']:>6}{st['unknown']:>6}{other:>6}{med:>10}")

newest = max((os.path.getmtime(f) for f in files), default=0)
print(f"\n{len(rows)} rows in {len(files)} shards   "
      f"last write {time.strftime('%m-%d %H:%M', time.localtime(newest))}")

# Cross-solver disagreement: z3 and cvc5 read the SAME .smt2, so a differing
# verdict is not a performance result, it is a bug in one of them or in the
# encoding.  Cheap to check here and expensive to discover later.
seen = defaultdict(dict)
for r in rows:
    st = (r.get("status") or "").strip().lower()
    if st in ("sat", "unsat"):
        k = (r.get("mode"), r.get("horizon"), r.get("places"), r.get("rules"),
             r.get("bondtype"), r.get("token_types"), r.get("name"))
        seen[k][r.get("config")] = st
bad = [k for k, v in seen.items() if len(set(v.values())) > 1]
if bad:
    print(f"\n*** {len(bad)} INSTANCES WITH DISAGREEING VERDICTS ***")
    for k in bad[:5]:
        print(f"    {k[0]} {k[2]}p {k[4]} tt={k[5]} {k[6]}  ->  {seen[k]}")
else:
    print("verdict agreement across configs: OK")
EOF
