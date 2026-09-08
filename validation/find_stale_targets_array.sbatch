#!/bin/bash
#SBATCH --job-name=rpn-stale
#SBATCH --partition=COMPUTE
#SBATCH --array=0-31
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=12:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/stale-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/stale-%A_%a.err

set -euo pipefail
mkdir -p logs results/stale

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

HORIZON="${HORIZON:-10}"
OLD_ENC="${OLD_ENC:-asp/nonCausalCycles.lp.before_postbreak_claims_20260816_1523}"
OUT="${OUT:-results/stale/stale_targets_h${HORIZON}.txt}"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "clingo:  $(which clingo)"
echo "horizon: ${HORIZON}"
echo "old enc: ${OLD_ENC}"
echo "========================================"

# Only NonCausal + bonds is affected: the defect needs a bond for the claim to
# cross the break.  Each task writes its own shard file (stale_targets_hN_000NN.txt).
python validation/find_stale_targets.py \
    --benchmarks benchmarks \
    --horizon "${HORIZON}" \
    --old "${OLD_ENC}" \
    --timeout 120 \
    --out "${OUT}"

# After the array finishes:
#   cat results/stale/stale_targets_h10_*.txt > results/stale_targets_h10.txt
#   cut -f1 results/stale_targets_h10.txt | sort | uniq -c
