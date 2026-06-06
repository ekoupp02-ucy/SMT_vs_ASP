"""
Benchmark SMT vs ASP encoders on the same reachability queries.

Measures wall-clock time for solving each instance.
Reports (instance, k, smt_time, asp_time, agreement).
"""
import time
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_example import run_asp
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
    result, _ = run_asp(net, target, k)
    elapsed = time.perf_counter() - start
    return result, elapsed


def benchmark(name, net, target, k):
    smt_result, smt_t = time_smt(net, target, k)
    asp_result, asp_t = time_asp(net, target, k)
    agree = "OK" if smt_result == asp_result else "DISAGREE"
    print(f"{name:<40} k={k:<3} "
          f"SMT={smt_result:<5} {smt_t*1000:>7.1f} ms  "
          f"ASP={asp_result:<5} {asp_t*1000:>7.1f} ms  "
          f"[{agree}]")


if __name__ == "__main__":
    print(f"{'Instance':<40} {'k':<5} "
          f"{'SMT result + time':<22} {'ASP result + time':<22} {'check'}")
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