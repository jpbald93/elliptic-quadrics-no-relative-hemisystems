# Check the hyperbolic-plane splitting identities on random integer vectors of the eigenlattice.
import numpy as np, ast, sys, random
def setup(M):
    n = 1 << (2*M)
    Q = np.array([sum(((v>>(2*i))&1)&((v>>(2*i+1))&1) for i in range(M)) & 1 for v in range(n)])
    def B(a,b): return sum((((a>>(2*k))&1)&((b>>(2*k+1))&1)) ^ (((a>>(2*k+1))&1)&((b>>(2*k))&1)) for k in range(M)) & 1
    H = np.array([[1 - 2*B(a,b) for b in range(n)] for a in range(n)])
    return n, Q, H
for M in (3, 4):
    K = np.array(ast.literal_eval(open(f"K{M}.txt").read().replace("\n", "")))
    n, Q, H = setup(M); X = np.nonzero(Q == 1)[0]
    m, Qm, Hm = setup(M - 1)
    ok = True
    for trial in range(200):
        c = np.array([random.randint(-3, 3) for _ in range(len(K))])
        y = c @ K; f = np.zeros(n, dtype=np.int64); f[X] = y
        assert np.array_equal(H @ f, -(2**M) * f)            # F f = -2^M f on all of V
        # split off the plane spanned by coordinates 0,1 (e = bit0, e* = bit1, c = bits 0,1)
        # v = h + 4*v', h in {0,1,2,3} -> phi_h(v') = f(h + 4 v')
        ph = {h: np.array([f[h + 4*v] for v in range(m)]) for h in range(4)}
        Psi = ph[0] + ph[3]; u2 = ph[1] + ph[2]; s2 = ph[1] - ph[2]     # u2 = 2u, s2 = 2s
        g = 1 - 2*Qm
        c1 = np.array_equal(Hm @ Psi, -(2**(M-1)) * Psi)                 # F Psi = -2^{M-1} Psi
        c2 = np.array_equal(Hm @ (g * Psi), (2**(M-1)) * u2)             # F(g Psi) = 2^{M-1} * 2u
        c3 = np.array_equal(Hm @ s2, -(2**(M-1)) * s2) and not np.any(s2[Qm == 0])   # 2s in the sign space
        c4 = 2 * int(f @ f) == 3 * int(Psi @ Psi) + int(s2 @ s2)       # 2||f||^2 = 3||Psi||^2 + ||2s||^2
        c5 = int(f @ f) % 3 == 0
        if not (c1 and c2 and c3 and c4 and c5): ok = False; print("FAIL", M, c1, c2, c3, c4, c5); break
    print(f"M={M}: splitting identities and norm ≡ 0 mod 3 hold on 200 random lattice vectors: {ok}")
