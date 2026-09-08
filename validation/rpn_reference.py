#!/usr/bin/env python3
"""Executable reference semantics for Reversing Petri Nets.

A direct transcription of Definitions 1, 3, 4, 5, 6 and 7 (Philippou & Psara;
restated in the PNSE'26 paper).  No solver, no encoding: it replays a given action
sequence against the definitions and reports, step by step, whether each action is
legal and what the resulting state is.

Purpose: adjudicate ASP/SMT disagreements.  Comparing the two encodings tells you
only that they differ; this tells you which one deviates from the semantics, and at
which step.

Definitions implemented
-----------------------
Def 1   RPN = (A, P, B, T, F);  (a,b) in F(x,y) implies a,b in F(x,y)
Def 3   forward-enabledness, conditions 1-4
Def 4   forward firing; H'(t) = H(t) + {max(all) + 1}
Def 5   o-enabled iff H(t) != {}
Def 6   lastT / lastP, including the bottom branch (initial marking)
Def 7   out-of-causal reversal

Causal-order reversal (reversesC) is NOT implemented: the PNSE paper defers its
formal treatment to [2].  Causal instances are reported as UNSUPPORTED rather than
silently mis-adjudicated.

Usage
-----
  # replay one path
  python validation/rpn_reference.py replay \\
      --model MODEL.lp --reachability REACH.lp \\
      --path "0:fires(t1);1:fires(t4);2:reversesOC(t4)"

  # adjudicate every disagreement in a crossval output directory
  python validation/rpn_reference.py adjudicate \\
      --crossval results/crossval_h10_after_noncausal_fix_20260811_1542
"""
from __future__ import annotations

import argparse
import csv
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

Token = str
Bond = frozenset          # frozenset({a, b})
Item = object             # Token | Bond


# --------------------------------------------------------------------------- #
# Def 1: the net
# --------------------------------------------------------------------------- #

@dataclass
class RPN:
    tokens: set = field(default_factory=set)
    places: set = field(default_factory=set)
    transitions: set = field(default_factory=set)
    F_pt: dict = field(default_factory=dict)   # (place, trans) -> set of items
    F_tp: dict = field(default_factory=dict)   # (trans, place) -> set of items
    M0: dict = field(default_factory=dict)     # place -> set of items
    irreversible: set = field(default_factory=set)
    targets: list = field(default_factory=list)   # (kind, args, timestep)
    horizon: int = 0

    # ---- derived accessors -------------------------------------------------
    def pre_places(self, t) -> set:
        return {p for (p, tt) in self.F_pt if tt == t and self.F_pt[(p, tt)]}

    def post_places(self, t) -> set:
        return {p for (tt, p) in self.F_tp if tt == t and self.F_tp[(tt, p)]}

    def pre_items(self, t) -> set:
        out = set()
        for (p, tt), items in self.F_pt.items():
            if tt == t:
                out |= items
        return out

    def post_items(self, t) -> set:
        out = set()
        for (tt, p), items in self.F_tp.items():
            if tt == t:
                out |= items
        return out

    def effect(self, t) -> set:
        """effect(t) = t-post minus t-pre : the bonds created by firing t."""
        return self.post_items(t) - self.pre_items(t)


FACT_RE = re.compile(r"^\s*([a-z][A-Za-z0-9_]*)\(([^)]*)\)\s*\.\s*$")
TARGET_RE = re.compile(r"^\s*:-\s*not\s+([a-z][A-Za-z0-9_]*)\(([^)]*)\)\s*\.\s*$")
TIME_RE = re.compile(r"^\s*time\(0\.\.(\d+)\)\s*\.\s*$")


def _add(d: dict, key, item):
    d.setdefault(key, set()).add(item)


def parse_lp(paths) -> RPN:
    """Read the .lp fact format used by the benchmark generator."""
    rpn = RPN()
    for path in paths:
        for line in Path(path).read_text(errors="ignore").splitlines():
            line = line.split("%")[0].strip()
            if not line:
                continue

            m = TIME_RE.match(line)
            if m:
                rpn.horizon = max(rpn.horizon, int(m.group(1)))
                continue

            m = TARGET_RE.match(line)
            if m:
                pred, args = m.group(1), [a.strip() for a in m.group(2).split(",")]
                rpn.targets.append((pred, args))
                continue

            m = FACT_RE.match(line)
            if not m:
                continue
            pred, args = m.group(1), [a.strip() for a in m.group(2).split(",")]

            if pred == "ptarc" and len(args) == 3:
                p, t, q = args
                rpn.places.add(p); rpn.transitions.add(t); rpn.tokens.add(q)
                _add(rpn.F_pt, (p, t), q)
            elif pred == "tparc" and len(args) == 3:
                t, p, q = args
                rpn.places.add(p); rpn.transitions.add(t); rpn.tokens.add(q)
                _add(rpn.F_tp, (t, p), q)
            elif pred == "ptarcb" and len(args) == 4:
                p, t, q1, q2 = args
                rpn.places.add(p); rpn.transitions.add(t); rpn.tokens |= {q1, q2}
                # Def 1: (a,b) in F(x,y) implies a,b in F(x,y)
                _add(rpn.F_pt, (p, t), q1); _add(rpn.F_pt, (p, t), q2)
                _add(rpn.F_pt, (p, t), frozenset({q1, q2}))
            elif pred == "tparcb" and len(args) == 4:
                t, p, q1, q2 = args
                rpn.places.add(p); rpn.transitions.add(t); rpn.tokens |= {q1, q2}
                _add(rpn.F_tp, (t, p), q1); _add(rpn.F_tp, (t, p), q2)
                _add(rpn.F_tp, (t, p), frozenset({q1, q2}))
            elif pred == "holds" and len(args) == 3 and args[2] == "0":
                p, q, _ = args
                rpn.places.add(p); rpn.tokens.add(q)
                _add(rpn.M0, p, q)
            elif pred == "holdsbonds" and len(args) == 4 and args[3] == "0":
                p, q1, q2, _ = args
                rpn.places.add(p); rpn.tokens |= {q1, q2}
                _add(rpn.M0, p, q1); _add(rpn.M0, p, q2)
                _add(rpn.M0, p, frozenset({q1, q2}))
            elif pred == "irreversible" and len(args) == 1:
                rpn.irreversible.add(args[0])
    for p in rpn.places:
        rpn.M0.setdefault(p, set())
    return rpn


# --------------------------------------------------------------------------- #
# conn(a, S)
# --------------------------------------------------------------------------- #

def conn(a: Token, S: set) -> set:
    """Connected component of token `a` within the set S of tokens and bonds."""
    if a not in S:
        return set()
    bonds = [x for x in S if isinstance(x, frozenset)]
    reached_tokens = {a}
    reached_bonds = set()
    changed = True
    while changed:
        changed = False
        for b in bonds:
            if b in reached_bonds:
                continue
            if b & reached_tokens:
                reached_bonds.add(b)
                new = b - reached_tokens
                reached_tokens |= b
                changed = True
    return (reached_tokens & S) | reached_bonds


# --------------------------------------------------------------------------- #
# State
# --------------------------------------------------------------------------- #

@dataclass
class State:
    M: dict                      # place -> set of items
    H: dict                      # transition -> set of ints

    def copy(self):
        return State({p: set(v) for p, v in self.M.items()},
                     {t: set(v) for t, v in self.H.items()})

    def tokens_at(self, p) -> set:
        return {x for x in self.M.get(p, set()) if not isinstance(x, frozenset)}


def initial_state(rpn: RPN) -> State:
    return State({p: set(v) for p, v in rpn.M0.items()},
                 {t: set() for t in rpn.transitions})


def _all_history(H) -> set:
    out = set()
    for v in H.values():
        out |= v
    return out


# --------------------------------------------------------------------------- #
# Def 3 / Def 4: forward
# --------------------------------------------------------------------------- #

def forward_enabled(rpn: RPN, s: State, t) -> tuple[bool, str]:
    pre = rpn.pre_places(t)

    for x in pre:
        need = rpn.F_pt.get((x, t), set())
        for item in need:
            if item not in s.M.get(x, set()):
                kind = "bond" if isinstance(item, frozenset) else "token"
                return False, f"Def3.{'2' if isinstance(item,frozenset) else '1'}: {kind} {_fmt(item)} not in M({x})"

    # 3: connected tokens must not be split across distinct output places
    for y1 in rpn.post_places(t):
        for y2 in rpn.post_places(t):
            if y1 >= y2:
                continue
            for a in rpn.F_tp.get((t, y1), set()):
                if isinstance(a, frozenset):
                    continue
                for b in rpn.F_tp.get((t, y2), set()):
                    if isinstance(b, frozenset):
                        continue
                    for x in pre:
                        if b in conn(a, s.M.get(x, set())):
                            return False, f"Def3.3: {b} in conn({a}, M({x})) but they go to {y1}/{y2}"

    # 4: bonds produced by t must be absent from the input marking unless required
    for x in rpn.post_places(t):
        for beta in rpn.F_tp.get((t, x), set()):
            if not isinstance(beta, frozenset):
                continue
            for y in pre:
                if beta in s.M.get(y, set()) and beta not in rpn.F_pt.get((y, t), set()):
                    return False, f"Def3.4: bond {_fmt(beta)} already in M({y}) and not required by F({y},{t})"

    return True, ""


def fire(rpn: RPN, s: State, t) -> State:
    new = s.copy()
    pre = rpn.pre_places(t)
    post = rpn.post_places(t)

    removed = {}
    for x in pre:
        take = set()
        for a in rpn.F_pt.get((x, t), set()):
            if isinstance(a, frozenset):
                continue
            take |= conn(a, s.M.get(x, set()))
        removed[x] = take
        new.M[x] = s.M.get(x, set()) - take

    for x in post:
        add = set(rpn.F_tp.get((t, x), set()))
        for y in rpn.places:
            common = {a for a in rpn.F_tp.get((t, x), set())
                      if not isinstance(a, frozenset) and a in rpn.F_pt.get((y, t), set())}
            for a in common:
                add |= conn(a, s.M.get(y, set()))
        new.M[x] = new.M.get(x, set()) | add

    nxt = max({0} | _all_history(s.H)) + 1
    new.H[t] = set(s.H.get(t, set())) | {nxt}
    return new


# --------------------------------------------------------------------------- #
# Def 6: lastT / lastP
# --------------------------------------------------------------------------- #

BOTTOM = None


def lastT(rpn: RPN, C: set, H: dict):
    """Most recently executed transition whose produced items overlap C, else bottom."""
    cands = [t for t in rpn.transitions
             if H.get(t) and (rpn.post_items(t) & C)]
    if not cands:
        return BOTTOM
    best = max(cands, key=lambda t: max(H[t]))
    # the definition requires strict maximality: a tie yields bottom
    top = max(H[best])
    if sum(1 for t in cands if max(H[t]) == top) > 1:
        return BOTTOM
    return best


def lastP(rpn: RPN, C: set, H: dict):
    t = lastT(rpn, C, H)
    if t is not BOTTOM:
        ys = {y for y in rpn.post_places(t) if rpn.F_tp.get((t, y), set()) & C}
        if len(ys) == 1:                      # {x} = { y in t. | F(t,y) ∩ C != {} }
            return next(iter(ys))
        return BOTTOM
    xs = [x for x in rpn.places if C and C <= rpn.M0.get(x, set())]
    if len(xs) == 1:                          # C ⊆ M0(x)
        return xs[0]
    return BOTTOM


# --------------------------------------------------------------------------- #
# Def 5 / Def 7: out-of-causal reversal
# --------------------------------------------------------------------------- #

def o_enabled(rpn: RPN, s: State, t) -> tuple[bool, str]:
    if t in rpn.irreversible:
        return False, f"Def5: {t} is irreversible"
    if not s.H.get(t):
        return False, f"Def5: H({t}) is empty"
    return True, ""


def reverse_oc(rpn: RPN, s: State, t) -> State:
    eff = rpn.effect(t)
    post_tokens = {a for a in rpn.post_items(t) if not isinstance(a, frozenset)}

    # H' : the reversed occurrence is removed BEFORE lastP is evaluated (Def 7)
    Hp = {k: set(v) for k, v in s.H.items()}
    if Hp.get(t):
        Hp[t] = Hp[t] - {max(Hp[t])}

    C = {}
    for y in rpn.places:
        base = s.M.get(y, set()) - eff
        for a in (s.tokens_at(y) & post_tokens):
            C[(a, y)] = conn(a, base)

    dest = {(a, y): lastP(rpn, comp, Hp) for (a, y), comp in C.items()}

    new = s.copy()
    for x in rpn.places:
        incoming = set()
        for (a, y), comp in C.items():
            if dest[(a, y)] == x:
                incoming |= comp
        outgoing = set()
        for (a, y), comp in C.items():
            if y == x and dest[(a, y)] != x:
                outgoing |= comp
        new.M[x] = (s.M.get(x, set()) | incoming) - (eff | outgoing)

    new.H = Hp
    return new


# --------------------------------------------------------------------------- #
# Replay
# --------------------------------------------------------------------------- #

ACTION_RE = re.compile(r"(\d+)\s*:\s*(fires|reversesC|reversesOC)\(([^)]+)\)")


def parse_path(text: str):
    return [(int(ts), kind, t) for ts, kind, t in ACTION_RE.findall(text or "")]


def _fmt(item):
    return "-".join(sorted(item)) if isinstance(item, frozenset) else str(item)


def fmt_marking(s: State) -> str:
    bits = []
    for p in sorted(s.M):
        if s.M[p]:
            bits.append(f"{p}:{{{','.join(sorted(_fmt(i) for i in s.M[p]))}}}")
    return " ".join(bits)


def check_conservation(rpn: RPN, s: State) -> str | None:
    """Every token resides in exactly one place. Guards the oracle itself."""
    for a in sorted(rpn.tokens):
        where = [p for p in rpn.places if a in s.M.get(p, set())]
        if len(where) != 1:
            return f"token {a} in {len(where)} places: {where}"
    return None


def replay(rpn: RPN, path):
    """Yield (ts, action, ok, reason, state_after)."""
    s = initial_state(rpn)
    bad = check_conservation(rpn, s)
    if bad:
        yield (-1, "initial", False, f"ORACLE/INPUT: {bad}", s)
        return

    for ts, kind, t in sorted(path):
        if kind == "reversesC":
            yield (ts, f"{kind}({t})", False, "UNSUPPORTED: causal reversal not implemented", s)
            return
        if t not in rpn.transitions:
            yield (ts, f"{kind}({t})", False, f"unknown transition {t}", s)
            return

        if kind == "fires":
            ok, why = forward_enabled(rpn, s, t)
            if not ok:
                yield (ts, f"fires({t})", False, why, s)
                return
            s = fire(rpn, s, t)
        else:
            ok, why = o_enabled(rpn, s, t)
            if not ok:
                yield (ts, f"reversesOC({t})", False, why, s)
                return
            s = reverse_oc(rpn, s, t)

        bad = check_conservation(rpn, s)
        if bad:
            yield (ts, f"{kind}({t})", False, f"ORACLE BUG: {bad}", s)
            return
        yield (ts, f"{kind}({t})", True, "", s)


def target_met(rpn: RPN, s: State) -> tuple[bool, list]:
    """Check the reachability constraints ':- not holds/present(P,Q,maxT).'

    The two predicates ask different questions and both appear in benchmark files:

      present(p,q)  the paper's `q in M(p)` - at p, bonded or free.  M : P -> 2^(A u B)
                    puts a bonded base in M(x) together with its bond.
      holds(p,q)    at p AND FREE.  The ASP frame axiom
                        holds(P,Q,TS+1) :- add(P,Q,TS), not holdsbonds(P,Q,_,TS+1).
                    omits bonded tokens, and targets generated from ASP's atom set
                    inherit that narrower meaning.

    Reading a holds/3 target as the wide one makes an instance look reachable when
    the token only ever arrives bonded - which is what made ASP and SMT disagree on
    randomPN_21 once transported bonds stopped being destroyed on reversal.
    """
    def bonded_at(p, q) -> bool:
        return any(not isinstance(x, str) and q in x for x in s.M.get(p, set()))

    unmet = []
    for pred, args in rpn.targets:
        if pred == "present" and len(args) == 3:
            p, q, _ = args
            if q not in s.M.get(p, set()):
                unmet.append(f"present({p},{q})")
        elif pred == "holds" and len(args) == 3:
            p, q, _ = args
            if q not in s.M.get(p, set()) or bonded_at(p, q):
                unmet.append(f"holds({p},{q})")
        elif pred == "holdsbonds" and len(args) == 4:
            p, q1, q2, _ = args
            if frozenset({q1, q2}) not in s.M.get(p, set()):
                unmet.append(f"holdsbonds({p},{q1},{q2})")
    return (not unmet), unmet


# --------------------------------------------------------------------------- #
# CLI
# --------------------------------------------------------------------------- #

def cmd_replay(args) -> int:
    rpn = parse_lp([args.model, args.reachability] if args.reachability else [args.model])
    path = parse_path(args.path)
    print(f"model    : {args.model}")
    print(f"tokens={len(rpn.tokens)} places={len(rpn.places)} transitions={len(rpn.transitions)} "
          f"bonds_on_arcs={sum(1 for s in list(rpn.F_pt.values())+list(rpn.F_tp.values()) for i in s if isinstance(i,frozenset))}")
    print()
    final = None
    verdict = "ACCEPTED"
    for ts, action, ok, why, s in replay(rpn, path):
        flag = "ok  " if ok else "FAIL"
        print(f"  {ts:>3} {action:<22} {flag} {why}")
        if args.verbose and ok:
            print(f"        {fmt_marking(s)}")
        final = s
        if not ok:
            verdict = "REJECTED"
    print()
    print(f"path: {verdict}")
    if verdict == "ACCEPTED" and rpn.targets:
        met, unmet = target_met(rpn, final)
        print(f"target: {'MET' if met else 'NOT MET -> ' + ', '.join(unmet)}")
    if final is not None:
        print(f"final marking: {fmt_marking(final)}")
    return 0


def cmd_adjudicate(args) -> int:
    base = Path(args.crossval)
    rows = []
    for f in sorted(base.glob("work_*/*.csv")) + sorted(base.glob("crossval_shard_*.csv")):
        with f.open(newline="", errors="ignore") as fh:
            rows.extend(list(csv.DictReader(fh)))
    seen, disputes = set(), []
    for r in rows:
        if r.get("outcome", "").startswith("AGREE"):
            continue
        key = (r.get("mode"), r.get("model"))
        if key in seen:
            continue
        seen.add(key)
        disputes.append(r)
    if not disputes:
        print(f"no disagreements under {base}")
        return 0

    print(f"{len(disputes)} disagreements to adjudicate\n")
    out = []
    for r in disputes:
        model, reach, mode = r.get("model"), r.get("reachability"), r.get("mode")
        if not model or not Path(model).exists():
            continue
        rpn = parse_lp([model, reach])
        verdicts = {}
        for side in ("asp", "smt"):
            raw = r.get(f"{side}_path", "")
            if not raw:
                verdicts[side] = ("NO_PATH", "", None)
                continue
            last_ok, fail_at, why = None, None, ""
            for ts, action, ok, reason, s in replay(rpn, parse_path(raw)):
                if ok:
                    last_ok = ts
                else:
                    fail_at, why = ts, reason
                    break
            verdicts[side] = ("LEGAL" if fail_at is None else "ILLEGAL", why, fail_at)

        a, sm = verdicts["asp"], verdicts["smt"]
        rejected_by = ""
        oc = r.get("outcome", "")
        if "SMT_PATH_REJECTED_BY_ASP" in oc:
            rejected_by = "ASP"
        elif "ASP_PATH_REJECTED_BY_SMT" in oc:
            rejected_by = "SMT"

        # NO_PATH means that side reported UNSAT, so there was no witness to replay.
        # That is evidence about the side WITHOUT a path, not about both.
        if a[0] == "NO_PATH" and sm[0] == "LEGAL":
            call = "ASP found no model though a legal path exists -> ASP deviates (too strict)"
        elif sm[0] == "NO_PATH" and a[0] == "LEGAL":
            call = "SMT found no model though a legal path exists -> SMT deviates (too strict)"
        elif a[0] == "NO_PATH" and sm[0] == "ILLEGAL":
            call = "SMT produced an illegal path -> SMT deviates; ASP's UNSAT is undetermined"
        elif sm[0] == "NO_PATH" and a[0] == "ILLEGAL":
            call = "ASP produced an illegal path -> ASP deviates; SMT's UNSAT is undetermined"
        elif a[0] == "NO_PATH" and sm[0] == "NO_PATH":
            call = "neither side produced a path -> undetermined"
        elif a[0] == "LEGAL" and sm[0] == "ILLEGAL":
            call = "SMT produced an illegal path -> SMT deviates"
        elif a[0] == "ILLEGAL" and sm[0] == "LEGAL":
            call = "ASP produced an illegal path -> ASP deviates"
        elif a[0] == "LEGAL" and sm[0] == "LEGAL":
            who = rejected_by or "the rejecting encoding"
            call = f"both paths legal -> {who} is too strict"
        else:
            call = "both paths illegal -> both deviate"

        print("=" * 96)
        print(f"{mode}  {model}")
        print(f"  ASP path: {a[0]:<8} {'at step ' + str(a[2]) + ': ' + a[1] if a[2] is not None else ''}")
        print(f"  SMT path: {sm[0]:<8} {'at step ' + str(sm[2]) + ': ' + sm[1] if sm[2] is not None else ''}")
        print(f"  VERDICT : {call}")
        out.append({"mode": mode, "model": model, "outcome": r.get("outcome"),
                    "asp_verdict": a[0], "asp_fail_step": a[2], "asp_reason": a[1],
                    "smt_verdict": sm[0], "smt_fail_step": sm[2], "smt_reason": sm[1],
                    "call": call})

    if args.out:
        with Path(args.out).open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=list(out[0]))
            w.writeheader(); w.writerows(out)
        print(f"\nwrote {args.out}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)

    r = sub.add_parser("replay")
    r.add_argument("--model", required=True)
    r.add_argument("--reachability", default=None)
    r.add_argument("--path", required=True)
    r.add_argument("--verbose", action="store_true")
    r.set_defaults(fn=cmd_replay)

    a = sub.add_parser("adjudicate")
    a.add_argument("--crossval", required=True)
    a.add_argument("--out", default=None)
    a.set_defaults(fn=cmd_adjudicate)

    args = ap.parse_args()
    return args.fn(args)


if __name__ == "__main__":
    raise SystemExit(main())
