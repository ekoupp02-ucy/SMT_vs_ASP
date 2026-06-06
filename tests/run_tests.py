"""
Run BMC on the test nets and verify expected results.
"""
from scripts.run_example import check_reachability, print_trace
from src.examples.test_nets import make_branching_net, make_weighted_net, make_deadlock_net


def test_case(name, net, target, k, expected):
    """Run one test and report PASS/FAIL."""
    print(f"\n=== {name} (k={k}, expected={expected}) ===")
    result, model, m, fire = check_reachability(net, target, k)
    status = "PASS" if result == expected else "FAIL"
    print(f"Result: {result}  [{status}]")
    if result == "SAT":
        print_trace(model, m, fire, net, k)


if __name__ == "__main__":
    # Branching: p1 has 1 token, only one branch usable.
    # Can reach p2=1? YES, fire t1.
    test_case("Branching: reach p2",
              make_branching_net(),
              {"p1": 0, "p2": 1, "p3": 0}, k=1, expected="SAT")

    # Can reach p3=1? YES, fire t2 (alternative branch).
    test_case("Branching: reach p3",
              make_branching_net(),
              {"p1": 0, "p2": 0, "p3": 1}, k=1, expected="SAT")

    # Can reach BOTH p2=1 AND p3=1? NO, only 1 token total.
    test_case("Branching: reach both (impossible)",
              make_branching_net(),
              {"p1": 0, "p2": 1, "p3": 1}, k=2, expected="UNSAT")

    # Weighted: p1 starts with 3, t1 needs 2.
    # After 1 fire: p1=1, p2=1. Can reach this? YES.
    test_case("Weighted: one firing",
              make_weighted_net(),
              {"p1": 1, "p2": 1}, k=1, expected="SAT")

    # Can we fire t1 twice? NO, after first fire p1=1 < 2.
    test_case("Weighted: two firings (impossible)",
              make_weighted_net(),
              {"p1": -1, "p2": 2}, k=2, expected="UNSAT")

    # Deadlock: p1 empty, t1 never enabled.
    # Can we reach p2=1? NO.
    test_case("Deadlock: reach p2 (impossible)",
              make_deadlock_net(),
              {"p1": 0, "p2": 1}, k=3, expected="UNSAT")