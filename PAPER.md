# Elliptic quadrics $\mathcal{Q}^-(4n-1,q)$ have no relative hemisystems, with a Lean 4 core

*Final version, 2026-12-29. House format of the author's manuscript of 29 December 2026, with the verification record applied: prior-art gate (§12), fresh reproduction on three machines and a separate re-implementation (§11), Lean core and verification battery (§8, §11.3), review and blind restatement (§11.4). The Lean core is pinned at commit `49bc185b28e961eade1435813016d40bda7e8228`; the author's supplement is pinned at sha256 `9e3056fc64475aa31e7a22989f27e5b29ccf193bba648a7a69c1b7ea9b9cb19b` and the text in `records/frozen_revision_r7.txt`; the deposit is pinned by its SHA256SUMS.*

## Abstract

Let $\mathcal{Q}^-(2N+1,q)$ be an elliptic quadric and $\mathcal{Q}=\mathcal{Q}(2N,q)$ a non-degenerate parabolic hyperplane section. A relative hemisystem is a set of points of $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$ meeting every generator not contained in $\mathcal{Q}$ in half of its points outside $\mathcal{Q}$; such sets can exist only for $q$ even. Cossidente and Pavese constructed relative hemisystems of $\mathcal{Q}^-(4n+1,q)$, and Bamberg and Lansdown asked whether $\mathcal{Q}^-(4n-1,q)$ admits any. We prove that it does not, for every even $q$ and every $n\ge1$. After a reduction to an eigenvalue problem on the $q^N(q^N-1)/2$ vectors $w\in\mathbb{F}_q^{2N}$ with $\mathrm{Tr}\,Q_N(w)=1$, a mixed model of the Weil representation of $\mathrm{SL}(2,q)$—in which a partial Fourier transform turns the representation into the natural action on $N\times2$ matrices—shows that, after a diagonal sign change, the relevant eigenspace is $\mathbb{C}^X\cap(\mathbb{C}^V)^T$ for a nonsplit torus $T$ of order $q+1$; $T$ acts freely on nonzero matrices, so every integer eigenvector has squared norm divisible by $q+1$, while for $N$ odd a $\pm1$-vector would have squared norm $1$ modulo $q+1$. The method also recovers the spectrum of the collinearity graph with multiplicities, and gives congruence restrictions on intersections of relative hemisystems. The core of the argument is formalised in Lean 4 with Mathlib for an arbitrary finite field of characteristic $2$, and for $q=2$ a second, elementary proof is formalised as well. We did not find an earlier solution of the problem in arXiv, OpenAlex, zbMATH, GitHub, Mathlib or Zenodo.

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

*Proof.* (1) A relative m-ovoid is trivial if it is empty or all of $\mathcal{O}$; for $n=1$ ($N=1$) the generators of $\mathcal{Q}^-(3,q)$ not in $\mathcal{Q}$ are its points outside $\mathcal{Q}$ (one point each), so all singleton generators have the same intersection number $m\in\{0,1\}$ and only the empty and the full set occur, no nontrivial relative m-ovoid; for $n\ge2$, by [CP] a nontrivial relative $m$-ovoid is a relative hemisystem and $q$ is even, and Theorem 1.2 applies.
(2) Necessity follows from (1) and [CP]. For sufficiency: for $N=2$ relative hemisystems of $\mathcal{Q}^-(5,q)$ exist for even $q\ge4$ by [PW] (in the dual setting of $\mathcal{H}(3,q^2)$) and for $q=2$ by Proposition 7.4; for even $N\ge4$ they exist by the construction of [CP]. *q.e.d.*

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

**Theorem 1.6** (restatement of Proposition 5.2) Let $q$ be even and $N\ge1$, and let $T$ be the torus of Lemma 4.1 and let $P$ be the orthogonal projection of $\mathbb{C}^X$ (the restriction of the averaging operator $\Pi_T$ of Remark 3.2) onto the functions on $X$ that are invariant under $T$ in the Weil representation. Then, for $D=\mathrm{diag}(\psi(c_0a_0(w)))_{w\in X}$ (the matrix of Proposition 5.2),


$$
D(S_q+I)D=q^{N-1}\bigl(I-(q+1)P\bigr).
$$



It shows that the $-(q^N+1)$-eigenvectors are exactly the (twisted) $T$-invariant functions supported on $X$; under $\mathcal{F}$ an integer-valued $T$-invariant function becomes an integer-valued function on $N\times 2$ matrices that is constant on the orbits of $T$; the nonzero orbits have size $q+1$ because $T$ acts freely on nonzero matrices, and the zero orbit contributes nothing since $\mathcal{F}(Dy)(0)=0$ (§6).
For $q>2$, Bamberg and Lansdown [BL, Theorem 7.3] determined a five-class association scheme on the points of $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$, together with its matrix of eigenvalues; collinearity is one of its relations (their $R_3$), so the eigenvalues in the next theorem are not new for $q>2$.
The closed-form multiplicities below are an independent derivation; they are not printed in [BL, Theorem 7.3]. For $q=2$ the collinearity graph is the graph attached to the Seidel matrix $S$ of the symplectic regular two-graph [T; NS] (Section 7), whose eigenvalues are classical, and no priority is claimed for the $q=2$ spectrum either. The two identities give:

**Theorem 1.7** Let $q$ be even and $N\ge2$. The collinearity graph on $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}$ (two points adjacent if distinct and collinear on the quadric) is regular of valency $k=(q^N+1)(q^{N-1}-1)$ and has the eigenvalues

| eigenvalue | multiplicity |
|---|---|
| $k$ | $1$ |
| $q^{N-1}-1$ | $\dfrac{q(q^{2N}-1)}{2(q+1)}+\dfrac{(q-2)(q^{2N}-1)}{2(q-1)}$ |
| $2q^{N-1}-q^N-1$ | $\dfrac{(q^N-1)(q^N-q+2)}{2(q-1)}-1$ |
| $-(q^N+1)$ | $\dfrac{(q^N-1)(q^N-q)}{2(q+1)}$ |

The two summands of the second multiplicity are the two parity components (one $\iota$-odd and one $\iota$-even in the notation of Section 2) of the same $A$-eigenspace; for $q=2$ the $\iota$-even component of the $(q^{N-1}-1)$-eigenspace is zero (the second summand vanishes), and the third eigenvalue $2q^{N-1}-q^N-1$ equals $-1$.

**Formal verification and checks.**
The core of the proof of Theorem 1.2 for every even $q$ has been formalised in Lean 4 with Mathlib (Section 8), with no `sorry` and only the standard axioms: for a finite field $K$ of characteristic $2$ and odd $N$, the theorem `RelHemiQ.no_relhemi_eigenvector_q` states that the collinearity graph of $\mathcal{Q}^-(2N+1,K)\setminus\mathcal{Q}$ (in the model of Section 2) has no $\pm1$-eigenvector for the eigenvalue $-(q^N+1)$, and `RelHemiQ.no_relative_hemisystem_q` deduces that no set meets every member of a family with the classical generator counts of Proposition 2.1 in half of its points.
The Lean proof follows Sections 3–6, except that the additive character is defined through the Artin–Schreier subgroup $\{r^2+r\}$ instead of the trace, and the even part is killed by a Cauchy–Schwarz estimate (Remark 6.2).
For $q=2$ the elementary proof of Section 7 is formalised as well.
The generator counts, the reduction to the model of Section 2, Corollaries 1.3 and 1.5, Theorem 1.7 and the constructions for even $N$ are not formalised; Section 8 lists precisely what is.
The exact integer matrix identities were checked in `torus_check` for $(q,N)\in\{(2,2),(2,3),(4,2),(4,3),(8,2)\}$ (nonsplit identity), in `even_check` for the four pairs (2,3),(4,2),(4,3),(8,2) (split identity), and in `new_checks` for four eigenlattices; the generator-count incidence hypotheses were checked by computer in one case ($\mathcal{Q}^-(7,2)$); the binary splitting identities on 200 random lattice vectors for $N=3,4$; and the spectrum of the collinearity graph was recomputed from the projective points of the quadric for the seven pairs $(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)$ (Section 9; the spectra are floating-point with rounding).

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
All non-degenerate parabolic hyperplane sections are equivalent under the isometry group: a hyperplane of the required type is $p^\perp$ for a nonsingular vector $p$; scaling its quadratic value to $1$ (squaring is a bijection in characteristic 2) and extending the resulting isometry between one-dimensional subspaces by Witt's theorem carries one section into the other, so we may work with this one.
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

*Proof.* Let $M$ be the incidence matrix between $\mathcal{O}$ and the generators not contained in $\mathcal{Q}$.
A generator not in $\mathcal{Q}$ meets $\mathcal{Q}$ in a hyperplane of itself, so it has $q^{N-1}$ points in $\mathcal{O}$.
Every point of $\mathcal{O}$ lies on the same number $g_0$ of generators, so counting incident pairs shows that a relative $m$-ovoid $\mathcal{R}$ has $|\mathcal{R}|\,q^{N-1}=m\,|\mathcal{O}|$; thus $|\mathcal{R}|=|\mathcal{O}|/2$ iff $m=q^{N-1}/2$, i.e. iff $\mathcal{R}$ meets every generator not in $\mathcal{Q}$ in half of its points outside $\mathcal{Q}$, and the two descriptions of a relative hemisystem (in the abstract and in the introduction) agree.
Hence $\mathcal{R}$ is a relative hemisystem iff $M^{\top}\sigma=0$, i.e. iff $MM^{\top}\sigma=0$.
Every generator through a point of $\mathcal{O}$ is not contained in $\mathcal{Q}$, so $MM^{\top}=g_0I+g_1A$, where $g_0$ and $g_1$ are the numbers of generators through a point and through a line of $\mathcal{Q}^-(2N+1,q)$; non-collinear points lie on no common generator.
Counting flags in the residue $\mathcal{Q}^-(2N-1,q)$ of a point — using the standard point count $|\mathcal{Q}^-(2m+1,q)|=(q^{m+1}+1)(q^m-1)/(q-1)$ with $m=N-1$ (see [CP, Section 2] and [BKLP]) — gives $g_0/g_1=|\mathcal{Q}^-(2N-1,q)|/\theta_{N-2}=q^N+1$, where $\theta_{N-2}=(q^{N-1}-1)/(q-1)$ (for $N\ge 2$; when $N=1$ the quadric $\mathcal{Q}^-(3,q)$ has rank $1$, its generators not in $\mathcal{Q}$ are points of $\mathcal{O}$ with one point each, so there is no relative hemisystem and $A=0$). *q.e.d.*

**Proposition 2.2** The matrix $A$ commutes with $\iota$.
On $\iota$-odd functions $\sigma(w,a_0(w)+\varepsilon)=(-1)^\varepsilon y(w)$ it acts as $S_q$ on $y$, and on $\iota$-even functions $\sigma(w,a_0(w)+\varepsilon)=s(w)$ it acts as $|S_q|$ on $s$.

*Proof.* $\iota$ is an automorphism of the collinearity graph.
The point $(w,a_0(w)+\varepsilon,1)$ is collinear with $(w',a_0(w')+\varepsilon',1)$, $w'\neq w$, iff $\beta(w,w')=\varepsilon+\varepsilon'$; so for each $w'\ne w$ there is one neighbour over $w'$ if $\beta(w,w')\in \mathbb{F}_2$ (with $\varepsilon'=\varepsilon+\beta$) and none otherwise, and the two points over $w$ are not collinear.
Hence $(A\sigma)(w,\varepsilon)=\sum_{w'\ne w,\ \beta(w,w')\in \mathbb{F}_2}\sigma(w',\varepsilon+\beta(w,w'))$, which gives both claims. *q.e.d.*

**Lemma 2.3** $|X|=q^N(q^N-1)/2$, and $|S_q|$ has constant row sums $k=(q^N+1)(q^{N-1}-1)$.

*Proof.* By (F2), $\sum_{w}\psi(Q_N(w))=\sum_{u}\sum_{u^*}\psi(u\cdot u^*)=q^N$, so $|X|=\frac12\sum_w(1-\psi(Q_N(w)))=(q^{2N}-q^N)/2$.
By the proof of Proposition 2.2 the row sums of $|S_q|$ are the valencies of the collinearity graph on $\mathcal{O}$ (for $N=1$ we have $k=0$ and the formula below gives $0$).
For $x\in \mathcal{O}$, $x^\perp\cap \mathcal{Q}^-(2N+1,q)$ is a cone with vertex $x$ over a $\mathcal{Q}^-(2N-1,q)$, and each of its lines through $x$ meets $\Pi$ in one point; so $x$ has $q|\mathcal{Q}^-(2N-1,q)|-|\mathcal{Q}^-(2N-1,q)|=(q^N+1)(q^{N-1}-1)$ neighbours in $\mathcal{O}$. *q.e.d.*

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

*Proof.* (1) $\omega(g)^\top=\mathcal{F}^\top R_g^\top(\mathcal{F}^{-1})^\top=q^{N}\mathcal{F}^{-1}R_{g^{-1}}q^{-N}\mathcal{F}$.
(2) $(\omega(n(x))f)(u,u^*)=q^{-N}\sum_{\hat u}\psi(\hat u\cdot u^*)\sum_{v^*}\psi((xu+\hat u)\cdot v^*)f(u,v^*)=\psi(x\,u\cdot u^*)f(u,u^*)$ by (F2).
(3) $(\omega(g)f)(u,u^*)=q^{-N}\sum_{\hat u,v^*}\psi\bigl(\hat u\cdot u^*+(bu+d\hat u)\cdot v^*\bigr)f(au+c\hat u,v^*)$.
Substituting $v=au+c\hat u$, i.e. $\hat u=c^{-1}(v+au)$, the exponent becomes $c^{-1}\bigl(v\cdot u^*+a\,u\cdot u^*+(bc+ad)\,u\cdot v^*+d\,v\cdot v^*\bigr)$, and $ad+bc=1$. *q.e.d.*

**Remark 3.2** $\omega$ is the analogue, in characteristic $2$, of the Weil representation attached to the dual pair $\mathrm{SL}(2,q)\times\mathrm{O}^+(2N,q)$; the standard reference [G] treats symplectic groups in odd characteristic, and we use nothing beyond Lemma 3.1, which is proved here in full.
For $T\le \mathrm{SL}(2,q)$ we write $\Pi_T=|T|^{-1}\sum_{t\in T}\omega(t)$. By (1), $\Pi_T$ is a symmetric idempotent, $\omega(t)\Pi_T=\Pi_T$ for $t\in T$, and its image is the space of $\omega(T)$-invariant functions.

## 4. Two tori inverted by $n(1)$

**Lemma 4.1** Let $c_0\in \mathbb{F}_q$ with $\mathrm{Tr} c_0=1$. For $r\in \mathbb{F}_q$ put $\kappa_r=c_0+r+r^2$ (so $\mathrm{Tr}\kappa_r=1$ and $\kappa_r\ne0$) and


$$
t_r=\kappa_r^{-1}\begin{pmatrix}r^2&c_0^2\\1&r^2+1\end{pmatrix}.
$$


Then $T=\{I\}\cup\{t_r:r\in \mathbb{F}_q\}$ is a subgroup of $\mathrm{SL}(2,q)$ of order $q+1$, $n(1)\,t\,n(1)=t^{-1}$ for all $t\in T$, and no $t\in T\setminus\{I\}$ fixes a nonzero row vector of $\mathbb{F}_q^2$.

*Proof.* Let $t_0=\left(\begin{smallmatrix}0&c_0\\c_0^{-1}&c_0^{-1}\end{smallmatrix}\right)\in \mathrm{SL}(2,q)$. Its characteristic polynomial $x^2+c_0^{-1}x+1$ is irreducible, since $\mathrm{Tr}\bigl((c_0^{-1})^{-2}\bigr)=\mathrm{Tr}(c_0^2)=1$; so $\mathbb{F}_q[t_0]\cong \mathbb{F}_{q^2}$ and $T_0=\mathbb{F}_q[t_0]\cap \mathrm{SL}(2,q)$, the group of norm-one elements, has order $q+1$.
Its elements other than $I$ are $xI+yt_0$ with $y\ne0$, i.e. the matrices $\left(\begin{smallmatrix}a&c_0^2c\\c&a+c\end{smallmatrix}\right)$ with $c=y/c_0\neq0$ and determinant $a^2+ac+c_0^2c^2=1$.
For such a matrix let $\alpha=a/c$ and $r=\sqrt{\alpha}$; then $c^{-2}=\alpha^2+\alpha+c_0^2=(r^2+r+c_0)^2$, so $c=\kappa_r^{-1}$, $a=r^2\kappa_r^{-1}$, and the matrix is $t_r$.
Conversely each $t_r$ has this shape and determinant $\kappa_r^{-2}(r^4+r^2+c_0^2)=1$, and different $r$ give different $\alpha=r^2$. So $T=T_0$.
For $g=\left(\begin{smallmatrix}a&b\\c&a+c\end{smallmatrix}\right)$ one computes $n(1)gn(1)=\left(\begin{smallmatrix}a+c&b\\c&a\end{smallmatrix}\right)=g^{-1}$ when $\det g=1$.
Finally, $t\in T\setminus\{I\}$ is not scalar, so its minimal polynomial is the irreducible characteristic polynomial and $1$ is not an eigenvalue. *q.e.d.*

**Lemma 4.2** For $r\in \mathbb{F}_q\setminus\{0,1\}$ put $\lambda_r=r+r^2\ne0$ and $s_r=\lambda_r^{-1}\left(\begin{smallmatrix}r^2&0\\1&r^2+1\end{smallmatrix}\right)$.
Then $T_{\mathrm{s}}=\{I\}\cup\{s_r\}$ is the subgroup $\bigl\{\left(\begin{smallmatrix}a&0\\a+a^{-1}&a^{-1}\end{smallmatrix}\right):a\in \mathbb{F}_q^\times\bigr\}$ of $\mathrm{SL}(2,q)$, of order $q-1$, and $n(1)\,t\,n(1)=t^{-1}$ for $t\in T_{\mathrm{s}}$.

*Proof.* The displayed matrices form a group isomorphic to $\mathbb{F}_q^\times$. For $a\neq0,1$ put $r=a/(a+1)$; then $r^2=a^2/(a^2+1)$ and $\lambda_r=a/(a^2+1)=(a+a^{-1})^{-1}$, so the matrix for $a$ is $s_r$, and $a\mapsto r$ is a bijection $\mathbb{F}_q\setminus\{0,1\}\to \mathbb{F}_q\setminus\{0,1\}$. Inversion by $n(1)$ is the computation in the proof of Lemma 4.1. *q.e.d.*

## 5. The two key identities

**Lemma 5.1** For $\beta\in \mathbb{F}_q$:
$[\beta=0]-[\beta=1]=\frac2q\sum_{\mathrm{Tr} c=1}\psi(c\beta)$ and $[\beta\in \mathbb{F}_2]=\frac2q\sum_{\mathrm{Tr} c=0}\psi(c\beta)$.
For $w\in X$ and $r\in \mathbb{F}_q$: $\psi\bigl((r+r^2)a_0(w)\bigr)=\psi\bigl(r^2(Q_N(w)+\delta)\bigr)$.

*Proof.* Since $[\mathrm{Tr} c=1]=\frac12(1-\psi(c))$ and $[\mathrm{Tr} c=0]=\frac12(1+\psi(c))$, (F1) and (F2) give
$\sum_{\mathrm{Tr} c=1}\psi(c\beta)=\frac12\sum_c\bigl(\psi(c\beta)-\psi(c(\beta+1))\bigr)=\frac q2\bigl([\beta=0]-[\beta=1]\bigr)$ and, likewise, $\sum_{\mathrm{Tr} c=0}\psi(c\beta)=\frac q2\bigl([\beta=0]+[\beta=1]\bigr)$.
For the last claim, $\mathrm{Tr}(ra_0)=\mathrm{Tr}(r^2a_0^2)$ by (F1), so $\mathrm{Tr}((r+r^2)a_0)=\mathrm{Tr}(r^2(a_0^2+a_0))=\mathrm{Tr}(r^2(Q_N(w)+\delta))$. *q.e.d.*

**Proposition 5.2** Let $T$ be as in Lemma 4.1, $D=\mathrm{diag}\bigl(\psi(c_0a_0(w))\bigr)_{w\in X}$, and let $P$ be the restriction of $\Pi_T$ to $\mathbb{C}^X$ (functions vanishing off $X$). Then $P$ maps $\mathbb{C}^X$ to itself, is a symmetric idempotent there, and


$$
D(S_q+I)D=q^{N-1}\bigl(I-(q+1)P\bigr).
$$



*Proof.* Since $n(1)Tn(1)=T$ and $n(1)^2=I$, $\omega(n(1))$ commutes with $\Pi_T$; by Lemma 3.1(2), $\omega(n(1))$ is multiplication by $\psi\circ Q_N$, so $\Pi_T$ commutes with multiplication by $1_X=\frac12(1-\psi\circ Q_N)$.
Hence $P$ is a symmetric idempotent on $\mathbb{C}^X$ whose matrix is the $X\times X$ block of $\Pi_T$.
Let $w,v\in X$. By Lemma 3.1(3) applied to $t_r$ (where $c^{-1}a=r^2$, $c^{-1}=\kappa_r$, $c^{-1}d=r^2+1$) and $\psi(Q_N(v))=-1$,


$$
\bigl((q+1)P-I\bigr)_{w,v}=\sum_{r\in \mathbb{F}_q}\omega(t_r)_{w,v}=-q^{-N}\sum_{r\in \mathbb{F}_q}\psi\bigl(r^2(Q_N(w)+Q_N(v))+\kappa_rB(w,v)\bigr).
$$


On the other hand, by Lemma 5.1, $\psi(u\beta)=\psi(uB(w,v))\psi(ua_0(w))\psi(ua_0(v))$, and by (F3) (as $u$ runs over the elements of trace $1$, $u+c_0$ runs over those of trace $0$, and $u=\kappa_r$ for exactly two values of $r$),


$$
\begin{aligned}\bigl(D(S_q+I)D\bigr)_{w,v}&=\frac2q\sum_{\mathrm{Tr} u=1}\psi(uB(w,v))\,\psi\bigl((u+c_0)a_0(w)\bigr)\,\psi\bigl((u+c_0)a_0(v)\bigr)\\
&=\frac1q\sum_{r\in \mathbb{F}_q}\psi\bigl(\kappa_rB(w,v)+r^2(Q_N(w)+Q_N(v))\bigr),\end{aligned}
$$


where the factors $\psi(r^2\delta)$ cancelled. Comparing, $D(S_q+I)D=-q^{N-1}((q+1)P-I)$. *q.e.d.*

**Proposition 5.3** Let $P_{\mathrm{s}}$ be the restriction of $\Pi_{T_{\mathrm{s}}}$ to $\mathbb{C}^X$, with $T_{\mathrm{s}}$ as in Lemma 4.2. Then $P_{\mathrm{s}}$ is a symmetric idempotent on $\mathbb{C}^X$ and


$$
|S_q|+I=\tfrac2qJ+q^{N-1}I-(q-1)q^{N-1}P_{\mathrm{s}}.
$$



*Proof.* As before, $P_{\mathrm{s}}$ is a symmetric idempotent on $\mathbb{C}^X$, and for $w,v\in X$, using $s_r$ ($c^{-1}a=r^2$, $c^{-1}=\lambda_r$, $c^{-1}d=r^2+1$),


$$
\bigl((q-1)P_{\mathrm{s}}-I\bigr)_{w,v}=-q^{-N}\sum_{r\ne0,1}\psi\bigl(r^2(Q_N(w)+Q_N(v))+\lambda_rB(w,v)\bigr).
$$


By Lemma 5.1 and (F3) (the nonzero elements of trace $0$ are the $\lambda_r$, $r\ne0,1$, each twice),


$$
(|S_q|+I)_{w,v}=\frac2q\Bigl(1+\sum_{\substack{\mathrm{Tr} u=0\\u\neq0}}\psi(u\beta(w,v))\Bigr)=\frac2q+\frac1q\sum_{r\neq0,1}\psi\bigl(\lambda_rB(w,v)+r^2(Q_N(w)+Q_N(v))\bigr),
$$


and the claim follows. *q.e.d.*

## 6. Proofs of the main results

*Proof of Theorem 1.4.* Let $y\in \mathbb{Z}^X$ with $S_qy=-(q^N+1)y$ and put $z=Dy\in \mathbb{Z}^X$, so $D(S_q+I)Dz=-q^Nz$.
By Proposition 5.2, $q^{N-1}(z-(q+1)Pz)=-q^Nz$, i.e. $(q+1)Pz=(q+1)z$, so $Pz=z$.
Regard $z$ as a function on $V$ vanishing off $X$; then $\Pi_Tz=z$, and therefore $\omega(t)z=\omega(t)\Pi_Tz=\Pi_Tz=z$ for every $t\in T$.
Let $G=\mathcal{F} z$, an integer-valued function on $N\times2$ matrices. Then $R_tG=\mathcal{F}\omega(t)z=G$, i.e. $G(Mt)=G(M)$ for all $t\in T$.
A nonzero matrix $M$ has a nonzero row, which is moved by every $t\in T\setminus\{I\}$ (Lemma 4.1); so $T$ acts freely on nonzero matrices, its orbits there have size $q+1$, and $G$ is constant on each of them.
Moreover $G(0)=\sum_{u^*}z(0,u^*)=0$, because $Q_N(0,u^*)=0$, so $(0,u^*)\notin X$.
Hence $\|G\|^2\equiv0\pmod{q+1}$. As $\|G\|^2=q^N\|z\|^2=q^N\|y\|^2$ and $\gcd(q,q+1)=1$, the theorem follows. *q.e.d.*

**Corollary 6.1** Let $L=\{y\in \mathbb{Z}^X: S_qy=-(q^N+1)y\}$. Then $\langle y,y'\rangle\equiv0\pmod{q+1}$ for all $y,y'\in L$; that is, the Gram matrix of every $\mathbb{Z}$-basis of the eigenlattice $L$ is divisible by $q+1$.

*Proof.* $2\langle y,y'\rangle=\|y+y'\|^2-\|y\|^2-\|y'\|^2\equiv0\pmod{q+1}$ by Theorem 1.4, and $q+1$ is odd. *q.e.d.*

*Proof of Corollary 1.5.* By the argument at the start of the proof of Theorem 1.2 below (the killing of the even part, which does not use the parity of $N$), $\mathcal{R}$ and $\mathcal{R}'$ correspond to $y,y'\in\{\pm1\}^X\cap L$, where the point $(w,a_0(w)+\varepsilon,1)$ lies in $\mathcal{R}$ iff $(-1)^\varepsilon y(w)=1$. For each $w\in X$, exactly one of the two points over $w$ lies in $\mathcal{R}$, and it lies in $\mathcal{R}'$ iff $y(w)=y'(w)$. Hence $|\mathcal{R}\cap\mathcal{R}'|=|X|-d$, where $d$ is the number of $w$ with $y(w)\ne y'(w)$, and $\langle y,y'\rangle=|X|-2d$. By Corollary 6.1, $|X|-2d\equiv0$, and $|X|\equiv0\pmod{q+1}$ for $N$ even; so $2d\equiv0$, $d\equiv0$ and $|\mathcal{R}\cap\mathcal{R}'|\equiv0\pmod{q+1}$.
A collineation of $\mathcal{Q}^-(2N+1,q)$ fixing $\mathcal{Q}$ permutes the generators not contained in $\mathcal{Q}$, so $\mathcal{R}^g$ is again a relative hemisystem with respect to $\mathcal{Q}$. *q.e.d.*

*Proof of Theorem 1.2.* For $N=1$ the quadric $\mathcal{Q}^-(3,q)$ has rank $1$, its generators not in $\mathcal{Q}$ are points, each containing one point of $\mathcal{O}$, so no relative hemisystem exists. Let $N\ge2$ and let $\mathcal{R}$ be a relative hemisystem and $\sigma=2\cdot1_{\mathcal{R}}-1$. By Proposition 2.1, $A\sigma=-(q^N+1)\sigma$, and by Proposition 2.2 the $\iota$-even and $\iota$-odd parts of $\sigma$ satisfy the same equation.
The even part corresponds to $s\in \mathbb{R}^X$ with $|S_q|s=-(q^N+1)s$.
By Lemma 2.3, $\mathbf 1^\top|S_q|=k\mathbf 1^\top$, so $k\mathbf 1^\top s=-(q^N+1)\mathbf 1^\top s$ and $Js=0$.
Proposition 5.3 then gives $(q^{N-1}-1)s-(q-1)q^{N-1}P_{\mathrm{s}} s=-(q^N+1)s$, i.e. $P_{\mathrm{s}} s=\frac{q+1}{q-1}s$; since $P_{\mathrm{s}}^2=P_{\mathrm{s}}$ and $\frac{q+1}{q-1}\notin\{0,1\}$, $s=0$.
So $\sigma$ is $\iota$-odd: $\sigma(w,a_0(w)+\varepsilon)=(-1)^\varepsilon y(w)$ with $y\in\{\pm1\}^X$ and $S_qy=-(q^N+1)y$.
By Theorem 1.4, $q+1$ divides $\|y\|^2=|X|=q^N(q^N-1)/2$, whereas for odd $N$ we have $q^N\equiv-1$ and $|X|\equiv1\pmod{q+1}$. With $N=2n-1$ we get $\mathcal{Q}^-(4n-1,q)$. *q.e.d.*

**Remark 6.2** The even part can also be killed without using that $T_{\mathrm{s}}$ is a group. It suffices to consider real $s$, extended by zero to $V$: as $|S_q|$ is a real symmetric matrix, the real and imaginary parts of a complex eigenvector are eigenvectors of $|S_q|$ again. For $t\in \mathrm{SL}(2,q)$ with $c\neq0$, Lemma 3.1 shows that $K_t=q^N\omega(t)$ is $q^N$ times an isometry, so $\langle s,K_ts\rangle\le q^N\|s\|^2$ by Cauchy–Schwarz. By Lemma 5.1 and Lemma 3.1(3), $q(|S_q|+I)=2J-\sum_{r\neq0,1}K_{s_r}$ on $X\times X$ (exact integer identity). If $|S_q|s=-(q^N+1)s$, pairing with $s$ gives $-q^{N+1}\|s\|^2=2(\mathbf 1^\top s)^2-\sum_{r\ne0,1}\langle s,K_{s_r}s\rangle\ge-(q-2)q^N\|s\|^2$, so $2q^N\|s\|^2\le0$ and $s=0$. This is the argument used in the Lean formalisation.

*Proof of Theorem 1.7.* By Proposition 2.2 the spectrum of $A$ is that of $S_q$ (odd part) together with that of $|S_q|$ (even part).
By Proposition 5.2, $S_q=q^{N-1}D(I-(q+1)P)D-I$ has the eigenvalues $q^{N-1}-1$ and $-(q^N+1)$, the latter with multiplicity $\mathrm{rank}\,P=\mathrm{tr}\,P$.
For $t\in T\setminus\{I\}$ we have $a+d=c$, so $\omega(t)_{w,w}=q^{-N}\psi(Q_N(w))=-q^{-N}$ for $w\in X$; hence $\mathrm{tr}\,P=(q+1)^{-1}|X|(1-q^{1-N})=(q^N-1)(q^N-q)/(2(q+1))$.
For the even part, applying Proposition 5.3 to $\mathbf 1$ and using Lemma 2.3 gives $P_{\mathrm{s}}\,\mathbf 1=\mathbf 1$, so $|S_q|=(q^{N-1}-1)I-(q-1)q^{N-1}P_{\mathrm{s}}$ on $\mathbf 1^\perp$, with eigenvalues $q^{N-1}-1$ and $2q^{N-1}-q^N-1$, the latter with multiplicity $\mathrm{tr}\,P_{\mathrm{s}}-1$; as above $\mathrm{tr}\,P_{\mathrm{s}}=(q-1)^{-1}|X|(1-(q-2)q^{-N})$.
Collecting multiplicities gives the table. *q.e.d.*

The eigenspace can be described completely on the matrix side; this also gives a second proof of the last multiplicity in Theorem 1.7.
Since $n(1)$ has order $2$, inverts $T$ and $|T|$ is odd, $\Delta=\langle T,n(1)\rangle$ is a dihedral group of order $2(q+1)$; let $\eta\colon\Delta\to\{\pm1\}$ be its character with kernel $T$.

**Proposition 6.3** The map $y\mapsto \mathcal{F}(Dy)$ is a linear bijection from $\ker(S_q+(q^N+1)I)\subseteq \mathbb{C}^X$ onto the space of functions $G$ on $N\times2$ matrices over $\mathbb{F}_q$ with $G(Mg)=\eta(g)G(M)$ for all $g\in\Delta$.
Every such $G$ vanishes on the matrices of rank at most $1$, and $\Delta$ acts freely on the matrices of rank $2$. In particular the eigenspace has dimension $(q^N-1)(q^N-q)/(2(q+1))$.

*Proof.* Let $S_qy=-(q^N+1)y$ and $z=Dy$. As in the proof of Theorem 1.4 (which works over $\mathbb{C}$), $\omega(t)z=z$ for $t\in T$; and $\omega(n(1))z=-z$ by Lemma 3.1(2), because $z$ is supported on $X$. So $G=\mathcal{F} z$ satisfies $R_gG=\eta(g)G$ for $g\in\Delta$.
Conversely, let $G$ satisfy this and put $z=\mathcal{F}^{-1}G$. Then $\omega(n(1))z=-z$ says $\psi(Q_N(w))z(w)=-z(w)$, so $z$ vanishes off $X$; and $\omega(t)z=z$ for $t\in T$ gives $Pz=z$, whence $D(S_q+I)Dz=-q^Nz$ by Proposition 5.2 and $y=Dz$ is an eigenvector. As $\mathcal{F}$ and $D$ are invertible, the map is a bijection.

For a row vector $v=(v_1,v_2)\in \mathbb{F}_q^2$ put $\nu(v)=v_1^2+c_0^{-2}(v_1v_2+v_2^2)$. This is the norm of $\mathbb{F}_q[t_0]\cong \mathbb{F}_{q^2}$ in the coordinates $v=(1,0)\cdot(v_1I+c_0^{-1}v_2\,t_0)$ (compare the proof of Lemma 4.1), and $v\mapsto vt$ is multiplication by $t$ in these coordinates; so the orbits of $T$ on nonzero row vectors are exactly the level sets of $\nu$. A direct computation gives $\nu(v\,n(1))=\nu(v_1,v_1+v_2)=\nu(v)$; hence for every $v$ there is $t\in T$ with $v\,n(1)=vt$.
A matrix of rank at most $1$ has the form $M=\xi v$ with a column vector $\xi\in \mathbb{F}_q^N$ and a row vector $v\in \mathbb{F}_q^2$; then $Mn(1)=Mt$ for some $t\in T$, so $-G(M)=G(Mn(1))=G(Mt)=G(M)$ and $G(M)=0$.
A matrix $M$ of rank $2$ satisfies $Mg=M$ only for $g=I$, so $\Delta$ acts freely on the $(q^N-1)(q^N-q)$ matrices of rank $2$; the functions $G$ are then determined by one free value on each $\Delta$-orbit, which gives the dimension. *q.e.d.*

**Remark 6.4** In representation-theoretic terms, $\mathrm{SL}(2,q)$ acts freely on the $N\times2$ matrices of rank $2$, so the functions on them form a multiple of the regular representation, and by Proposition 6.3 the $-(q^N+1)$-eigenspace is its $\eta$-isotypic part under $\Delta$.
Only the $q/2$ cuspidal representations $\pi$ of $\mathrm{SL}(2,q)$ contribute: each has a unique line fixed by $T$, and $n(1)$ acts on it by $-1$. (For a cuspidal representation parametrised by a nontrivial character $\chi$ of $T$, the character values on $T\setminus\{1\}$ are $-\chi(t)-\chi(t)^{-1}$, so the $T$-fixed space has dimension $\frac1{q+1}(q-1+2)=1$; the elements of $n(1)T$ are non-identity unipotents with cuspidal character value $-1$, so the trace on the fixed line is $-1$.) These are the standard character values of $\mathrm{SL}(2,q)$ for $q$ even (see [DM], the character table of $\mathrm{SL}(2,q)$; for $q=2$, $\mathrm{SL}(2,2)\cong S_3$ and the one cuspidal representation is the sign character of degree $1$). Indeed, the trivial representation has no $\eta$-isotypic vector; the Steinberg representation restricted to $T$ is the regular representation minus the trivial one; a principal series representation is induced from a character $\lambda$ of the Borel subgroup $B\ni n(1)$ that is trivial on its unipotent radical $U$ (for $q>2$ every character of $B$ is trivial on $U$; for $q=2$, $U=B=\langle n(1)\rangle$ and $B/U$ is trivial, so the trivial character is the only principal-series parameter), and since $\mathrm{SL}(2,q)=BT$ with $B\cap T=1$ its $T$-fixed vector is the function $f(bt)=\lambda(b)$ on $G=BT$ (supported on all of $G$, not the indicator of a $B$-coset), on which $n(1)\in U$ acts trivially, i.e. by $+1$; and the dimension $|\mathrm{SL}(2,q)|/|\Delta|=\frac q2(q-1)$ of the $\eta$-isotypic subspace of the regular representation is then exhausted by the $q/2$ cuspidal representations of degree $q-1$.
This explains the dimension $\frac q2\cdot\frac{(q^N-1)(q^{N-1}-1)}{q+1}$.
It also suggests why constructions for even $N$ use $\mathbb{F}_{q^2}$-structures (as in [CP]): $\mathcal{F}$ carries the twisted eigenvectors $Dy$ (Proposition 6.3) to functions on $\mathbb{F}_{q^2}^N\setminus\{0\}=(\mathbb{F}_q^2)^N\setminus\{0\}$ invariant under the norm-one group $\mu_{q+1}\cong T$.

## 7. The binary case: an elementary proof

For $q=2$ we have $\mathrm{Tr}=\mathrm{id}$, $a_0\equiv0$ (with $\delta=1$), $X=X_N=\{Q_N=1\}$ and $S=S_2$ with $S_{w,w'}=(-1)^{B(w,w')}$ for $w\ne w'$.
Let $(\mathcal{F}_N f)(w)=\sum_{v\in V_N}(-1)^{B(w,v)}f(v)$ be the full symplectic Fourier transform on $V_N=\mathbb{F}_2^{2N}$ (so $\mathcal{F}_N^2=4^N$) and


$$
E^{-}_N=\{f\colon V_N\to \mathbb{R}: f|_{V_N\setminus X_N}=0, \mathcal{F}_N f=-2^N f\}.
$$



**Proposition 7.1** $y\in \mathbb{R}^{X_N}$ satisfies $Sy=-(2^N+1)y$ iff its extension $f$ by zero lies in $E^{-}_N$.

*Proof.* For $w\in X_N$, $(\mathcal{F}_N f)(w)=(Sy)(w)+y(w)$. If $\mathcal{F}_Nf=-2^Nf$ on $X_N$, Parseval gives $\sum_{w}(\mathcal{F}_N f)(w)^2=4^N\|f\|^2=\sum_{w\in X_N}(\mathcal{F}_N f)(w)^2$, so $\mathcal{F}_N f=0$ off $X_N$. *q.e.d.*

Split $V_N=H\perp V_{N-1}$ with $H=\{0,e,e^*,e^+\}$ a hyperbolic plane, $e^+=e+e^*$, $Q(e)=Q(e^*)=0$, $Q(e^+)=1$, and write $f_h(v)=f(h+v)$ for $h\in H$, $v\in V_{N-1}$.

**Lemma 7.2** (Splitting lemma) Let $N\ge1$ and $f\in E^{-}_N$. Put $g_{\pm}=f_0\pm f_{e^+}$ and $h_{\pm}=f_e\pm f_{e^*}$. Then $h_-\in E^{-}_{N-1}$, $\|h_+\|^2=\|g_+\|^2$ and


$$
2\|f\|^2=3\|g_+\|^2+\|h_-\|^2.
$$



*Proof.* For $x\in H$, $(\mathcal{F}_N f)(x+w)=\sum_{h\in H}(-1)^{B(x,h)}(\mathcal{F}_{N-1}f_h)(w)$, and $B(x,h)=1$ iff $x,h$ are distinct and nonzero. Writing out $\mathcal{F}_Nf=-2^Nf$ at $x=0,e,e^*,e^+$ gives four equations; their combinations give $\mathcal{F}_{N-1}h_-=-2^{N-1}h_-$, $\mathcal{F}_{N-1}h_+=-2^{N-1}g_-$ and $\mathcal{F}_{N-1}g_-=-2^{N-1}h_+$.
The functions $f_0,f_e,f_{e^*}$ are supported on $X_{N-1}$ and $f_{e^+}$ off it, so $h_-\in E^{-}_{N-1}$ and $\|g_-\|^2=\|f_0\|^2+\|f_{e^+}\|^2=\|g_+\|^2$.
Since $\mathcal{F}_{N-1}$ is symmetric, $-2^{N-1}\|g_-\|^2=\langle \mathcal{F}_{N-1} h_+,g_-\rangle=\langle h_+,\mathcal{F}_{N-1} g_-\rangle=-2^{N-1}\|h_+\|^2$.
Finally $2\|f\|^2=2\|f_0\|^2+2\|f_{e^+}\|^2+\|h_+\|^2+\|h_-\|^2=3\|g_+\|^2+\|h_-\|^2$. *q.e.d.*

**Theorem 7.3** If $f\in E^{-}_N$ is integer-valued, then $\|f\|^2\equiv0\pmod 3$.

*Proof.* Induction on $N$, with $E^{-}_0=0$. By Lemma 7.2, $2\|f\|^2=3\|g_+\|^2+\|h_-\|^2$, where $h_-$ is integer-valued and lies in $E^{-}_{N-1}$, so $3\mid\|h_-\|^2$ by induction; hence $3\mid 2\|f\|^2$ and $3\mid\|f\|^2$. *q.e.d.*

Together with Propositions 2.1, 2.2 (for $q=2$ the even part is $|S_2|=J-I$) and 7.1 this reproves Theorem 1.2 for $q=2$; this is the argument formalised in Section 8. (The proof does not use Parseval in Lemma 7.2, only the symmetry of $\mathcal{F}$.)

**Proposition 7.4** Let $N$ be even and let $\theta$ be an $\mathbb{F}_2$-linear map of $U=\mathbb{F}_2^N$ with $\theta^2+\theta+1=0$. (For even $N$ such a $\theta$ exists, for instance as $N/2$ blocks of the companion matrix of $x^2+x+1$.) Then $f=(-1)^{u\cdot\theta(u^*)}1_{X_N}$ lies in $E^{-}_N$. Hence $\mathcal{Q}^-(2N+1,2)$ has a relative hemisystem for every even $N\ge2$.

*Proof.* Let $\Phi(u,u^*)=(-1)^{u\cdot\theta(u^*)}$. Summing over $u$ first, $\mathcal{F}_N\Phi=2^N(-1)^{Q_N}\Phi$, because $\theta^{-1}=\theta+1$. With $f'=\Phi1_{V_N\setminus X_N}$ this reads $\mathcal{F}_N(f+f')=2^N(f'-f)$; applying $\mathcal{F}_N$ again, $\mathcal{F}_N(f'-f)=2^N(f+f')$, so $\mathcal{F}_Nf=-2^Nf$.
By Propositions 7.1, 2.2 and 2.1, the $\pm1$-vector $f|_{X_N}$ gives a relative hemisystem. *q.e.d.*

### Equivalent forms for $q=2$

For $N\ge2$, the quadratic forms of minus type polarising to $B$ are the forms $Q_N+B(w,\cdot)$, $w\in X_N$, and the symplectic regular two-graph $\Omega^-_N$ on them (see [T; NS]) has Seidel matrix $S$ (up to switching; we fix the representative $S$, not $-S$), with eigenvalues $2^{N-1}-1$ and $-(2^N+1)$. (For a graph with adjacency matrix $A_\Gamma$ the Seidel matrix is $S=J-I-2A_\Gamma$, so $A_\Gamma=(J-I-S)/2$.)
A graph in its switching class with Seidel matrix $D_ySD_y$, $D_y=\mathrm{diag}(y)$, $y\in\{\pm1\}^{X_N}$, is regular of valency $k$ iff $Sy=(|X_N|-1-2k)y$, and the valency $2^{2N-2}+2^{N-2}$ corresponds to $-(2^N+1)$; for $N\ge3$ such a graph is then strongly regular (a nontrivial regular graph with two restricted adjacency eigenvalues is strongly regular; for $N=2$ it is $K_6$).
Write $\Gamma_y$ for the graph with adjacency $y(w)y(w')(-1)^{B(w,w')}=-1$. So the regular graphs of this valency in the switching class are exactly the graphs $\Gamma_y$ belonging to relative hemisystems of $\mathcal{Q}^-(2N+1,2)$, and the complement of $\Gamma_y$ is the collinearity graph induced on the relative hemisystem.
Cossidente and Pavese [CP, Proposition 4.3] showed that the latter graph is strongly regular with $v=2^{N-1}(2^N-1)$ and $k=(2^{N-2}-1)(2^N+1)$ for every relative hemisystem of $\mathcal{Q}^-(2N+1,2)$, $N\ge3$; for $N=5$ its parameters are $(496,231,102,112)$.

**Corollary 7.5** For odd $N\ge3$ the switching class of $\Omega_N^-$ contains no regular graph of valency $2^{2N-2}+2^{N-2}$; for $N=5$ there is no $\mathrm{srg}(496,264,144,136)$ in the switching class of the symplectic two-graph on $496$ points and no $\mathrm{srg}(496,231,102,112)$ in that of its complement.

*Proof.* A regular graph $\Gamma$ in the switching class has adjacency matrix $(J-I-D_ySD_y)/2$ with $D_y=\mathrm{diag}(y)$, $y\in\{\pm1\}^{X_N}$, and valency $k$ iff $Sy=(|X_N|-1-2k)y$; for $k=2^{2N-2}+2^{N-2}$ with $N\ge3$ this is $Sy=-(2^N+1)y$, excluded by Theorem 1.2 (which covers $q=2$). The complement corresponds to $-S$ and valency $|X_N|-1-k$. For $N=5$, $|X_5|=496$ and the two parameters are $(496,264,144,136)$ and its complement $(496,231,102,112)$ (the latter are the parameters of the graph on a relative hemisystem in [CP, Proposition 4.3]; [BNS, Section 7.1] attaches the same two parameter sets to the two switching classes of symplectic two-graphs, with the labelling by type depending on the sign convention for $S$). *q.e.d.*

Bailey, Nagy and Smaldore [BNS, Section 7.1] remark that for odd $m$ it is in general not known whether a strongly regular graph with these parameters exists.
Corollary 7.5 does not settle that question: it excludes such graphs only from the switching class of the symplectic two-graph, and the existence of an $\mathrm{srg}(496,231,102,112)$ outside it remains open as far as we know.


**Corollary 7.6** For odd $N\ge3$ the graph $NO^+(2N,2)$ on the nonsingular vectors of plus type (two distinct vectors adjacent iff $B(w,v)=0$) has no intriguing set of size $|X_N|/2$ for its negative restricted eigenvalue $-(2^{N-1}+1)$: no subset $Y\subseteq X_N$ of size $|X_N|/2$ whose centred indicator $\mathbf 1_Y-\frac12\mathbf 1$ is an eigenvector of its adjacency matrix (an intriguing set in the sense of [CPS]).

*Proof.* By character orthogonality, $\sum_{v\in X_N}(-1)^{B(w,v)}=2^{N-1}$ for $w\in X_N$, so $(S+I)\mathbf 1=2^{N-1}\mathbf 1$, i.e. $S\mathbf 1=(2^{N-1}-1)\mathbf 1$, and every $y$ with $Sy=-(2^N+1)y$ has $\sum_wy(w)=0$. The adjacency matrix of $NO^+(2N,2)$ is $(J-I+S)/2$, which is regular and, on $\mathbf 1^\perp$, has the two restricted eigenvalues $2^{N-2}-1$ (from $S\mathbf 1=(2^{N-1}-1)\mathbf 1$) and $-(2^{N-1}+1)$ (from the $S$-eigenvalue $-(2^N+1)$). A subset $Y\subseteq X_N$ of size $|X_N|/2$ has $\mathbf 1_Y=\frac12\mathbf 1+\frac12y$ with $y\in\{\pm1\}^{X_N}$ and $\sum_wy(w)=0$; it is an intriguing set for the eigenvalue $-(2^{N-1}+1)$ iff $\mathbf 1_Y$ lies in the span of $\mathbf 1$ and the $-(2^{N-1}+1)$-eigenspace, i.e. iff $Sy=-(2^N+1)y$. By Theorem 1.2 no such $y$ exists for odd $N\ge3$. *q.e.d.*

## 8. Formal verification in Lean

The package `relhemi-lean` (Lean 4.25.0, Mathlib v4.25.0; 14 files in `RelHemi/` and two root files, 2689 lines, of which `RelHemi/Bridge.lean` is the layer-10 bridge module added in the pinned tree; no `sorry`; all 47 `#print axioms` checks in `Check.lean` report only `propext`, `Classical.choice`, `Quot.sound`) has two parts. The development is the author's, shipped with the supplement; the pinned tree is at commit `49bc185b28e961eade1435813016d40bda7e8228` together with the gate script, the tamper tests and `RelHemi/Bridge.lean`.

### Part I: the elementary proof for q=2 (namespace RelHemi)

- `Basic`: $V_N=\mathrm{Fin}\,N\to\mathbb{F}_2\times\mathbb{F}_2$, $Q_N$, $B$, $\mathcal{F}$; character orthogonality, $\mathcal{F}^2=4^N$, symmetry, Parseval, and the splitting of $\mathcal{F}$ along $V_{n+1}=H\oplus V_n$;
- `Split`: the integral versions of Lemma 7.2 (`step_D`: the sliced function is in E; `step_norm`: the final norm identity) and Theorem 7.3 (`three_dvd_nsq`); the separate equality $\|h_+\|^2=\|g_+\|^2$ of the real-valued lemma is not separately stated;
- `Count`, `Seidel`, `Quadric`: $|X_N|\bmod 3$, the integral one-direction part of Proposition 7.1 (`isE_of_weak`), the model of $\mathcal{Q}^-(2N+1,2)$ and `no_relhemi_eigenvector`;
- `Incidence`: the forward implication of the eigenvector criterion of Proposition 2.1 in abstract form (`eigen_of_balanced`: a balanced family gives the eigenvector equation; also used in Part II) and `no_relative_hemisystem`.

### Part II: every even q (namespace RelHemiQ)

$K$ is any finite field with `CharP K 2`; $V=\mathrm{Fin}\,N\to K\times K$.
- `Q/Field`: the Artin–Schreier subgroup $\{r^2+r\}$ has index $2$ (`card_AS`); $\psi=\pm1$ according to membership; $\psi$ is additive (`ψ_add`), $\psi(x^2)=\psi(x)$, nontrivial, and orthogonal on $K^N$ (`sum_ψ_dot`).
- `Q/Mixed`: the partial Fourier transform $\mathcal{F}$, the matrices acting on $N\times2$ matrices, Lemma 3.1(3) in the form $q^N\,(\mathcal{F} z)(Mt)=\mathcal{F}(K_tz)(M)$ (`FT_act`) and Parseval (`nsq_FT`).
- `Q/Torus`: Lemma 4.1: $T$ is closed under products and inverses (`mul_mem_T`, `inv_mem_T`), $T=\{I\}\cup\{t_r\}$ (`T_eq`), $|T|=q+1$ (`card_T`), and $T$ acts freely on nonzero matrices (`act_inj`, via `det_e_ne_zero`).
- `Q/Main`: Theorem 1.4 in the reformulation with $z$ (the variable $z=Dy$ of the proof): if $z$ vanishes off $X$ and $\sum_vM(w,v)z(v)=-q^{N+1}z(w)$ on $X$, where $M(w,v)=\sum_r\psi(\kappa_rB(w,v)+r^2(Q_N(w)+Q_N(v)))=q\,(D(S_q+I)D)_{w,v}$, then $(q+1)\mid\|z\|^2$ (`main_div`); with `sum_kern`, `invariant` and the orbit count `orbit_div`.
- `Q/Geometry`: the quadric $Q_N(w)+a^2+ab+\delta b^2$ ($\psi(\delta)=-1$; anisotropy `aniso_q`, polar form `QE_add`), the set $\mathcal{O}$ (`inO`), collinearity (`AdjQ`), the fibres $\{a_0,a_0+1\}$ (`fib_eq_pair`), and for $Z_c(w)=\sum_{a\in\mathrm{fib}_\delta(w)}\psi(ca)\sigma(w,a,1)$ (where $\mathrm{fib}_\delta(w)=\{a\in K:a^2+a=Q_N(w)+\delta\}$) the transformed eigen-equation $\sum_vM_c(w,v)Z_c(v)=-q^{N+1}Z_c(w)$ for every $c$ (`eig_Z`: the transformed eigen-equation; a reformulation of the equations used for Propositions 2.2 and 5.2, not the projection identity $D(S_q+I)D=q^{N-1}(I-(q+1)P)$ or the $\iota$-block decomposition; $M_{c_0}=qD(S_q+I)D$ holds on $X\times X$ for $\psi(c_0)=-1$. For the graph eigenvector the fibre sum is $Z_{c_0}=2Dy$ once the even part vanishes, a factor $4$ in the squared norm, invertible modulo $q+1$).
- `Q/Even`: the even part $Z_0$ vanishes (`even_zero`; Remark 6.2).
- `Q/Final`: $\sum_w\psi(Q_N(w))=q^N$, $2|X|=q^{2N}-q^N$, and the main statements `no_relhemi_eigenvector_q` and `no_relative_hemisystem_q`.

### What is not formalised

The final theorems take as hypotheses a family of subsets of $\mathcal{O}$ with $(q^N+1)g_1$ members through each point, $g_1>0$ through each collinear pair and none through a non-collinear pair. For the generators of $\mathcal{Q}^-(2N+1,q)$ not contained in $\Pi$ these are the classical counts used in Proposition 2.1 (standard polar-space counts; see [CP, Section 2] and [BKLP]); we checked them by computer for $\mathcal{Q}^-(7,2)$ only and for no case with $q>2$: $765$ generators were enumerated; $630$ of them are exterior (the other $135$ lie in $\Pi$; $630=56\cdot45/4$, since $|\mathcal{O}|=56$, $g_0=45$ and $q^{N-1}=4$), giving $g_0=45$ and $g_1=5$. The geometric specialisation of the family theorems is for $N\ge2$; for $N=1$ the generators not in $\Pi$ are the singleton subsets of $\mathcal{O}$ and are handled separately (Corollary 1.3).
Also not formalised are: the definition of generators and the fact that all non-degenerate parabolic hyperplane sections are equivalent (the Lean statements are about the model of Section 2); Propositions 5.2 and 5.3 as stated (the projection identities; Lean has the ingredients `eig_Z`, `char_expand` and the Cauchy–Schwarz route); Lemma 3.1(1),(2); the $n(1)$-inversion of Lemma 4.1; the full ι-block decomposition of Proposition 2.2; the identification of $\psi$ (defined through the Artin–Schreier subgroup) with $(-1)^{\mathrm{Tr}}$, and any bridge from the ad hoc matrix structures `M2`, `T`, `act` to projective geometry (the reading of `AdjQ` as the collinearity graph is by inspection); the valency of the collinearity graph (the row-sum statement of Lemma 2.3; `nbr_sum` is only the fibre-sum identity) and the group property of $T_{\mathrm{s}}$ (Lemma 4.2 states the subgroup; Lean has the elements `spl` and `spl_det` only, and Remark 6.2 avoids using it); Proposition 2.1 as a statement about the generators (its combinatorial content is `eigen_of_balanced`, the eigenvector criterion for an abstract balanced family; the identification of the generator counts with $(q^N+1)g_1$ is not formalised); Corollary 1.3, which rests on [CP; PW]; Corollaries 1.5 and 6.1; Theorem 1.7; the converse direction of Proposition 7.1; Propositions 6.3 and 7.4; and Corollaries 7.5 and 7.6.
The formal content is therefore the statement `no_relhemi_eigenvector_q`, whose only geometric hypotheses are $N$ odd and $\psi(\delta)=-1$ (the function $\sigma$ still carries the $\pm1$-valuedness and eigen-equation hypotheses), and its consequence for families with the stated counts.
The declarations named here but not in the 47 `#print axioms` checks (for example `mul_mem_T`) are covered by the 423-constant sweep of the gate script; among the ten declarations with no mutant generated are `isE_of_weak`, `step_D` and `mul_mem_T`, and both Part II final statements are among the stmt-invalid probes of layer 8. The 47 main declarations and the 42 bridge declarations are reported separately: 34 of the 42 bridge declarations are `rfl`/`Iff.rfl` restatements of local definitions and none identifies a local notion with a Mathlib algebraic structure (the module docstring of `Bridge.lean` says so). The development builds in under a minute on top of Mathlib (`lake build && lake env lean Check.lean`).

## 9. Computations

All statements are proved by hand, and the Lean core of Section 8 formalises a reformulation of Theorem 1.4 (`main_div`, in the variable $z=Dy$) and the core of Theorem 1.2 (`no_relhemi_eigenvector_q`, `no_relative_hemisystem_q`). As further independent checks (scripts in the supplementary package):
- For $(q,N)\in\{(2,2),(2,3),(4,2),(4,3),(8,2)\}$: $S_q$ was built from the $\beta$-formula of Section 2; $T$ was checked to be a group of order $q+1$ inverted by $n(1)$; the identity


$$
\textstyle\sum_{t\in T\setminus\{I\}}\omega(t)|_{X\times X}=-q^{1-N}D(S_q+I)D
$$


was verified entrywise in exact integer arithmetic; with $M=D(S_q+I)D$ we checked $(q^{N-1}I-M)^2=(q+1)q^{N-1}(q^{N-1}I-M)$ and computed the rank of the verified idempotent, $\mathrm{tr}(q^{N-1}I-M)/((q+1)q^{N-1})=(q^N-1)(q^N-q)/(2(q+1))$ (namely $1,7,18,378,196$); the program builds $T$ as $\mathbb{F}_q[t_0]\cap\mathrm{SL}(2,q)$ and the explicit $t_r$ shape is checked in `new_checks`; and for three random projection columns $z$ (eigenvectors by the verified idempotency; columns may repeat) the function $\mathcal{F} z$ was checked to be $T$-invariant with $\mathcal{F} z(0)=0$.
- For $(q,N)\in\{(2,3),(4,2),(4,3),(8,2)\}$: the identity of Proposition 5.3, idempotency of $P_{\mathrm{s}}$, and the spectrum of $|S_q|$ (e.g. $\{975^1,15^{1365},(-33)^{650}\}$ for $(4,3)$).
- The collinearity graph of $\mathcal{Q}^-(7,4)\setminus\mathcal{Q}(6,4)$, built directly from its projective points by the separately written program of Section 11.2 (`records/repro/independent/indep_relhemi.py`), has the spectrum predicted by Theorem 1.7:


$$
\{975^1, 15^{3003}, (-33)^{650}, (-65)^{378}\}.
$$


- For $q=2$, $N=2,\dots,5$ the integer kernels of $S+(2^N+1)I$ (GAP, `NullspaceIntMat`) have ranks $1,7,35,155$ and Gram matrices divisible by $3$; for $q=4$ the $5$-divisibility of the saturated eigenlattices was checked $5$-adically for $N=2,3$ (our original computational nonexistence check for $\mathcal{Q}^-(7,4)$; the general theorem does not depend on it).
- Independent recomputation (scripts in `code/v4_checks`). The quadric was built from its projective points in the same interleaved form $Q_N+a^2+ab+\delta b^2$ with the default hyperplane $b=0$ (and a random nonsingular hyperplane $p^\perp$ in the two $\mathrm{alt}=1$ runs), without the $S_q$/$X$ model of Section 2; the collinearity graph on the points outside a hyperplane $p^\perp$ has the spectrum of Theorem 1.7 for $(q,N)\in\{(2,2),(2,3),(2,4),(2,5),(4,2),(8,2)\}$, also for a randomly chosen nonsingular point $p$ (its polar hyperplane $p^\perp$) when $(q,N)=(2,3),(4,2)$. The $(4,3)$ full spectrum is floating-point from the separately written program (Section 11.2); both 4032-vertex cases $(8,2)$ and $(4,3)$ are also certified exactly in integer arithmetic by `records/repro/independent/exact_spectrum_4032.py`: $(A-kI)(A-\lambda_1I)(A-\lambda_2I)(A-\lambda_3I)=0$ entrywise, the traces $\mathrm{tr}\,A^j$ ($j=1,2,3$) exact, and the four multiplicities recovered from them by the Vandermonde system; the exact block checks are `torus_check` (rank $378$ of the verified idempotent) and the trace formulas of Section 6 (the spectrum of $|S_4|$ printed by `even_check` is itself a floating-point eigenvalue computation, not an exact check).
- Eigenlattices by Hermite normal form (exact). For $(q,N)=(2,2),(2,3),(2,4),(4,2)$ a $\mathbb{Z}$-basis of $L$ has Gram matrix divisible by $q+1$ (Corollary 6.1); the nonzero Smith invariant factors of the Gram matrix (with multiplicities) are $6$; $6^6,12$; $6^{26},12^8,24$; and $10^8,20^{10}$, respectively. In these four cases the Gram matrix is in fact divisible by $2(q+1)$; we have not proved this in general.
- For every basis vector $y$ in these four cases, $\mathcal{F}(Dy)$ vanishes on the matrices of rank at most $1$, is $T$-invariant and changes sign under $n(1)$ (Proposition 6.3).
- For $q=2$, $N=4$, twelve relative hemisystems of $\mathcal{Q}^-(9,2)$ from Proposition 7.4 (different $\theta$, pairwise distinct up to complement) meet pairwise in $48$, $60$ or $72$ points, all multiples of $3$ (Corollary 1.5).
- Definition-level checks: for $q=2$, $N=2,4$ the relative hemisystems of Proposition 7.4 meet every generator not in $\Pi$ in $2^{N-2}$ points; a relative hemisystem of $\mathcal{Q}^-(5,4)$ found by CP-SAT meets all $1020$ lines not contained in $\Pi$ correctly (85 of the $1105$ generators lie in $\Pi$); and the generator counts for $\mathcal{Q}^-(7,2)$ above.
- Further checks (scripts in `code/q2_and_q4_v1`): `relhemi.py` builds $\mathcal{Q}^-(2n+1,q)\setminus\mathcal{Q}$ from the projective points and computes the spectrum and the multiplicity of $-(q^n+1)$ for $(q,n)=(2,3)$ and $(2,4)$; `solve_rel.py` runs the CP-SAT eigenvector search (INFEASIBLE for $(2,3)$, OPTIMAL with a verified solution for $(2,4)$); `posctl.py` is the positive control for $q=4$, $N=2$ (a verified $\pm1$-vector with $S_4y=-17y$); `buildq4.py` writes the reduced signed matrix $S_4$ and `defcheck_q4.py` checks a relative hemisystem of $\mathcal{Q}^-(5,4)$ against every line; `mkmat.py` writes $S+(2^M+1)I$ for the $p$-adic cross-check `sat3fast_q2.py`; and `even_construction.py` checks the bent twisted-self-dual identity $\mathcal{F}_N\Phi=2^N(-1)^{Q_N}\Phi$ of Proposition 7.4. The row-sum assertion of `even_check.py` (four pairs) also checks the valency $k=(q^N+1)(q^{N-1}-1)$ of Lemma 2.3 for those cases.



These computations were re-run from a fresh unpack of the supplement on the local machine and two further machines (Section 11.2, `REPRO.md`): every shipped non-GAP log line is matched, and the separately written program confirms the spectrum of Theorem 1.7 for the seven pairs $(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)$ (with the two 4032-vertex cases certified exactly by `exact_spectrum_4032.py`) and the divisibility of Theorem 1.4 / Corollary 6.1 for $(2,2),(2,3),(2,4),(4,2)$ (with the $q=2$, $N=2$ control $\pm1$-eigenvector of squared norm $6$).

## 10. Further remarks

1. Formalising the classical generator counts (the number of generators of $\mathcal{Q}^-(2N+1,q)$ through a point and through a line, for $N\ge2$), together with the identification of the Lean family with the projective generator family, would remove the last hypothesis from the Lean theorems. Two cheap additions would also tie the formal model more closely to the geometry: the cardinality $|\mathcal{O}|=q^N(q^N-1)$ and the valency $(q^N+1)(q^{N-1}-1)$ of `AdjQ`, and an explicit $\pm1$-eigenvector for $N=2$ over $\mathbb{F}_2$, which shows that the eigenvector hypothesis is satisfiable when $N$ is even.
2. For even $N$, Proposition 6.3 describes relative hemisystems as the $\pm1$-vectors $y$ on $X$ for which $\mathcal{F}(Dy)$ is supported on matrices of rank $2$, invariant under $\mu_{q+1}$ acting on $\mathbb{F}_{q^2}^N$ and anti-invariant under $n(1)$; this may help to construct or classify them, for instance for $\mathcal{Q}^-(5,q)$, where several families are known [PW; C; BLS].
3. Corollary 1.5 restricts the automorphisms of a relative hemisystem $\mathcal{R}$ for even $N$: for every collineation $g$ fixing $\mathcal{Q}$, the number of points of $\mathcal{R}$ moved out of $\mathcal{R}$ by $g$ is divisible by $q+1$. Restrictions of this kind on collineations were used for Cameron–Liebler line classes in [Bcoll].
4. Theorem 1.4 and Corollary 6.1 are statements about the integral eigenlattice $L$, in the spirit of the lattice criteria for $m$-ovoids of $\mathcal{W}(3,q)$ and for Cameron–Liebler line classes in [Bmov; Bcl]. It would be interesting to determine the discriminant group of $L$ in general (see Section 9 for small cases), and to decide whether its Gram matrix is always divisible by $2(q+1)$.
5. The same torus argument applies verbatim to any integer vector in the $-(q^N+1)$-eigenspace, e.g. to weighted intriguing sets of the collinearity graph on $\mathcal{O}$.


## 11. Verification

### 11.1 What was checked

Every numbered statement has a check record in the deposit (`STATEMENT_SHEET.md`, `LAYER13_BLIND.md`, `LAYER14.md`, `LAYER15_CLAIMS.md`, `REVIEW_TRIAGE.md`, `SUPPLEMENT_ERRATA.md`; the layers 1–15 are the series' verification ladder — layers 1–9 the Lean battery, 10 definition bridges, 11 name anchors, 12 review, 13 blind restatement, 14 restatement audit, 15 claim table — and their records are in the deposit): the proof-type statements rest on their printed proofs, and the computations of Section 9 are finite confirmations, not steps of a proof. The prior-art gate is Section 12 and `GATE.md` (26 rows: 22 rows frozen at 18:27Z, C23–C25 added in the round-1 concordance and C26 after the round-4 review, every post-freeze edit listed in the amendment log; decision GO: `NONE-FOUND` for the new claims (Corollary 7.6 included), `EXISTS-PARTIAL` for Corollaries 1.3, 1.5 and 7.5 / Theorem 1.7 / Proposition 2.1 / Proposition 7.4 / Remark 3.2 / Problem 1.1, all worded as corollaries or quotes of the cited work). The text was reviewed by four automated review families with the same full remit on frozen revisions r1, r2 and r3, and by one of the reviewing families alone on the frozen r6 text (layer 12, `REVIEW_TRIAGE.md`, round 4); the reports are of limited depth and are not mutually independent. The blind restatement (layer 13, `LAYER13_BLIND.md`) was redone on the r3 frozen text by one of the reviewing families given only the stripped mathematical text, and a blind Lean restatement of the formalised statements written from the same blind text was compared with the Lean core by inspection (the stage-6 draft is not type-checked); the restatement audit (layer 14, `LAYER14.md`) and the claim table (layer 15, `LAYER15_CLAIMS.md`) were written after it. The Lean core ran the battery of layers 1–9 on its pinned commit (`records/lean_battery/relhemi_lean_report.md`); the 13 author modules in `lean/` are byte-identical to those of the supplement and the root `RelHemi.lean` only adds the `import RelHemi.Bridge` line (`records/lean_vs_supplement.txt`); it carries the layer-10 definition-bridge module `RelHemi/Bridge.lean` (42 bridge declarations reported separately from the 47 main declarations: 34 are `rfl`/`Iff.rfl` restatements of local definitions and 8 are short elementary lemmas (the polar-form identity, membership and sign restatements, existence unpackings, a character-sum restatement); none ties a local notion to a Mathlib structure, and the layer-9 heuristic flags 20 notions as no-bridge and is unreliable in both directions, e.g. `F`, `FT`, `IsE` are flagged no-bridge although `Bridge.lean` has lemmas for them), and the name anchors of layer 11 are checked by `namecheck.py` against the `lean/` tree. No independent human referee has read the paper (the author's hand check apart). The reviewing is automated.

### 11.2 Reproduction and a separate re-implementation

The supplement `relhemi-v4-supplement.zip` (77 files, 76 lines in `SHA256SUMS`) was unpacked fresh and `sha256sum -c SHA256SUMS` holds for all 76 listed files on the local machine and on two further machines (machine A and machine B; the per-machine log directories `records/repro/mA_out`, `mB_out`, `mC_out` hold the local machine, machine A and machine B respectively; `relhemi-v4-supplement.zip` and `code/v4_checks` are file names of the author's deposit). Every computation claimed in Section 9 was re-run from the fresh unpack on machines A and B (and the local machine); the separately written programme was run on the local machine: the `general_q` scripts for every stated pair $(q,N)$, the `v4_checks` spectrum, Hermite-normal-form and intersection checks for every stated case, and the `q2_and_q4_v1` scripts for the definition-level, CP-SAT, positive-control and $p$-adic checks (`REPRO.md` Sections 1–2, per-machine logs in `records/repro/mA_out`, `mB_out`, `mC_out`). The GAP-based integer-kernel check of the older checks is not available on the reproduction machines (GAP is not installed); it was reproduced with exact Hermite-normal-form kernels in `python-flint` (`records/repro/vn_repro.py`, giving the same ranks $1,7,35,155$, Gram divisible by $3$, and for $q=4,N=2$ rank $18$ with Gram divisible by $5$), and the two splitting-identity controls were re-run with those kernels. The shipped `exactq4.py` check (b) for N=2 tested $|S_4|+65I$ instead of $|S_4|+17I$ (hard-coded 65); the corrected run (`records/repro/fix_exactq4.py`) confirms that $|S_4|+17I$ is nonsingular modulo 1000003 (120 of 120), and N=3 is unchanged (`SUPPLEMENT_ERRATA.md` §11). All outputs of the three machines agree up to paths and timing, and every line of the shipped non-GAP logs is matched by the re-run (literally, or after normalising timing, path and line wrapping; the two GAP logs are matched by their semantic values), as recorded by `records/repro/compare_outputs.py` against the local machine's outputs (`records/repro/mA_out`; `REPRO.md` Section 3). The three machines share the same `python-flint` and `ortools` versions, so the three-machine runs test determinism rather than library independence.

A separately written programme (`records/repro/independent/indep_relhemi.py`) has its own finite-field tables (a different irreducible polynomial for $\mathbb{F}_8$) and its own projective-point model of $\mathcal{Q}^-(2N+1,q)$, but uses the same interleaved form and coordinates, the same `numpy.linalg.eigvalsh` clustering and the same `python-flint` HNF-transform construction as the shipped code, and shares idioms with the author's programs: it is not independent beyond its field tables. It confirms the spectrum of Theorem 1.7 for $(q,N)=(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)$ (comparison of all four eigenvalues with multiplicities after residual-checked integer clustering, residual $<10^{-3}$; cardinality $|\mathcal{O}|=q^N(q^N-1)$, symmetry and degree checks; exact integer trace checks $\mathrm{tr}(A^k)$, $k=1,2,3$, for the cases with $|\mathcal{O}|\le1200$), the rank and Gram/norm divisibility of Theorem 1.4 and Corollary 6.1 for $(q,N)=(2,2),(2,3),(2,4),(4,2)$, the control that for $q=2$, $N=2$ the kernel contains a $\pm1$-eigenvector (squared norm $6\equiv0\pmod3$), and the residue controls ($|X|\bmod(q+1)=1$ for odd $N$, $0$ for even $N$). For the two 4032-vertex cases $(8,2)$ and $(4,3)$, which the floating-point programme reaches only with rounding, `records/repro/independent/exact_spectrum_4032.py` certifies the spectrum in exact integer arithmetic: $(A-kI)(A-\lambda_1I)(A-\lambda_2I)(A-\lambda_3I)=0$ entrywise in int64 (intermediates below $2^{53}$ in float64 BLAS), $\mathrm{tr}\,A^j$ for $j=1,2,3$ exact, and the four multiplicities recovered from $(n,\mathrm{tr}\,A,\mathrm{tr}\,A^2,\mathrm{tr}\,A^3)$ by the Vandermonde system in rational arithmetic; both cases match Theorem 1.7 (`records/repro/independent/exact_4032.log`, 27 s).

### 11.3 Lean core and battery

The Lean core is the author's development of Section 8 pinned at commit `49bc185b28e961eade1435813016d40bda7e8228` (`lean/`, 14 files in `RelHemi/` plus `RelHemi.lean` and `Check.lean`, 2689 lines, with the gate script `gate.sh`, the tamper suite `tests/tamper.sh` and the layer-10 module `RelHemi/Bridge.lean`). The gate script reports `PASS (89 declarations, standard axioms only)`: 47 `#print axioms` declarations of `Check.lean` and 42 bridge declarations, reported separately (34 of the 42 bridge declarations are `rfl`/`Iff.rfl` restatements of local definitions; none ties a local notion to a Mathlib algebraic structure), after a sweep of 423 constants with 0 nonstandard axioms (`records/lean_gate/gate_last.log`). The battery on the same commit (`records/lean_battery/relhemi_lean_report.md`) gives: tamper suite 8/8 planted statement defects rejected; conclusion mutations 191 theorems, 385 mutants, 383 killed, 2 survivors (both the trivial mutant `False` $\to$ `True` of `no_pm_one_eigenvector` (the intermediate Seidel form) and `no_relhemi_eigenvector_q`, which remains a true statement), 10 declarations with no mutant generated; contradiction probe 0 contradictory, 98 ok, 87 hypothesis-free, 0 invalid; layer 8 satisfiability 113 of 185 certified (13 with hypotheses, 95 hypothesis-free binders, 5 closed), 22 unresolved, 50 stmt-invalid (185 of the 191 declarations yielded a probe; `no_relhemi_eigenvector_q` and `no_relative_hemisystem_q` are stmt-invalid — the generated probe failed to compile, not the original declaration — and the $q=2$ finals `no_relhemi_eigenvector`, `no_relative_hemisystem` are unresolved; of the 113 certified, 100 are hypothesis-free or closed; no Part II final statement is among the certified (both are among the stmt-invalid above); all uncertified are recorded as uncertified, not success; six of the 191 declarations yielded no probe; the 87 hypothesis-free statements of the contradiction stage and the 95+5 hypothesis-free probes of the satisfiability stage are different probe classes); hypothesis ablation 178 needed, 0 unused, 0 skipped (0 timeout, bad controls 0); linter 0 warnings in 14 files (the library files switch off `linter.unusedSectionVars`); layer 9 bridge inventory 38 local notions, 18 flagged has-bridge and 20 no-bridge (heuristic; the layer-10 module `RelHemi/Bridge.lean` holds 42 bridge declarations). The battery is heuristic testing with incomplete coverage: layer 8 certifies a satisfiability witness for 113 of 185 statements, the remaining ones are recorded as unresolved or stmt-invalid (a failed witness search does not bear on a kernel-checked proof). For a statement of the form $H\to\mathrm{False}$ with $H$ containing the prohibited object, failure to find a witness is expected and is not a test of non-vacuity; the separate checks are the generator-count enumeration for $\mathcal{Q}^-(7,2)$ and the $N=2$, $q=2$ positive control. Ablations measure dependence of the proof script, not mathematical necessity.

### 11.4 Reviews, blind restatement and audits

The text was reviewed by four automated families with the same full remit on frozen revisions r1, r2 and r3 (`REVIEW_TRIAGE.md`; round 1 reports 19:43–19:51Z, round 2 on r2 20:00–20:07Z, round 3 on r3 20:18–20:24Z; every finding is dispositioned there), and the frozen r6 text was then reviewed in full by one family (round 4, report `REVIEW_FABLE52_R6.md`, verdict minor revision: 21 findings, no major, no error found in any numbered statement or proof). The round-4 findings are dispositioned in `REVIEW_TRIAGE.md` and applied in r7: the $q=2$ case of Theorem 1.7 is cited to the symplectic two-graph [T; NS] and the closed-form multiplicities are an independent derivation with no novelty claim; Proposition 7.4 is stated as an explicit description whose relation to [CP, Theorem 3.3] is not determined ([PW] recorded as read through its abstract and [CP] only); the final paragraph of §7 is numbered Corollary 7.6 with a proof and its own gate row C26; the reproduction records' machine labels, the `even_check` floating-point wording, the `q2_and_q4_v1` scripts of §9 and the derived 630/135 split are corrected; the 4032-vertex spectra are certified exactly by `exact_spectrum_4032.py` and the `indep_relhemi` description is toned down; the layer records are pinned to r7 and `REVIEW_TRIAGE.md` corrected; the gate sheet carries a complete amendment log and SCOUT a zbMATH and citation-index addendum; the bridge module's docstring and the 47/42 count split are corrected; the Remark 6.4 $T$-fixed vector, $q=2$ case and [DM] reference are corrected; the §8, §11.2 and §13 wording points and the remaining presentation points of round-4 F19 are applied. Layer 14 (`LAYER14.md`) audits every numbered statement against its source (the printed proof, the cited full text, the computation) and layer 15 (`LAYER15_CLAIMS.md`) carries the claim-by-claim table from the signed gate; both were re-reconciled to r3 and re-checked in r7 (Corollary 7.6 and the revised C7/C18 wording added). The r4 text applied the round-3 fixes listed in `REVIEW_TRIAGE.md`; the r5 text changed only the verification paragraph reporting the layer-13 redo on r3; the r6 text applied the round-3 Astra points that were still outstanding (wording in Remarks 6.2 and 6.4, the Theorem 1.6 cross-reference, the squared-norm wording and other points listed in `REVIEW_TRIAGE.md`); the r7 text applies the round-4 Fable 5.2 review and adds Corollary 7.6. The layer-13 blind restatement was made on the r3 text: its 26 restatements agree with the r3 statements, and its three ambiguity notes (Problem 1.1 quantifier; Remark 6.2 real $s$; Remark 6.4 twisted eigenvectors $Dy$) are dispositioned in `LAYER13_BLIND.md` and resolved in r6/r7: the wording of Remarks 6.2 and 6.4 is applied, and Problem 1.1 is unchanged. Stage 6 of layer 13 is a blind Lean restatement of the formalised statements written from the r3 blind text only, compared with the Lean core by inspection (the draft is not type-checked). The r7 text adds Corollary 7.6, which is not in the r3 blind text, and edits three numbered items after r3: Remark 6.4 (r4 principal-series argument; r6 [DM] and q=2 case), Remark 6.2 (r6 real-s wording) and Theorem 1.6 (r6 reference to Remark 3.2), wording only except the correction $S\mathbf 1=(2^{N-1}-1)\mathbf 1$ of r4; the layer-13 blind comparison is not claimed for these post-r3 edits.

### 11.5 What was not re-run or not checked

The printed prose is not itself machine-checked: the Lean core covers only the statements listed in Section 8, and everything else (the reduction to the model, Proposition 2.1's identification with the generator counts, Corollaries 1.3, 1.5, 6.1, Theorem 1.7, Propositions 6.3 and 7.4, Corollary 7.5, the remarks and the computations) rests on the printed proof and, where a computation is claimed, on the finite checks of Section 9 (exact integer identities and Hermite-normal-form kernels, floating-point spectra with rounding, sampled tests and solver runs), which are confirmations only. The GAP check was reproduced with an Hermite-normal-form kernel (the GAP program itself was not run). The errors recorded in `SUPPLEMENT_ERRATA.md` (among them the hard-coded 65 of `exactq4.py` for N=2, corrected in `records/repro/fix_exactq4.py`, the q=4 docstring of `sat3fast_q2.py`, the `posctl` wording and the 1105/1020 line count) are disclosed there. The CP-SAT runs of Section 9 do not certify infeasibility beyond the solver's `INFEASIBLE` status (the reported runs `solve_rel_2_3` and `solve_rel_2_4` returned INFEASIBLE and OPTIMAL with the same result as shipped); the shipped solve is a finite confirmation, not a proof. In `torus_check.py` and `new_checks.py` the checks take $\delta=c_0$ (the `even_check.py` identity uses that field too); the mixed-model invariance is tested on three projection columns per pair (columns may repeat); the generator-count hypotheses of the final Lean theorems are checked only for $\mathcal{Q}^-(7,2)$ and for no case with $q>2$. The prior-art search has the coverage limits of Section 12.


## 12. Prior art and what is new

*Search record (29 December 2026).* "Not found" below means not found in the records actually inspected; the dated log and the raw responses are `SCOUT.md` and `scout_raw/`. arXiv API: quoted queries `"relative hemisystem"` and `"relative hemisystems"` 3 entries each (Cossidente–Pavese 1610.00570, Bamberg–Lee–Swartz 1608.03055 and 1504.03435), `"relative m-ovoid"` 1, `"elliptic quadric"` with `hemisystem` 1, `Q^-(4n-1` 2, `Bamberg` with `Lansdown` 9; wide queries (newest 150): `hemisystem` 14 (one in 2025–2026, arXiv:2511.15280 on Hermitian polar spaces, not relative, and it carries a disclaimer), `"elliptic quadric"` 36 (five in 2025–2026, none relative), `"two-graph"` with `symplectic` 5 (one in 2025–2026, symplectic matroids, unrelated), `"intriguing set"` 18 (none in 2025–2026), `"Bamberg-Lansdown"` 0, `"Krein parameters"` with `Delsarte` 2 (none in 2025–2026). OpenAlex: `relative hemisystem` 53, `relative hemisystems elliptic quadric` 24, `relative m-ovoid elliptic quadric` 97, `Bamberg Lansdown Delsarte designs vanishing Krein parameters` 4 — top hits read (Cossidente 2012/2013, Bamberg–Lee 2017, Bamberg–Lee–Swartz 2016, Cossidente–Pavese 2019, Penttila–Williford 2010, Bamberg–Metsch 2019, *Hemisystems and strongly regular graphs* 2025, *A family of hemisystems on the parabolic quadrics* 2020, *Tactical decompositions in finite polar spaces* 2024); works citing [BL] (W3177973635): 4 (2026 perfect-matching scheme, 2026 thesis, 2025 *Regular sets of lines in rank 3 polar spaces*, arXiv:2612.10412 *Nonexistence of Steiner systems in finite classical polar spaces*), all titles read, none on Problem 7.7; works citing [CP] (W2963819265): 1 ([BL] itself). Zenodo: title searches `"relative hemisystem"`, `"relative hemisystems"`, `"relative m-ovoid"` 0. GitHub repositories: `hemisystem` 1 (a TypeScript application, unrelated), `relative hemisystem`, `relhemi`, `elliptic quadric hemisystem` 0. Mathlib at rev `1ccd71f89cbbd82ae7d097723ce1722ca7b01c33` (v4.25.0): `grep -ril hemisystem` over the whole source and `docs/*.yaml`: 0 files. Web search: the known papers and surveys only. Full texts read: [BL] (§7 Problem 7.7, Theorem 7.3, Theorem 7.5), [CP] (Definition 2.1 up to Proposition 4.3 and Remark 4.4), [BNS] §7.1, [BM]; [PW] was read through its abstract and its citation in [CP] only. Coverage limits: OpenAlex and arXiv indexing lag; Mathlib pull requests, the Lean Zulip and other proof assistants' libraries were not searched beyond the arXiv, GitHub and web queries; a paper using different terminology could be missed unless it cites [BL] or [CP]. The OpenAlex citing lists of [BL] (4 works) and [CP] (1 work) were read in full, but they are thin; a second citation index (Semantic Scholar: 4 citing works of [BL], 2 of [CP]; Crossref counts 2 and 1; titles read) adds no relevant work, and the citing-list safeguard is not reliable. A later addendum (`SCOUT.md` §5) records a zbMATH Open search (`relative hemisystem` 9, `relative hemisystems` 7, `relative m-ovoid` 3; no solution of Problem 7.7) and searches for Corollary 7.6 (`intriguing set` with orthogonal graph, 5 hits, none on $NO^+(2N,2)$); MathSciNet was not searched.

*The gate.* A claim sheet of 22 rows (the numbered statements, the Lean formalisation, the computation record and the search record) was frozen at 18:27Z on 29 December 2026, before the searches and before any edit of the text; it was amended in the round-1 concordance (rows C23–C25 added: Lemma 3.1, Remark 3.2, the quoted Problem 1.1; C11 relabelled) and after the round-4 review (row C26 added for Corollary 7.6), giving 26 rows, with every post-freeze edit listed in the amendment log of `GATE.md`; the signed record is `GATE.md` (decision GO). `EXISTS-PARTIAL` rows: C2 Corollary 1.3 ([CP, Theorem 2.4, Theorem 3.3, Remark 3.5], [PW]; the all-odd-$N$ non-existence is Theorem 1.2), C4 Corollary 1.5 ([CP, Corollary 2.6] gives the special case $|\mathcal{R}\cap\mathcal{R}^\tau|=0$ for the one involution $\tau$), C7 Theorem 1.7 ([BL, Theorem 7.3] gives the eigenvalues for $q>2$; the closed-form multiplicities are an independent derivation not printed in [BL] and no novelty claim is made; for $q=2$ the spectrum is classical through the symplectic two-graph [T; NS] and is cited, not claimed), C8 Proposition 2.1 (in substance in the proof of [BL, Theorem 7.5]), C18 Proposition 7.4 (existence for even $N\ge4$ in [CP, Section 3] and for $N=2$, even $q\ge4$ in [PW], read through its abstract and [CP] only; the case $(q,N)=(2,2)$ is supplied by the construction of Proposition 7.4 itself; the explicit $\mathbb{F}_4$-form formula is an explicit description whose relation to the $\mathbb{F}_{q^2}$-construction of [CP, Theorem 3.3] is not determined), C19 Corollary 7.5 ([CP, Proposition 4.3] for the strongly regular parameters, [BNS, Section 7.1] for the open existence question; the exclusion from the switching class is Theorem 1.2), C24 Remark 3.2 (standard averaging projection), C25 Problem 1.1 (quoted from [BL, Problem 7.7]). `NONE-FOUND` rows: C1 Theorem 1.2, C3 Theorem 1.4, C5 Corollary 6.1, C6 Theorem 1.6 (with Proposition 5.2), C9 Proposition 2.2, C10 Lemma 2.3, C11 Lemmas 4.1–4.2, C12 Lemma 5.1, C13–C14 Propositions 5.2 and 5.3, C15 Proposition 6.3, C16 Proposition 7.1, C17 Lemma 7.2 and Theorem 7.3, C20 the Lean formalisation, C21 the computations, C22 the search record, C23 Lemma 3.1, C26 Corollary 7.6. The elementary/standard rows C10–C12, C16, C23 and C24 (C21 and C22 are record rows, not prior-art claims) are included for completeness and carry no novelty claim. What is claimed here as not located in the sources checked is exactly the `NONE-FOUND` rows together with the new parts of the `EXISTS-PARTIAL` rows (the general case of Corollary 1.5 beyond the involution $\tau$ of [CP, Corollary 2.6], the exclusion part of Corollary 7.5, and the explicit description of Proposition 7.4, whose relation to [CP, Theorem 3.3] is not determined); the closed-form multiplicities of Theorem 1.7 are an independent derivation with no novelty claim, and for $q=2$ the spectrum is classical [T; NS]; [PW] was read through its abstract and [CP], not in full text; no priority is claimed beyond this search record. OpenAlex citing lists are thin (one work cites [CP], four cite [BL]) and Semantic Scholar gives 2 and 4; all titles were read and none is relevant, so the citing-list safeguard is not reliable; zbMATH Open was searched only in the addendum of `SCOUT.md` §5 and MathSciNet was not searched; the author's Zenodo series was not searched by author id.

## 13. Limits and what is not claimed

Theorem 1.2 is proved in the text for the projective quadrics: the reduction to the coordinate model of Section 2 (the identification of $\mathcal{Q}^-(2N+1,q)\setminus\mathcal{Q}(2N,q)$ with the pairs $(w,\varepsilon)$, $w\in X$, and the reduction to the signed matrix $S_q$) and the coordinate obstruction are proved in the text; the Lean core formalises the coordinate obstruction (`no_relhemi_eigenvector_q`) and a conditional incidence consequence (`no_relative_hemisystem_q`), not the reduction, and the reduction is spot-checked in the finite cases of Section 9. The Lean core does not include the classical generator counts (they are hypotheses of `no_relative_hemisystem_q` and `no_relative_hemisystem`), the equivalence of parabolic sections, the reduction to the model, Corollaries 1.3, 1.5, 6.1, Theorem 1.7, Propositions 6.3 and 7.4, the converse direction of Proposition 7.1, Corollary 7.5 or Corollary 7.6. The computations of Section 9 are finite checks (exact integer identities and Hermite-normal-form kernels, floating-point spectral computations with rounding, sampled tests and solver runs), not proofs for general $(q,N)$; the CP-SAT runs are uncertified; the generator-count hypotheses of the Lean theorems are verified by computer only for $\mathcal{Q}^-(7,2)$. The construction half of Corollary 1.3 is prior work, cited, and the eigenvalues of Theorem 1.7 for $q>2$ are the prior result [BL, Theorem 7.3], cited (the closed-form multiplicities are an independent derivation, Section 1, with no novelty claim; the $q=2$ spectrum is classical through the symplectic two-graph [T; NS]). No claim of priority is made beyond the search record of Section 12 and its stated coverage limits. The author's companion preprints [Bcoll; Bmov; Bcl] are cited for context only and are not peer reviewed. No classification of relative hemisystems for even $N$ is claimed (Proposition 6.3 describes them; it does not classify them), and the existence of an $\mathrm{srg}(496,231,102,112)$ outside the switching class of the symplectic two-graph remains open as far as we know.

## Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts, to run the prior-art searches, the numerical checks and the verification battery, and to draft this paper. The research idea, the choice of problem and the direction of the work were the author's, and the assistant worked under the author's direction throughout. The author reviewed the paper, checked each numbered statement against its informal counterpart by hand, and takes responsibility for all content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean formalisation, the paper says so in its verification section.

## References

* J. Bald, *Collineations of Cameron–Liebler line classes of PG(3,q), with a Lean 4 arithmetic core*, preprint, Zenodo (2026), doi:10.5281/zenodo.25496741. [Bcoll]
* J. Bald, *A lattice criterion for m-ovoids of W(3,q): lists for q=13,17 under a cyclic group, and a heuristic count, with a Lean 4 core*, preprint, Zenodo (2026), doi:10.5281/zenodo.25540659. [Bmov]
* J. Bald, *Cameron–Liebler line classes of PG(3,q) as lattice points, with a Lean 4 core: the Smith group of the incidence matrix, two congruence conditions, and complete lists by enumeration*, preprint, Zenodo (2026), doi:10.5281/zenodo.25546305. [Bcl]
* J. Bamberg, S. Kelly, M. Law, T. Penttila, Tight sets and m-ovoids of finite polar spaces, *J. Combin. Theory Ser. A* 114 (2007) 1293–1314. [BKLP]
* J. Bamberg, J. Lansdown, Implications of vanishing Krein parameters on Delsarte designs, with applications in finite geometry, *Algebr. Comb.* 6 (2023) 197–212. [BL]
* J. Bamberg, M. Lee, A relative m-cover of a Hermitian surface is a relative hemisystem, *J. Algebraic Combin.* 45 (2017) 1217–1228. [BLee]
* J. Bamberg, M. Lee, E. Swartz, A note on relative hemisystems of Hermitian generalised quadrangles, *Des. Codes Cryptogr.* 81 (2016) 131–144. [BLS]
* J. Bamberg, K. Metsch, On intriguing sets of the Penttila–Williford association scheme, arXiv:1902.03695 (2019). [BM]
* R. F. Bailey, G. P. Nagy, V. Smaldore, Vertex-transitive strongly regular graphs in the switching class of doubly transitive two-graphs, arXiv:2608.30330 (2026). [BNS]
* A. Cossidente, Relative hemisystems on the Hermitian surface, *J. Algebraic Combin.* 38 (2013) 275–284. [C]
* A. Cossidente, F. Pavese, Relative m-ovoids of elliptic quadrics, *Discrete Math.* 342 (2019) 1481–1488. [CP]
* D. Crnković, F. Pavese, A. Švob, Intriguing sets of strongly regular graphs and their related structures, *Contrib. Discrete Math.* 18 (2023), doi:10.55016/ojs/cdm.v18i1.73590. [CPS]
* F. Digne, J. Michel, *Representations of Finite Groups of Lie Type*, London Mathematical Society Student Texts 21, Cambridge University Press (1991). [DM]
* P. Gérardin, Weil representations associated to finite fields, *J. Algebra* 46 (1977) 54–101. [G]
* G. P. Nagy, V. Smaldore, Switching equivalence of strongly regular polar graphs, *Algebr. Comb.* 9 (2026) 289–305. [NS]
* T. Penttila, J. Williford, New families of Q-polynomial association schemes, *J. Combin. Theory Ser. A* 118 (2011) 502–509. [PW]
* D. E. Taylor, Regular 2-graphs, *Proc. London Math. Soc.* (3) 35 (1977) 257–274. [T]
