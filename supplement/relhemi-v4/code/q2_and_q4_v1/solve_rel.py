import numpy as np, sys, time
from ortools.sat.python import cp_model
q, n = int(sys.argv[1]), int(sys.argv[2]); tl = float(sys.argv[3]) if len(sys.argv) > 3 else 60
O = np.load(f"O_{q}_{n}.npy"); A = np.load(f"A_{q}_{n}.npy")
N = len(O); c = q ** n + 1; rhs = c * q ** (n - 1) // 2
m = cp_model.CpModel()
x = [m.NewBoolVar(f"x{i}") for i in range(N)]
for i in range(N):
    nb = np.nonzero(A[i])[0]
    m.Add(sum(x[j] for j in nb) + c * x[i] == rhs)
m.Add(sum(x) == N // 2)
m.Add(x[0] == 1)
s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = tl; s.parameters.num_workers = 2
t0 = time.time(); st = s.Solve(m)
print(q, n, s.StatusName(st), f"{time.time()-t0:.1f}s")
if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
    R = np.array([s.Value(v) for v in x]); np.save(f"R_{q}_{n}.npy", R)
    # verify criterion
    lhs = A @ R + c * R
    print("check:", set(lhs.tolist()), R.sum())
