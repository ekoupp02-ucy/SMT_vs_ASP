"""
Run all three encoders (naive SMT, ASP, SMPT) on all benchmark models
and produce a comparison table.

This is the main experiment of the project.
"""
import time
from src.io.pnml_parser import parse_pnml
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_inprocess import run_asp_inprocess
from scripts.run_smpt import run_smpt


# (model_name, sizes, path_template, target_place, k_for_smt_asp)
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

TIMEOUT = 60  # seconds


def time_call(fn, timeout):
    """Run fn() with timeout. Returns (result, elapsed_seconds)."""
    start = time.perf_counter()
    try:
        result = fn()
        return result, time.perf_counter() - start
    except Exception as e:
        return f"ERROR({type(e).__name__})", time.perf_counter() - start


def fmt_time(t):
    if t is None:
        return "—"
    if t >= 1.0:
        return f"{t*1000:>8.0f} ms"
    return f"{t*1000:>8.1f} ms"


def main():
    print(f"\n{'='*110}")
    print(f"{'Model':<15} {'N':<5} {'P':<6} {'T':<6} "
          f"{'SMT':<14} {'ASP':<14} {'SMPT':<14}")
    print("=" * 110)

    for model_name, sizes, path_tmpl, target, k in BENCHMARKS:
        print(f"\n--- {model_name} (k={k} for SMT/ASP, query={target}) ---")
        for n in sizes:
            path = path_tmpl.format(n)
            try:
                net = parse_pnml(path)
            except Exception as e:
                print(f"{model_name}-{n}: parse failed ({e})")
                continue

            target_marking = {target: 1}

            # Naive SMT
            smt_result, smt_t = time_call(
                lambda: smt_check(net, target_marking, k)[0], TIMEOUT
            )
            if smt_t > TIMEOUT - 1:
                smt_result, smt_t = "TIMEOUT", TIMEOUT

            # ASP
            asp_result, asp_t = time_call(
                lambda: run_asp_inprocess(net, target_marking, k)[0], TIMEOUT
            )
            if asp_t > TIMEOUT - 1:
                asp_result, asp_t = "TIMEOUT", TIMEOUT

            # SMPT (subprocess-based; we use SMPT's internal time)
            smpt_result, smpt_t = run_smpt(path, target, timeout=TIMEOUT)

            print(f"{model_name+'-'+str(n):<15} {n:<5} "
                  f"{len(net.places):<6} {len(net.transitions):<6} "
                  f"{smt_result:<5} {fmt_time(smt_t):<8}  "
                  f"{asp_result:<5} {fmt_time(asp_t):<8}  "
                  f"{smpt_result:<5} {fmt_time(smpt_t):<8}")


if __name__ == "__main__":
    main()