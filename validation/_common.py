#!/usr/bin/env python3
"""Shared helpers for the validation campaigns.

Instance layout assumed (mirrors benchmarks/ and the OUTPUT_compare_* runs):

    benchmarks/places_to_stop/{places}/{rules}/{bondtype}/token_types_{tt}/randomPN_{i}.lp
    benchmarks/places_to_stop/{places}/{rules}/{bondtype}/token_types_{tt}/reachability_{tag}_h{H}_randomPN_{i}.lp

where tag in {forward, causal, nonCausal}.
"""
from __future__ import annotations

import os
import random
import re
import subprocess
import sys
from dataclasses import dataclass, asdict
from pathlib import Path

PROJECT_ROOT = Path(os.environ.get("PROJECT_ROOT", Path(__file__).resolve().parents[1])).resolve()
sys.path.insert(0, str(PROJECT_ROOT))
sys.path.insert(0, str(PROJECT_ROOT / "running_experiments"))

MODE_TO_ASP_TAG = {"Forward": "forward", "Causal": "causal", "NonCausal": "nonCausal"}
MODE_TO_SMT = {"Forward": "forward", "Causal": "causal", "NonCausal": "noncausal"}
MODES = ["Forward", "Causal", "NonCausal"]


@dataclass(frozen=True)
class Instance:
    model: Path
    reachability: Path
    mode: str
    horizon: int
    places: int
    rules: str
    bondtype: str
    token_types: int
    name: str

    def row(self) -> dict:
        d = asdict(self)
        d["model"] = str(self.model)
        d["reachability"] = str(self.reachability)
        return d


def derive_reachability(model: Path, mode: str, horizon: int | None) -> Path:
    tag = MODE_TO_ASP_TAG[mode]
    name = f"reachability_{tag}_{model.name}" if horizon is None else f"reachability_{tag}_h{horizon}_{model.name}"
    if horizon == 10:
        # The original h10 campaign predates horizon-qualified reachability names.
        # Prefer the file that actually exists so validation works on both layouts.
        legacy = model.with_name(f"reachability_{tag}_{model.name}")
        qualified = model.with_name(name)
        if legacy.exists():
            return legacy
        if qualified.exists():
            return qualified
        return legacy
    return model.with_name(name)


_PATH_RE = re.compile(
    r"places_to_stop/(?P<places>\d+)/(?P<rules>r[\w_]+)/(?P<bondtype>bonds|no_bonds)/token_types_(?P<tt>\d+)/?$"
)


def enumerate_instances(
    benchmarks_root: Path,
    mode: str,
    horizon: int,
    require_reachability: bool = True,
) -> list[Instance]:
    """Walk the benchmarks tree and return every instance that has a target file."""
    out: list[Instance] = []
    for model in sorted(benchmarks_root.rglob("randomPN_*.lp")):
        m = _PATH_RE.search(str(model.parent).replace(os.sep, "/"))
        if not m:
            continue
        reach = derive_reachability(model, mode, horizon)
        if require_reachability and not reach.exists():
            continue
        out.append(
            Instance(
                model=model,
                reachability=reach,
                mode=mode,
                horizon=horizon,
                places=int(m.group("places")),
                rules=m.group("rules"),
                bondtype=m.group("bondtype"),
                token_types=int(m.group("tt")),
                name=model.name,
            )
        )
    return out


def stratify(instances: list[Instance], per_cell: int, seed: int = 20260810) -> list[Instance]:
    """Sample up to `per_cell` instances from each (places, rules, bondtype, token_types) cell."""
    if per_cell <= 0:
        return instances
    rng = random.Random(seed)
    cells: dict[tuple, list[Instance]] = {}
    for inst in instances:
        cells.setdefault((inst.places, inst.rules, inst.bondtype, inst.token_types), []).append(inst)
    picked: list[Instance] = []
    for key in sorted(cells):
        pool = sorted(cells[key], key=lambda i: i.name)
        rng.shuffle(pool)
        picked.extend(pool[:per_cell])
    return picked


def shard(items: list, task_id: int, num_tasks: int) -> list:
    """Deterministic round-robin shard, so a resubmitted array task redoes the same work."""
    if num_tasks <= 1:
        return items
    return [x for i, x in enumerate(items) if i % num_tasks == task_id]


def slurm_shard_ids() -> tuple[int, int]:
    task = int(os.environ.get("SLURM_ARRAY_TASK_ID", "0"))
    count = int(os.environ.get("SLURM_ARRAY_TASK_COUNT", "0")) or (
        int(os.environ.get("SLURM_ARRAY_TASK_MAX", "0")) + 1
    )
    return task, max(count, 1)


def run_command(cmd: list[str], timeout: int, env: dict | None = None):
    """Return (returncode, stdout, stderr, wall_seconds). returncode -9 marks a timeout."""
    import time

    start = time.perf_counter()
    try:
        proc = subprocess.run(
            cmd,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=timeout,
            env=env,
        )
        return proc.returncode, proc.stdout, proc.stderr, time.perf_counter() - start
    except subprocess.TimeoutExpired as exc:
        return -9, exc.stdout or "", exc.stderr or "", time.perf_counter() - start
    except FileNotFoundError as exc:
        return -127, "", str(exc), time.perf_counter() - start


def which_or_die(binary: str, override: str | None = None) -> str:
    from shutil import which

    path = override or os.environ.get(binary.upper() + "_BIN") or which(binary)
    if not path:
        raise SystemExit(f"required binary not found: {binary} (set {binary.upper()}_BIN)")
    return path


def append_csv(path: Path, rows: list[dict], fieldnames: list[str] | None = None) -> None:
    """Append rows, writing a header only when creating the file."""
    import csv

    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames = fieldnames or sorted({k for r in rows for k in r})
    exists = path.exists()
    with path.open("a", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=fieldnames, extrasaction="ignore")
        if not exists:
            writer.writeheader()
        writer.writerows(rows)


def load_done_keys(path: Path, key_fields: list[str]) -> set[tuple]:
    """Read an existing shard CSV so a restarted task skips finished work."""
    import csv

    if not path.exists():
        return set()
    done = set()
    with path.open(newline="", encoding="utf-8") as fh:
        for row in csv.DictReader(fh):
            try:
                done.add(tuple(row[f] for f in key_fields))
            except KeyError:
                continue
    return done
