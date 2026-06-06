"""
Scaling experiment: run SMT vs ASP on Philosophers of increasing size.

Same query (Eat_1 = 1) and same horizon (k=10) for all sizes.
Times out after 60 seconds per encoder per instance.
"""
import time
import signal
from src.io.pnml_parser import parse_pnml
from scripts.run_example import check_reachability as smt_check
from scripts.run_asp_inprocess import run_asp_inprocess



# Philosophers sizes to test (number of philosophers = number of places)
#SIZES = [5, 10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 10000]
#K = 10
#TARGET_PLACE = "Eat_1"
#TARGET_COUNT = 1
#TIMEOUT = 60  # seconds

#Kanban sizes to test
#IZES = [20, 500, 5000]
#K = 10
#TARGET_PLACE = "Pout4"
#TARGET_COUNT = 1
#TIMEOUT = 60

# Swimming Pool sizes to test
#SIZES = [1, 2, 4, 6, 8, 10]
#K = 30  # need more steps — the workflow is longer
#TARGET_PLACE = "Out"
#TARGET_COUNT = 1
#TIMEOUT = 60

#FMS sizes to test
#SIZES = [2, 10, 100, 1000, 5000]
#K = 20
#TARGET_PLACE = "P1d"
#TARGET_COUNT = 1
#TIMEOUT = 60

# SharedMemory sizes to test
SIZES = [5, 10, 20, 50, 100, 200]
K = 10
TARGET_PLACE = "OwnMemAcc_1"
TARGET_COUNT = 1
TIMEOUT = 60

class TimeoutException(Exception):
    pass


def _timeout_handler(signum, frame):
    raise TimeoutException()


def run_with_timeout(fn, timeout):
    """Run fn() with a wall-clock timeout. Returns (result, elapsed) or
    ('TIMEOUT', timeout) on expiry."""
    signal.signal(signal.SIGALRM, _timeout_handler)
    signal.alarm(timeout)
    start = time.perf_counter()
    try:
        result = fn()
        elapsed = time.perf_counter() - start
        signal.alarm(0)
        return result, elapsed
    except TimeoutException:
        return "TIMEOUT", float(timeout)
    except Exception as e:
        signal.alarm(0)
        return f"ERROR: {type(e).__name__}", time.perf_counter() - start


def main():
    print(f"{'Size':<8} {'P':<6} {'T':<6} {'Arcs':<6} "
          f"{'SMT result':<10} {'SMT time':<12} "
          f"{'ASP result':<10} {'ASP time':<12} {'Ratio'}")
    print("-" * 100)

    for n in SIZES:
        #   path = f"benchmarks/mcc/PT/Philosophers-{n}.pnml"
        #   path = f"benchmarks/mcc/Kanban/PT/Kanban-{n}.pnml"
        #   path = f"benchmarks/mcc/SwimmingPool/PT/SwimmingPool-{n}.pnml"
        #   path = f"benchmarks/mcc/FMS/PT/FMS-{n}.pnml"
        path = f"benchmarks/mcc/SharedMemory/PT/shared_memory-pt-{n}.pnml"
        try:
            net = parse_pnml(path)
        except Exception as e:
            print(f"{n:<8} [parse error: {e}]")
            continue

        target = {TARGET_PLACE: TARGET_COUNT}

        smt_result, smt_t = run_with_timeout(
            lambda: smt_check(net, target, K)[0], TIMEOUT
        )
        asp_result, asp_t = run_with_timeout(
            lambda: run_asp_inprocess(net, target, K)[0], TIMEOUT
        )

        if isinstance(smt_t, float) and isinstance(asp_t, float) \
                and asp_t > 0 and smt_result != "TIMEOUT" \
                and asp_result != "TIMEOUT":
            ratio = f"{smt_t / asp_t:.2f}x"
        else:
            ratio = "-"

        print(f"{n:<8} "
              f"{len(net.places):<6} "
              f"{len(net.transitions):<6} "
              f"{len(net.input_arcs) + len(net.output_arcs):<6} "
              f"{str(smt_result):<10} {smt_t*1000:>8.1f} ms  "
              f"{str(asp_result):<10} {asp_t*1000:>8.1f} ms  "
              f"{ratio}")


if __name__ == "__main__":
    main()