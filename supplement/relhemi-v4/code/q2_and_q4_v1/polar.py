"""Points of PG(n-1,q) and forms, vectorised with numpy."""
import numpy as np, itertools
from gf import GF

def all_points(F, n):
    """normalized representatives (first nonzero coordinate = 1), as an (N, n) int array"""
    q = F.q
    pts = []
    for lead in range(n):
        rest = n - lead - 1
        for tail in itertools.product(range(q), repeat=rest):
            pts.append([0] * lead + [1] + list(tail))
    return np.array(pts, dtype=np.int64)

def encode(F, V):
    """integer code of vectors (rows)"""
    q = F.q
    n = V.shape[1]
    w = q ** np.arange(n - 1, -1, -1)
    return (V * w).sum(axis=1)

def normalize(F, V):
    V = np.asarray(V)
    out = V.copy()
    for i in range(V.shape[0]):
        nz = np.nonzero(V[i])[0]
        if len(nz) == 0:
            continue
        c = F.inv[V[i, nz[0]]]
        out[i] = F.mul[c, V[i]]
    return out

def lincomb(F, coeffs, vecs):
    """sum_i coeffs[i] * vecs[i] over F (coeffs: list of field elements, vecs: arrays)"""
    acc = np.zeros_like(vecs[0])
    for c, v in zip(coeffs, vecs):
        acc = F.add[acc, F.mul[c, v]]
    return acc

def bilinear_matrix_eval(F, X, Y, M):
    """B(x,y) = x^T M y for all pairs: returns |X| x |Y| matrix over F. M given as dict {(i,j): c}"""
    q = F.q
    res = np.zeros((X.shape[0], Y.shape[0]), dtype=np.int64)
    for (i, j), c in M.items():
        t = F.mul[F.mul[c, X[:, i]][:, None], Y[None, :, j]]
        res = F.add[res, t]
    return res

def quad_eval(F, X, Qc):
    """Q(x) = sum_{i<=j} Qc[(i,j)] x_i x_j"""
    res = np.zeros(X.shape[0], dtype=np.int64)
    for (i, j), c in Qc.items():
        res = F.add[res, F.mul[c, F.mul[X[:, i], X[:, j]]]]
    return res

def polar_of_quad(Qc):
    """polar form B(x,y) = Q(x+y)-Q(x)-Q(y): matrix entries"""
    M = {}
    for (i, j), c in Qc.items():
        if i == j:
            M[(i, i)] = M.get((i, i), 0)  # 2c x_i y_i, handled below
        else:
            M[(i, j)] = c; M[(j, i)] = c
    return M
