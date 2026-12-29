# Elliptic quadrics $\mathcal{Q}^-(4n-1,q)$ have no relative hemisystems
## Abstract

Let $\mathcal{Q}^-(2N+1,q)$ be an elliptic quadric and $\mathcal{Q}=\mathcal{Q}(2N,q)$ a non-degenerate parabolic hyperplane section. A relative hemisystem is a set of points of $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$ meeting every generator not contained in $\mathcal{Q}$ in half of its points outside $\mathcal{Q}$; such sets can exist only for $q$ even. Cossidente and Pavese constructed relative hemisystems of $\mathcal{Q}^-(4n+1,q)$, and Bamberg and Lansdown asked whether $\mathcal{Q}^-(4n-1,q)$ admits any. We prove that it does not, for every even $q$ and every $n\ge1$. After a reduction to an eigenvalue problem on the $q^N(q^N-1)/2$ vectors $w\in\mathbb{F}_q^{2N}$ with $\mathrm{Tr}\,Q_N(w)=1$, a mixed model of the Weil representation of $\mathrm{SL}(2,q)$—in which a partial Fourier transform turns the representation into the natural action on $N\times2$ matrices—shows that, after a diagonal sign change, the relevant eigenspace consists of the torus-invariant functions supported on $X$ for a nonsplit torus of order $q+1$; the torus acts freely on nonzero matrices, so every integer eigenvector has squared norm divisible by $q+1$, while for $N$ odd a $\pm1$-vector would have norm $1$ modulo $q+1$. The method also recovers the spectrum of the collinearity graph with multiplicities, and gives congruence restrictions on intersections of relative hemisystems.

## 1. Introduction

Let $q$ be a prime power, $\mathcal{Q}^-(2N+1,q)$ an elliptic quadric of $\mathrm{PG}(2N+1,q)$ (a polar space of rank $N$) and $\mathcal{Q}=\mathcal{Q}(2N,q)$ a non-degenerate parabolic hyperplane section.
Following Cossidente and Pavese [CP], a *relative $m$-ovoid* of $\mathcal{Q}^-(2N+1,q)$ (with respect to $\mathcal{Q}$) is a set $\mathcal{R}$ of points of $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$ such that every generator of $\mathcal{Q}^-(2N+1,q)$ not contained in $\mathcal{Q}$ meets $\mathcal{R}$ in exactly $m$ points; it is a *relative hemisystem* if $|\mathcal{R}|$ is half of $|\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}|$.
These objects generalise the relative hemisystems of Penttila and Williford [PW] on $\mathcal{H}(3,q^2)$ (dually, on $\mathcal{Q}^-(5,q)$), which give primitive $Q$-polynomial association schemes not arising from distance-regular graphs; see [C; BLS; BLee; BM] for further constructions and for results on the case $N=2$.
Cossidente and Pavese proved that a nontrivial relative $m$-ovoid is a relative hemisystem and that $q$ is then even, and constructed relative hemisystems of $\mathcal{Q}^-(4n+1,q)$ for every even $q$ and $n\ge 2$ admitting $\mathrm{PSp}(2n,q^2)$ [CP, §2, §3].
For the other half of the dimensions, Bamberg and Lansdown posed:

**Problem 1.1** ([BL, Problem 7.7]) Do relative hemisystems of $\mathcal{Q}^-(4n-1,q)$, $q$ even, $n\ge2$, exist?

The only settled case we located is $\mathcal{Q}^-(7,2)$, which has none by a computer check of Cossidente and Pavese [CP, Remark 3.5].
We answer the problem in the negative.

**Theorem 1.2** Let $q$ be even and $N\ge1$ odd. Then $\mathcal{Q}^-(2N+1,q)$ has no relative hemisystem. Equivalently, $\mathcal{Q}^-(4n-1,q)$ has no relative hemisystem for any even $q$ and any $n\ge1$.

**Corollary 1.3** (1) For every prime power $q$ and every $n\ge1$, $\mathcal{Q}^-(4n-1,q)$ has no nontrivial relative $m$-ovoid. (2) For $N\ge2$, $\mathcal{Q}^-(2N+1,q)$ has a relative hemisystem if and only if $q$ and $N$ are both even.

The heart of the proof is a divisibility statement for an integral eigenlattice.
In Section 2 we coordinatise $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$ by pairs $(w,\varepsilon)$, where $w$ runs over the set

$$
X=X_{N,q}=\{w\in \mathbb{F}_q^{2N}: \mathrm{Tr} Q_N(w)=1\},\qquad |X|=q^N(q^N-1)/2,
$$

$Q_N$ is a hyperbolic quadratic form and $\varepsilon\in \mathbb{F}_2$; a relative hemisystem is the same as a vector $y\in\{\pm1\}^X$ with $S_qy=-(q^N+1)y$ for an explicit signed $X\times X$ matrix $S_q$ (Proposition 2.2 and Section 6).

**Theorem 1.4** Let $q$ be even and $N\ge1$. Every $y\in \mathbb{Z}^X$ with $S_qy=-(q^N+1)y$ satisfies $\|y\|^2=\sum_w y(w)^2\equiv0\pmod{q+1}$.

Since $q^N\equiv(-1)^N\pmod{q+1}$ and $q+1$ is odd, $|X|=q^N(q^N-1)/2\equiv1\pmod{q+1}$ when $N$ is odd, so no $\pm1$-vector can satisfy the equation, which gives Theorem 1.2.
When $N$ is even, $|X|\equiv0\pmod{q+1}$ and there is no obstruction, in accordance with Corollary 1.3(2); but Theorem 1.4 still restricts how relative hemisystems can meet.

**Corollary 1.5** Let $q$ be even and $N$ even. If $\mathcal{R}$ and $\mathcal{R}'$ are relative hemisystems of $\mathcal{Q}^-(2N+1,q)$ with respect to the same $\mathcal{Q}$, then $|\mathcal{R}\cap\mathcal{R}'|\equiv0\pmod{q+1}$. In particular $|\mathcal{R}\cap\mathcal{R}^g|\equiv0\pmod{q+1}$ for every collineation $g$ of $\mathcal{Q}^-(2N+1,q)$ fixing $\mathcal{Q}$. (For the involution $\iota$ of Section 2, which plays the role of $\tau$ in [CP], $|\mathcal{R}\cap\mathcal{R}^\iota|=0$ is [CP, Corollary 2.6].)

To prove Theorem 1.4 we let $\mathrm{SL}(2,q)$ act on $\mathbb{C}^{\mathbb{F}_q^{2N}}$ through the Weil representation, which we realise concretely: a partial Fourier transform $\mathcal{F}$ conjugates it into the permutation representation of $\mathrm{SL}(2,q)$ on $N\times 2$ matrices over $\mathbb{F}_q$ (Section 3).
Inside $\mathrm{SL}(2,q)$ we single out a nonsplit torus $T$ of order $q+1$ and a split torus $T_{\mathrm{s}}$ of order $q-1$, both inverted by the transvection $n(1)$ (Section 4).
The key identities (Propositions 5.2 and 5.3) express $S_q$ and $|S_q|$ through the averaging projections onto $T$- and $T_{\mathrm{s}}$-invariants. The first of them carries the whole argument:

**Theorem 1.6** (restatement of Proposition 5.2) Let $q$ be even and $N\ge1$, and let $T$ be the torus of Lemma 4.1 and let $P$ be the orthogonal projection of $\mathbb{C}^X$ (the restriction of the averaging operator $\Pi_T$ of Lemma 4.1, Section 3) onto the functions on $X$ that are invariant under $T$ in the Weil representation. Then, for $D=\mathrm{diag}(\psi(c_0a_0(w)))_{w\in X}$ (the matrix of Proposition 5.2),

$$
D(S_q+I)D=q^{N-1}\bigl(I-(q+1)P\bigr).
$$

It shows that the $-(q^N+1)$-eigenvectors are exactly the (twisted) $T$-invariant functions supported on $X$; under $\mathcal{F}$ an integer-valued $T$-invariant function becomes an integer-valued function on $N\times 2$ matrices that is constant on the orbits of $T$, and these orbits have size $q+1$ because $T$ acts freely on nonzero matrices.
For $q>2$, Bamberg and Lansdown [BL, Theorem 7.3] determined a five-class association scheme on the points of $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$, together with its matrix of eigenvalues; collinearity is one of its relations (their $R_3$), so the eigenvalues in the next theorem are not new for $q>2$.
The two identities give an independent derivation, which also yields the multiplicities in closed form and covers $q=2$:

**Theorem 1.7** Let $q$ be even and $N\ge2$. The collinearity graph on $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$ (two points adjacent if distinct and collinear on the quadric) is regular of valency $k=(q^N+1)(q^{N-1}-1)$ and has the eigenvalues
| eigenvalue | multiplicity |
|---|---|
| $k$ | $1$ |
| $q^{N-1}-1$ | $\dfrac{q(q^{2N}-1)}{2(q+1)}+\dfrac{(q-2)(q^{2N}-1)}{2(q-1)}$ |
| $2q^{N-1}-q^N-1$ | $\dfrac{(q^N-1)(q^N-q+2)}{2(q-1)}-1$ |
| $-(q^N+1)$ | $\dfrac{(q^N-1)(q^N-q)}{2(q+1)}$ |

The two summands of the second multiplicity are the two parity components (one $\iota$-odd and one $\iota$-even in the notation of Section 2) of the same $A$-eigenspace; for $q=2$ the even component is zero, the second summand vanishes and the third eigenvalue is $-1$.

The matrix identities of Sections 5–7 were checked by exact integer computation for $(q,N)\in\{(2,2),(2,3),(4,2),(4,3),(8,2)\}$ (the spectra in those checks are floating-point, with rounding), the generator-count incidence hypotheses in one case ($\mathcal{Q}^-(7,2)$), and the spectrum of the collinearity graph was recomputed from the projective points of the quadric for the seven pairs $(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)$ (Section 9).

## 2. The model and the reduction

### Notation

Let $q=2^e$, let $\mathrm{Tr}\colon \mathbb{F}_q\to \mathbb{F}_2$ be the absolute trace and $\psi(x)=(-1)^{\mathrm{Tr} x}$.
We use three standard facts:
1. (F1) $\psi(x+y)=\psi(x)\psi(y)$ and $\psi(x^2)=\psi(x)$;
2. (F2) $\sum_{x\in \mathbb{F}_q}\psi(cx)=q$ if $c=0$ and $0$ otherwise;
3. (F3) $\{x:\mathrm{Tr} x=0\}=\{r+r^2: r\in \mathbb{F}_q\}$, and each such $x$ equals $r+r^2$ for exactly two values $r,r+1$.

Let $U=\mathbb{F}_q^N$ and $V=V_N=U\oplus U$, with elements $w=(u,u^*)$, the hyperbolic quadratic form $Q_N(u,u^*)=u\cdot u^*$ and its polar form $B((u,u^*),(v,v^*))=u\cdot v^*+u^*\cdot v$.
Put $X=\{w\in V:\psi(Q_N(w))=-1\}$.
We write $\|f\|^2=\sum |f(x)|^2$ for $f\colon V\to\mathbb{C}$ (the Hermitian norm; for real-valued $f$ this is $\sum f(x)^2$), $J$ for an all-one matrix and $1_X$ for the indicator of $X$. The hyperplane of the coordinate model is $\Pi=\{b=0\}$; the averaging operator of Section 3 is written $\Pi_T$ (with a subscript); in Section 9 a point of the projective space is denoted $p$.

### The quadric

Fix $\delta\in \mathbb{F}_q$ with $\mathrm{Tr}\delta=1$, so that $a^2+ab+\delta b^2$ is anisotropic, and let
$$
Q(w,a,b)=Q_N(w)+a^2+ab+\delta b^2\quad\text{on } V\oplus \mathbb{F}_q^2,
$$
an elliptic quadratic form; $\Pi=\{b=0\}$ meets the quadric in a parabolic quadric $\mathcal{Q}(2N,q)$ with nucleus $\langle(0,1,0)\rangle$.
All non-degenerate parabolic hyperplane sections are equivalent under the isometry group (any two are carried into each other by an isometry of the ambient quadratic space: Witt's theorem after moving the nucleus and scaling), so we may work with this one.
A point outside $\Pi$ has a unique representative $(w,a,1)$, and it lies on the quadric iff $a^2+a=Q_N(w)+\delta$.
This equation is solvable iff $\mathrm{Tr}(Q_N(w)+\delta)=0$, i.e. iff $w\in X$, and then its roots are $a_0(w)$ and $a_0(w)+1$ for a fixed choice $a_0\colon X\to \mathbb{F}_q$.
Hence

$$
\mathcal{O}:=\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}=\{\langle(w,a_0(w)+\varepsilon,1)\rangle: w\in X, \varepsilon\in \mathbb{F}_2\},\qquad|\mathcal{O}|=2|X|.
$$

The polar form of $Q$ is $B(w,w')+ab'+a'b$, so $\langle(w,a,1)\rangle$ and $\langle(w',a',1)\rangle$ are collinear on the quadric iff $B(w,w')=a+a'$.
Put $\beta(w,w')=B(w,w')+a_0(w)+a_0(w')$ and let $S_q$ be the $X\times X$ matrix with zero diagonal and, for $w\neq w'$,

$$
(S_q)_{w,w'}=\begin{cases}(-1)^{\beta(w,w')}&\text{if }\beta(w,w')\in \mathbb{F}_2,\\0&\text{otherwise;}\end{cases}
$$

$|S_q|$ denotes its entrywise absolute value. Since $\beta(w,w)=0$, $S_q+I$ and $|S_q|+I$ are given by the same formulas on the diagonal.
The map $\iota\colon(w,a,b)\mapsto(w,a+b,b)$ is an isometry of $Q$ fixing $\Pi$ pointwise; it swaps the two points of $\mathcal{O}$ over each $w\in X$.

The next proposition is, in substance, the observation in the proof of [BL, Theorem 7.5] that a relative $m$-ovoid is an intriguing set for one eigenspace of the scheme on $\mathcal{O}$; we include the short direct proof.

**Proposition 2.1** Let $A$ be the collinearity matrix of $\mathcal{O}$.
A set $\mathcal{R}\subseteq \mathcal{O}$ is a relative hemisystem if and only if $\sigma=2\cdot 1_{\mathcal{R}}-1$ satisfies $A\sigma=-(q^N+1)\sigma$.

**Proposition 2.2** The matrix $A$ commutes with $\iota$.
On $\iota$-odd functions $\sigma(w,a_0(w)+\varepsilon)=(-1)^\varepsilon y(w)$ it acts as $S_q$ on $y$, and on $\iota$-even functions $\sigma(w,a_0(w)+\varepsilon)=s(w)$ it acts as $|S_q|$ on $s$.

**Lemma 2.3** $|X|=q^N(q^N-1)/2$, and $|S_q|$ has constant row sums $k=(q^N+1)(q^{N-1}-1)$.

## 3. The Weil representation in a mixed model

For a function $\Phi$ on $U\times U$ and $g=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\in \mathrm{SL}(2,q)$ put

$$
(R_g\Phi)(u,\hat u)=\Phi(au+c\hat u, bu+d\hat u).
$$

Identifying $(u,\hat u)$ with the $N\times2$ matrix with rows $(u_i,\hat u_i)$, this is $\Phi(Mg)$ for $M=(u\,|\,\hat u)$; so $R_gR_h=R_{gh}$ and each $R_g$ is a permutation matrix.
Define the partial Fourier transform $\mathcal{F}\colon \mathbb{C}^V\to \mathbb{C}^{U\times U}$ by

$$
(\mathcal{F} f)(u,\hat u)=\sum_{u^*\in U}\psi(\hat u\cdot u^*)\,f(u,u^*).
$$

By (F2), $\mathcal{F}$ is invertible with $\mathcal{F}^{-1}=q^{-N}\mathcal{F}^{\top}$, it maps integer functions to integer functions, and $\|\mathcal{F} f\|^2=q^N\|f\|^2$.
For $g\in \mathrm{SL}(2,q)$ let

$$
\omega(g)=\mathcal{F}^{-1}R_g\,\mathcal{F}\qquad\text{on }\mathbb{C}^V.
$$

Write $n(x)=\left(\begin{smallmatrix}1&x\\0&1\end{smallmatrix}\right)$.

**Lemma 3.1** (1) $\omega$ is a representation of $\mathrm{SL}(2,q)$ and $\omega(g)^\top=\omega(g^{-1})$. (2) $\omega(n(x))$ is multiplication by $\psi(xQ_N(w))$. (3) If $c\neq0$, then $\omega(g)$ has the matrix $\omega(g)_{w,v}=q^{-N}\psi\bigl(c^{-1}(aQ_N(w)+B(w,v)+dQ_N(v))\bigr)$.

**Remark 3.2** $\omega$ is the analogue, in characteristic $2$, of the Weil representation attached to the dual pair $\mathrm{SL}(2,q)\times\mathrm{O}^+(2N,q)$; the standard reference [G] treats symplectic groups in odd characteristic, and we use nothing beyond Lemma 3.1, which is proved here in full.
For $T\le \mathrm{SL}(2,q)$ we write $\Pi_T=|T|^{-1}\sum_{t\in T}\omega(t)$. By (1), $\Pi_T$ is a symmetric idempotent, $\omega(t)\Pi_T=\Pi_T$ for $t\in T$, and its image is the space of $\omega(T)$-invariant functions.

## 4. Two tori inverted by $n(1)$

**Lemma 4.1** Let $c_0\in \mathbb{F}_q$ with $\mathrm{Tr} c_0=1$. For $r\in \mathbb{F}_q$ put $\kappa_r=c_0+r+r^2$ (so $\mathrm{Tr}\kappa_r=1$ and $\kappa_r\ne0$) and

$$
t_r=\kappa_r^{-1}\begin{pmatrix}r^2&c_0^2\\1&r^2+1\end{pmatrix}.
$$

Then $T=\{I\}\cup\{t_r:r\in \mathbb{F}_q\}$ is a subgroup of $\mathrm{SL}(2,q)$ of order $q+1$, $n(1)\,t\,n(1)=t^{-1}$ for all $t\in T$, and no $t\in T\setminus\{I\}$ fixes a nonzero row vector of $\mathbb{F}_q^2$.

**Lemma 4.2** For $r\in \mathbb{F}_q\setminus\{0,1\}$ put $\lambda_r=r+r^2\ne0$ and $s_r=\lambda_r^{-1}\left(\begin{smallmatrix}r^2&0\\1&r^2+1\end{smallmatrix}\right)$.
Then $T_{\mathrm{s}}=\{I\}\cup\{s_r\}$ is the subgroup $\bigl\{\left(\begin{smallmatrix}a&0\\a+a^{-1}&a^{-1}\end{smallmatrix}\right):a\in \mathbb{F}_q^\times\bigr\}$ of $\mathrm{SL}(2,q)$, of order $q-1$, and $n(1)\,t\,n(1)=t^{-1}$ for $t\in T_{\mathrm{s}}$.

## 5. The two key identities

**Lemma 5.1** For $\beta\in \mathbb{F}_q$:
$[\beta=0]-[\beta=1]=\frac2q\sum_{\mathrm{Tr} c=1}\psi(c\beta)$ and $[\beta\in \mathbb{F}_2]=\frac2q\sum_{\mathrm{Tr} c=0}\psi(c\beta)$.
For $w\in X$ and $r\in \mathbb{F}_q$: $\psi\bigl((r+r^2)a_0(w)\bigr)=\psi\bigl(r^2(Q_N(w)+\delta)\bigr)$.

**Proposition 5.2** Let $T$ be as in Lemma 4.1, $D=\mathrm{diag}\bigl(\psi(c_0a_0(w))\bigr)_{w\in X}$, and let $P$ be the restriction of $\Pi_T$ to $\mathbb{C}^X$ (functions vanishing off $X$). Then $P$ maps $\mathbb{C}^X$ to itself, is a symmetric idempotent there, and

$$
D(S_q+I)D=q^{N-1}\bigl(I-(q+1)P\bigr).
$$

**Proposition 5.3** Let $P_{\mathrm{s}}$ be the restriction of $\Pi_{T_{\mathrm{s}}}$ to $\mathbb{C}^X$, with $T_{\mathrm{s}}$ as in Lemma 4.2. Then $P_{\mathrm{s}}$ is a symmetric idempotent on $\mathbb{C}^X$ and

$$
|S_q|+I=\tfrac2qJ+q^{N-1}I-(q-1)q^{N-1}P_{\mathrm{s}}.
$$

## 6. Proofs of the main results

**Corollary 6.1** Let $L=\{y\in \mathbb{Z}^X: S_qy=-(q^N+1)y\}$. Then $\langle y,y'\rangle\equiv0\pmod{q+1}$ for all $y,y'\in L$; that is, the Gram matrix of every $\mathbb{Z}$-basis of the eigenlattice $L$ is divisible by $q+1$.

**Remark 6.2** The even part can also be killed without using that $T_{\mathrm{s}}$ is a group. For $t\in \mathrm{SL}(2,q)$ with $c\neq0$, Lemma 3.1 shows that $K_t=q^N\omega(t)$ is $q^N$ times an isometry, so $\langle s,K_ts\rangle\le q^N\|s\|^2$ by Cauchy–Schwarz. By Lemma 5.1 and Lemma 3.1(3), $q(|S_q|+I)=2J-\sum_{r\neq0,1}K_{s_r}$ on $X\times X$ (exact integer identity). If $|S_q|s=-(q^N+1)s$, pairing with $s$ gives $-q^{N+1}\|s\|^2=2(\mathbf 1^\top s)^2-\sum_{r\ne0,1}\langle s,K_{s_r}s\rangle\ge-(q-2)q^N\|s\|^2$, so $2q^N\|s\|^2\le0$ and $s=0$.

The eigenspace can be described completely on the matrix side; this also gives a second proof of the last multiplicity in Theorem 1.7.
Since $n(1)$ has order $2$, inverts $T$ and $|T|$ is odd, $\Delta=\langle T,n(1)\rangle$ is a dihedral group of order $2(q+1)$; let $\epsilon\colon\Delta\to\{\pm1\}$ be its character with kernel $T$.

**Proposition 6.3** The map $y\mapsto \mathcal{F}(Dy)$ is a linear bijection from $\ker(S_q+(q^N+1)I)\subseteq \mathbb{C}^X$ onto the space of functions $G$ on $N\times2$ matrices over $\mathbb{F}_q$ with $G(Mg)=\epsilon(g)G(M)$ for all $g\in\Delta$.
Every such $G$ vanishes on the matrices of rank at most $1$, and $\Delta$ acts freely on the matrices of rank $2$. In particular the eigenspace has dimension $(q^N-1)(q^N-q)/(2(q+1))$.

**Remark 6.4** In representation-theoretic terms, $\mathrm{SL}(2,q)$ acts freely on the $N\times2$ matrices of rank $2$, so the functions on them form a multiple of the regular representation, and by Proposition 6.3 the $-(q^N+1)$-eigenspace is its $\epsilon$-isotypic part under $\Delta$.
Only the $q/2$ cuspidal representations $\pi$ of $\mathrm{SL}(2,q)$ contribute: each has a unique line fixed by $T$, and $n(1)$ acts on it by $-1$. (For a cuspidal representation parametrised by a nontrivial character $\chi$ of $T$, the character values on $T\setminus\{1\}$ are $-\chi(t)-\chi(t)^{-1}$, so the $T$-fixed space has dimension $\frac1{q+1}(q-1+2)=1$; the elements of $n(1)T$ are non-identity unipotents with cuspidal character value $-1$, so the trace on the fixed line is $-1$.) Indeed, the trivial representation has no $\epsilon$-isotypic vector; the Steinberg representation restricted to $T$ is the regular representation minus the trivial one; a principal series representation is induced from a character of the Borel subgroup $B\ni n(1)$, and since $\mathrm{SL}(2,q)=BT$ with $B\cap T=1$ its $T$-fixed line is spanned by a function on which $n(1)$ acts by $+1$; and the dimension $|\mathrm{SL}(2,q)|/|\Delta|=\frac q2(q-1)$ of the $\epsilon$-isotypic subspace of the regular representation is then exhausted by the $q/2$ cuspidal representations of degree $q-1$.
This explains the dimension $\frac q2\cdot\frac{(q^N-1)(q^{N-1}-1)}{q+1}$.
It also suggests why constructions for even $N$ use $\mathbb{F}_{q^2}$-structures (as in [CP]): $\mathcal{F}$ carries the eigenvectors to functions on $\mathbb{F}_{q^2}^N\setminus\{0\}=(\mathbb{F}_q^2)^N\setminus\{0\}$ invariant under the norm-one group $\mu_{q+1}\cong T$.

## 7. The binary case: an elementary proof

For $q=2$ we have $\mathrm{Tr}=\mathrm{id}$, $a_0\equiv0$ (with $\delta=1$), $X=X_N=\{Q_N=1\}$ and $S=S_2$ with $S_{w,w'}=(-1)^{B(w,w')}$ for $w\ne w'$.
Let $(\mathcal{F}_N f)(w)=\sum_{v\in V_N}(-1)^{B(w,v)}f(v)$ be the full symplectic Fourier transform on $V_N=\mathbb{F}_2^{2N}$ (so $\mathcal{F}_N^2=4^N$) and

$$
E^{-}_N=\{f\colon V_N\to \mathbb{R}: f|_{V_N\setminus X_N}=0, \mathcal{F}_N f=-2^N f\}.
$$

**Proposition 7.1** $y\in \mathbb{R}^{X_N}$ satisfies $Sy=-(2^N+1)y$ iff its extension $f$ by zero lies in $E^{-}_N$.

Split $V_N=H\perp V_{N-1}$ with $H=\{0,e,e^*,e^+\}$ a hyperbolic plane, $e^+=e+e^*$, $Q(e)=Q(e^*)=0$, $Q(e^+)=1$, and write $f_h(v)=f(h+v)$ for $h\in H$, $v\in V_{N-1}$.

**Lemma 7.2** (Splitting lemma) Let $N\ge1$ and $f\in E^{-}_N$. Put $g_{\pm}=f_0\pm f_{e^+}$ and $h_{\pm}=f_e\pm f_{e^*}$. Then $h_-\in E^{-}_{N-1}$, $\|h_+\|^2=\|g_+\|^2$ and

$$
2\|f\|^2=3\|g_+\|^2+\|h_-\|^2.
$$

**Theorem 7.3** If $f\in E^{-}_N$ is integer-valued, then $\|f\|^2\equiv0\pmod 3$.

(The proof does not use Parseval in Lemma 7.2, only the symmetry of $\mathcal{F}$.)

**Proposition 7.4** Let $N$ be even and let $\theta$ be an $\mathbb{F}_2$-linear map of $U=\mathbb{F}_2^N$ with $\theta^2+\theta+1=0$. (For even $N$ such a $\theta$ exists, for instance as $N/2$ blocks of the companion matrix of $x^2+x+1$.) Then $f=(-1)^{u\cdot\theta(u^*)}1_{X_N}$ lies in $E^{-}_N$. Hence $\mathcal{Q}^-(2N+1,2)$ has a relative hemisystem for every even $N\ge2$.

### Equivalent forms for $q=2$

For $N\ge2$, the quadratic forms of minus type polarising to $B$ are the forms $Q_N+B(w,\cdot)$, $w\in X_N$, and the symplectic regular two-graph $\Omega^-_N$ on them (see [T; NS]) has Seidel matrix $S$ (up to switching), with eigenvalues $2^{N-1}-1$ and $-(2^N+1)$. (For a graph with adjacency matrix $A_\Gamma$ the Seidel matrix is $S=J-I-2A_\Gamma$, so $A_\Gamma=(J-I-S)/2$.)
A graph in its switching class with Seidel matrix $D_ySD_y$, $D_y=\mathrm{diag}(y)$, $y\in\{\pm1\}^{X_N}$, is regular of valency $k$ iff $Sy=(|X_N|-1-2k)y$, and the valency $2^{2N-2}+2^{N-2}$ corresponds to $-(2^N+1)$; for $N\ge3$ such a graph is then strongly regular (a nontrivial regular graph with two restricted adjacency eigenvalues is strongly regular; for $N=2$ it is $K_6$ or its complement)..
So the regular graphs of this valency in the switching class are exactly the graphs $\Gamma_y$ belonging to relative hemisystems of $\mathcal{Q}^-(2N+1,2)$, and the complement of $\Gamma_y$ is the collinearity graph induced on the relative hemisystem.
Cossidente and Pavese [CP, Proposition 4.3] showed that the latter graph is strongly regular with $v=2^{N-1}(2^N-1)$ and $k=(2^{N-2}-1)(2^N+1)$ for every relative hemisystem of $\mathcal{Q}^-(2N+1,2)$, $N\ge3$; for $N=5$ its parameters are $(496,231,102,112)$.

**Corollary 7.5** For odd $N\ge3$ the switching class of $\Omega_N^-$ contains no regular graph of valency $2^{2N-2}+2^{N-2}$; for $N=5$ there is no $\mathrm{srg}(496,264,144,136)$ in the switching class of the symplectic two-graph on $496$ points and no $\mathrm{srg}(496,231,102,112)$ in that of its complement.

Bailey, Nagy and Smaldore [BNS, Section 7.1] remark that for odd $m$ it is in general not known whether a strongly regular graph with these parameters exists.
Corollary 7.5 does not settle that question: it excludes such graphs only from the switching class of the symplectic two-graph, and the existence of an $\mathrm{srg}(496,231,102,112)$ outside it remains open as far as we know.
Indeed $\sum_{v\in X_N}(-1)^{B(w,v)}=2^{N-1}$ for $w\in X_N$ by character orthogonality, so $S\mathbf 1=2^{N-1}\mathbf 1$ is an eigenvector for the other eigenvalue $2^{N-1}-1$; every $y$ with $Sy=-(2^N+1)y$ has $\sum_wy(w)=0$; so, equivalently, for odd $N\ge3$ the graph $NO^+(2N,2)$ has no intriguing set of size $|X_N|/2$ for its negative eigenvalue (in the sense of [BKLP]).

## 10. Further remarks

1. Two cheap additions would also tie the formal model more closely to the geometry:  an explicit $\pm1$-eigenvector for $N=2$ over $\mathbb{F}_2$, which shows that the eigenvector hypothesis is satisfiable when $N$ is even. 2. For even $N$, Proposition 6.3 describes relative hemisystems as the $\pm1$-vectors $y$ on $X$ for which $\mathcal{F}(Dy)$ is supported on matrices of rank $2$, invariant under $\mu_{q+1}$ acting on $\mathbb{F}_{q^2}^N$ and anti-invariant under $n(1)$; this may help to construct or classify them, for instance for $\mathcal{Q}^-(5,q)$, where several families are known [PW; C; BLS]. 3. Corollary 1.5 restricts the automorphisms of a relative hemisystem $\mathcal{R}$ for even $N$: for every collineation $g$ fixing $\mathcal{Q}$, the number of points of $\mathcal{R}$ moved out of $\mathcal{R}$ by $g$ is divisible by $q+1$. Restrictions of this kind on collineations were used for Cameron–Liebler line classes in [Bcoll]. 4. Theorem 1.4 and Corollary 6.1 are statements about the integral eigenlattice $L$, in the spirit of the lattice criteria for $m$-ovoids of $\mathcal{W}(3,q)$ and for Cameron–Liebler line classes in [Bmov; Bcl]. It would be interesting to determine the discriminant group of $L$ in general (see Section 9 for small cases), and to decide whether its Gram matrix is always divisible by $2(q+1)$. 5. The same torus argument applies verbatim to any integer vector in the $-(q^N+1)$-eigenspace, e.g. to weighted intriguing sets of the collinearity graph on $\mathcal{O}$.

