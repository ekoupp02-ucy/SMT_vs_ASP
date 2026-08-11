#!/bin/bash
#SBATCH --job-name=rpn-crossval
#SBATCH --partition=COMPUTE
#SBATCH --array=0-19
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/crossval-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/crossval-%A_%a.err

set -euo pipefail
mkdir -p logs results/crossval

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

# horizons/modes to validate; keep this small - correctness needs coverage, not volume
MODES="${MODES:---mode Forward --mode Causal --mode NonCausal}"
HORIZONS="${HORIZONS:---horizon 10 --horizon 13}"
PER_CELL="${PER_CELL:-5}"
LIMIT="${LIMIT:-}"
OUT_DIR="${OUT_DIR:-results/crossval}"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "clingo:  $(which clingo)"
echo "z3:      $(which z3)"
echo "========================================"

args=(
    --benchmarks benchmarks
    ${MODES} ${HORIZONS}
    --per-cell "${PER_CELL}"
    --timeout 300
    --out "${OUT_DIR}"
)
if [ -n "${LIMIT}" ]; then
    args+=(--limit "${LIMIT}")
fi

python validation/crossvalidate_encodings.py "${args[@]}"

# After the whole array finishes, run once:
#   python validation/crossvalidate_encodings.py --merge results/crossval
