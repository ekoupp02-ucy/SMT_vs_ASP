"""
Run the ASP ordinary PN encoder on the simple example net.

Generates facts from PetriNet -> writes to temp file ->
runs clingo -> prints output.
"""
import subprocess
import tempfile
import os
from src.io.asp_writer import to_asp_facts
from src.examples.example_net import make_simple_net


def reachability_query(target_marking: dict, k: int) -> str:
    """
    Build ASP constraint: at time k, marking must match target.
    """
    lines = ["\n% --- Reachability query ---"]
    for p, count in target_marking.items():
        # Constraint: must hold(P, count, k)
        lines.append(f":- not holds({p}, {count}, {k}).")
    return "\n".join(lines)


def run_asp(net, target_marking, k):
    """
    Run clingo on the ordinary PN encoder with the given net and target.
    Returns (result_string, stdout).
    """
    facts = to_asp_facts(net, k)
    query = reachability_query(target_marking, k)
    full_program = facts + "\n" + query

    # Write to temp file
    with tempfile.NamedTemporaryFile(
        mode='w', suffix='.lp', delete=False
    ) as f:
        f.write(full_program)
        facts_file = f.name

    try:
        result = subprocess.run(
            ["clingo", "asp/ordinary_pn.lp", facts_file, "--quiet=1"],
            capture_output=True, text=True, timeout=30
        )
        output = result.stdout

        # Detect SAT/UNSAT from clingo output
        if "UNSATISFIABLE" in output:
            status = "UNSAT"
        elif "SATISFIABLE" in output:
            status = "SAT"
        else:
            status = "UNKNOWN"

        return status, output
    finally:
        os.unlink(facts_file)


if __name__ == "__main__":
    net = make_simple_net()
    target = {"p1": 0, "p2": 0, "p3": 1}

    for k in range(1, 5):
        print(f"\n--- Trying horizon k={k} ---")
        status, output = run_asp(net, target, k)
        print(f"Result: {status}")
        if status == "SAT":
            print("\nclingo output:")
            print(output)
            break