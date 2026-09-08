#!/usr/bin/env python3
import argparse
import csv
from pathlib import Path


MEM_FACTORS_GIB = {
    "K": 1 / (1024 * 1024),
    "M": 1 / 1024,
    "G": 1,
    "T": 1024,
}


def parse_memory_gib(value, alloc_cpus=1):
    raw = (value or "").strip()
    if not raw:
        return None

    scope = ""
    if raw[-1:] in {"c", "n"}:
        scope = raw[-1]
        raw = raw[:-1]

    unit = raw[-1:].upper()
    if unit in MEM_FACTORS_GIB:
        number = raw[:-1]
    else:
        unit = "K"
        number = raw

    try:
        gib = float(number) * MEM_FACTORS_GIB[unit]
    except ValueError:
        return None

    if scope == "c":
        gib *= max(int(alloc_cpus or 1), 1)

    return gib


def write_rows(path, rows, fieldnames):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("input", help="Pipe-delimited sacct export")
    parser.add_argument("--out-dir", default="results/resource_audit")
    parser.add_argument("--near", type=float, default=0.90, help="Near-limit threshold")
    parser.add_argument("--low-eff", type=float, default=0.20, help="Low memory efficiency threshold")
    args = parser.parse_args()

    input_path = Path(args.input)
    out_dir = Path(args.out_dir)

    with input_path.open(newline="", errors="ignore") as handle:
        rows = list(csv.DictReader(handle, delimiter="|"))

    enriched = []
    bad_states = []

    for row in rows:
        alloc_cpus = row.get("AllocCPUS") or row.get("ReqCPUS") or "1"
        req_gib = parse_memory_gib(row.get("ReqMem"), alloc_cpus)
        rss_gib = parse_memory_gib(row.get("MaxRSS"), alloc_cpus)

        state = (row.get("State") or "").upper()
        if any(s in state for s in ["OUT_OF_MEMORY", "FAILED", "TIMEOUT", "CANCELLED"]):
            bad_states.append(row)

        if req_gib is None or rss_gib is None:
            continue

        ratio = rss_gib / req_gib if req_gib else 0
        item = dict(row)
        item["ReqMemGiB"] = f"{req_gib:.3f}"
        item["MaxRSSGiB"] = f"{rss_gib:.3f}"
        item["MemEfficiency"] = f"{ratio:.4f}"
        enriched.append(item)

    fieldnames = list(rows[0].keys()) + ["ReqMemGiB", "MaxRSSGiB", "MemEfficiency"] if rows else []

    over = [r for r in enriched if float(r["MaxRSSGiB"]) > float(r["ReqMemGiB"])]
    near = [r for r in enriched if float(r["MemEfficiency"]) >= args.near]
    low = [r for r in enriched if float(r["MemEfficiency"]) <= args.low_eff]

    over.sort(key=lambda r: float(r["MaxRSSGiB"]) - float(r["ReqMemGiB"]), reverse=True)
    near.sort(key=lambda r: float(r["MemEfficiency"]), reverse=True)
    low.sort(key=lambda r: float(r["MemEfficiency"]))

    write_rows(out_dir / "mem_over_request.csv", over, fieldnames)
    write_rows(out_dir / "mem_near_request.csv", near, fieldnames)
    write_rows(out_dir / "mem_low_efficiency.csv", low, fieldnames)
    if rows:
        write_rows(out_dir / "slurm_bad_states.csv", bad_states, rows[0].keys())

    print(f"rows with parsed ReqMem+MaxRSS: {len(enriched)}")
    print(f"MaxRSS > ReqMem:             {len(over)}")
    print(f"MaxRSS >= {args.near:.0%} ReqMem:       {len(near)}")
    print(f"MaxRSS <= {args.low_eff:.0%} ReqMem:       {len(low)}")
    print(f"bad Slurm states:            {len(bad_states)}")
    print()
    print("Top memory overruns:")
    for r in over[:20]:
        print(
            f"{r.get('JobID',''):<18} {r.get('JobName',''):<25} "
            f"req={r['ReqMemGiB']}GiB rss={r['MaxRSSGiB']}GiB "
            f"eff={float(r['MemEfficiency'])*100:.1f}% state={r.get('State','')}"
        )


if __name__ == "__main__":
    main()
