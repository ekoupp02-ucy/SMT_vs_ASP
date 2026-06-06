"""
Tiny Petri net for testing.

Structure:
    p1 ---> t1 ---> p2 ---> t2 ---> p3

Initial marking: p1 has 1 token, p2 and p3 are empty.
All arcs have weight 1.

Expected behaviour:
  - At step 0: p1=1, p2=0, p3=0
  - Fire t1: p1=0, p2=1, p3=0
  - Fire t2: p1=0, p2=0, p3=1
"""
from src.core.petri_net import PetriNet


def make_simple_net() -> PetriNet:
    return PetriNet(
        places=["p1", "p2", "p3"],
        transitions=["t1", "t2"],
        input_arcs={
            ("p1", "t1"): 1,
            ("p2", "t2"): 1,
        },
        output_arcs={
            ("t1", "p2"): 1,
            ("t2", "p3"): 1,
        },
        initial_marking={"p1": 1, "p2": 0, "p3": 0},
    )


if __name__ == "__main__":
    net = make_simple_net()
    print("Places:", net.places)
    print("Transitions:", net.transitions)
    print("Initial marking:", net.initial_marking)
    print("Input places of t1:", net.input_places("t1"))
    print("Output places of t1:", net.output_places("t1"))