### Problem 1.1

Let \(q\) be an even prime power, let \(n\ge 2\) be an integer, let
\[
\mathcal E=\mathcal Q^-(4n-1,q)
\]
be an elliptic quadric in \(\mathrm{PG}(4n-1,q)\), and let
\(\mathcal Q=\mathcal Q(4n-2,q)\) be a non-degenerate parabolic hyperplane section of \(\mathcal E\).

Does there exist a relative hemisystem of \(\mathcal E\) with respect to \(\mathcal Q\), that is, a subset
\[
\mathcal R\subseteq\mathcal E\setminus\mathcal Q
\]
such that, for every generator \(G\) of \(\mathcal E\) not contained in \(\mathcal Q\),
\[
|\mathcal R\cap G|=\frac12|G\setminus\mathcal Q|?
\]
Here a generator is a maximal totally singular projective subspace of the quadric.

-- AMBIGUOUS: The question does not explicitly distinguish between existence for at least one admissible pair \((q,n)\) and existence for every admissible pair \((q,n)\).

### Theorem 1.2

Let \(q\) be an even prime power and let \(N\ge1\) be an odd integer. Let
\[
\mathcal E=\mathcal Q^-(2N+1,q)
\]
be an elliptic quadric and let \(\mathcal Q=\mathcal Q(2N,q)\) be any non-degenerate parabolic hyperplane section of \(\mathcal E\).

There is no subset
\[
\mathcal R\subseteq\mathcal E\setminus\mathcal Q
\]
such that every generator \(G\) of \(\mathcal E\) not contained in \(\mathcal Q\) satisfies
\[
|\mathcal R\cap G|=\frac12|G\setminus\mathcal Q|.
\]

Equivalently, for every even prime power \(q\) and every integer \(n\ge1\), the elliptic quadric
\[
\mathcal Q^-(4n-1,q)
\]
has no relative hemisystem with respect to any non-degenerate parabolic hyperplane section.

### Corollary 1.3

Let \(q\) be a prime power. For an elliptic quadric \(\mathcal E\) with a non-degenerate parabolic hyperplane section \(\mathcal Q\), call a subset
\[
\mathcal R\subseteq\mathcal E\setminus\mathcal Q
\]
a relative \(m\)-ovoid if
\[
|\mathcal R\cap G|=m
\]
for every generator \(G\) of \(\mathcal E\) not contained in \(\mathcal Q\). Such a subset is nontrivial if it is neither empty nor equal to \(\mathcal E\setminus\mathcal Q\), and it is a relative hemisystem if
\[
|\mathcal R|=\frac12|\mathcal E\setminus\mathcal Q|.
\]

1. For every integer \(n\ge1\), the elliptic quadric
   \[
   \mathcal Q^-(4n-1,q)
   \]
   has no nontrivial relative \(m\)-ovoid, for any integer \(m\), with respect to any non-degenerate parabolic hyperplane section.

2. For every integer \(N\ge2\), the elliptic quadric
   \[
   \mathcal Q^-(2N+1,q)
   \]
   admits a relative hemisystem with respect to a non-degenerate parabolic hyperplane section if and only if both \(q\) and \(N\) are even.

### Theorem 1.4

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\) be an integer. Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
and define
\[
Q_N(u,u^*)=u\cdot u^*,
\]
\[
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v.
\]
Let \(\operatorname{Tr}\colon\mathbb F_q\to\mathbb F_2\) be the absolute trace and put
\[
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]

Fix \(\delta\in\mathbb F_q\) with \(\operatorname{Tr}\delta=1\), and choose a function \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta
\qquad(w\in X).
\]
For \(w,v\in X\), put
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v).
\]
Define the \(X\times X\) matrix \(S_q\) by
\[
(S_q)_{w,v}=
\begin{cases}
0,&w=v,\\
(-1)^{\beta(w,v)},&
w\ne v,\ \beta(w,v)\in\mathbb F_2,\\
0,&w\ne v,\ \beta(w,v)\notin\mathbb F_2.
\end{cases}
\]

Then every integer-valued vector \(y\in\mathbb Z^X\) satisfying
\[
S_qy=-(q^N+1)y
\]
also satisfies
\[
\boxed{\|y\|^2=\sum_{w\in X}y(w)^2\equiv0\pmod{q+1}.}
\]

### Corollary 1.5

Let \(q\) be an even prime power and let \(N\ge2\) be an even integer. Let
\[
\mathcal E=\mathcal Q^-(2N+1,q)
\]
be an elliptic quadric and let \(\mathcal Q=\mathcal Q(2N,q)\) be a non-degenerate parabolic hyperplane section.

Suppose that
\[
\mathcal R,\mathcal R'\subseteq\mathcal E\setminus\mathcal Q
\]
are relative hemisystems with respect to the same \(\mathcal Q\); thus, for every generator \(G\) of \(\mathcal E\) not contained in \(\mathcal Q\),
\[
|\mathcal R\cap G|
=
|\mathcal R'\cap G|
=
\frac12|G\setminus\mathcal Q|.
\]

Then
\[
\boxed{|\mathcal R\cap\mathcal R'|\equiv0\pmod{q+1}.}
\]

In particular, for every collineation \(g\) of \(\mathcal E\) stabilising \(\mathcal Q\),
\[
|\mathcal R\cap\mathcal R^g|\equiv0\pmod{q+1},
\qquad
\mathcal R^g=\{P^g:P\in\mathcal R\}.
\]

For the involution \(\iota\) given in the coordinate model
\[
Q(w,a,b)=Q_N(w)+a^2+ab+\delta b^2,
\qquad \mathcal Q=\mathcal E\cap\{b=0\},
\]
by
\[
\iota(w,a,b)=(w,a+b,b),
\]
where \(Q_N(u,u^*)=u\cdot u^*\) and \(\operatorname{Tr}\delta=1\), the stronger equality
\[
|\mathcal R\cap\mathcal R^\iota|=0
\]
is the result cited from \([{\rm CP},\text{ Corollary }2.6]\).

### Theorem 1.6

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\qquad Q_N(u,u^*)=u\cdot u^*,
\]
and let
\[
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v.
\]
Write
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\qquad
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\},
\]
where \(\operatorname{Tr}\) is the absolute trace to \(\mathbb F_2\).

Choose \(\delta,c_0\in\mathbb F_q\) with
\[
\operatorname{Tr}\delta=\operatorname{Tr}c_0=1
\]
and a function \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Put
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v),
\]
and define \(S_q\) by its zero diagonal and, for \(w\ne v\),
\[
(S_q)_{w,v}=
\begin{cases}
(-1)^{\beta(w,v)},&\beta(w,v)\in\mathbb F_2,\\
0,&\beta(w,v)\notin\mathbb F_2.
\end{cases}
\]

For \(r\in\mathbb F_q\), define
\[
\kappa_r=c_0+r+r^2,\qquad
t_r=\kappa_r^{-1}
\begin{pmatrix}
r^2&c_0^2\\
1&r^2+1
\end{pmatrix},
\]
and let
\[
T=\{I_2\}\cup\{t_r:r\in\mathbb F_q\}
\le\mathrm{SL}(2,q).
\]

Define the partial Fourier transform by
\[
(\mathcal Ff)(u,\widehat u)
=
\sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*).
\]
For \(g\in\mathrm{SL}(2,q)\), define
\[
(R_g\Phi)(M)=\Phi(Mg),
\qquad
\omega(g)=\mathcal F^{-1}R_g\mathcal F,
\]
where \(M=(u\mid\widehat u)\) is an \(N\times2\) matrix over \(\mathbb F_q\).

Identify \(\mathbb C^X\) with the functions on \(V\) vanishing outside \(X\). Let \(P\) be the orthogonal projection of \(\mathbb C^X\) onto
\[
\{f\in\mathbb C^X:\omega(t)f=f\text{ for all }t\in T\},
\]
equivalently the restriction to \(\mathbb C^X\) of
\[
\Pi_T=\frac1{q+1}\sum_{t\in T}\omega(t).
\]
Let
\[
D=\operatorname{diag}\bigl(\psi(c_0a_0(w))\bigr)_{w\in X}.
\]

Then, with \(I\) denoting the identity on \(\mathbb C^X\),
\[
\boxed{D(S_q+I)D=q^{N-1}\bigl(I-(q+1)P\bigr).}
\]

### Theorem 1.7

Let \(q\) be an even prime power and let \(N\ge2\) be an integer. Let
\[
\mathcal E=\mathcal Q^-(2N+1,q)
\]
be an elliptic quadric, let \(\mathcal Q=\mathcal Q(2N,q)\) be a non-degenerate parabolic hyperplane section, and put
\[
\mathcal O=\mathcal E\setminus\mathcal Q.
\]

Let \(\Gamma\) be the graph with vertex set \(\mathcal O\) in which two vertices are adjacent if and only if they are distinct and collinear on \(\mathcal E\). Let \(A\) be its adjacency matrix.

Then \(\Gamma\) is regular of valency
\[
k=(q^N+1)(q^{N-1}-1),
\]
and the complete spectrum of \(A\), including multiplicities, is
\[
\begin{array}{c|c}
\text{Eigenvalue}&\text{Multiplicity}\\ \hline
k&1\\[3pt]
q^{N-1}-1&
\displaystyle
\frac{q(q^{2N}-1)}{2(q+1)}
+
\frac{(q-2)(q^{2N}-1)}{2(q-1)}
\\[8pt]
2q^{N-1}-q^N-1&
\displaystyle
\frac{(q^N-1)(q^N-q+2)}{2(q-1)}-1
\\[8pt]
-(q^N+1)&
\displaystyle
\frac{(q^N-1)(q^N-q)}{2(q+1)}.
\end{array}
\]

In the coordinate model
\[
Q(w,a,b)=Q_N(w)+a^2+ab+\delta b^2,
\qquad
\mathcal Q=\mathcal E\cap\{b=0\},
\]
where \(Q_N(u,u^*)=u\cdot u^*\) and \(\operatorname{Tr}\delta=1\), let
\[
\iota(w,a,b)=(w,a+b,b).
\]

The two summands in the multiplicity of \(q^{N-1}-1\) are respectively the dimensions of the \(\iota\)-odd and \(\iota\)-even parts of that eigenspace, where a function \(f\) is \(\iota\)-odd or \(\iota\)-even according as
\[
f(P^\iota)=-f(P)
\quad\text{or}\quad
f(P^\iota)=f(P).
\]

For \(q=2\), the \(\iota\)-even component of this eigenspace is zero, the second summand in its multiplicity vanishes, and the third listed eigenvalue is \(-1\).

### Proposition 2.1

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Let
\[
\mathcal E=\mathcal Q^-(2N+1,q)
\]
be an elliptic quadric with non-degenerate parabolic hyperplane section
\(\mathcal Q=\mathcal Q(2N,q)\), and put
\[
\mathcal O=\mathcal E\setminus\mathcal Q.
\]

Let \(A\) be the \(\mathcal O\times\mathcal O\) matrix defined by
\[
A_{P,P'}=
\begin{cases}
1,&P\ne P'\text{ and }P,P'\text{ are collinear on }\mathcal E,\\
0,&\text{otherwise}.
\end{cases}
\]

For every subset \(\mathcal R\subseteq\mathcal O\), define
\[
\sigma=2\mathbf1_{\mathcal R}-\mathbf1,
\]
where \(\mathbf1_{\mathcal R}\) is the indicator of \(\mathcal R\) and \(\mathbf1\) is the constant-one vector on \(\mathcal O\).

Then the following conditions are equivalent:

1. \(\mathcal R\) is a relative hemisystem with respect to \(\mathcal Q\), meaning that
   \[
   |\mathcal R\cap G|=\frac12|G\setminus\mathcal Q|
   \]
   for every generator \(G\) of \(\mathcal E\) not contained in \(\mathcal Q\).

2. The vector \(\sigma\) satisfies
   \[
   \boxed{A\sigma=-(q^N+1)\sigma.}
   \]

### Proposition 2.2

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v.
\]
Choose \(\delta\in\mathbb F_q\) of absolute trace \(1\), and let
\[
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]
Choose \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]

Let \(\mathcal E\) be the projective quadric defined by
\[
Q(w,a,b)=Q_N(w)+a^2+ab+\delta b^2=0,
\]
and put
\[
\mathcal Q=\mathcal E\cap\{b=0\},\qquad
\mathcal O=\mathcal E\setminus\mathcal Q.
\]
Identify the points of \(\mathcal O\) with pairs \((w,\varepsilon)\in X\times\mathbb F_2\) through
\[
(w,\varepsilon)\longleftrightarrow
\langle(w,a_0(w)+\varepsilon,1)\rangle.
\]

Let \(A\) be the collinearity matrix on \(\mathcal O\), with zero diagonal, and let \(\iota\) be the involution induced by
\[
(w,a,b)\longmapsto(w,a+b,b).
\]
Thus \(\iota\) interchanges \((w,0)\) and \((w,1)\).

Put
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v),
\]
and define \(S_q\) to have zero diagonal and, for \(w\ne v\),
\[
(S_q)_{w,v}=
\begin{cases}
(-1)^{\beta(w,v)},&\beta(w,v)\in\mathbb F_2,\\
0,&\beta(w,v)\notin\mathbb F_2.
\end{cases}
\]
Let \(|S_q|\) denote the entrywise absolute value of \(S_q\).

Then:

1. The matrix \(A\) commutes with the permutation matrix induced by \(\iota\).

2. For every \(\iota\)-odd function
   \[
   \sigma(w,\varepsilon)=(-1)^\varepsilon y(w),
   \qquad y\in\mathbb C^X,
   \]
   one has
   \[
   (A\sigma)(w,\varepsilon)
   =
   (-1)^\varepsilon(S_qy)(w).
   \]

3. For every \(\iota\)-even function
   \[
   \sigma(w,\varepsilon)=s(w),
   \qquad s\in\mathbb C^X,
   \]
   one has
   \[
   (A\sigma)(w,\varepsilon)
   =
   (|S_q|s)(w).
   \]

### Lemma 2.3

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
V=\mathbb F_q^N\oplus\mathbb F_q^N,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and let
\[
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\},
\]
where \(\operatorname{Tr}\) is the absolute trace.

Choose \(\delta\in\mathbb F_q\) with \(\operatorname{Tr}\delta=1\) and a function \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Define the matrix \(|S_q|\) by
\[
(|S_q|)_{w,v}=
\begin{cases}
1,&w\ne v,\ B(w,v)+a_0(w)+a_0(v)\in\mathbb F_2,\\
0,&\text{otherwise}.
\end{cases}
\]

Then
\[
\boxed{|X|=\frac{q^N(q^N-1)}2,}
\]
and every row of \(|S_q|\) has the same sum
\[
\boxed{k=(q^N+1)(q^{N-1}-1).}
\]
Explicitly,
\[
\sum_{v\in X}(|S_q|)_{w,v}
=(q^N+1)(q^{N-1}-1)
\qquad(w\in X).
\]

### Lemma 3.1

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and define
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\]
where \(\operatorname{Tr}\) is the absolute trace.

Define
\[
\mathcal F\colon\mathbb C^V\longrightarrow\mathbb C^{U\times U}
\]
by
\[
(\mathcal Ff)(u,\widehat u)
=
\sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*).
\]
For
\[
g=\begin{pmatrix}a&b\\c&d\end{pmatrix}
\in\mathrm{SL}(2,q),
\]
define
\[
(R_g\Phi)(u,\widehat u)
=
\Phi(au+c\widehat u,bu+d\widehat u)
\]
and
\[
\omega(g)=\mathcal F^{-1}R_g\mathcal F.
\]
For \(x\in\mathbb F_q\), put
\[
n(x)=\begin{pmatrix}1&x\\0&1\end{pmatrix}.
\]

Then:

1. The map
   \[
   \omega\colon\mathrm{SL}(2,q)\longrightarrow
   \mathrm{GL}(\mathbb C^V)
   \]
   is a representation, and for every \(g\in\mathrm{SL}(2,q)\),
   \[
   \omega(g)^\top=\omega(g^{-1}).
   \]

2. For every \(x\in\mathbb F_q\), \(f\in\mathbb C^V\), and \(w\in V\),
   \[
   (\omega(n(x))f)(w)
   =
   \psi(xQ_N(w))f(w).
   \]

3. For every
   \[
   g=\begin{pmatrix}a&b\\c&d\end{pmatrix}
   \in\mathrm{SL}(2,q)
   \quad\text{with }c\ne0
   \]
   and all \(w,v\in V\),
   \[
   \boxed{
   \omega(g)_{w,v}
   =
   q^{-N}\psi\!\left(
   c^{-1}\bigl(aQ_N(w)+B(w,v)+dQ_N(v)\bigr)
   \right).
   }
   \]

### Remark 3.2

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\qquad Q_N(u,u^*)=u\cdot u^*,
\]
and let
\[
\psi(x)=(-1)^{\operatorname{Tr}x}.
\]
Define
\[
(\mathcal Ff)(u,\widehat u)
=
\sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*)
\]
and, for \(g\in\mathrm{SL}(2,q)\),
\[
(R_g\Phi)(M)=\Phi(Mg),
\qquad
\omega(g)=\mathcal F^{-1}R_g\mathcal F,
\]
where \(M=(u\mid\widehat u)\in\operatorname{Mat}_{N\times2}(\mathbb F_q)\).

The representation \(\omega\) is the characteristic-\(2\) analogue of the Weil representation attached to the dual pair
\[
\mathrm{SL}(2,q)\times\mathrm O^+(2N,q).
\]
The cited standard reference \([{\rm G}]\) treats symplectic groups in odd characteristic. The paper uses no properties of this representation beyond those stated in Lemma 3.1.

For every subgroup \(T\le\mathrm{SL}(2,q)\), define
\[
\Pi_T=\frac1{|T|}\sum_{t\in T}\omega(t).
\]
Then
\[
\Pi_T^\top=\Pi_T,\qquad
\Pi_T^2=\Pi_T,
\]
and, for every \(t\in T\),
\[
\omega(t)\Pi_T=\Pi_T.
\]
Moreover,
\[
\operatorname{im}\Pi_T
=
\{f\in\mathbb C^V:\omega(t)f=f
\text{ for every }t\in T\}.
\]

### Lemma 4.1

Let \(q=2^e\), where \(e\ge1\), and let
\[
\operatorname{Tr}\colon\mathbb F_q\longrightarrow\mathbb F_2
\]
be the absolute trace. Choose \(c_0\in\mathbb F_q\) satisfying
\[
\operatorname{Tr}c_0=1.
\]
For every \(r\in\mathbb F_q\), put
\[
\kappa_r=c_0+r+r^2.
\]
Then
\[
\operatorname{Tr}\kappa_r=1,\qquad \kappa_r\ne0.
\]
Define
\[
t_r=\kappa_r^{-1}
\begin{pmatrix}
r^2&c_0^2\\
1&r^2+1
\end{pmatrix},
\qquad
T=\{I_2\}\cup\{t_r:r\in\mathbb F_q\},
\]
and put
\[
n(1)=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]

Then:

1. \(T\) is a subgroup of \(\mathrm{SL}(2,q)\) of order \(q+1\).

2. For every \(t\in T\),
   \[
   n(1)tn(1)=t^{-1}.
   \]

3. No nonidentity element of \(T\) fixes a nonzero row vector of \(\mathbb F_q^2\). Explicitly,
   \[
   t\in T\setminus\{I_2\},\quad
   v\in\mathbb F_q^2,\quad vt=v
   \quad\Longrightarrow\quad v=0.
   \]

### Lemma 4.2

Let \(q=2^e\), where \(e\ge1\). For every
\[
r\in\mathbb F_q\setminus\{0,1\},
\]
put
\[
\lambda_r=r+r^2\ne0
\]
and define
\[
s_r=\lambda_r^{-1}
\begin{pmatrix}
r^2&0\\
1&r^2+1
\end{pmatrix}.
\]
Let
\[
T_{\mathrm s}
=
\{I_2\}\cup
\{s_r:r\in\mathbb F_q\setminus\{0,1\}\},
\qquad
n(1)=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]

Then
\[
\boxed{
T_{\mathrm s}
=
\left\{
\begin{pmatrix}
a&0\\
a+a^{-1}&a^{-1}
\end{pmatrix}
:a\in\mathbb F_q^\times
\right\}.
}
\]
This set is a subgroup of \(\mathrm{SL}(2,q)\) of order \(q-1\), and
\[
n(1)tn(1)=t^{-1}
\qquad\text{for every }t\in T_{\mathrm s}.
\]

### Lemma 5.1

Let \(q=2^e\), where \(e\ge1\), let
\[
\operatorname{Tr}\colon\mathbb F_q\longrightarrow\mathbb F_2
\]
be the absolute trace, and define
\[
\psi(x)=(-1)^{\operatorname{Tr}x}.
\]
For a condition \(C\), let \([C]\) denote \(1\) if \(C\) holds and \(0\) otherwise.

Then, for every \(\beta\in\mathbb F_q\),
\[
\boxed{
[\beta=0]-[\beta=1]
=
\frac2q
\sum_{\substack{c\in\mathbb F_q\\\operatorname{Tr}c=1}}
\psi(c\beta)
}
\]
and
\[
\boxed{
[\beta\in\mathbb F_2]
=
\frac2q
\sum_{\substack{c\in\mathbb F_q\\\operatorname{Tr}c=0}}
\psi(c\beta).
}
\]

Furthermore, let \(N\ge1\), put
\[
V=\mathbb F_q^N\oplus\mathbb F_q^N,
\qquad Q_N(u,u^*)=u\cdot u^*,
\]
and let
\[
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]
Choose \(\delta\in\mathbb F_q\) with \(\operatorname{Tr}\delta=1\) and a function \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]

Then, for every \(w\in X\) and every \(r\in\mathbb F_q\),
\[
\boxed{
\psi\bigl((r+r^2)a_0(w)\bigr)
=
\psi\bigl(r^2(Q_N(w)+\delta)\bigr).
}
\]

### Proposition 5.2

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v.
\]
Write
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\qquad
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\},
\]
where \(\operatorname{Tr}\) is the absolute trace.

Choose \(\delta,c_0\in\mathbb F_q\) satisfying
\[
\operatorname{Tr}\delta=\operatorname{Tr}c_0=1,
\]
and choose \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
For \(w,v\in X\), put
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v).
\]
Let \(S_q\) have zero diagonal and, for \(w\ne v\), entries
\[
(S_q)_{w,v}=
\begin{cases}
(-1)^{\beta(w,v)},&\beta(w,v)\in\mathbb F_2,\\
0,&\beta(w,v)\notin\mathbb F_2.
\end{cases}
\]
Define
\[
D=\operatorname{diag}\bigl(\psi(c_0a_0(w))\bigr)_{w\in X}.
\]

For \(r\in\mathbb F_q\), let
\[
\kappa_r=c_0+r+r^2,
\qquad
t_r=\kappa_r^{-1}
\begin{pmatrix}
r^2&c_0^2\\
1&r^2+1
\end{pmatrix},
\]
and put
\[
T=\{I_2\}\cup\{t_r:r\in\mathbb F_q\}.
\]

Define
\[
(\mathcal Ff)(u,\widehat u)
=
\sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*),
\]
\[
(R_g\Phi)(M)=\Phi(Mg),
\qquad
\omega(g)=\mathcal F^{-1}R_g\mathcal F
\quad(g\in\mathrm{SL}(2,q)),
\]
where \(M\in\operatorname{Mat}_{N\times2}(\mathbb F_q)\), and let
\[
\Pi_T=\frac1{q+1}\sum_{t\in T}\omega(t).
\]

Identify \(\mathbb C^X\) with the functions in \(\mathbb C^V\) vanishing outside \(X\), and let
\[
P=\Pi_T|_{\mathbb C^X}.
\]

Then:

1. \(P\) maps \(\mathbb C^X\) into itself.

2. \(P\) is a symmetric idempotent on \(\mathbb C^X\):
   \[
   P^\top=P,\qquad P^2=P.
   \]

3. With \(I\) denoting the identity on \(\mathbb C^X\),
   \[
   \boxed{
   D(S_q+I)D=q^{N-1}\bigl(I-(q+1)P\bigr).
   }
   \]

### Proposition 5.3

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v.
\]
Let
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\qquad
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\},
\]
where \(\operatorname{Tr}\) is the absolute trace.

Choose \(\delta\in\mathbb F_q\) with \(\operatorname{Tr}\delta=1\) and a function \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Define the \(X\times X\) matrix \(|S_q|\) by
\[
(|S_q|)_{w,v}=
\begin{cases}
1,&w\ne v,\ B(w,v)+a_0(w)+a_0(v)\in\mathbb F_2,\\
0,&\text{otherwise}.
\end{cases}
\]

Let
\[
T_{\mathrm s}
=
\left\{
\begin{pmatrix}
a&0\\
a+a^{-1}&a^{-1}
\end{pmatrix}
:a\in\mathbb F_q^\times
\right\}
\le\mathrm{SL}(2,q).
\]
Define
\[
(\mathcal Ff)(u,\widehat u)
=
\sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*),
\]
\[
(R_g\Phi)(M)=\Phi(Mg),
\qquad
\omega(g)=\mathcal F^{-1}R_g\mathcal F
\quad(g\in\mathrm{SL}(2,q)),
\]
where \(M\in\operatorname{Mat}_{N\times2}(\mathbb F_q)\), and put
\[
\Pi_{T_{\mathrm s}}
=
\frac1{q-1}\sum_{t\in T_{\mathrm s}}\omega(t).
\]

Identify \(\mathbb C^X\) with the functions on \(V\) vanishing outside \(X\), and let
\[
P_{\mathrm s}
=
\Pi_{T_{\mathrm s}}|_{\mathbb C^X}.
\]

Then \(P_{\mathrm s}\) is an endomorphism of \(\mathbb C^X\) satisfying
\[
P_{\mathrm s}^\top=P_{\mathrm s},
\qquad
P_{\mathrm s}^2=P_{\mathrm s}.
\]
Moreover,
\[
\boxed{
|S_q|+I
=
\frac2qJ+q^{N-1}I-(q-1)q^{N-1}P_{\mathrm s},
}
\]
where \(I\) is the identity matrix and \(J\) is the all-one matrix, both indexed by \(X\).

### Corollary 6.1

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
V=\mathbb F_q^N\oplus\mathbb F_q^N,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and let
\[
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]

Choose \(\delta\in\mathbb F_q\) of absolute trace \(1\) and \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Put
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v),
\]
and define \(S_q\) to have zero diagonal and, for \(w\ne v\),
\[
(S_q)_{w,v}=
\begin{cases}
(-1)^{\beta(w,v)},&\beta(w,v)\in\mathbb F_2,\\
0,&\beta(w,v)\notin\mathbb F_2.
\end{cases}
\]

Let
\[
L=\{y\in\mathbb Z^X:S_qy=-(q^N+1)y\}
\]
be the integral eigenlattice, equipped with the standard inner product
\[
\langle y,y'\rangle=\sum_{w\in X}y(w)y'(w).
\]

Then, for all \(y,y'\in L\),
\[
\boxed{\langle y,y'\rangle\equiv0\pmod{q+1}.}
\]

Equivalently, if \(y_1,\dots,y_d\) is any \(\mathbb Z\)-basis of \(L\), every entry of its Gram matrix
\[
\bigl(\langle y_i,y_j\rangle\bigr)_{1\le i,j\le d}
\]
is divisible by \(q+1\).

### Remark 6.2

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\qquad
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]
Choose \(\delta\in\mathbb F_q\) with \(\operatorname{Tr}\delta=1\) and \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Define
\[
(|S_q|)_{w,v}=
\begin{cases}
1,&w\ne v,\ B(w,v)+a_0(w)+a_0(v)\in\mathbb F_2,\\
0,&\text{otherwise}.
\end{cases}
\]

For
\[
t=\begin{pmatrix}a&b\\c&d\end{pmatrix}
\in\mathrm{SL}(2,q),
\qquad c\ne0,
\]
let \(K_t=q^N\omega(t)\), where the matrix of \(K_t\) on \(V\) is
\[
(K_t)_{w,v}
=
\psi\!\left(
c^{-1}\bigl(aQ_N(w)+B(w,v)+dQ_N(v)\bigr)
\right).
\]
For \(r\in\mathbb F_q\setminus\{0,1\}\), put
\[
s_r=(r+r^2)^{-1}
\begin{pmatrix}
r^2&0\\
1&r^2+1
\end{pmatrix}.
\]

The \(-(q^N+1)\)-eigenspace of the even component \(|S_q|\) is zero without requiring that
\[
\{I_2\}\cup\{s_r:r\in\mathbb F_q\setminus\{0,1\}\}
\]
be a group.

The relevant assertions are as follows:

1. Every \(K_t\) as above is \(q^N\) times an isometry. For real-valued \(s\), regarded as a function on \(V\) by extension by zero when necessary,
   \[
   \langle s,K_ts\rangle\le q^N\|s\|^2.
   \]

2. The following exact integer matrix identity holds on \(X\times X\):
   \[
   \boxed{
   q(|S_q|+I)
   =
   2J-
   \sum_{r\in\mathbb F_q\setminus\{0,1\}}K_{s_r}|_{X\times X},
   }
   \]
   where \(I\) is the identity matrix and \(J\) is the all-one matrix indexed by \(X\).

3. Every real vector \(s\in\mathbb R^X\) satisfying
   \[
   |S_q|s=-(q^N+1)s
   \]
   satisfies
   \[
   -q^{N+1}\|s\|^2
   =
   2(\mathbf1^\top s)^2
   -
   \sum_{r\in\mathbb F_q\setminus\{0,1\}}
   \langle s,K_{s_r}s\rangle
   \ge -(q-2)q^N\|s\|^2,
   \]
   together with
   \[
   2q^N\|s\|^2\le0,
   \qquad s=0.
   \]

-- AMBIGUOUS: The scalar field of \(s\) is not explicitly specified. The displayed inequalities and the expression \(2(\mathbf1^\top s)^2\) are written in the real-valued convention, although the surrounding representation is defined over \(\mathbb C\).

### Proposition 6.3

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\qquad
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]

Choose \(\delta,c_0\in\mathbb F_q\) of absolute trace \(1\), and choose \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Define
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v),
\]
and let \(S_q\) have zero diagonal and, for \(w\ne v\), entries
\[
(S_q)_{w,v}=
\begin{cases}
(-1)^{\beta(w,v)},&\beta(w,v)\in\mathbb F_2,\\
0,&\beta(w,v)\notin\mathbb F_2.
\end{cases}
\]
Put
\[
D=\operatorname{diag}(\psi(c_0a_0(w)))_{w\in X}.
\]

For \(r\in\mathbb F_q\), define
\[
t_r=(c_0+r+r^2)^{-1}
\begin{pmatrix}
r^2&c_0^2\\
1&r^2+1
\end{pmatrix},
\]
and let
\[
T=\{I_2\}\cup\{t_r:r\in\mathbb F_q\},
\qquad
n(1)=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]
Let
\[
\Delta=\langle T,n(1)\rangle
\]
be the dihedral group of order \(2(q+1)\), and let
\[
\epsilon\colon\Delta\longrightarrow\{\pm1\}
\]
be the character with kernel \(T\), so that
\[
\epsilon(t)=1\quad(t\in T),
\qquad
\epsilon(n(1))=-1.
\]

Define the partial Fourier transform
\[
(\mathcal Ff)(u,\widehat u)
=
\sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*),
\]
identifying \((u,\widehat u)\) with the matrix
\[
M=(u\mid\widehat u)\in
\operatorname{Mat}_{N\times2}(\mathbb F_q).
\]
Functions on \(X\) are extended by zero to \(V\) before applying \(\mathcal F\).

Then:

1. The map
   \[
   y\longmapsto\mathcal F(Dy)
   \]
   is a linear bijection from
   \[
   \ker\bigl(S_q+(q^N+1)I\bigr)\subseteq\mathbb C^X
   \]
   onto the space
   \[
   \left\{
   G\colon\operatorname{Mat}_{N\times2}(\mathbb F_q)
   \to\mathbb C:
   G(Mg)=\epsilon(g)G(M)
   \ \text{for all }M,\ g\in\Delta
   \right\}.
   \]

2. Every function \(G\) in this space satisfies
   \[
   G(M)=0
   \qquad\text{whenever }\operatorname{rank}M\le1.
   \]

3. The right action of \(\Delta\) on rank-\(2\) matrices is free; explicitly,
   \[
   \operatorname{rank}M=2,\quad
   g\in\Delta,\quad Mg=M
   \quad\Longrightarrow\quad g=I_2.
   \]

4. The dimension of the eigenspace is
   \[
   \boxed{
   \dim_{\mathbb C}\ker\bigl(S_q+(q^N+1)I\bigr)
   =
   \frac{(q^N-1)(q^N-q)}{2(q+1)}.
   }
   \]

### Remark 6.4

Let \(q=2^e\), where \(e\ge1\), and let \(N\ge1\). Put
\[
U=\mathbb F_q^N,\qquad V=U\oplus U,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
\[
\psi(x)=(-1)^{\operatorname{Tr}x},
\qquad
X=\{w\in V:\operatorname{Tr}Q_N(w)=1\}.
\]
Choose \(\delta,c_0\in\mathbb F_q\) of absolute trace \(1\) and \(a_0\colon X\to\mathbb F_q\) satisfying
\[
a_0(w)^2+a_0(w)=Q_N(w)+\delta.
\]
Let
\[
\beta(w,v)=B(w,v)+a_0(w)+a_0(v),
\]
and define \(S_q\) by its zero diagonal and, for \(w\ne v\),
\[
(S_q)_{w,v}=
\begin{cases}
(-1)^{\beta(w,v)},&\beta(w,v)\in\mathbb F_2,\\
0,&\beta(w,v)\notin\mathbb F_2.
\end{cases}
\]

Let
\[
G_0=\mathrm{SL}(2,q),
\]
\[
T=
\{I_2\}\cup
\left\{
(c_0+r+r^2)^{-1}
\begin{pmatrix}
r^2&c_0^2\\
1&r^2+1
\end{pmatrix}
:r\in\mathbb F_q
\right\},
\]
\[
n(1)=\begin{pmatrix}1&1\\0&1\end{pmatrix},
\qquad
\Delta=\langle T,n(1)\rangle.
\]
Let \(\epsilon\colon\Delta\to\{\pm1\}\) be the character with kernel \(T\).

In representation-theoretic terms, the following assertions hold.

1. The group \(G_0\) acts freely by right multiplication on
   \[
   \mathcal M_2=
   \{M\in\operatorname{Mat}_{N\times2}(\mathbb F_q):
   \operatorname{rank}M=2\}.
   \]
   The space \(\mathbb C^{\mathcal M_2}\) is a multiple of the regular representation of \(G_0\).

2. The \(-(q^N+1)\)-eigenspace of \(S_q\) is identified with the \(\epsilon\)-isotypic part of \(\mathbb C^{\mathcal M_2}\) under \(\Delta\), namely
   \[
   \{F\in\mathbb C^{\mathcal M_2}:
   F(Mg)=\epsilon(g)F(M)
   \text{ for every }M\in\mathcal M_2,\ g\in\Delta\}.
   \]

3. Among the irreducible representations of \(G_0\), only the \(q/2\) cuspidal representations contribute to this \(\epsilon\)-isotypic part. Each such cuspidal representation \(\pi\) has degree \(q-1\), has a unique \(T\)-fixed line, and \(n(1)\) acts on that line by \(-1\).

4. For a cuspidal representation \(\pi\) parametrised by a nontrivial character \(\chi\) of \(T\), its character satisfies
   \[
   \operatorname{tr}\pi(t)
   =
   -\chi(t)-\chi(t)^{-1}
   \qquad(t\in T\setminus\{I_2\}).
   \]
   Its \(T\)-fixed space has dimension
   \[
   \dim\pi^T
   =
   \frac1{q+1}(q-1+2)=1.
   \]
   Every element of \(n(1)T\) is a nonidentity unipotent element with cuspidal character value \(-1\), and the trace of \(n(1)\) on \(\pi^T\) is \(-1\).

5. The trivial representation has no nonzero \(\epsilon\)-isotypic vector.

6. The restriction of the Steinberg representation to \(T\) is the regular representation of \(T\) minus its trivial representation.

7. A principal series representation is induced from a character of a Borel subgroup \(B_{\mathrm{Bor}}\) containing \(n(1)\). For this subgroup,
   \[
   G_0=B_{\mathrm{Bor}}T,
   \qquad
   B_{\mathrm{Bor}}\cap T=\{I_2\}.
   \]
   The \(T\)-fixed line of a principal series representation is spanned by a function on which \(n(1)\) acts by \(+1\).

8. The \(\epsilon\)-isotypic subspace of the regular representation of \(G_0\) has dimension
   \[
   \frac{|G_0|}{|\Delta|}
   =
   \frac q2(q-1),
   \]
   and is exhausted by the \(q/2\) cuspidal representations of degree \(q-1\).

9. The dimension of the \(-(q^N+1)\)-eigenspace of \(S_q\) is expressible as
   \[
   \boxed{
   \frac q2\cdot
   \frac{(q^N-1)(q^{N-1}-1)}{q+1}.
   }
   \]

10. The representation-theoretic description suggests why constructions for even \(N\) use \(\mathbb F_{q^2}\)-structures. Under the identification
    \[
    \mathbb F_{q^2}^N\setminus\{0\}
    =
    (\mathbb F_q^2)^N\setminus\{0\},
    \]
    the partial Fourier transform
    \[
    (\mathcal Ff)(u,\widehat u)
    =
    \sum_{u^*\in U}\psi(\widehat u\cdot u^*)f(u,u^*)
    \]
    carries the eigenvectors, in the formulation of the remark, to functions invariant under the norm-one group
    \[
    \mu_{q+1}
    =
    \{z\in\mathbb F_{q^2}^{\times}:z^{q+1}=1\}
    \cong T.
    \]

-- AMBIGUOUS: In the final assertion, “\(\mathcal F\) carries the eigenvectors” may refer to the already diagonally twisted eigenvectors \(Dy\), where \(D=\operatorname{diag}(\psi(c_0a_0(w)))_{w\in X}\), rather than to the original eigenvectors \(y\). Proposition 6.3 explicitly uses \(\mathcal F(Dy)\), whereas the remark names only \(\mathcal F\).

### Proposition 7.1

Let \(N\ge1\) be an integer and put
\[
U=\mathbb F_2^N,\qquad V_N=U\oplus U.
\]
Define
\[
Q_N(u,u^*)=u\cdot u^*,
\]
\[
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and let
\[
X_N=\{w\in V_N:Q_N(w)=1\}.
\]

Let \(S=S_2\) be the real \(X_N\times X_N\) matrix
\[
S_{w,v}=
\begin{cases}
0,&w=v,\\
(-1)^{B(w,v)},&w\ne v.
\end{cases}
\]

Define the full symplectic Fourier transform on \(V_N\) by
\[
(\mathcal F_Nf)(w)
=
\sum_{v\in V_N}(-1)^{B(w,v)}f(v)
\]
and define
\[
E_N^-=
\left\{
f\colon V_N\to\mathbb R:
f|_{V_N\setminus X_N}=0,\
\mathcal F_Nf=-2^Nf
\right\}.
\]

For every \(y\in\mathbb R^{X_N}\), let \(f\colon V_N\to\mathbb R\) be its extension by zero:
\[
f(w)=
\begin{cases}
y(w),&w\in X_N,\\
0,&w\notin X_N.
\end{cases}
\]

Then
\[
\boxed{
Sy=-(2^N+1)y
\quad\Longleftrightarrow\quad
f\in E_N^-.
}
\]

### Lemma 7.2

**Splitting lemma.**

For each nonnegative integer \(m\), put
\[
V_m=\mathbb F_2^m\oplus\mathbb F_2^m,
\]
\[
Q_m(u,u^*)=u\cdot u^*,
\qquad
B_m((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and let
\[
X_m=\{w\in V_m:Q_m(w)=1\}.
\]
Define
\[
(\mathcal F_mf)(w)
=
\sum_{v\in V_m}(-1)^{B_m(w,v)}f(v)
\]
and
\[
E_m^-=
\left\{
f\colon V_m\to\mathbb R:
f|_{V_m\setminus X_m}=0,\
\mathcal F_mf=-2^mf
\right\}.
\]

Let \(N\ge1\) and let \(f\in E_N^-\). Choose an orthogonal decomposition
\[
V_N=H\perp V_{N-1},
\]
where \(H\) is a hyperbolic plane with elements
\[
H=\{0,e,e^*,e^+\},
\qquad e^+=e+e^*,
\]
satisfying
\[
Q_N(e)=Q_N(e^*)=0,
\qquad Q_N(e^+)=1.
\]

For every \(h\in H\), define
\[
f_h(v)=f(h+v)
\qquad(v\in V_{N-1}),
\]
and put
\[
g_+=f_0+f_{e^+},\qquad
g_-=f_0-f_{e^+},
\]
\[
h_+=f_e+f_{e^*},\qquad
h_-=f_e-f_{e^*}.
\]

Then:

1. 
   \[
   h_-\in E_{N-1}^-.
   \]

2. 
   \[
   \|h_+\|^2=\|g_+\|^2.
   \]

3. 
   \[
   \boxed{
   2\|f\|^2=3\|g_+\|^2+\|h_-\|^2.
   }
   \]

Here the squared norm of a real-valued function is the sum of the squares of its values over its domain. For \(N=1\), the notation \(E_0^-\) uses the same definitions on the zero-dimensional space \(V_0\).

### Theorem 7.3

Let \(N\ge1\) be an integer and put
\[
V_N=\mathbb F_2^N\oplus\mathbb F_2^N.
\]
Define
\[
Q_N(u,u^*)=u\cdot u^*,
\]
\[
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and let
\[
X_N=\{w\in V_N:Q_N(w)=1\}.
\]
Define the full symplectic Fourier transform by
\[
(\mathcal F_Nf)(w)
=
\sum_{v\in V_N}(-1)^{B(w,v)}f(v)
\]
and put
\[
E_N^-=
\left\{
f\colon V_N\to\mathbb R:
f|_{V_N\setminus X_N}=0,\
\mathcal F_Nf=-2^Nf
\right\}.
\]

Then every integer-valued function \(f\in E_N^-\) satisfies
\[
\boxed{
\|f\|^2
=
\sum_{w\in V_N}f(w)^2
\equiv0\pmod3.
}
\]

### Proposition 7.4

Let \(N\ge2\) be an even integer, put
\[
U=\mathbb F_2^N,\qquad V_N=U\oplus U,
\]
and define
\[
Q_N(u,u^*)=u\cdot u^*,
\]
\[
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v.
\]
Let
\[
X_N=\{w\in V_N:Q_N(w)=1\},
\]
and define
\[
(\mathcal F_Nf)(w)
=
\sum_{v\in V_N}(-1)^{B(w,v)}f(v),
\]
\[
E_N^-=
\left\{
f\colon V_N\to\mathbb R:
f|_{V_N\setminus X_N}=0,\
\mathcal F_Nf=-2^Nf
\right\}.
\]

Let \(\theta\colon U\to U\) be an \(\mathbb F_2\)-linear map satisfying
\[
\theta^2+\theta+I_U=0,
\]
where \(\theta^2=\theta\circ\theta\) and \(I_U\) is the identity map on \(U\).

Such a map exists for every even \(N\); one possible choice is a block-diagonal matrix consisting of \(N/2\) copies of the companion matrix of \(x^2+x+1\).

Define \(f\colon V_N\to\mathbb R\) by
\[
f(u,u^*)
=
(-1)^{u\cdot\theta(u^*)}
\mathbf1_{X_N}(u,u^*).
\]

Then
\[
\boxed{f\in E_N^-.}
\]

In particular, for every even integer \(N\ge2\), the elliptic quadric
\[
\mathcal Q^-(2N+1,2)
\]
admits a relative hemisystem with respect to a non-degenerate parabolic hyperplane section \(\mathcal Q(2N,2)\); that is, there exists a subset of the points outside the section meeting every generator not contained in the section in half of its points outside the section.

### Corollary 7.5

Let \(N\ge3\) be an odd integer. Put
\[
V_N=\mathbb F_2^N\oplus\mathbb F_2^N,
\]
\[
Q_N(u,u^*)=u\cdot u^*,
\qquad
B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v,
\]
and let
\[
X_N=\{w\in V_N:Q_N(w)=1\}.
\]

Let \(\Omega_N^-\) be the symplectic regular two-graph on the quadratic forms of minus type polarising to \(B\), indexed by
\[
\{Q_N+B(w,\cdot):w\in X_N\}.
\]
Choose its Seidel matrix \(S\), up to switching, to be
\[
S_{w,v}=
\begin{cases}
0,&w=v,\\
(-1)^{B(w,v)},&w\ne v.
\end{cases}
\]

The switching class of \(\Omega_N^-\) consists of graphs whose Seidel matrices are
\[
D_ySD_y,
\qquad
D_y=\operatorname{diag}(y),
\qquad
y\in\{\pm1\}^{X_N},
\]
where the Seidel matrix of a graph with adjacency matrix \(A_\Gamma\) is
\[
J-I-2A_\Gamma.
\]

Then the switching class of \(\Omega_N^-\) contains no regular graph of valency
\[
\boxed{2^{2N-2}+2^{N-2}.}
\]

In particular, for \(N=5\):

1. There is no strongly regular graph with parameters
   \[
   \boxed{\operatorname{srg}(496,264,144,136)}
   \]
   in the switching class of the symplectic two-graph on \(496\) points.

2. There is no strongly regular graph with parameters
   \[
   \boxed{\operatorname{srg}(496,231,102,112)}
   \]
   in the switching class of its complement.

Here \(\operatorname{srg}(v,k,\lambda,\mu)\) denotes a strongly regular graph on \(v\) vertices of valency \(k\), in which every two adjacent vertices have exactly \(\lambda\) common neighbours and every two distinct nonadjacent vertices have exactly \(\mu\) common neighbours.

## List of ambiguities

1. **Problem 1.1 — Quantification over the parameters.**  
   The original existence question does not explicitly specify whether it asks for existence for some admissible pair \((q,n)\), or for every even prime power \(q\) and every integer \(n\ge2\).

2. **Remark 6.2 — Scalar field of the vector \(s\).**  
   The surrounding representation is defined over \(\mathbb C\), but the displayed inner-product inequalities and the expression
   \[
   2(\mathbf1^\top s)^2
   \]
   are written in the real-valued convention. The restatement uses \(s\in\mathbb R^X\) for these assertions.

3. **Remark 6.4 — Whether the diagonal twist is implicit.**  
   The final sentence attributes the transformation of the eigenvectors to \(\mathcal F\), whereas Proposition 6.3 explicitly specifies the transformation
   \[
   y\longmapsto\mathcal F(Dy).
   \]
   The remark may be referring to eigenvectors after the diagonal sign change rather than to the original eigenvectors.

The supplied text also contains the numbered **Remark 3.2**, although it is omitted from the parenthetical enumeration in the request. It has been included in its printed position to satisfy the instruction to restate every numbered statement.