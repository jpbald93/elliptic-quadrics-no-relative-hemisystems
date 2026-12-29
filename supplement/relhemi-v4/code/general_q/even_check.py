#!/usr/bin/env python3
"""Even part: |S_q| = (2/q) J + (q^{N-1}-1) I - q^{N-1}(q-1) P'' with P'' = Pi_{T''}|_X,
T'' the split torus {[[a,0],[a+1/a,1/a]]} (inverted by n(1)).  Checks (exact integers):
  q*sum_{t in T'', t != 1} kernel = -q^N * ( q(|S_q|+I) - 2J )  on X x X,
  P''^2 = P'' (scaled), spectrum of |S_q| = {k, q^{N-1}-1, 2q^{N-1}-q^N-1}, k=(q^N+1)(q^{N-1}-1)."""
import sys, itertools
import numpy as np
sys.path.insert(0, '.')
from torus_check import make_field

def main(m, N):
    q, mul, inv, tr, sqrt = make_field(m)
    psi = lambda a: 1 - 2 * tr(a)
    delta = next(c for c in range(1, q) if tr(c) == 1)
    vecs = list(itertools.product(range(q), repeat=2 * N))
    def Q(w):
        s = 0
        for i in range(N): s ^= mul(w[i], w[N + i])
        return s
    def B(w, v):
        s = 0
        for i in range(N): s ^= mul(w[i], v[N + i]) ^ mul(w[N + i], v[i])
        return s
    X = [w for w in vecs if tr(Q(w)) == 1]
    nX = len(X)
    roots = {}
    for a in range(q): roots.setdefault(mul(a, a) ^ a, a)
    a0 = [roots[Q(w) ^ delta] for w in X]
    Qx = [Q(w) for w in X]
    Bm = np.array([[B(w, v) for v in X] for w in X], dtype=np.int64)
    beta = Bm ^ np.array(a0)[:, None] ^ np.array(a0)[None, :]
    absS = ((beta == 0) | (beta == 1)).astype(np.int64)
    np.fill_diagonal(absS, 0)
    k = (q ** N + 1) * (q ** (N - 1) - 1)
    assert np.all(absS.sum(axis=1) == k), "not regular"
    # split torus T'' = {[[a,0],[a+1/a,1/a]] : a != 0}
    K = np.zeros((nX, nX), dtype=np.int64)
    for a in range(2, q):            # a != 0, 1  (a = 1 is the identity)
        ia = inv(a)
        c = a ^ ia
        d = ia
        ic = inv(c)
        al, dl = mul(a, ic), mul(d, ic)
        pw = np.array([psi(mul(al, x)) for x in Qx], dtype=np.int64)
        pv = np.array([psi(mul(dl, x)) for x in Qx], dtype=np.int64)
        tab = np.array([psi(mul(ic, b)) for b in range(q)], dtype=np.int64)
        K += pw[:, None] * tab[Bm] * pv[None, :]
    I = np.eye(nX, dtype=np.int64); J = np.ones((nX, nX), dtype=np.int64)
    # claim: q(|S|+I) = 2J - q^N * (sum_{t != 1} omega(t)) * q^? ; kernel of omega(t) is q^{-N} psi(...)
    # so sum_{t!=1} omega(t)|_X = q^{-N} K, and |S|+I = (2/q) J - q^{N-1} q^{-N} K * ... check q(|S|+I) = 2J - K
    ok1 = np.array_equal(q * (absS + I), 2 * J - K)
    # (q-1) q^N P'' = q^N I + K  (Pi'' = (I + q^{-N} K)/(q-1)), check idempotent: (q^N I + K)^2 = (q-1) q^N (q^N I + K)
    Pn = q ** N * I + K
    ok2 = np.array_equal(Pn @ Pn, (q - 1) * q ** N * Pn)
    ev = np.round(np.linalg.eigvalsh(absS.astype(float))).astype(int)
    vals, cnt = np.unique(ev, return_counts=True)
    print(f"q={q} N={N}: q(|S|+I) == 2J - K: {ok1}; P'' idempotent: {ok2}; spectrum of |S_q|: "
          f"{dict(zip(vals.tolist(), cnt.tolist()))}; predicted {{{k}, {q**(N-1)-1}, {2*q**(N-1)-q**N-1}}}")

if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
