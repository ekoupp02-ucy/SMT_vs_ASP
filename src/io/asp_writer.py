"""
Generate ASP facts from a PetriNet.

Output format matches the Anwar/Baral/Inoue style encoder
(same format your Chiariello-style pipeline expects).

Note: ASP treats identifiers starting with uppercase letters as
variables. To allow original PetriNet names with capitals (like
'Fork_8'), we prefix all identifiers with 'id_' on output.
The 'id_' prefix is purely internal to the ASP layer.
"""
from src.core.petri_net import PetriNet


def normalize(name: str) -> str:
    """Convert a PetriNet identifier into an ASP-safe constant.
    Prepends 'id_' so names starting with capitals don't get parsed
    as ASP variables."""
    return f"id_{name}"


def to_asp_facts(net: PetriNet, k: int, max_tokens: int = None) -> str:
    """
    Convert a PetriNet to ASP facts as a string.

    k: time horizon (generates time(0..k))
    max_tokens: max token count for num(...) domain.
                Defaults to (sum of initial tokens) + 1.
    """
    if max_tokens is None:
        max_tokens = sum(net.initial_marking.values()) + 1

    lines = []

    lines.append("% Places")
    for p in net.places:
        lines.append(f"place({normalize(p)}).")

    lines.append("\n% Transitions")
    for tr in net.transitions:
        lines.append(f"trans({normalize(tr)}).")

    lines.append("\n% Input arcs (place -> transition, with weight)")
    for (p, tr), w in net.input_arcs.items():
        lines.append(f"ptarc({normalize(p)}, {normalize(tr)}, {w}).")

    lines.append("\n% Output arcs (transition -> place, with weight)")
    for (tr, p), w in net.output_arcs.items():
        lines.append(f"tparc({normalize(tr)}, {normalize(p)}, {w}).")

    lines.append("\n% Initial marking")
    for p in net.places:
        m0 = net.initial_marking.get(p, 0)
        lines.append(f"holds({normalize(p)}, {m0}, 0).")

    lines.append("\n% Domains")
    lines.append(f"time(0..{k}).")
    lines.append(f"num(0..{max_tokens}).")

    return "\n".join(lines)


if __name__ == "__main__":
    from src.examples.example_net import make_simple_net
    net = make_simple_net()
    print(to_asp_facts(net, k=5))