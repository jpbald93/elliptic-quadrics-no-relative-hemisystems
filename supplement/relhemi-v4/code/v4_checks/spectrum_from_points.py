#!/usr/bin/env python3
"""Independent check (draft v4): build Q^-(2N+1,q) from its projective points, take the points outside a
hyperplane P^perp (P nonsingular), and compare the spectrum of the collinearity graph with Theorem 1.7.
usage: spectrum_from_points.py e,N,alt [...]   (q = 2^e; alt = 1 uses a randomly chosen nonsingular point P)
"""
import sys, itertools, numpy as np
from collections import Counter
def field(m):
    polys={1:0b11,2:0b111,3:0b1011,4:0b10011}
    q=1<<m; poly=polys[m]
    def mul(a,b):
        r=0
        while b:
            if b&1: r^=a
            b>>=1; a<<=1
            if a&q: a^=poly
        return r
    T=[[mul(a,b) for b in range(q)] for a in range(q)]
    return q,T
def run(m,N,use_alt=False):
    q,T=field(m)
    def tr(a):
        t=0;y=a
        for _ in range(m): t^=y; y=T[y][y]
        return t
    delta=next(c for c in range(q) if tr(c)==1)
    n=2*N+2
    # form: sum x_{2i}x_{2i+1} (i<N) + a^2+ab+delta b^2 ; coordinates interleaved (different from paper's (u,u*))
    def Qf(x):
        s=0
        for i in range(N): s^=T[x[2*i]][x[2*i+1]]
        a,b=x[2*N],x[2*N+1]
        return s^T[a][a]^T[a][b]^T[delta][T[b][b]]
    def Bf(x,y):
        s=0
        for i in range(N): s^=T[x[2*i]][y[2*i+1]]^T[x[2*i+1]][y[2*i]]
        return s^T[x[2*N]][y[2*N+1]]^T[x[2*N+1]][y[2*N]]
    # projective points: first nonzero coord = 1
    pts=[]
    for x in itertools.product(range(q),repeat=n):
        nz=next((c for c in x if c),None)
        if nz==1 and Qf(x)==0: pts.append(x)
    assert len(pts)==(q**(N+1)+1)*(q**N-1)//(q-1), len(pts)
    # hyperplane = P^perp for a nonsingular point P
    if use_alt:
        import random; random.seed(5)
        while True:
            P=tuple(random.randrange(q) for _ in range(n))
            if Qf(P)!=0: break
    else:
        P=tuple([0]*(2*N)+[1,0])
    O=[x for x in pts if Bf(P,x)!=0]
    v=len(O); assert v==q**N*(q**N-1), v
    A=np.zeros((v,v),dtype=np.int64)
    for i in range(v):
        for j in range(i+1,v):
            if Bf(O[i],O[j])==0: A[i,j]=A[j,i]=1
    k=(q**N+1)*(q**(N-1)-1)
    assert (A.sum(1)==k).all()
    ev=np.linalg.eigvalsh(A.astype(float))
    spec=Counter(int(round(e)) for e in ev)
    assert max(abs(ev-np.round(ev)))<1e-6
    pred=Counter()
    pred[k]+=1
    pred[q**(N-1)-1]+= q*(q**(2*N)-1)//(2*(q+1)) + (q-2)*(q**(2*N)-1)//(2*(q-1))
    pred[2*q**(N-1)-q**N-1]+= (q**N-1)*(q**N-q+2)//(2*(q-1))-1
    pred[-(q**N+1)]+= (q**N-1)*(q**N-q)//(2*(q+1))
    pred={a:b for a,b in pred.items() if b}
    print(f"q={q} N={N} alt={use_alt} |O|={v} k={k} spectrum match: {dict(spec)==pred}", dict(sorted(spec.items())))
for a in sys.argv[1:]:
    m,N,alt=a.split(','); run(int(m),int(N),alt=='1')
