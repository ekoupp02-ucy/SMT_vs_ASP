#!/usr/bin/env python3
"""Full unsat core for a legal path the SMT encoding rejects.

smt_lastp_core names only the lastP assertions.  On randomPN_8 that core is two
atoms - a17 staying at p19 under t15 at ts 6, a20 moving to p14 under t2 at ts 7 -
which is not enough to see the conflict, because the constraints that force those
two to share a place live in other blocks.

This names every assertion (encoder --name-all), pins the path, and prints the
whole core grouped by block, with each assertion's text.  The core is the set z3
could not satisfy together; reading it says which rules actually collide, instead
of inferring it from which block, when removed, happens to unblock the path.

The name -> text mapping is recovered by regenerating the same formula rather than
stored, which is safe because generation is deterministic.

Usage
-----
  python validation/smt_full_core.py MODEL --path "0:fires(t10);..." [--max-show 40]
"""
from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
import time
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent

DECL = re.compile(r"\(declare-const ((?:fires|reversesOC)_t\d+_(\d+)) Bool\)")
STEP = re.compile(r"^(\d+):(fires|reversesOC)\((t\d+)\)$")
NAMED = re.compile(r":named (a\d+__[A-Za-z0-9_]+)\)\)\s*$")
CORE = re.compile(r"a\d+__[A-Za-z0-9_]+")


def parse_path(path: str):
    want = {}
    for chunk in path.split(";"):
        chunk = chunk.strip()
        if not chunk:
            continue
        m = STEP.match(chunk)
        if not m:
            raise ValueError(f"cannot parse step {chunk!r}")
        want[int(m.group(1))] = f"{m.group(2)}_{m.group(3)}_{m.group(1)}"
    return want


def reach_for(model: Path, mode: str, horizon: int | None):
    tag = {"forward": "forward", "causal": "causal", "noncausal": "nonCausal"}[mode]
    cands = [model.with_name(f"reachability_{tag}_{model.name}")]
    if horizon:
        cands.insert(0, model.with_name(f"reachability_{tag}_h{horizon}_{model.name}"))
    for c in cands:
        if c.exists():
            return c
    return None


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("model")
    ap.add_argument("--path", required=True)
    ap.add_argument("--mode", default="noncausal",
                    choices=["forward", "causal", "noncausal"])
    ap.add_argument("--horizon", type=int, default=10)
    ap.add_argument("--encoder",
                    default=str(ROOT / "rpn_smt" / "PetriSMT_understanding.py"))
    ap.add_argument("--z3-bin", default=shutil.which("z3") or "z3")
    ap.add_argument("--timeout", type=int, default=1800)
    ap.add_argument("--loose", action="store_true")
    ap.add_argument("--max-show", type=int, default=60)
    ap.add_argument("--out", default=None)
    args = ap.parse_args()

    model = Path(args.model)
    reach = reach_for(model, args.mode, args.horizon)
    if reach is None:
        print("no reachability target found", file=sys.stderr)
        return 2

    work = Path(tempfile.mkdtemp(prefix="fullcore_"))
    named = work / "named.smt2"
    with named.open("wb") as fh:
        p = subprocess.run([sys.executable, args.encoder, str(model), str(reach),
                            "-s", args.mode, "--name-all"],
                           stdout=fh, stderr=subprocess.PIPE)
    if p.returncode != 0:
        print((p.stderr or b"").decode()[-400:], file=sys.stderr)
        return 2

    text = named.read_text(errors="ignore")
    if ":named a1__" not in text:
        print("no named assertions - is --name-all wired into the encoder?",
              file=sys.stderr)
        return 2

    # name -> assertion text
    table = {}
    for line in text.splitlines():
        m = NAMED.search(line.strip())
        if m:
            table[m.group(1)] = line.strip()

    want = parse_path(args.path)
    by_ts = defaultdict(list)
    for nm, ts in DECL.findall(text):
        by_ts[int(ts)].append(nm)
    pins = []
    for ts, names in sorted(by_ts.items()):
        target = want.get(ts)
        if target is None:
            if not args.loose:
                pins += [f"(assert (not {n}))" for n in names]
            continue
        if target not in names:
            raise SystemExit(f"{target} not declared (horizon too short?)")
        pins.append(f"(assert {target})")
        pins += [f"(assert (not {n}))" for n in names if n != target]

    i = text.rfind("(check-sat)")
    pinned = work / "pinned.smt2"
    pinned.write_text(text[:i] + "\n" + "\n".join(pins) + "\n\n" + text[i:])

    t0 = time.perf_counter()
    q = subprocess.run([args.z3_bin, str(pinned)], timeout=args.timeout,
                       capture_output=True, text=True)
    secs = time.perf_counter() - t0
    out = q.stdout or ""
    status = out.strip().split("\n", 1)[0].strip()
    print(f"{model.name}  status={status}  ({secs:.1f}s)")
    print(f"named assertions in formula: {len(table)}\n")
    if status != "unsat":
        print("not unsat - nothing to blame")
        shutil.rmtree(work, ignore_errors=True)
        return 0

    core = [n for n in dict.fromkeys(CORE.findall(out)) if n in table]
    if not core:
        print("empty core.  z3 returns one only when the conflict involves named\n"
              "assertions; an empty core means the pins alone are contradictory.")
        shutil.rmtree(work, ignore_errors=True)
        return 0

    groups = defaultdict(list)
    for n in core:
        groups[n.split("__", 1)[1]].append(n)

    print(f"CORE: {len(core)} assertions across {len(groups)} blocks")
    print("  " + str(dict(Counter(n.split('__', 1)[1] for n in core))) + "\n")
    shown = 0
    for section in sorted(groups, key=lambda s: -len(groups[s])):
        print(f"--- {section}  ({len(groups[section])}) ---")
        for n in groups[section]:
            if shown >= args.max_show:
                print(f"    ... {len(core) - shown} more (raise --max-show)")
                break
            body = table[n]
            print(f"    {body[:220]}")
            shown += 1
        if shown >= args.max_show:
            break

    if args.out:
        o = Path(args.out)
        o.parent.mkdir(parents=True, exist_ok=True)
        o.write_text("\n".join(table[n] for n in core) + "\n")
        print(f"\nfull core -> {o}")

    shutil.rmtree(work, ignore_errors=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
