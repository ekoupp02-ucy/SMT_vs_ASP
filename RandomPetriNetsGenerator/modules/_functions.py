import random
import math
from shutil import which
import os
import re


TOKEN_ATOM = re.compile(r"holds\(([^,]+),([^,]+),0\)\.")
BOND_ATOM = re.compile(r"holdsbonds\(([^,]+),([^,]+),([^,]+),0\)\.")


def find_clingo():
    configured = os.environ.get("CLINGO_BIN", "").strip()
    if configured:
        return configured
    found = which("clingo")
    if found:
        return found
    raise FileNotFoundError("Could not find clingo. Set CLINGO_BIN or add clingo to PATH.")


def find_wellformed_lp():
    configured = os.environ.get("WELLFORMED_LP", "").strip()
    if configured:
        return configured

    candidates = [
        os.path.join(os.getcwd(), "asp", "wellformed.lp"),
        os.path.join(os.getcwd(), "ASP_ENCODINGS", "SIMPLIFIED", "wellformed.lp"),
        os.path.join(os.getcwd(), "ASP_ENCODINGS", "wellformed.lp"),
        os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "lp_files_run", "wellformed.lp"),
    ]
    for candidate in candidates:
        if os.path.exists(candidate):
            return candidate
    return ""


class InvalidInitialMarkingError(Exception):
    """Raised when a generated net admits no legal initial marking that
    satisfies all initially-required bonds (overlapping bond components
    needed at different places). Caught by the generator's retry loop."""


def validate_initial_marking(filename):
    free_tokens = {}
    bonds = []

    with open(filename, "r") as f:
        for raw in f:
            line = raw.strip()
            token_match = TOKEN_ATOM.fullmatch(line)
            if token_match:
                place, token = token_match.group(1), token_match.group(2)
                free_tokens.setdefault(token, set()).add(place)
                continue

            bond_match = BOND_ATOM.fullmatch(line)
            if bond_match:
                place, left, right = bond_match.group(1), bond_match.group(2), bond_match.group(3)
                bonds.append((place, left, right))

    errors = []
    for token, places in free_tokens.items():
        if len(places) > 1:
            errors.append(f"token {token} is free in multiple places: {sorted(places)}")

    # places where each token appears in a bond
    bond_places = {}
    for bond_place, left, right in bonds:
        for token in (left, right):
            bond_places.setdefault(token, set()).add(bond_place)

    # a token may be bonded at ONE place only
    for token, places in bond_places.items():
        if len(places) > 1:
            errors.append(f"token {token} is bonded in multiple places: {sorted(places)}")

    # a token may not be both free and bonded — anywhere, including the SAME
    # place (ASP holds/3 means the token is free, so holds+holdsbonds at one
    # place is just as illegal as at different places)
    for token, fplaces in free_tokens.items():
        bplaces = bond_places.get(token, set())
        if bplaces:
            errors.append(
                f"token {token} is free at {sorted(fplaces)} and bonded at {sorted(bplaces)}"
            )

    if errors:
        print("Initial marking validation failed:")
        for error in errors[:20]:
            print(f"  - {error}")
        if len(errors) > 20:
            print(f"  ... {len(errors) - 20} more")
        return False
    return True

def check_wellformed(filename):
    import subprocess

    try:
        clingo_path = find_clingo()
    except FileNotFoundError as exc:
        print(f"⚠️  {exc}")
        return False
    wellformed_lp = find_wellformed_lp()

    if not wellformed_lp or not os.path.exists(wellformed_lp):
        print("⚠️  wellformed.lp not found. Set WELLFORMED_LP or place it under lp_files_run/.")
        return False

    clingo_cmd = [clingo_path, filename, wellformed_lp]
    print("Running command:", " ".join(clingo_cmd))

    process = subprocess.run(
        clingo_cmd,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True
    )

    result = process.stdout + process.stderr

    if "UNSATISFIABLE" in result:
        return False
    return True


def c(list):
    return tuple(list)


def remove_max_out_degree_places(places, placesweight, pl_out_degree):
    pw = placesweight.copy()
    for i in range(0, len(places)):
        if len(places[i]) >= pl_out_degree:
            pw[i] = 0
    return pw


def remove_max_out_degree_transitions(transitions, transweight, tr_out_degree):
    tw = transweight.copy()
    for i in range(0, len(transitions)):
        if len(transitions[i]) >= tr_out_degree:
            tw[i] = 0
    return tw


def remove_max_in_degree_places(places, transitions, placesweight, pl_in_degree):
    pw = placesweight.copy()
    maxindegreepl = get_max_in_degree_places(places, transitions, placesweight, pl_in_degree)
    for i in maxindegreepl:
        pw[i] = 0
    return pw


def remove_max_in_degree_transitions(places, transitions, transweight, tr_in_degree):
    tw = transweight.copy()
    maxindegreetr = get_max_in_degree_transitions(places, transitions, transweight, tr_in_degree)
    for i in maxindegreetr:
        tw[i] = 0
    return tw


def get_max_in_degree_places(places, transitions, placesweight, pl_in_degree):
    pid = [0] * len(placesweight)
    for t in range(0, len(transitions)):
        for p in transitions[t]:
            pid[p] += 1
    maxindegreepl = []
    for p in range(0, len(places)):
        if pid[p] >= pl_in_degree:
            maxindegreepl.append(p)
    return maxindegreepl


def get_max_in_degree_transitions(places, transitions, transweight, tr_in_degree):
    tid = [0] * len(transweight)
    for p in range(0, len(places)):
        for t in places[p]:
            tid[t] += 1
    maxindegreetr = []
    for t in range(0, len(transitions)):
        if tid[t] >= tr_in_degree:
            maxindegreetr.append(t)
    return maxindegreetr


def randomNode(list):
    weight_sum = 0
    for i in range(0, len(list)):
        weight_sum += round(list[i] * 100)
    r = random.randint(1, weight_sum)
    for i in range(0, len(list)):
        if r <= round(list[i] * 100):
            return i
        r -= round(list[i] * 100)


def randomArc(map):
    weight_sum = 0
    for i in map:
        weight_sum += round(map[i] * 100)
    r = random.randint(1, weight_sum)
    for i in map:
        if r <= round(map[i] * 100):
            return list(i)
        r -= round(map[i] * 100)


def randomRule(ruleweights):
    weight_sum = 0
    for w in ruleweights:
        weight_sum += w
    r = random.randint(1, weight_sum)
    for i in range(0, len(ruleweights)):
        if r <= ruleweights[i]:
            return i
        r -= ruleweights[i]


def setdefaultweights(default, places, transitions, placesweight, transweight, arcsweight):
    for p in places:
        placesweight.append(default)
    for t in transitions:
        transweight.append(default)
    for p in range(0, len(places)):
        for t in places[p]:
            arcsweight[c(('ptarc', p, t))] = default
    for t in range(0, len(transitions)):
        for p in transitions[t]:
            arcsweight[c(('tparc', t, p))] = default


def get_needed_tokens_and_bonds_dict(places, transitions, ptarcs, tparcs, ptarcb, tparcb):
    """
    Returns what tokens/bonds each place needs on its outgoing arcs.
    """
    needed_singles = {}
    needed_bonds = {}

    for p in range(len(places)):
        singles = set()
        bonds = set()

        for t in places[p]:
            if c((p, t)) in ptarcs:
                for tok in ptarcs[c((p, t))]:
                    singles.add(tok)

            if c((p, t)) in ptarcb:
                for (a, b) in ptarcb[c((p, t))]:
                    bonds.add((a, b))

        needed_singles[p] = singles
        needed_bonds[p] = bonds

    return needed_singles, needed_bonds


def write_lp_file(filename, places, transitions, ptarcs, tparcs, ptarcb, tparcb, types, extratokens, time):
    """Write an LP instance with globally unique initial tokens and bonds."""
    from RandomPetriNetsGenerator import load_config

    config = load_config()
    f = open(filename, "w")

    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")
    f.write("%  TOKEN & BOND DISTRIBUTION %\n")
    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")

    if config["print_token_distribution"]:
        print("\n=== Single-Token RPN (Globally Unique Tokens) ===")

    # Parse types
    if isinstance(types, str):
        type_list = [x.strip() for x in types.split(",") if x.strip()]
    else:
        type_list = list(types)

    # Each token or bond can be placed at most once in the initial marking.
    token_initial_place = {}
    bond_initial_place = {}

    # Bonds that can be produced by a transition should not be present initially.
    creatable_bonds_t = set()

    for (t, p), bondset in tparcb.items():
        for (a, b) in bondset:
            a, b = sorted((a, b))
            creatable_bonds_t.add((a, b, t))

    for (p, t), bondset in ptarcb.items():
        for (a, b) in bondset:
            a, b = sorted((a, b))
            creatable_bonds_t.discard((a, b, t))

    creatable_bonds = {(a, b) for (a, b, t) in creatable_bonds_t}

    # Initial bonds are the bonds required on input arcs and not created by transitions.
    input_bonds = set()
    for (p, t), bs in ptarcb.items():
        for (a, b) in bs:
            input_bonds.add(tuple(sorted((a, b))))

    initial_bonds = input_bonds - creatable_bonds

    # Earliest input place for each token appearing on ptarc or ptarcb.
    token_min_place = {}

    # ptarcs keys are (p,t)
    for (p, t), toks in ptarcs.items():
        for tok in toks:
            token_min_place[tok] = min(token_min_place.get(tok, p), p)

    # ptarcb keys are (p,t)
    for (p, t), bondset in ptarcb.items():
        for (a, b) in bondset:
            token_min_place[a] = min(token_min_place.get(a, p), p)
            token_min_place[b] = min(token_min_place.get(b, p), p)

    # Tokens that never appear on any input arc are placed in the fallback place.
    fallback_place = 0
    for tok in type_list:
        token_initial_place[tok] = token_min_place.get(tok, fallback_place)

    bond_min_place = {}
    for (p, t), bs in ptarcb.items():
        for (a, b) in bs:
            bnd = tuple(sorted((a, b)))
            bond_min_place[bnd] = min(bond_min_place.get(bnd, p), p)

    # Initial bonds that share a token form ONE connected component and must
    # live at ONE place — a token cannot be bonded at two places at once.
    # Placing each bond independently at bond_min_place tore shared tokens
    # apart (e.g. (a2,a3)@p0 and (a0,a3)@p8 put a3 in two places). Group the
    # initial bonds into components via union-find over shared endpoints.
    # If a component's bonds are needed at DIFFERENT places, no legal initial
    # marking can satisfy all of them by placement alone, so the instance is
    # REJECTED (InvalidInitialMarkingError) and the caller's retry loop
    # regenerates the net. This keeps the immediate-enabledness profile of
    # accepted instances honest instead of silently changing it.
    _parent = {}

    def _find(x):
        while _parent[x] != x:
            _parent[x] = _parent[_parent[x]]
            x = _parent[x]
        return x

    def _union(x, y):
        _parent.setdefault(x, x)
        _parent.setdefault(y, y)
        rx, ry = _find(x), _find(y)
        if rx != ry:
            _parent[ry] = rx

    for (a, b) in initial_bonds:
        _union(a, b)

    _comp_bonds = {}
    for bnd in initial_bonds:
        _comp_bonds.setdefault(_find(bnd[0]), []).append(bnd)

    for comp_root, comp_bond_list in _comp_bonds.items():
        needed_places = {bond_min_place.get(bnd, 0) for bnd in comp_bond_list}
        if len(needed_places) > 1:
            f.close()
            raise InvalidInitialMarkingError(
                f"initial bond component {sorted(comp_bond_list)} is required "
                f"at multiple places {sorted(needed_places)}; a bonded token "
                f"cluster can only start at one place — rejecting instance "
                f"for regeneration")
        comp_place = needed_places.pop()
        for bnd in comp_bond_list:
            bond_initial_place[bnd] = comp_place

    # Extra tokens cannot add more token copies under global uniqueness.

    # Build final placement dictionaries
    free_tokens_by_place = {p: set() for p in range(len(places))}
    bonds_by_place = {p: set() for p in range(len(places))}

    # Tokens that are initially bonded are represented ONLY by holdsbonds;
    # emitting holds() for them too would make them free AND bonded, which
    # the ASP encoding then propagates into illegal states (holds persists
    # by inertia while the bond travels elsewhere).
    bonded_tokens = {endpoint for bond in bond_initial_place for endpoint in bond}

    for tok, place in token_initial_place.items():
        if isinstance(place, int) and tok not in bonded_tokens:
            free_tokens_by_place[place].add(tok)

    for bond, place in bond_initial_place.items():
        bonds_by_place[place].add(bond)

    # WRITE ARCS
    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")
    f.write("%            ARCS             %\n")
    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")

    for p in range(len(places)):
        for t in places[p]:
            if c((p, t)) in ptarcs:
                for tok in ptarcs[c((p, t))]:
                    f.write(f"ptarc(p{p},t{t},{tok}).\n")

            if c((p, t)) in ptarcb:
                for (a, b) in ptarcb[c((p, t))]:
                    f.write(f"ptarcb(p{p},t{t},{a},{b}).\n")

    for t in range(len(transitions)):
        for p in transitions[t]:
            if c((t, p)) in tparcs:
                for tok in tparcs[c((t, p))]:
                    f.write(f"tparc(t{t},p{p},{tok}).\n")

            if c((t, p)) in tparcb:
                for (a, b) in tparcb[c((t, p))]:
                    f.write(f"tparcb(t{t},p{p},{a},{b}).\n")

    # WRITE INITIAL MARKING
    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")
    f.write("%       INITIAL MARKING       %\n")
    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")

    for p in sorted(free_tokens_by_place.keys()):
        for token in sorted(free_tokens_by_place[p]):
            f.write(f'holds(p{p},{token},0).\n')

    for p in sorted(bonds_by_place.keys()):
        for (a, b) in sorted(bonds_by_place[p]):
            f.write(f'holdsbonds(p{p},{a},{b},0).\n')

    # Debug output
    if config["print_token_distribution"]:
        print("\n=== Final Token Placement ===")
        for p in range(len(places)):
            items = []
            for tok in sorted(free_tokens_by_place[p]):
                items.append(f"{tok}")
            for (a, b) in sorted(bonds_by_place[p]):
                items.append(f"bond({a},{b})")

            if items:
                print(f"p{p}: {items}")

        # Show which tokens were NOT placed
        unplaced_singles = [t for t in type_list if t not in token_initial_place]
        if unplaced_singles:
            print(f"\n⚠️  Unplaced tokens: {unplaced_singles}")

        total_singles = sum(len(s) for s in free_tokens_by_place.values())
        total_bonds = sum(len(b) for b in bonds_by_place.values())
        print(f"\nTotal: {total_singles} single tokens, {total_bonds} bonds")

    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")
    f.write("%            TIME             %\n")
    f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")

    reach = config["reach"]
    if reach != "":
        f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")
        f.write("%        REACHABILITY         %\n")
        f.write("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\n")
        f.write("reach :- " + reach + "\n")
        f.write(":- not reach.")

    f.close()

    print(f"Final filename: {filename}")
