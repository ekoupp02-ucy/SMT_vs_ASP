# Turing Reachability Pipeline

Use this when the repaired benchmark files are ready locally and reachability
files should be produced on Turing.

## 1. Sync the project to Turing

From the local project root:

```bash
export TURING_HOST="your_username@turing-host"
export TURING_DIR="/path/on/turing/SMT_vs_ASP"

rsync -av \
  --exclude ".git/" \
  --exclude ".idea/" \
  --exclude ".venv-z3/" \
  --exclude "__pycache__/" \
  --exclude "temp/" \
  --exclude "results_parallel/" \
  --exclude "invalid_initial_marking/" \
  ./ "$TURING_HOST:$TURING_DIR/"
```

The essential folders for reachability are:

```text
benchmarks/places_to_stop/
asp/
ProduceReachabilities/
benchmark_pipeline/
results/valid_instances_manifest.csv
results/repair_instances.csv
```

## 2. Sanity check on Turing

```bash
cd /path/on/turing/SMT_vs_ASP
python3 benchmark_pipeline/scripts/repair_instances.py \
  --results-root benchmarks/places_to_stop \
  --target-count 50 \
  --report /tmp/repair_check.csv \
  --manifest /tmp/manifest_check.csv
```

Expected:

```text
repair_rows=0
valid_instances=48000
```

## 3. Generate reachability files

Run one job per semantics:

```bash
sbatch --export=ALL,PROJECT_ROOT="$PWD",RESULTS_ROOT=benchmarks/places_to_stop,REVERSE=Forward \
  ProduceReachabilities/turing_reachability_array.sbatch

sbatch --export=ALL,PROJECT_ROOT="$PWD",RESULTS_ROOT=benchmarks/places_to_stop,REVERSE=Causal \
  ProduceReachabilities/turing_reachability_array.sbatch

sbatch --export=ALL,PROJECT_ROOT="$PWD",RESULTS_ROOT=benchmarks/places_to_stop,REVERSE=NonCausal \
  ProduceReachabilities/turing_reachability_array.sbatch
```

The explicit `RESULTS_ROOT` points the script at:

```text
benchmarks/places_to_stop
```

If clingo is not on `PATH`, add:

```bash
CLINGO_BIN=/path/to/clingo
```

to the `--export` list.

## 4. After reachability generation

Sync the produced reachability files back if you want to run comparisons locally:

```bash
rsync -av \
  "$TURING_HOST:$TURING_DIR/benchmarks/places_to_stop/" \
  benchmarks/places_to_stop/
```

For the full ASP/SMT comparison on Turing, keep the reachability files there and
run the paired solver jobs from `running_experiments/turing_run_horizon_array.sbatch`.
