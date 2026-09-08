#!/bin/bash
#SBATCH --job-name=rpn-status
#SBATCH --partition=COMPUTE
#SBATCH --array=0-19
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/status-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/status-%A_%a.err

set -euo pipefail
mkdir -p logs results/status_audit

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

# Does a reported SAT actually reach the target?  Replays each encoding's own
# witness under the reference semantics.  ASP is included as the control: it
# should come back CONFIRMED_SAT throughout, which is what makes an SMT
# false-SAT rate believable rather than an artefact of target_met.
MODES="${MODES:---mode Forward --mode NonCausal}"
HORIZON="${HORIZON:-10}"
PER_CELL="${PER_CELL:-0}"
OUT_DIR="${OUT_DIR:-results/status_audit/h${HORIZON}}"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "clingo:  $(which clingo)"
echo "z3:      $(which z3)"
echo "horizon: ${HORIZON}   per-cell: ${PER_CELL}"
echo "out:     ${OUT_DIR}"
echo "========================================"

python validation/verify_status.py \
    --benchmarks benchmarks \
    --timeout 300 \
    --out "${OUT_DIR}" \
    run \
    ${MODES} \
    --horizon "${HORIZON}" \
    --per-cell "${PER_CELL}"

# After the whole array finishes:
#   python validation/verify_status.py summarize --out results/status_audit/h10
