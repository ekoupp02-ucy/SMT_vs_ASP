import os
import re
import random
import subprocess
import itertools
import shlex

TIME_RE = re.compile(r"time\(\s*(\d+)\s*\.\.\s*(\d+)\s*\)\s*\.")
INCLUDE_RE = re.compile(r'^\s*#include\s+"([^"]+)"\s*\.\s*$')
TEMP_ROOT = os.environ.get("RPN_TEMP_ROOT", "results_parallel")


def parse_time_range(file_path, end_time_default):
    min_time = 0
    max_time = end_time_default
    try:
        with open(file_path, "r") as f:
            content = f.read()
        m = TIME_RE.search(content)
        if m:
            min_time = int(m.group(1))
            max_time = int(m.group(2))
    except Exception as e:
        print(f"Error parsing time range from {file_path}: {e}")
    return min_time, max_time


def read_program_with_includes(file_path, seen=None):
    """Read an ASP file and inline local #include directives."""
    if seen is None:
        seen = set()

    file_path = os.path.abspath(file_path)
    if file_path in seen:
        return ""
    seen.add(file_path)

    base_dir = os.path.dirname(file_path)
    lines = []
    with open(file_path, "r") as handle:
        for raw in handle:
            match = INCLUDE_RE.match(raw.strip())
            if match:
                include_path = os.path.join(base_dir, match.group(1))
                lines.append(read_program_with_includes(include_path, seen))
            else:
                lines.append(raw.rstrip("\n"))
    return "\n".join(lines)


CUR_PREDICATES = {"holds", "holdsbonds", "transHistory", "fires", "reversesOC", "reversesC"}
NXT_PREDICATES = {"holds", "holdsbonds", "transHistory"}


def parse_models(stdout):
    """Parse clingo stdout into list of atom sets."""
    models = []
    current = set()
    in_answer = False
    for line in stdout.split('\n'):
        line = line.strip()
        if line.startswith('Answer:'):
            if in_answer and current:
                models.append(current)
            current = set()
            in_answer = True
            # Also parse atoms on the same line as Answer: (newer clingo versions)
            atoms = re.findall(r'[a-zA-Z_][a-zA-Z0-9_]*\([^)]*\)', line)
            current.update(atoms)
        elif in_answer and line and not line.startswith('SATISFIABLE') and not line.startswith('UNSATISFIABLE') and not line.startswith('Models') and not line.startswith('Calls') and not line.startswith('Time') and not line.startswith('CPU'):
            atoms = re.findall(r'[a-zA-Z_][a-zA-Z0-9_]*\([^)]*\)', line)
            current.update(atoms)
    if in_answer and current:
        models.append(current)
    return models


def filter_atoms(atoms, time_step, predicates):
    """Filter atoms by predicate and time step."""
    ts = str(time_step)
    result = []
    for a in atoms:
        if a.endswith(f",{ts})") or a.endswith(f"({ts})"):
            pred = a.split("(")[0]
            if pred in predicates:
                result.append(a)
    return result


def all_atoms_at(atoms, time_step):
    """Get all atoms at time_step."""
    ts = str(time_step)
    return [a for a in atoms if a.endswith(f",{ts})") or a.endswith(f"({ts})")]


def score_atoms(atoms, time_step):
    """Score by forward firings vs reversals at time_step."""
    ts = str(time_step)
    score = 0
    for a in atoms:
        if a.startswith("fires(") and a.endswith(f",{ts})"):
            score += 1
        elif (a.startswith("reversesOC(") or a.startswith("reversesC(")) and a.endswith(f",{ts})"):
            score -= 1
    return score


def step_by_step_grounding(file1, file2, end_time, results_dir="results", clingo_args=None):
    os.makedirs(results_dir, exist_ok=True)
    temp_dir = os.path.join(results_dir, "temp")
    os.makedirs(temp_dir, exist_ok=True)

    common_clingo_args = shlex.split(os.environ.get("REACHABILITY_CLINGO_ARGS", ""))
    policy_clingo_args = list(clingo_args or [])
    clingo_args = common_clingo_args + policy_clingo_args
    step_models = int(os.environ.get("REACHABILITY_STEP_MODELS", "10"))
    step_timeout = int(os.environ.get("REACHABILITY_STEP_TIMEOUT", "0"))
    step_timeout_arg = step_timeout if step_timeout > 0 else None

    try:
        for fn in os.listdir(temp_dir):
            fp = os.path.join(temp_dir, fn)
            if os.path.isfile(fp):
                os.remove(fp)
    except Exception:
        pass

    if not os.path.exists(file1):
        print(f"Error: File {file1} not found")
        return None
    if not os.path.exists(file2):
        print(f"Error: File {file2} not found")
        return None

    min_time, max_time_in_file = parse_time_range(file1, end_time)
    max_time = end_time
    if max_time_in_file is not None and max_time_in_file != end_time:
        print(
            f"[INFO] Ignoring model time upper bound {max_time_in_file}; "
            f"using requested extraction horizon {end_time}"
        )

    with open(file1, "r") as f:
        content1_lines = f.read().splitlines()
    content2 = read_program_with_includes(file2)

    content1_base = "\n".join([ln for ln in content1_lines if "time(" not in ln])

    action_trace = {}  # fed into grounding: only selected actions from previous steps
    time_results = {}  # written to per-step debug files
    carried_state = {}  # time -> full configuration, for one-step windowed grounding
    last_model = None

    # STEPWISE_WINDOW=0 restores the original full-prefix re-derivation.  Keep it: it
    # is the reference the windowed mode is validated against, and the two must produce
    # the same reachable states for the same seed.
    window_enabled = os.environ.get("STEPWISE_WINDOW", "1") not in {"0", "false", "no"}

    temp_file = os.path.join(temp_dir, "reusable_temp.lp")
    last_time_step = None

    # Backtracking instead of restarting.  A dead end is a property of the last few
    # choices, not of the whole prefix, so dropping the tail and re-sampling from a
    # few steps back recovers for the cost of those steps.  Restarting from step 0 -
    # which is what a caller-level retry does - throws away every clingo call made so
    # far, and at h19 that is up to 20 of them per attempt.
    backtrack_steps = max(1, int(os.environ.get("BACKTRACK_STEPS", "3")))
    max_backtracks = max(0, int(os.environ.get("MAX_BACKTRACKS", "20")))
    backtracks = 0

    def rewind(from_step, reason):
        """Drop the walk from a few steps back.  Returns the step to resume at, or None."""
        nonlocal backtracks
        backtracks += 1
        if backtracks > max_backtracks:
            print(f"[BACKTRACK] giving up after {max_backtracks} backtracks ({reason})")
            return None
        target = max(min_time, from_step - backtrack_steps)
        # Facts at t >= target are discarded; the actions at t < target stay pinned, so
        # the marking at `target` is re-derived by the encoding from the kept prefix.
        for t in [k for k in list(action_trace) if k >= target]:
            action_trace.pop(t, None)
        for t in [k for k in list(time_results) if k >= target]:
            time_results.pop(t, None)
        # The carried configuration AT `target` is still valid - it was produced by the
        # kept prefix - so only states strictly after it are dropped.  Discarding
        # carried_state[target] too would force the resumed step back into full-prefix
        # grounding, losing the saving exactly where backtracking makes it matter most.
        for t in [k for k in list(carried_state) if k > target]:
            carried_state.pop(t, None)
        print(f"[BACKTRACK] {reason} at step {from_step}; resuming from {target} "
              f"(backtrack {backtracks}/{max_backtracks})")
        return target

    time_step = min_time
    while time_step <= max_time:
        last_time_step = time_step
        next_time = time_step + 1
        print(time_step)

        # WINDOWING.  The encoding is Markovian in exactly three predicates - the only
        # rules with a TS+1 head are holds/3 (forwardCycles_include 177), holdsbonds/4
        # (180) and transHistory/3 (nonCausalCycles 304) - so the configuration at step
        # k determines everything from k onward.  Re-grounding time(0..k) every step is
        # therefore redundant work: at h19 it is 20 groundings of a growing program
        # instead of 20 groundings of a one-step program.
        #
        # The single exception, and the reason a naive state transfer produces
        # unreachable targets, is initialPlace/2:
        #
        #   initialPlace(P,Q) :- holds(P,Q,0).
        #   initialPlace(P,Q) :- holdsbonds(P,Q,_,0).
        #   initialPlace(P,Q) :- holdsbonds(P,_,Q,0).
        #
        # It reads time 0, and it is the relocation target for the bottom branch of
        # Definition 6: when no transition claims a component, the component returns to
        # where it started.  Drop the time-0 facts and initialPlace is empty, so every
        # out-of-causal reversal that hits the bottom case loses its tokens - locally
        # consistent, globally unreachable.  content1_base still carries the model's
        # time-0 marking, which is inert for the transition relation (no time(0) in the
        # window) but is exactly what initialPlace needs.
        #
        # transHistory must be transferred IN FULL: a transition can hold several
        # history values at once, which is what cycle/2 detects.  Keeping only one
        # collapses that and every later lastT comparison is computed against a history
        # the run never had.
        window_state = carried_state.get(time_step)
        program_parts = []
        program_parts.append(content1_base)
        if window_state is None:
            program_parts.append(f"time({min_time}..{time_step}).")
        else:
            program_parts.append(f"time({time_step}..{time_step}).")
            program_parts.extend(f"{atom}." for atom in window_state)
        program_parts.append(f"history(0..{next_time}).")
        program_parts.append(content2)

        action_re = re.compile(r"^(fires|reversesOC|reversesC)\(([^,]+),(\d+)\)$")
        chosen = {
            "fires": "chosenFire",
            "reversesOC": "chosenReverseOC",
            "reversesC": "chosenReverseC",
        }

        # With a carried state the prefix is not re-derived, so there are no earlier
        # steps to pin.  Without one, every previous choice is pinned as before.
        pin_from = time_step if window_state is not None else min_time
        for t in range(pin_from, time_step):
            if t not in action_trace:
                continue
            program_parts.append(f"fixedStep({t}).")
            for action in action_trace[t]:
                match = action_re.match(action)
                if match:
                    pred, trans, ts = match.group(1), match.group(2), match.group(3)
                    program_parts.append(f"{chosen[pred]}({trans},{ts}).")

        # Previous choices are fixed exactly; the current step remains free.  Feeding
        # derived holds/holdsbonds/transHistory forward as facts can mix locally valid
        # states from different global branches, producing an unreachable final target.
        # Do NOT assert fires/reverses as facts here: facts would bypass enabled/2 and
        # enabledOC/2.  Instead, chosen* facts plus the first three constraints below
        # force clingo to derive the selected action through the encoding's normal
        # choice rule; if it is not enabled, the prefix is UNSAT and we backtrack.
        program_parts.extend([
            ":- fixedStep(TS), chosenFire(T,TS), not fires(T,TS).",
            ":- fixedStep(TS), chosenReverseOC(T,TS), not reversesOC(T,TS).",
            ":- fixedStep(TS), chosenReverseC(T,TS), not reversesC(T,TS).",
            ":- fixedStep(TS), fires(T,TS), not chosenFire(T,TS).",
            ":- fixedStep(TS), reversesOC(T,TS), not chosenReverseOC(T,TS).",
            ":- fixedStep(TS), reversesC(T,TS), not chosenReverseC(T,TS).",
        ])

        with open(temp_file, "w") as f:
            f.write("\n".join(program_parts) + "\n")

        seed = random.randint(0, 2 ** 30)
        clingo_bin = os.environ.get("CLINGO_BIN", "clingo")
        cmd = [clingo_bin, "--warn=none", f"--models={step_models}", "--sign-def=rnd",
               f"--seed={seed}", *clingo_args, temp_file]
        print(f"  cmd: {' '.join(cmd)}")

        try:
            result = subprocess.run(
                cmd,
                capture_output=True,
                text=True,
                timeout=step_timeout_arg,
            )
        except subprocess.TimeoutExpired:
            nxt = rewind(time_step, f"step timeout ({step_timeout}s)")
            if nxt is None:
                return False
            time_step = nxt
            continue

        if "UNSATISFIABLE" in result.stdout:
            nxt = rewind(time_step, "UNSAT")
            if nxt is None:
                return False
            time_step = nxt
            continue

        models = parse_models(result.stdout)
        if not models:
            print(f"[DEBUG] No models parsed at step {time_step}")
            print(f"[DEBUG] returncode: {result.returncode}")
            print(f"[DEBUG] stdout: {result.stdout[:500]}")
            print(f"[DEBUG] stderr: {result.stderr[:500]}")
            if result.returncode is not None and result.returncode < 0:
                # killed by a signal (-9 = OOM).  Backtracking will not shrink the
                # grounding, so fail fast rather than burn the budget.
                print("[DEBUG] solver killed by signal; not backtracking")
                return False
            nxt = rewind(time_step, "no models")
            if nxt is None:
                return False
            time_step = nxt
            continue

        # Score and pick best
        scored = [(score_atoms(m, time_step), m) for m in models]
        best_score = max(s for s, _ in scored)
        best_models = [m for s, m in scored if s == best_score]
        model = random.choice(best_models)
        last_model = model

        fires = [a for a in model if a.startswith("fires(") and a.endswith(f",{time_step})")]
        reverses = [a for a in model if (a.startswith("reversesOC(") or a.startswith("reversesC(")) and a.endswith(f",{time_step})")]
        print(f"  best_score={best_score}, chosen: fires={fires}, reverses={reverses}")

        # For grounding the next step, pin only the selected actions.  The state is
        # re-derived from the original model and action trace every time.
        action_trace[time_step] = sorted(fires + reverses)

        # Carry the full configuration at next_time so the following step can be
        # grounded as a one-step window.  NXT_PREDICATES is exactly the set of
        # predicates with a TS+1 head, i.e. the whole state; filter_atoms keeps every
        # atom at that time, so multi-valued transHistory is preserved intact.
        if window_enabled:
            carried_state[next_time] = filter_atoms(model, next_time, NXT_PREDICATES)

        # for per-step debug files
        time_results[time_step] = filter_atoms(model, time_step, CUR_PREDICATES)

        for t in [0, time_step]:
            if t in time_results:
                result_file = os.path.join(results_dir, f"results_time_{t}.lp")
                with open(result_file, "w") as f:
                    for fact in time_results[t]:
                        f.write(fact + ".\n")

        time_step += 1

    if last_time_step is None:
        all_results_file = os.path.join(results_dir, "all_results.lp")
        with open(all_results_file, "w") as f:
            f.write("% No time steps executed.\n")
        print(f"\nAll results saved to {all_results_file}")
        return all_results_file

    all_results_file = os.path.join(results_dir, "all_results.lp")
    with open(all_results_file, "w") as f:
        if last_model is None:
            f.write("% No final model captured.\n")
        else:
            for atom in sorted(last_model):
                f.write(atom + ".\n")

    print(f"\nAll results saved to {all_results_file}")
    return all_results_file


if __name__ == "__main__":
    import sys
    import uuid

    if len(sys.argv) < 3:
        print("Usage: python step_by_step_grounding_sliding_window.py file1.lp file2.lp [end_time]")
        sys.exit(1)

    file1 = sys.argv[1]
    file2 = sys.argv[2]
    end_time = int(sys.argv[3]) if len(sys.argv) >= 4 else 10

    unique_id = uuid.uuid4().hex[:8]
    out_dir = os.path.join(TEMP_ROOT, f"step_{unique_id}")
    os.makedirs(out_dir, exist_ok=True)

    res = step_by_step_grounding(file1, file2, end_time=end_time, results_dir=out_dir)
    if res:
        print(f"Success: {res}")
    else:
        print("Failed / UNSAT at some step")
