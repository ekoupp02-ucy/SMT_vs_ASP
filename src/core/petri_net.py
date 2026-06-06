"""
Petri Net data structure.
Represents an ordinary Place/Transition net.
"""
from dataclasses import dataclass, field
from typing import Dict, List, Tuple


@dataclass
class PetriNet:
    places: List[str]
    transitions: List[str]
    # (place, transition) -> weight of input arc
    input_arcs: Dict[Tuple[str, str], int] = field(default_factory=dict)
    # (transition, place) -> weight of output arc
    output_arcs: Dict[Tuple[str, str], int] = field(default_factory=dict)
    # place -> initial token count
    initial_marking: Dict[str, int] = field(default_factory=dict)

    def input_places(self, tr: str) -> List[Tuple[str, int]]:
        """Return [(place, weight)] for all input arcs into transition tr."""
        return [(p, w) for (p, t), w in self.input_arcs.items() if t == tr]

    def output_places(self, tr: str) -> List[Tuple[str, int]]:
        """Return [(place, weight)] for all output arcs out of transition tr."""
        return [(p, w) for (t, p), w in self.output_arcs.items() if t == tr]