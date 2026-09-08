#!/bin/bash
#SBATCH --job-name=rpn-compare
#SBATCH --partition=COMPUTE
#SBATCH --ntasks=1
# DO NOT CHANGE cpus-per-task OR mem.  Every completed cell in this campaign -
# h10 Forward/Causal, h13/16/19 Forward/Causal, both SMT cells - was measured at
# 8 cores and 64G.  SLURM_CPUS_PER_TASK also feeds "clingo -t N", so changing the
# core count changes the solver configuration, not just the reservation.  A cell
# run under a different envelope is not comparable with the rest of the grid, and
# the whole point of the campaign is the comparison.  Measured usage is 1 thread
# and a ~11G peak at h10, so this over-requests - that is accepted deliberately,
# because consistency across cells matters more than scheduling latency.
#SBATCH --cpus-per-task=1
# Memory does NOT enter the measurement - it decides whether a task is scheduled
# and whether it OOMs, never what goes in TotalTime(s).  So unlike cpus-per-task
# it can be tuned freely.  Measured peak across live h10 NonCausal tasks was
# 10.9G (others 7.8/6.8/3.2), so 64G was ~6x over-requested and made the array
# hard to place on a busy cluster.  Watch FAILED at h16/h19: grounding grows with
# the horizon, and if OOM climbs there, raise this - a lost row is a coverage
# cost, but it never distorts a recorded time.
#SBATCH --mem=16G
#SBATCH --array=0-29
# Without this the partition default of 7 days applies, and SLURM's backfill
# scheduler will not slot a week-long reservation into the gaps between other
# users' jobs - so the array sits in (Priority) indefinitely on a busy cluster
# even when cores are free.  h10 NonCausal did 42,000 rows in ten hours, so a
# day is ample per horizon; raise it for h19 if that cell needs longer.
#SBATCH --time=24:00:00
#SBATCH --output=logs/%x_%A_%a.out
#SBATCH --error=logs/%x_%A_%a.err

set -euo pipefail

: "${PROJECT_ROOT:=$PWD}"
cd "$PROJECT_ROOT"
mkdir -p logs temp

: "${PYTHON:=python3}"
: "${GENERATOR_ROOT:=RandomPetriNetsGenerator}"
: "${RESULTS:=RESULTS_full}"
: "${BENCH_ROOT:=${GENERATOR_ROOT}/${RESULTS}}"
: "${EXPERIMENT:=places_to_stop}"
: "${VALUES:=10,20,30,40,50,60,70,80,90,100}"
: "${BOND_TYPES:=bonds,no_bonds}"
: "${RULES:=r1_r2_r3,r1_r2_r3_r4_r5,r1_r2_r3_r4_r5_r6,r1_r2_r3_r4_r5_r6_r7_r8_r9}"
: "${TIME_LP:=10}"
: "${SOLVER:=ASP}"
: "${EXEC_MODE:=Forward}"
: "${OUTPUT:=OUTPUT_full}"
: "${SMT_ENCODER:=rpn_smt/PetriSMT_understanding.py}"
: "${GENERAL_RULES:=asp/general_rules.lp}"
: "${ASP_ENC_DIR:=asp}"
: "${CLINGO_BIN:=$(command -v clingo || true)}"
: "${Z3_BIN:=$(command -v z3 || true)}"

export PROJECT_ROOT GENERATOR_ROOT RESULTS BENCH_ROOT EXPERIMENT VALUES BOND_TYPES RULES TIME_LP
export SOLVER EXEC_MODE OUTPUT SMT_ENCODER GENERAL_RULES ASP_ENC_DIR CLINGO_BIN Z3_BIN
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK:-1}"

echo "PROJECT_ROOT=$PROJECT_ROOT"
echo "BENCH_ROOT=$BENCH_ROOT"
echo "SOLVER=$SOLVER"
echo "EXEC_MODE=$EXEC_MODE"
echo "OUTPUT=$OUTPUT"
echo "VALUES=$VALUES"
echo "BOND_TYPES=$BOND_TYPES"
echo "python=$($PYTHON --version 2>&1)"
echo "clingo=${CLINGO_BIN:-NOT-FOUND}"
echo "z3=${Z3_BIN:-NOT-FOUND}"

"$PYTHON" -u running_experiments/run_experiments_horizon_11.py
