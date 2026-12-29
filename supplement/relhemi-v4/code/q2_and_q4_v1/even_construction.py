# Check: for N even, phi(u,u*) = <u, pi(u*)> with pi = multiplication by omega on F4^{N/2}
# gives a relative hemisystem: y = (-1)^phi on X satisfies S y = -(2^N+1) y.
import numpy as np, sys, itertools
N = int(sys.argv[1]); assert N % 2 == 0
# coordinates: v = (u_0..u_{N-1}, u*_0..u*_{N-1}); Q0 = <u,u*>, B((u,u*),(a,a*)) = <u,a*>+<u*,a>
# pi on F2^N: blocks [[0,1],[1,1]] (companion of x^2+x+1)
P = np.zeros((N,N),dtype=np.int64)
for i in range(N//2):
    P[2*i,2*i+1]=1; P[2*i+1,2*i]=1; P[2*i+1,2*i+1]=1
V = np.array(list(itertools.product([0,1],repeat=2*N)),dtype=np.int64)
U, Us = V[:,:N], V[:,N:]
Q0 = (U*Us).sum(1)%2
X = np.nonzero(Q0==1)[0]
phi = (U * ((Us @ P.T)%2)).sum(1)%2
y = 1-2*phi[X]
G = ((U[X] @ Us[X].T) + (Us[X] @ U[X].T))%2
S = 1-2*G; np.fill_diagonal(S,0)
r = S@y + (2**N+1)*y
print("N",N,"|X|",len(X),"residual max",np.abs(r).max(),"sum y",y.sum())
# Also check full bent property: Walsh-type symplectic transform of (-1)^phi equals 2^N (-1)^(phi+Q0)
Phi = 1-2*phi
Bfull = ((U @ Us.T) + (Us @ U.T))%2
F = (1-2*Bfull) @ Phi
print("bent twisted-self-dual:", np.array_equal(F, (2**N)*Phi*(1-2*Q0)))
