#!/bin/bash
#SBATCH --job-name=rpn-reach-asp-hzn
#SBATCH --partition=COMPUTE
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --array=0-15
#SBATCH --output=logs/%x_%A_%a.out
#SBATCH --error=logs/%x_%A_%a.err
#SBATCH --mail-type=FAIL
#SBATCH --mail-user=ekoupp02@ucy.ac.cy

set -euo pipefail

: "${PROJECT_ROOT:=$PWD}"
cd "$PROJECT_ROOT"
mkdir -p logs

: "${PYTHON:=python3}"
: "${RPN_TEMP_ROOT:=/mnt/beegfs/ekoupp02/SMT_vs_ASP/temp/reachability}"
: "${GENERATOR_ROOT:=RandomPetriNetsGenerator}"
: "${RESULTS:=RESULTS_full}"
: "${EXPERIMENT:=places_to_stop}"
: "${RESULTS_ROOT:=${GENERATOR_ROOT}/${RESULTS}/${EXPERIMENT}}"
: "${VALUES:=10,20,30,40,50,60,70,80,90,100}"
: "${RULES:=r1_r2_r3,r1_r2_r3_r4_r5,r1_r2_r3_r4_r5_r6,r1_r2_r3_r4_r5_r6_r7_r8_r9}"
: "${TIME_LP:=10}"
: "${REACHABILITY_HORIZONS:=10,15,20,25}"
: "${REVERSE:=Forward}"
: "${REACHABILITY_VALIDATION:=structural}"
: "${TRACE_VALIDATION:=0}"
: "${REVERSE_RELAX_ON_FAILURE:=${NONCAUSAL_RELAX_ON_FAILURE:-1}}"
: "${INCLUDE_BONDS:=1}"
: "${INCLUDE_NO_BONDS:=1}"
: "${CLINGO_BIN:=$(command -v clingo || true)}"

if [[ -n "${SLURM_ARRAY_TASK_ID:-}" ]]; then
  export SHARD_ID="$SLURM_ARRAY_TASK_ID"
else
  export SHARD_ID="${SHARD_ID:-0}"
fi

if [[ -n "${SLURM_ARRAY_TASK_MAX:-}" ]]; then
  export SHARDS_TOTAL="$((SLURM_ARRAY_TASK_MAX + 1))"
else
  export SHARDS_TOTAL="${SHARDS_TOTAL:-1}"
fi

mkdir -p "$RPN_TEMP_ROOT"

export PROJECT_ROOT RPN_TEMP_ROOT GENERATOR_ROOT RESULTS EXPERIMENT RESULTS_ROOT VALUES RULES TIME_LP REACHABILITY_HORIZONS REVERSE REACHABILITY_VALIDATION TRACE_VALIDATION REVERSE_RELAX_ON_FAILURE INCLUDE_BONDS INCLUDE_NO_BONDS CLINGO_BIN

echo "PROJECT_ROOT=$PROJECT_ROOT"
echo "RPN_TEMP_ROOT=$RPN_TEMP_ROOT"
echo "RESULTS_ROOT=$RESULTS_ROOT"
echo "REVERSE=$REVERSE"
echo "REACHABILITY_HORIZONS=$REACHABILITY_HORIZONS"
echo "REACHABILITY_VALIDATION=$REACHABILITY_VALIDATION"
echo "TRACE_VALIDATION=$TRACE_VALIDATION"
echo "REVERSE_RELAX_ON_FAILURE=$REVERSE_RELAX_ON_FAILURE"
echo "SHARD=$SHARD_ID/$SHARDS_TOTAL"
echo "VALUES=$VALUES"
echo "RULES=$RULES"
echo "python=$($PYTHON --version 2>&1)"
echo "clingo=${CLINGO_BIN:-NOT-FOUND}"

"$PYTHON" -u ProduceReachabilities/extract_reachability_all_asp_multi.py
