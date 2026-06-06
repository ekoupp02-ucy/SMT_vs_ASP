"""
Diagnose the SMT encoder: count variables and assertions for given net+k.
"""
import sys
from src.io.pnml_parser import parse_pnml
from src.core.bmc_encoder import encode_bmc


def diagnose(path: str, k: int):
    net = parse_pnml(path)
    print(f"Net: P={len(net.places)}, T={len(net.transitions)}, "
          f"Arcs={len(net.input_arcs) + len(net.output_arcs)}")
    print(f"Horizon: k={k}")

    solver, m, fire = encode_bmc(net, k)

    num_m_vars = len(m)
    num_fire_vars = len(fire)
    assertions = solver.assertions()
    num_assertions = len(assertions)

    print(f"\nVariables:")
    print(f"  Marking (m): {num_m_vars}  "
          f"(= {len(net.places)} places × {k+1} steps)")
    print(f"  Firing (fire): {num_fire_vars}  "
          f"(= {len(net.transitions)} transitions × {k} steps)")
    print(f"\nAssertions: {num_assertions}")

    # Sample a few assertions to check their size.
    print(f"\nFirst 3 assertions (truncated):")
    for a in list(assertions)[:3]:
        s = str(a)
        print(f"  {s[:200]}{'...' if len(s) > 200 else ''}")

    # Find the largest assertion (suspicious if huge).
    sizes = [len(str(a)) for a in assertions]
    max_size = max(sizes)
    print(f"\nLargest assertion: {max_size} characters")
    print(f"Average assertion size: {sum(sizes) / len(sizes):.0f} characters")

if __name__ == "__main__":
    path = sys.argv[1]
    k = int(sys.argv[2])
    diagnose(path, k)