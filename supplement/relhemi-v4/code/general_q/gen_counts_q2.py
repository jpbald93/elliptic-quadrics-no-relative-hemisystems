#!/usr/bin/env python3
"""Non-vacuity check for the hypotheses of RelHemi.no_relative_hemisystem (Lean) at N = 3:
the generators (totally singular 3-spaces) of Q^-(7,2): QE(w,a,b) = Q_3(w) + a^2 + ab + b^2,
intersected with O = {b = 1 points on the quadric}, satisfy
  h0: every point of O lies on (2^N+1) g1 generators,   h1: every collinear pair on g1,
  h2: no generator contains two distinct non-collinear points of O,
with g1 = 5, and every generator not contained in Pi meets O in 2^(N-1) = 4 points."""
import itertools
N = 3
n = 2 * N + 2
def QE(x):
    w, a, b = x[:2 * N], x[2 * N], x[2 * N + 1]
    s = 0
    for i in range(N):
        s ^= w[2 * i] & w[2 * i + 1]
    return s ^ (a & a) ^ (a & b) ^ (b & b)
def BE(x, y):
    s = 0
    for i in range(N):
        s ^= (x[2 * i] & y[2 * i + 1]) ^ (x[2 * i + 1] & y[2 * i])
    a, b, a2, b2 = x[2 * N], x[2 * N + 1], y[2 * N], y[2 * N + 1]
    return s ^ (a & b2) ^ (b & a2)
vecs = [v for v in itertools.product((0, 1), repeat=n) if any(v)]
sing = [v for v in vecs if QE(v) == 0]
add = lambda x, y: tuple(i ^ j for i, j in zip(x, y))
# enumerate totally singular 3-spaces as sets of 7 nonzero vectors
gens = set()
for x in sing:
    for y in sing:
        if y <= x or BE(x, y): continue
        xy = add(x, y)
        for z in sing:
            if z in (x, y, xy) or BE(x, z) or BE(y, z): continue
            S = frozenset([x, y, xy, z, add(x, z), add(y, z), add(xy, z)])
            gens.add(S)
gens = list(gens)
print("generators:", len(gens))
O = [v for v in sing if v[-1] == 1]
print("|O| =", len(O))
GO = [frozenset(p for p in G if p[-1] == 1) for G in gens]
notPi = [g for g in GO if g]
assert all(len(g) == 2 ** (N - 1) for g in notPi)
from collections import Counter
through = Counter(p for g in notPi for p in g)
pairs = Counter(frozenset((p, r)) for g in notPi for p in g for r in g if p < r)
g0s = set(through[p] for p in O)
adj = lambda p, r: p != r and BE(p, r) == 0
g1s = set(pairs[frozenset((p, r))] for p in O for r in O if adj(p, r))
h2 = all(pairs[frozenset((p, r))] == 0 for p in O for r in O if p != r and not adj(p, r))
print("points-per-generator (not in Pi):", 2 ** (N - 1), " g0 values:", g0s, " g1 values:", g1s, " h2:", h2)
assert g0s == {45} and g1s == {5} and h2 and 45 == (2 ** N + 1) * 5
print("OK: hypotheses h0, h1, h2 hold with g1 = 5, g0 = (2^3+1)*5 = 45")
