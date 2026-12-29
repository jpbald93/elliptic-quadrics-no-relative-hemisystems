"""Relative hemisystems of Q^-(2n+1,q), q even, w.r.t. a parabolic hyperplane section Q(2n,q).
R subset of O = Q^- minus Q is a relative hemisystem iff for all P in O:
   |P^perp ∩ R \ {P}| + (q^n+1) [P in R] = (q^n+1) q^(n-1)/2      (eigenvector criterion)
"""
import numpy as np, sys, time
from gf import GF
from polar import all_points

def build(q, n):
    F = GF(q)
    N = 2 * n + 2
    # delta with t^2+t+delta irreducible (trace 1)
    delta = [d for d in range(q) if F.tr(d) == 1][0]
    P = all_points(F, N)
    # Q(x) = sum x_{2i}x_{2i+1} + x_{2n}^2 + x_{2n}x_{2n+1} + delta x_{2n+1}^2
    Qv = np.zeros(len(P), dtype=np.int64)
    for i in range(n):
        Qv = F.add[Qv, F.mul[P[:, 2 * i], P[:, 2 * i + 1]]]
    a, b = P[:, 2 * n], P[:, 2 * n + 1]
    Qv = F.add[Qv, F.mul[a, a]]
    Qv = F.add[Qv, F.mul[a, b]]
    Qv = F.add[Qv, F.mul[delta, F.mul[b, b]]]
    sing = P[Qv == 0]
    O = sing[sing[:, 2 * n + 1] != 0]
    Qpar = sing[sing[:, 2 * n + 1] == 0]
    # bilinear form B(x,y) = sum (x_{2i}y_{2i+1}+x_{2i+1}y_{2i}) + x_{2n}y_{2n+1}+x_{2n+1}y_{2n}   (char 2)
    def B(X, Y):
        res = np.zeros((X.shape[0], Y.shape[0]), dtype=np.int64)
        for i in range(n + 1):
            for (s, t) in ((2 * i, 2 * i + 1), (2 * i + 1, 2 * i)):
                res = F.add[res, F.mul[X[:, s][:, None], Y[None, :, t]]]
        return res
    A = (B(O, O) == 0).astype(np.int64)
    np.fill_diagonal(A, 0)
    return F, sing, Qpar, O, A

if __name__ == "__main__":
    q, n = int(sys.argv[1]), int(sys.argv[2])
    t0 = time.time()
    F, sing, Qpar, O, A = build(q, n)
    print(f"q={q} n={n}: |Q^-|={len(sing)} |Q|={len(Qpar)} |O|={len(O)} deg={set(A.sum(1))} ({time.time()-t0:.1f}s)")
    lam = -(q ** n + 1)
    ev = np.linalg.eigvalsh(A.astype(float))
    vals, counts = np.unique(np.round(ev, 6), return_counts=True)
    print("spectrum:", list(zip(vals.tolist(), counts.tolist())))
    print("multiplicity of", lam, ":", int(np.sum(np.abs(ev - lam) < 1e-6)))
    np.save(f"O_{q}_{n}.npy", O); np.save(f"A_{q}_{n}.npy", A)
