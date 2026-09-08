#!/bin/bash
#SBATCH --job-name=degen
#SBATCH --array=0-2
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=06:00:00
#SBATCH --output=logs/degen_%A_%a.out
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
export TMPDIR=/mnt/beegfs/ekoupp02/tmp
mkdir -p "$TMPDIR" logs results/degenerate

MODES=(forward causal noncausal)
M=${MODES[$SLURM_ARRAY_TASK_ID]}

python3 validation/degenerate_targets.py --all --mode "$M" \
  --out "results/degenerate/${M}.csv"
