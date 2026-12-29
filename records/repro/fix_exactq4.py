#!/usr/bin/env python3
"""Corrected exactq4.py check (b): the shipped line 19 hard-codes 65*I, so its N=2 run tested |S4|+65I
instead of |S4|+17I.  This script runs the stated check (b) with -lam2 and the (a) bound."""
import numpy as np, re, sys, time
N = int(sys.argv[1])
txt = open(f"q4mat{N}.g").read()
rows = re.findall(r"\[([-0-9,\s]+)\]", txt.split(":=",1)[1])
lam2 = -(4**N + 1); lam1 = 4**(N-1) - 1; D = lam1 - lam2
M = np.array([[int(x) for x in r.split(",")] for r in rows], dtype=np.int64)
n = len(M); S = M + lam2 * np.eye(n, dtype=np.int64)
T = (lam1 * np.eye(n, dtype=np.int64) - S).astype(np.float64)
t0 = time.time(); T2 = T @ T; ok_a = np.array_equal(T2, D * T)
print(f"(a) T^2 == {D} T exactly: {ok_a}   max|T2| = {np.abs(T2).max():.0f}  ({time.time()-t0:.1f}s)")
E = np.abs(S); P = 1000003
A = (E + (-lam2) * np.eye(n, dtype=np.int64)) % P
r = 0
for c in range(n):
    nz = np.nonzero(A[r:, c])[0]
    if len(nz) == 0: continue
    i = r + nz[0]
    if i != r: A[[r, i]] = A[[i, r]]
    A[r] = (A[r] * pow(int(A[r, c]), P - 2, P)) % P
    col = A[:, c].copy(); col[r] = 0; nzr = np.nonzero(col)[0]
    if len(nzr): A[nzr] = (A[nzr] - (col[nzr, None] * A[r][None, :]) % P) % P
    r += 1
print(f"(b) rank of |S4| + {-lam2} I mod {P}: {r} of {n}  -> nonsingular over Q: {r == n}  ({time.time()-t0:.1f}s)")
