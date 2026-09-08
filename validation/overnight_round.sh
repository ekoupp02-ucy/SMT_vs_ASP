#!/usr/bin/env bash
# One unattended cleanup-and-continue round.
#
#   1. stop the solving jobs (they must not write while the CSVs are being cleaned)
#   2. drop UNSAT/FAILED rows and quarantine the targets they point at
#   3. rebuild the missing-target lists
#   4. submit target regeneration
#   5. submit solving with --dependency=afterany on the regeneration jobs
#
# Step 5 is the point: SLURM starts the solving only once regeneration has
# finished, so the whole round runs without anyone watching it.  Doing this by
# hand means sitting between steps 4 and 5 waiting, which is not available if you
# are on a plane.
#
# Cleaning while jobs are writing is what produced duplicate CSVs and partial
# cells before, so step 1 is not optional and step 2 waits for the queue to drain.
#
#   bash validation/overnight_round.sh          # dry run: prints the plan
#   bash validation/overnight_round.sh --apply  # do it
set -uo pipefail

cd "${PROJECT_ROOT:-/home/ekoupp02/PhD/SMT_vs_ASP}" || exit 1
APPLY=0
[ "${1:-}" = "--apply" ] && APPLY=1
STAMP=$(date +%Y%m%d_%H%M)
NC='OUTPUT_compare_h*/ASP/auto/places_to_stop/NonCausal/**/*_performance_detailed.csv'
NCS='OUTPUT_compare_h*/SMT/auto/places_to_stop/NonCausal/**/*_performance_detailed.csv'

echo "=== round ${STAMP}   apply=${APPLY} ==="

echo
echo "--- 1. stop solving jobs"
if [ "$APPLY" = "1" ]; then
    scancel -n rpn-compare 2>/dev/null
    # CG (completing) tasks still hold file handles; cleaning now would race them.
    while squeue -u "$USER" -h -n rpn-compare | grep -q .; do sleep 15; done
    echo "    queue clear"
else
    echo "    would: scancel -n rpn-compare, then wait for the queue to drain"
fi

echo
echo "--- 2. drop UNSAT/FAILED rows, quarantine their targets"
if [ "$APPLY" = "1" ]; then
    python validation/drop_failed_rows.py --csv "$NC" --csv "$NCS" \
        --move "backups/contaminated_targets_${STAMP}" --apply
else
    python validation/drop_failed_rows.py --csv "$NC" --csv "$NCS"
fi

echo
echo "--- 3. rebuild missing-target lists"
rm -rf results/targets_round_${STAMP}
mkdir -p results/targets_round_${STAMP}
python3 - "$STAMP" <<'PY'
import os, glob, sys
from pathlib import Path
stamp = sys.argv[1]
for tag in ("nonCausal",):
    for H in (10, 13, 16, 19):
        out = []
        for m in glob.glob('benchmarks/places_to_stop/*/*/*/*/randomPN_*.lp'):
            if 'reachability' in m:
                continue
            d, b = os.path.split(m)
            name = f"reachability_{tag}_{b}" if H == 10 else f"reachability_{tag}_h{H}_{b}"
            if not os.path.exists(os.path.join(d, name)):
                out.append(f"{tag} {os.path.abspath(m)}")
        p = f"results/targets_round_{stamp}/h{H}_{tag}.tgt"
        Path(p).write_text("\n".join(out) + ("\n" if out else ""))
        print(f"    {p}: {len(out)}")
PY

echo
echo "--- 4. submit regeneration"
DEPS=""
for F in results/targets_round_${STAMP}/*.tgt; do
    N=$(wc -l < "$F")
    [ "$N" -eq 0 ] && { echo "    $(basename "$F"): nothing to do"; continue; }
    B=$(basename "$F" .tgt); H=$(echo "$B" | sed 's/h\([0-9]*\)_.*/\1/')
    if [ "$APPLY" = "1" ]; then
        JID=$(sbatch --parsable --array=0-$((N-1))%400 --mem=8G \
          --export=ALL,TARGETS_FILE="$F",HORIZON="$H",OUT_DIR=results/reach_${STAMP}_${B},FULL_HORIZON_FALLBACK=0,STEPWISE_WINDOW=1,MAX_BACKTRACKS=40 \
          running_experiments/extract_missing_reachability_direct.sbatch)
        DEPS="${DEPS}:${JID}"
        echo "    $B: $N targets -> job $JID"
    else
        echo "    would submit $B: $N targets"
    fi
done

echo
echo "--- 5. submit solving, gated on regeneration"
# afterany, not afterok: a regeneration array where a few tasks fail on genuinely
# infeasible instances still counts as finished.  afterok would leave the solving
# jobs pending forever because of a handful of nets that cannot reach the horizon.
DEP_ARG=""
[ -n "$DEPS" ] && DEP_ARG="--dependency=afterany${DEPS}"
submit () {  # solver mode horizon output
    if [ "$APPLY" = "1" ]; then
        JID=$(BENCH_ROOT=benchmarks SOLVER=$1 EXEC_MODE=$2 TIME_LP=$3 OUTPUT=$4 \
              CSV_FLUSH_EVERY=1 CSV_FSYNC=1 \
              sbatch --parsable $DEP_ARG running_experiments/turing_run_horizon_array.sbatch)
        echo "    $1 $2 h$3 -> job $JID"
    else
        echo "    would submit $1 $2 h$3"
    fi
}
submit ASP NonCausal 10 OUTPUT_compare_h10
submit SMT NonCausal 10 OUTPUT_compare_h10
for H in 13 16 19; do
    for M in Forward Causal NonCausal; do
        submit ASP $M $H OUTPUT_compare_h${H}
    done
done

echo
if [ "$APPLY" = "1" ]; then
    echo "submitted.  solving is held until regeneration finishes:"
    echo "    squeue -u $USER -o '%.12i %.14j %.9T %.20E'"
else
    echo "DRY RUN - nothing submitted.  Re-run with --apply."
fi
