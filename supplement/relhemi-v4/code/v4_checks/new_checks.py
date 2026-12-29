#!/usr/bin/env python3
"""Checks added in draft v4 (X-model of Section 2; exact integer arithmetic; needs numpy and python-flint).

 (a) Z-basis of the saturated eigenlattice L = ker_Z(S_q + (q^N+1) I) by Hermite normal form;
     Gram matrix divisible by q+1 (Theorem 1.4 / Corollary 6.1); elementary divisors of the Gram matrix.
 (b) For every basis vector y: G = F(Dy) vanishes on N x 2 matrices of rank <= 1, G(Mt) = G(M) for t in T,
     G(M n(1)) = -G(M)   (Proposition 6.3).
 (c) q = 2, N = 4: relative hemisystems from Proposition 7.4 for several pi; pairwise intersections are
     divisible by 3 (Corollary 1.5).
usage: new_checks.py e N [e N ...]     (q = 2^e);   new_checks.py inter
"""
import sys, itertools, random
import numpy as np, flint

def field(m):
    polys = {1: 0b11, 2: 0b111, 3: 0b1011}
    q = 1 << m; poly = polys[m]
    def mul(a, b):
        r = 0
        while b:
            if b & 1: r ^= a
            b >>= 1; a <<= 1
            if a & q: a ^= poly
        return r
    T = [[mul(a, b) for b in range(q)] for a in range(q)]
    def tr(a):
        t, y = 0, a
        for _ in range(m): t ^= y; y = T[y][y]
        return t
    inv = [0] + [next(b for b in range(1, q) if T[a][b] == 1) for a in range(1, q)]
    return q, T, tr, inv

def model(m, N):
    q, T, tr, inv = field(m)
    psi = lambda a: 1 - 2 * tr(a)
    U = list(itertools.product(range(q), repeat=N))
    dot = lambda x, y: __import__('functools').reduce(lambda s, p: s ^ T[p[0]][p[1]], zip(x, y), 0)
    V = [(u, us) for u in U for us in U]
    X = [w for w in V if tr(dot(*w)) == 1]
    c0 = delta = next(c for c in range(q) if tr(c) == 1)
    root = {}
    for a in range(q): root.setdefault(T[a][a] ^ a, a)
    a0 = [root[dot(*w) ^ delta] for w in X]
    n = len(X)
    S = np.zeros((n, n), dtype=np.int64)
    for i, w in enumerate(X):
        for j, v in enumerate(X):
            if i == j: continue
            b = dot(w[0], v[1]) ^ dot(w[1], v[0]) ^ a0[i] ^ a0[j]
            if b == 0: S[i, j] = 1
            elif b == 1: S[i, j] = -1
    D = np.array([psi(T[c0][a]) for a in a0], dtype=np.int64)
    return q, T, tr, inv, psi, U, dot, X, S, D, c0

def lattice(S, lam):
    n = S.shape[0]
    M = flint.fmpz_mat((S - lam * np.eye(n, dtype=np.int64)).T.tolist())
    H, Um = M.hnf(transform=True)
    Hn = H.tolist(); Un = Um.tolist()
    K = np.array([Un[i] for i in range(n) if not any(Hn[i])], dtype=object)
    assert not (K @ S.astype(object).T - lam * K).any()
    return K

def run(m, N):
    q, T, tr, inv, psi, U, dot, X, S, D, c0 = model(m, N)
    lam = -(q ** N + 1)
    K = lattice(S, lam)
    r = K.shape[0]
    assert r == (q ** N - 1) * (q ** N - q) // (2 * (q + 1))
    G = K @ K.T
    snf = flint.fmpz_mat([[int(x) for x in row] for row in G]).snf()
    ed = [int(snf[i, i]) for i in range(r)]
    from collections import Counter
    print(f"q={q} N={N}: |X|={len(X)} rank L={r}; Gram = 0 mod {q+1}: {not (G % (q+1)).any()}; "
          f"min norm in basis {min(G.diagonal())}; elementary divisors of Gram: {dict(sorted(Counter(ed).items()))}")
    # (b)
    Tgrp = []
    for r_ in range(q):
        k = inv[c0 ^ r_ ^ T[r_][r_]]
        Tgrp.append((T[k][T[r_][r_]], T[k][T[c0][c0]], k, T[k][T[r_][r_] ^ 1]))
    Xi = {w: i for i, w in enumerate(X)}
    def act(u, uh, g):
        a, b, c, d = g
        return (tuple(T[a][x] ^ T[c][y] for x, y in zip(u, uh)), tuple(T[b][x] ^ T[d][y] for x, y in zip(u, uh)))
    def rank_le1(u, uh):
        return all((T[u[i]][uh[j]] ^ T[u[j]][uh[i]]) == 0 for i in range(N) for j in range(i + 1, N))
    nlow = sum(rank_le1(u, uh) for u in U for uh in U)
    for row in K:
        z = [int(D[i]) * int(row[i]) for i in range(len(X))]
        Gf = {}
        for u in U:
            col = [(us, z[Xi[(u, us)]]) for us in U if (u, us) in Xi and z[Xi[(u, us)]]]
            for uh in U:
                Gf[(u, uh)] = sum(psi(dot(uh, us)) * val for us, val in col)
        for (u, uh), g in Gf.items():
            if rank_le1(u, uh): assert g == 0, "support"
            assert Gf[act(u, uh, (1, 1, 0, 1))] == -g, "n(1)"
            for t in Tgrp: assert Gf[act(u, uh, t)] == g, "T"
        assert sum(g * g for g in Gf.values()) == q ** N * sum(x * x for x in z)
    print(f"   (b) for all {r} basis vectors: F(Dy) vanishes on the {nlow} matrices of rank <= 1, is T-invariant and n(1)-anti-invariant")

def inter():
    q, T, tr, inv, psi, U, dot, X, S, D, c0 = model(1, 4)
    N = 4; random.seed(7)
    base = np.array([[0,1,0,0],[1,1,0,0],[0,0,0,1],[0,0,1,1]])
    def minv(A):
        n = len(A); M = np.concatenate([A % 2, np.eye(n, dtype=int)], axis=1)
        for c in range(n):
            p = next((i for i in range(c, n) if M[i, c]), None)
            if p is None: return None
            M[[c, p]] = M[[p, c]]
            for i in range(n):
                if i != c and M[i, c]: M[i] ^= M[c]
        return M[:, n:]
    ys = []
    while len(ys) < 12:
        A = np.array([[random.randrange(2) for _ in range(N)] for _ in range(N)]); Ai = minv(A)
        if Ai is None: continue
        P = (A @ base @ Ai) % 2
        assert not (((P @ P) + P + np.eye(N, dtype=int)) % 2).any()
        y = np.array([1 - 2 * (int(np.array(u) @ (P @ np.array(us))) % 2) for (u, us) in X], dtype=np.int64)
        assert (S @ y == -(2 ** N + 1) * y).all()
        if not any((y == z).all() or (y == -z).all() for z in ys): ys.append(y)
    inters = sorted({int((a == b).sum()) for i, a in enumerate(ys) for b in ys[i + 1:]})
    print(f"q=2 N=4: {len(ys)} distinct relative hemisystems of Q^-(9,2) from Prop. 7.4 (up to complement); |X|={len(X)};")
    print(f"   pairwise intersection sizes {inters}; all divisible by 3: {all(x % 3 == 0 for x in inters)}")

if __name__ == "__main__":
    a = sys.argv[1:]
    if a == ["inter"]: inter()
    else:
        for i in range(0, len(a), 2): run(int(a[i]), int(a[i + 1]))
