"""
More test nets covering edge cases:
- branching: a place feeds two transitions
- weighted arcs: arcs with weight > 1
- unreachable target: to verify UNSAT behaviour
"""
from src.core.petri_net import PetriNet


def make_branching_net() -> PetriNet:
    """
    p1 has 1 token, feeds both t1 and t2.
    Firing t1 -> token to p2.
    Firing t2 -> token to p3.
    Only one path can be taken (only 1 token available).
    """
    return PetriNet(
        places=["p1", "p2", "p3"],
        transitions=["t1", "t2"],
        input_arcs={
            ("p1", "t1"): 1,
            ("p1", "t2"): 1,
        },
        output_arcs={
            ("t1", "p2"): 1,
            ("t2", "p3"): 1,
        },
        initial_marking={"p1": 1, "p2": 0, "p3": 0},
    )


def make_weighted_net() -> PetriNet:
    """
    p1 has 3 tokens. t1 consumes 2 tokens from p1, produces 1 in p2.
    After one firing: p1=1, p2=1. t1 cannot fire again (needs 2 in p1).
    """
    return PetriNet(
        places=["p1", "p2"],
        transitions=["t1"],
        input_arcs={("p1", "t1"): 2},
        output_arcs={("t1", "p2"): 1},
        initial_marking={"p1": 3, "p2": 0},
    )


def make_deadlock_net() -> PetriNet:
    """
    p1 is empty, no transition can ever fire.
    Used to test UNSAT for any non-initial target.
    """
    return PetriNet(
        places=["p1", "p2"],
        transitions=["t1"],
        input_arcs={("p1", "t1"): 1},
        output_arcs={("t1", "p2"): 1},
        initial_marking={"p1": 0, "p2": 0},
    )