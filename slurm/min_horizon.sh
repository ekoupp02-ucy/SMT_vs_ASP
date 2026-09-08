#!/bin/bash
#SBATCH --job-name=minh
#SBATCH --array=0-11%12
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=08:00:00
#SBATCH --output=logs/minh_%A_%a.out
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
export TMPDIR=/mnt/beegfs/ekoupp02/tmp
mkdir -p "$TMPDIR" logs results/min_horizon

MODES=(forward causal noncausal)
HS=(10 13 16 19)
M=${MODES[$(( SLURM_ARRAY_TASK_ID % 3 ))]}
H=${HS[$(( SLURM_ARRAY_TASK_ID / 3 ))]}

python3 validation/min_horizon.py \
  --sample 300 --mode "$M" --horizon "$H" \
  --timeout 900 \
  --out "results/min_horizon/${M}_h${H}.csv"
