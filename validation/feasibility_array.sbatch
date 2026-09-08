#!/bin/bash
#SBATCH --job-name=rpn-feas
#SBATCH --partition=COMPUTE
#SBATCH --array=0-63
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/feas-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/feas-%A_%a.err

set -euo pipefail
mkdir -p logs results/feasibility

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

SUBSET="${SUBSET:-results/subset_10.txt}"
MODE="${MODE:?set MODE=Causal or NonCausal}"
HORIZON="${HORIZON:?set HORIZON=10|13|16|19}"
TIMEOUT="${TIMEOUT:-300}"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "clingo:  $(which clingo)"
echo "subset:  ${SUBSET}   mode: ${MODE}   horizon: ${HORIZON}"
echo "========================================"

# Probes ONLY the subset nets that are missing a target at (MODE, HORIZON).
# Uses the mode's own encoding, so reversals count as actions.
python validation/feasibility_probe.py \
    --subset "${SUBSET}" \
    --mode "${MODE}" \
    --horizon "${HORIZON}" \
    --timeout "${TIMEOUT}" \
    --out results/feasibility

# After all cells finish:
#   python validation/feasibility_probe.py --summarize results/feasibility
