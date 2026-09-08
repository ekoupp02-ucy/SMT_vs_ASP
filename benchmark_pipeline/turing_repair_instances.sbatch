#!/bin/bash
#SBATCH --job-name=rpn-repair
#SBATCH --partition=COMPUTE
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err

set -euo pipefail

: "${PROJECT_ROOT:=$PWD}"
cd "$PROJECT_ROOT"
mkdir -p logs results

: "${PYTHON:=python3}"
: "${GENERATOR_ROOT:=RandomPetriNetsGenerator}"
: "${RESULTS:=RESULTS_full}"
: "${EXPERIMENT:=places_to_stop}"
: "${TARGET_COUNT:=50}"
: "${VALUES:=10,20,30,40,50,60,70,80,90,100}"
: "${RULES:=r1_r2_r3,r1_r2_r3_r4_r5,r1_r2_r3_r4_r5_r6,r1_r2_r3_r4_r5_r6_r7_r8_r9}"
: "${BOND_TYPES:=bonds,no_bonds}"
: "${RESULTS_ROOT:=${GENERATOR_ROOT}/${RESULTS}/${EXPERIMENT}}"
: "${CLINGO_BIN:=$(command -v clingo || true)}"

export PROJECT_ROOT GENERATOR_ROOT RESULTS EXPERIMENT TARGET_COUNT VALUES RULES BOND_TYPES RESULTS_ROOT CLINGO_BIN

echo "PROJECT_ROOT=$PROJECT_ROOT"
echo "RESULTS_ROOT=$RESULTS_ROOT"
echo "TARGET_COUNT=$TARGET_COUNT"
echo "VALUES=$VALUES"
echo "RULES=$RULES"
echo "BOND_TYPES=$BOND_TYPES"
echo "python=$($PYTHON --version 2>&1)"
echo "clingo=${CLINGO_BIN:-NOT-FOUND}"

"$PYTHON" -u benchmark_pipeline/scripts/repair_instances.py --apply
