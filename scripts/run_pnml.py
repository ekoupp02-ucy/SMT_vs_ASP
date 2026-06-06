"""
Run both SMT and ASP encoders on a PNML file with a reachability query.

Usage:
    python3 -m scripts.run_pnml <path-to-pnml> <horizon>
"""
import sys
import time
from src.io.pnml_parser import parse_pnml
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_inprocess import run_asp_inprocess


def main(pnml_path: str, k: int, target_place: str, target_count: int):
    print(f"Loading {pnml_path}...")
    net = parse_pnml(pnml_path)
    print(f"  Places: {len(net.places)}, "
          f"Transitions: {len(net.transitions)}, "
          f"Arcs: {len(net.input_arcs) + len(net.output_arcs)}")

    # Query: target_place has target_count tokens at step k.
    target = {target_place: target_count}
    print(f"\nQuery: reach {target_place} = {target_count} within k={k}")

    # --- SMT ---
    print("\n--- SMT (Z3) ---")
    t0 = time.perf_counter()
    smt_result, _, _, _ = smt_check(net, target, k)
    smt_time = time.perf_counter() - t0
    print(f"Result: {smt_result}   Time: {smt_time*1000:.1f} ms")

    # --- ASP ---
    print("\n--- ASP (clingo) ---")
    t0 = time.perf_counter()
    asp_result, _ = run_asp_inprocess(net, target, k)
    asp_time = time.perf_counter() - t0
    print(f"Result: {asp_result}   Time: {asp_time*1000:.1f} ms")

    # --- Agreement ---
    print(f"\nAgreement: {'OK' if smt_result == asp_result else 'DISAGREE'}")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python3 -m scripts.run_pnml <pnml> <k> "
              "[target_place] [target_count]")
        sys.exit(1)

    pnml = sys.argv[1]
    k = int(sys.argv[2])
    place = sys.argv[3] if len(sys.argv) > 3 else "Eat_1"
    count = int(sys.argv[4]) if len(sys.argv) > 4 else 1

    main(pnml, k, place, count)