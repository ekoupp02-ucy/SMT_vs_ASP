#!/bin/bash
#SBATCH --job-name=rpn-ground
#SBATCH --partition=COMPUTE
#SBATCH --array=0-63
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=48:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/ground-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/ground-%A_%a.err

set -euo pipefail
mkdir -p logs results/grounding

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"
export PROJECT_ROOT="$(pwd)"

# Full grounding-only pass. Grounding is ~99% of the original ASP runtime, so budget
# this like a second ASP campaign. Set HORIZON per submission and run one per horizon.
HORIZON="${HORIZON:-10}"
PER_CELL="${PER_CELL:-0}"
MEM_MB=$(( ${SLURM_MEM_PER_NODE:-65536} ))

echo "========================================"
echo "Host:     $(hostname)"
echo "JobID:    ${SLURM_JOB_ID}  Array: ${SLURM_ARRAY_TASK_ID:-NA}"
echo "clingo:   $(which clingo)"
echo "horizon:  ${HORIZON}"
echo "========================================"

python validation/collect_grounding_stats.py collect \
    --benchmarks benchmarks \
    --asp-dir asp \
    --mode Forward --mode Causal --mode NonCausal \
    --horizon "${HORIZON}" \
    --per-cell "${PER_CELL}" \
    --timeout 2000 \
    --out "results/grounding/h${HORIZON}"

# After all shards for a horizon finish, fold the columns into the result CSVs:
#   python validation/collect_grounding_stats.py merge \
#       --out results/grounding/h10 --output-root OUTPUT_compare_h10 --horizon 10 --dry-run
#   # inspect the counts, then rerun without --dry-run
#
# GroundBytes is empty unless --keep-ground DIR is passed to collect; the ground
# program text is large, so enable it only on a subsample if you want size in bytes.
# GroundRules / GroundAtoms come from clingo --stats and are always populated.
