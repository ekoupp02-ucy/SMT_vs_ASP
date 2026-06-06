"""
Run SMPT on a PNML file with a reachability query.

SMPT is called as a subprocess. Returns (result, time_seconds).

Note: SMPT's BMC method does not take a fixed bound k — it iteratively
increases until SAT or timeout. So this measures total time to verdict,
not time at fixed k.
"""
import subprocess
import re
import time


def run_smpt(pnml_path: str, target_place: str,
             methods: list = None, timeout: int = 60,
             auto_reduce: bool = False) -> tuple:
    """
    Run SMPT and return (result_string, elapsed_seconds).

    result_string: "SAT" if FORMULA ... TRUE, "UNSAT" if FALSE,
                   "TIMEOUT" if timeout exceeded, "ERROR" otherwise.
    """
    if methods is None:
        methods = ["BMC"]

    cmd = [
        "python3", "-m", "smpt",
        "-n", pnml_path,
        "--reachability", target_place,
        "--methods", *methods,
        "--show-time",
    ]
    if auto_reduce:
        cmd.append("--auto-reduce")

    start = time.perf_counter()
    try:
        proc = subprocess.run(
            cmd, capture_output=True, text=True, timeout=timeout
        )
        elapsed = time.perf_counter() - start
    except subprocess.TimeoutExpired:
        return "TIMEOUT", float(timeout)

    output = proc.stdout
    # SMPT output format: "FORMULA Reachability:-<place> TRUE|FALSE TIME <seconds>"
    match = re.search(r"FORMULA\s+\S+\s+(TRUE|FALSE)\s+TIME\s+([\d.]+)", output)
    if match:
        verdict, smpt_time = match.group(1), float(match.group(2))
        result = "SAT" if verdict == "TRUE" else "UNSAT"
        # Use SMPT's internally reported time (excludes subprocess startup)
        return result, smpt_time
    else:
        return "ERROR", elapsed


if __name__ == "__main__":
    import sys
    path = sys.argv[1]
    place = sys.argv[2]
    result, t = run_smpt(path, place)
    print(f"Result: {result}   SMPT time: {t:.3f} s")