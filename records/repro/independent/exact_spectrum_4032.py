#!/usr/bin/env python3
"""Exact spectrum certification for the two 4032-vertex cases, (q,N) = (8,2) and (4,3).

Builds the collinearity graph on O from the projective points as in indep_relhemi.py (imported),
and checks exactly, in integer-preserving float64 BLAS arithmetic (all intermediate integers are
below 2^53):
  (i)  (A - k)(A - l1)(A - l2)(A - l3) = 0  entrywise in int64, where l1,l2,l3 are the three
       non-principal eigenvalues of Theorem 1.7;
  (ii) tr A^j for j = 1,2,3 equals the integer traces computed from the matrix products;
  (iii) the four multiplicities are recovered exactly from (n, tr A, tr A^2, tr A^3) by solving
       the Vandermonde system in Fractions, and equal the Theorem 1.7 formulas.
Exit code 0 iff both cases match.
"""
import sys, os
from fractions import Fraction
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import indep_relhemi as R


def exact_case(m, N):
    f = R.GF(m); q = f.q
    O, delta = R.quadric_O(f, N)
    n = len(O)
    B = R.bilinear(f, N, O)
    A = (B == 0).astype(np.float64)
    np.fill_diagonal(A, 0.0)
    k = (q**N + 1) * (q**(N-1) - 1)
    lam = sorted([q**(N-1) - 1, 2*q**(N-1) - q**N - 1, -(q**N + 1)])
    # sanity: row sums
    assert np.all(A.sum(1) == k), "not regular of valency k"
    # (i) characteristic-polynomial identity, entrywise zero
    M = A - k * np.eye(n)
    for l in lam:
        M = M @ (A - l * np.eye(n))
    assert np.abs(M).max() < 2**53
    zero_ok = bool(np.all(M == 0.0))
    # (ii) traces tr A^j, j = 1,2,3 (exact integers below 2^53)
    A2 = A @ A
    A3 = A2 @ A
    trs = [int(round(float(np.trace(Aj)))) for Aj in (A, A2, A3)]
    assert all(abs(float(np.trace(Aj)) - t) < 0.5 for Aj, t in zip((A, A2, A3), trs))
    # (iii) multiplicities by the Vandermonde system in exact Fractions
    eigs = [k] + lam
    rhs = [n, trs[0], trs[1], trs[2]]
    V = [[Fraction(e) ** j for e in eigs] for j in range(4)]
    Vm = [[Fraction(v) for v in row] + [Fraction(rhs[j])] for j, row in enumerate(V)]
    for col in range(4):
        piv = next(r for r in range(col, 4) if Vm[r][col] != 0)
        Vm[col], Vm[piv] = Vm[piv], Vm[col]
        pv = Vm[col][col]
        Vm[col] = [x / pv for x in Vm[col]]
        for r in range(4):
            if r != col and Vm[r][col] != 0:
                fac = Vm[r][col]
                Vm[r] = [a - fac * b for a, b in zip(Vm[r], Vm[col])]
    mult = [Vm[r][4] for r in range(4)]
    mult_ok = all(x.denominator == 1 for x in mult)
    mult_int = [int(x) for x in mult]
    pred = R.spectrum_formula(q, N)
    pred_mult = [pred[e] for e in eigs]
    form_ok = (mult_int == pred_mult) and mult_ok
    ok = zero_ok and form_ok
    print(f"EXACT q={q} N={N} n={n} k={k} eigs={eigs} tr(A^1..3)={trs} "
          f"(A-k)(A-l1)(A-l2)(A-l3)=0: {zero_ok} multiplicities={mult_int} formula={pred_mult} MATCH={ok}")
    return ok


if __name__ == '__main__':
    ok = True
    for (m, N) in [(3, 2), (2, 3)]:
        ok &= exact_case(m, N)
    print('EXACT_4032_ALL_OK' if ok else 'EXACT_4032_FAILED')
    sys.exit(0 if ok else 1)
