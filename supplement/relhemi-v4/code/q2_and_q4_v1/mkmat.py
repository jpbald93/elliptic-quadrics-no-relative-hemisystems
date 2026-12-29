# Write S + (2^M+1) I (integer matrix on X_M) in GAP format.
import sys, numpy as np
M = int(sys.argv[1]); n = 1 << (2*M)
def Q(v): return sum(((v>>(2*i))&1)&((v>>(2*i+1))&1) for i in range(M)) & 1
def B(a,b): return sum((((a>>(2*k))&1)&((b>>(2*k+1))&1)) ^ (((a>>(2*k+1))&1)&((b>>(2*k))&1)) for k in range(M)) & 1
X = [v for v in range(n) if Q(v)]
rows = []
for a in X:
    rows.append([ (2**M + 1) if a == b else (1 - 2*B(a,b)) for b in X ])
with open(f"mat{M}.g", "w") as f:
    f.write("A := [" + ",\n".join("[" + ",".join(map(str, r)) + "]" for r in rows) + "];;\n")
print(M, len(X))
