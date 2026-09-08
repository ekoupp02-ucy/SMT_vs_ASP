#!/usr/bin/env python3
"""Extract one missing reachability file from a target list.

This is intended for repair passes over a target list like:

    causal benchmarks/places_to_stop/.../randomPN_11.lp
    nonCausal benchmarks/places_to_stop/.../randomPN_42.lp

One Slurm array task handles one line from the target file.

By default this uses the normal stepwise reachability generator. Set
REACHABILITY_REPAIR_METHOD=direct_full to force the older full-horizon solver.
"""

from __future__ import annotations

import csv
import os
import sys
from pathlib import Path


PROJECT_ROOT = Path(os.environ.get("PROJECT_ROOT", os.getcwd())).resolve()
sys.path.insert(0, str(PROJECT_ROOT / "ProduceReachabilities"))

import extract_reachability_all_asp_multi as reach  # noqa: E402


def read_targets(path: Path) -> list[tuple[str, str]]:
    targets: list[tuple[str, str]] = []
    with path.open(errors="ignore") as handle:
        for line in handle:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            mode, model = line.split(maxsplit=1)
            targets.append((mode, model))
    return targets


def write_task_csv(path: Path, row: dict[str, str]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields = [
        "task",
        "mode",
        "horizon",
        "model",
        "out_file",
        "status",
        "exists",
        "result_file",
        "encoding_file",
        "reason",
    ]
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerow({field: row.get(field, "") for field in fields})


def main() -> int:
    os.chdir(PROJECT_ROOT)

    targets_file = Path(os.environ.get("TARGETS_FILE", "results/h13_missing_exact/h13_missing_targets.txt"))
    horizon = int(os.environ.get("HORIZON", "13"))
    out_dir = Path(os.environ.get("OUT_DIR", f"results/h{horizon}_missing_direct"))
    task_id = int(os.environ.get("SLURM_ARRAY_TASK_ID", os.environ.get("TASK_ID", "0")))

    targets = read_targets(targets_file)
    if task_id < 0 or task_id >= len(targets):
        raise IndexError(f"task {task_id} outside target list length {len(targets)}")

    mode, model_path = targets[task_id]
    model_path = model_path.strip()
    out_file = reach.reachability_filename(model_path, mode, horizon)
    task_csv = out_dir / f"task_{task_id}.csv"

    print(f"[task] {task_id}/{len(targets)} mode={mode} horizon={horizon}")
    print(f"[task] model={model_path}")
    print(f"[task] out={out_file}")

    if Path(out_file).exists():
        write_task_csv(task_csv, {
            "task": str(task_id),
            "mode": mode,
            "horizon": str(horizon),
            "model": model_path,
            "out_file": out_file,
            "status": "exists",
            "exists": "True",
            "reason": "reachability file already exists",
        })
        print("[task] already exists")
        return 0

    method = os.environ.get("REACHABILITY_REPAIR_METHOD", "stepwise").strip().lower()
    print(f"[task] method={method}")

    if method in {"stepwise", "sampler", "walk"}:
        status, generated_out, result_file, encoding_file, reason = reach.get_random_reachability_state(
            model_path,
            horizon,
            mode,
            horizon=horizon,
        )
        write_task_csv(task_csv, {
            "task": str(task_id),
            "mode": mode,
            "horizon": str(horizon),
            "model": model_path,
            "out_file": generated_out or out_file,
            "status": status,
            "exists": str(Path(out_file).exists()),
            "result_file": result_file or "",
            "encoding_file": encoding_file or reach.resolve_encoding_file(mode),
            "reason": reason,
        })
        print(f"[task] {status}: {reason}")
        return 0

    if method not in {"direct", "direct_full", "full"}:
        raise ValueError(
            "REACHABILITY_REPAIR_METHOD must be one of "
            "stepwise/sampler/walk or direct/direct_full/full"
        )

    encoding_file = reach.resolve_encoding_file(mode)
    clingo_args_raw = os.environ.get("DIRECT_REACHABILITY_CLINGO_ARGS", "")
    if not clingo_args_raw and mode in {"causal", "nonCausal"}:
        clingo_args = ["-c", "avoid_immediate_reverse=0"]
    else:
        import shlex
        clingo_args = shlex.split(clingo_args_raw)

    result_dir = reach.make_temp_dir(f"direct_h{horizon}_{mode}")
    result_file = reach.solve_full_horizon(
        model_path,
        encoding_file,
        horizon,
        result_dir,
        clingo_args=clingo_args,
        policy_name="direct_relaxed_full",
    )

    if not result_file or not Path(result_file).exists():
        write_task_csv(task_csv, {
            "task": str(task_id),
            "mode": mode,
            "horizon": str(horizon),
            "model": model_path,
            "out_file": out_file,
            "status": "grounding_empty",
            "exists": "False",
            "result_file": result_file or "",
            "encoding_file": encoding_file,
            "reason": "direct full-horizon solve returned no witness",
        })
        print("[task] direct full-horizon solve returned no witness")
        return 0

    target_t = horizon + 1
    preds = reach.extract_target_predicates(result_file, target_t)
    reach.write_reachability_file(out_file, preds, horizon, target_t, generation_policy="direct_relaxed_full")

    ok, reason = reach.validate_reachability(
        preds,
        model_path,
        out_file,
        encoding_file,
        clingo_args=clingo_args,
    )
    if not ok:
        try:
            Path(out_file).unlink()
        except OSError:
            pass
        write_task_csv(task_csv, {
            "task": str(task_id),
            "mode": mode,
            "horizon": str(horizon),
            "model": model_path,
            "out_file": out_file,
            "status": "validation_failed",
            "exists": "False",
            "result_file": result_file,
            "encoding_file": encoding_file,
            "reason": reason,
        })
        print(f"[task] validation failed: {reason}")
        return 0

    write_task_csv(task_csv, {
        "task": str(task_id),
        "mode": mode,
        "horizon": str(horizon),
        "model": model_path,
        "out_file": out_file,
        "status": "success",
        "exists": "True",
        "result_file": result_file,
        "encoding_file": encoding_file,
        "reason": "direct full-horizon extraction succeeded",
    })
    print("[task] success")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
