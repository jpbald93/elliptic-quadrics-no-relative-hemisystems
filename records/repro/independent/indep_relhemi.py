#!/usr/bin/env python3
"""Separately written programme for PaperRelHemi (own finite-field tables and projective-point
model; same interleaved coordinates, eigvalsh clustering and python-flint HNF-transform
construction as the shipped code, so not independent beyond its field tables).
With exact_spectrum_4032.py (exact certification of the two 4032-vertex cases).

(A) Builds Q^-(2N+1,q) from its projective points in PG(2N+1,q) with
    Q(w,a,b) = sum_i x_i y_i + a^2 + a b + delta b^2 (delta with Tr delta = 1),
    takes O = {points of Q with b != 0}, and computes the spectrum of the collinearity graph
    (adjacent iff B(x,y) = 0 and x != y).  Compares with Theorem 1.7 for
    (q,N) = (2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3).
(B) Builds X = {w in F_q^{2N} : Tr Q_N(w) = 1} and S_q from the definition of Section 2,
    computes the saturated integer kernel of S_q + (q^N+1) I by Hermite normal form (flint),
    and checks rank = (q^N-1)(q^N-q)/(2(q+1)) and Gram/norm divisibility by q+1
    (Theorem 1.4 / Corollary 6.1) for (q,N) = (2,2),(2,3),(2,4),(4,2).
(C) Controls: for even N (q,N)=(2,2) the kernel contains a +-1 eigenvector (relative
    hemisystems exist), and the divisibility holds for it; for (2,3) |X| = 28 = 1 mod 3.
"""
import itertools, sys
from collections import Counter
import numpy as np

# ---------------- finite fields GF(2^m) with own irreducible polynomials ----------------
IRRED = {1: (0b10, 1),      # x (degree 1) handled specially for q=2
         2: (0b111, 2),     # x^2 + x + 1
         3: (0b1101, 3)}    # x^3 + x^2 + 1 (different from the author's x^3 + x + 1)

class GF:
    def __init__(self, m):
        self.m = m; self.q = 1 << m
        if m == 1:
            self.MUL = [[0, 0], [0, 1]]
        else:
            poly, deg = IRRED[m]
            def rmul(a, b):
                r = 0
                while b:
                    if b & 1: r ^= a
                    b >>= 1; a <<= 1
                    if a & (1 << deg): a ^= poly
                return r
            self.MUL = [[rmul(a, b) for b in range(self.q)] for a in range(self.q)]
        self.MUL = np.array(self.MUL, dtype=np.int64)
        self.ADD = np.array([[a ^ b for b in range(self.q)] for a in range(self.q)], dtype=np.int64)
        self.SUB = self.ADD
        # trace: sum_{i<m} x^{2^i}
        self.TR = []
        for a in range(self.q):
            s = a; y = a
            for _ in range(m - 1):
                y = self.MUL[y, y]; s ^= y
            self.TR.append(s)
        self.TR = np.array(self.TR, dtype=np.int64)
        self.NEG = list(range(self.q))  # char 2
        # multiplicative inverse
        self.INV = [0] * self.q
        for a in range(1, self.q):
            for b in range(1, self.q):
                if self.MUL[a, b] == 1: self.INV[a] = b; break

def qpow_mul(f, x, y): return f.MUL[x, y]

def spectrum_formula(q, N):
    k = (q**N + 1) * (q**(N-1) - 1)
    m_lam1 = q*(q**(2*N) - 1)//(2*(q+1)) + (q-2)*(q**(2*N)-1)//(2*(q-1))
    e2 = 2*q**(N-1) - q**N - 1
    m_e2 = (q**N - 1)*(q**N - q + 2)//(2*(q-1)) - 1
    e3 = -(q**N + 1)
    m_e3 = (q**N - 1)*(q**N - q)//(2*(q+1))
    return {k: 1, q**(N-1)-1: m_lam1, e2: m_e2, e3: m_e3}

def projective_points(f, D):
    q = f.q
    # all vectors with first nonzero coordinate 1
    pts = []
    for lead in range(D):
        for tail in itertools.product(range(q), repeat=D-lead-1):
            pts.append((0,)*lead + (1,) + tail)
    return np.array(pts, dtype=np.int64)

def quadric_O(f, N):
    q = f.q; D = 2*N + 2
    delta = next(d for d in range(1, q) if f.TR[d] == 1)
    P = projective_points(f, D)
    # Q = sum_{i<N} P[2i]*P[2i+1] + a^2 + a b + delta b^2  (pairs w = (x_1,y_1,...))
    def qval(rows):
        acc = np.zeros(len(rows), dtype=np.int64)
        for i in range(N):
            acc ^= f.MUL[rows[:, 2*i], rows[:, 2*i+1]]
        a = rows[:, 2*N]; b = rows[:, 2*N+1]
        acc ^= f.MUL[a, a] ^ f.MUL[a, b] ^ f.MUL[delta, f.MUL[b, b]]
        return acc
    on = qval(P) == 0
    O = P[on & (P[:, 2*N+1] != 0)]
    # normalize b = 1: multiply every coordinate by b^{-1}
    binv = np.array([f.INV[x] for x in O[:, 2*N+1]], dtype=np.int64)
    O = f.MUL[O, binv[:, None]]
    return O, delta

def bilinear(f, N, X):
    n, D = X.shape
    B = np.zeros((n, n), dtype=np.int64)
    for i in range(2*N):
        j = i ^ 1 if i % 2 == 0 else i - 1
        B ^= f.MUL[X[:, i][:, None], X[:, j][None, :]]
    a = X[:, 2*N]; b = X[:, 2*N+1]
    B ^= f.MUL[a[:, None], b[None, :]] ^ f.MUL[b[:, None], a[None, :]]
    return B

def part_A(m, N):
    f = GF(m); q = f.q
    O, delta = quadric_O(f, N)
    n = len(O)
    B = bilinear(f, N, O)
    A = ((B == 0).astype(np.int64)); np.fill_diagonal(A, 0)
    deg = np.unique(A.sum(1))
    ev = np.sort(np.linalg.eigvalsh(A.astype(np.float64)))
    resid = float(np.abs(ev - np.round(ev)).max())
    # cluster eigenvalues by gaps > 0.25, require four clusters
    cuts = np.nonzero(np.diff(ev) > 0.25)[0]
    bounds = np.concatenate(([0], cuts + 1, [len(ev)]))
    clusters = [ev[bounds[i]:bounds[i+1]] for i in range(len(bounds)-1)]
    spec = {}
    for cl in clusters:
        v = int(round(float(cl.mean())))
        spec[v] = spec.get(v, 0) + len(cl)
    pred = spectrum_formula(q, N)
    card_ok = (n == q**N * (q**N - 1))
    sym_ok = bool(np.array_equal(A, A.T))
    deg_ok = (len(deg) == 1 and int(deg[0]) == max(pred))
    ok = (spec == pred) and deg_ok and card_ok and sym_ok and (len(clusters) == 4) and (resid < 1e-3)
    trace_label = 'none (n>1200)'
    if n <= 1200:
        # independent trace check A^k (k=1,2,3) against the formula, exact integer matrix powers
        exact_trace = True
        for k in range(1, 4):
            tr = int(round(np.trace(np.linalg.matrix_power(A, k))))
            exp = sum(pred[v]*v**k for v in pred)
            exact_trace &= (tr == exp)
        ok &= exact_trace
        trace_label = 'exact tr(A^k) k=1..3 ok=' + str(bool(exact_trace))
    print(f"A) q={q} N={N}: |O|={n} deg={list(deg)} spectrum={dict(sorted(spec.items()))} formula={dict(sorted(pred.items()))} eig_resid={resid:.1e} card_ok={card_ok} sym_ok={sym_ok} MATCH={ok} trace_check={trace_label}")
    return ok

def S_q_model(f, N):
    q = f.q
    delta = next(d for d in range(1, q) if f.TR[d] == 1)
    W = np.array(list(itertools.product(range(q), repeat=2*N)), dtype=np.int64)
    Q = np.zeros(len(W), dtype=np.int64)
    for i in range(N): Q ^= f.MUL[W[:, 2*i], W[:, 2*i+1]]
    X = W[f.TR[Q] == 1]
    n = len(X)
    # a0(w) root of a^2 + a = Q(w) + delta
    roots = {}
    for a in range(q): roots.setdefault(int(f.MUL[a, a] ^ a), a)
    a0 = np.array([roots[int(qv ^ delta)] for qv in Q[f.TR[Q] == 1]], dtype=np.int64)
    # B(w,v)
    B = np.zeros((n, n), dtype=np.int64)
    for i in range(N):
        B ^= f.MUL[X[:, 2*i][:, None], X[:, 2*i+1][None, :]] ^ f.MUL[X[:, 2*i+1][:, None], X[:, 2*i][None, :]]
    beta = B ^ a0[:, None] ^ a0[None, :]
    S = np.where(beta == 0, 1, np.where(beta == 1, -1, 0)).astype(np.int64)
    np.fill_diagonal(S, 0)
    return X, S, a0, delta

def part_B(m, N):
    from flint import fmpz_mat
    f = GF(m); q = f.q
    X, S, a0, delta = S_q_model(f, N)
    n = len(X)
    lam = -(q**N + 1)
    A = (S - lam * np.eye(n, dtype=np.int64))  # kernel of S - lam I = S + (q^N+1)I
    Mt = fmpz_mat([[int(A[j][i]) for j in range(n)] for i in range(n)])
    H, U = Mt.hnf(transform=True)
    Hl = H.tolist(); Ul = U.tolist()
    K = [Ul[i] for i in range(n) if not any(Hl[i])]
    rank = len(K)
    rank_pred = (q**N - 1)*(q**N - q)//(2*(q+1))
    G = [[sum(a*b for a, b in zip(u, v)) for v in K] for u in K]
    gram_div = all(x % (q+1) == 0 for r in G for x in r)
    norms_div = all(sum(a*a for a in u) % (q+1) == 0 for u in K)
    ok = (rank == rank_pred) and gram_div and norms_div
    print(f"B) q={q} N={N}: |X|={n} rank_L={rank} (formula {rank_pred}) Gram=0 mod {q+1}: {gram_div} norms=0 mod {q+1}: {norms_div} MATCH={ok}")
    # controls: residue |X| mod (q+1) (1 for N odd, 0 for N even) and, for (2,2), a +-1 vector in L
    res_ok = (n % (q+1)) == (1 if N % 2 == 1 else 0)
    ok &= res_ok
    print(f"C) q={q} N={N}: |X| mod (q+1) = {n % (q+1)} (expected {1 if N % 2 == 1 else 0}) ok={res_ok}")
    if (q, N) == (2, 2):
        found = None
        for coeffs in itertools.product(range(-2, 3), repeat=rank):
            y = np.array([sum(c*u[i] for c, u in zip(coeffs, K)) for i in range(n)])
            if np.all(np.abs(y) == 1):
                found = y; break
        ctl = (found is not None) and (int((found**2).sum()) == 6)
        ok &= ctl
        print(f"C) q=2 N=2 control: +-1 eigenvector exists: {found is not None}; norm={int((found**2).sum()) if found is not None else None}; ok={ctl}")
    return ok

if __name__ == '__main__':
    ok = True
    for (m, N) in [(1,2),(1,3),(1,4),(1,5),(2,2),(3,2),(2,3)]:
        ok &= part_A(m, N)
    for (m, N) in [(1,2),(1,3),(1,4),(2,2)]:
        ok &= part_B(m, N)
    print('INDEP_ALL_OK' if ok else 'INDEP_FAIL')
    sys.exit(0 if ok else 1)
