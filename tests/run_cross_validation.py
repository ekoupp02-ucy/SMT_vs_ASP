"""
Cross-validate SMT encoder vs ASP encoder on all test nets.

Both encoders must give the same SAT/UNSAT result for each query.
If they disagree, one of them has a bug.
"""
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_example import run_asp
from src.examples.test_nets import (
    make_branching_net, make_weighted_net, make_deadlock_net
)
from src.examples.example_net import make_simple_net


def cross_check(name, net, target, k, expected):
    """Run both encoders and compare results."""
    print(f"\n=== {name} (k={k}, expected={expected}) ===")

    smt_result, _, _, _ = smt_check(net, target, k)
    asp_result, _ = run_asp(net, target, k)

    smt_ok = "✓" if smt_result == expected else "✗"
    asp_ok = "✓" if asp_result == expected else "✗"
    agree = "AGREE" if smt_result == asp_result else "DISAGREE"

    print(f"  SMT: {smt_result} {smt_ok}")
    print(f"  ASP: {asp_result} {asp_ok}")
    print(f"  Cross-check: {agree}")


if __name__ == "__main__":
    cross_check("Simple: reach p3",
                make_simple_net(),
                {"p1": 0, "p2": 0, "p3": 1}, k=2, expected="SAT")

    cross_check("Branching: reach p2",
                make_branching_net(),
                {"p1": 0, "p2": 1, "p3": 0}, k=1, expected="SAT")

    cross_check("Branching: reach both (impossible)",
                make_branching_net(),
                {"p1": 0, "p2": 1, "p3": 1}, k=2, expected="UNSAT")

    cross_check("Weighted: one firing",
                make_weighted_net(),
                {"p1": 1, "p2": 1}, k=1, expected="SAT")

    cross_check("Deadlock: reach p2 (impossible)",
                make_deadlock_net(),
                {"p1": 0, "p2": 1}, k=3, expected="UNSAT")