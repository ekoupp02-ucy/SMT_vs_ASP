"""
Bounded Model Checking encoder for ordinary Petri nets.

Given a PN and a horizon k, builds an SMT formula whose models correspond
to firing sequences of length k starting from the initial marking.

Semantics: interleaving — at most one transition fires per step.
"""
from typing import Dict, Tuple
from z3 import Int, Bool, Solver, Implies, And, If, Sum, PbLe
from src.core.petri_net import PetriNet


def encode_bmc(net: PetriNet, k: int) -> Tuple[Solver, Dict, Dict]:
    """
    Encode BMC of `net` over horizon `k`.

    Returns (solver, m, fire) where:
      - solver: a Z3 Solver with the encoding asserted (no target yet)
      - m[(place, t)]: Int variable, tokens at place at step t (0 <= t <= k)
      - fire[(transition, t)]: Bool variable, true if transition fires
        between step t and step t+1 (0 <= t < k)
    """
    s = Solver()

    # === Variables ===
    m = {(p, t): Int(f"m_{p}_{t}")
         for p in net.places for t in range(k + 1)}
    fire = {(tr, t): Bool(f"fire_{tr}_{t}")
            for tr in net.transitions for t in range(k)}

    # === Initial marking ===
    for p in net.places:
        s.add(m[(p, 0)] == net.initial_marking.get(p, 0))

    # === Transition relation: for each step t -> t+1 ===
    for t in range(k):

        # At most one transition fires per step (interleaving).
        # PbLe = Pseudo-Boolean Less-or-Equal: sum of weights of true literals <= bound.
        s.add(PbLe([(fire[(tr, t)], 1) for tr in net.transitions], 1))

        # Enabledness: if a transition fires, each input place has enough tokens.
        for tr in net.transitions:
            for (p, w) in net.input_places(tr):
                s.add(Implies(fire[(tr, t)], m[(p, t)] >= w))

        # Effect on marking: m[p, t+1] = m[p, t] - consumed + produced.
        for p in net.places:
            consumed = Sum([
                If(fire[(tr, t)], w, 0)
                for tr in net.transitions
                for (pp, w) in net.input_places(tr) if pp == p
            ] or [0])
            produced = Sum([
                If(fire[(tr, t)], w, 0)
                for tr in net.transitions
                for (pp, w) in net.output_places(tr) if pp == p
            ] or [0])
            s.add(m[(p, t + 1)] == m[(p, t)] - consumed + produced)

        # Non-negativity of markings (safety).
        for p in net.places:
            s.add(m[(p, t + 1)] >= 0)

    return s, m, fire