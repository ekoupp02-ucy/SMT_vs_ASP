import os
import re
import uuid
import csv
import json
import subprocess
import tempfile
import shlex
from pathlib import Path
from filelock import FileLock
#from matplotlib.sphinxext.plot_directive import out_of_date

#from benchmark_pipeline.run_experiments_horizon_11 import RESULTS
from step_by_step_grounding_sliding_window import step_by_step_grounding
import validate_reachability as vr


RESULTS_DIR = os.environ.get("RESULTS", "RESULTS_full")
GENERATOR_ROOT = Path(os.environ.get("GENERATOR_ROOT", "RandomPetriNetsGenerator"))
FAILURE_LOG = os.environ.get("REACHABILITY_FAILURE_LOG", "results/reachability_failures.csv")
TEMP_ROOT = os.environ.get("RPN_TEMP_ROOT", os.path.join("results_parallel"))
REACHABILITY_VALIDATION = os.environ.get("REACHABILITY_VALIDATION", "structural").strip().lower()
TRACE_VALIDATION = os.environ.get("TRACE_VALIDATION", "0").strip().lower() in {"1", "true", "yes", "on"}
REVERSE_RELAX_ON_FAILURE = (
    os.environ.get(
        "REVERSE_RELAX_ON_FAILURE",
        os.environ.get("NONCAUSAL_RELAX_ON_FAILURE", "1"),
    ).strip().lower()
    in {"1", "true", "yes", "on"}
)
MODE_TO_ENCODING = {
    "forward": "forwardCycles.lp",
    "nonCausal": "nonCausalCycles.lp",
    "causal": "causalCycles.lp",
    "backward": "backwardCycles.lp",
}
# -------------------------
# Helpers
# -------------------------


def reachability_generation_policies(execution_mode):
    policies = [("strict", [])]
    if execution_mode in {"causal", "nonCausal"} and REVERSE_RELAX_ON_FAILURE:
        policies.append(("relaxed", ["-c", "avoid_immediate_reverse=0"]))
    return policies


def make_temp_dir(prefix="reach"):
    unique_id = uuid.uuid4().hex[:8]
    result_dir = os.path.join(TEMP_ROOT, f"{prefix}_{unique_id}")
    os.makedirs(result_dir, exist_ok=True)
    return result_dir



def iter_lp_files_new_layout(root, values, rules, include_bonds=True, include_no_bonds=True):
    """
    Walks directories like:
      RandomPetriNetsGeneratorSingleTokenV1/RESULTS/<experiment>/<value>/<rule>/<bonds|no_bonds>/(max_bonds_X/)?/<param_folder>/randomPN_*.lp
    and yields absolute lp paths.
    """

    if not os.path.isdir(root):
        print(f"[ERROR] Results root does not exist: {root}")
        return

    for exp_value in sorted(os.listdir(root)):
        if values and exp_value not in values:
            continue

        for rule in rules:
            rule_dir = os.path.join(root, exp_value, rule)
            if not os.path.isdir(rule_dir):
                continue

            modes = []
            if include_bonds: modes.append("bonds")
            if include_no_bonds: modes.append("no_bonds")

            for mode in modes:
                mode_dir = os.path.join(rule_dir, mode)
                if not os.path.isdir(mode_dir):
                    continue

                # mode_dir may contain:
                #   - param folders directly (old layout)
                #   - max_bonds_*/ (new layout for bonds)
                children = sorted(os.listdir(mode_dir))
                if any(c.startswith("max_bonds_") for c in children):
                    maxbond_dirs = [c for c in children if c.startswith("max_bonds_")]
                    for mb in maxbond_dirs:
                        mb_dir = os.path.join(mode_dir, mb)
                        for param_folder in sorted(os.listdir(mb_dir)):
                            pf = os.path.join(mb_dir, param_folder)
                            if not os.path.isdir(pf):
                                continue
                            for fn in sorted(os.listdir(pf)):
                                if fn.endswith(".lp") and "ground" not in fn and "reachability" not in fn and not fn.endswith("_dont_use.lp"):
                                    yield os.path.join(pf, fn)
                else:
                    # old layout: param folders directly
                    for param_folder in children:
                        pf = os.path.join(mode_dir, param_folder)
                        if not os.path.isdir(pf):
                            continue
                        for fn in sorted(os.listdir(pf)):
                            if fn.endswith(".lp") and "ground" not in fn and "reachability" not in fn and not fn.endswith("_dont_use.lp"):
                                yield os.path.join(pf, fn)


def shard_filter(items, shard_id, shards_total):
    """Keep items whose index mod shards_total == shard_id."""
    for idx, item in enumerate(items):
        if idx % shards_total == shard_id:
            yield item


def reachability_filename(model_path, execution_mode, horizon=None):
    folder = os.path.dirname(model_path)
    base = os.path.basename(model_path)

    if horizon is not None and int(horizon) != 10:
        return os.path.join(folder, f"reachability_{execution_mode}_h{horizon}_{base}")
    return os.path.join(folder, f"reachability_{execution_mode}_{base}")


def record_failure(model_path, execution_mode, status, reason):
    failure_path = Path(FAILURE_LOG)
    failure_path.parent.mkdir(parents=True, exist_ok=True)
    lock_path = str(failure_path) + ".lock"
    with FileLock(lock_path):
        exists = failure_path.exists()
        with failure_path.open("a", newline="") as handle:
            writer = csv.DictWriter(
                handle,
                fieldnames=["model", "mode", "status", "reason"],
            )
            if not exists:
                writer.writeheader()
            writer.writerow({
                "model": model_path,
                "mode": execution_mode,
                "status": status,
                "reason": reason,
            })


def resolve_project_root():
    return Path(os.environ.get("PROJECT_ROOT", os.getcwd())).resolve()


def encoding_directories(project_root):
    configured = os.environ.get("ENCODING_DIR", "").strip()
    if configured:
        yield Path(configured)

    yield project_root / "ASP_ENCODINGS" / "SIMPLIFIED"
    yield project_root / "ASP_ENCODINGS"
    yield project_root / "asp"


def resolve_encoding_file(execution_mode):
    filename = MODE_TO_ENCODING[execution_mode]
    project_root = resolve_project_root()

    for directory in encoding_directories(project_root):
        candidate = directory / filename
        if candidate.exists():
            return str(candidate)

    searched = [str(directory / filename) for directory in encoding_directories(project_root)]
    raise FileNotFoundError(
        f"Could not find {filename}. Set ENCODING_DIR or PROJECT_ROOT. Searched: {searched}"
    )


def extract_end_time(model_path, default_end_time):
    with open(model_path, "r") as f:
        content = f.read()
    # supports both: time(0..10). and time(0..10).
    m = re.search(r'time\(\s*(\d+)\s*\.\.\s*(\d+)\s*\)\.', content)
    if m:
        return int(m.group(2))
    # fallback for your older regex style
    m = re.search(r'time\((\d+)\..(\d+)\)', content)
    if m:
        return int(m.group(2))
    return default_end_time


def solve_full_horizon(model_path, encoding_file, end_time, result_dir, clingo_args=None, policy_name="strict"):
    """Fallback for cases where the greedy stepwise sampler chooses a dead-end path."""
    target_t = end_time + 1
    result_file = os.path.join(result_dir, "full_horizon_results.lp")
    clingo_bin = os.environ.get("CLINGO_BIN", "clingo")
    timeout_s = int(os.environ.get("FULL_HORIZON_TIMEOUT", "300"))
    clingo_args = shlex.split(os.environ.get("REACHABILITY_CLINGO_ARGS", "")) + list(clingo_args or [])

    time_path = None
    try:
        with tempfile.NamedTemporaryFile("w", delete=False, suffix=".lp") as time_file:
            time_path = time_file.name
            time_file.write(f"time(0..{end_time}).\n")
            time_file.write(f"history(0..{target_t}).\n")

        cmd = [
            clingo_bin,
            "--warn=none",
            "--models=1",
            "--outf=2",
            *clingo_args,
            model_path,
            encoding_file,
            time_path,
        ]
        print(f"[FALLBACK] Full-horizon policy={policy_name} cmd: {' '.join(cmd)}")
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout_s)

        try:
            payload = json.loads(result.stdout)
        except json.JSONDecodeError as exc:
            print(f"[FALLBACK] Could not parse clingo JSON: {exc}")
            print(f"[FALLBACK] stdout: {result.stdout[:500]}")
            print(f"[FALLBACK] stderr: {result.stderr[:500]}")
            return None

        if payload.get("Result") == "UNSATISFIABLE":
            print("[FALLBACK] Full-horizon solve is UNSAT")
            return None

        witnesses = payload.get("Call", [{}])[0].get("Witnesses", [])
        if not witnesses:
            print(f"[FALLBACK] No full-horizon witnesses. Result={payload.get('Result')}")
            return None

        atoms = witnesses[0].get("Value", [])
        with open(result_file, "w") as handle:
            for atom in atoms:
                handle.write(atom + ".\n")

        print(f"[FALLBACK] Full-horizon results saved to {result_file}")
        return result_file
    except subprocess.TimeoutExpired:
        print(f"[FALLBACK] Full-horizon solve timed out after {timeout_s}s")
        return None
    finally:
        if time_path and os.path.exists(time_path):
            os.unlink(time_path)


def validate_reachability_by_solve(model_path, reachability_file, encoding_file, timeout_s=300, clingo_args=None):
    clingo_bin = os.environ.get("CLINGO_BIN", "clingo")
    clingo_args = shlex.split(os.environ.get("REACHABILITY_CLINGO_ARGS", "")) + list(clingo_args or [])
    cmd = [
        clingo_bin,
        "--warn=none",
        "--models=1",
        *clingo_args,
        model_path,
        reachability_file,
        encoding_file,
    ]
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout_s)
    except subprocess.TimeoutExpired:
        return False, f"validation timed out after {timeout_s}s"
    except Exception as exc:
        return False, f"validation exception: {type(exc).__name__}: {exc}"

    stdout = result.stdout or ""
    stderr = result.stderr or ""
    if "SATISFIABLE" in stdout and "UNSATISFIABLE" not in stdout:
        return True, ""
    reason = (stdout + "\n" + stderr)[-1000:]
    return False, reason.strip() or f"clingo exited with code {result.returncode}"


def validate_reachability_state(preds):
    token_places = {}

    for pred in preds:
        token_match = re.fullmatch(r"holds\(([^,]+),([^,]+),(\d+)\)", pred)
        if token_match:
            place, token = token_match.group(1), token_match.group(2)
            token_places.setdefault(token, set()).add(place)
            continue

        bond_match = re.fullmatch(r"holdsbonds\(([^,]+),([^,]+),([^,]+),(\d+)\)", pred)
        if bond_match:
            place, left, right = bond_match.group(1), bond_match.group(2), bond_match.group(3)
            if left == right:
                return False, f"self-bond in target state: {pred}"
            token_places.setdefault(left, set()).add(place)
            token_places.setdefault(right, set()).add(place)

    errors = []
    for token, places in sorted(token_places.items()):
        if len(places) > 1:
            errors.append(f"token {token} appears in multiple places: {sorted(places)}")

    if errors:
        return False, "; ".join(errors[:10])
    return True, ""


def validate_reachability(preds, model_path, reachability_file, encoding_file, clingo_args=None):
    if REACHABILITY_VALIDATION in {"0", "false", "none", "off", "skip"}:
        return True, ""
    if REACHABILITY_VALIDATION in {"solve", "clingo", "asp"}:
        return validate_reachability_by_solve(model_path, reachability_file, encoding_file, clingo_args=clingo_args)
    if REACHABILITY_VALIDATION in {"structural", "state", "wellformed"}:
        return validate_reachability_state(preds)
    raise ValueError(
        "REACHABILITY_VALIDATION must be one of structural, solve, or none; "
        f"got {REACHABILITY_VALIDATION!r}"
    )


def extract_target_predicates(result_file, target_t):
    with open(result_file, "r") as f:
        print(f"[INFO] Reading grounded file: {result_file}")
        atoms = f.read().split()

    preds_set = set()

    for a in atoms:
        if not a.endswith(f",{target_t})."):
            continue
        a = a.strip().rstrip(".")

        if a.startswith("holds("):
            preds_set.add(a)
        elif a.startswith("holdsbonds("):
            m = re.match(r"holdsbonds\(([^,]+),([^,]+),([^,]+),(\d+)\)$", a)
            if not m:
                print(f"[WARN] Could not parse holdsbonds atom: {a}")
                continue
            P, q1, q2, ts = m.group(1), m.group(2), m.group(3), m.group(4)
            x, y = sorted([q1, q2])
            preds_set.add(f"holdsbonds({P},{x},{y},{ts})")

    preds = sorted(preds_set)
    print(f"[INFO] Number of extracted predicates for target_t={target_t}: {len(preds)}")
    return preds


def write_reachability_file(out_file, preds, end_time, target_t, generation_policy=None):
    lock_path = out_file + ".write.lock"
    try:
        with FileLock(lock_path):
            with open(out_file, "w") as f:
                if generation_policy:
                    f.write(f"% generation_policy: {generation_policy}\n")
                if preds:
                    for p in preds:
                        # Targets stay in holds/3 + holdsbonds/4 ON PURPOSE.  A target
                        # names a SPECIFIC reachable state, and "q free at P" and "q
                        # bonded at P" are different states: holds/3 is exactly "at P and
                        # FREE" (the frame axiom omits bonded tokens), so the pair of
                        # predicates pins the state down.  present/3 - the paper's
                        # `q in M(p)`, at P bonded or free - is deliberately weaker and
                        # would blur that distinction, so it is available for ad-hoc
                        # queries but is NOT the target language.
                        #
                        # What matters is that every consumer reads holds/3 the same
                        # narrow way: ASP by construction, SMT via assert_goals, and
                        # rpn_reference.target_met.  They did not, until 2026-08-12.
                        f.write(f":- not {p}.\n")
                else:
                    f.write("% No predicates found for the specified time\n")
                f.write(f"time(0..{end_time}).\n")
                f.write(f"history(0..{target_t}).\n")
    finally:
        if os.path.exists(lock_path):
            os.remove(lock_path)


def get_random_reachability_state(model_path, default_end_time, execution_mode, horizon=None):
    horizon = default_end_time if horizon is None else horizon
    print(
        f"[START] Extracting reachability state from model='{model_path}' "
        f"mode='{execution_mode}' horizon={horizon}"
    )
    out_file = reachability_filename(model_path, execution_mode, horizon)
    print(f"[INFO] Output reachability file will be: {out_file}")

    if os.path.exists(out_file):
        msg = f"Reachability file already exists: {out_file}"
        print(f"[SKIP] {msg}")
        return "exists", out_file, None, None, msg

    end_time = horizon
    print(f"[INFO] Extracted end_time={end_time} from {model_path}")
    target_t = end_time + 1

    try:
        encoding_file = resolve_encoding_file(execution_mode)
        print(f"[INFO] Using encoding file: {encoding_file}")

        if not os.path.exists(encoding_file):
            msg = f"Encoding file does not exist: {encoding_file}"
            print(f"[ERROR] {msg}")
            return "missing_encoding", None, None, None, msg

    except Exception as e:
        msg = f"{type(e).__name__}: {e}"
        print(f"[EXCEPTION] {msg}")
        os.makedirs(os.path.dirname(out_file), exist_ok=True)
        with open(out_file, "w") as f:
            f.write(f"% Empty reachability file due to exception: {msg}\n")
        return "exception", out_file, None, None, msg

    attempt_errors = []
    policies = reachability_generation_policies(execution_mode)
    print(f"[INFO] Generation policies: {[name for name, _ in policies]}")

    for policy_name, clingo_args in policies:
        result_dir = make_temp_dir(policy_name)
        print(f"[INFO] Temporary grounding directory: {result_dir}")
        print(f"[INFO] Generation policy={policy_name} clingo_args={clingo_args}")

        try:
            # Both policies take the same stepwise path; they differ only in
            # clingo_args ("relaxed" passes -c avoid_immediate_reverse=0, which lets a
            # walk fire-then-reverse and so fills the tail of a long horizon easily).
            # Sending "relaxed" straight to full-horizon grounding made every
            # exhausted instance pay the expensive path even with
            # FULL_HORIZON_FALLBACK=0, since that switch only guarded the strict branch.
            # The stepwise sampler is a RANDOMISED greedy walk: a fresh --seed per
            # step and random.choice among candidate models.  So a dead end is a
            # property of the path it happened to take, not of the net - just walk
            # again.  Retrying costs one small grounding per attempt; the
            # full-horizon fallback grounds every timestep at once, which is what
            # exhausts memory on the large nets at high horizons (100 places, h19).
            retries = max(1, int(os.environ.get("STEPWISE_RETRIES", "5")))
            result_file = None
            for attempt in range(1, retries + 1):
                attempt_dir = os.path.join(result_dir, f"attempt_{attempt}")
                os.makedirs(attempt_dir, exist_ok=True)
                result_file = step_by_step_grounding(
                    file1=model_path,
                    file2=encoding_file,
                    end_time=end_time,
                    results_dir=attempt_dir,
                    clingo_args=clingo_args,
                )
                if result_file:
                    if attempt > 1:
                        print(f"[INFO] stepwise succeeded on attempt {attempt}/{retries}")
                    break
                print(f"[INFO] stepwise attempt {attempt}/{retries} dead-ended; "
                      "re-walking with new random choices")

            print(f"[INFO] step_by_step_grounding returned: {result_file}")

            if not result_file:
                msg = f"step_by_step_grounding dead-ended on all {retries} attempts"
                print(f"[ERROR] {msg}")
                # Full-horizon grounding is the expensive last resort.  Set
                # FULL_HORIZON_FALLBACK=0 to skip it and simply fail the instance,
                # which is preferable when it reliably exhausts memory anyway.
                if os.environ.get("FULL_HORIZON_FALLBACK", "1") != "1":
                    print("[INFO] full-horizon fallback disabled (FULL_HORIZON_FALLBACK=0)")
                    attempt_errors.append(f"{policy_name}: {msg}")
                    continue
                print(f"[INFO] Trying full-horizon fallback for policy={policy_name}")
                result_file = solve_full_horizon(
                    model_path,
                    encoding_file,
                    end_time,
                    result_dir,
                    clingo_args=clingo_args,
                    policy_name=policy_name,
                )
                if not result_file:
                    attempt_errors.append(f"{policy_name}: {msg}")
                    continue

            if not os.path.exists(result_file):
                msg = f"Grounding returned path but file does not exist: {result_file}"
                print(f"[ERROR] {msg}")
                return "grounding_missing_file", None, result_file, None, msg

        except Exception as e:
            msg = f"{type(e).__name__}: {e}"
            print(f"[EXCEPTION] {msg}")
            if policy_name == policies[-1][0]:
                os.makedirs(os.path.dirname(out_file), exist_ok=True)
                with open(out_file, "w") as f:
                    f.write(f"% Empty reachability file due to exception: {msg}\n")
                return "exception", out_file, None, None, msg
            attempt_errors.append(f"{policy_name}: {msg}")
            continue

        try:
            preds = extract_target_predicates(result_file, target_t)
            if not preds:
                msg = f"no target predicates extracted for target_t={target_t}"
                print(f"[ERROR] {msg}")
                return "empty_target", out_file, result_file, encoding_file, msg
            write_reachability_file(out_file, preds, end_time, target_t, generation_policy=policy_name)
        except Exception as e:
            msg = f"Failed while reading/writing reachability from '{result_file}': {type(e).__name__}: {e}"
            print(f"[EXCEPTION] {msg}")
            return "read_failed", out_file, result_file, encoding_file, msg

        ok, validation_reason = validate_reachability(
            preds,
            model_path,
            out_file,
            encoding_file,
            clingo_args=clingo_args,
        )
        if not ok:
            try:
                os.remove(out_file)
            except OSError:
                pass

            msg = f"extracted reachability constraints failed validation: {validation_reason}"
            print(f"[ERROR] {msg}")
            return "validation_failed", out_file, result_file, encoding_file, msg

        msg = f"Successfully extracted reachability file: {out_file} (policy={policy_name})"
        print(f"[SUCCESS] {msg}")
        return "success", out_file, result_file, encoding_file, msg

    msg = "; ".join(attempt_errors) or "all generation policies failed"
    print(f"[ERROR] {msg}")
    return "grounding_empty", None, None, encoding_file, msg
# -------------------------
# Main (sharded)
# -------------------------

def main():
    import os


    # ---- configure via env vars (HPC-friendly) ----
    experiment = os.environ.get("EXPERIMENT", "places_to_stop")
    results_root = os.environ.get(
        "RESULTS_ROOT",
        str(GENERATOR_ROOT / RESULTS_DIR / experiment)
    )

    # VALUES: "10,20,30" or "" for all
    values_raw = os.environ.get("VALUES", "")
    values = [v.strip() for v in values_raw.split(",") if v.strip()]

    # RULES: comma-separated or default list
    rules_raw = os.environ.get("RULES", "")
    if rules_raw.strip():
        rules = [r.strip() for r in rules_raw.split(",") if r.strip()]
    else:
        rules = [
            "r1_r2_r3",
            "r1_r2_r3_r4_r5",
            "r1_r2_r3_r4_r5_r6",
            "r1_r2_r3_r4_r5_r6_r7_r8_r9",
        ]

    default_end_time = int(os.environ.get("TIME_LP", "10"))
    horizons_raw = os.environ.get(
        "REACHABILITY_HORIZONS",
        os.environ.get("ASP_HORIZONS", "10,15,20,25"),
    )
    horizons = [int(h.strip()) for h in horizons_raw.split(",") if h.strip()]
    if not horizons:
        raise ValueError("REACHABILITY_HORIZONS must contain at least one integer horizon")

    # REVERSE is now a string mode set by sbatch:
    # Forward, NonCausal, Causal, Backward
    reverse_mode = os.environ.get("REVERSE", "Forward").strip()

    mode_map = {
        "Forward": "forward",
        "NonCausal": "nonCausal",
        "Causal": "causal",
        "Backward": "backward",
    }
    if reverse_mode not in mode_map:
        raise ValueError(f"Invalid REVERSE='{reverse_mode}'. Expected one of {sorted(mode_map.keys())}")

    execution_mode = mode_map[reverse_mode]

    # sharding
    shard_id = int(os.environ.get("SHARD_ID", "0"))
    shards_total = int(os.environ.get("SHARDS_TOTAL", "1"))

    include_bonds = os.environ.get("INCLUDE_BONDS", "1") == "1"
    include_no_bonds = os.environ.get("INCLUDE_NO_BONDS", "1") == "1"

    print(f"Experiment: {experiment}")
    print(f"Results root: {results_root}")
    print(f"Values: {values if values else '[ALL]'}")
    print(f"Rules: {rules}")
    print(f"Reverse mode: {reverse_mode} -> execution_mode: {execution_mode}")
    print(f"Default end time: {default_end_time}")
    print(f"Reachability horizons: {horizons}")
    print(f"Shard: {shard_id}/{shards_total}")
    print(f"Modes: bonds={include_bonds}, no_bonds={include_no_bonds}")

    # build task list
    all_lp = list(iter_lp_files_new_layout(results_root, values, rules, include_bonds, include_no_bonds))
    all_lp.sort()

    shard_items = list(shard_filter(all_lp, shard_id, shards_total))
    print(f"Total LP files found: {len(all_lp)} | This shard: {len(shard_items)}")

    # run
    done = 0
    for lp in shard_items:
        for horizon in horizons:
            flag = True
            retries = 0
            MAX_RETRIES = int(os.environ.get("REACHABILITY_MAX_RETRIES", "5"))

            while flag:
                status, out, full_path, mode, reason = get_random_reachability_state(
                    lp, horizon, execution_mode, horizon=horizon
                )

                print(f"[RESULT] model={lp}")
                print(f"[RESULT] horizon={horizon}")
                print(f"[RESULT] status={status}")
                print(f"[RESULT] out={out}")
                print(f"[RESULT] full_path={full_path}")
                print(f"[RESULT] mode={mode}")
                print(f"[RESULT] reason={reason}")

                if status == "success":
                    if not TRACE_VALIDATION:
                        print("[TRACE_VALIDATE] skipped")
                        flag = False
                    else:
                        print(f"[TRACE_VALIDATE] lp={lp}")
                        print(f"[TRACE_VALIDATE] horizon={horizon}")
                        print(f"[TRACE_VALIDATE] grounded={full_path}")
                        print(f"[TRACE_VALIDATE] encoding={mode}")

                        ok = vr.main(lp, full_path, mode)
                        print(f"[TRACE_VALIDATE] result={ok}")

                        if ok:
                            flag = False
                        else:
                            print(f"[ERROR] Trace validation failed for lp={lp} horizon={horizon}")
                            retries += 1
                            if retries >= MAX_RETRIES:
                                print(f"[FAIL] Giving up after {MAX_RETRIES} retries: {lp} horizon={horizon}")
                                record_failure(
                                    lp,
                                    execution_mode,
                                    "trace_validation_failed",
                                    f"horizon={horizon}: trace validation failed",
                                )
                                flag = False
                            else:
                                print(f"[RETRY {retries}/{MAX_RETRIES}]")

                elif status == "exists":
                    print(f"[SKIP] Existing reachability file found, moving on: {out}")
                    break

                elif status in {"grounding_empty", "validation_failed"}:
                    retries += 1
                    if retries >= MAX_RETRIES:
                        print(f"[FAIL] Giving up after {MAX_RETRIES} retries: {lp} horizon={horizon}")
                        record_failure(lp, execution_mode, status, f"horizon={horizon}: {reason}")
                        flag = False
                    else:
                        print(f"[RETRY {retries}/{MAX_RETRIES}] Retrying with different seed: {lp} horizon={horizon}")

                elif status in {"grounding_missing_file", "missing_encoding", "read_failed", "exception"}:
                    print(f"[FAIL] {status}: {lp} horizon={horizon}")
                    print(f"[FAIL] reason={reason}")
                    record_failure(lp, execution_mode, status, f"horizon={horizon}: {reason}")
                    break

                else:
                    print(f"[FAIL] Unknown status '{status}' for model {lp} horizon={horizon}")
                    record_failure(lp, execution_mode, status, f"horizon={horizon}: {reason}")
                    break

        done += 1
        if done % 25 == 0:
            print(f"[{done}/{len(shard_items)}] processed")



if __name__ == "__main__":
        main()
