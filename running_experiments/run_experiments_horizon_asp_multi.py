# ==== HPC / SLURM helpers (add near the top) ====
import os, sys, time, pathlib, hashlib
from shutil import which

import pandas as pd
from filelock import FileLock
import subprocess
import csv
import re
import collections

OUTPUT = os.environ.get("OUTPUT", "output")
RESULTS = os.environ.get("RESULTS", "results")
TEMP_ROOT = os.environ.get("RPN_TEMP_ROOT", "temp")

# Which engine to run: "ASP" (clingo) or "SMT" (PetriSMT + z3)
SOLVER = os.environ.get("SOLVER", "ASP").upper()
if SOLVER not in ("ASP", "SMT"):
    raise ValueError(f"SOLVER must be 'ASP' or 'SMT', got: {SOLVER!r}")

# Root directory that holds the experiment instances, e.g. benchmarks/places_to_stop/<value>
BENCH_ROOT = os.environ.get("BENCH_ROOT", "benchmarks")

# ---- Portability: resolve everything relative to the project root ----
# The script lives in <project_root>/running_experiments/, so project root is its parent dir.
# Override with PROJECT_ROOT if you lay things out differently.
PROJECT_ROOT = os.environ.get("PROJECT_ROOT") or os.path.dirname(
    os.path.dirname(os.path.abspath(__file__))
)


def _resolve(p):
    """Make a path absolute relative to PROJECT_ROOT (leave absolute paths untouched)."""
    return p if os.path.isabs(p) else os.path.join(PROJECT_ROOT, p)


BENCH_ROOT = _resolve(BENCH_ROOT)
# SMT side (only used when SOLVER == "SMT"); override paths via env on any machine.
SMT_ENCODER = _resolve(os.environ.get("SMT_ENCODER", "rpn_smt/PetriSMT_understanding.py"))
GENERAL_RULES = _resolve(os.environ.get("GENERAL_RULES", "asp/general_rules.lp"))
ASP_ENC_DIR   = _resolve(os.environ.get("ASP_ENC_DIR", "asp"))
Z3_BIN = os.environ.get("Z3_BIN", "z3")
# Map run mode -> the -s flag the SMT encoder expects
MODE_TO_SMT = {"Forward": "forward", "NonCausal": "noncausal", "Causal": "causal"}


# ---- fixed experiment "values" and bond types ----
def _csv_env(name, default):
    raw = os.environ.get(name, default)
    return [item.strip() for item in raw.split(",") if item.strip()]


def _int_csv_env(name, default):
    values = []
    for item in _csv_env(name, default):
        try:
            values.append(int(item))
        except ValueError as exc:
            raise ValueError(f"{name} must contain comma-separated integers, got {item!r}") from exc
    return values


VALUES = _csv_env("VALUES", "10,20,30,40,50,60,70,80,90,100,200,300,400,500,600")
BOND_TYPES = _csv_env("BOND_TYPES", "bonds,no_bonds")
configurations = _csv_env("CONFIGURATIONS", "auto")
experiments = os.environ.get("EXPERIMENT", "places_to_stop")
RULE_SETS = _csv_env(
    "RULES",
    "r1_r2_r3_r4_r5,r1_r2_r3,r1_r2_r3_r4_r5_r6,r1_r2_r3_r4_r5_r6_r7_r8_r9",
)
param = os.environ.get("PARAM", "token_types")
time_lp = int(os.environ.get("TIME_LP", "10"))
RUN_HORIZONS = (
    _int_csv_env("ASP_HORIZONS", "10,15,20,25")
    if SOLVER == "ASP"
    else [time_lp]
)
if not RUN_HORIZONS:
    raise ValueError("At least one horizon must be configured")
REQUIRE_HORIZON_REACHABILITY = (
    os.environ.get("REQUIRE_HORIZON_REACHABILITY", "1").strip().lower()
    in {"1", "true", "yes", "on"}
)
ASP_GROUND_PREFLIGHT = (
    os.environ.get("ASP_GROUND_PREFLIGHT", "0").strip().lower()
    in {"1", "true", "yes", "on"}
)

# Per-run log dir (θα δεις run.log / run.err εκεί)
OUTDIR = os.environ.get("OUTDIR")
if not OUTDIR:
    ts = time.strftime("%Y%m%d_%H%M%S")
    jid = os.environ.get("SLURM_JOB_ID", "local")
    aid = os.environ.get("SLURM_ARRAY_TASK_ID", "")
    OUTDIR = f"{RESULTS}/LOGS/{ts}_J{jid}" + (f"_A{aid}" if aid != "" else "")

SHARD_ID = int(os.environ.get("FILE_SHARD_ID", "0"))
SHARDS_TOTAL = int(os.environ.get("FILE_SHARDS_TOTAL", "1"))

MODE_TO_FILETAG = {
    "Forward": "forward",
    "NonCausal": "nonCausal",
    "Causal": "causal",
    "Backward": "backward",
}

pathlib.Path(OUTDIR).mkdir(parents=True, exist_ok=True)
if os.environ.get("REDIRECT_LOG", "1") == "1":
    sys.stdout = open(os.path.join(OUTDIR, "run.log"), "a", buffering=1)
    sys.stderr = open(os.path.join(OUTDIR, "run.err"), "a", buffering=1)

# Threads: πάρε από SLURM αν υπάρχει
SLURM_THREADS = int(os.environ.get("SLURM_CPUS_PER_TASK", os.environ.get("THREADS", "1")))
CLINGO_QUIET = os.environ.get("CLINGO_QUIET", "2")

# Clingo path: prefer PATH
CLINGO_WHICH = which("clingo")
CLINGO_EXTRA_ARGS = []




def file_has_bonds(model_path):
    """Return True if the .lp file encodes bonds."""
    try:
        with open(model_path, "r") as f:
            for line in f:
                if "holdsbonds" in line:
                    return True
    except Exception:
        pass
    return False


def network_characteristics(model_path):
    """
    Extract the structural characteristics of the RPN instance straight from the .lp:
    number of places, transitions, token types, whether it uses bonds, and the horizon.
    Engine-agnostic (same network for ASP and SMT).
    """
    places, trans, tokens = set(), set(), set()
    bonds = False
    horizon = None
    try:
        with open(model_path, "r") as f:
            for line in f:
                if "holdsbonds" in line or "tparcb(" in line or "ptarcb(" in line:
                    bonds = True
                for m in re.finditer(r"\bptarc\(([^,]+),([^,]+),([^,)]+)", line):
                    places.add(m.group(1).strip())
                    trans.add(m.group(2).strip())
                    tokens.add(m.group(3).strip())
                for m in re.finditer(r"\btparcb?\(([^,]+),([^,]+),([^,)]+)", line):
                    trans.add(m.group(1).strip())
                    places.add(m.group(2).strip())
                for m in re.finditer(r"\bholds\(([^,]+),([^,]+),", line):
                    places.add(m.group(1).strip())
                    tokens.add(m.group(2).strip())
                mt = re.search(r"\btime\(0\.\.(\d+)\)", line)
                if mt:
                    horizon = int(mt.group(1))
    except Exception as e:
        print(f"[net-chars] could not parse {model_path}: {e}", flush=True)
    return {
        "places": len(places),
        "transitions": len(trans),
        "token_types": len(tokens),
        "bonds": int(bonds),
        "horizon": horizon,
    }


def extract_stats_from_output(output_text: str) -> dict:
    """
    Parse clingo --stats output like:

      Atoms        : 2337
      Rules        : 4365     (Original: 4221)
      Variables    : 1549     (Eliminated:    0 Frozen:   70)

    Also handles 'Time : 0.026s ...' etc.
    """
    if isinstance(output_text, bytes):
        output_text = output_text.decode("utf-8", errors="ignore")

    stats = {}

    def first_number(s: str):
        m = re.search(r"([0-9][0-9,]*\.?[0-9]*)", s)
        if not m:
            return None
        return float(m.group(1).replace(",", ""))

    for line in output_text.splitlines():
        l = line.strip()
        if ":" in l:
            left, right = l.split(":", 1)
            key = left.strip().lower().replace(" ", "_").replace("-", "_")

            # main value
            val = first_number(right)
            if val is not None:
                stats[key] = val

            # also capture parenthesized sub-stats (e.g., Eliminated, Frozen, Original)
            # "(Eliminated:    0 Frozen:   70)" etc.
            for m in re.finditer(r"([A-Za-z][A-Za-z _-]*)\s*:\s*([0-9][0-9,]*\.?[0-9]*)", right):
                subk = m.group(1).strip().lower().replace(" ", "_").replace("-", "_")
                subv = float(m.group(2).replace(",", ""))
                stats[subk] = subv

    return stats


def _get_eliminated(stats: dict):
    """
    Your output has Eliminated inside 'Variables' parentheses, so after the parser above,
    stats['eliminated'] should exist.
    """
    for k in ("eliminated", "eliminated_vars", "eliminated_variables"):
        if k in stats:
            return stats.get(k)
    return None



def save_grounded_program(model_file, reachability, grounded_output_file):
    """Generate and save the grounded program to a file."""
    cmd = [clingo_Path, "--text", *CLINGO_EXTRA_ARGS, model_file, mlp, reachability]
    print(" ".join(cmd), flush=True)
    try:
        env = os.environ.copy()

        process = subprocess.run(
            cmd,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            timeout=300,
            env=env,
        )
        print("GROUND returncode:", process.returncode, flush=True)
        print("GROUND stderr:", process.stderr.decode("utf-8", errors="ignore")[:400], flush=True)
        print("GROUND stdout size:", len(process.stdout), flush=True)
        with open(grounded_output_file, "w") as f:
            f.write(process.stdout.decode("utf-8", errors="ignore"))

        print(f"Grounded program saved to: {grounded_output_file}", flush=True)
        return True

    except Exception as e:
        print(f"Error generating grounded program: {e}", flush=True)
        return False


def extract_atoms_from_line(line):
    """Extract individual atoms from a line of grounded program."""
    atoms = []
    line = line.replace(":-", ",").replace(".", "")
    parts = re.split(r"[,;]", line)
    for part in parts:
        part = part.strip()
        if part and not part.startswith("not ") and "(" in part:
            atoms.append(part)
    return atoms


def extract_predicate_info(atom):
    """Extract predicate name and arity from an atom."""
    try:
        match = re.match(r"([a-zA-Z_][a-zA-Z0-9_]*)\((.*)\)$", atom.strip())
        if match:
            pred_name = match.group(1)
            args = match.group(2)
            if args.strip():
                arity = len([arg.strip() for arg in args.split(",") if arg.strip()])
            else:
                arity = 0
            return pred_name, arity
    except:
        pass
    return None


def analyze_grounded_file(grounded_file_path):
    """Analyze a grounded file to extract statistics about atoms and predicates."""
    if not os.path.exists(grounded_file_path):
        print(f"Grounded file not found: {grounded_file_path}", flush=True)
        return None

    stats = {
        "total_atoms": 0,
        "unique_predicates": set(),
        "predicate_counts": collections.defaultdict(int),
        "fact_count": 0,
        "rule_count": 0,
        "constraint_count": 0,
        "atom_arities": collections.defaultdict(int),
        "sample_atoms": [],
        "atom_counts": collections.defaultdict(int),
        "place_occurrences": collections.defaultdict(int),
        "transition_occurrences": collections.defaultdict(int),
        "token_occurrences": collections.defaultdict(int),
    }

    try:
        with open(grounded_file_path, "r") as f:
            content = f.read()

        lines = content.strip().split("\n")

        for line in lines:
            line = line.strip()
            if not line or line.startswith("%"):
                continue

            if line.startswith(":-"):
                stats["constraint_count"] += 1
            elif line.endswith("."):
                if ":-" in line:
                    stats["rule_count"] += 1
                else:
                    stats["fact_count"] += 1

            atoms_in_line = extract_atoms_from_line(line)
            for atom in atoms_in_line:
                stats["total_atoms"] += 1
                stats["atom_counts"][atom] += 1

                predicate_info = extract_predicate_info(atom)
                if predicate_info:
                    pred_name, arity = predicate_info
                    stats["unique_predicates"].add(pred_name)
                    stats["predicate_counts"][pred_name] += 1
                    stats["atom_arities"][f"{pred_name}/{arity}"] += 1

                    match = re.match(r"[^\(]+\((.*)\)$", atom.strip())
                    if match:
                        args = [a.strip() for a in match.group(1).split(",") if a.strip()]
                    else:
                        args = []

                    if pred_name == "place" and args:
                        stats["place_occurrences"][args[0]] += 1
                    elif pred_name in ("trans", "transition") and args:
                        stats["transition_occurrences"][args[0]] += 1
                    elif pred_name == "token" and args:
                        stats["token_occurrences"][args[0]] += 1

                    if len(stats["sample_atoms"]) < 100:
                        stats["sample_atoms"].append(atom)

    except Exception as e:
        print(f"Error analyzing grounded file: {e}", flush=True)
        return None

    stats["unique_predicate_count"] = len(stats["unique_predicates"])
    stats["unique_predicates"] = list(stats["unique_predicates"])
    return stats


def save_grounding_analysis(analysis_results, output_file):
    """Save grounding analysis results to a CSV file."""
    with open(output_file, "w", newline="") as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(
            [
                "Parameter_Count",
                "Filename",
                "Total_Atoms",
                "Unique_Predicates",
                "Fact_Count",
                "Rule_Count",
                "Constraint_Count",
                "Top_Predicates",
                "Atom_Counts",
                "Place_Occurrences",
                "Transition_Occurrences",
                "Token_Occurrences",
            ]
        )
        for result in analysis_results:
            top_predicates = sorted(
                result["stats"]["predicate_counts"].items(),
                key=lambda x: x[1],
                reverse=True,
            )[:5]
            top_pred_str = "; ".join(f"{pred}:{count}" for pred, count in top_predicates)
            writer.writerow(
                [
                    result["parameter_count"],
                    result["filename"],
                    result["stats"]["total_atoms"],
                    result["stats"]["unique_predicate_count"],
                    result["stats"]["fact_count"],
                    result["stats"]["rule_count"],
                    result["stats"]["constraint_count"],
                    top_pred_str,
                    "; ".join(f"{k}:{v}" for k, v in result["stats"]["atom_counts"].items()),
                    "; ".join(f"{k}:{v}" for k, v in result["stats"]["place_occurrences"].items()),
                    "; ".join(f"{k}:{v}" for k, v in result["stats"]["transition_occurrences"].items()),
                    "; ".join(f"{k}:{v}" for k, v in result["stats"]["token_occurrences"].items()),
                ]
            )


def replace_last_literal(line: str, new_time: int) -> str:
    pattern = re.compile(
        r'(?P<fun>\w+)'
        r'(?P<pre>\(\s*(?:[^(),]*,\s*)*)'
        r'(?P<last>[^(),\s]+)'
        r'(?P<close>\))'
    )

    def repl(m: re.Match) -> str:
        return f"{m.group('fun')}{m.group('pre')}{new_time}{m.group('close')}"

    return pattern.sub(repl, line)


def temp_reachability_file(reachability_file, new_time):
    jid = os.environ.get("SLURM_JOB_ID", "local")
    aid = os.environ.get("SLURM_ARRAY_TASK_ID", "na")
    os.makedirs(TEMP_ROOT, exist_ok=True)

    reach_hash = hashlib.sha1(os.path.abspath(reachability_file).encode("utf-8")).hexdigest()[:10]
    temp_file = os.path.join(TEMP_ROOT, f"reach_{jid}_{aid}_{os.getpid()}_{reach_hash}_{new_time}.lp")

    with open(reachability_file, "r") as f_in, open(temp_file, "w") as f_out:
        for line in f_in:
            m = re.search(r"time\(0\.\.(\d+)\)\.", line)
            h = re.search(r"history\(0\.\.(\d+)\)\.", line)
            if m:
                f_out.write(f"time(0..{new_time}).\n")
            elif h:
                f_out.write(f"history(0..{new_time}).\n")
            else:
                f_out.write(replace_last_literal(line, new_time))

    return temp_file


def reachability_upper_bound(reachability_file):
    try:
        with open(reachability_file, "r") as f:
            for line in f:
                m = re.search(r"\btime\(0\.\.(\d+)\)\.", line)
                if m:
                    return int(m.group(1))
    except Exception as e:
        print(f"[reachability] could not read time bound from {reachability_file}: {e}", flush=True)
    return None


def reachability_for_horizon(reachability_file, horizon):
    if SOLVER != "ASP":
        return reachability_file, False

    current_bound = reachability_upper_bound(reachability_file)
    if current_bound is None:
        return reachability_file, False

    # Current generated reachability files use TIME_LP=10 -> time/history 0..11.
    # Keep that offset so reported horizon 10 remains exactly the old experiment.
    target_time = horizon + (current_bound - time_lp)
    if current_bound == target_time:
        return reachability_file, False
    return temp_reachability_file(reachability_file, target_time), True


def reachability_path_for_horizon(experiment_folder, tag, filename, horizon):
    horizon_path = f"{experiment_folder}/reachability_{tag}_h{horizon}_{filename}"
    if os.path.exists(horizon_path):
        return horizon_path, False

    if REQUIRE_HORIZON_REACHABILITY:
        print(f"[reachability] missing required horizon-specific file: {horizon_path}", flush=True)
        return horizon_path, False

    base_path = f"{experiment_folder}/reachability_{tag}_{filename}"
    return reachability_for_horizon(base_path, horizon)


def model_lp_files(experiment_folder):
    lp_files = [f for f in sorted(os.listdir(experiment_folder)) if f.endswith(".lp")]
    lp_files = [
        f for f in lp_files
        if "reachability" not in f and "ground" not in f and "_dont_use" not in f
    ]
    return [f for i, f in enumerate(lp_files) if i % SHARDS_TOTAL == SHARD_ID]


def run_grounding_only_stats(model_file: str, reachability: str, time_limit: int):
    """
    Ground-only to capture Rules/Atoms even if solving fails.
    Tries --mode=gringo; falls back to --text if unsupported.
    Returns: (ok: bool, stats: dict, err_tail: str)
    """
    # Try mode=gringo first
    cmd1 = [clingo_Path, "--stats", "--mode=gringo", *CLINGO_EXTRA_ARGS, model_file, mlp, reachability]
    try:
        p = subprocess.run(
            cmd1,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=max(60, min(600, time_limit)),
        )
        combined = (p.stdout or "") + "\n" + (p.stderr or "")
        stats = extract_stats_from_output(combined)

        # If mode=gringo is unsupported, clingo typically complains in stderr
        if ("unknown" in (p.stderr or "").lower() and "mode" in (p.stderr or "").lower()) or p.returncode != 0:
            # Fall back to --text grounding (very widely supported)
            cmd2 = [clingo_Path, "--stats", "--text", *CLINGO_EXTRA_ARGS, model_file, mlp, reachability]
            p2 = subprocess.run(
                cmd2,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
                timeout=max(60, min(600, time_limit)),
            )
            combined2 = (p2.stdout or "") + "\n" + (p2.stderr or "")
            stats2 = extract_stats_from_output(combined2)
            ok2 = (p2.returncode == 0)
            return ok2, stats2, (combined2[-800:] if not ok2 else "")

        ok = (p.returncode == 0)
        return ok, stats, (combined[-800:] if not ok else "")
    except subprocess.TimeoutExpired:
        return False, {}, "GROUND_TIMEOUT"
    except Exception as e:
        return False, {}, f"GROUND_EXCEPTION: {e}"


def run_solving_stats(model_file: str, reachability: str, time_limit: int, models_limit: int):
    """
    Solve and capture stats + SAT/UNSAT/TIMEOUT/ERROR.
    Returns: (ok: bool, stats: dict, status: str, err_tail: str)
    """
    threads = SLURM_THREADS
    cmd = CLINGO_CMD.format(
        time_limit,
        model_file,
        reachability,
        configuration,
        models_limit,
        threads=threads,
        quiet=CLINGO_QUIET,
    )

    try:
        p = subprocess.run(
            cmd.split(),
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=time_limit + 10,
        )
    except subprocess.TimeoutExpired:
        return False, {}, "TIMEOUT", "SOLVE_TIMEOUT"
    except Exception as e:
        return False, {}, "ERROR", f"SOLVE_EXCEPTION: {e}"

    combined = (p.stdout or "") + "\n" + (p.stderr or "")
    stats = extract_stats_from_output(combined)

    models = int(stats.get("models", 0) or 0)
    out_upper = (p.stdout or "").upper()

    if "UNSATISFIABLE" in out_upper:
        status = "UNSAT"
    elif "SATISFIABLE" in out_upper or models > 0:
        status = "SAT"
    else:
        status = "ERROR" if p.returncode != 0 else "UNKNOWN"

    ok = (p.returncode == 0) or (status in ("SAT", "UNSAT"))
    err_tail = "" if ok else combined[-800:]
    return ok, stats, status, err_tail

def _result(prep=None, solve=None, total=None, models=None, horizon=-1,
            status="UNKNOWN", failphase=""):
    return {
        "prep_time": prep,
        "solve_time": solve,
        "total_time": total,
        "models": models,
        "horizon": horizon,
        "status": status,
        "failphase": failphase,
    }


def run_clingo(model_file, time_limit, reachability, models_limit, grounded_file_unused, horizon):
    """
    Run clingo (grounding + solving) and return a unified result dict.
    Time split comes from clingo's own report: total 'Time' and the 'Solving' sub-stat,
    so prep_time = total - solving (grounding), solve_time = solving.
    Horizon records the requested experiment horizon for every status.
    """
    # ---- Optional Phase 1: ground-only stats.
    # This is intentionally non-fatal for benchmark results: dumping/capturing the
    # grounded program can fail or time out on instances that the normal clingo
    # solve still handles. Ground-size data should be collected in a separate
    # audit pass, not used as a gate for SAT/UNSAT/TIMEOUT measurements.
    if ASP_GROUND_PREFLIGHT:
        g_ok, g_stats, g_err = run_grounding_only_stats(model_file, reachability, time_limit)
        if not g_ok:
            print(f"[GROUND WARN] {model_file} :: {g_err}", flush=True)

    # ---- Phase 2: full solve (this is the timed run)
    s_ok, s_stats, status, s_err = run_solving_stats(model_file, reachability, time_limit, models_limit)

    if status == "TIMEOUT":
        return _result(horizon=horizon, status="TIMEOUT", failphase="SOLVE")

    if not s_ok and status not in ("SAT", "UNSAT"):
        print(f"[SOLVE FAIL] {model_file} :: {s_err}", flush=True)
        return _result(horizon=horizon, status="FAILED", failphase="SOLVE")

    total = s_stats.get("time")
    solve = s_stats.get("solving")
    prep = None
    if total is not None and solve is not None:
        prep = round(max(0.0, total - solve), 6)
    return _result(
        prep=prep,
        solve=solve,
        total=total,
        models=s_stats.get("models"),
        horizon=horizon,
        status=status,
        failphase="",
    )


def run_smt(model_file, time_limit, reachability, mode, horizon):
    """
    SMT counterpart of run_clingo: translate the instance to SMT-LIB with the
    PetriSMT encoder (prep_time), then solve with z3 (solve_time). Same dict shape.
    Uses the SAME model + reachability + horizon as the ASP side for a fair comparison.
    """
    smt_mode = MODE_TO_SMT.get(mode)
    if smt_mode is None:
        return _result(horizon=horizon, status="FAILED", failphase="MODE")

    jid = os.environ.get("SLURM_JOB_ID", "local")
    aid = os.environ.get("SLURM_ARRAY_TASK_ID", "na")
    os.makedirs(TEMP_ROOT, exist_ok=True)
    smt_out = os.path.join(TEMP_ROOT, f"smt_{jid}_{aid}_{os.path.basename(model_file)}.smt2")

    def cleanup_smt_out():
        if os.environ.get("KEEP_SMT") == "1":
            return
        try:
            if os.path.exists(smt_out):
                os.remove(smt_out)
        except OSError as e:
            print(f"[SMT CLEANUP WARN] {smt_out} :: {e}", flush=True)

    # ---- Phase 1: translate (model + reachability/goal + general rules)
    cmd_tr = [
        sys.executable, SMT_ENCODER, model_file, reachability, GENERAL_RULES,
        "-s", smt_mode, "-o", smt_out,
    ]
    t0 = time.perf_counter()
    try:
        p = subprocess.run(cmd_tr, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                           text=True, timeout=time_limit + 10)
    except subprocess.TimeoutExpired:
        return _result(horizon=horizon, status="TIMEOUT", failphase="TRANSLATE")
    except Exception as e:
        print(f"[SMT TRANSLATE EXC] {model_file} :: {e}", flush=True)
        return _result(horizon=horizon, status="FAILED", failphase="TRANSLATE")
    prep = round(time.perf_counter() - t0, 6)

    if p.returncode != 0 or not os.path.exists(smt_out):
        print(f"[SMT TRANSLATE FAIL] {model_file} :: {(p.stderr or '')[-400:]}", flush=True)
        cleanup_smt_out()
        return _result(prep=prep, horizon=horizon, status="FAILED", failphase="TRANSLATE")

    # ---- Phase 2: solve with z3
    t1 = time.perf_counter()
    try:
        z = subprocess.run([Z3_BIN, smt_out], stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                           text=True, timeout=time_limit + 10)
    except subprocess.TimeoutExpired:
        cleanup_smt_out()
        return _result(prep=prep, horizon=horizon, status="TIMEOUT", failphase="SOLVE")
    except Exception as e:
        print(f"[SMT SOLVE EXC] {model_file} :: {e}", flush=True)
        cleanup_smt_out()
        return _result(prep=prep, horizon=horizon, status="FAILED", failphase="SOLVE")
    solve = round(time.perf_counter() - t1, 6)
    cleanup_smt_out()

    out = (z.stdout or "").lower()
    if "unsat" in out:
        status, models = "UNSAT", 0
    elif "sat" in out:
        status, models = "SAT", 1
    else:
        print(f"[SMT UNKNOWN] {model_file} :: {(z.stdout or z.stderr or '')[-300:]}", flush=True)
        return _result(prep=prep, solve=solve, total=round(prep + solve, 6),
                       horizon=horizon, status="UNKNOWN", failphase="SOLVE")

    return _result(prep=prep, solve=solve, total=round(prep + solve, 6),
                   models=models, horizon=horizon, status=status, failphase="")


def run_instance(model_file, time_limit, reachability, models_limit, horizon):
    """Dispatch to the engine selected by SOLVER and return the unified result dict."""
    if SOLVER == "SMT":
        return run_smt(model_file, time_limit, reachability, Execution_mode, horizon)
    return run_clingo(model_file, time_limit, reachability, models_limit, None, horizon)


def run_experiments_with_averages(
    experiment_folder,
    output_csv,
    bond,
    grounding_analysis_csv,
    parameter,
    param_value,
    lp_time,
    run_horizons=None,
):
    """
    Run experiments and write detailed per-instance CSV + (optional) grounding analysis.
    """
    os.makedirs(os.path.dirname(output_csv), exist_ok=True)
    grounding_results = []
    run_horizons = RUN_HORIZONS if run_horizons is None else list(run_horizons)

    with open(output_csv, "w", newline="") as csvfile:
        writer = csv.writer(csvfile)
        flush_every = int(os.environ.get("CSV_FLUSH_EVERY", "25"))
        fsync_csv = os.environ.get("CSV_FSYNC", "0").strip().lower() in {"1", "true", "yes", "on"}
        rows_since_flush = 0
        header = [
            "Count",
            "Filename",
            "Places",
            "Transitions",
            "TokenTypes",
            "Bonds",
            "Solver",
            "Mode",
            "Horizon",
            "Status",
            "PrepTime(s)",
            "SolveTime(s)",
            "TotalTime(s)",
        ]
        writer.writerow(header)

        lp_files = model_lp_files(experiment_folder)

        print(lp_files, flush=True)
        if not lp_files:
            print(f"Warning: No .lp files found in {experiment_folder}", flush=True)
            return

        total_files = len(lp_files)
        for idx, file in enumerate(lp_files, start=1):
            print(f"Processing file {idx}/{total_files}: {file}", flush=True)
            model_path = os.path.join(experiment_folder, file)
            filename = os.path.basename(model_path)
            tag = MODE_TO_FILETAG[Execution_mode]

            try:
                nc = network_characteristics(model_path)
                for horizon in run_horizons:
                    run_reachability_path, is_temp_reachability = reachability_path_for_horizon(
                        experiment_folder, tag, filename, horizon
                    )
                    print(f"Processing horizon {horizon}: {run_reachability_path}", flush=True)
                    try:
                        res = run_instance(
                            model_path,
                            time_limit,
                            run_reachability_path,
                            models_limit,
                            horizon,
                        )

                        writer.writerow(
                            [
                                param_value,
                                file,
                                nc["places"],
                                nc["transitions"],
                                nc["token_types"],
                                nc["bonds"],
                                SOLVER,
                                Execution_mode,
                                res["horizon"],
                                res["status"],
                                res["prep_time"],
                                res["solve_time"],
                                res["total_time"],
                            ]
                        )
                        rows_since_flush += 1
                        if flush_every <= 1 or rows_since_flush >= flush_every:
                            csvfile.flush()
                            if fsync_csv:
                                os.fsync(csvfile.fileno())
                            rows_since_flush = 0
                    finally:
                        if is_temp_reachability and os.path.exists(run_reachability_path):
                            os.remove(run_reachability_path)

            except Exception as e:
                print(f"Error processing {file}: {str(e)}", flush=True)

        csvfile.flush()
        if fsync_csv:
            os.fsync(csvfile.fileno())

    # If you later re-enable your grounded-program analysis, keep this.
    # Right now grounding_results stays empty (same as your current commented-out section).
    if grounding_results:
        save_grounding_analysis(grounding_results, grounding_analysis_csv)
        print(f"Grounding analysis saved to: {grounding_analysis_csv}", flush=True)


def create_folders(configuration):
    if not os.path.exists(f"{OUTPUT}/"):
        os.makedirs(f"{OUTPUT}/")
    if not os.path.exists(f"{OUTPUT}/{configuration}"):
        os.makedirs(f"{OUTPUT}/{configuration}")


def run(
    experiment_folder,
    experiments,
    parameter,
    value,
    allowed_bonds,
    configuration,
    lp_time,
):
    """
    Run all RULE_SETS for a single 'value' (10/20/30) and a subset of bonds.
    allowed_bonds is a list like ["bonds"] or ["no_bonds"].
    """
    create_folders(configuration)

    for rules in RULE_SETS:
        rules_path = os.path.join(experiment_folder, rules)
        if not os.path.isdir(rules_path):
            continue

        for bond in sorted(os.listdir(rules_path)):
            if allowed_bonds is not None and bond not in allowed_bonds:
                continue

            path = f"{OUTPUT}/{SOLVER}/{configuration}/{experiments}/{Execution_mode}/{value}/{rules}/{bond}"
            os.makedirs(path, exist_ok=True)

            bonds_path = os.path.join(rules_path, bond)
            for param_value in sorted(os.listdir(bonds_path)):
                param_path = os.path.join(bonds_path, param_value)
                if not os.path.isdir(param_path):
                    continue

                m = re.search(r"(\d+)$", param_value)  # last number at end of folder name
                if not m:
                    print(f"[skip] param folder without trailing number: {param_path}", flush=True)
                    continue

                param_value_int = int(m.group(1))
                print(f"[param] found param folder: {param_value}", flush=True)

                for horizon in RUN_HORIZONS:
                    detailed_output_csv = (
                        f"{path}/{parameter}_{param_value_int}_{bond}_h{horizon}_performance_detailed.csv"
                    )
                    grounding_analysis_csv = (
                        f"{path}/{parameter}_{param_value_int}_{bond}_h{horizon}_grounding_analysis.csv"
                    )
                    lock_file = detailed_output_csv + ".write.lock"

                    with FileLock(lock_file):
                        if not os.path.exists(detailed_output_csv) or os.path.getsize(detailed_output_csv) == 0:
                            run_experiments_with_averages(
                                param_path,
                                detailed_output_csv,
                                bond,
                                grounding_analysis_csv,
                                parameter,
                                param_value_int,
                                lp_time,
                                run_horizons=[horizon],
                            )
                        else:
                            fill_incompleted_files(
                                param_path,
                                detailed_output_csv,
                                bond,
                                grounding_analysis_csv,
                                parameter,
                                param_value_int,
                                lp_time,
                                run_horizons=[horizon],
                            )


    # Ground files only exist for the ASP path; cleanup is best-effort and must not
    # break portability if the helper or directory is absent on another machine.
    if SOLVER == "ASP":
        try:
            from scripts import delete_grounds
            delete_grounds.delete_ground_lp_files(BENCH_ROOT)
        except Exception as e:
            print(f"[cleanup] skipped ground-file cleanup: {e}", flush=True)
    print("Experiments completed successfully!", flush=True)


def fill_incompleted_files(
    experiment_folder,
    incomplete_csv,
    bond,
    grounding_analysis_csv,
    parameter,
    param_value,
    lp_time,
    run_horizons=None,
):
    """
    Run missing experiments and append them to existing CSV.
    """
    df = pd.read_csv(incomplete_csv)
    run_horizons = RUN_HORIZONS if run_horizons is None else list(run_horizons)
    completed_statuses = {"SAT", "UNSAT", "TIMEOUT", "UNKNOWN"}

    if "Filename" not in df.columns and "File" in df.columns:
        df = df.rename(columns={"File": "Filename"})

    def is_completed_status(value):
        return str(value).strip().upper() in completed_statuses

    def row_key(row):
        horizon = row.get("Horizon", time_lp)
        if pd.isna(horizon):
            horizon = time_lp
        return str(row["Filename"]), int(horizon)

    if "Horizon" in df.columns:
        df["Horizon"] = pd.to_numeric(df["Horizon"], errors="coerce")
        status_values = df["Status"] if "Status" in df.columns else pd.Series([""] * len(df), index=df.index)
        existing_runs = {
            row_key(row)
            for _, row in df.iterrows()
            if pd.notna(row.get("Horizon", time_lp))
            and is_completed_status(status_values.loc[row.name])
        }
    else:
        existing_runs = {
            (str(filename), time_lp)
            for filename, status in zip(
                df["Filename"].astype(str),
                df["Status"] if "Status" in df.columns else pd.Series([""] * len(df)),
            )
            if is_completed_status(status)
        }

    lp_files = model_lp_files(experiment_folder)
    missing_runs = [
        (file, horizon)
        for file in lp_files
        for horizon in run_horizons
        if (file, horizon) not in existing_runs
    ]

    if not missing_runs:
        print(f"No missing files for {incomplete_csv}", flush=True)
        return

    new_rows = []
    total_runs = len(missing_runs)

    for idx, (file, horizon) in enumerate(missing_runs, start=1):
        print(f"[fill] {idx}/{total_runs}: {file} horizon={horizon}", flush=True)

        model_path = os.path.join(experiment_folder, file)
        filename = os.path.basename(model_path)
        tag = MODE_TO_FILETAG[Execution_mode]

        try:
            nc = network_characteristics(model_path)
            run_reachability_path, is_temp_reachability = reachability_path_for_horizon(
                experiment_folder, tag, filename, horizon
            )
            try:
                res = run_instance(
                    model_path,
                    time_limit,
                    run_reachability_path,
                    models_limit,
                    horizon,
                )

                row = {
                    "Count": param_value,
                    "Filename": file,
                    "Places": nc["places"],
                    "Transitions": nc["transitions"],
                    "TokenTypes": nc["token_types"],
                    "Bonds": nc["bonds"],
                    "Solver": SOLVER,
                    "Mode": Execution_mode,
                    "Horizon": res["horizon"],
                    "Status": res["status"],
                    "PrepTime(s)": res["prep_time"],
                    "SolveTime(s)": res["solve_time"],
                    "TotalTime(s)": res["total_time"],
                }
                new_rows.append(row)
            finally:
                if is_temp_reachability and os.path.exists(run_reachability_path):
                    os.remove(run_reachability_path)

        except Exception as e:
            print(f"Error processing {file} horizon={horizon}: {str(e)}", flush=True)

    if new_rows:
        new_df = pd.DataFrame(new_rows)
        rerun_pairs = {
            (str(row["Filename"]), int(row["Horizon"]))
            for row in new_rows
        }

        if "Status" in df.columns:
            stale_mask = df.apply(
                lambda row: row_key(row) in rerun_pairs and not is_completed_status(row["Status"]),
                axis=1,
            )
            removed = int(stale_mask.sum())
            df = df.loc[~stale_mask].copy()
        else:
            removed = 0

        combined_df = pd.concat([df, new_df], ignore_index=True)
        combined_df.to_csv(incomplete_csv, index=False)
        print(
            f"Saved {len(new_rows)} new rows to {incomplete_csv}; "
            f"removed {removed} stale incomplete rows",
            flush=True,
        )


def main(experiments, configurations, param, t_l, m_l, lp_t, value_to_run, bond_to_run):
    global clingo_Path
    global mlp
    global CLINGO_CMD
    global CLINGO_EXTRA_ARGS
    global configuration
    global time_limit
    global models_limit
    global Execution_mode

    import platform

    clingo_Path = os.environ.get("CLINGO_BIN") or CLINGO_WHICH or which("clingo")
    if not clingo_Path:
        raise FileNotFoundError("Could not find clingo. Set CLINGO_BIN or add clingo to PATH.")

    if Execution_mode == "Forward":
        mlp = os.path.join(ASP_ENC_DIR, "forwardCycles.lp")
        CLINGO_EXTRA_ARGS = []
    elif Execution_mode == "NonCausal":
        mlp = os.path.join(ASP_ENC_DIR, "nonCausalCycles.lp")
        CLINGO_EXTRA_ARGS = ["-c", "avoid_immediate_reverse=0"]
    elif Execution_mode == "Causal":
        mlp = os.path.join(ASP_ENC_DIR, "causalCycles.lp")
        CLINGO_EXTRA_ARGS = ["-c", "avoid_immediate_reverse=0"]
#    elif Execution_mode == "Backward":
#        mlp = os.path.join(ASP_ENC_DIR, "backwardCycles.lp")
    else:
        raise ValueError(f"Unknown Execution_mode: {Execution_mode}")

    # IMPORTANT: CLINGO_CMD includes mlp, so run_solving_stats only needs model + reachability
    CLINGO_CMD = (
        clingo_Path
        + " --stats --quiet={quiet} "
        + " ".join(CLINGO_EXTRA_ARGS)
        + " -t {threads} --time-limit={} {} "
        + mlp
        + " {} --configuration={} --models={}"
    )

    time_limit = t_l
    models_limit = m_l
    lp_time = lp_t

    exp_path = os.path.join(BENCH_ROOT, experiments)

    all_values = [v for v in VALUES if os.path.isdir(os.path.join(exp_path, v))]
    if value_to_run not in all_values:
        print(f"[main] value {value_to_run} not found in {exp_path}, nothing to do.", flush=True)
        return

    print(f"[task] value={value_to_run} bond={bond_to_run} Execution_mode={Execution_mode}", flush=True)

    experiment_folder = os.path.join(BENCH_ROOT, experiments, value_to_run)

    for cfg in configurations:
        configuration = cfg
        run(
            experiment_folder,
            experiments,
            param,
            value_to_run,
            [bond_to_run],
            configuration,
            lp_time,
        )


if __name__ == "__main__":


    value_to_run = os.environ.get("VALUE_TO_RUN")
    bond_to_run = os.environ.get("BOND_TO_RUN")
    if not value_to_run or not bond_to_run:
        task_id = int(os.environ.get("SLURM_ARRAY_TASK_ID", "0"))
        total_combos = len(VALUES) * len(BOND_TYPES)  # 6
        if task_id >= total_combos:
            print(f"[main] SLURM_ARRAY_TASK_ID={task_id} >= total_combos={total_combos}, exiting.", flush=True)
            sys.exit(0)
        value_to_run = VALUES[task_id // len(BOND_TYPES)]
        bond_to_run = BOND_TYPES[task_id % len(BOND_TYPES)]

    # choose mode from env (defaults to Forward)
    Execution_mode = os.environ.get("EXEC_MODE", "Forward")

    main(
        experiments,
        configurations,
        param,
        t_l=2000,
        m_l=int(os.environ.get("MODELS_LIMIT", "1")),
        lp_t=time_lp,
        value_to_run=value_to_run,
        bond_to_run=bond_to_run,
    )
