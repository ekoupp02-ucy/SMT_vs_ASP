#!/bin/bash
#SBATCH --job-name=sat-disc
#SBATCH --partition=COMPUTE
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=64G
#SBATCH --chdir=/home/ekoupp02/PhD/SMT_vs_ASP
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err
#SBATCH --mail-type=FAIL
#SBATCH --mail-user=ekoupp02@ucy.ac.cy

set -euo pipefail

module use /share/apps/eb/modules/all || true
module load Anaconda3/2024.06-1 || true

export PATH="/home/ekoupp02/.conda/envs/potassco/bin:$PATH"
export PROJECT_ROOT="${PROJECT_ROOT:-/home/ekoupp02/PhD/SMT_vs_ASP}"
cd "$PROJECT_ROOT"
mkdir -p logs results/sat_discriminator

: "${MODE:=Forward}"
: "${HORIZON:=10}"
: "${OUTPUT_ROOT:=OUTPUT_compare_h10_forward}"
: "${SAMPLES_PER_PLACE:=10}"
: "${PLACES:=10,20,30,40,50,60,70,80,90,100}"
: "${TIMEOUT:=2000}"
: "${SAT_SOLVER_BIN:=}"
: "${OUT:=results/sat_discriminator/${MODE}_h${HORIZON}.csv}"
: "${TMP_ROOT:=/mnt/beegfs/ekoupp02/SMT_vs_ASP/temp/sat_discriminator/${MODE}_h${HORIZON}}"

echo "MODE=$MODE"
echo "HORIZON=$HORIZON"
echo "OUTPUT_ROOT=$OUTPUT_ROOT"
echo "SAMPLES_PER_PLACE=$SAMPLES_PER_PLACE"
echo "PLACES=$PLACES"
echo "SAT_SOLVER_BIN=${SAT_SOLVER_BIN:-auto}"
echo "OUT=$OUT"
echo "python=$(which python3)"
echo "z3=$(which z3 || echo NOT-FOUND)"
echo "kissat=$(which kissat || echo NOT-FOUND)"
echo "cadical=$(which cadical || echo NOT-FOUND)"

cmd=(
  python3 -u running_experiments/sat_solver_discriminator.py
  --output-root "$OUTPUT_ROOT"
  --mode "$MODE"
  --horizon "$HORIZON"
  --samples-per-place "$SAMPLES_PER_PLACE"
  --places "$PLACES"
  --timeout "$TIMEOUT"
  --out "$OUT"
  --tmp-root "$TMP_ROOT"
)

if [[ -n "$SAT_SOLVER_BIN" ]]; then
  cmd+=(--sat-solver-bin "$SAT_SOLVER_BIN")
fi

"${cmd[@]}"
