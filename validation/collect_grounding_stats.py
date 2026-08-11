#!/usr/bin/env python3
"""Collect ASP grounding statistics and fold them into the existing result CSVs.

Why this matters for the paper: the h10 decomposition shows ASP spends 96-100% of
its time grounding and ~0.04s solving, in every mode.  That is the mechanism behind
the ASP advantage -- the encoding pushes the combinatorial work into the grounder and
leaves clasp a near-trivial search -- and it also names the failure mode, since a
grounding-bound solver breaks on size, not on search.  To say that quantitatively the
paper needs ground program size, not just grounding time.

This runs clingo in GROUNDING-ONLY mode (`--solve-limit=0`), so no search is performed.
It is still the dominant cost of the original runs, so budget accordingly.

Two phases:

  collect   ground every instance, write per-shard CSVs
  merge     append GroundTime(s), GroundRules, GroundAtoms, GroundBytes as new
            columns into each *_performance_detailed.csv under an OUTPUT root
            (originals backed up to *.csv.bak on first write)

Usage
-----
  # phase 1, one SLURM array task
  python validation/collect_grounding_stats.py collect \
      --benchmarks benchmarks --mode Causal --horizon 10 --out results/grounding

  # phase 2, once, after all shards are done
  python validation/collect_grounding_stats.py merge \
      --out results/grounding --output-root OUTPUT_compare_h10 --horizon 10
"""
from __future__ import annotations

import argparse
import csv
import re
import shutil
import sys
from pathlib import Path

from _common import (  # noqa: E402
    MODES,
    MODE_TO_ASP_TAG,
    PROJECT_ROOT,
    Instance,
    append_csv,
    enumerate_instances,
    load_done_keys,
    run_command,
    shard,
    slurm_shard_ids,
    stratify,
    which_or_die,
)

NEW_COLUMNS = ["GroundTime(s)", "GroundRules", "GroundAtoms", "GroundBytes"]

FIELDS = [
    "mode", "horizon", "places", "rules", "bondtype", "token_types", "name",
    "GroundTime(s)", "GroundRules", "GroundAtoms", "GroundBytes", "ground_status", "note",
]

KEY = ["mode", "horizon", "places", "rules", "bondtype", "token_types", "name"]

# clingo --stats prints these after grounding
RULES_RE = re.compile(r"^\s*Rules\s*:\s*(\d+)", re.M)
ATOMS_RE = re.compile(r"^\s*Atoms\s*:\s*(\d+)", re.M)

MODE_TO_ENCODING = {
    "Forward": "forwardCycles.lp",
    "Causal": "causalCycles.lp",
    "NonCausal": "nonCausalCycles.lp",
}


def asp_files(inst: Instance, asp_dir: Path) -> list[str]:
    return [
        str(inst.model),
        str(inst.reachability),
        str(asp_dir / "general_rules.lp"),
        str(asp_dir / MODE_TO_ENCODING[inst.mode]),
    ]


def asp_extra_args(mode: str, strict_reverse: bool) -> list[str]:
    if mode in ("Causal", "NonCausal") and not strict_reverse:
        return ["-c", "avoid_immediate_reverse=0"]
    return []


def ground_one(inst: Instance, clingo_bin: str, asp_dir: Path, timeout: int,
               strict_reverse: bool, keep_ground: Path | None) -> dict:
    """Ground without solving; return timing plus ground program size."""
    cmd = [clingo_bin, *asp_files(inst, asp_dir), *asp_extra_args(inst.mode, strict_reverse),
           "--stats", "--solve-limit=0", "--quiet=2"]
    rc, out, err, secs = run_command(cmd, timeout)
    combined = (out or "") + (err or "")

    if rc == -9:
        return {"GroundTime(s)": round(secs, 4), "GroundRules": "", "GroundAtoms": "",
                "GroundBytes": "", "ground_status": "TIMEOUT", "note": ""}
    if rc == -127:
        return {"GroundTime(s)": "", "GroundRules": "", "GroundAtoms": "", "GroundBytes": "",
                "ground_status": "MISSING_BINARY", "note": err[:200]}

    rules = RULES_RE.search(combined)
    atoms = ATOMS_RE.search(combined)

    # ground program size in bytes: emit the ground program separately only if asked,
    # since --text output can be very large.
    ground_bytes = ""
    if keep_ground is not None:
        keep_ground.parent.mkdir(parents=True, exist_ok=True)
        text_cmd = [clingo_bin, *asp_files(inst, asp_dir),
                    *asp_extra_args(inst.mode, strict_reverse), "--mode=gringo", "--text"]
        trc, tout, _terr, _ts = run_command(text_cmd, timeout)
        if trc == 0:
            ground_bytes = len(tout.encode("utf-8"))
            if keep_ground:
                keep_ground.write_text(tout, encoding="utf-8")

    status = "OK" if (rules or atoms) else "NO_STATS"
    return {
        "GroundTime(s)": round(secs, 4),
        "GroundRules": int(rules.group(1)) if rules else "",
        "GroundAtoms": int(atoms.group(1)) if atoms else "",
        "GroundBytes": ground_bytes,
        "ground_status": status,
        "note": "" if status == "OK" else combined[-200:].replace("\n", " "),
    }


def phase_collect(args) -> int:
    clingo_bin = which_or_die("clingo", args.clingo_bin)
    asp_dir = Path(args.asp_dir)
    modes = args.mode or MODES
    horizons = args.horizon or [10]

    task_id, num_tasks = slurm_shard_ids()
    if args.task_id is not None:
        task_id = args.task_id
    if args.num_tasks is not None:
        num_tasks = args.num_tasks

    out_dir = Path(args.out)
    shard_csv = out_dir / f"grounding_shard_{task_id:04d}.csv"
    done = load_done_keys(shard_csv, KEY)

    for mode in modes:
        for horizon in horizons:
            pool = enumerate_instances(Path(args.benchmarks), mode, horizon)
            if args.per_cell:
                pool = stratify(pool, args.per_cell)
            mine = shard(pool, task_id, num_tasks)
            todo = [i for i in mine
                    if (mode, str(horizon), str(i.places), i.rules, i.bondtype,
                        str(i.token_types), i.name) not in done]
            print(f"[ground] {mode} h{horizon}: {len(todo)}/{len(mine)} remaining on task {task_id}",
                  flush=True)

            batch = []
            for n, inst in enumerate(todo, 1):
                stats = ground_one(inst, clingo_bin, asp_dir, args.timeout,
                                   args.strict_asp_reverse,
                                   None if not args.keep_ground else
                                   Path(args.keep_ground) / f"{mode}_h{horizon}_{inst.name}.gr")
                row = {"mode": mode, "horizon": horizon, "places": inst.places,
                       "rules": inst.rules, "bondtype": inst.bondtype,
                       "token_types": inst.token_types, "name": inst.name}
                row.update(stats)
                batch.append(row)
                if len(batch) >= 50:
                    append_csv(shard_csv, batch, FIELDS)
                    batch = []
                if n % 200 == 0:
                    print(f"[ground]   {n}/{len(todo)}", flush=True)
            append_csv(shard_csv, batch, FIELDS)

    print(f"[ground] wrote {shard_csv}")
    return 0


CSV_PATH_RE = re.compile(
    r"/(?P<mode>Forward|Causal|NonCausal)/(?P<places>\d+)/(?P<rules>r[\w_]+)/"
    r"(?P<bondtype>bonds|no_bonds)/token_types_(?P<tt>\d+)_"
)


def phase_merge(args) -> int:
    out_dir = Path(args.out)
    index: dict[tuple, dict] = {}
    for shard_csv in sorted(out_dir.glob("grounding_shard_*.csv")):
        with shard_csv.open(newline="", encoding="utf-8") as fh:
            for row in csv.DictReader(fh):
                index[tuple(row[k] for k in KEY)] = row
    if not index:
        raise SystemExit(f"no grounding shards under {out_dir}")
    print(f"[merge] {len(index)} grounding records loaded")

    root = Path(args.output_root)
    targets = sorted(root.rglob("*_performance_detailed.csv"))
    targets = [t for t in targets if "/ASP/" in str(t).replace("\\", "/")]
    print(f"[merge] {len(targets)} ASP result CSVs under {root}")

    matched = missing = 0
    for target in targets:
        meta = CSV_PATH_RE.search("/" + str(target).replace("\\", "/"))
        if not meta:
            print(f"[merge] skip (path not parsed): {target}")
            continue

        with target.open(newline="", encoding="utf-8") as fh:
            reader = csv.DictReader(fh)
            rows = list(reader)
            header = reader.fieldnames or []
        if not rows:
            continue

        horizon = str(args.horizon if args.horizon else rows[0].get("Horizon", ""))
        for row in rows:
            key = (
                meta.group("mode"), horizon, meta.group("places"), meta.group("rules"),
                meta.group("bondtype"), meta.group("tt"), row.get("Filename", ""),
            )
            found = index.get(key)
            if found:
                matched += 1
                for col in NEW_COLUMNS:
                    row[col] = found.get(col, "")
                row["GroundStatus"] = found.get("ground_status", "")
            else:
                missing += 1
                for col in NEW_COLUMNS:
                    row.setdefault(col, "")
                row.setdefault("GroundStatus", "NOT_COLLECTED")

        new_header = header + [c for c in NEW_COLUMNS + ["GroundStatus"] if c not in header]
        if not args.dry_run:
            backup = target.with_suffix(target.suffix + ".bak")
            if not backup.exists():
                shutil.copy2(target, backup)
            tmp = target.with_suffix(target.suffix + ".tmp")
            with tmp.open("w", newline="", encoding="utf-8") as fh:
                writer = csv.DictWriter(fh, fieldnames=new_header, extrasaction="ignore")
                writer.writeheader()
                writer.writerows(rows)
            tmp.replace(target)

    verb = "would update" if args.dry_run else "updated"
    print(f"[merge] {verb} {len(targets)} CSVs: {matched} rows matched, {missing} rows without stats")
    if missing:
        print("[merge] rows without stats keep GroundStatus=NOT_COLLECTED; rerun collect for those cells")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="phase", required=True)

    c = sub.add_parser("collect", help="ground instances and write shard CSVs")
    c.add_argument("--benchmarks", default=str(PROJECT_ROOT / "benchmarks"))
    c.add_argument("--asp-dir", default=str(PROJECT_ROOT / "asp"))
    c.add_argument("--mode", choices=MODES, action="append")
    c.add_argument("--horizon", type=int, action="append")
    c.add_argument("--per-cell", type=int, default=0, help="0 = every instance (full pass)")
    c.add_argument("--timeout", type=int, default=2000)
    c.add_argument("--strict-asp-reverse", action="store_true")
    c.add_argument("--keep-ground", default=None,
                   help="also emit the ground program to this dir to measure GroundBytes (slow, large)")
    c.add_argument("--clingo-bin", default=None)
    c.add_argument("--out", default=str(PROJECT_ROOT / "results" / "grounding"))
    c.add_argument("--task-id", type=int, default=None)
    c.add_argument("--num-tasks", type=int, default=None)

    m = sub.add_parser("merge", help="append grounding columns into existing result CSVs")
    m.add_argument("--out", default=str(PROJECT_ROOT / "results" / "grounding"))
    m.add_argument("--output-root", required=True, help="e.g. OUTPUT_compare_h10")
    m.add_argument("--horizon", type=int, default=None,
                   help="horizon of this OUTPUT root; defaults to the CSV's Horizon column")
    m.add_argument("--dry-run", action="store_true")

    args = ap.parse_args()
    return phase_collect(args) if args.phase == "collect" else phase_merge(args)


if __name__ == "__main__":
    raise SystemExit(main())
