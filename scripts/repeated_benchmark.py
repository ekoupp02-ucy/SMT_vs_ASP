"""
Repeated three-way benchmark: each instance is run 5 times per encoder.
Reports median, min, and max times.

Output goes to results/repeated_benchmark.md as a Markdown table.
"""
import time
import statistics
from src.io.pnml_parser import parse_pnml
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_inprocess import run_asp_inprocess
from scripts.run_smpt import run_smpt


BENCHMARKS = [
    ("Philosophers",
     [5, 10, 20, 50, 100, 200],
     "benchmarks/mcc/Philosophers/PT/Philosophers-{}.pnml",
     "Eat_1",
     10),
    ("Kanban",
     [20, 500, 5000],
     "benchmarks/mcc/Kanban/PT/Kanban-{}.pnml",
     "Pout4",
     10),
    ("SwimmingPool",
     [1, 2, 4, 6, 8, 10],
     "benchmarks/mcc/SwimmingPool/PT/SwimmingPool-{}.pnml",
     "Out",
     30),
    ("FMS",
     [2, 10, 100, 1000, 5000],
     "benchmarks/mcc/FMS/PT/FMS-{}.pnml",
     "P1d",
     20),
    ("SharedMemory",
     [5, 10, 20],
     "benchmarks/mcc/SharedMemory/PT/shared_memory-pt-{}.pnml",
     "OwnMemAcc_1",
     10),
]

N_RUNS = 5
TIMEOUT = 60


def time_one_call(fn, timeout):
    """Single timed call. Returns (result, elapsed_seconds)."""
    start = time.perf_counter()
    try:
        result = fn()
        elapsed = time.perf_counter() - start
        if elapsed > timeout - 1:
            return "TIMEOUT", float(timeout)
        return result, elapsed
    except Exception as e:
        return f"ERROR({type(e).__name__})", time.perf_counter() - start


def repeat(fn, n, timeout):
    """Run fn() n times. Returns (final_result, [times])."""
    results, times = [], []
    for _ in range(n):
        r, t = time_one_call(fn, timeout)
        results.append(r)
        times.append(t)
        if r == "TIMEOUT":
            # No point repeating if it times out
            return r, times
    return results[-1], times


def stats(times):
    """Return (median, min, max) in seconds."""
    return statistics.median(times), min(times), max(times)


def fmt(t):
    if t >= 1.0:
        return f"{t*1000:>6.0f}"
    return f"{t*1000:>6.1f}"


def main():
    lines = []
    lines.append("# Repeated three-way benchmark (5 runs per instance)\n")
    lines.append(f"**Runs per instance:** {N_RUNS}  ")
    lines.append(f"**Timeout:** {TIMEOUT} seconds  ")
    lines.append(f"**Reported:** median (min–max) in milliseconds\n")

    print(f"\n{'='*120}")
    print(f"{'Instance':<22} {'P':<5} {'T':<5} "
          f"{'SMT med (min-max)':<26} {'ASP med (min-max)':<26} "
          f"{'SMPT med (min-max)':<26}")
    print("=" * 120)

    for model_name, sizes, path_tmpl, target, k in BENCHMARKS:
        lines.append(f"\n## {model_name} (k={k}, query={target})\n")
        lines.append("| Instance | P | T | SMT median (min–max) | "
                     "ASP median (min–max) | SMPT median (min–max) |")
        lines.append("|---|---:|---:|---:|---:|---:|")

        print(f"\n--- {model_name} (k={k}, query={target}) ---")

        for n in sizes:
            path = path_tmpl.format(n)
            try:
                net = parse_pnml(path)
            except Exception as e:
                print(f"{model_name}-{n}: parse failed ({e})")
                continue

            target_marking = {target: 1}

            # Naive SMT
            _, smt_times = repeat(
                lambda: smt_check(net, target_marking, k)[0],
                N_RUNS, TIMEOUT
            )
            smt_med, smt_min, smt_max = stats(smt_times)

            # ASP
            _, asp_times = repeat(
                lambda: run_asp_inprocess(net, target_marking, k)[0],
                N_RUNS, TIMEOUT
            )
            asp_med, asp_min, asp_max = stats(asp_times)

            # SMPT
            smpt_times = []
            for _ in range(N_RUNS):
                _, t = run_smpt(path, target, timeout=TIMEOUT)
                smpt_times.append(t)
            smpt_med, smpt_min, smpt_max = stats(smpt_times)

            line_console = (f"{model_name+'-'+str(n):<22} "
                            f"{len(net.places):<5} {len(net.transitions):<5} "
                            f"{fmt(smt_med):>6} ({fmt(smt_min)}-{fmt(smt_max)}) ms  "
                            f"{fmt(asp_med):>6} ({fmt(asp_min)}-{fmt(asp_max)}) ms  "
                            f"{fmt(smpt_med):>6} ({fmt(smpt_min)}-{fmt(smpt_max)}) ms")
            print(line_console)

            line_md = (f"| {model_name}-{n} | "
                       f"{len(net.places)} | {len(net.transitions)} | "
                       f"{fmt(smt_med).strip()} ({fmt(smt_min).strip()}–{fmt(smt_max).strip()}) | "
                       f"{fmt(asp_med).strip()} ({fmt(asp_min).strip()}–{fmt(asp_max).strip()}) | "
                       f"{fmt(smpt_med).strip()} ({fmt(smpt_min).strip()}–{fmt(smpt_max).strip()}) |")
            lines.append(line_md)

    with open("results/repeated_benchmark.md", "w") as f:
        f.write("\n".join(lines))

    print(f"\n\nResults written to results/repeated_benchmark.md")


if __name__ == "__main__":
    main()