#!/bin/bash
#SBATCH --job-name=petri-hzn
#SBATCH --partition=COMPUTE
#SBATCH --array=0-29
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/hzn-%x-%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/hzn-%x-%A_%a.err
#SBATCH --mail-type=FAIL
#SBATCH --mail-user=ekoupp02@ucy.ac.cy

set -euo pipefail
mkdir -p /home/ekoupp02/PhD/SMT_vs_ASP/logs

# potassco env first in PATH (no conda activate). clingo AND z3 must live here.
# For SMT runs: install z3 once into this env  ->  pip install z3-solver
export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"

# ---- parameters (override at submit time; sensible defaults otherwise) ----
#   SOLVER     : ASP | SMT
#   EXEC_MODE  : Forward | NonCausal | Causal
#   OUTPUT     : output directory (results tree root)
: "${SOLVER:=ASP}"
: "${EXEC_MODE:=Forward}"
: "${OUTPUT:=OUTPUT_full}"
export SOLVER EXEC_MODE OUTPUT

# ---- optional path overrides (only needed if your layout differs) ----
# Defaults resolve under the project root: rpn_smt/PetriSMTFix.py, asp/general_rules.lp, asp/
# export PROJECT_ROOT="/home/ekoupp02/PhD/PhD-RPN-ASP"
# export SMT_ENCODER="rpn_smt/PetriSMTFix.py"
# export GENERAL_RULES="asp/general_rules.lp"
# export ASP_ENC_DIR="asp"

echo "========================================"
echo "Host:    $(hostname)"
echo "JobID:   ${SLURM_JOB_ID}"
echo "Array:   ${SLURM_ARRAY_TASK_ID:-NA}/${SLURM_ARRAY_TASK_MAX:-NA}"
echo "CPUs:    ${SLURM_CPUS_PER_TASK:-1}"
echo "SOLVER:  ${SOLVER}"
echo "MODE:    ${EXEC_MODE}"
echo "OUTPUT:  ${OUTPUT}"
echo "python:  $(which python)"
echo "clingo:  $(which clingo || echo NOT-FOUND)"
echo "z3:      $(which z3 || echo NOT-FOUND)"
echo "PWD:     $(pwd)"
echo "========================================"

python -u running_experiments/run_experiments_horizon_11.py
