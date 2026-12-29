#!/usr/bin/env python3
"""
Numerical check of the nonsplit-torus proof for relative hemisystems of Q^-(2N+1,q), q even.

Claims checked (exactly, in integers):
 (1) T' = F_q[t0]^x ∩ SL(2,q), t0 = [[0,c0],[1/c0,1/c0]] (Tr c0 = 1), has q+1 elements,
     is closed under multiplication and is inverted by n(1) = [[1,1],[0,1]].
 (2) For all w, v in X = {Tr Q_N = 1}:
        sum_{t in T', t != 1} psi((a Q(w) + B(w,v) + d Q(v))/c) = - q * M_z(w,v),
     where M_z = D (S_q + I) D, S_q the odd-part matrix built from the geometry
     (beta = B(w,w') + a0(w) + a0(w')), D = diag psi(c0 a0(w)).
 (3) Consequently M_z = q^{N-1} (I - (q+1) Pi): spectrum {q^{N-1}, -q^N} (checked).
 (4) For eigenvectors z (columns of the projection), the partial Fourier transform
     G(u,uh) = sum_{u*} psi(uh.u*) z(u,u*) satisfies G(A t) = G(A) for t in T', G(0) = 0.
"""
import sys, itertools
import numpy as np

def make_field(m):
    polys = {1: 0b11, 2: 0b111, 3: 0b1011, 4: 0b10011, 5: 0b100101}
    q = 1 << m
    poly = polys[m]
    exp = [0] * (2 * q)
    log = [0] * q
    x = 1
    for i in range(q - 1):
        exp[i] = x
        log[x] = i
        x <<= 1
        if x & q:
            x ^= poly
    for i in range(q - 1, 2 * q):
        exp[i] = exp[i - (q - 1)]
    def mul(a, b):
        if a == 0 or b == 0:
            return 0
        return exp[log[a] + log[b]]
    def inv(a):
        return exp[(q - 1 - log[a]) % (q - 1)]
    def tr(a):
        t, y = 0, a
        for _ in range(m):
            t ^= y
            y = mul(y, y)
        return t  # in {0,1}
    def sqrt(a):
        y = a
        for _ in range(m - 1):
            y = mul(y, y)
        return y
    return q, mul, inv, tr, sqrt

def main(m, N):
    q, mul, inv, tr, sqrt = make_field(m)
    psi = lambda a: 1 - 2 * tr(a)
    c0 = next(c for c in range(1, q) if tr(c) == 1)
    delta = c0
    # vectors w = (u, u*) in F_q^N x F_q^N
    vecs = list(itertools.product(range(q), repeat=2 * N))
    idx = {v: i for i, v in enumerate(vecs)}
    def Q(w):
        s = 0
        for i in range(N):
            s ^= mul(w[i], w[N + i])
        return s
    def B(w, v):
        s = 0
        for i in range(N):
            s ^= mul(w[i], v[N + i]) ^ mul(w[N + i], v[i])
        return s
    Qv = [Q(w) for w in vecs]
    X = [i for i, w in enumerate(vecs) if tr(Qv[i]) == 1]
    nX = len(X)
    assert 2 * nX == q ** N * (q ** N - 1)
    # a0(w): root of a^2 + a = Q(w) + delta
    roots = {}
    for a in range(q):
        roots.setdefault(mul(a, a) ^ a, a)
    a0 = [roots[Qv[i] ^ delta] for i in X]
    # Bmat on X
    Bm = np.zeros((nX, nX), dtype=np.int64)
    for r, i in enumerate(X):
        wi = vecs[i]
        for s_, j in enumerate(X):
            Bm[r, s_] = B(wi, vecs[j])
    # S_q + I from the geometry
    SI = np.zeros((nX, nX), dtype=np.int64)
    for r in range(nX):
        for s_ in range(nX):
            beta = Bm[r, s_] ^ a0[r] ^ a0[s_]
            if beta == 0:
                SI[r, s_] = 1
            elif beta == 1:
                SI[r, s_] = -1
    Dg = np.array([psi(mul(c0, a)) for a in a0], dtype=np.int64)
    Mz = Dg[:, None] * SI * Dg[None, :]
    # torus
    def mmul(A, Bq):
        return ((mul(A[0], Bq[0]) ^ mul(A[1], Bq[2]), mul(A[0], Bq[1]) ^ mul(A[1], Bq[3]),
                 mul(A[2], Bq[0]) ^ mul(A[3], Bq[2]), mul(A[2], Bq[1]) ^ mul(A[3], Bq[3])))
    ic0 = inv(c0)
    t0 = (0, c0, ic0, ic0)
    T = set()
    for x in range(q):
        for y in range(q):
            M = (x ^ mul(y, t0[0]), mul(y, t0[1]), mul(y, t0[2]), x ^ mul(y, t0[3]))
            if (mul(M[0], M[3]) ^ mul(M[1], M[2])) == 1:
                T.add(M)
    I2 = (1, 0, 0, 1)
    assert len(T) == q + 1, len(T)
    assert all(mmul(A, Bq) in T for A in T for Bq in T)
    n1 = (1, 1, 0, 1)
    for A in T:
        Ainv = (A[3], A[1], A[2], A[0])
        assert mmul(mmul(n1, A), n1) == Ainv
    print(f"q={q} N={N}: |X|={nX}, T' ok (order {len(T)}, inverted by n(1))")
    # (2) kernel identity
    Qx = [Qv[i] for i in X]
    K = np.zeros((nX, nX), dtype=np.int64)
    for A in T:
        if A == I2:
            continue
        a, b, c, d = A
        ic = inv(c)
        al, dl = mul(a, ic), mul(d, ic)
        # psi(al*Q(w) + ic*B(w,v) + dl*Q(v))
        pw = np.array([psi(mul(al, Qw)) for Qw in Qx], dtype=np.int64)
        pv = np.array([psi(mul(dl, Qw)) for Qw in Qx], dtype=np.int64)
        tab = np.array([psi(mul(ic, bb)) for bb in range(q)], dtype=np.int64)
        K += pw[:, None] * tab[Bm] * pv[None, :]
    ok2 = np.array_equal(K, -q * Mz)
    print("  (2) sum_{t != 1} kernel == -q * M_z :", ok2)
    # (3) spectrum
    Pi = (np.eye(nX, dtype=np.int64) * q ** (N - 1) - Mz)  # = (q+1) q^{N-1} * Pi
    Dn = (q + 1) * q ** (N - 1)
    ok3 = np.array_equal(Pi @ Pi, Dn * Pi)
    rank = int(round(np.trace(Pi) / Dn))
    print(f"  (3) (q^(N-1) I - M_z)^2 == (q+1)q^(N-1) (q^(N-1) I - M_z): {ok3}; rank of Pi = {rank}"
          f" (formula (q^N-1)(q^N-q)/(2(q+1)) = {(q**N-1)*(q**N-q)//(2*(q+1))})")
    # (4) mixed model invariance for a few eigenvectors
    rng = np.random.default_rng(1)
    Uvecs = list(itertools.product(range(q), repeat=N))
    uidx = {u: i for i, u in enumerate(Uvecs)}
    Xpos = {i: r for r, i in enumerate(X)}
    def dot(x, y):
        acc = 0
        for a_, b_ in zip(x, y):
            acc ^= mul(a_, b_)
        return acc
    chk = 0
    for trial in range(3):
        col = rng.integers(0, nX)
        zX = Pi[:, col]  # integer eigenvector (times Dn)
        z = np.zeros(len(vecs), dtype=np.int64)
        z[X] = zX
        # G(u, uh) = sum_{u*} psi(uh . u*) z(u,u*)
        G = {}
        for u in Uvecs:
            for uh in Uvecs:
                sacc = 0
                for us in Uvecs:
                    val = z[idx[u + us]]
                    if val:
                        sacc += psi(dot(uh, us)) * val
                G[(u, uh)] = sacc
        zero = tuple([0] * N)
        assert G[(zero, zero)] == 0
        for A in T:
            a, b, c, d = A
            for (u, uh), g in G.items():
                # [u | uh] * [[a,b],[c,d]] = [a u + c uh | b u + d uh]
                nu = tuple(mul(a, x) ^ mul(c, y) for x, y in zip(u, uh))
                nh = tuple(mul(b, x) ^ mul(d, y) for x, y in zip(u, uh))
                if G[(nu, nh)] != g:
                    raise SystemExit("mixed-model invariance FAILED")
        # Parseval and divisibility of this (scaled) vector
        nG = sum(g * g for g in G.values())
        assert nG == q ** N * int((zX * zX).sum())
        chk += 1
    print(f"  (4) mixed-model T'-invariance and G(0)=0 verified for {chk} eigenvectors")

if __name__ == "__main__":
    m, N = int(sys.argv[1]), int(sys.argv[2])
    main(m, N)
