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

# The checker builds its .smt2 inside a tempfile.TemporaryDirectory, which lands in
# node-local /tmp by default - 50 GB, shared by every task on the node.  A NonCausal
# instance at 80-100 places is a multi-gigabyte file, so eight concurrent tasks fill
# it in minutes.  The 2026-08-19 run lost 8,430 of 12,720 rows to
# "OSError: [Errno 28] No space left on device", and because a failed write just
# leaves no CSV behind, they were recorded as CHECKER_NO_OUTPUT - indistinguishable
# from a genuine failure until someone read the .err files.
export TMPDIR=/mnt/beegfs/ekoupp02/tmp
mkdir -p "$TMPDIR"

# Fail loudly rather than producing thousands of silently empty rows.
avail_kb=$(df -P "$TMPDIR" | awk 'NR==2{print $4}')
if [ "${avail_kb:-0}" -lt 52428800 ]; then
    echo "FATAL: under 50 GB free on $TMPDIR ($((avail_kb/1024/1024)) GB) - refusing to start" >&2
    exit 1
fi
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
