#!/bin/bash
# Builds both objects for each sampled instance and solves neither: the ground
# program via clingo --mode=gringo, the SMT-LIB formula via the translator. The
# question is whether the size of what each engine constructs predicts how long
# each engine takes, which is what would explain why the SMT/ASP ratio is flat
# under causal reversal and diverges under forward and out-of-causal.
#
# Construction only, so this is far cheaper than a campaign cell. 64 GB because
# the out-of-causal formulas at the large end are the whole point and must not
# be lost to a memory failure.
#SBATCH --job-name=sizeprobe
#SBATCH --partition=COMPUTE
#SBATCH --cpus-per-task=1
#SBATCH --mem=64G
#SBATCH --time=12:00:00
#SBATCH --output=logs/sizeprobe_%A_%a.out
#SBATCH --mail-type=FAIL
#SBATCH --mail-user=ekoupp02@ucy.ac.cy
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export TMPDIR=/mnt/beegfs/ekoupp02/tmp
mkdir -p "$TMPDIR" logs results/size_ratio

: "${HORIZON:=10}"
: "${PER_CELL:=1}"

echo "horizon=$HORIZON  per_cell=$PER_CELL  host=$(hostname)"

# The probe appends and skips rows already present, so a task killed by the wall
# clock leaves usable output and this can simply be resubmitted.
python3 -u validation/size_ratio_probe.py \
    --horizon "$HORIZON" \
    --per-cell "$PER_CELL" \
    --out "results/size_ratio/h${HORIZON}.csv"
