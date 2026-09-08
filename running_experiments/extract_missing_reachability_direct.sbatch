#!/bin/bash
#SBATCH --job-name=reach-direct
#SBATCH --partition=COMPUTE
#SBATCH --array=0-0
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=06:00:00
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=/home/ekoupp02/PhD/SMT_vs_ASP/logs/%x_%A_%a.out
#SBATCH --error=/home/ekoupp02/PhD/SMT_vs_ASP/logs/%x_%A_%a.err
#SBATCH --mail-type=FAIL
#SBATCH --mail-user=ekoupp02@ucy.ac.cy

set -euo pipefail

mkdir -p /home/ekoupp02/PhD/SMT_vs_ASP/logs
export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"

: "${PROJECT_ROOT:=/home/ekoupp02/PhD/SMT_vs_ASP}"
: "${TARGETS_FILE:=results/h13_missing_exact/h13_missing_targets.txt}"
: "${HORIZON:=13}"
: "${OUT_DIR:=results/h13_missing_direct}"
: "${RPN_TEMP_ROOT:=/mnt/beegfs/ekoupp02/SMT_vs_ASP/temp/reachability/h13_missing_direct}"
: "${FULL_HORIZON_TIMEOUT:=900}"
: "${FULL_HORIZON_FALLBACK:=1}"
: "${STEPWISE_RETRIES:=5}"
: "${REACHABILITY_STEP_TIMEOUT:=120}"
: "${REVERSE_RELAX_ON_FAILURE:=${NONCAUSAL_RELAX_ON_FAILURE:-1}}"
: "${REACHABILITY_REPAIR_METHOD:=stepwise}"
: "${REACHABILITY_VALIDATION:=structural}"
: "${TRACE_VALIDATION:=0}"
: "${CLINGO_BIN:=$(command -v clingo || true)}"

export PROJECT_ROOT TARGETS_FILE HORIZON OUT_DIR RPN_TEMP_ROOT FULL_HORIZON_TIMEOUT FULL_HORIZON_FALLBACK STEPWISE_RETRIES REACHABILITY_STEP_TIMEOUT REVERSE_RELAX_ON_FAILURE REACHABILITY_REPAIR_METHOD REACHABILITY_VALIDATION TRACE_VALIDATION CLINGO_BIN

echo "PROJECT_ROOT=$PROJECT_ROOT"
echo "TARGETS_FILE=$TARGETS_FILE"
echo "HORIZON=$HORIZON"
echo "OUT_DIR=$OUT_DIR"
echo "RPN_TEMP_ROOT=$RPN_TEMP_ROOT"
echo "FULL_HORIZON_TIMEOUT=$FULL_HORIZON_TIMEOUT"
echo "FULL_HORIZON_FALLBACK=$FULL_HORIZON_FALLBACK"
echo "STEPWISE_RETRIES=$STEPWISE_RETRIES"
echo "REACHABILITY_STEP_TIMEOUT=$REACHABILITY_STEP_TIMEOUT"
echo "REVERSE_RELAX_ON_FAILURE=$REVERSE_RELAX_ON_FAILURE"
echo "REACHABILITY_REPAIR_METHOD=$REACHABILITY_REPAIR_METHOD"
echo "REACHABILITY_VALIDATION=$REACHABILITY_VALIDATION"
echo "TASK=${SLURM_ARRAY_TASK_ID:-0}"
echo "python=$(which python3)"
echo "clingo=${CLINGO_BIN:-NOT-FOUND}"

python3 -u running_experiments/extract_missing_reachability_direct.py
