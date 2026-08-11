#!/usr/bin/env python3
"""Locate where an encoding's state first diverges from the reference semantics.

The adjudicator (rpn_reference.py) says WHICH encoding deviates on a given instance.
This says WHERE.  It forces a path into ASP step by step, extracts ASP's marking at
every time step, and diffs it against the marking the semantics prescribes.

Why the marking and not just the rejection point: when ASP refuses step k+1 of a path
the semantics accepts, the refusal is a symptom.  ASP typically accepted steps 0..k
while already holding a wrong marking - usually a token relocated to the wrong place
by an out-of-causal reversal.  The first marking mismatch is the bug; the rejection is
several steps downstream of it.

If ASP rejects the path outright, the longest accepted prefix is found by bisection and
the markings are compared up to that point.

Usage
-----
  # one instance
  python validation/state_diff.py one \\
      --model MODEL.lp --reachability REACH.lp --mode NonCausal \\
      --path "0:fires(t1);1:fires(t4);..."

  # every disagreement recorded by the adjudicator
  python validation/state_diff.py batch \\
      --adjudication results/adjudication_20260811.csv \\
      --crossval results/crossval_h10_after_noncausal_fix_20260811_1542 \\
      --out results/state_divergence.csv
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent / "running_experiments"))

import rpn_reference as ref  # noqa: E402

from check_action_path_agreement import (  # noqa: E402
    Action,
    asp_encoding,
    asp_extra_args,
    asp_force_path_program,
)

HOLDS_RE = re.compile(r"^holds\(([^,]+),([^,]+),(\d+)\)$")
BONDS_RE = re.compile(r"^holdsbonds\(([^,]+),([^,]+),([^,]+),(\d+)\)$")

SHOW = """
#show holds/3.
#show holdsbonds/4.
"""


def asp_marking(model: Path, reach: Path, mode: str, path, clingo_bin: str,
                asp_dir: Path, timeout: int, all_transitions=None):
    """Force `path` into ASP; return (status, {ts: {place: set(items)}}).

    all_transitions MUST be the full transition set of the net, not just those
    appearing in the path: the forcing program has to state that every other
    transition does NOT act at each constrained step, otherwise clingo is free to
    fire them and the marking is not the one the path describes.
    """
    actions = [Action(ts, kind, t) for ts, kind, t in path]
    rpn_trans = sorted(all_transitions) if all_transitions else sorted({a.transition for a in actions})
    horizon = max((a.ts for a in actions), default=0) + 1

    with tempfile.TemporaryDirectory(prefix="rpn_sd_") as tmp:
        tmp = Path(tmp)
        force = tmp / "force.lp"
        show = tmp / "show.lp"
        force.write_text(asp_force_path_program(rpn_trans, horizon, mode, tuple(actions)))
        show.write_text(SHOW)

        # The reachability file carries BOTH the time/history declarations and the
        # target constraints ':- not holds(P,Q,maxT).'.  Keeping the targets makes
        # every prefix UNSAT whenever the instance cannot reach the goal, which has
        # nothing to do with whether the prefix is legal.  Strip the constraints and
        # keep the declarations.
        decls = tmp / "decls.lp"
        decls.write_text("\n".join(
            ln for ln in Path(reach).read_text(errors="ignore").splitlines()
            if not ln.strip().startswith(":-")
        ) + "\n")

        cmd = [clingo_bin, "--warn=none", "--models=1", "--outf=2"]
        cmd += asp_extra_args(mode, False)
        cmd += [str(model), str(asp_encoding(mode, asp_dir)), str(decls), str(force), str(show)]
        proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                              text=True, timeout=timeout)
        try:
            data = json.loads(proc.stdout)
        except Exception:
            return "ERROR", {}

    status = data.get("Result", "UNKNOWN")
    if status != "SATISFIABLE":
        return status, {}

    wit = data.get("Call", [{}])[0].get("Witnesses", [])
    if not wit:
        return status, {}

    marking: dict = {}
    for atom in wit[0].get("Value", []):
        m = HOLDS_RE.match(atom)
        if m:
            p, q, ts = m.group(1), m.group(2), int(m.group(3))
            marking.setdefault(ts, {}).setdefault(p, set()).add(q)
            continue
        m = BONDS_RE.match(atom)
        if m:
            p, q1, q2, ts = m.group(1), m.group(2), m.group(3), int(m.group(4))
            cell = marking.setdefault(ts, {}).setdefault(p, set())
            cell.add(frozenset({q1, q2}))
            # Representation gap: the ASP frame axiom is
            #   holds(P,Q,TS+1) :- add(P,Q,TS), not holdsbonds(P,Q,_,TS+1).
            # so a BONDED token has no holds/3 atom - its location is carried by
            # holdsbonds/4 alone.  The reference semantics keeps tokens and bonds
            # together in M(x).  Without adding the bond's member tokens here, every
            # bonded instance reports a spurious divergence at TS=0.
            cell.add(q1)
            cell.add(q2)
    return status, marking


def longest_accepted_prefix(model, reach, mode, path, clingo_bin, asp_dir, timeout,
                            all_transitions):
    """Largest n such that ASP accepts path[:n].  Returns (n, marking_at_n).

    Linear rather than binary: acceptance is prefix-monotone in principle, but that
    is an assumption about the encoding under test - exactly the kind of assumption
    that has been wrong today - so this walks forward and stops at the first refusal.
    """
    best, best_mark = 0, {}
    for n in range(1, len(path) + 1):
        status, mark = asp_marking(model, reach, mode, path[:n], clingo_bin, asp_dir,
                                   timeout, all_transitions)
        if status != "SATISFIABLE":
            break
        best, best_mark = n, mark
    return best, best_mark


def reference_markings(rpn, path):
    """{ts_after_action: {place: set(items)}} from the semantics, plus per-step status."""
    out, steps = {}, []
    s = ref.initial_state(rpn)
    out[0] = {p: set(v) for p, v in s.M.items()}
    for ts, action, ok, why, st in ref.replay(rpn, path):
        steps.append((ts, action, ok, why))
        if not ok:
            break
        out[ts + 1] = {p: set(v) for p, v in st.M.items()}
    return out, steps


def diff_marking(a: dict, b: dict) -> list:
    """Differences between two {place: set(items)} markings."""
    out = []
    for p in sorted(set(a) | set(b)):
        ai, bi = a.get(p, set()), b.get(p, set())
        for x in sorted(ai - bi, key=ref._fmt):
            out.append(f"+{ref._fmt(x)}@{p}")
        for x in sorted(bi - ai, key=ref._fmt):
            out.append(f"-{ref._fmt(x)}@{p}")
    return out


def analyse(model: Path, reach: Path, mode: str, path, clingo_bin: str,
            asp_dir: Path, timeout: int) -> dict:
    rpn = ref.parse_lp([str(model), str(reach)])
    ref_marks, steps = reference_markings(rpn, path)
    ref_ok = all(ok for _, _, ok, _ in steps)

    n, asp_mark = longest_accepted_prefix(model, reach, mode, path,
                                          clingo_bin, asp_dir, timeout,
                                          rpn.transitions)

    first_ts, detail = None, ""
    for ts in range(0, n + 1):
        if ts not in ref_marks or ts not in asp_mark:
            continue
        d = diff_marking(asp_mark[ts], ref_marks[ts])
        if d:
            first_ts, detail = ts, " ".join(d[:8])
            break

    return {
        "model": str(model),
        "mode": mode,
        "path_len": len(path),
        "reference_accepts": ref_ok,
        "reference_fail_step": next((ts for ts, _, ok, _ in steps if not ok), ""),
        "reference_fail_reason": next((w for _, _, ok, w in steps if not ok), ""),
        "asp_accepts_prefix": n,
        "asp_rejects_at": n if n < len(path) else "",
        "first_marking_divergence_ts": "" if first_ts is None else first_ts,
        "divergence": detail,
    }


def cmd_one(args) -> int:
    path = ref.parse_path(args.path)
    r = analyse(Path(args.model), Path(args.reachability), args.mode, path,
                args.clingo_bin, Path(args.asp_dir), args.timeout)
    print(f"model                : {r['model']}")
    print(f"path length          : {r['path_len']}")
    print(f"semantics accepts    : {r['reference_accepts']}"
          + (f"  (fails at {r['reference_fail_step']}: {r['reference_fail_reason']})"
             if not r["reference_accepts"] else ""))
    print(f"ASP accepts prefix   : {r['asp_accepts_prefix']} of {r['path_len']}")
    if r["first_marking_divergence_ts"] == "":
        print("marking divergence   : none within the accepted prefix")
        print("  -> ASP's state matches the semantics up to the rejection;")
        print("     the defect is in enabledness, not relocation.")
    else:
        print(f"marking divergence   : first at TS={r['first_marking_divergence_ts']}")
        print(f"  {r['divergence']}")
        print("  (+ = ASP has it, semantics does not;  - = semantics has it, ASP does not)")
    return 0


def cmd_batch(args) -> int:
    adj = list(csv.DictReader(Path(args.adjudication).open(newline="", errors="ignore")))
    paths = {}
    base = Path(args.crossval)
    for f in sorted(base.glob("work_*/*.csv")):
        for row in csv.DictReader(f.open(newline="", errors="ignore")):
            key = (row.get("mode"), row.get("model"))
            paths.setdefault(key, row)

    out = []
    for a in adj:
        key = (a["mode"], a["model"])
        row = paths.get(key)
        if not row:
            continue
        # for "ASP too strict" cases the informative path is SMT's; otherwise ASP's
        which = "smt_path" if "ASP" in a["call"] and "too strict" in a["call"] else "asp_path"
        raw = row.get(which) or row.get("smt_path") or row.get("asp_path") or ""
        path = ref.parse_path(raw)
        if not path:
            continue
        try:
            r = analyse(Path(a["model"]), Path(row["reachability"]), a["mode"], path,
                        args.clingo_bin, Path(args.asp_dir), args.timeout)
        except Exception as exc:  # noqa: BLE001
            r = {"model": a["model"], "mode": a["mode"], "divergence": f"ERROR {exc}"}
        r["call"] = a["call"]
        r["path_source"] = which
        out.append(r)
        print(f"{Path(a['model']).parent.name:<16} {Path(a['model']).name:<16} "
              f"prefix={r.get('asp_accepts_prefix','?')}/{r.get('path_len','?')} "
              f"div@{r.get('first_marking_divergence_ts','-')} {r.get('divergence','')[:60]}")

    if out and args.out:
        cols = sorted({k for r in out for k in r})
        with Path(args.out).open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=cols)
            w.writeheader(); w.writerows(out)
        print(f"\nwrote {args.out}")

    # group the divergences: a shared signature means a single root cause
    from collections import Counter
    sig = Counter()
    for r in out:
        d = r.get("divergence", "")
        sig[("no divergence" if not d else
             "relocation" if any(x.startswith(("+", "-")) for x in d.split()) else "other")] += 1
    print("\ndivergence signatures:", dict(sig))
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--clingo-bin", default="clingo")
    ap.add_argument("--asp-dir", default=str(HERE.parent / "asp"))
    ap.add_argument("--timeout", type=int, default=300)
    sub = ap.add_subparsers(dest="cmd", required=True)

    o = sub.add_parser("one")
    o.add_argument("--model", required=True)
    o.add_argument("--reachability", required=True)
    o.add_argument("--mode", default="NonCausal")
    o.add_argument("--path", required=True)
    o.set_defaults(fn=cmd_one)

    b = sub.add_parser("batch")
    b.add_argument("--adjudication", required=True)
    b.add_argument("--crossval", required=True)
    b.add_argument("--out", default=None)
    b.set_defaults(fn=cmd_batch)

    args = ap.parse_args()
    return args.fn(args)


if __name__ == "__main__":
    raise SystemExit(main())
