"""
Fair benchmark: SMT vs ASP, both in-process.

Now both encoders run inside the same Python process, so the timing
comparison reflects actual solver performance — not process startup.
"""
import time
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_inprocess import run_asp_inprocess
from src.examples.test_nets import (
    make_branching_net, make_weighted_net, make_deadlock_net
)
from src.examples.example_net import make_simple_net


def time_smt(net, target, k):
    start = time.perf_counter()
    result, _, _, _ = smt_check(net, target, k)
    elapsed = time.perf_counter() - start
    return result, elapsed


def time_asp(net, target, k):
    start = time.perf_counter()
    result, _ = run_asp_inprocess(net, target, k)
    elapsed = time.perf_counter() - start
    return result, elapsed


def benchmark(name, net, target, k, repeats=5):
    """Average over multiple repeats for stable timing."""
    smt_times, asp_times = [], []
    smt_result = asp_result = None
    for _ in range(repeats):
        smt_result, t = time_smt(net, target, k)
        smt_times.append(t)
        asp_result, t = time_asp(net, target, k)
        asp_times.append(t)

    smt_avg = sum(smt_times) / repeats * 1000
    asp_avg = sum(asp_times) / repeats * 1000
    agree = "OK" if smt_result == asp_result else "DISAGREE"

    print(f"{name:<40} k={k:<3} "
          f"SMT={smt_result:<5} {smt_avg:>7.2f} ms  "
          f"ASP={asp_result:<5} {asp_avg:>7.2f} ms  "
          f"[{agree}]")


if __name__ == "__main__":
    print(f"{'Instance':<40} {'k':<5} "
          f"{'SMT (avg of 5)':<22} {'ASP (avg of 5)':<22} {'check'}")
    print("-" * 100)

    benchmark("Simple chain", make_simple_net(),
              {"p1": 0, "p2": 0, "p3": 1}, k=2)
    benchmark("Branching: p2", make_branching_net(),
              {"p1": 0, "p2": 1, "p3": 0}, k=1)
    benchmark("Branching: both (impossible)", make_branching_net(),
              {"p1": 0, "p2": 1, "p3": 1}, k=2)
    benchmark("Weighted: one fire", make_weighted_net(),
              {"p1": 1, "p2": 1}, k=1)
    benchmark("Deadlock", make_deadlock_net(),
              {"p1": 0, "p2": 1}, k=3)