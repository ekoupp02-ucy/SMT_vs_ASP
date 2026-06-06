"""
Parse PNML files (ordinary P/T nets) into our PetriNet structure.

Supports the PNML format used by the Model Checking Contest for
ordinary Place/Transition nets. Coloured nets (HLPN) are NOT supported
by this parser — they require unfolding first.
"""
import xml.etree.ElementTree as ET
from src.core.petri_net import PetriNet


# PNML uses an XML namespace; we strip it for simplicity.
NS = "{http://www.pnml.org/version-2009/grammar/pnml}"


def _strip_ns(tag: str) -> str:
    """Remove namespace prefix from XML tag."""
    return tag.split("}")[-1] if "}" in tag else tag


def _get_text(element, child_tag: str, default: str = None) -> str:
    """Find a child element and return its <text> content, or default."""
    for child in element.iter():
        if _strip_ns(child.tag) == child_tag:
            for sub in child.iter():
                if _strip_ns(sub.tag) == "text":
                    return sub.text.strip() if sub.text else default
    return default


def parse_pnml(path: str) -> PetriNet:
    """
    Parse a PNML file and return a PetriNet.

    Expects an ordinary P/T net (type ptnet). Raises ValueError otherwise.
    """
    tree = ET.parse(path)
    root = tree.getroot()

    # Locate the <net> element and check type.
    net_elem = None
    for child in root.iter():
        if _strip_ns(child.tag) == "net":
            net_elem = child
            break
    if net_elem is None:
        raise ValueError(f"No <net> element found in {path}")

    net_type = net_elem.get("type", "")
    if "ptnet" not in net_type:
        raise ValueError(
            f"Not an ordinary P/T net (type={net_type}). "
            f"Coloured nets need unfolding first."
        )

    places = []
    transitions = []
    input_arcs = {}    # (place, transition) -> weight
    output_arcs = {}   # (transition, place) -> weight
    initial_marking = {}

    # First pass: collect places and transitions.
    place_ids = set()
    transition_ids = set()

    for elem in net_elem.iter():
        tag = _strip_ns(elem.tag)

        if tag == "place":
            pid = elem.get("id")
            places.append(pid)
            place_ids.add(pid)

            # Initial marking (default 0 if absent).
            m0_text = _get_text(elem, "initialMarking", default="0")
            initial_marking[pid] = int(m0_text) if m0_text else 0

        elif tag == "transition":
            tid = elem.get("id")
            transitions.append(tid)
            transition_ids.add(tid)

    # Second pass: collect arcs. Need place/transition sets first
    # to know which direction each arc goes.
    for elem in net_elem.iter():
        if _strip_ns(elem.tag) != "arc":
            continue

        source = elem.get("source")
        target = elem.get("target")

        # Arc weight (default 1 if no inscription).
        w_text = _get_text(elem, "inscription", default="1")
        weight = int(w_text) if w_text else 1

        if source in place_ids and target in transition_ids:
            input_arcs[(source, target)] = weight
        elif source in transition_ids and target in place_ids:
            output_arcs[(source, target)] = weight
        else:
            raise ValueError(
                f"Arc {source}->{target} doesn't connect place<->transition"
            )

    return PetriNet(
        places=places,
        transitions=transitions,
        input_arcs=input_arcs,
        output_arcs=output_arcs,
        initial_marking=initial_marking,
    )


if __name__ == "__main__":
    import sys
    path = sys.argv[1] if len(sys.argv) > 1 else "Philosophers-10.pnml"
    net = parse_pnml(path)
    print(f"Parsed {path}")
    print(f"  Places: {len(net.places)}")
    print(f"  Transitions: {len(net.transitions)}")
    print(f"  Input arcs: {len(net.input_arcs)}")
    print(f"  Output arcs: {len(net.output_arcs)}")
    print(f"  Total tokens (initial): {sum(net.initial_marking.values())}")