# Reduced signed matrix S4 for relative hemisystems of Q^-(2N+1,4) w.r.t. Q(2N,4):
# X4 = {w in F4^{2N} : Tr(Q0(w)) = 1},  S4(w,w') = +1 if beta = 0, -1 if beta = 1, else 0,
# beta = B0(w,w') + a0(w) + a0(w'),  a0(w) a root of a^2 + a = Q0(w) + delta.
# Relative hemisystems  <->  y in {±1}^X4 with S4 y = -(4^N+1) y.
import sys, itertools, numpy as np
N = int(sys.argv[1])
# F4 = {0,1,2,3} with 2 = w, 3 = w^2 = w+1 ; addition = XOR
MUL = [[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]]
def mul(a,b): return MUL[a][b]
def tr(a): return 0 if a in (0,1) else 1          # Tr_{F4/F2}: Tr(w) = w + w^2 = 1
delta = 2                                          # Tr(delta) = 1
vecs = list(itertools.product(range(4), repeat=2*N))
def Q0(v):
    s = 0
    for i in range(N): s ^= mul(v[2*i], v[2*i+1])
    return s
def B0(v, u):
    s = 0
    for i in range(N): s ^= mul(v[2*i], u[2*i+1]) ^ mul(v[2*i+1], u[2*i])
    return s
X = [v for v in vecs if tr(Q0(v)) == 1]
def a0(v):
    t = Q0(v) ^ delta                              # in {0,1}
    return 0 if t == 0 else 2                      # a^2+a = 0 -> a=0 ; = 1 -> a = w
A0 = [a0(v) for v in X]
n = len(X)
S = np.zeros((n, n), dtype=np.int64)
for i in range(n):
    for j in range(n):
        if i == j: continue
        beta = B0(X[i], X[j]) ^ A0[i] ^ A0[j]
        if beta == 0: S[i, j] = 1
        elif beta == 1: S[i, j] = -1
lam = -(4**N + 1)
ev = np.linalg.eigvalsh(S.astype(float))
mult = int(np.sum(np.abs(ev - lam) < 1e-6))
print("N", N, "|X4|", n, "symmetric", np.array_equal(S, S.T), "multiplicity of", lam, ":", mult, " |X4| mod 5 =", n % 5)
M = S - lam * np.eye(n, dtype=np.int64)
with open(f"q4mat{N}.g", "w") as f:
    f.write("A := [" + ",\n".join("[" + ",".join(map(str, r)) + "]" for r in M.tolist()) + "];;\n")
