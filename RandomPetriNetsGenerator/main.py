import os
import sys
import re
from pathlib import Path
from shutil import which

from RandomPetriNetsGenerator.modules import _rules
from . import visualise_2, load_config


RESULTS_DIR = os.environ.get("RESULTS_DIR", os.environ.get("RESULTS", "RESULTS_full"))
GENERATOR_ROOT = Path(os.environ.get("GENERATOR_ROOT", "RandomPetriNetsGenerator"))

conda_bin = os.environ.get("CONDA_BIN", "").strip()
if conda_bin:
    os.environ["PATH"] = conda_bin + os.pathsep + os.environ.get("PATH", "")

if os.environ.get("CLINGO_BIN") is None and which("clingo"):
    os.environ["CLINGO_BIN"] = which("clingo")


def generate_instance(params, output_filename, rules, parameter_name):
    _rules.generateRandPN(
        params["places_to_stop"],
        params["graph_degree"],
        params["places_par"],
        params["trans_par"],
        params["arcs_par"],
        params["time_instances"],
        params["token_types"],
        params["extra_tokens"],
        params["max_bond_arcs"],
        output_filename,
        rules
    )



def parse_experiment_name(experiment: str):
    """Return (category, value) from experiment string."""
    tokens = experiment.split("_")
    category = tokens[0]
    value = "default"
    for tok in tokens[1:]:
        if tok.isdigit():
            value = tok
            break
        match = re.search(r"\d+", tok)
        if match:
            value = match.group(0)
            break
    return category, value


def generate_types(n):
    """
    Generate n token types.

    For single-token RPN:
    - a0, a1, a2 are DIFFERENT token types (not instances of same type)
    - Each appears at most once in the global network
    """
    return [f"a{i}" for i in range(n)]


def main(experiment_name, values, rules, parameter_name, parameter_values, include_bonds, instance_count):
    print("PATH:", os.environ.get("PATH"))
    project_root = Path.cwd()

    orig_config = load_config()

    for value in values:
        category = experiment_name

        print(f"\n▶️ Working on: {parameter_name}")

        for rule in rules:
            bond_folder = "bonds" if include_bonds else "no_bonds"
            base_path = GENERATOR_ROOT / RESULTS_DIR / category / value / rule / bond_folder

            for i in parameter_values:
                print(f"\n🔧 Parameter i = {i}")

                directory = project_root / base_path / f"{parameter_name}_{i}"
                print(directory)
                csv_name = f"{parameter_name}_{i}_output.csv"
                output_csv = directory / csv_name

                if output_csv.exists():
                    print(f"⚠️ Skipping parameter {i}; results already exist at {output_csv}")
                    continue

                directory.mkdir(parents=True, exist_ok=True)
                log_file = directory / "log.txt"
                print(f"📁 Directory: {directory}")
                print(f"📄 Log file: {log_file}")

                with open(log_file, "w") as f:
                    original_stdout = sys.stdout

                    for j in range(instance_count):
                        config = orig_config.copy()
                        params = config.copy()
                        params["add_bonds"] = include_bonds
                        params[experiment_name] = value

                        path_stem, path_ext = config["path"].rsplit(".", 1)
                        new_filename = directory / f"{path_stem}_{j}.{path_ext}"
                        sys.stdout = original_stdout
                        print(f"\n[{j + 1}/{instance_count}] Generating: {new_filename}")

                        sys.stdout = f
                        print("Filename:", new_filename)

                        # FIXED: Handle token_types parameter properly
                        if parameter_name == "token_types":
                            params[parameter_name] = generate_types(i)
                        elif parameter_name == "number_of_tokens":
                            # Generate types based on i
                            params["token_types"] = generate_types(i)
                            params["extra_tokens"] = max(0, i // 2)  # Half as extras
                        else:
                            params[parameter_name] = i
                        print(params["add_bonds"])
                        print(params["max_bond_arcs"])

                        if not params["add_bonds"]:
                            #print(params[bonds])
                            #input()
                            params["max_bond_arcs"] = 0

                        print(params["max_bond_arcs"])

                        params_to_use = params.copy()

                        generate_instance(params_to_use, str(new_filename), rule, parameter_name)

                        # HARD PROOF
                        import glob
                        if not new_filename.exists():
                            print("❌ expected LP not found:", new_filename)
                            print("Files in directory:", os.listdir(directory)[:50])
                            print("LPs under directory:", glob.glob(str(directory / "*.lp")))
                        else:
                            print("✅ created:", new_filename)
                        sys.stdout = original_stdout
                        print("===================================")
                        print(params_to_use)

                    sys.stdout = original_stdout
                    print(f"\n=== END LOG for i = {i} ===")

                print(f"✅ Finished i = {i}. Output saved to: {log_file}")
                print(directory)


def main_visualise_all(root=None):
    if root is None:
        root = str(GENERATOR_ROOT / RESULTS_DIR)
    root = os.path.abspath(root)
    print(f"🔎 Visualising all .lp under: {root}")

    for dirpath, dirnames, filenames in os.walk(root):
        lp_files = [f for f in filenames if f.endswith(".lp")]
        if not lp_files:
            continue

        for lp in sorted(lp_files):
            if lp.startswith(".tmp_"):
                continue
            if "ground" in lp or "reachability" in lp:
                continue

            lp_path = os.path.join(dirpath, lp)
            try:
                j = 0
                m = re.search(r"_(\d+)\.lp$", lp)
                if m:
                    j = int(m.group(1))

                visualise_2.visualize_petri_net(lp_path, dirpath, j)
                print(f"✅ {lp_path}")
            except Exception as e:
                print(f"⚠️ Failed on {lp_path}: {e}")

if __name__ == "__main__":
    EXPERIMENTS = "places_to_stop"
    VALUES = ["10","20","30","40","50","60","70","80","90","100"]# 10, 20, ..., 150 places

    RULES = [
        "r1_r2_r3",
        "r1_r2_r3_r4_r5",
        "r1_r2_r3_r4_r5_r6",
        "r1_r2_r3_r4_r5_r6_r7_r8_r9",
    ]

    # FIXED: Use token_types parameter with proper generation
    PARAM = "token_types"  # Changed from "number_of_tokens"
    PARAMETER_RANGE = list(range(10,25,5))  # [10, 20, 30, 40] types

    NO_INSTANCES = 50
    # Run with bonds
    main(EXPERIMENTS, VALUES, RULES, PARAM, PARAMETER_RANGE, True, NO_INSTANCES)

    # Run without bonds
    main(EXPERIMENTS, VALUES, RULES, PARAM, PARAMETER_RANGE, False, NO_INSTANCES)


   # main_visualise_all()
