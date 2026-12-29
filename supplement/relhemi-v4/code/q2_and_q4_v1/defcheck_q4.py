# Definition-level check for q=4, N=2: R from a ±1 solution y of S4 y = -17 y must meet every
# line of Q^-(5,4) not contained in Pi in exactly 2 of its 4 points outside Pi.
import itertools, numpy as np, re
from ortools.sat.python import cp_model
MUL = [[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]]
INV = {1:1, 2:3, 3:2}
def mul(a,b): return MUL[a][b]
N = 2; delta = 2
def Q0(w): return mul(w[0], w[1]) ^ mul(w[2], w[3])
def Q(v):  # v = (w0,w1,w2,w3,a,b)
    a, b = v[4], v[5]
    return Q0(v[:4]) ^ mul(a, a) ^ mul(a, b) ^ mul(delta, mul(b, b))
def tr(x): return 0 if x in (0, 1) else 1
X = [w for w in itertools.product(range(4), repeat=4) if tr(Q0(w)) == 1]
def a0(w): return 0 if (Q0(w) ^ delta) == 0 else 2
# rebuild S4 + 17 I exactly as buildq4.py and solve for y
def B0(v, u): return mul(v[0], u[1]) ^ mul(v[1], u[0]) ^ mul(v[2], u[3]) ^ mul(v[3], u[2])
n = len(X); A0 = [a0(w) for w in X]
S = np.zeros((n, n), dtype=np.int64)
for i in range(n):
    for j in range(n):
        if i != j:
            beta = B0(X[i], X[j]) ^ A0[i] ^ A0[j]
            S[i, j] = 1 if beta == 0 else (-1 if beta == 1 else 0)
m = cp_model.CpModel(); bv = [m.NewBoolVar("") for _ in range(n)]
for i in range(n):
    m.Add(sum(int(S[i, j]) * (1 - 2 * bv[j]) for j in range(n) if S[i, j]) == -17 * (1 - 2 * bv[i]))
sol = cp_model.CpSolver(); sol.parameters.max_time_in_seconds = 60; assert sol.Solve(m) in (cp_model.OPTIMAL, cp_model.FEASIBLE)
y = {X[i]: 1 - 2 * sol.Value(bv[i]) for i in range(n)}
# projective points of Q^-(5,4)
def normalize(v):
    for x in v:
        if x:
            c = INV[x]; return tuple(mul(c, t) for t in v)
pts = sorted({normalize(v) for v in itertools.product(range(4), repeat=6) if any(v) and Q(v) == 0})
print("points of Q^-(5,4):", len(pts))
def inR(p):  # p normalized; outside Pi means b != 0 -> rescale to b = 1
    b = p[5]; c = INV[b]; v = tuple(mul(c, t) for t in p)   # now b = 1
    w, a = v[:4], v[4]
    s = y[w] if a == a0(w) else -y[w]
    assert a in (a0(w), a0(w) ^ 1)
    return s == 1
def Bf(u, v): return Q(tuple(x ^ z for x, z in zip(u, v))) ^ Q(u) ^ Q(v)
lines = set()
for i, p in enumerate(pts):
    for r in pts[i+1:]:
        if Bf(p, r) == 0:
            L = frozenset(normalize(tuple(mul(s, x) ^ mul(t, z) for x, z in zip(p, r)))
                          for s in range(4) for t in range(4) if (s, t) != (0, 0))
            lines.add(L)
print("lines (generators):", len(lines))
stats = {}
for L in lines:
    out = [p for p in L if p[5] != 0]
    if not out: continue
    k = sum(1 for p in out if inR(p))
    stats[(len(out), k)] = stats.get((len(out), k), 0) + 1
print("(points outside Pi, points in R): count ->", stats, "  expected (4, 2) only")
