import argparse
import re
import sys
from collections import defaultdict
from itertools import combinations, product


_FACT = re.compile(r"^\s*([a-zA-Z_]\w*)\(([^)]*)\)\s*\.\s*(?:%.*)?$")
_POS_GOAL = re.compile(r"^\s*:-\s*not\s+([a-zA-Z_]\w*)\(([^)]*)\)\s*\.\s*(?:%.*)?$")
_NEG_GOAL = re.compile(r"^\s*:-\s*([a-zA-Z_]\w*)\(([^)]*)\)\s*\.\s*(?:%.*)?$")
_TIME = re.compile(r"\btime\s*\(\s*(\d+)\s*\.\.\s*(\d+)\s*\)")


def _args(s):
    return [x.strip() for x in s.split(",")]


def _canon(q1, q2):
    return (min(q1, q2), max(q1, q2))


class RPN:
    def __init__(self):
        self.places = set()
        self.transitions = set()
        self.tokens = set()
        self.ptarc = []
        self.tparc = []
        self.ptarcb = []
        self.tparcb = []
        self.ptarcabsence = []
        self.ptarcbabsence = []
        self.irreversible = set()
        self.initial_holds = []
        self.initial_bonds = []
        self.goal_holds = []
        self.goal_present = []
        self.goal_bonds = []
        self.forbid_holds = []
        self.forbid_bonds = []
        self.time_horizon = 10


def parse_lp(filenames):
    rpn = RPN()

    for filename in filenames:
        with open(filename, encoding="utf-8") as f:
            text = f.read()

        m = _TIME.search(text)
        if m:
            # ASP uses time(0..n) as action times, so states go up to n + 1.
            rpn.time_horizon = int(m.group(2)) + 1

        for raw in text.splitlines():
            line = re.sub("%.*", "", raw).strip()
            if not line:
                continue

            gm = _POS_GOAL.match(line)
            if gm:
                pred, a = gm.group(1), _args(gm.group(2))
                if pred == "holds" and len(a) == 3:
                    rpn.goal_holds.append((a[0], a[1], int(a[2])))
                elif pred == "present" and len(a) == 3:
                    # present/3 is the paper's `q in M(p)`: at p, bonded or free.
                    rpn.goal_present.append((a[0], a[1], int(a[2])))
                elif pred == "holdsbonds" and len(a) == 4:
                    rpn.goal_bonds.append((a[0],) + _canon(a[1], a[2]) + (int(a[3]),))
                continue

            gm = _NEG_GOAL.match(line)
            if gm:
                pred, a = gm.group(1), _args(gm.group(2))
                if pred == "holds" and len(a) == 3:
                    rpn.forbid_holds.append((a[0], a[1], int(a[2])))
                elif pred == "holdsbonds" and len(a) == 4:
                    rpn.forbid_bonds.append((a[0],) + _canon(a[1], a[2]) + (int(a[3]),))
                continue

            fm = _FACT.match(line)
            if not fm:
                continue

            pred, a = fm.group(1), _args(fm.group(2))
            if pred == "ptarc" and len(a) == 3:
                p, t, q = a
                rpn.places.add(p)
                rpn.transitions.add(t)
                rpn.tokens.add(q)
                rpn.ptarc.append((p, t, q))
            elif pred == "tparc" and len(a) == 3:
                t, p, q = a
                rpn.places.add(p)
                rpn.transitions.add(t)
                rpn.tokens.add(q)
                rpn.tparc.append((t, p, q))
            elif pred == "ptarcb" and len(a) == 4:
                p, t, q1, q2 = a
                rpn.places.add(p)
                rpn.transitions.add(t)
                rpn.tokens.add(q1)
                rpn.tokens.add(q2)
                rpn.ptarcb.append((p, t) + _canon(q1, q2))
            elif pred == "tparcb" and len(a) == 4:
                t, p, q1, q2 = a
                rpn.places.add(p)
                rpn.transitions.add(t)
                rpn.tokens.add(q1)
                rpn.tokens.add(q2)
                rpn.tparcb.append((t, p) + _canon(q1, q2))
            elif pred == "ptarcabsence" and len(a) == 3:
                p, t, q = a
                rpn.places.add(p)
                rpn.transitions.add(t)
                rpn.tokens.add(q)
                rpn.ptarcabsence.append((p, t, q))
            elif pred == "ptarcbabsence" and len(a) == 4:
                p, t, q1, q2 = a
                rpn.places.add(p)
                rpn.transitions.add(t)
                rpn.tokens.add(q1)
                rpn.tokens.add(q2)
                rpn.ptarcbabsence.append((p, t) + _canon(q1, q2))
            elif pred == "holds" and len(a) == 3 and a[2] == "0":
                p, q = a[0], a[1]
                rpn.places.add(p)
                rpn.tokens.add(q)
                rpn.initial_holds.append((p, q))
            elif pred == "holdsbonds" and len(a) == 4 and a[3] == "0":
                p, q1, q2 = a[0], a[1], a[2]
                rpn.places.add(p)
                rpn.tokens.add(q1)
                rpn.tokens.add(q2)
                rpn.initial_bonds.append((p,) + _canon(q1, q2))
            elif pred == "irreversible" and len(a) == 1:
                rpn.irreversible.add(a[0])

    return rpn


def build_index(rpn, horizon=None, semantics="noncausal"):
    hzn = rpn.time_horizon if horizon is None else horizon
    rpn.horizon = hzn
    rpn.tokens = sorted(rpn.tokens)
    rpn.places = sorted(rpn.places)
    rpn.transitions = sorted(rpn.transitions)
    rpn.keys = list(range(1, hzn + 1))

    rpn.tokenInArc = defaultdict(set)
    rpn.tokenOutArc = defaultdict(set)
    rpn.bond_in = defaultdict(set)
    rpn.bond_out = defaultdict(set)
    rpn.bond_in_places = defaultdict(set)
    rpn.bond_out_places = defaultdict(set)
    rpn.absence = defaultdict(set)
    rpn.absence_b = defaultdict(set)

    for p, t, q in rpn.ptarc:
        rpn.tokenInArc[t].add((p, q))
    for p, t, q1, q2 in rpn.ptarcb:
        rpn.tokenInArc[t].add((p, q1))
        rpn.tokenInArc[t].add((p, q2))
        rpn.bond_in[t].add((p, q1, q2))
        rpn.bond_in_places[(t, q1)].add(p)
        rpn.bond_in_places[(t, q2)].add(p)

    for t, p, q in rpn.tparc:
        rpn.tokenOutArc[t].add((p, q))
    for t, p, q1, q2 in rpn.tparcb:
        rpn.tokenOutArc[t].add((p, q1))
        rpn.tokenOutArc[t].add((p, q2))
        rpn.bond_out[t].add((p, q1, q2))
        rpn.bond_out_places[(t, q1)].add(p)
        rpn.bond_out_places[(t, q2)].add(p)

    for p, t, q in rpn.ptarcabsence:
        rpn.absence[t].add((p, q))
    for p, t, q1, q2 in rpn.ptarcbabsence:
        rpn.absence_b[t].add((p, q1, q2))

    rpn.input_places = defaultdict(set)
    rpn.output_places = defaultdict(set)
    rpn.input_roots_at = defaultdict(lambda: defaultdict(set))
    rpn.output_roots_at = defaultdict(lambda: defaultdict(set))
    rpn.in_place = {}
    rpn.out_place = {}

    for t in rpn.transitions:
        for p, q in rpn.tokenInArc[t]:
            rpn.input_places[t].add(p)
            rpn.input_roots_at[t][p].add(q)
            rpn.in_place[(t, q)] = p
        for p, q in rpn.tokenOutArc[t]:
            rpn.output_places[t].add(p)
            rpn.output_roots_at[t][p].add(q)
            rpn.out_place[(t, q)] = p

    rpn.pre_tokens = defaultdict(set)
    rpn.post_tokens = defaultdict(set)
    rpn.pre_bonds = defaultdict(set)
    rpn.post_bonds = defaultdict(set)
    rpn.eff_bonds = defaultdict(set)
    rpn.possible_bonds = set()

    for t in rpn.transitions:
        rpn.pre_tokens[t] = {q for _p, q in rpn.tokenInArc[t]}
        rpn.post_tokens[t] = {q for _p, q in rpn.tokenOutArc[t]}
        rpn.pre_bonds[t] = {_canon(q1, q2) for _p, q1, q2 in rpn.bond_in[t]}
        rpn.post_bonds[t] = {_canon(q1, q2) for _p, q1, q2 in rpn.bond_out[t]}
        rpn.eff_bonds[t] = rpn.post_bonds[t] - rpn.pre_bonds[t]
        rpn.possible_bonds.update(rpn.pre_bonds[t])
        rpn.possible_bonds.update(rpn.post_bonds[t])

    for _p, q1, q2 in rpn.initial_bonds:
        rpn.possible_bonds.add(_canon(q1, q2))
    for _p, _t, q1, q2 in rpn.ptarcbabsence:
        rpn.possible_bonds.add(_canon(q1, q2))
    for _p, q1, q2, _ts in rpn.goal_bonds:
        rpn.possible_bonds.add(_canon(q1, q2))
    for _p, q1, q2, _ts in rpn.forbid_bonds:
        rpn.possible_bonds.add(_canon(q1, q2))
    rpn.possible_bonds = sorted(rpn.possible_bonds)
    rpn._path_cache = {}

    rpn.bond_partners = defaultdict(set)
    for a, b in rpn.possible_bonds:
        rpn.bond_partners[a].add(b)
        rpn.bond_partners[b].add(a)

    # ASP's reverse `add`/`addBond`/`del`/`delBond` rules single out tokens that
    # pass through a transition via *plain* (non-bond) arcs on both sides -
    # ptarc(PT,T,Q) together with tparc(T,TP,Q) for the same Q. Bond-arc
    # tokens (ptarcb/tparcb) never play that "carrier" role, so this must be
    # tracked separately from the general tokenInArc/tokenOutArc union.
    rpn.plain_in_place = {}
    rpn.plain_out_place = {}
    for p, t, q in rpn.ptarc:
        rpn.plain_in_place[(t, q)] = p
    for t, p, q in rpn.tparc:
        rpn.plain_out_place[(t, q)] = p

    rpn.plain_carriers = defaultdict(set)
    for (t, q) in rpn.plain_in_place:
        if (t, q) in rpn.plain_out_place:
            rpn.plain_carriers[t].add(q)

    rpn.initial_token_memberships = set(rpn.initial_holds)
    for p, q1, q2 in rpn.initial_bonds:
        rpn.initial_token_memberships.add((p, q1))
        rpn.initial_token_memberships.add((p, q2))
    rpn.initial_bond_memberships = set(rpn.initial_bonds)

    rpn.holds_set = sorted(product(rpn.places, rpn.tokens, range(hzn + 1)))
    rpn.holds_bonds_set = sorted(
        (p, q1, q2, ts)
        for p in rpn.places
        for q1, q2 in rpn.possible_bonds
        for ts in range(hzn + 1)
    )
    rpn.fires_set = sorted(product(rpn.transitions, range(hzn)))
    rpn.reverses_set = sorted(
        (t, ts)
        for t in rpn.transitions
        if t not in rpn.irreversible
        for ts in range(hzn)
    )
    rpn.live_set = sorted(product(rpn.transitions, rpn.keys, range(hzn + 1)))

    # Causal dep(t1,k1,t2,k2,ts) pruning: a dependency of effect_t on cause_t
    # can only ever be created (new_causal_dependency_expr) if some out-token
    # or out-bond token of cause_t lies in the same statically-possible bond
    # component as an input root of effect_t. Pairs failing this test give
    # dep variables that are false in every model, so they are never declared
    # (dep_ref substitutes literal false).
    rpn.dep_pairs = set()
    if semantics == "causal":
        adjacency = defaultdict(set)
        for q1, q2 in rpn.possible_bonds:
            adjacency[q1].add(q2)
            adjacency[q2].add(q1)
        reach_cache = {}

        def _reach(root):
            if root not in reach_cache:
                seen = {root}
                stack = [root]
                while stack:
                    node = stack.pop()
                    for neighbor in adjacency[node]:
                        if neighbor not in seen:
                            seen.add(neighbor)
                            stack.append(neighbor)
                reach_cache[root] = seen
            return reach_cache[root]

        cand_cache = {}
        for cause_t in rpn.transitions:
            cand = set(rpn.post_tokens[cause_t])
            for q1, q2 in rpn.post_bonds[cause_t]:
                cand.add(q1)
                cand.add(q2)
            cand_cache[cause_t] = cand
        for effect_t in rpn.transitions:
            roots = {q for _p, q in rpn.tokenInArc[effect_t]}
            reachable = set()
            for root in roots:
                reachable |= _reach(root)
            for cause_t in rpn.transitions:
                if cand_cache[cause_t] & reachable:
                    rpn.dep_pairs.add((cause_t, effect_t))

    # The oc_* sets and last_place_set feed only the noncausal encoding
    # (declare_variables and the oc_*/last-place expr functions all gate on
    # semantics == "noncausal"), but enumerating them is O(|T|^2 * |P| * hzn)
    # and dominates translation time on large nets - so skip them entirely
    # for forward/causal runs.
    if semantics != "noncausal":
        rpn.oc_component_set = []
        rpn.oc_post_intersects_set = []
        rpn.oc_output_intersects_set = []
        rpn.oc_pair_class = {}
        rpn.oc_output_intersects_lookup = set()
        rpn.claimant_output_places = {}
        rpn.last_place_set = []
        rpn._static_reachable_cache = {}
        return

    rpn.oc_component_set = sorted(
        (source_place, root, t, ts)
        for t in rpn.transitions
        if t not in rpn.irreversible
        for root in rpn.post_tokens[t]
        for source_place in rpn.places
        for ts in range(hzn)
    )
    # liveAfter variables were pure aliases of live (see
    # live_after_reversing_expr), so no oc_live_after_set is needed anymore:
    # use sites reference live directly.
    rpn._static_reachable_cache = {}

    def static_reachable(root, excluded_bonds):
        excluded = frozenset(_canon(a, b) for a, b in excluded_bonds)
        key = (root, tuple(sorted(excluded)))
        if key in rpn._static_reachable_cache:
            return rpn._static_reachable_cache[key]

        adjacency = defaultdict(set)
        for q1, q2 in rpn.possible_bonds:
            if (q1, q2) in excluded:
                continue
            adjacency[q1].add(q2)
            adjacency[q2].add(q1)

        seen = {root}
        stack = [root]
        while stack:
            node = stack.pop()
            for neighbor in adjacency[node]:
                if neighbor not in seen:
                    seen.add(neighbor)
                    stack.append(neighbor)

        rpn._static_reachable_cache[key] = seen
        return seen

    # ASP usesCommon: a claimant must share an out-token with the
    # reversing transition's own out-tokens (reversalUsesToken), and the
    # claim spreads to tokens connected via PRE-break bonds - so the
    # static over-approximation uses unrestricted connectivity. The class
    # depends only on (candidate, root, reverse): when the root itself is a
    # shared out-token the posti definition contains a literal true part, so
    # the whole variable is constant true; only bond-connected shared tokens
    # need a dynamic variable (posti_ref folds the two constant classes).
    rpn.oc_pair_class = {}
    for reverse_t in rpn.transitions:
        if reverse_t in rpn.irreversible:
            continue
        for root in rpn.post_tokens[reverse_t]:
            reachable = static_reachable(root, ())
            for candidate_t in rpn.transitions:
                if candidate_t == reverse_t:
                    continue
                # Definition 21: a claimant qualifies when post(candidate) meets the
                # COMPONENT C of the root - not when it shares an out-token with the
                # reversing transition.  Intersecting post_tokens[reverse_t] first
                # drops every transition that produced a sibling of the root without
                # ever touching the root itself, which is precisely the per-token
                # reading.  On randomPN_13 it dropped t8, leaving no claimant at all,
                # so lastK collapsed to 0 and the component was sent to its initial
                # place instead of staying where t8 put it.
                #
                # static_reachable(root) over-approximates C: any token that could
                # ever be bond-connected to the root.  Candidates meeting only that
                # get a dynamic variable; a candidate producing the root itself is
                # constant true, since the root is always in its own component.
                cand_post = rpn.post_tokens[candidate_t]
                if root in cand_post:
                    rpn.oc_pair_class[(candidate_t, root, reverse_t)] = "true"
                elif cand_post & reachable:
                    rpn.oc_pair_class[(candidate_t, root, reverse_t)] = "dyn"

    rpn.oc_post_intersects_set = sorted(
        (candidate_t, source_place, root, reverse_t, ts)
        for source_place, root, reverse_t, ts in rpn.oc_component_set
        for candidate_t in rpn.transitions
        if rpn.oc_pair_class.get((candidate_t, root, reverse_t)) == "dyn"
    )
    rpn.oc_output_intersects_set = []
    rpn.oc_output_intersects_lookup = set(rpn.oc_output_intersects_set)

    # Definition 21: lastP = { x in lastT. | F(lastT,x) INTERSECT C /= {} } - the
    # claimant's output places for ANY member of the component, not only for the
    # root.  Both filters below used to be `== root`, which meant a claimant that
    # produced a20 but not a17 contributed p14 as a candidate target for a20 and
    # for nothing else.  The component {a17,a20} then had no place both members
    # could occupy: a20 was forced to p14, a17 had no p14 variable and could only
    # stay, the bond between them requires one place, and the formula became
    # UNSAT - rejecting a run the reference semantics accepts (randomPN_8, 20
    # places, bonds, tt=22; the unsat core was exactly those two lastp atoms).
    #
    # The component is over-approximated statically by transitive bondability.
    # That is the right direction to err: it only adds candidate target places, and
    # every branch condition still has to hold for lastp to actually be true.
    def _potential_component(seed):
        seen, stack = {seed}, [seed]
        while stack:
            x = stack.pop()
            for y in rpn.bond_partners.get(x, ()):
                if y not in seen:
                    seen.add(y)
                    stack.append(y)
        return seen

    # REVERTED 2026-09-01.  The component-widened version below was tried against
    # randomPN_8 and made no difference: a17 and a20 are already static bond
    # partners there and both already had p14 as a candidate target, so nothing
    # was missing from this set.  Restored to the per-root form until a witness
    # shows the widening is needed.
    #
    #   for candidate_t, root, reverse_t in rpn.oc_pair_class:
    #       component = _potential_component(root)
    #       if not (component & set(rpn.post_tokens[candidate_t])): continue
    #       for target_place, q in rpn.tokenOutArc[candidate_t]:
    #           if q in component:
    #               rpn.claimant_output_places[(root, reverse_t)].add(target_place)
    rpn.claimant_output_places = defaultdict(set)
    for candidate_t, root, reverse_t in rpn.oc_pair_class:
        if root not in rpn.post_tokens[candidate_t]:
            continue
        for target_place, q in rpn.tokenOutArc[candidate_t]:
            if q == root:
                rpn.claimant_output_places[(root, reverse_t)].add(target_place)

    # lastP(target,...) is statically false unless target is the stay place
    # (source), the reversing transition's input/output place for the root,
    # a claimant transition's output place for the root, or the place the root
    # occupied in the initial marking. Only those targets get variables;
    # lastp_ref substitutes false elsewhere.
    last_place_keys = set()
    initial_places = defaultdict(set)
    for p0, q0 in rpn.initial_token_memberships:
        initial_places[q0].add(p0)
    for source_place, root, t, ts in rpn.oc_component_set:
        target_places = {
            source_place,
            rpn.in_place.get((t, root)),
            rpn.out_place.get((t, root)),
        }
        target_places.update(rpn.claimant_output_places.get((root, t), ()))
        # Definition 6: when lastT(C,H) = bottom, lastP is the place where C
        # resided in the INITIAL marking. That place is in general none of the
        # above, so without it the variable is never allocated and
        # last_place_after_reverse_expr substitutes "false" - the token has no
        # destination anywhere and a legal path comes back UNSAT.
        target_places.update(initial_places.get(root, ()))
        for target_place in target_places:
            if target_place is not None:
                last_place_keys.add((target_place, source_place, root, t, ts))
    rpn.last_place_set = sorted(last_place_keys)


def h(p, q, ts):
    return f"h_{p}_{q}_{ts}"


def hb(p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    return f"hb_{p}_{q1}_{q2}_{ts}"


def fi(t, ts):
    return f"fires_{t}_{ts}"


def rc(t, ts):
    return f"reversesC_{t}_{ts}"


def ro(t, ts):
    return f"reversesOC_{t}_{ts}"


def en_f(t, ts):
    return f"enabledF_{t}_{ts}"


def en_c(t, ts):
    return f"enabledC_{t}_{ts}"


# Set by --name-lastp; see the lastP emitter for why it is off by default.
NAME_LASTP_ASSERTS = False
# Set by --name-all: name EVERY assertion so an unsat core can be taken over the
# whole encoding rather than one block.  Needed when a legal path is rejected and
# the conflict spans lastP, marking update and the bond constraints together - a
# core restricted to lastP names two atoms and explains nothing.
NAME_ALL_ASSERTS = False


def _slug(text):
    return (re.sub(r"[^A-Za-z0-9]+", "_", text).strip("_")[:40] or "misc")


def name_every_assert(lines):
    """Wrap each single-line (assert X) as (assert (! X :named aN__section)).

    Section comes from the "; ..." header the emitters already write, so a core
    name says which block the assertion came from.  Assertions whose parentheses
    do not balance on one line are left alone rather than corrupted; none are
    emitted that way today, and a count of skips is easy to add if that changes.
    """
    out, section, n = [], "preamble", 0
    for ln in lines:
        stripped = ln.strip()
        if stripped.startswith(";"):
            cand = stripped.lstrip("; ").strip()
            if cand and len(cand) < 60:
                section = _slug(cand)
            out.append(ln)
            continue
        if (stripped.startswith("(assert ")
                and not stripped.startswith("(assert (!")
                and stripped.endswith(")")
                and stripped.count("(") == stripped.count(")")):
            n += 1
            out.append(f"(assert (! {stripped[len('(assert '):-1]} :named a{n}__{section}))")
            continue
        out.append(ln)
    return out


def _group_component_roots(rpn):
    """(source_place, reverse_t, ts) -> roots that have a lastP there.

    Used to tie the lastP of roots belonging to one connected component together;
    see the comment at the end of assert_noncausal_last_place_definitions.
    """
    grouped = defaultdict(set)
    for source_place, root, reverse_t, ts in rpn.oc_component_set:
        grouped[(source_place, reverse_t, ts)].add(root)
    return grouped


def en_o(t, ts):
    return f"enabledOC_{t}_{ts}"


def live(t, key, ts):
    return f"live_{t}_{key}_{ts}"


def dep(t1, k1, t2, k2, ts):
    return f"dep_{t1}_{k1}_{t2}_{k2}_{ts}"


def dep_valid(rpn, t1, k1, t2, k2, ts):
    # An occurrence fired at step s carries key s+1, so live(t,k,ts) implies
    # k <= ts, and a dependency is created at step s with effect_key = s+1
    # while its cause is already live - hence k1 < k2 <= ts. Combined with
    # the static cause/effect pair filter, everything else is always false.
    return k1 < k2 <= ts and (t1, t2) in rpn.dep_pairs


def dep_ref(rpn, t1, k1, t2, k2, ts):
    if not dep_valid(rpn, t1, k1, t2, k2, ts):
        return "false"
    return dep(t1, k1, t2, k2, ts)


def lastp(target_place, source_place, root, rev_t, ts):
    return f"lastP_{rev_t}_{source_place}_{root}_{target_place}_{ts}"


def posti(candidate_t, source_place, root, rev_t, ts):
    return f"postI_{rev_t}_{candidate_t}_{source_place}_{root}_{ts}"


def posti_ref(rpn, candidate_t, source_place, root, rev_t, ts):
    cls = rpn.oc_pair_class.get((candidate_t, root, rev_t))
    if cls == "true":
        return "true"
    if cls == "dyn":
        return posti(candidate_t, source_place, root, rev_t, ts)
    return "false"


def outi(target_place, candidate_t, source_place, root, rev_t, ts):
    return f"outI_{rev_t}_{candidate_t}_{source_place}_{root}_{target_place}_{ts}"


def outi_ref(rpn, target_place, candidate_t, source_place, root, rev_t, ts):
    key = (target_place, candidate_t, source_place, root, rev_t, ts)
    if key not in rpn.oc_output_intersects_lookup:
        return "false"
    return outi(target_place, candidate_t, source_place, root, rev_t, ts)


def outonly(target_place, candidate_t, source_place, root, rev_t, ts):
    return f"outOnly_{rev_t}_{candidate_t}_{source_place}_{root}_{target_place}_{ts}"


def outonly_ref(rpn, target_place, candidate_t, source_place, root, rev_t, ts):
    key = (target_place, candidate_t, source_place, root, rev_t, ts)
    if key not in rpn.oc_output_intersects_lookup:
        return "false"
    return outonly(target_place, candidate_t, source_place, root, rev_t, ts)


def initp(target_place, source_place, root, rev_t, ts):
    return f"initP_{rev_t}_{source_place}_{root}_{target_place}_{ts}"


def lastk(source_place, root, rev_t, ts):
    return f"lastK_{rev_t}_{source_place}_{root}_{ts}"


def smt_not(expr):
    if expr == "true":
        return "false"
    if expr == "false":
        return "true"
    return f"(not {expr})"


def smt_and(parts):
    kept = []
    for part in parts:
        if part == "false":
            return "false"
        if part != "true":
            kept.append(part)
    if not kept:
        return "true"
    if len(kept) == 1:
        return kept[0]
    return f"(and {' '.join(kept)})"


def smt_or(parts):
    kept = []
    for part in parts:
        if part == "true":
            return "true"
        if part != "false":
            kept.append(part)
    if not kept:
        return "false"
    if len(kept) == 1:
        return kept[0]
    return f"(or {' '.join(kept)})"


def declare_variables(rpn, semantics):
    lines = ["; variable declarations"]

    for p, q, ts in rpn.holds_set:
        lines.append(f"(declare-const {h(p, q, ts)} Bool)")
    for p, q1, q2, ts in rpn.holds_bonds_set:
        lines.append(f"(declare-const {hb(p, q1, q2, ts)} Bool)")

    for t, ts in rpn.fires_set:
        lines.append(f"(declare-const {fi(t, ts)} Bool)")
        lines.append(f"(declare-const {en_f(t, ts)} Bool)")

    if semantics == "causal":
        for t, ts in rpn.reverses_set:
            lines.append(f"(declare-const {rc(t, ts)} Bool)")
            lines.append(f"(declare-const {en_c(t, ts)} Bool)")
    elif semantics == "noncausal":
        for t, ts in rpn.reverses_set:
            lines.append(f"(declare-const {ro(t, ts)} Bool)")
            lines.append(f"(declare-const {en_o(t, ts)} Bool)")

    if semantics in {"causal", "noncausal"}:
        for t, key, ts in rpn.live_set:
            lines.append(f"(declare-const {live(t, key, ts)} Bool)")

    if semantics == "causal":
        for t1 in rpn.transitions:
            for k1 in rpn.keys:
                for t2 in rpn.transitions:
                    for k2 in rpn.keys:
                        for ts in range(rpn.horizon + 1):
                            if dep_valid(rpn, t1, k1, t2, k2, ts):
                                lines.append(f"(declare-const {dep(t1, k1, t2, k2, ts)} Bool)")
    elif semantics == "noncausal":
        for source_place, root, t, ts in rpn.oc_component_set:
            lines.append(f"(declare-const {lastk(source_place, root, t, ts)} Int)")
        for candidate_t, source_place, root, reverse_t, ts in rpn.oc_post_intersects_set:
            lines.append(
                f"(declare-const {posti(candidate_t, source_place, root, reverse_t, ts)} Bool)"
            )
        for target_place, candidate_t, source_place, root, reverse_t, ts in rpn.oc_output_intersects_set:
            lines.append(
                f"(declare-const {outi(target_place, candidate_t, source_place, root, reverse_t, ts)} Bool)"
            )
            lines.append(
                f"(declare-const {outonly(target_place, candidate_t, source_place, root, reverse_t, ts)} Bool)"
            )
        for target_place, source_place, root, t, ts in rpn.last_place_set:
            lines.append(
                f"(declare-const {lastp(target_place, source_place, root, t, ts)} Bool)"
            )

    return lines


def assert_initial_state(rpn):
    lines = ["; initial marking"]

    for p, q, ts in rpn.holds_set:
        if ts == 0:
            value = "true" if (p, q) in rpn.initial_token_memberships else "false"
            lines.append(f"(assert (= {h(p, q, ts)} {value}))")

    for p, q1, q2, ts in rpn.holds_bonds_set:
        if ts == 0:
            value = "true" if (p, q1, q2) in rpn.initial_bond_memberships else "false"
            lines.append(f"(assert (= {hb(p, q1, q2, ts)} {value}))")

    return lines


def assert_marking_consistency(rpn):
    lines = ["; marking consistency"]

    for p, q1, q2, ts in rpn.holds_bonds_set:
        lines.append(f"(assert (=> {hb(p, q1, q2, ts)} {h(p, q1, ts)}))")
        lines.append(f"(assert (=> {hb(p, q1, q2, ts)} {h(p, q2, ts)}))")

    for q in rpn.tokens:
        for ts in range(rpn.horizon + 1):
            token_places = [h(p, q, ts) for p in rpn.places]
            lines.append(f"(assert {smt_or(token_places)})")
            for i, p1 in enumerate(rpn.places):
                for p2 in rpn.places[i + 1:]:
                    lines.append(f"(assert (not (and {h(p1, q, ts)} {h(p2, q, ts)})))")

    for q1, q2 in rpn.possible_bonds:
        for ts in range(rpn.horizon + 1):
            for i, p1 in enumerate(rpn.places):
                for p2 in rpn.places[i + 1:]:
                    lines.append(
                        f"(assert (not (and {hb(p1, q1, q2, ts)} {hb(p2, q1, q2, ts)})))"
                    )

    return lines


def all_simple_paths(start, goal, edges):
    adjacency = defaultdict(list)
    for a, b in edges:
        adjacency[a].append(b)
        adjacency[b].append(a)

    paths = []
    stack = [(start, [start])]
    while stack:
        node, path = stack.pop()
        for neighbor in adjacency.get(node, []):
            if neighbor == goal:
                paths.append(path + [goal])
            elif neighbor not in path:
                stack.append((neighbor, path + [neighbor]))

    return paths


def connected_expr(rpn, p, q1, q2, ts, excluded_bonds=()):
    if q1 == q2:
        return "true"

    path_exprs = []
    excluded = frozenset(_canon(a, b) for a, b in excluded_bonds)
    cache_key = (q1, q2, tuple(sorted(excluded)))
    if cache_key not in rpn._path_cache:
        edges = [edge for edge in rpn.possible_bonds if edge not in excluded]
        rpn._path_cache[cache_key] = all_simple_paths(q1, q2, edges)

    for path in rpn._path_cache[cache_key]:
        edge_exprs = [hb(p, path[i], path[i + 1], ts) for i in range(len(path) - 1)]
        path_exprs.append(smt_and(edge_exprs))

    return smt_or(path_exprs)


def token_in_component_expr(rpn, p, root, q, ts, excluded_bonds=()):
    if root == q:
        return h(p, q, ts)
    return smt_and([
        h(p, root, ts),
        h(p, q, ts),
        connected_expr(rpn, p, root, q, ts, excluded_bonds),
    ])


def bond_in_component_expr(rpn, p, root, q1, q2, ts, excluded_bonds=()):
    q1, q2 = _canon(q1, q2)
    if (q1, q2) not in rpn.possible_bonds:
        return "false"
    if (q1, q2) in {_canon(a, b) for a, b in excluded_bonds}:
        return "false"

    return smt_and([
        hb(p, q1, q2, ts),
        smt_or([
            token_in_component_expr(rpn, p, root, q1, ts, excluded_bonds),
            token_in_component_expr(rpn, p, root, q2, ts, excluded_bonds),
        ]),
    ])


def present_expr(_rpn, p, q, ts):
    return h(p, q, ts)


def forward_enabled_expr(rpn, t, ts):
    conditions = []
    input_bonds = set(rpn.bond_in[t])

    for p, q in sorted(rpn.tokenInArc[t]):
        conditions.append(present_expr(rpn, p, q, ts))

    for p, q1, q2 in sorted(rpn.bond_in[t]):
        conditions.append(hb(p, q1, q2, ts))

    for p, q in sorted(rpn.absence[t]):
        conditions.append(smt_not(present_expr(rpn, p, q, ts)))

    for p, q1, q2 in sorted(rpn.absence_b[t]):
        conditions.append(smt_not(hb(p, q1, q2, ts)))

    out_pairs = sorted(rpn.tokenOutArc[t])
    for i, (p1, q1) in enumerate(out_pairs):
        for p2, q2 in out_pairs[i + 1:]:
            if p1 == p2 or q1 == q2:
                continue
            for p_in in sorted(rpn.input_places[t]):
                conditions.append(smt_not(connected_expr(rpn, p_in, q1, q2, ts)))

    for _p_out, q1, q2 in sorted(rpn.bond_out[t]):
        for p_in in sorted(rpn.input_places[t]):
            if (p_in, q1, q2) not in input_bonds:
                conditions.append(smt_not(hb(p_in, q1, q2, ts)))

    return smt_and(conditions)


def post_available_expr(rpn, t, ts):
    conditions = []

    for p, q in sorted(rpn.tokenOutArc[t]):
        conditions.append(h(p, q, ts))
    for p, q1, q2 in sorted(rpn.bond_out[t]):
        conditions.append(hb(p, q1, q2, ts))

    return smt_and(conditions)


def max_live_key_expr(rpn, t, key, ts):
    later = [live(t, other, ts) for other in rpn.keys if other > key]
    return smt_and([live(t, key, ts), smt_not(smt_or(later))])


def max_live_key_after_reverse_expr(rpn, t, key, ts):
    """`key` is t's greatest live key AFTER its reversed occurrence is retracted.

    Definition 21 evaluates lastT against H', and Definition 7 removes only
    max(H(t)) - a single occurrence, since H(t) is a set and t may have fired
    more than once.  So the reversing transition still competes, but with its
    SECOND-largest live key.

    Using max_live_key_expr here instead compares t's pre-retraction history
    against claimants judged post-retraction (live_after_reversing_expr returns
    "false" for t == rev_t), which is one comparison over two different
    histories.  That is what sent a5 to p2 instead of p4 on randomPN_24.

    `key` qualifies when some strictly greater key is t's current maximum and
    nothing lives strictly between them.  A transition with a single occurrence
    has no such key, every disjunct is false, and the branch correctly collapses.

    Prefer reversing_still_claims_expr where only the COMPARISON against lastK is
    needed: pinning down which key is second costs a nested max plus a
    nothing-in-between clause, and tripled the emitted encoding (5.8 -> 17.6 MB
    on randomPN_24 at h10).
    """
    parts = []
    for top in rpn.keys:
        if top <= key:
            continue
        between = [live(t, k, ts) for k in rpn.keys if key < k < top]
        parts.append(smt_and([
            max_live_key_expr(rpn, t, top, ts),
            live(t, key, ts),
            smt_not(smt_or(between)),
        ]))
    return smt_or(parts)


def reversing_still_claims_expr(rpn, t, lk, ts):
    """t's second-largest live key exceeds `lk` - i.e. t wins lastT under H'.

    Equivalent to max(H'(t)) > lk without naming the key: the second max exceeds
    lk exactly when there are two live keys k1 > k2 > lk.  Quantifying over k2
    alone, with "some live key above k2" as a flat disjunction, keeps this at
    O(keys^2) small literals instead of the O(keys^3) the explicit second-max
    formulation produces.
    """
    parts = []
    for k2 in rpn.keys:
        greater = [live(t, k1, ts) for k1 in rpn.keys if k1 > k2]
        if not greater:
            continue
        parts.append(smt_and([
            live(t, k2, ts),
            f"(< {lk} {k2})",
            smt_or(greater),
        ]))
    return smt_or(parts)


def history_nonempty_expr(rpn, t, ts):
    return smt_or([live(t, key, ts) for key in rpn.keys])


def causal_enabled_expr(rpn, t, ts):
    cases = []

    for key in rpn.keys:
        no_dependents = []
        for t2 in rpn.transitions:
            for k2 in rpn.keys:
                no_dependents.append(smt_not(dep_ref(rpn, t, key, t2, k2, ts)))
        cases.append(smt_and([max_live_key_expr(rpn, t, key, ts), smt_and(no_dependents)]))

    return smt_and([post_available_expr(rpn, t, ts), smt_or(cases)])


def oc_enabled_expr(rpn, t, ts):
    return history_nonempty_expr(rpn, t, ts)


def post_intersects_component_expr(rpn, t, p, root, ts, excluded_bonds=()):
    parts = []

    for q in sorted(rpn.post_tokens[t]):
        parts.append(token_in_component_expr(rpn, p, root, q, ts, excluded_bonds))
    for q1, q2 in sorted(rpn.post_bonds[t]):
        parts.append(bond_in_component_expr(rpn, p, root, q1, q2, ts, excluded_bonds))

    return smt_or(parts)


def output_place_intersects_component_expr(rpn, t, target_place, p, root, ts, excluded_bonds=()):
    parts = []

    for p_out, q in sorted(rpn.tokenOutArc[t]):
        if p_out == target_place:
            parts.append(token_in_component_expr(rpn, p, root, q, ts, excluded_bonds))
    for p_out, q1, q2 in sorted(rpn.bond_out[t]):
        if p_out == target_place:
            parts.append(bond_in_component_expr(rpn, p, root, q1, q2, ts, excluded_bonds))

    return smt_or(parts)


def initial_component_subset_place_expr(rpn, target_place, p, root, ts, excluded_bonds=()):
    conditions = []

    for q in rpn.tokens:
        if (target_place, q) not in rpn.initial_token_memberships:
            conditions.append(smt_not(token_in_component_expr(rpn, p, root, q, ts, excluded_bonds)))
    for q1, q2 in rpn.possible_bonds:
        if (target_place, q1, q2) not in rpn.initial_bond_memberships:
            conditions.append(smt_not(bond_in_component_expr(rpn, p, root, q1, q2, ts, excluded_bonds)))

    return smt_and(conditions)


def live_after_reversing_expr(rpn, t, key, rev_t, ts):
    # ASP usesCommon requires T != T2: the reversing transition never
    # competes as a claimant, not even through older occurrences. Its own
    # (max) history is compared separately, mirroring lastTrans rule 44.
    if t == rev_t:
        return "false"
    if key > ts:
        # An occurrence fired at step s carries key s+1, so live(t,k,ts)
        # implies k <= ts and later keys are always false.
        return "false"
    return live(t, key, ts)


def lastp_valid(rpn, target_place, source_place, root, rev_t):
    return (
        target_place == source_place
        or rpn.in_place.get((rev_t, root)) == target_place
        or rpn.out_place.get((rev_t, root)) == target_place
        or target_place in rpn.claimant_output_places.get((root, rev_t), ())
        # the lastT = bottom target: where the root sat in the initial marking
        or (target_place, root) in rpn.initial_token_memberships
    )


def last_place_after_reverse_expr(rpn, target_place, p, root, rev_t, ts):
    if not lastp_valid(rpn, target_place, p, root, rev_t):
        return "false"
    return lastp(target_place, p, root, rev_t, ts)


def assert_noncausal_last_place_definitions(rpn, semantics):
    if semantics != "noncausal":
        return []

    lines = ["; out-of-causal lastP definitions"]

    # ASP usesCommon/lastTrans claim: candidate T claims the component of
    # `root` iff T shares an out-token q' with the reversing transition
    # (q' in post_tokens of both) and q' is the root itself or connected to
    # it through the bonds currently at the source place (pre-break).
    for candidate_t, source_place, root, reverse_t, ts in rpn.oc_post_intersects_set:
        # Definition 21: post(candidate) INTERSECT C, where C is the component of
        # `root` at source_place.  Intersecting with post_tokens[reverse_t] first
        # restricted claimants to transitions that produced a token the reversing
        # transition also produced - so a transition that produced only a SIBLING
        # of the root never qualified, lastK collapsed to 0, and the component was
        # relocated to its initial place.  On randomPN_13 that dropped t0, which
        # had just placed the component at p9.
        #
        # The component must be read AFTER eff(reverse_t), not before.  Definition
        # 22 applies the reversal effect first and only then resolves lastT/lastP,
        # so a bond the reversal itself destroys must not carry a claim across it.
        # Without the exclusion, a token the reversal DETACHES inherits the claimant
        # of its former bond partner: on randomPN_19, reversing t4 breaks a0-a1 at
        # p2, yet a1 picked up t6 (history 4) by walking that dying bond even though
        # post(t6) = {a0}.  t6's output place holds no a1, so no lastP could be
        # asserted, a1 was lost, conservation failed, and the whole reversal was
        # rejected - SMT reported UNSAT on an instance whose ASP witness the
        # reference semantics accepts.  eff_bonds[reverse_t] = post - pre is exactly
        # the set the reversal removes, and is already the exclusion used at the
        # lastP relocation sites; this site was the one that never got it.
        excluded = tuple(sorted(rpn.eff_bonds[reverse_t]))
        parts = []
        for q_post in sorted(rpn.post_tokens[candidate_t]):
            if q_post == root:
                parts.append("true")
            else:
                parts.append(smt_and([
                    h(source_place, q_post, ts),
                    connected_expr(rpn, source_place, q_post, root, ts, excluded),
                ]))
        rhs = smt_or(parts)
        lines.append(
            f"(assert (= {posti(candidate_t, source_place, root, reverse_t, ts)} {rhs}))"
        )

    for source_place, root, reverse_t, ts in rpn.oc_component_set:
        lk = lastk(source_place, root, reverse_t, ts)
        possible_candidates = [
            candidate_t
            for candidate_t in rpn.transitions
            if (candidate_t, root, reverse_t) in rpn.oc_pair_class
        ]
        producers = [
            smt_and([
                live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
            ])
            for candidate_t in possible_candidates
            for key in rpn.keys
        ]
        any_producer = smt_or(producers)

        lines.append(f"(assert (>= {lk} 0))")
        lines.append(f"(assert (<= {lk} {rpn.horizon}))")
        if not possible_candidates:
            lines.append(f"(assert (= {lk} 0))")
            continue

        lines.append(f"(assert (= (= {lk} 0) {smt_not(any_producer)}))")

        for key in rpn.keys:
            at_key = [
                smt_and([
                    live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                    posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
                ])
                for candidate_t in possible_candidates
            ]
            lines.append(f"(assert (=> (= {lk} {key}) {smt_or(at_key)}))")

        for candidate_t in possible_candidates:
            for key in rpn.keys:
                producer = smt_and([
                    live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                    posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
                ])
                if producer == "false":
                    continue
                lines.append(f"(assert (=> {producer} (>= {lk} {key})))")

    # Sibling target places of the same component, needed below to ask "can this
    # component relocate ANYWHERE" rather than only "does it relocate to THIS
    # place".  Without that distinction the claimed_bonded branch suppresses
    # stay_case per target place while no target place accepts the component, and
    # the formula becomes unsatisfiable for runs the semantics permits - SMT
    # rejected a legal ASP path on randomPN_8 (20 places, bonds, tt=22) exactly so.
    targets_by_component = defaultdict(list)
    for _tp, _sp, _root, _rt, _ts in rpn.last_place_set:
        targets_by_component[(_sp, _root, _rt, _ts)].append(_tp)
    emitted_lastp = set()

    for target_place, source_place, root, reverse_t, ts in rpn.last_place_set:
        lk = lastk(source_place, root, reverse_t, ts)

        # ASP lastTrans rule 44: the reversing transition wins whenever its
        # own max history exceeds every claimant's. Then add/addBond (rules
        # 56, 65, 92) send the component to its tokenInArc input place - the
        # initial marking is never consulted. lastK = 0 (no claimant) is the
        # degenerate instance of the same comparison.
        # Definition 6: lastT(C,H') = bottom when no transition with a non-empty
        # history has C in its post-set, and then lastP(C,H') is the place where C
        # sat in the INITIAL marking.  lastK = 0 is exactly that case, so it must
        # not be folded into reversing_wins, which sends the component to
        # in_place[(rev_t, root)] - correct only when the reversing transition was
        # the first ever to move the component.  The ASP encoding carried the same
        # defect and it caused token loss; fixed there via relocTarget/3.
        # KNOWN DEFECT - see the recipe below before attempting this again.
        #
        # Definition 6: lastT(C,H') = bottom when no transition with a non-empty
        # history has C in its post-set, and then lastP(C,H') is the place where C
        # sat in the INITIAL marking.  lastK = 0 is exactly that case, and folding it
        # into reversing_wins sends the component to in_place[(rev_t, root)] instead
        # - correct only when the reversing transition was the first ever to move the
        # component.  The ASP encoding carried the same defect; it caused token loss
        # and is fixed there via relocTarget/3.
        #
        # Two attempts on 2026-08-11, both reverted (h10 disagreements 8 -> 21, then
        # 8 -> 20).  What was learned, in order:
        #
        #   1. init_case needs h(source_place, root, ts).  Without it the subset test
        #      initial_component_subset_place_expr is a conjunction of NEGATED
        #      memberships, so an absent root satisfies it at EVERY target place.
        #   2. Adding the bottom branch DOES work on the targeted defect: SMT's
        #      illegal paths fell 5 -> 2.  The regression is over-strictness, 18 of 20.
        #   3. The remaining cause is almost certainly stay_case.  It is defined as
        #      not reversing_wins AND not orphan_home AND not orphan_bond_out AND
        #      not claimed_free.  Excluding lk = 0 from reversing_wins makes
        #      stay_case TRUE at source_place while init_case is true at the initial
        #      place - two lastP targets asserted at once, contradictory assertions,
        #      SMT refuses everything nearby.
        #
        # Next attempt: exclude the no-claimant case from stay_case as well, so the
        # branches stay mutually exclusive - the same discipline that made the ASP
        # fix work (one relocation target per token, never several).
        # REVERTED 2026-08-12 00:15.  Narrowing this to the post-retraction second
        # max (reversing_still_claims_expr, kept below and still correct per Def 21)
        # fixed randomPN_24 but turned randomPN_48 and randomPN_13 into illegal
        # paths - the branch fires less often and whatever picks up the slack is
        # itself wrong.  Diagnose the replacement branch before trying again.
        reversing_wins = reversing_still_claims_expr(rpn, reverse_t, lk, ts)
        # ASP lastPlace(P,Q) exists only when the winning claimant has Q as
        # one of its OWN out-tokens (tokenOutArc(T*,P,Q)). A token claimed
        # purely through connectivity closure has no lastPlace, so the
        # orphan rule (lp 65) sends it to the reversing transition's input
        # place - provided one of its bonds was just broken and none
        # survive.
        possible_candidates = [
            candidate_t
            for candidate_t in rpn.transitions
            if (candidate_t, root, reverse_t) in rpn.oc_pair_class
        ]
        # Definition 21: lastP = { x in lastT. | F(lastT, x) INTERSECT C != {} }.
        # The winner needs to have produced SOME member of the component, and the
        # place is where THAT member went - not necessarily the root.  Requiring
        # `root in post_tokens[candidate]` and `(target_place, root) in
        # tokenOutArc[candidate]` is the per-token reading once more: on
        # randomPN_13 the winner t7 produces a0 while the root of the reversal is
        # its sibling, so no branch fired and the component stayed put.
        #
        # posti_ref already asserts post(candidate) meets C, so the host test is
        # simply "a winner exists"; the target test adds that some member it
        # produced lands on target_place.
        excluded_for_out = tuple(sorted(rpn.eff_bonds[reverse_t]))
        winner_hosts_root = smt_or([
            smt_and([
                f"(= {lk} {key})",
                live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
            ])
            for candidate_t in possible_candidates
            for key in rpn.keys
        ])
        winner_hosts_root_at_target = smt_or([
            smt_and([
                f"(= {lk} {key})",
                live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
                output_place_intersects_component_expr(
                    rpn, candidate_t, target_place, source_place, root, ts,
                    excluded_for_out,
                ),
            ])
            for candidate_t in possible_candidates
            for key in rpn.keys
        ])
        broken_incident = smt_or([
            hb(source_place, root, partner, ts)
            for partner in sorted(rpn.bond_partners.get(root, ()))
            if _canon(root, partner) in rpn.eff_bonds[reverse_t]
        ])
        free_after_break = smt_and([
            smt_not(hb(source_place, root, partner, ts))
            for partner in sorted(rpn.bond_partners.get(root, ()))
            if _canon(root, partner) not in rpn.eff_bonds[reverse_t]
        ])

        # ---- Definition 6 bottom branch: lastT = bottom -> the INITIAL place ----
        #
        # lastK = 0 means no transition with a non-empty history has the component
        # in its post-set, i.e. lastT(C,H') = bottom, and Definition 6 then puts the
        # component where it sat in M0 - not at in_place[(rev_t, root)], which is
        # where reversing_wins sends it.
        #
        # Three guards, each earned from a failed attempt:
        #   h(source_place, root, ts)  - the component must exist.  Otherwise
        #     initial_component_subset_place_expr, a conjunction of NEGATED
        #     memberships, is vacuously true at every target place.
        #   not broken_incident        - bonded relocation stays entirely on the
        #     existing path, mirroring the `not inAnyBond` scoping that made the ASP
        #     fix work.  It also makes this branch exclusive with orphan_home,
        #     claimed_free and out_case, all of which require broken_incident.
        #   exclusivity                - reversing_wins and stay_case below are both
        #     narrowed by not bottom_applies.  Asserting two lastP targets for one
        #     component is what turned SMT over-strict on the previous attempt
        #     (h10 disagreements 8 -> 20, 18 of them "SMT too strict").
        # reversing_wins now has priority over the bottom branch rather than the
        # other way round: it means the reversing transition is STILL lastT through
        # an older occurrence, which is a genuine claimant, so lastT is not bottom.
        # lastK only ranges over OTHER transitions (live_after_reversing_expr
        # returns false for t == rev_t), so lk = 0 and reversing_wins can hold at
        # once - and did on randomPN_45, where t6 fired three times.
        # `not broken_incident` was too strong.  It excluded the root that LOSES one
        # bond but KEEPS another - broken_incident true, free_after_break false - and
        # that root fell through to orphan_bond_out, which sends it to the reversing
        # transition's OUTPUT place.  On randomPN_38, reversing t4 breaks a0-a3 while
        # a0-a16 survives (it is transported by t4, so it is in pre_bonds and not in
        # eff_bonds).  ASP puts the whole surviving component at the initial place:
        #
        #   relocTarget(p5,a0,1)  relocTarget(p5,a16,1)  holdsbonds(p5,a0,a16,2)
        #   initialPlace(p5,a0)   initialPlace(p5,a16)
        #
        # SMT sent a16 to p5 (bottom branch, no incident break) but a0 to p9
        # (orphan_bond_out) - one bonded component split across two places.
        #
        # The guard only needs to keep this branch exclusive with orphan_home,
        # claimed_free and claimed_free_to_target, and all three require
        # broken_incident AND free_after_break.  Excluding that conjunction is
        # sufficient and lets the still-bonded root back in.  Exclusivity with
        # orphan_bond_out is restored on that branch instead, by requiring a
        # claimant to exist: lk = 0 is lastT = bottom, which is this branch's case,
        # not an orphan case.
        # `not orphaned_by_break` removed 2026-09-01.  It existed only to keep this
        # branch exclusive with orphan_home / claimed_free, and now that
        # orphan_home carries `not (= lk 0)` the exclusivity is automatic: those
        # branches need a claimant, this one is defined by there being none.
        # Keeping it meant a token freed by the reversal and claimed by nobody
        # could never reach its initial place, which is precisely what
        # Definition 6 prescribes for lastT = bottom.
        orphaned_by_break = smt_and([broken_incident, free_after_break])
        bottom_applies = smt_and([
            f"(= {lk} 0)",
            h(source_place, root, ts),
            smt_not(reversing_wins),
        ])
        init_case = smt_and([
            bottom_applies,
            initial_component_subset_place_expr(
                rpn, target_place, source_place, root, ts,
                tuple(sorted(rpn.eff_bonds[reverse_t])),
            ),
        ])

        # `not (= lk 0)` added 2026-09-01, the same guard orphan_bond_out already
        # carries and for the same reason: lk = 0 is lastT = bottom, which
        # Definition 6 sends to the INITIAL place, not to the reversing
        # transition's input place.  A token freed by this reversal and claimed by
        # nobody is not an orphan - it is the bottom case.
        #
        # Without it, bottom_applies was forced to exclude orphaned_by_break to
        # stay exclusive with this branch, so a freed, unclaimed token could never
        # take the bottom branch at all.  On randomPN_8 that sent a20 to p14
        # (t2's input place) where the semantics puts it at p2, and t15 was then
        # not forward-enabled at step 8:
        #
        #     enabledF_t15_8 = h_p2_a15_8 AND h_p2_a17_8 AND h_p2_a20_8
        #                      AND (not hb_p2_a17_a20_8)
        #
        # so SMT rejected a run the reference semantics accepts.  Found by taking
        # an unsat core over the whole formula; the lastP-only core named two
        # atoms and did not show it.
        orphan_home = smt_and([
            smt_not(reversing_wins),
            smt_not(winner_hosts_root),
            smt_not(f"(= {lk} 0)"),
            broken_incident,
            free_after_break,
        ])
        claimed_free = smt_and([
            smt_not(reversing_wins),
            winner_hosts_root,
            broken_incident,
            free_after_break,
        ])
        claimed_free_to_target = smt_and([
            smt_not(reversing_wins),
            winner_hosts_root_at_target,
            broken_incident,
            free_after_break,
        ])

        # Bond-free claimant relocation.  Every claimant branch above requires
        # broken_incident, i.e. a bond destroyed by this reversal, so in a
        # bond-free net NO claimant branch can fire: stay_case is left as the only
        # true disjunct and the component never moves.  That was masked for as long
        # as reversing_wins compared against the pre-retraction history, because it
        # fired instead and sent the component to in_place[(reverse_t, root)] -
        # which coincides with the claimant's output place often enough to look
        # correct.  Once reversing_wins is narrowed to H' the gap is exposed:
        # randomPN_48 leaves a5 at p7 where Definition 21 puts it at p6, the output
        # place of t5, the surviving claimant with the maximal key.
        #
        # ASP has no equivalent gap: relocTarget/3 is driven by uniqueClaimant/3
        # with no bond precondition at all.
        claimed_unbonded = smt_and([
            smt_not(bottom_applies),
            smt_not(reversing_wins),
            smt_not(broken_incident),
            winner_hosts_root,
        ])
        claimed_unbonded_to_target = smt_and([
            smt_not(bottom_applies),
            smt_not(reversing_wins),
            smt_not(broken_incident),
            winner_hosts_root_at_target,
        ])

        # Orphan BONDS relocate differently from orphan free tokens: the
        # orphan addBond rule (lp 79-86) uses tokenOutArc(T,To,Q1), sending
        # a still-bonded orphan component to the reversing transition's
        # OUTPUT place, while the orphan add rule (lp 65) sends a freed
        # orphan token to its INPUT place via tokenInArc.
        #
        # Paper Def 21 (JLAMP 2022) computes lastT against the WHOLE
        # component: any claimant whose post-set intersects the still-
        # connected component gives it a last place, so a still-bonded
        # component is orphan only when the winner hosts NONE of its
        # members (the ASP orphan addBond rule projects this to both
        # endpoints of each moved bond). winner_hosts_root alone would
        # relocate a component whose partner endpoint is still claimed.
        # The freed-token case (orphan_home) is a singleton component, so
        # winner_hosts_root is already the exact check there.
        winner_hosts_component = "false"
        if broken_incident != "false":
            excluded = tuple(sorted(rpn.eff_bonds[reverse_t]))
            winner_hosts_component = smt_or([
                smt_and([
                    f"(= {lk} {key})",
                    live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                    posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
                    smt_or([
                        token_in_component_expr(rpn, source_place, root, q, ts, excluded)
                        for q in sorted(rpn.post_tokens[candidate_t])
                    ]),
                ])
                for candidate_t in possible_candidates
                for key in rpn.keys
            ])
        # lk = 0 means NO other transition with a non-empty history claims the
        # component, i.e. lastT = bottom, which Definition 6 sends to the initial
        # place - it is not an orphan.  Without this guard the branch fired at
        # lk = 0 and sent the component to the reversing transition's output place,
        # splitting a0 from its still-bonded partner a16 on randomPN_38.  It also
        # keeps this branch exclusive with the widened bottom_applies above.
        orphan_bond_out = smt_and([
            smt_not(reversing_wins),
            smt_not(winner_hosts_component),
            smt_not(f"(= {lk} 0)"),
            broken_incident,
            smt_not(free_after_break),
        ])

        # CLAIMED, STILL-BONDED component.  The gap this closes: a component that
        # loses one bond but keeps another (broken_incident AND NOT
        # free_after_break) and IS hosted by a claimant matched no branch at all.
        # orphan_home and claimed_free both require free_after_break;
        # claimed_unbonded requires NOT broken_incident; orphan_bond_out requires
        # NOT winner_hosts_component; init_case requires bottom_applies.  So it
        # fell through to stay_case and never moved, while Definition 21 puts it on
        # the claimant's output place - ASP's tokenOutArc(Tlast,P,Q), which has no
        # free_after_break precondition either.
        #
        # Found by enumeration, not by agreement with ASP: randomPN_19 yields two
        # unrelated witnesses (reversing t35,t23,t7,t27 and t8,t23,t7,t5) that fail
        # the SAME way at the same step - "token a10 not in M(p7)" - because SMT
        # left a10 in p7 where the reference semantics had relocated it.  Two
        # different prefixes hitting one failure is a missing rule, not an
        # interaction.
        def _hosts_component_at(tp):
            if broken_incident == "false":
                return "false"
            return smt_or([
                smt_and([
                    f"(= {lk} {key})",
                    live_after_reversing_expr(rpn, candidate_t, key, reverse_t, ts),
                    posti_ref(rpn, candidate_t, source_place, root, reverse_t, ts),
                    smt_or([
                        token_in_component_expr(rpn, source_place, root, q, ts,
                                                excluded_for_out)
                        for q in sorted(rpn.post_tokens[candidate_t])
                    ]),
                    output_place_intersects_component_expr(
                        rpn, candidate_t, tp, source_place, root, ts,
                        excluded_for_out,
                    ),
                ])
                for candidate_t in possible_candidates
                for key in rpn.keys
            ])

        winner_hosts_component_at_target = _hosts_component_at(target_place)
        # ... and the same test over EVERY valid target place of this component.
        # This is the one that may suppress stay_case: a component only loses the
        # right to stay put if somewhere exists that will actually take it.
        winner_hosts_component_anywhere = smt_or([
            _hosts_component_at(tp)
            for tp in targets_by_component[(source_place, root, reverse_t, ts)]
        ])
        # Exclusivity, which is what broke the earlier attempts: not bottom_applies
        # separates it from init_case, not reversing_wins from stay_case's first
        # disjunct, free_after_break from the orphan/claimed-free branches,
        # broken_incident from claimed_unbonded, and winner_hosts_component is the
        # exact negation of orphan_bond_out's guard.  No component gets two targets.
        # NOTE 2026-09-01: this was briefly changed to winner_hosts_component_anywhere
        # on the theory that suppressing stay_case per target place could leave a
        # component with no destination and make the formula UNSAT.  Reverted the
        # same evening: it did not fix randomPN_8 and no witness exercises it, so
        # by the standard applied to every other change this week it does not stay.
        # winner_hosts_component_anywhere is still computed below and is the right
        # expression to reach for if a witness ever turns up.
        claimed_bonded = smt_and([
            smt_not(bottom_applies),
            smt_not(reversing_wins),
            broken_incident,
            smt_not(free_after_break),
            winner_hosts_component,
        ])
        claimed_bonded_to_target = smt_and([
            smt_not(bottom_applies),
            smt_not(reversing_wins),
            broken_incident,
            smt_not(free_after_break),
            winner_hosts_component_at_target,
        ])

        # Definition 21 gives lastP as { x in t. | F(t,x) INTERSECT C != {} } - an
        # OUTPUT place of lastT - or the initial place when lastT is bottom.  The
        # reversing transition's INPUT place is not among the options.  When the
        # reversing transition is still lastT through an older occurrence, its
        # output place is where the component already sits, so the component stays;
        # that is handled in stay_case below.  orphan_home keeps in_place for now:
        # it is the freed-after-bond-break case, which ASP also still routes there.
        home_place = rpn.in_place.get((reverse_t, root))
        if home_place == target_place:
            home_case = orphan_home
        else:
            home_case = "false"

        out_place_of_root = rpn.out_place.get((reverse_t, root))
        if out_place_of_root == target_place:
            out_case = orphan_bond_out
        else:
            out_case = "false"

        # When a claimant outranks the reversing transition and hosts a freed
        # token, ASP's claimed-token rule returns it to the claimant's
        # lastPlace. Other claimed bonded components stay where they are.
        if target_place == source_place:
            stay_case = smt_or([
                # reversing transition still lastT via an older occurrence ->
                # lastP is its output place, i.e. where the component already is
                reversing_wins,
                smt_and([
                    smt_not(bottom_applies),
                    smt_not(reversing_wins),
                    smt_not(orphan_home),
                    smt_not(orphan_bond_out),
                    smt_not(claimed_free),
                    smt_not(claimed_unbonded),
                    smt_not(claimed_bonded),
                ]),
            ])
        else:
            stay_case = "false"

        rhs = smt_or([home_case, stay_case, out_case, claimed_free_to_target,
                      claimed_unbonded_to_target, claimed_bonded_to_target,
                      init_case])
        emitted_lastp.add((target_place, source_place, root, reverse_t, ts))
        body = f"(= {lastp(target_place, source_place, root, reverse_t, ts)} {rhs})"
        if NAME_LASTP_ASSERTS:
            # Named so an unsat core can point at the exact tuple.  When SMT
            # rejects a run the reference semantics accepts, the useful question
            # is which lastP constraint is doing it, and z3 will answer that
            # directly rather than us bisecting the file by hand.  Off by default:
            # naming suppresses some preprocessing and slows normal solving.
            tag = f"lastp__{target_place}__{source_place}__{root}__{reverse_t}__{ts}"
            lines.append(f"(assert (! {body} :named {tag}))")
        else:
            lines.append(f"(assert {body})")

    # ---- NOTE: what the unsat core showed, and why no constraint fixes it -----
    #
    # Definition 21 relocates the component C to a single lastP, but the branches
    # above compute lastp per root, so two roots of one component can be assigned
    # different places.  A bond forces its endpoints to share a place, so the
    # formula then has no model and a LEGAL run is rejected.
    #
    # randomPN_8 (20 places, bonds, tt=22) is the witness.  The oracle accepts
    # ASP's path with the target met; SMT refuses it, and the unsat core is
    # exactly two lastP assertions:
    #
    #     lastp(p19, p19, a17, t15, 6)   a17 stays at p19
    #     lastp(p14, p19, a20, t2,  7)   a20 must move to p14
    #
    # with p19 holding {a17, a17-a20, a20} - one bonded pair, two destinations.
    #
    # This is the mirror of the ASP defect fixed on 2026-09-01: there the
    # component was placed in two places at once and ILLEGAL runs were accepted;
    # here two places are demanded and LEGAL runs are rejected.  Both come from
    # computing relocation per token instead of per component.
    #
    # An agreement constraint tying the two lastp variables together was tried and
    # reverted: lastp is pinned by `(assert (= lastp rhs))`, so adding constraints
    # can only ever turn SAT into UNSAT, never the reverse.  The fix has to change
    # the rhs so that every member of a component computes the SAME target - i.e.
    # the branch conditions must be component-level throughout, the way
    # componentRelocTarget/3 now is on the ASP side - rather than being reconciled
    # afterwards.  That is a redesign of this function, not a guard.

    return lines


def add_token_forward_expr(rpn, p, q, ts):
    causes = []

    for t in rpn.transitions:
        for p_out, root in sorted(rpn.tokenOutArc[t]):
            if p_out != p:
                continue
            p_in = rpn.in_place.get((t, root))
            if p_in is None:
                continue
            causes.append(smt_and([
                fi(t, ts),
                token_in_component_expr(rpn, p_in, root, q, ts),
            ]))

    return smt_or(causes)


def del_token_forward_expr(rpn, p, q, ts):
    causes = []

    for t in rpn.transitions:
        for root in sorted(rpn.input_roots_at[t][p]):
            causes.append(smt_and([
                fi(t, ts),
                token_in_component_expr(rpn, p, root, q, ts),
            ]))

    return smt_or(causes)


def add_bond_forward_expr(rpn, p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    causes = []

    for t in rpn.transitions:
        if (p, q1, q2) in rpn.bond_out[t]:
            causes.append(fi(t, ts))

        for p_out, root in sorted(rpn.tokenOutArc[t]):
            if p_out != p:
                continue
            p_in = rpn.in_place.get((t, root))
            if p_in is None:
                continue
            causes.append(smt_and([
                fi(t, ts),
                bond_in_component_expr(rpn, p_in, root, q1, q2, ts),
            ]))

    return smt_or(causes)


def del_bond_forward_expr(rpn, p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    causes = []

    for t in rpn.transitions:
        for root in sorted(rpn.input_roots_at[t][p]):
            causes.append(smt_and([
                fi(t, ts),
                bond_in_component_expr(rpn, p, root, q1, q2, ts),
            ]))

    return smt_or(causes)


def should_return_expr(rpn, rev_fn, t, root, ts):
    # ASP shouldReturn/2: root returns home iff none of its bonds at the
    # output place survive t's reversal (every partner bond is broken).
    p_out = rpn.out_place.get((t, root))
    if p_out is None:
        return "false"

    surviving = []
    for partner in sorted(rpn.bond_partners.get(root, ())):
        q1, q2 = _canon(root, partner)
        if (p_out, q1, q2) in rpn.bond_out[t]:
            continue
        surviving.append(hb(p_out, q1, q2, ts))

    return smt_and([rev_fn(t, ts), smt_not(smt_or(surviving))])


def add_token_reverse_expr(rpn, rev_fn, p, q, ts):
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue

        # add/1,2: q is an input root of t at p and should return.
        if q in rpn.input_roots_at[t][p]:
            causes.append(should_return_expr(rpn, rev_fn, t, q, ts))

        # add/3: q travels back together with a plain (non-bond) carrier
        # token of t that returns to the same place p.
        for carrier in sorted(rpn.plain_carriers[t]):
            if carrier == q:
                continue
            if rpn.plain_in_place.get((t, carrier)) != p:
                continue
            p_out = rpn.plain_out_place[(t, carrier)]
            if (p_out,) + _canon(carrier, q) in rpn.bond_out[t]:
                continue
            causes.append(smt_and([
                rev_fn(t, ts),
                token_in_component_expr(rpn, p_out, carrier, q, ts),
            ]))

    # Presence bookkeeping: a token that keeps a surviving bond partner
    # (e.g. a plain carrier that also happens to be part of a bond, so
    # should_return_expr never lets it "return") still relocates wherever
    # that bond ends up - marking consistency (hb => h) requires h to
    # follow it there even though ASP's own `add` predicate has no
    # matching rule (ASP tracks such presence purely via holdsbonds).
    for partner in sorted(rpn.bond_partners.get(q, ())):
        causes.append(add_bond_reverse_expr(rpn, rev_fn, p, q, partner, ts))

    return smt_or(causes)


def del_token_reverse_expr(rpn, rev_fn, p, q, ts):
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue

        # Presence bookkeeping: an output root reached only through a bond
        # arc (e.g. via ptarcb/tparcb) never gets an explicit ASP `holds`
        # fact - its presence lives entirely in holdsbonds. Since this SMT
        # encoding mirrors that presence onto h(...) (see marking
        # consistency's hb => h), h(p, q, ...) must clear exactly when q
        # fully returns home (should_return_expr), mirroring add/1,2.
        if q in rpn.output_roots_at[t][p]:
            causes.append(should_return_expr(rpn, rev_fn, t, q, ts))

        # del/1: q is a plain output token of t at p.
        if rpn.plain_out_place.get((t, q)) == p:
            causes.append(rev_fn(t, ts))

        # del/2: q is connected to a plain output token of t at p.
        for carrier in sorted(rpn.plain_carriers[t]):
            if carrier == q:
                continue
            if rpn.plain_out_place.get((t, carrier)) != p:
                continue
            causes.append(smt_and([
                rev_fn(t, ts),
                token_in_component_expr(rpn, p, carrier, q, ts),
            ]))

        # Presence bookkeeping for bond-arc carriers: when causal reversal
        # moves a bonded component back through a tparcb/ptarcb carrier, SMT's
        # explicit token-presence variable must leave the output place too.
        bond_carriers = {
            carrier
            for tr, carrier in rpn.bond_out_places
            if tr == t and (t, carrier) in rpn.bond_in_places
        }
        for carrier in sorted(bond_carriers):
            if p not in rpn.bond_out_places[(t, carrier)]:
                continue
            causes.append(smt_and([
                rev_fn(t, ts),
                token_in_component_expr(rpn, p, carrier, q, ts),
            ]))

    return smt_or(causes)


def add_bond_reverse_expr(rpn, rev_fn, p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue

        # addBond/1: (q1,q2) is an explicit pre-bond requirement of t.
        if (p, q1, q2) in rpn.bond_in[t]:
            causes.append(rev_fn(t, ts))

        # addBond/2,3: (q1,q2) travels back with a plain carrier token of t.
        for carrier in sorted(rpn.plain_carriers[t]):
            if rpn.plain_in_place.get((t, carrier)) != p:
                continue
            p_out = rpn.plain_out_place[(t, carrier)]
            if (p_out, q1, q2) in rpn.bond_out[t]:
                continue
            causes.append(smt_and([
                rev_fn(t, ts),
                hb(p_out, q1, q2, ts),
                smt_or([
                    token_in_component_expr(rpn, p_out, carrier, q1, ts),
                    token_in_component_expr(rpn, p_out, carrier, q2, ts),
                ]),
            ]))

        # addBond/4,5: the forward encoding also transfers connected bonds
        # through bond arcs; causal reversal must move those surviving bonds
        # back through the same bond-arc carrier.
        bond_carriers = {
            carrier
            for tr, carrier in rpn.bond_in_places
            if tr == t and (t, carrier) in rpn.bond_out_places
        }
        for carrier in sorted(bond_carriers):
            if p not in rpn.bond_in_places[(t, carrier)]:
                continue
            for p_out in sorted(rpn.bond_out_places[(t, carrier)]):
                if (p_out, q1, q2) in rpn.bond_out[t]:
                    continue
                causes.append(smt_and([
                    rev_fn(t, ts),
                    hb(p_out, q1, q2, ts),
                    smt_or([
                        token_in_component_expr(rpn, p_out, carrier, q1, ts),
                        token_in_component_expr(rpn, p_out, carrier, q2, ts),
                    ]),
                ]))

    return smt_or(causes)


def del_bond_reverse_expr(rpn, rev_fn, p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue

        # delBond/1 (breakBond): (q1,q2) is directly broken by t's reversal.
        if (p, q1, q2) in rpn.bond_out[t]:
            causes.append(rev_fn(t, ts))

        # delBond/2,3: (q1,q2) leaves p together with a plain carrier of t.
        for carrier in sorted(rpn.plain_carriers[t]):
            if rpn.plain_out_place.get((t, carrier)) != p:
                continue
            causes.append(smt_and([
                rev_fn(t, ts),
                hb(p, q1, q2, ts),
                smt_or([
                    token_in_component_expr(rpn, p, carrier, q1, ts),
                    token_in_component_expr(rpn, p, carrier, q2, ts),
                ]),
            ]))

        # delBond/4,5: surviving bonds that were carried forward through a
        # bond arc leave the output place when the carrier is moved back.
        bond_carriers = {
            carrier
            for tr, carrier in rpn.bond_out_places
            if tr == t and (t, carrier) in rpn.bond_in_places
        }
        for carrier in sorted(bond_carriers):
            if p not in rpn.bond_out_places[(t, carrier)]:
                continue
            causes.append(smt_and([
                rev_fn(t, ts),
                hb(p, q1, q2, ts),
                smt_or([
                    token_in_component_expr(rpn, p, carrier, q1, ts),
                    token_in_component_expr(rpn, p, carrier, q2, ts),
                ]),
            ]))

    return smt_or(causes)


def add_token_oc_expr(rpn, p, q, ts):
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue
        excluded = tuple(sorted(rpn.eff_bonds[t]))
        for source_place in rpn.places:
            for root in sorted(rpn.post_tokens[t]):
                causes.append(smt_and([
                    ro(t, ts),
                    h(source_place, root, ts),
                    token_in_component_expr(rpn, source_place, root, q, ts, excluded),
                    last_place_after_reverse_expr(rpn, p, source_place, root, t, ts),
                ]))

    return smt_or(causes)


def del_token_oc_expr(rpn, p, q, ts):
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue
        excluded = tuple(sorted(rpn.eff_bonds[t]))
        for root in sorted(rpn.post_tokens[t]):
            causes.append(smt_and([
                ro(t, ts),
                h(p, root, ts),
                token_in_component_expr(rpn, p, root, q, ts, excluded),
                smt_not(last_place_after_reverse_expr(rpn, p, p, root, t, ts)),
            ]))

    return smt_or(causes)


def add_bond_oc_expr(rpn, p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue
        excluded = tuple(sorted(rpn.eff_bonds[t]))
        for source_place in rpn.places:
            for root in sorted(rpn.post_tokens[t]):
                causes.append(smt_and([
                    ro(t, ts),
                    h(source_place, root, ts),
                    bond_in_component_expr(rpn, source_place, root, q1, q2, ts, excluded),
                    last_place_after_reverse_expr(rpn, p, source_place, root, t, ts),
                ]))

    return smt_or(causes)


def del_bond_oc_expr(rpn, p, q1, q2, ts):
    q1, q2 = _canon(q1, q2)
    causes = []

    for t in rpn.transitions:
        if t in rpn.irreversible:
            continue
        excluded = tuple(sorted(rpn.eff_bonds[t]))
        if (q1, q2) in rpn.eff_bonds[t]:
            causes.append(smt_and([ro(t, ts), hb(p, q1, q2, ts)]))

        for root in sorted(rpn.post_tokens[t]):
            causes.append(smt_and([
                ro(t, ts),
                h(p, root, ts),
                bond_in_component_expr(rpn, p, root, q1, q2, ts, excluded),
                smt_not(last_place_after_reverse_expr(rpn, p, p, root, t, ts)),
            ]))

    return smt_or(causes)


def assert_enabled_definitions(rpn, semantics):
    lines = ["; enabledness"]

    for t, ts in rpn.fires_set:
        lines.append(f"(assert (= {en_f(t, ts)} {forward_enabled_expr(rpn, t, ts)}))")
        lines.append(f"(assert (=> {fi(t, ts)} {en_f(t, ts)}))")

    if semantics == "causal":
        for t, ts in rpn.reverses_set:
            lines.append(f"(assert (= {en_c(t, ts)} {causal_enabled_expr(rpn, t, ts)}))")
            lines.append(f"(assert (=> {rc(t, ts)} {en_c(t, ts)}))")
    elif semantics == "noncausal":
        for t, ts in rpn.reverses_set:
            lines.append(f"(assert (= {en_o(t, ts)} {oc_enabled_expr(rpn, t, ts)}))")
            lines.append(f"(assert (=> {ro(t, ts)} {en_o(t, ts)}))")

    return lines


def assert_action_policy(rpn, semantics):
    lines = ["; one action per time step when some action is enabled"]

    for ts in range(rpn.horizon):
        actions = [fi(t, ts) for t in rpn.transitions]
        enabled = [en_f(t, ts) for t in rpn.transitions]

        if semantics == "causal":
            actions.extend(rc(t, ts) for t, k in rpn.reverses_set if k == ts)
            enabled.extend(en_c(t, ts) for t, k in rpn.reverses_set if k == ts)
        elif semantics == "noncausal":
            actions.extend(ro(t, ts) for t, k in rpn.reverses_set if k == ts)
            enabled.extend(en_o(t, ts) for t, k in rpn.reverses_set if k == ts)

        for i, a1 in enumerate(actions):
            for a2 in actions[i + 1:]:
                lines.append(f"(assert (not (and {a1} {a2})))")

        lines.append(f"(assert (=> {smt_or(enabled)} {smt_or(actions)}))")

    return lines


def assert_history_initial(rpn, semantics):
    if semantics == "forward":
        return []

    lines = ["; initial history"]
    for t, key in product(rpn.transitions, rpn.keys):
        lines.append(f"(assert (= {live(t, key, 0)} false))")

    # No dep assertions at ts = 0: dep(t1,k1,t2,k2,0) needs k2 <= 0, so no
    # dep variable exists there (see dep_valid) - the empty history is implicit.

    return lines


def reverse_action_for_semantics(semantics):
    if semantics == "causal":
        return rc
    if semantics == "noncausal":
        return ro
    return None


def assert_history_update(rpn, semantics):
    if semantics == "forward":
        return []

    lines = ["; history update"]
    rev_fn = reverse_action_for_semantics(semantics)

    for ts in range(rpn.horizon):
        for t in rpn.transitions:
            for key in rpn.keys:
                new_occurrence = fi(t, ts) if key == ts + 1 else "false"
                if t in rpn.irreversible:
                    removed = "false"
                else:
                    removed = smt_and([rev_fn(t, ts), max_live_key_expr(rpn, t, key, ts)])
                persists = smt_and([live(t, key, ts), smt_not(removed)])
                rhs = smt_or([new_occurrence, persists])
                lines.append(f"(assert (= {live(t, key, ts + 1)} {rhs}))")

    if semantics == "causal":
        lines.extend(assert_causal_dependency_update(rpn))

    return lines


def new_causal_dependency_expr(rpn, cause_t, cause_key, effect_t, ts):
    dependency_witnesses = []

    for p, root in sorted(rpn.tokenInArc[effect_t]):
        dependency_witnesses.append(
            post_intersects_component_expr(rpn, cause_t, p, root, ts)
        )

    return smt_and([
        live(cause_t, cause_key, ts),
        smt_or(dependency_witnesses),
    ])


def assert_causal_dependency_update(rpn):
    lines = ["; causal dependency update"]

    for ts in range(rpn.horizon):
        for cause_t in rpn.transitions:
            for cause_key in rpn.keys:
                cause_removed = smt_and([
                    rc(cause_t, ts),
                    max_live_key_expr(rpn, cause_t, cause_key, ts),
                ])
                for effect_t in rpn.transitions:
                    if (cause_t, effect_t) not in rpn.dep_pairs:
                        continue
                    for effect_key in rpn.keys:
                        if not dep_valid(rpn, cause_t, cause_key, effect_t, effect_key, ts + 1):
                            continue
                        effect_removed = smt_and([
                            rc(effect_t, ts),
                            max_live_key_expr(rpn, effect_t, effect_key, ts),
                        ])
                        persists = smt_and([
                            dep_ref(rpn, cause_t, cause_key, effect_t, effect_key, ts),
                            smt_not(cause_removed),
                            smt_not(effect_removed),
                        ])
                        creates = "false"
                        if effect_key == ts + 1:
                            creates = smt_and([
                                fi(effect_t, ts),
                                new_causal_dependency_expr(
                                    rpn, cause_t, cause_key, effect_t, ts
                                ),
                            ])
                        rhs = smt_or([persists, creates])
                        lines.append(
                            f"(assert (= {dep(cause_t, cause_key, effect_t, effect_key, ts + 1)} {rhs}))"
                        )

    return lines


def assert_marking_update(rpn, semantics):
    lines = ["; marking update"]

    for p, q, ts in rpn.holds_set:
        if ts == rpn.horizon:
            continue

        add_parts = [add_token_forward_expr(rpn, p, q, ts)]
        del_parts = [del_token_forward_expr(rpn, p, q, ts)]

        if semantics == "causal":
            add_parts.append(add_token_reverse_expr(rpn, rc, p, q, ts))
            del_parts.append(del_token_reverse_expr(rpn, rc, p, q, ts))
        elif semantics == "noncausal":
            add_parts.append(add_token_oc_expr(rpn, p, q, ts))
            del_parts.append(del_token_oc_expr(rpn, p, q, ts))

        add_expr = smt_or(add_parts)
        del_expr = smt_or(del_parts)
        rhs = smt_or([add_expr, smt_and([h(p, q, ts), smt_not(del_expr)])])
        lines.append(f"(assert (= {h(p, q, ts + 1)} {rhs}))")

    for p, q1, q2, ts in rpn.holds_bonds_set:
        if ts == rpn.horizon:
            continue

        add_parts = [add_bond_forward_expr(rpn, p, q1, q2, ts)]
        del_parts = [del_bond_forward_expr(rpn, p, q1, q2, ts)]

        if semantics == "causal":
            add_parts.append(add_bond_reverse_expr(rpn, rc, p, q1, q2, ts))
            del_parts.append(del_bond_reverse_expr(rpn, rc, p, q1, q2, ts))
        elif semantics == "noncausal":
            add_parts.append(add_bond_oc_expr(rpn, p, q1, q2, ts))
            del_parts.append(del_bond_oc_expr(rpn, p, q1, q2, ts))

        add_expr = smt_or(add_parts)
        del_expr = smt_or(del_parts)
        rhs = smt_or([add_expr, smt_and([hb(p, q1, q2, ts), smt_not(del_expr)])])
        lines.append(f"(assert (= {hb(p, q1, q2, ts + 1)} {rhs}))")

    return lines


def assert_goals(rpn):
    lines = ["; reachability constraints"]

    # A goal `holds(p,q,t)` comes from the ASP atom set, where the frame axiom
    #   holds(P,Q,TS+1) :- add(P,Q,TS), not holdsbonds(P,Q,_,TS+1).
    # omits bonded tokens - so in the target language holds/3 means "q is at p AND
    # FREE", and a bonded q is recorded as holdsbonds/4 instead.  SMT asserts
    # hb(p,q1,q2) => h(p,q1), so h alone is the wider "q is at p, bonded or not";
    # taking the goal as h would let a bonded token satisfy a target that means
    # free.  That is what made ASP and SMT disagree on randomPN_21 once bonds
    # stopped being destroyed on reversal - a target-language mismatch, not an
    # encoding defect on either side.
    for p, q, ts in rpn.goal_holds:
        if ts > rpn.horizon:
            raise SystemExit(f"goal holds({p},{q},{ts}) is beyond horizon {rpn.horizon}")
        bonded_here = [
            hb(p, *_canon(q, partner), ts)
            for partner in sorted(rpn.bond_partners.get(q, ()))
        ]
        lines.append(f"(assert {smt_and([h(p, q, ts), smt_not(smt_or(bonded_here))])})")

    # present/3 is the wide reading - `q in M(p)`, bonded or free - which is exactly
    # what h means here, since hb(p,q1,q2) => h(p,q1) is asserted.  Targets should be
    # written over present/3; holds/3 targets are kept working with the narrow reading
    # above so the pre-existing benchmark files stay valid.
    for p, q, ts in rpn.goal_present:
        if ts > rpn.horizon:
            raise SystemExit(f"goal present({p},{q},{ts}) is beyond horizon {rpn.horizon}")
        lines.append(f"(assert {h(p, q, ts)})")

    for p, q1, q2, ts in rpn.goal_bonds:
        if ts > rpn.horizon:
            raise SystemExit(f"goal holdsbonds({p},{q1},{q2},{ts}) is beyond horizon {rpn.horizon}")
        lines.append(f"(assert {hb(p, q1, q2, ts)})")

    for p, q, ts in rpn.forbid_holds:
        if ts > rpn.horizon:
            raise SystemExit(f"forbidden holds({p},{q},{ts}) is beyond horizon {rpn.horizon}")
        lines.append(f"(assert {smt_not(h(p, q, ts))})")

    for p, q1, q2, ts in rpn.forbid_bonds:
        if ts > rpn.horizon:
            raise SystemExit(f"forbidden holdsbonds({p},{q1},{q2},{ts}) is beyond horizon {rpn.horizon}")
        lines.append(f"(assert {smt_not(hb(p, q1, q2, ts))})")

    return lines


def build_smt(rpn, semantics, emit_model=False):
    logic = "QF_LIA" if semantics == "noncausal" else "QF_UF"
    lines = [
        f"(set-logic {logic})",
        *(["(set-option :produce-unsat-cores true)"]
          if (NAME_LASTP_ASSERTS or NAME_ALL_ASSERTS) else []),
        f"; semantics: {semantics}",
        f"; action horizon: {rpn.horizon}",
    ]
    lines.extend(declare_variables(rpn, semantics))
    lines.extend(assert_initial_state(rpn))
    lines.extend(assert_marking_consistency(rpn))
    lines.extend(assert_history_initial(rpn, semantics))
    lines.extend(assert_enabled_definitions(rpn, semantics))
    lines.extend(assert_action_policy(rpn, semantics))
    lines.extend(assert_noncausal_last_place_definitions(rpn, semantics))
    lines.extend(assert_marking_update(rpn, semantics))
    lines.extend(assert_history_update(rpn, semantics))
    lines.extend(assert_goals(rpn))
    if NAME_ALL_ASSERTS:
        lines = name_every_assert(lines)
    lines.append("(check-sat)")
    if NAME_LASTP_ASSERTS or NAME_ALL_ASSERTS:
        lines.append("(get-unsat-core)")
    if emit_model:
        lines.append("(get-model)")
    return lines


def main():
    ap = argparse.ArgumentParser(description="Paper-style RPN to SMT-LIB 2")
    ap.add_argument("files", nargs="+", help=".lp files (net + reachability)")
    ap.add_argument(
        "-s",
        "--semantics",
        default="noncausal",
        choices=["forward", "causal", "noncausal"],
        help="semantics (default: noncausal)",
    )
    ap.add_argument("--name-all", action="store_true",
                    help="name EVERY assertion and request unsat cores")
    ap.add_argument("--name-lastp", action="store_true",
                    help="name every lastP assertion and request unsat cores, so a "
                         "rejected-but-legal path can be blamed on a specific tuple")
    ap.add_argument("-d", "--depth", type=int, default=None, help="override action horizon")
    ap.add_argument("-o", "--output", default=None, help="output .smt2 file (default: stdout)")
    ap.add_argument(
        "--get-model",
        action="store_true",
        help="append (get-model) after (check-sat), useful for SAT debugging",
    )
    args = ap.parse_args()

    rpn = parse_lp(args.files)
    horizon = args.depth if args.depth is not None else rpn.time_horizon
    build_index(rpn, horizon, args.semantics)
    global NAME_LASTP_ASSERTS, NAME_ALL_ASSERTS
    NAME_LASTP_ASSERTS = args.name_lastp
    NAME_ALL_ASSERTS = args.name_all
    lines = build_smt(rpn, args.semantics, emit_model=args.get_model)

    # Stream the output.  "\n".join(lines) materialises a second copy of the whole
    # encoding, so peak memory was ~2x the file size - and the conforming encoding is
    # already ~3x what it was, which is enough to exhaust a 16GB job on the larger
    # instances before z3 is ever invoked.  Writing line by line drops the copy, and
    # `lines` is freed as soon as it goes out of scope.
    #
    # Note for the write-up: the SMT encoding is the analogue of ASP grounding, and
    # its size is a property of the FORMULATION.  Peak memory of this particular
    # translator is not - report bytes and assertion counts, which are
    # implementation-independent, and treat translator exhaustion as an artefact.
    if args.output:
        with open(args.output, "w", encoding="utf-8") as f:
            for line in lines:
                f.write(line)
                f.write("\n")
    else:
        out = sys.stdout
        for line in lines:
            out.write(line)
            out.write("\n")


if __name__ == "__main__":
    main()
