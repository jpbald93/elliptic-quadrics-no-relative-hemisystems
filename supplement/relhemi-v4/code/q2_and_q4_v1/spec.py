import numpy as np, re
txt = open("q4mat3.g").read()
rows = re.findall(r"\[([-0-9,\s]+)\]", txt.split(":=",1)[1])
M = np.array([[int(x) for x in r.split(",")] for r in rows], dtype=np.int64)
S = M - 65 * np.eye(M.shape[0], dtype=np.int64)
ev = np.linalg.eigvalsh(S.astype(float))
vals, cnt = np.unique(np.round(ev, 4), return_counts=True)
print(list(zip(vals.tolist(), cnt.tolist())))
