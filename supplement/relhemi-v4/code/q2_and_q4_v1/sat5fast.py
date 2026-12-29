"""5-adic test of 5-divisibility of the integral lattice L = ker(S + 65 I) ∩ Z^n for q = 4, N (S has two
eigenvalues lam1 = q^{N-1}-1 and lam2 = -(q^N+1)).  With T = lam1 I - S, T^2 = D T (D = lam1 - lam2):
  L_(p) = { T z / D : z in Z_(p)^n,  T z ≡ 0 mod p }   (p || D),
so  L mod p = span{ (T z_i / p) * (D/p)^{-1} mod p : z_i basis of ker(T mod p) } + im(T mod p).
L is p-divisible  <=>  this F_p-space is totally isotropic for the dot product."""
import numpy as np, re, sys, time
N = int(sys.argv[1]); p = 5; fn = f"q4mat{N}.g"
lam2 = -(4**N + 1); lam1 = 4**(N-1) - 1; D = lam1 - lam2
txt = open(fn).read()
rows = re.findall(r"\[([-0-9,\s]+)\]", txt.split(":=",1)[1])
M = np.array([[int(x) for x in r.split(",")] for r in rows], dtype=np.int64)   # M = S - lam2 I
n = M.shape[0]; S = M + lam2 * np.eye(n, dtype=np.int64)
T = lam1 * np.eye(n, dtype=np.int64) - S
assert D % p == 0 and (D // p) % p != 0
t0 = time.time()
# sanity: T^2 = D T  (check on a few random vectors)
rng = np.random.default_rng(1)
for _ in range(3):
    z = rng.integers(-3, 4, n); assert np.array_equal(T @ (T @ z), D * (T @ z))
def rref_mod(A, p):
    A = A.copy() % p; r = 0; piv = []; rows_, cols = A.shape
    for c in range(cols):
        nz = np.nonzero(A[r:, c])[0]
        if len(nz) == 0: continue
        i = r + nz[0]
        if i != r: A[[r, i]] = A[[i, r]]
        A[r] = (A[r] * pow(int(A[r, c]), p - 2, p)) % p
        col = A[:, c].copy(); col[r] = 0; nzr = np.nonzero(col)[0]
        if len(nzr): A[nzr] = (A[nzr] - np.outer(col[nzr], A[r])) % p
        piv.append(c); r += 1
        if r == rows_: break
    return A[:r], piv
R, piv = rref_mod(T, p)
free = [c for c in range(n) if c not in set(piv)]
Z = np.zeros((len(free), n), dtype=np.int64)            # kernel basis of T mod p (integer lifts in 0..p-1)
for j, f in enumerate(free):
    Z[j, f] = 1; Z[j, piv] = (-R[:, f]) % p
TZ = (Z @ T.T)                                           # rows: T z_j  (T symmetric)
assert np.all(TZ % p == 0)
inv = pow((D // p) % p, p - 2, p)
W = ((TZ // p) % p) * inv % p                            # (T z / p) * (D/p)^{-1} mod p
Y = np.vstack([W, R % p])                                # spanning set of L mod p (R spans row space of T mod p)
Yb, _ = rref_mod(Y, p)
G = (Yb @ Yb.T) % p
print(f"q=4 N={N}: n={n}, dim ker(T mod 5)={len(free)}, dim (L mod 5)={len(Yb)} (expected rank of L: multiplicity of {lam2}), Gram mod 5 all zero: {not G.any()}  ({time.time()-t0:.1f}s)")
