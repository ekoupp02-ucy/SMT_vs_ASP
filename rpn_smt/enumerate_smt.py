#!/usr/bin/env python3
"""All-SAT enumerator for the RPN SMT encoding.
Enumerates the SET of reachable state-trajectories the SMT admits,
projected onto holds/holdsbonds variables (default) across all steps.

Usage: python3 enumerate_smt.py file.smt2 [--proj REGEX] [--max N]
Default projection regex: ^(h|hb)_   (state atoms at every step)
Prints one line per distinct projection: the sorted set of TRUE atoms.
"""
import sys, re, z3

def main():
    path = sys.argv[1]
    proj_re = re.compile(r'^(h|hb)_')
    maxn = 100000
    if '--proj' in sys.argv:
        proj_re = re.compile(sys.argv[sys.argv.index('--proj')+1])
    if '--max' in sys.argv:
        maxn = int(sys.argv[sys.argv.index('--max')+1])

    fml = z3.parse_smt2_file(path)
    s = z3.Solver()
    s.add(fml)

    # collect projection vars: all Bool consts in the formula matching proj_re
    seen = {}
    def walk(e):
        if e.num_args() == 0 and e.decl().kind() == z3.Z3_OP_UNINTERPRETED:
            n = e.decl().name()
            if e.sort().kind() == z3.Z3_BOOL_SORT and proj_re.match(n):
                seen[n] = e
        for c in e.children():
            walk(c)
    for a in s.assertions():
        walk(a)
    pvars = [seen[n] for n in sorted(seen)]

    models = []
    count = 0
    while count < maxn:
        if s.check() != z3.sat:
            break
        m = s.model()
        proj = {}
        for v in pvars:
            val = m.eval(v, model_completion=True)
            proj[v.decl().name()] = z3.is_true(val)
        true_atoms = tuple(sorted(n for n,b in proj.items() if b))
        models.append(true_atoms)
        # block this exact projection
        block = z3.Or([ (v if not proj[v.decl().name()] else z3.Not(v)) for v in pvars ])
        s.add(block)
        count += 1
    # dedup (projections are already distinct by construction) and print
    uniq = sorted(set(models))
    print(f"# distinct reachable projections: {len(uniq)}  (proj vars: {len(pvars)})")
    for t in uniq:
        print(" ".join(t) if t else "<empty>")

if __name__ == "__main__":
    main()