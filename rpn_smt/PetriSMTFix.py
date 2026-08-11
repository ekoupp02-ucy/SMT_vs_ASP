#!/usr/bin/env python3
"""
PetriSMTNew.py — All-semantics RPN bounded reachability → SMT-LIB 2.

Supports three semantics via --semantics flag:
  forward   : forward firing only (QF_UF)
  causal    : forward + causal reversal (QF_LIA)
  noncausal : forward + out-of-causal (OC) reversal (QF_LIA)

Usage:
  python3 PetriSMTNew.py net.lp [reach.lp ...] [-s forward|causal|noncausal]
                                                [-d DEPTH] [-o out.smt2]
"""

import re, sys, argparse
from collections import defaultdict
from itertools import permutations

# ─── parser ──────────────────────────────────────────────────────────────────

_FACT = re.compile(r'^\s*([a-zA-Z_]\w*)\(([^)]*)\)\s*\.\s*(?:%.*)?$')
_GOAL = re.compile(r'^\s*:-\s*not\s+([a-zA-Z_]\w*)\(([^)]*)\)\s*\.\s*(?:%.*)?$')
_TIME = re.compile(r'\btime\s*\(\s*(\d+)\s*\.\.\s*(\d+)\s*\)')


def _args(s):
    return [x.strip() for x in s.split(',')]


def _canon(Q1, Q2):
    return (min(Q1, Q2), max(Q1, Q2))


class RPN:
    def __init__(self):
        self.places = set(); self.transitions = set(); self.tokens = set()
        self.ptarc = []; self.tparc = []
        self.ptarcb = []; self.tparcb = []
        self.ptarcabsence = []; self.ptarcbabsence = []
        self.irreversible = set()
        self.initial_holds = []; self.initial_bonds = []
        self.goal_holds = []; self.goal_bonds = []
        self.time_horizon = 10


def parse_lp(filenames):
    rpn = RPN()
    for fn in filenames:
        with open(fn) as f:
            text = f.read()
        m = _TIME.search(text)
        if m:
            rpn.time_horizon = int(m.group(2)) + 1
        for raw in text.splitlines():
            line = re.sub('%.*', '', raw).strip()
            if not line:
                continue
            gm = _GOAL.match(line)
            if gm:
                pred, a = gm.group(1), _args(gm.group(2))
                if pred == 'holds' and len(a) == 3:
                    rpn.goal_holds.append((a[0], a[1], int(a[2])))
                elif pred == 'holdsbonds' and len(a) == 4:
                    rpn.goal_bonds.append((a[0],) + _canon(a[1], a[2]) + (int(a[3]),))
                continue
            fm = _FACT.match(line)
            if not fm:
                continue
            pred, a = fm.group(1), _args(fm.group(2))
            if pred == 'ptarc' and len(a) == 3:
                P, T, Q = a
                rpn.places.add(P); rpn.transitions.add(T); rpn.tokens.add(Q)
                rpn.ptarc.append((P, T, Q))
            elif pred == 'tparc' and len(a) == 3:
                T, P, Q = a
                rpn.places.add(P); rpn.transitions.add(T); rpn.tokens.add(Q)
                rpn.tparc.append((T, P, Q))
            elif pred == 'ptarcb' and len(a) == 4:
                P, T, Q1, Q2 = a
                rpn.places.add(P); rpn.transitions.add(T)
                rpn.tokens.add(Q1); rpn.tokens.add(Q2)
                rpn.ptarcb.append((P, T) + _canon(Q1, Q2))
            elif pred == 'tparcb' and len(a) == 4:
                T, P, Q1, Q2 = a
                rpn.places.add(P); rpn.transitions.add(T)
                rpn.tokens.add(Q1); rpn.tokens.add(Q2)
                rpn.tparcb.append((T, P) + _canon(Q1, Q2))
            elif pred == 'ptarcabsence' and len(a) == 3:
                P, T, Q = a
                rpn.places.add(P); rpn.transitions.add(T); rpn.tokens.add(Q)
                rpn.ptarcabsence.append((P, T, Q))
            elif pred == 'ptarcbabsence' and len(a) == 4:
                P, T, Q1, Q2 = a
                rpn.places.add(P); rpn.transitions.add(T)
                rpn.tokens.add(Q1); rpn.tokens.add(Q2)
                rpn.ptarcbabsence.append((P, T) + _canon(Q1, Q2))
            elif pred == 'holds' and len(a) == 3 and a[2] == '0':
                P, Q = a[0], a[1]
                rpn.places.add(P); rpn.tokens.add(Q)
                rpn.initial_holds.append((P, Q))
            elif pred == 'holdsbonds' and len(a) == 4 and a[3] == '0':
                P, Q1, Q2 = a[0], a[1], a[2]
                rpn.places.add(P); rpn.tokens.add(Q1); rpn.tokens.add(Q2)
                rpn.initial_bonds.append((P,) + _canon(Q1, Q2))
            elif pred == 'irreversible' and len(a) == 1:
                rpn.irreversible.add(a[0])
    return rpn


# ─── index building ───────────────────────────────────────────────────────────

def build_index(rpn):
    rpn.tokens      = sorted(rpn.tokens)
    rpn.places      = sorted(rpn.places)
    rpn.transitions = sorted(rpn.transitions)

    rpn.tokenInArc  = defaultdict(set)
    rpn.tokenOutArc = defaultdict(set)
    for P, T, Q in rpn.ptarc:
        rpn.tokenInArc[T].add((P, Q))
    for P, T, Q1, Q2 in rpn.ptarcb:
        rpn.tokenInArc[T].add((P, Q1)); rpn.tokenInArc[T].add((P, Q2))
    for T, P, Q in rpn.tparc:
        rpn.tokenOutArc[T].add((P, Q))
    for T, P, Q1, Q2 in rpn.tparcb:
        rpn.tokenOutArc[T].add((P, Q1)); rpn.tokenOutArc[T].add((P, Q2))

    rpn.input_places = defaultdict(set)
    for P, T, Q in rpn.ptarc:
        rpn.input_places[T].add(P)
    for P, T, Q1, Q2 in rpn.ptarcb:
        rpn.input_places[T].add(P)

    rpn.bond_in  = defaultdict(list)
    rpn.bond_out = defaultdict(list)
    for P, T, Q1, Q2 in rpn.ptarcb:
        rpn.bond_in[T].append((P, Q1, Q2))
    for T, P, Q1, Q2 in rpn.tparcb:
        rpn.bond_out[T].append((P, Q1, Q2))

    rpn.absence   = defaultdict(list)
    rpn.absence_b = defaultdict(list)
    for P, T, Q in rpn.ptarcabsence:
        rpn.absence[T].append((P, Q))
    for P, T, Q1, Q2 in rpn.ptarcbabsence:
        rpn.absence_b[T].append((P, Q1, Q2))

    out_place = {}
    for T, P, Q in rpn.tparc:
        out_place[(T, Q)] = P
    for T, P, Q1, Q2 in rpn.tparcb:
        out_place[(T, Q1)] = P; out_place[(T, Q2)] = P
    rpn.out_place = out_place

    in_place = {}
    for P, T, Q in rpn.ptarc:
        in_place[(T, Q)] = P
    for P, T, Q1, Q2 in rpn.ptarcb:
        in_place[(T, Q1)] = P; in_place[(T, Q2)] = P
    rpn.in_place = in_place

    rpn.moves_from = defaultdict(set)
    rpn.moves_to   = defaultdict(set)
    for P_in, T, Q in rpn.ptarc:
        P_out = out_place.get((T, Q))
        if P_out and P_out != P_in:
            rpn.moves_from[(P_in, Q)].add(T)
            rpn.moves_to[(P_out, Q)].add((T, P_in))
    for P_in, T, Q1, Q2 in rpn.ptarcb:
        for Q in (Q1, Q2):
            P_out = out_place.get((T, Q))
            if P_out and P_out != P_in:
                rpn.moves_from[(P_in, Q)].add(T)
                rpn.moves_to[(P_out, Q)].add((T, P_in))

    # all_holds_set
    rpn.all_holds_set = set()
    for P, Q in rpn.initial_holds:
        rpn.all_holds_set.add((P, Q))
    for P, T, Q in rpn.ptarc:
        rpn.all_holds_set.add((P, Q))
    for T, P, Q in rpn.tparc:
        rpn.all_holds_set.add((P, Q))
    for P, T, Q1, Q2 in rpn.ptarcb:
        rpn.all_holds_set.add((P, Q1)); rpn.all_holds_set.add((P, Q2))
    for T, P, Q1, Q2 in rpn.tparcb:
        rpn.all_holds_set.add((P, Q1)); rpn.all_holds_set.add((P, Q2))
    for P, T, Q in rpn.ptarcabsence:
        rpn.all_holds_set.add((P, Q))
    for P, Q, _ in rpn.goal_holds:
        rpn.all_holds_set.add((P, Q))

    # all_bonds_set
    rpn.all_bonds_set = set()
    for P, Q1, Q2 in rpn.initial_bonds:
        rpn.all_bonds_set.add((P, Q1, Q2))
    for P, T, Q1, Q2 in rpn.ptarcb:
        rpn.all_bonds_set.add((P, Q1, Q2))
    for T, P, Q1, Q2 in rpn.tparcb:
        rpn.all_bonds_set.add((P, Q1, Q2))
    for P, Q1, Q2, _ in rpn.goal_bonds:
        rpn.all_bonds_set.add((P, Q1, Q2))

    # Forward fixed-point: bond travel with tokens (transitive)
    changed = True
    while changed:
        changed = False
        new = set()
        for (P_in, Q), trans in rpn.moves_from.items():
            if not trans:
                continue
            bonds_at_P = [(bQ1, bQ2) for bP, bQ1, bQ2 in rpn.all_bonds_set if bP == P_in]
            reachable = {Q}
            ic = True
            while ic:
                ic = False
                for bQ1, bQ2 in bonds_at_P:
                    if bQ1 in reachable and bQ2 not in reachable:
                        reachable.add(bQ2); ic = True
                    elif bQ2 in reachable and bQ1 not in reachable:
                        reachable.add(bQ1); ic = True
            for bQ1, bQ2 in bonds_at_P:
                if bQ1 in reachable or bQ2 in reachable:
                    for T in trans:
                        P_out = out_place.get((T, Q))
                        if P_out:
                            nb = (P_out, bQ1, bQ2)
                            if nb not in rpn.all_bonds_set:
                                new.add(nb)
        if new:
            rpn.all_bonds_set |= new
            changed = True

    # Causal reversal: add possible return-bond locations
    rev_new = set()
    for T in rpn.transitions:
        for P_out, Q1, Q2 in rpn.bond_out.get(T, []):
            for P_in in rpn.input_places[T]:
                rev_new.add((P_in,) + _canon(Q1, Q2))
        for P_in, T2, Q in rpn.ptarc:
            if T2 != T:
                continue
            P_out = out_place.get((T, Q))
            if P_out is None:
                continue
            for bP, bQ1, bQ2 in rpn.all_bonds_set:
                if bP == P_out:
                    rev_new.add((P_in,) + _canon(bQ1, bQ2))
    rpn.all_bonds_set |= rev_new

    # OC cascade: the addBond cascade in OC reversal can move ANY bond (bQ1,bQ2)
    # to T's input place P_in if bQ1 or bQ2 is reachable from T's output tokens
    # via the bond-type connectivity graph.  Without this, cascade destinations
    # not previously seen as bond locations have no SMT variable and the cascade
    # is silently dropped.
    #
    # Build bond-type graph: token → set of tokens connected via some bond type
    from collections import defaultdict as _dd
    btg = _dd(set)
    for P, Q1, Q2 in rpn.all_bonds_set:
        btg[Q1].add(Q2); btg[Q2].add(Q1)

    oc_new = set()
    for T in rpn.transitions:
        # Tokens reachable from T's output tokens via bond-type graph
        reachable = {Q for P2, Q in rpn.tokenOutArc.get(T, set())}
        changed = True
        while changed:
            changed = False
            for q in list(reachable):
                for q2 in btg.get(q, set()):
                    if q2 not in reachable:
                        reachable.add(q2); changed = True
        # Destination places for OC cascade bonds:
        # (a) Main addBond rule: tokenInArc(To,T,Q) → input places
        dest_places = set(rpn.input_places.get(T, set()))
        # (b) Orphan bond rule: tokenOutArc(T,To,Q) → output places
        for P_out, Q in rpn.tokenOutArc.get(T, set()):
            dest_places.add(P_out)
        for P_dest in dest_places:
            for P2, bQ1, bQ2 in rpn.all_bonds_set:
                if bQ1 in reachable or bQ2 in reachable:
                    b = (P_dest,) + _canon(bQ1, bQ2)
                    if b not in rpn.all_bonds_set:
                        oc_new.add(b)
    rpn.all_bonds_set |= oc_new

    rpn.all_holds_set = sorted(rpn.all_holds_set)
    rpn.all_bonds_set = sorted(rpn.all_bonds_set)

    # break_type: all bond types T creates via tparcb (matches ASP breakBond rule).
    # The ASP breaks ALL tparcb bond types on OC reversal (including consumed+reproduced),
    # which is the ground truth for the benchmarks.
    rpn.break_type_by_type = defaultdict(set)  # (Q1,Q2) -> {T}
    for T, P, Q1, Q2 in rpn.tparcb:
        rpn.break_type_by_type[_canon(Q1, Q2)].add(T)

    # producers per token type
    rpn.producers = defaultdict(set)  # Q -> {T}
    for T in rpn.transitions:
        for P, Q in rpn.tokenOutArc[T]:
            rpn.producers[Q].add(T)

    # Causal dependency
    rpn.dep_static  = defaultdict(set)
    rpn.dep_dynamic = defaultdict(list)
    for T1 in rpn.transitions:
        out_tokens = {Q for P, Q in rpn.tokenOutArc[T1]}
        for T2 in rpn.transitions:
            if T2 == T1:
                continue
            in_tokens = {Q for P, Q in rpn.tokenInArc[T2]}
            if out_tokens & in_tokens:
                rpn.dep_static[T1].add(T2)
            for Q in out_tokens:
                for Q1 in in_tokens:
                    if Q != Q1:
                        Qa, Qb = _canon(Q, Q1)
                        if any((bQ1, bQ2) == (Qa, Qb)
                               for bP, bQ1, bQ2 in rpn.all_bonds_set):
                            rpn.dep_dynamic[T1].append((T2, Q, Q1))


# ─── SMT variable name helpers ────────────────────────────────────────────────

def _h(P, Q, k):      return f"h_{P}_{Q}_{k}"
def _hb(P, Q1, Q2, k):
    a, b = _canon(Q1, Q2); return f"hb_{P}_{a}_{b}_{k}"
def _fi(T, k):        return f"fires_{T}_{k}"
def _rc(T, k):        return f"revC_{T}_{k}"
def _ro(T, k):        return f"revOC_{T}_{k}"
def _hist(T, k):      return f"hist_{T}_{k}"
def _live(T, j, k):   return f"live_{T}_{j}_{k}"
def _cv(P, Q1, Q2, k):
    a, b = _canon(Q1, Q2); return f"conn_{P}_{a}_{b}_{k}"
def _sc(Q1, Q2, k):
    a, b = _canon(Q1, Q2); return f"sc_{a}_{b}_{k}"
def _scv(P, Q1, Q2, k):
    a, b = _canon(Q1, Q2); return f"sc_at_{P}_{a}_{b}_{k}"


# ─── DFS simple-path enumerator ───────────────────────────────────────────────

def _all_simple_paths(Q1, Q2, adj):
    """Enumerate all simple paths Q1→…→Q2 via DFS over undirected adjacency dict."""
    paths = []
    stack = [(Q1, [Q1])]
    while stack:
        node, path = stack.pop()
        for nb in adj.get(node, ()):
            if nb == Q2:
                paths.append(path + [Q2])
            elif nb not in path:
                stack.append((nb, path + [nb]))
    return paths


# ─── connectivity formula (per-place bonds) ───────────────────────────────────

def _conn_formula(P, Q1, Q2, k, tokens, all_bonds_set):
    bond_set = {_canon(bQ1, bQ2) for bP, bQ1, bQ2 in all_bonds_set if bP == P}
    adj = {}
    for a, b in bond_set:
        adj.setdefault(a, []).append(b)
        adj.setdefault(b, []).append(a)
    alts = []
    for path in _all_simple_paths(Q1, Q2, adj):
        parts = [_hb(P, path[i], path[i+1], k) for i in range(len(path) - 1)]
        alts.append(f"(and {' '.join(parts)})" if len(parts) > 1 else parts[0])
    alts = list(dict.fromkeys(alts))
    if not alts:
        return "false"
    return f"(or {' '.join(alts)})" if len(alts) > 1 else alts[0]


# ─── sc-component formula (cross-place, non-broken bonds) ────────────────────

def _sc_formula(Q1, Q2, k, tokens, all_bonds_set, break_type_by_type):
    """Formula for in_sc_comp(Q1, Q2, k): Q1 and Q2 reachable via non-broken bonds (any place)."""
    if Q1 == Q2:
        return "true"

    def any_sc_bond_expr(A, B):
        Qa, Qb = _canon(A, B)
        places = [P for P, bQ1, bQ2 in all_bonds_set if (bQ1, bQ2) == (Qa, Qb)]
        if not places:
            return "false"
        hb_any = (f"(or {' '.join(_hb(P,Qa,Qb,k) for P in places)})"
                  if len(places) > 1 else _hb(places[0], Qa, Qb, k))
        breakers = break_type_by_type.get((Qa, Qb), set())
        if not breakers:
            return hb_any
        break_expr = (f"(or {' '.join(_ro(T,k) for T in sorted(breakers))})"
                      if len(breakers) > 1 else _ro(next(iter(breakers)), k))
        return f"(and {hb_any} (not {break_expr}))"

    # Build cross-place bond-type adjacency and DFS for simple paths
    bond_type_set = {(bQ1, bQ2) for bP, bQ1, bQ2 in all_bonds_set}
    adj = {}
    for a, b in bond_type_set:
        adj.setdefault(a, []).append(b)
        adj.setdefault(b, []).append(a)

    alts = []
    for path in _all_simple_paths(Q1, Q2, adj):
        parts = [any_sc_bond_expr(path[i], path[i+1]) for i in range(len(path) - 1)]
        if all(p != "false" for p in parts):
            alts.append(f"(and {' '.join(parts)})" if len(parts) > 1 else parts[0])

    alts = list(dict.fromkeys(alts))
    if not alts:
        return "false"
    return f"(or {' '.join(alts)})" if len(alts) > 1 else alts[0]


# ─── same-place still-connected formula ──────────────────────────────────────

def _sc_at_formula(P, Q1, Q2, k, tokens, all_bonds_set, break_type_by_type):
    """stillConnected(P,Q1,Q2,k): Q1-Q2 reachable at P via non-broken bonds only."""
    bond_set = {_canon(bQ1, bQ2) for bP, bQ1, bQ2 in all_bonds_set if bP == P}

    def sbv(A, B):
        a, b = _canon(A, B)
        v = _hb(P, a, b, k)
        breakers = break_type_by_type.get((a, b), set())
        if not breakers:
            return v
        bt = (f"(or {' '.join(_ro(T,k) for T in sorted(breakers))})"
              if len(breakers) > 1 else _ro(next(iter(breakers)), k))
        return f"(and {v} (not {bt}))"

    adj = {}
    for a, b in bond_set:
        adj.setdefault(a, []).append(b)
        adj.setdefault(b, []).append(a)

    alts = []
    for path in _all_simple_paths(Q1, Q2, adj):
        parts = [sbv(path[i], path[i+1]) for i in range(len(path) - 1)]
        alts.append(f"(and {' '.join(parts)})" if len(parts) > 1 else parts[0])

    alts = list(dict.fromkeys(alts))
    if not alts:
        return "false"
    return f"(or {' '.join(alts)})" if len(alts) > 1 else alts[0]


# ─── SMT emitter ─────────────────────────────────────────────────────────────

def emit_smt(rpn, H, mode, out):
    lines = []
    app = lines.append

    tokens      = rpn.tokens
    all_bonds   = rpn.all_bonds_set
    all_holds   = rpn.all_holds_set
    transitions = rpn.transitions
    all_bonds_set_f = set(all_bonds)
    tparcb_set  = {(T, P, Q1, Q2) for T, P, Q1, Q2 in rpn.tparcb}

    def is_break_bond(T, P, Q1, Q2):
        a, b = _canon(Q1, Q2); return (T, P, a, b) in tparcb_set

    is_causal    = (mode == 'causal')
    is_noncausal = (mode == 'noncausal')
    needs_hist   = is_causal or is_noncausal

    # ── preamble ─────────────────────────────────────────────────────────────
    sem_str = {'forward': 'Forward-only', 'causal': 'Forward+Causal',
               'noncausal': 'Forward+OC'}[mode]
    app(f"; {sem_str} RPN reachability — generated by PetriSMTNew.py")
    app(f"; horizon={H}  semantics={mode}")
    logic = "QF_UF" if mode == 'forward' else "QF_LIA"
    app(f"(set-logic {logic})")
    app("")

    # ── declare state variables ───────────────────────────────────────────────
    for P, Q in all_holds:
        for k in range(H + 1):
            app(f"(declare-const {_h(P,Q,k)} Bool)")
    app("")
    for P, Q1, Q2 in all_bonds:
        for k in range(H + 1):
            app(f"(declare-const {_hb(P,Q1,Q2,k)} Bool)")
    app("")
    for T in transitions:
        for k in range(H):
            app(f"(declare-const {_fi(T,k)} Bool)")
    app("")

    if is_causal:
        for T in transitions:
            for k in range(H):
                app(f"(declare-const {_rc(T,k)} Bool)")
        app("")
    if is_noncausal:
        for T in transitions:
            for k in range(H):
                app(f"(declare-const {_ro(T,k)} Bool)")
        app("")

    if needs_hist:
        for T in transitions:
            for k in range(H + 1):
                app(f"(declare-const {_hist(T,k)} Int)")
        app("")

    # live occurrence variables (noncausal): live_T_j_k = the firing of T at
    # step j is still unreversed at time k. Mirrors the ASP transHistory
    # multiset: fires adds an entry (rule 190/120 + 197), reversesOC pops only
    # the maximal entry (rules 129-136 in nonCausalCycles.lp).
    if is_noncausal:
        for T in transitions:
            for j in range(H):
                for k in range(j + 1, H + 1):
                    app(f"(declare-const {_live(T,j,k)} Bool)")
        app("")

    # ── connectivity variables (forward Cond3 + bond travel) ─────────────────
    relevant_conn = set()
    for T in transitions:
        out_pairs = sorted(rpn.tokenOutArc[T])
        for i, (P1, Q1) in enumerate(out_pairs):
            for P2, Q2 in out_pairs[i+1:]:
                if P1 != P2 and Q1 != Q2:
                    for P_in in rpn.input_places[T]:
                        relevant_conn.add((P_in, _canon(Q1, Q2)))
    for P, Q1, Q2 in all_bonds:
        relevant_conn.add((P, _canon(Q1, Q2)))
        for R in tokens:
            if R not in (Q1, Q2):
                relevant_conn.add((P, _canon(R, Q1)))
                relevant_conn.add((P, _canon(R, Q2)))
    if is_causal:
        for T in transitions:
            for P_in, T2, Q in rpn.ptarc:
                if T2 != T:
                    continue
                P_out = rpn.out_place.get((T, Q))
                if P_out:
                    for R in tokens:
                        if R != Q:
                            relevant_conn.add((P_out, _canon(Q, R)))
        for T1 in transitions:
            for T2, Q, Q1 in rpn.dep_dynamic.get(T1, []):
                Qa, Qb = _canon(Q, Q1)
                for bP, bQ1, bQ2 in all_bonds:
                    if (bQ1, bQ2) == (Qa, Qb) or bQ1 in (Q, Q1) or bQ2 in (Q, Q1):
                        relevant_conn.add((bP, (Qa, Qb)))

    if relevant_conn:
        app("; conn variables")
    for P, (Qa, Qb) in sorted(relevant_conn):
        for k in range(H + 1):
            app(f"(declare-const {_cv(P,Qa,Qb,k)} Bool)")
    app("")

    # sc_comp variables (noncausal): sc(Q1,Q2,k) cross-place still-connected
    sc_pairs = set()
    if is_noncausal:
        for T in transitions:
            if T in rpn.irreversible:
                continue
            for P, Q1 in rpn.tokenOutArc[T]:
                for Q2 in tokens:
                    if Q2 != Q1:
                        sc_pairs.add(_canon(Q1, Q2))
        if sc_pairs:
            app("; sc_comp variables (still-connected cross-place, per transition step)")
        for Qa, Qb in sorted(sc_pairs):
            for k in range(H):     # k = 0..H-1 (one per transition step)
                app(f"(declare-const {_sc(Qa,Qb,k)} Bool)")
        app("")

    # sc_at variables (noncausal): sc_at_P_Q1_Q2_k = stillConnected(P,Q1,Q2,k)
    # Precomputed per (P,Q1,Q2) to avoid inlining the same path formula many times.
    relevant_sc_at = set()
    if is_noncausal:
        bond_types_set = set(_canon(bQ1, bQ2) for bP, bQ1, bQ2 in all_bonds)
        for Qa, Qb in sorted(bond_types_set):
            rel_P = sorted(set(bP for bP, bQ1, bQ2 in all_bonds
                               if bQ1 in (Qa, Qb) or bQ2 in (Qa, Qb)))
            bset_cache = {}
            for P in rel_P:
                if P not in bset_cache:
                    bset_cache[P] = {_canon(bQ1, bQ2)
                                     for bP2, bQ1, bQ2 in all_bonds if bP2 == P}
                bset_P = bset_cache[P]
                # Static check: any path Qa->Qb at P?
                if _sc_at_formula(P, Qa, Qb, 0, tokens, all_bonds,
                                   rpn.break_type_by_type) != "false":
                    relevant_sc_at.add((P, Qa, Qb))
        if relevant_sc_at:
            app("; sc_at variables (same-place still-connected)")
        for P, Qa, Qb in sorted(relevant_sc_at):
            for k in range(H):
                app(f"(declare-const {_scv(P,Qa,Qb,k)} Bool)")
        app("")

    # ── initial state ─────────────────────────────────────────────────────────
    app("; initial state")
    init_h = set(rpn.initial_holds)
    for P, Q in all_holds:
        v = "true" if (P, Q) in init_h else "false"
        app(f"(assert (= {_h(P,Q,0)} {v}))")
    init_b = set(rpn.initial_bonds)
    for P, Q1, Q2 in all_bonds:
        v = "true" if (P, Q1, Q2) in init_b else "false"
        app(f"(assert (= {_hb(P,Q1,Q2,0)} {v}))")
    app("")

    if needs_hist:
        for T in transitions:
            app(f"(assert (= {_hist(T,0)} 0))")
        app("")

    for P, (Qa, Qb) in sorted(relevant_conn):
        f = _conn_formula(P, Qa, Qb, 0, tokens, all_bonds)
        app(f"(assert (= {_cv(P,Qa,Qb,0)} {f}))")
    app("")

    # ── at-most-one action per step ───────────────────────────────────────────
    app("; at-most-one action per step")
    for k in range(H):
        acts = [_fi(T, k) for T in transitions]
        if is_causal:
            acts += [_rc(T, k) for T in transitions]
        if is_noncausal:
            acts += [_ro(T, k) for T in transitions]
        for i, a1 in enumerate(acts):
            for a2 in acts[i+1:]:
                app(f"(assert (not (and {a1} {a2})))")
    app("")

    # ── per-step encoding ─────────────────────────────────────────────────────
    for k in range(H):
        app(f"; step {k}→{k+1}")

        # sc_comp at step k: computed from hb_k and revOC_k
        if is_noncausal:
            for Qa, Qb in sorted(sc_pairs):
                f = _sc_formula(Qa, Qb, k, tokens, all_bonds, rpn.break_type_by_type)
                app(f"(assert (= {_sc(Qa,Qb,k)} {f}))")

        # sc_at at step k: stillConnected(P,Q1,Q2,k) — same-place, non-broken bonds
        sc_at_k = {}
        if is_noncausal:
            for P, Qa, Qb in sorted(relevant_sc_at):
                f = _sc_at_formula(P, Qa, Qb, k, tokens, all_bonds,
                                   rpn.break_type_by_type)
                app(f"(assert (= {_scv(P,Qa,Qb,k)} {f}))")
                sc_at_k[(P, Qa, Qb)] = _scv(P, Qa, Qb, k)

        conn_at_k = {(P, Qa, Qb): _cv(P, Qa, Qb, k)
                     for P, (Qa, Qb) in sorted(relevant_conn)}

        def get_conn(P, A, B):
            a, b = _canon(A, B)
            return conn_at_k.get((P, a, b), "false")

        def present(P, Q):
            parts = [_h(P, Q, k)]
            for bP, bQ1, bQ2 in all_bonds:
                if bP == P and (bQ1 == Q or bQ2 == Q):
                    parts.append(_hb(P, bQ1, bQ2, k))
            return f"(or {' '.join(parts)})" if len(parts) > 1 else parts[0]

        # ── forward enabledness ───────────────────────────────────────────────
        ptarcb_set2 = {(p, t, a, b) for p, t, a, b in rpn.ptarcb}
        fwd_conds_per_T = {}   # saved for must-act
        for T in transitions:
            conds = []
            for P, Q in sorted(rpn.tokenInArc[T]):
                conds.append(present(P, Q))
            for P, Q1, Q2 in rpn.bond_in[T]:
                conds.append(_hb(P, Q1, Q2, k))
            for P, Q in rpn.absence[T]:
                parts = [f"(not {_h(P,Q,k)})"]
                for bP, bQ1, bQ2 in all_bonds:
                    if bP == P and (bQ1 == Q or bQ2 == Q):
                        parts.append(f"(not {_hb(P,bQ1,bQ2,k)})")
                conds.append(f"(and {' '.join(parts)})" if len(parts) > 1 else parts[0])
            for P, Q1, Q2 in rpn.absence_b[T]:
                conds.append(f"(not {_hb(P,Q1,Q2,k)})")
            out_pairs = sorted(rpn.tokenOutArc[T])
            for i, (P1, Q1) in enumerate(out_pairs):
                for P2, Q2 in out_pairs[i+1:]:
                    if P1 != P2 and Q1 != Q2:
                        for P_in in sorted(rpn.input_places[T]):
                            cv = get_conn(P_in, Q1, Q2)
                            if cv != "false":
                                conds.append(f"(not {cv})")
            for P_out, Q1, Q2 in rpn.bond_out[T]:
                for P_in in sorted(rpn.input_places[T]):
                    if (P_in, T, Q1, Q2) not in ptarcb_set2:
                        if (P_in, Q1, Q2) in all_bonds_set_f:
                            conds.append(f"(not {_hb(P_in,Q1,Q2,k)})")
            if conds:
                body = f"(and {' '.join(conds)})" if len(conds) > 1 else conds[0]
                app(f"(assert (=> {_fi(T,k)} {body}))")
                fwd_conds_per_T[T] = conds

        # ── causal enabledness ────────────────────────────────────────────────
        if is_causal:
            for T in transitions:
                if T in rpn.irreversible:
                    app(f"(assert (not {_rc(T,k)}))")
                    continue
                app(f"(assert (=> {_rc(T,k)} (> {_hist(T,k)} 0)))")
                dep_T2s = set(rpn.dep_static.get(T, set()))
                for T2 in transitions:
                    if T2 != T and T in rpn.dep_static.get(T2, set()):
                        dep_T2s.add(T2)
                dyn_pairs = {}
                for T2, Q, Q1 in rpn.dep_dynamic.get(T, []):
                    if T2 == T:
                        continue
                    Qa, Qb = _canon(Q, Q1)
                    cp = [conn_at_k[(P, Qa, Qb)]
                          for P, (A, B) in sorted(relevant_conn)
                          if (A, B) == (Qa, Qb) and (P, A, B) in conn_at_k]
                    if cp:
                        dyn_pairs.setdefault(T2, []).append(
                            f"(or {' '.join(cp)})" if len(cp) > 1 else cp[0])
                for T2 in transitions:
                    if T2 == T:
                        continue
                    for T_dep, Q, Q1 in rpn.dep_dynamic.get(T2, []):
                        if T_dep != T:
                            continue
                        Qa, Qb = _canon(Q, Q1)
                        cp = [conn_at_k[(P, Qa, Qb)]
                              for P, (A, B) in sorted(relevant_conn)
                              if (A, B) == (Qa, Qb) and (P, A, B) in conn_at_k]
                        if cp:
                            dyn_pairs.setdefault(T2, []).append(
                                f"(or {' '.join(cp)})" if len(cp) > 1 else cp[0])
                dep_nr = []
                for T2 in sorted(set(dep_T2s) | set(dyn_pairs)):
                    dc = []
                    if T2 in dep_T2s:
                        dc.append("true")
                    if T2 in dyn_pairs:
                        dc.extend(dyn_pairs[T2])
                    dc_expr = (f"(or {' '.join(dc)})" if len(dc) > 1 else dc[0]) if dc else "false"
                    if dc_expr == "false":
                        continue
                    dep_nr.append(f"(and (> {_hist(T2,k)} 0) (> {_hist(T2,k)} {_hist(T,k)}) {dc_expr})")
                if dep_nr:
                    dnr = f"(or {' '.join(dep_nr)})" if len(dep_nr) > 1 else dep_nr[0]
                    app(f"(assert (=> {_rc(T,k)} (not {dnr})))")

        # ── OC enabledness ────────────────────────────────────────────────────
        if is_noncausal:
            for T in transitions:
                if T in rpn.irreversible:
                    app(f"(assert (not {_ro(T,k)}))")
                else:
                    app(f"(assert (=> {_ro(T,k)} (> {_hist(T,k)} 0)))")

        # ── must-act + anti-flip (noncausal) ─────────────────────────────────────
        if is_noncausal:
            acts = [_fi(T, k) for T in transitions] + [_ro(T, k) for T in transitions]
            some_act = f"(or {' '.join(acts)})" if len(acts) > 1 else acts[0]
            # forward must-act: if T is forward-enabled, some action must happen
            for T in transitions:
                cs = fwd_conds_per_T.get(T)
                if cs:
                    body = f"(and {' '.join(cs)})" if len(cs) > 1 else cs[0]
                    app(f"(assert (=> {body} {some_act}))")
            # OC must-act: if T has history > 0, some action must happen
            for T in transitions:
                if T not in rpn.irreversible:
                    app(f"(assert (=> (> {_hist(T,k)} 0) {some_act}))")
            # Anti-flip: fires(T,k) AND revOC(T,k+1) blocked when other T2 enabled at k
            #            revOC(T,k) AND fires(T,k+1) blocked when other T2 enabled at k
            # (ASP: :- fires(T,TS), reversesOC(T,TS+1), enabled/enabledOC(T2,TS), T2!=T)
            if k < H - 1:
                for T in transitions:
                    if T in rpn.irreversible:
                        continue
                    fi_k  = _fi(T, k)
                    ro_k  = _ro(T, k)
                    ro_k1 = _ro(T, k + 1)
                    fi_k1 = _fi(T, k + 1)
                    for T2 in transitions:
                        if T2 == T:
                            continue
                        # OC-enabled T2: hist_T2_k > 0
                        if T2 not in rpn.irreversible:
                            oc2 = f"(> {_hist(T2,k)} 0)"
                            app(f"(assert (=> (and {fi_k} {ro_k1}) (not {oc2})))")
                            app(f"(assert (=> (and {ro_k} {fi_k1}) (not {oc2})))")
                        # Forward-enabled T2
                        cs2 = fwd_conds_per_T.get(T2)
                        if cs2:
                            en2 = f"(and {' '.join(cs2)})" if len(cs2) > 1 else cs2[0]
                            app(f"(assert (=> (and {fi_k} {ro_k1}) (not {en2})))")
                            app(f"(assert (=> (and {ro_k} {fi_k1}) (not {en2})))")

        # ── accumulate del/add/delBond/addBond ────────────────────────────────

        del_pq   = defaultdict(list)
        add_pq   = defaultdict(list)
        del_bond = defaultdict(list)
        add_bond = defaultdict(list)

        # ── forward effects ───────────────────────────────────────────────────
        for P, T, Q in rpn.ptarc:
            del_pq[(P, Q)].append(_fi(T, k))
        for T, P, Q in rpn.tparc:
            add_pq[(P, Q)].append(_fi(T, k))
        for P, T, Q1, Q2 in rpn.ptarcb:
            del_bond[(P, Q1, Q2)].append(_fi(T, k))
        for T, P, Q1, Q2 in rpn.tparcb:
            add_bond[(P, Q1, Q2)].append(_fi(T, k))

        # forward bond travel
        for (P_in, Q), trans_set in rpn.moves_from.items():
            if not trans_set:
                continue
            fires_any = (f"(or {' '.join(_fi(T,k) for T in sorted(trans_set))})"
                         if len(trans_set) > 1 else _fi(next(iter(trans_set)), k))
            for bP, bQ1, bQ2 in all_bonds:
                if bP != P_in:
                    continue
                if bQ1 != Q and bQ2 != Q:
                    cv1 = get_conn(P_in, Q, bQ1)
                    cv2 = get_conn(P_in, Q, bQ2)
                    cc = None
                    if cv1 != "false" and cv2 != "false":
                        cc = f"(or {cv1} {cv2})"
                    elif cv1 != "false":
                        cc = cv1
                    elif cv2 != "false":
                        cc = cv2
                    if cc is None:
                        continue
                    del_bond[(P_in, bQ1, bQ2)].append(f"(and {fires_any} {cc} {_hb(P_in,bQ1,bQ2,k)})")
                else:
                    del_bond[(P_in, bQ1, bQ2)].append(f"(and {fires_any} {_hb(P_in,bQ1,bQ2,k)})")

                for T in sorted(trans_set):
                    P_out = None
                    for T2, Pout, Q2 in rpn.tparc:
                        if T2 == T and Q2 == Q:
                            P_out = Pout; break
                    if P_out is None:
                        for T2, Pout, bq1, bq2 in rpn.tparcb:
                            if T2 == T and (bq1 == Q or bq2 == Q):
                                P_out = Pout; break
                    if P_out is None:
                        continue
                    if (P_out,) + _canon(bQ1, bQ2) not in all_bonds_set_f:
                        continue
                    if bQ1 != Q and bQ2 != Q:
                        cv1 = get_conn(P_in, Q, bQ1)
                        cv2 = get_conn(P_in, Q, bQ2)
                        cc = None
                        if cv1 != "false" and cv2 != "false":
                            cc = f"(or {cv1} {cv2})"
                        elif cv1 != "false":
                            cc = cv1
                        elif cv2 != "false":
                            cc = cv2
                        if cc is None:
                            continue
                        add_bond[(P_out, bQ1, bQ2)].append(f"(and {_fi(T,k)} {cc} {_hb(P_in,bQ1,bQ2,k)})")
                    else:
                        add_bond[(P_out, bQ1, bQ2)].append(f"(and {_fi(T,k)} {_hb(P_in,bQ1,bQ2,k)})")

        # ── causal reversal effects ───────────────────────────────────────────
        if is_causal:
            for T in transitions:
                if T in rpn.irreversible:
                    continue
                rc = _rc(T, k)
                for T2, P_out, Q in rpn.tparc:
                    if T2 != T:
                        continue
                    del_pq[(P_out, Q)].append(rc)
                    for bP, bQ1, bQ2 in all_bonds:
                        if bP != P_out:
                            continue
                        for Q_c in (bQ1, bQ2):
                            if Q_c == Q:
                                continue
                            cv = get_conn(P_out, Q, Q_c)
                            if cv != "false" and (P_out, Q_c) in set(all_holds):
                                del_pq[(P_out, Q_c)].append(f"(and {rc} {cv})")

                moved = set()
                for P_in, T2, Q in rpn.ptarc:
                    if T2 == T:
                        P_out = rpn.out_place.get((T, Q))
                        if P_out:
                            moved.add((P_in, Q, P_out))
                for P_in, T2, Q1, Q2 in rpn.ptarcb:
                    if T2 == T:
                        for Q in (Q1, Q2):
                            P_out = rpn.out_place.get((T, Q))
                            if P_out:
                                moved.add((P_in, Q, P_out))

                for P_in, Q, P_out in sorted(moved):
                    no_nb = []
                    for bP, bQ1, bQ2 in all_bonds:
                        if bP != P_out:
                            continue
                        if bQ1 != Q and bQ2 != Q:
                            continue
                        oq = bQ2 if bQ1 == Q else bQ1
                        if not is_break_bond(T, P_out, Q, oq):
                            no_nb.append(f"(not {_hb(P_out,bQ1,bQ2,k)})")
                    sr = f"(and {rc} {' '.join(no_nb)})" if no_nb else rc
                    if (P_in, Q) in set(all_holds):
                        add_pq[(P_in, Q)].append(sr)

                for P_in, T2, Q1d in rpn.ptarc:
                    if T2 != T:
                        continue
                    P_out = rpn.out_place.get((T, Q1d))
                    if P_out is None:
                        continue
                    for Q_c in tokens:
                        if Q_c == Q1d:
                            continue
                        if (P_in, Q_c) not in set(all_holds):
                            continue
                        cv = get_conn(P_out, Q1d, Q_c)
                        if cv == "false":
                            continue
                        if is_break_bond(T, P_out, Q_c, Q1d):
                            continue
                        add_pq[(P_in, Q_c)].append(f"(and {rc} {cv})")

                for T2, P_out, Q1, Q2 in rpn.tparcb:
                    if T2 == T:
                        del_bond[(P_out, Q1, Q2)].append(rc)
                for T2, P_out, Q in rpn.tparc:
                    if T2 != T:
                        continue
                    for bP, bQ1, bQ2 in all_bonds:
                        if bP != P_out:
                            continue
                        cv1 = get_conn(P_out, Q, bQ1)
                        cv2 = get_conn(P_out, Q, bQ2)
                        cc = None
                        if cv1 != "false" and cv2 != "false":
                            cc = f"(or {cv1} {cv2})"
                        elif cv1 != "false":
                            cc = cv1
                        elif cv2 != "false":
                            cc = cv2
                        if cc:
                            del_bond[(P_out, bQ1, bQ2)].append(f"(and {rc} {_hb(P_out,bQ1,bQ2,k)} {cc})")
                for P_in, T2, Q1b, Q2b in rpn.ptarcb:
                    if T2 == T and (P_in, Q1b, Q2b) in all_bonds_set_f:
                        add_bond[(P_in, Q1b, Q2b)].append(rc)
                for P_in, T2, Q in rpn.ptarc:
                    if T2 != T:
                        continue
                    P_out = rpn.out_place.get((T, Q))
                    if P_out is None:
                        continue
                    for bP, bQ1, bQ2 in all_bonds:
                        if bP != P_out or is_break_bond(T, P_out, bQ1, bQ2):
                            continue
                        cv1 = get_conn(P_out, Q, bQ1)
                        cv2 = get_conn(P_out, Q, bQ2)
                        cc = None
                        if cv1 != "false" and cv2 != "false":
                            cc = f"(or {cv1} {cv2})"
                        elif cv1 != "false":
                            cc = cv1
                        elif cv2 != "false":
                            cc = cv2
                        if cc and (P_in,) + _canon(bQ1, bQ2) in all_bonds_set_f:
                            add_bond[(P_in, bQ1, bQ2)].append(f"(and {rc} {_hb(P_out,bQ1,bQ2,k)} {cc})")

        # ── OC reversal effects ───────────────────────────────────────────────
        if is_noncausal:
            # Hoisting: repeated sub-formulas (lastTrans, not_lastPlace, …) are
            # emitted ONCE per step as a named (define-fun … () Bool …) and then
            # referenced by name everywhere. Without this, each formula is
            # re-inlined verbatim into every del_bond/add_bond term of every
            # bond, multiplying (#terms per bond) × (formula size) and producing
            # multi-GB output on dense bond graphs. Pure hoisting — the defined
            # name is by construction equivalent to the formula it replaces, so
            # the encoded semantics are unchanged.
            _step_defs = {}
            def memo_def(name, formula):
                if formula in ("true", "false") or formula.startswith(("fires_", "revOC_", "revC_")):
                    return formula          # constants/atoms: no point defining
                prev = _step_defs.get(name)
                if prev is None:
                    app(f"(define-fun {name} () Bool {formula})")
                    _step_defs[name] = formula
                else:
                    assert prev == formula, f"memo_def collision for {name}"
                return name

            # break_type_expr: OR of revOC for T that creates this bond type
            def break_type_expr(Q1, Q2):
                Qa, Qb = _canon(Q1, Q2)
                ts = rpn.break_type_by_type.get((Qa, Qb), set())
                if not ts:
                    return "false"
                parts = [_ro(T, k) for T in sorted(ts)]
                return f"(or {' '.join(parts)})" if len(parts) > 1 else parts[0]

            # sc_comp variable accessor
            def sc_var(Q1, Q2):
                a, b = _canon(Q1, Q2)
                if (a, b) in sc_pairs:
                    return _sc(a, b, k)
                return "false"

            # any_hb(Q1,Q2): bond exists at any place
            def any_hb_expr(Q1, Q2):
                Qa, Qb = _canon(Q1, Q2)
                ps = [P for P, bQ1, bQ2 in all_bonds if (bQ1, bQ2) == (Qa, Qb)]
                if not ps:
                    return "false"
                return (f"(or {' '.join(_hb(P,Qa,Qb,k) for P in ps)})"
                        if len(ps) > 1 else _hb(ps[0], Qa, Qb, k))

            # any_sc_bond: holdsbonds(_,Q1,Q2) AND stillConnected(_,Q1,Q2).
            # Uses precomputed sc_at_P_Q1_Q2_k variables (same-place, non-broken bonds).
            # P1 (holdsbonds) and P2 (stillConnected) may differ per ASP cascade rule.
            def any_sc_bond_expr(Q1, Q2):
                hb = any_hb_expr(Q1, Q2)
                if hb == "false":
                    return "false"
                Qa, Qb = _canon(Q1, Q2)
                sc_parts = [sc_at_k[(P, Qa, Qb)]
                            for P in sorted(set(bP for bP, bQ1, bQ2 in all_bonds
                                               if bQ1 in (Qa, Qb) or bQ2 in (Qa, Qb)))
                            if (P, Qa, Qb) in sc_at_k]
                if not sc_parts:
                    return "false"
                sc = (f"(or {' '.join(sc_parts)})"
                      if len(sc_parts) > 1 else sc_parts[0])
                return memo_def(f"ase_{Qa}_{Qb}_{k}", f"(and {hb} {sc})")

            # sc_comp for Q1 reaching Qr (using sc vars or inline for Q1==Qr)
            def in_sc_comp(Q1, Qr):
                if Q1 == Qr:
                    return "true"
                return sc_var(Q1, Qr)

            # producers of Q: transitions that have Q in output
            prod = rpn.producers

            # lastTrans_T_Q: T has highest hist among ALL users of Q.
            # Matches ASP usesCommon:
            #   Direct: T2 directly outputs Q (tokenOutArc(T2,_,Q))
            #   Indirect: T2 outputs Q' AND T also outputs Q' (reversalUsesToken(T,Q'))
            #             AND Q' connected to Q.
            # Key: indirect only counts when the REVERSING transition T itself
            # directly outputs Q' — otherwise usesCommon(T2,Q') can't fire via
            # reversalUsesToken (which requires T_prime to reverse OC AND output Q').
            # T_prime must be different from T2, so only T (the reverser) can be T_prime.
            def lastTrans_expr(T, Q):
                # T has highest hist among ALL users of Q.
                # Direct: T2 outputs Q.
                # Indirect via Q': T2 outputs Q' AND T also outputs Q'
                #   (matches ASP usesCommon: needs reversalUsesToken(T,Q') to fire,
                #    which requires T to reverse OC AND directly output Q').
                T_out = {Q2 for P2, Q2 in rpn.tokenOutArc.get(T, set())}
                parts = []
                seen_T2 = set()
                # Direct producers
                for T2 in sorted(prod.get(Q, set())):
                    if T2 == T:
                        continue
                    parts.append(f"(or (= {_hist(T2,k)} 0) (>= {_hist(T,k)} {_hist(T2,k)}))")
                    seen_T2.add(T2)
                # Indirect producers via Q' that T also directly outputs
                for T2 in transitions:
                    if T2 == T or T2 in seen_T2:
                        continue
                    cv_parts = []
                    for P_out2, Q2 in rpn.tokenOutArc.get(T2, set()):
                        if Q2 == Q or Q2 not in T_out:
                            continue
                        Qa, Qb = _canon(Q, Q2)
                        # ASP usesCommon propagates Q~Q2 via `connected`, which is RAW
                        # (holdsbonds closure, lines 169-170 of forwardCycles) AND
                        # TRANSITIVE — "connected at SOME place" — not a single direct
                        # bond. Look up the transitive connectivity variable directly:
                        # it is the raw connected/2 ASP uses, and is False at runtime
                        # when no bond path exists. The earlier direct-bond gate (and
                        # the break-aware wrapper) dropped indirect competitors — e.g.
                        # t6, which outputs a13 with a13~a3 via an indirect path, so the
                        # reverser wrongly looked like a3's lastTrans and the cascade
                        # mis-fired. Mirrors the already-validated not_lastPlace_expr.
                        for P_any, (A, B) in sorted(relevant_conn):
                            if (A, B) == (Qa, Qb):
                                cv2 = conn_at_k.get((P_any, A, B), "false")
                                if cv2 != "false":
                                    cv_parts.append(cv2)
                    if cv_parts:
                        conn_any = (f"(or {' '.join(cv_parts)})"
                                    if len(cv_parts) > 1 else cv_parts[0])
                        parts.append(f"(or (not {conn_any}) "
                                     f"(= {_hist(T2,k)} 0) "
                                     f"(>= {_hist(T,k)} {_hist(T2,k)}))")
                        seen_T2.add(T2)
                if not parts:
                    return "true"
                return f"(and {' '.join(parts)})" if len(parts) > 1 else parts[0]

            # del(P,Q) OC: Q leaves a transition's OWN output place when that
            # transition reverses AND is lastTrans(Q). A token must only be removed
            # by the transition responsible for its current position — not by every
            # producer of Q everywhere Q happens to be (which deletes tokens that a
            # later transition relocated).
            # Faithful to ASP rule:
            #   del(P,Q,TS) :- holds(P,Q,TS), not stillConnected(P,Q,_,TS),
            #                  reversalUsesToken(T,Q,TS).
            #   reversalUsesToken(T,Q,TS) :- tokenOutArc(T,_,Q), reversesOC(T,TS).
            # Q leaves ANY place P where it is no longer still-connected, as soon as
            # SOME transition that outputs Q reverses (not only T's own output place,
            # not gated by lastTrans). The holds(P,Q,k) factor is applied by the frame.
            for (P, Q) in sorted(set(all_holds)):
                ruses = [_ro(T, k) for T in sorted(prod.get(Q, set()))
                         if T not in rpn.irreversible]
                if not ruses:
                    continue
                ruse_expr = ruses[0] if len(ruses) == 1 else f"(or {' '.join(ruses)})"
                # not stillConnected(P,Q,_) at step k: AND over bonds (P,Q,Q') of (not sc_at)
                notsc = [f"(not {sc_at_k[(P, bQ1, bQ2)]})"
                         for bP, bQ1, bQ2 in all_bonds
                         if bP == P and (bQ1 == Q or bQ2 == Q) and (P, bQ1, bQ2) in sc_at_k]
                if notsc:
                    notsc_expr = notsc[0] if len(notsc) == 1 else f"(and {' '.join(notsc)})"
                    del_pq[(P, Q)].append(f"(and {notsc_expr} {ruse_expr})")
                else:
                    del_pq[(P, Q)].append(ruse_expr)

            # For each T that outputs Q (possible lastTrans): add/del/bond effects
            for T in transitions:
                if T in rpn.irreversible:
                    continue
                ro = _ro(T, k)
                trigger_base = ro  # revOC_T

                for Q in sorted({Q for P, Q in rpn.tokenOutArc[T]}):
                    lt = memo_def(f"lt_{T}_{Q}_{k}", lastTrans_expr(T, Q))
                    trigger = f"(and {trigger_base} {lt})" if lt != "true" else trigger_base

                    # add(P_in, Q): T reverses, T is lastTrans, Q not sc-anywhere
                    # no_sc_anywhere(Q)
                    no_sc_anyw = [f"(or (not {_hb(bP,bQ1,bQ2,k)}) {break_type_expr(bQ1,bQ2)})"
                                  for bP, bQ1, bQ2 in all_bonds
                                  if bQ1 == Q or bQ2 == Q]
                    if not no_sc_anyw:
                        no_sc_a_expr = "true"
                    else:
                        no_sc_a_expr = (f"(and {' '.join(no_sc_anyw)})"
                                        if len(no_sc_anyw) > 1 else no_sc_anyw[0])
                        no_sc_a_expr = memo_def(f"nosc_{Q}_{k}", no_sc_a_expr)

                    # tokenInArc(P_in, T, Q)
                    for P_in, T2, QQ in rpn.ptarc:
                        if T2 == T and QQ == Q and (P_in, Q) in set(all_holds):
                            add_pq[(P_in, Q)].append(f"(and {trigger} {no_sc_a_expr})")
                    for P_in, T2, Q1, Q2 in rpn.ptarcb:
                        if T2 == T and Q in (Q1, Q2) and (P_in, Q) in set(all_holds):
                            add_pq[(P_in, Q)].append(f"(and {trigger} {no_sc_a_expr})")

                    # delBond(P, Qa, Qb): Qa or Qb in sc-comp of Q
                    # Rule 2: Q is primary → delete all bonds of Q
                    # Cascade: delete bonds of sc-comp members
                    for bP, bQ1, bQ2 in all_bonds:
                        sc_qa = in_sc_comp(Q, bQ1)
                        sc_qb = in_sc_comp(Q, bQ2)
                        if sc_qa == "false" and sc_qb == "false":
                            continue
                        if sc_qa == "true" and sc_qb == "true":
                            sc_cond = "true"
                        elif sc_qa == "true":
                            sc_cond = "true"
                        elif sc_qb == "true":
                            sc_cond = "true"
                        else:
                            # both are sc vars
                            sc_cond = f"(or {sc_qa} {sc_qb})"
                        if sc_cond == "true":
                            del_bond[(bP, bQ1, bQ2)].append(trigger)
                        else:
                            del_bond[(bP, bQ1, bQ2)].append(f"(and {trigger} {sc_cond})")

                    # addBond(P_in, Qa, Qb): sc-comp bond travels to T's input
                    # tokenInArc(P_in, T, Q)
                    in_places_T_Q = set()
                    for P_in, T2, QQ in rpn.ptarc:
                        if T2 == T and QQ == Q:
                            in_places_T_Q.add(P_in)
                    for P_in, T2, Q1, Q2 in rpn.ptarcb:
                        if T2 == T and Q in (Q1, Q2):
                            in_places_T_Q.add(P_in)

                    for P_in in sorted(in_places_T_Q):
                        for bQ1, bQ2 in {(bQ1, bQ2) for bP, bQ1, bQ2 in all_bonds}:
                            if (P_in,) + _canon(bQ1, bQ2) not in all_bonds_set_f:
                                continue
                            sc_qa = in_sc_comp(Q, bQ1)
                            sc_qb = in_sc_comp(Q, bQ2)
                            if sc_qa == "false" and sc_qb == "false":
                                continue
                            if sc_qa == "true" and sc_qb == "true":
                                sc_cond = "true"
                            elif sc_qa == "true":
                                sc_cond = "true"
                            elif sc_qb == "true":
                                sc_cond = "true"
                            else:
                                sc_cond = f"(or {sc_qa} {sc_qb})"
                            # bond must exist somewhere AND be still-connected
                            ase = any_sc_bond_expr(bQ1, bQ2)
                            if ase == "false":
                                continue
                            if sc_cond == "true":
                                add_bond[(P_in, bQ1, bQ2)].append(f"(and {trigger} {ase})")
                            else:
                                add_bond[(P_in, bQ1, bQ2)].append(f"(and {trigger} {ase} {sc_cond})")

            # delBond from breakBond (place-independent bond-type break)
            for P, Q1, Q2 in all_bonds:
                bt = break_type_expr(Q1, Q2)
                if bt != "false":
                    del_bond[(P, Q1, Q2)].append(bt)

            # ── Orphan rule ───────────────────────────────────────────────────
            # add(P,Q) :- breakBond(_,Q,_), not lastPlace(_,Q), reversesOC(T),
            #             not stillConnected(_,Q,_), tokenInArc(P,T,Q)
            # Fires when Q's bond is broken but its "lastTrans" is an indirect
            # producer (doesn't directly output Q) → Q has no lastPlace.

            def not_lastPlace_expr(Q_orphan, T_rev):
                """Returns SMT formula for 'no direct producer of Q is lastTrans'.
                T_rev is the reversing transition (used to filter indirect competitors)."""
                T_rev_out = {Q2 for P2, Q2 in rpn.tokenOutArc.get(T_rev, set())}
                # Only T_d that can appear in usesCommon(T_d, Q_orphan) for this reversal.
                # usesCommon fires only if T_d outputs some Q' ∈ T_rev_out that is
                # bond-type-reachable from Q_orphan (via Rule 1 then Rule 2 transitively).
                bond_adj: dict = {}
                for _bP, _bQ1, _bQ2 in all_bonds:
                    bond_adj.setdefault(_bQ1, set()).add(_bQ2)
                    bond_adj.setdefault(_bQ2, set()).add(_bQ1)
                reach = {Q_orphan}
                _ch = True
                while _ch:
                    _ch = False
                    for _q in list(reach):
                        for _q2 in bond_adj.get(_q, ()):
                            if _q2 not in reach:
                                reach.add(_q2); _ch = True
                relevant_rev_out = T_rev_out & reach
                direct_prods_o = sorted(
                    T_d for T_d in prod.get(Q_orphan, set())
                    if any(Q2 in relevant_rev_out
                           for _P2, Q2 in rpn.tokenOutArc.get(T_d, set()))
                )
                if not direct_prods_o:
                    return "true"
                result_parts = []
                for T_d in direct_prods_o:
                    blocked = []
                    # Direct competitors
                    for T2 in direct_prods_o:
                        if T2 == T_d:
                            continue
                        blocked.append(f"(and (> {_hist(T2,k)} 0)"
                                       f" (< {_hist(T_d,k)} {_hist(T2,k)}))")
                    # Indirect competitors: T2 outputs Q' that T_rev also outputs,
                    # and Q' connected to Q_orphan.
                    seen_ind = set(direct_prods_o)
                    for T2 in transitions:
                        if T2 == T_d or T2 in seen_ind:
                            continue
                        cv_list = []
                        for P_o, Q2 in rpn.tokenOutArc.get(T2, set()):
                            if Q2 == Q_orphan or Q2 not in T_rev_out:
                                continue
                            Qa2, Qb2 = _canon(Q_orphan, Q2)
                            # ASP usesCommon propagates Q_orphan~Q2 via `connected`,
                            # which is RAW (holdsbonds closure) AND TRANSITIVE — not a
                            # single direct bond. In a linear chain a-b-c-d, reversing
                            # the middle bond makes the latest producer (e.g. t3, which
                            # outputs c) a competitor of the orphan a even though there
                            # is no direct a-c bond: a~c holds via a-b-c. The earlier
                            # direct-bond gate hid that path and dropped t3 as a
                            # competitor, so `a` wrongly kept a lastPlace and the orphan
                            # addBond never fired. The connectivity variable for the
                            # (possibly indirect) pair already exists in relevant_conn
                            # whenever Q2 is a bond endpoint, so look it up directly: it
                            # is the raw transitive connected/2 we need, and it is False
                            # at runtime when no bond path exists (so no spurious block
                            # in xchain/star topologies).
                            for P_any, (A, B) in sorted(relevant_conn):
                                if (A, B) == (Qa2, Qb2):
                                    cv2 = conn_at_k.get((P_any, A, B), "false")
                                    if cv2 != "false":
                                        cv_list.append(cv2)
                        if cv_list:
                            conn_any = (f"(or {' '.join(cv_list)})"
                                        if len(cv_list) > 1 else cv_list[0])
                            blocked.append(f"(and {conn_any} (> {_hist(T2,k)} 0)"
                                           f" (< {_hist(T_d,k)} {_hist(T2,k)}))")
                            seen_ind.add(T2)
                    if not blocked:
                        return "false"
                    b_expr = (f"(or {' '.join(blocked)})"
                              if len(blocked) > 1 else blocked[0])
                    result_parts.append(f"(or (= {_hist(T_d,k)} 0) {b_expr})")
                if not result_parts:
                    return "true"
                return (f"(and {' '.join(result_parts)})"
                        if len(result_parts) > 1 else result_parts[0])

            # Apply orphan add for each reversing T
            for T_orp in transitions:
                if T_orp in rpn.irreversible:
                    continue
                ro_orp = _ro(T_orp, k)
                # Tokens that T_orp inputs (via ptarc or ptarcb)
                for Q_orp in sorted({Q for P, Q in rpn.tokenInArc.get(T_orp, set())}):
                    # break_fires_Q: breakBond fires for Q_orp at this step.
                    # Matches ASP: breakBond(P,Q,X) :- holdsbonds(P,Q,X), reversesOC(T), tparcb(T,_,Q,X).
                    # Use break_type_expr (same bond types as breakBond) AND bond must exist.
                    bp = []
                    for Q_other_n in tokens:
                        if Q_other_n == Q_orp:
                            continue
                        bt = break_type_expr(Q_orp, Q_other_n)
                        if bt == "false":
                            continue
                        hb_a = any_hb_expr(Q_orp, Q_other_n)
                        if hb_a != "false":
                            bp.append(f"(and {bt} {hb_a})")
                    if not bp:
                        continue
                    break_fires = (f"(or {' '.join(bp)})"
                                   if len(bp) > 1 else bp[0])
                    break_fires = memo_def(f"bfires_{Q_orp}_{k}", break_fires)
                    # not_lastPlace
                    nlp = memo_def(f"nlp_{Q_orp}_{T_orp}_{k}",
                                   not_lastPlace_expr(Q_orp, T_orp))
                    if nlp == "false":
                        continue
                    # no_sc_anywhere
                    nsa = [f"(or (not {_hb(bP,bQ1,bQ2,k)}) {break_type_expr(bQ1,bQ2)})"
                           for bP, bQ1, bQ2 in all_bonds
                           if bQ1 == Q_orp or bQ2 == Q_orp]
                    nsa_expr = ("true" if not nsa else
                                memo_def(f"nosc_{Q_orp}_{k}",
                                         (f"(and {' '.join(nsa)})"
                                          if len(nsa) > 1 else nsa[0])))
                    # Collect P_in for T_orp, Q_orp
                    for P_in_o, T2_o, QQ_o in rpn.ptarc:
                        if T2_o == T_orp and QQ_o == Q_orp and (P_in_o, Q_orp) in set(all_holds):
                            cond = (f"(and {ro_orp} {break_fires} {nsa_expr})"
                                    if nlp == "true" else
                                    f"(and {ro_orp} {break_fires} {nlp} {nsa_expr})")
                            add_pq[(P_in_o, Q_orp)].append(cond)
                    for P_in_o, T2_o, Q1_o, Q2_o in rpn.ptarcb:
                        if T2_o == T_orp and Q_orp in (Q1_o, Q2_o) and (P_in_o, Q_orp) in set(all_holds):
                            cond = (f"(and {ro_orp} {break_fires} {nsa_expr})"
                                    if nlp == "true" else
                                    f"(and {ro_orp} {break_fires} {nlp} {nsa_expr})")
                            add_pq[(P_in_o, Q_orp)].append(cond)

                    # Orphan bond rule: if Q_orp is orphan, its sc-bonds travel
                    # to T_orp's OUTPUT place (tokenOutArc(T_orp,To,Q_orp)).
                    # ASP: addBond(To,Q1,Q2) :- breakBond(_,Q1,_), not lastPlace(_,Q1),
                    #       not lastPlace(_,Q2), holdsbonds(_,Q1,Q2), stillConn, reversesOC(T),
                    #       tokenOutArc(T,To,Q1).
                    # Cascade: addBond(To,Q2,Q3) :- addBond(To,_,Q2), sc(Q2,Q3), reversesOC.
                    # We model this as: sc-comp of Q_orp travels to each output place.
                    #
                    # Bond orphan trigger: ASP addBond rule does NOT require
                    # not stillConnected(_,Q,_) — that condition is only for the token add.
                    bond_orphan_trigger = (f"(and {ro_orp} {break_fires})"
                                           if nlp == "true" else
                                           f"(and {ro_orp} {break_fires} {nlp})")
                    # Output places for Q_orp (tokenOutArc(T_orp,To,Q_orp))
                    out_places_orp = {P2 for P2, Q2 in rpn.tokenOutArc.get(T_orp, set())
                                      if Q2 == Q_orp}

                    # SEED-EXISTENCE: the ASP primary orphan rule
                    #   addBond(To,Q_orp,Q2) :- breakBond(_,Q_orp,_), not lastPlace(Q_orp),
                    #       not lastPlace(Q2), holdsbonds(_,Q_orp,Q2), stillConnected.
                    # fires only if Q_orp has SOME still-connected partner Q2 that is
                    # itself not-lastPlace. Once any such seed fires, Q_orp becomes an
                    # added-bond endpoint and the CASCADE rule
                    #   addBond(To,Q2,Q3) :- addBond(To,_,Q2), holdsbonds(_,Q2,Q3), stillConn
                    # (which has NO lastPlace gate) pulls in Q_orp's ENTIRE still-connected
                    # component. So the lastPlace check belongs on the seed existence
                    # (once per Q_orp), NOT on every component bond. The old per-bond
                    # extra_nlp gate wrongly blocked cascade-reached bonds whose far
                    # endpoint happened to have a lastPlace (e.g. a13 in randomPN_41),
                    # making the bond drop instead of travel.
                    seed_parts = []
                    _bond_types = {_canon(b1, b2) for bP3, b1, b2 in all_bonds}
                    for Q2s in sorted(set(tokens) - {Q_orp}):
                        if _canon(Q_orp, Q2s) not in _bond_types:
                            continue
                        ase_s = any_sc_bond_expr(Q_orp, Q2s)
                        if ase_s == "false":
                            continue
                        nlp_s = memo_def(f"nlp_{Q2s}_{T_orp}_{k}",
                                         not_lastPlace_expr(Q2s, T_orp))
                        if nlp_s == "false":
                            continue
                        seed_parts.append(ase_s if nlp_s == "true"
                                          else f"(and {ase_s} {nlp_s})")
                    if not seed_parts:
                        seed_exists = "false"
                    elif len(seed_parts) == 1:
                        seed_exists = seed_parts[0]
                    else:
                        seed_exists = memo_def(f"seed_{Q_orp}_{T_orp}_{k}",
                                               f"(or {' '.join(seed_parts)})")
                    add_trigger = (bond_orphan_trigger if seed_exists == "true"
                                   else f"(and {bond_orphan_trigger} {seed_exists})")

                    for P_to in sorted(out_places_orp):
                        for bP, bQ1, bQ2 in all_bonds:
                            sc_qa = in_sc_comp(Q_orp, bQ1)
                            sc_qb = in_sc_comp(Q_orp, bQ2)
                            if sc_qa == "false" and sc_qb == "false":
                                continue
                            sc_cond = ("true" if sc_qa == "true" or sc_qb == "true"
                                       else f"(or {sc_qa} {sc_qb})")
                            # del bond from source (does not require both-orphan)
                            if sc_cond == "true":
                                del_bond[(bP, bQ1, bQ2)].append(bond_orphan_trigger)
                            else:
                                del_bond[(bP, bQ1, bQ2)].append(
                                    f"(and {bond_orphan_trigger} {sc_cond})")
                            # add bond to destination — full still-connected component
                            # of Q_orp travels, gated only by seed-existence (above).
                            if add_trigger == "false":
                                continue
                            dest_key = (P_to,) + _canon(bQ1, bQ2)
                            if dest_key not in all_bonds_set_f:
                                continue
                            ase = any_sc_bond_expr(bQ1, bQ2)
                            if ase == "false":
                                continue
                            term = (f"(and {add_trigger} {ase})" if sc_cond == "true"
                                    else f"(and {add_trigger} {ase} {sc_cond})")
                            add_bond[(P_to, bQ1, bQ2)].append(term)

        # ── holdsbonds update ─────────────────────────────────────────────────
        for P, Q1, Q2 in all_bonds:
            key = (P, Q1, Q2)
            dt = del_bond.get(key, [])
            at = add_bond.get(key, [])
            inertia = _hb(P, Q1, Q2, k)
            if dt:
                de = f"(or {' '.join(dt)})" if len(dt) > 1 else dt[0]
                inertia = f"(and {_hb(P,Q1,Q2,k)} (not {de}))"
            if at:
                ae = f"(or {' '.join(at)})" if len(at) > 1 else at[0]
                new_val = f"(or {inertia} {ae})"
            else:
                new_val = inertia
            app(f"(assert (= {_hb(P,Q1,Q2,k+1)} {new_val}))")

        # ── holds update ──────────────────────────────────────────────────────
        def bonded_at_k1(P, Q):
            parts = [_hb(P, bQ1, bQ2, k+1)
                     for bP, bQ1, bQ2 in all_bonds
                     if bP == P and (bQ1 == Q or bQ2 == Q)]
            if not parts:
                return "false"
            return f"(or {' '.join(parts)})" if len(parts) > 1 else parts[0]

        for P, Q in all_holds:
            dt = del_pq.get((P, Q), [])
            at = add_pq.get((P, Q), [])
            inertia = _h(P, Q, k)
            if dt:
                de = f"(or {' '.join(dt)})" if len(dt) > 1 else dt[0]
                inertia = f"(and {_h(P,Q,k)} (not {de}))"
            if at:
                ae = f"(or {' '.join(at)})" if len(at) > 1 else at[0]
                bonded = bonded_at_k1(P, Q)
                ap = f"(and {ae} (not {bonded}))" if bonded != "false" else ae
                new_val = f"(or {inertia} {ap})"
            else:
                new_val = inertia
            app(f"(assert (= {_h(P,Q,k+1)} {new_val}))")

        # ── connectivity update ───────────────────────────────────────────────
        for P, (Qa, Qb) in sorted(relevant_conn):
            f = _conn_formula(P, Qa, Qb, k+1, tokens, all_bonds)
            app(f"(assert (= {_cv(P,Qa,Qb,k+1)} {f}))")

        # ── history update ────────────────────────────────────────────────────
        if is_causal:
            for T in transitions:
                app(f"(assert (= {_hist(T,k+1)} "
                    f"(ite {_fi(T,k)} {k+1} (ite {_rc(T,k)} 0 {_hist(T,k)}))))")
        if is_noncausal:
            # transHistory multiset, faithful to nonCausalCycles.lp:
            #   fires(T,k)      -> new occurrence (T,k) becomes live at k+1
            #   reversesOC(T,k) -> pop ONLY the maximal (latest) live occurrence
            #                      (rules 129-132 keep H<max; rule 134 empties
            #                      only when a single entry existed)
            # hist_T_k is defined as (latest live firing step)+1, or 0 if none.
            # Live ASP entry values at a fixed step are pairwise distinct and
            # ordered like the firing steps of their occurrences, so all >0
            # tests and cross-transition comparisons on hist are preserved.
            for T in transitions:
                # occurrence created at this step
                app(f"(assert (= {_live(T,k,k+1)} {_fi(T,k)}))")
                # older occurrences: persist unless revOC pops them as topmost
                for j in range(k):
                    newer = [f"(not {_live(T,j2,k)})" for j2 in range(j + 1, k)]
                    if newer:
                        is_top = (f"(and {' '.join(newer)})"
                                  if len(newer) > 1 else newer[0])
                        popped = f"(and {_ro(T,k)} {is_top})"
                    else:
                        popped = _ro(T, k)
                    app(f"(assert (= {_live(T,j,k+1)} "
                        f"(and {_live(T,j,k)} (not {popped}))))")
                # hist_T_(k+1) = (max live j)+1, else 0
                expr = "0"
                for j in range(k + 1):
                    expr = f"(ite {_live(T,j,k+1)} {j+1} {expr})"
                app(f"(assert (= {_hist(T,k+1)} {expr}))")

        app("")

    # ── goals ─────────────────────────────────────────────────────────────────
    app("; goals")
    for P, Q, K in rpn.goal_holds:
        app(f"(assert {_h(P,Q,K)})")
    for P, Q1, Q2, K in rpn.goal_bonds:
        app(f"(assert {_hb(P,Q1,Q2,K)})")
    app("")

    app("(check-sat)")
    app("(get-model)")

    out.write('\n'.join(lines))
    out.write('\n')


# ─── main ─────────────────────────────────────────────────────────────────────

def main():
    ap = argparse.ArgumentParser(description="Forward/Causal/OC RPN → SMT-LIB 2")
    ap.add_argument('files', nargs='+', help='.lp files (net + reachability)')
    ap.add_argument('-s', '--semantics', default='noncausal',
                    choices=['forward', 'causal', 'noncausal'],
                    help='semantics (default: noncausal)')
    ap.add_argument('-d', '--depth', type=int, default=None,
                    help='override time horizon')
    ap.add_argument('-o', '--output', default=None,
                    help='output .smt2 file (default: stdout)')
    args = ap.parse_args()

    rpn = parse_lp(args.files)
    build_index(rpn)

    H = args.depth if args.depth is not None else rpn.time_horizon

    # When depth is overridden, remap goal time steps to H.
    # Goals are pinned at the original final step (time_horizon - 1); move them to H.
    if args.depth is not None:
        orig_K = rpn.time_horizon - 1
        rpn.goal_holds = [(P, Q, H) if K == orig_K else (P, Q, K)
                          for P, Q, K in rpn.goal_holds]
        rpn.goal_bonds = [(P, Q1, Q2, H) if K == orig_K else (P, Q1, Q2, K)
                          for P, Q1, Q2, K in rpn.goal_bonds]

    if args.output:
        with open(args.output, 'w') as f:
            emit_smt(rpn, H, args.semantics, f)
        print(f"Written to {args.output}", file=sys.stderr)
    else:
        emit_smt(rpn, H, args.semantics, sys.stdout)


if __name__ == '__main__':
    main()
