"""
Run BMC on the simple example net.

Query: can we reach a state where p3 has 1 token, within k steps?
"""
from z3 import sat, And
from src.core.bmc_encoder import encode_bmc
from src.examples.example_net import make_simple_net


def check_reachability(net, target_marking, k):
    """
    Check if target_marking is reachable in exactly k steps.
    Returns (result, model_or_none).
    """
    solver, m, fire = encode_bmc(net, k)

    # Add target as a constraint: at step k, marking matches target.
    solver.add(And([m[(p, k)] >= count
                    for p, count in target_marking.items()]))

    result = solver.check()
    if result == sat:
        return "SAT", solver.model(), m, fire
    else:
        return "UNSAT", None, m, fire


def print_trace(model, m, fire, net, k):
    """Print the firing sequence and markings found by the solver."""
    print("\n=== Trace ===")
    for t in range(k + 1):
        marking = {p: model.eval(m[(p, t)]).as_long() for p in net.places}
        print(f"Step {t}: {marking}")
        if t < k:
            fired = [tr for tr in net.transitions
                     if model.eval(fire[(tr, t)])]
            print(f"   fires: {fired if fired else '(idle)'}")


if __name__ == "__main__":
    net = make_simple_net()
    target = {"p1": 0, "p2": 0, "p3": 1}

    for k in range(1, 5):
        print(f"\n--- Trying horizon k={k} ---")
        result, model, m, fire = check_reachability(net, target, k)
        print(f"Result: {result}")
        if result == "SAT":
            print_trace(model, m, fire, net, k)
            break