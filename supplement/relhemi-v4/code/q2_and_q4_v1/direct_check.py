"""Definition-level check of the reduction for N = 2 and N = 4:
build Q^-(2N+1,2) in coordinates (w, a, b), w in F_2^{2N}, Q = Q_N(w) + a^2 + ab + b^2, Pi = {b = 0};
enumerate all generators (totally singular N-spaces); take R from the explicit construction
y(u,u*) = (-1)^{u . pi(u*)}  (pi^2+pi+1 = 0),  R = {(w,a,1): (-1)^a y(w) = 1};
verify that every generator not contained in Pi meets R in exactly 2^{N-2} points.
Also checks that the y used satisfies S y = -(2^N+1) y."""
import itertools, sys, numpy as np
N = int(sys.argv[1]); assert N % 2 == 0
D = 2 * N + 2
def Q(v):  # v: tuple of D bits; w = v[:2N] as pairs (x_i, y_i); a = v[2N], b = v[2N+1]
    s = 0
    for i in range(N): s ^= v[2*i] & v[2*i+1]
    a, b = v[2*N], v[2*N+1]
    return s ^ a ^ (a & b) ^ b     # a^2 = a, b^2 = b over F_2
def Bf(u, v): return Q(tuple(x ^ y for x, y in zip(u, v))) ^ Q(u) ^ Q(v)
pts = [v for v in itertools.product((0, 1), repeat=D) if any(v) and Q(v) == 0]
idx = {v: i for i, v in enumerate(pts)}
print("points of Q^-(%d,2):" % (2*N+1), len(pts))
add = lambda u, v: tuple(x ^ y for x, y in zip(u, v))
# enumerate totally singular subspaces by increasing dimension, as frozensets of points
cur = {frozenset([p]) for p in pts}
for dim in range(2, N + 1):
    nxt = set()
    for S in cur:
        Sl = list(S)
        for p in pts:
            if p in S: continue
            if all(Bf(p, s) == 0 for s in Sl):
                new = set(Sl) | {p} | {add(p, s) for s in Sl}
                nxt.add(frozenset(new))
    cur = nxt
    print("totally singular subspaces of vector dim", dim, ":", len(cur))
gens = cur
# explicit y on X_N: coordinates w = (x_1,y_1,...,x_N,y_N); u = (x_i), u* = (y_i)
def pi(v):  # blocks of companion matrix of t^2+t+1 on consecutive pairs of coordinates
    out = []
    for j in range(0, N, 2):
        a0, a1 = v[j], v[j+1]
        out += [a1, a0 ^ a1]
    return tuple(out)
def yfun(w):
    u = tuple(w[2*i] for i in range(N)); us = tuple(w[2*i+1] for i in range(N))
    return -1 if sum(a & b for a, b in zip(u, pi(us))) % 2 else 1
X = [w for w in itertools.product((0, 1), repeat=2*N) if sum(w[2*i] & w[2*i+1] for i in range(N)) % 2]
Bw = lambda w, v: sum((w[2*i] & v[2*i+1]) ^ (w[2*i+1] & v[2*i]) for i in range(N)) % 2
y = np.array([yfun(w) for w in X])
S = np.array([[0 if a == b else (1 - 2 * Bw(a, b)) for b in X] for a in X])
print("S y = -(2^N+1) y :", np.array_equal(S @ y, -(2**N + 1) * y))
R = {v for v in pts if v[2*N+1] == 1 and ((-1) ** v[2*N]) * yfun(v[:2*N]) == 1}
counts = {}
for G in gens:
    outside = [p for p in G if p[2*N+1] == 1]
    if not outside: continue
    k = sum(1 for p in outside if p in R)
    counts[(len(outside), k)] = counts.get((len(outside), k), 0) + 1
print("(|G minus Pi|, |G ∩ R|) : number of generators ->", counts, " expected |G ∩ R| =", 2**(N-2))
