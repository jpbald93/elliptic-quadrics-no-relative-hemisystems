# Positive control for the q=4 reduction: Q^-(5,4) has relative hemisystems (Penttila-Williford),
# so S4 (N=2) must have a ±1 eigenvector for -17.  Also confirm the full A_O model by lifting.
import numpy as np, re, time
from ortools.sat.python import cp_model
txt = open("q4mat2.g").read()
rows = re.findall(r"\[([-0-9,\s]+)\]", txt.split(":=",1)[1])
M = np.array([[int(x) for x in r.split(",")] for r in rows], dtype=np.int64)  # M = S4 + 17 I
n = len(M)
m = cp_model.CpModel(); b = [m.NewBoolVar("") for _ in range(n)]
for i in range(n):
    m.Add(sum(int(M[i, j]) * (1 - 2 * b[j]) for j in range(n) if M[i, j]) == 0)
m.Add(b[0] == 0)
s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = 60; s.parameters.num_workers = 2
st = s.Solve(m); print("q=4 N=2 (Q^-(5,4)):", s.StatusName(st))
if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
    y = np.array([1 - 2 * s.Value(v) for v in b]); print("verified S4 y = -17 y:", np.array_equal(M @ y, 0 * y))
