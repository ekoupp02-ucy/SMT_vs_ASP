#!/bin/bash
#SBATCH --job-name=rpn-hpop
#SBATCH --partition=COMPUTE
#SBATCH --array=0-63
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=12:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/hpop-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/hpop-%A_%a.err

set -euo pipefail
mkdir -p logs results/horizon_pop

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

OUT_DIR="${OUT_DIR:-results/horizon_pop}"
TIMEOUT="${TIMEOUT:-60}"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "clingo:  $(which clingo)"
echo "out:     ${OUT_DIR}   per-check timeout: ${TIMEOUT}s"
echo "========================================"

# One forward-encoding SAT check per (net, horizon), descending with early exit.
# Most nets cost one or two calls, so this is far cheaper than a solving campaign.
# It is also resumable: re-running skips models already in this shard's CSV.
python validation/horizon_population.py census \
    --benchmarks benchmarks \
    --asp-dir asp \
    --timeout "${TIMEOUT}" \
    --out "${OUT_DIR}"

# After the whole array finishes, ONCE:
#   python validation/horizon_population.py merge --out results/horizon_pop
