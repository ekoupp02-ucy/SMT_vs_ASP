"""
Run the ASP ordinary PN encoder using the clingo Python API (in-process).

This avoids the subprocess startup overhead, making timing comparisons
with the SMT encoder fair.
"""
from clingo import Control
from src.examples.example_net import make_simple_net
from src.io.asp_writer import to_asp_facts, normalize

def reachability_query(target_marking: dict, k: int) -> str:
    """Reachability with >= semantics: target_count is a lower bound."""
    lines = []
    for p, count in target_marking.items():
        # "at least count tokens at p at time k"
        lines.append(
            f"target_reached :- holds({normalize(p)}, Q, {k}), Q >= {count}."
        )
    lines.append(":- not target_reached.")
    return "\n".join(lines)


def run_asp_inprocess(net, target_marking, k):
    """
    Run clingo in-process via Python API.
    Returns (result_string, model_atoms_or_none).
    """
    ctl = Control(["--warn=no-atom-undefined",
                   "--warn=no-file-included",
                   "--warn=no-global-variable",
                   "--warn=no-operation-undefined",
                   "--warn=no-other"])

    # Load the rules file
    ctl.load("asp/ordinary_pn.lp")

    # Add facts + query as a program string
    facts = to_asp_facts(net, k)
    query = reachability_query(target_marking, k)
    ctl.add("base", [], facts + "\n" + query)

    # Ground and solve
    ctl.ground([("base", [])])

    model_atoms = None
    def on_model(model):
        nonlocal model_atoms
        model_atoms = [str(s) for s in model.symbols(shown=True)]

    result = ctl.solve(on_model=on_model)

    if result.satisfiable:
        return "SAT", model_atoms
    elif result.unsatisfiable:
        return "UNSAT", None
    else:
        return "UNKNOWN", None


if __name__ == "__main__":
    net = make_simple_net()
    target = {"p1": 0, "p2": 0, "p3": 1}

    for k in range(1, 5):
        print(f"\n--- Trying horizon k={k} ---")
        status, atoms = run_asp_inprocess(net, target, k)
        print(f"Result: {status}")
        if status == "SAT":
            print("Model:")
            for a in sorted(atoms):
                print(f"  {a}")
            break