#!/bin/bash
# Cross-check: the slow scan must agree with the optimisation formulation.
#SBATCH --job-name=minh_chk
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --output=logs/minh_chk_%j.out
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
export TMPDIR=/mnt/beegfs/ekoupp02/tmp
mkdir -p "$TMPDIR" logs results/min_horizon

python3 validation/min_horizon.py --sample 60 --mode causal --horizon 10 \
    --timeout 900 --out results/min_horizon/CHECK_opt.csv
python3 validation/min_horizon.py --sample 60 --mode causal --horizon 10 --scan \
    --timeout 900 --out results/min_horizon/CHECK_scan.csv

python3 - <<'PY'
import csv
a={r["model"]:r["min_h"] for r in csv.DictReader(open("results/min_horizon/CHECK_opt.csv"))}
b={r["model"]:r["min_h"] for r in csv.DictReader(open("results/min_horizon/CHECK_scan.csv"))}
bad=[(k,a[k],b[k]) for k in a if k in b and a[k]!=b[k]]
print(f"compared {len(set(a)&set(b))}   disagreements {len(bad)}")
for k,x,y in bad[:20]: print(f"  {k}  opt={x}  scan={y}")
print("AGREE" if not bad else "DISAGREE - do not trust the optimisation formulation")
PY
