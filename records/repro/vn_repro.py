#!/usr/bin/env python3
"""Reproduce the v1 GAP checks (check.g, q4check.g, exportK.g) with python-flint exact integer kernels.
GAP is not installed on the reproduction machines; NullspaceIntMat (saturated Z-kernel) is computed via
the Hermite normal form transform: for M = A^T, H = U M, the rows of U where H is zero span ker_Z(A).
Also writes K3.txt, K4.txt for splitcheck.py."""
import numpy as np, re
from flint import fmpz_mat

def rows_from(path):
    txt = open(path).read()
    rows = re.findall(r"\[([-0-9,\s]+)\]", txt.split(":=", 1)[1])
    return [[int(x) for x in r.split(",")] for r in rows]

def int_kernel(Arows):
    n = len(Arows)
    Mt = fmpz_mat([[Arows[j][i] for j in range(n)] for i in range(n)])  # A^T
    H, U = Mt.hnf(transform=True)
    Hl = H.tolist(); Ul = U.tolist()
    return [Ul[i] for i in range(n) if not any(Hl[i])]

for M in [2, 3, 4, 5]:
    kr = int_kernel(rows_from(f"mat{M}.g"))
    G = [[sum(a*b for a, b in zip(u, v)) for v in kr] for u in kr]
    bad = sum(1 for r in G for x in r if x % 3 != 0)
    norms = sorted(set(sum(x*x for x in u) % 3 for u in kr))
    print(f"M={M}  rank of integer kernel = {len(kr)}  Gram entries not divisible by 3: {bad}   norms mod 3 of basis: {norms}")
for M in [3, 4]:
    kr = int_kernel(rows_from(f"mat{M}.g"))
    with open(f"K{M}.txt", "w") as f:
        f.write(repr(kr))
kr = int_kernel(rows_from("q4mat2.g"))
G = [[sum(a*b for a, b in zip(u, v)) for v in kr] for u in kr]
bad5 = sum(1 for r in G for x in r if x % 5 != 0)
bad3 = sum(1 for r in G for x in r if x % 3 != 0)
norms = sorted(set(sum(x*x for x in u) % 5 for u in kr))
print(f"q=4 N=2: rank {len(kr)}  Gram entries not divisible by 5: {bad5}  by 3: {bad3}  norms mod 5: {norms}")
