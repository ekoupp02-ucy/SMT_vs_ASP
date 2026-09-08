#!/bin/bash
#SBATCH --job-name=rpn-smtcfg
#SBATCH --partition=COMPUTE
#SBATCH --array=0-29
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/smtcfg-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/smtcfg-%A_%a.err

set -euo pipefail
mkdir -p logs results/smtconfig

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"

# Same node-local /tmp problem as the crossvalidation array, and worse here: this
# emits a fresh .smt2 per instance PER CONFIG, and `iterdeepen` re-emits at every
# bound 1..H - ten files per instance.  /tmp is 50 GB shared across the node, so it
# fills and every subsequent write fails with ENOSPC.
export TMPDIR=/mnt/beegfs/ekoupp02/tmp
mkdir -p "$TMPDIR"

avail_kb=$(df -P "$TMPDIR" | awk 'NR==2{print $4}')
if [ "${avail_kb:-0}" -lt 52428800 ]; then
    echo "FATAL: under 50 GB free on $TMPDIR ($((avail_kb/1024/1024)) GB) - refusing to start" >&2
    exit 1
fi
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

# If cvc5 is not on PATH, set CVC5_BIN or drop cvc5_default from CONFIGS.
# export CVC5_BIN=/home/ekoupp02/opt/cvc5/bin/cvc5
# The z3 python bindings for the 'incremental' config live in .venv-z3:
# source .venv-z3/bin/activate

CONFIGS="${CONFIGS:-z3_default,z3_tuned,iterdeepen,logics}"
LOGICS="${LOGICS:-QF_LIA,QF_UFLIA,QF_AUFLIA}"
PER_CELL="${PER_CELL:-3}"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "z3:      $(which z3 || echo MISSING)"
echo "cvc5:    $(which cvc5 || echo "${CVC5_BIN:-MISSING}")"
echo "configs: ${CONFIGS}"
echo "========================================"

python validation/smt_config_matrix.py \
    --benchmarks benchmarks \
    --mode Forward --mode Causal --mode NonCausal \
    --horizon 10 \
    --per-cell "${PER_CELL}" \
    --configs "${CONFIGS}" \
    --logics "${LOGICS}" \
    --timeout 600 \
    --out results/smtconfig

# After the whole array finishes, run once:
#   python validation/smt_config_matrix.py --merge results/smtconfig
