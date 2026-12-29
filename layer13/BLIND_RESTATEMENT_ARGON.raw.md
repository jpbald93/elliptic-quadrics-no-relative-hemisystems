### Problem 1.1
Let $q$ be an even prime power and let $n \ge 2$ be an integer. Let $\mathcal{Q}^-(4n-1,q)$ be an elliptic quadric in $\mathrm{PG}(4n-1,q)$ and let $\mathcal{Q} = \mathcal{Q}(4n-2,q)$ be a non-degenerate parabolic hyperplane section of $\mathcal{Q}^-(4n-1,q)$. Does there exist a relative hemisystem of $\mathcal{Q}^-(4n-1,q)$ with respect to $\mathcal{Q}$, that is, a subset $\mathcal{R} \subseteq \mathcal{Q}^-(4n-1,q) \setminus \mathcal{Q}$ with $|\mathcal{R}| = \frac{1}{2}|\mathcal{Q}^-(4n-1,q) \setminus \mathcal{Q}|$ such that every generator of $\mathcal{Q}^-(4n-1,q)$ not contained in $\mathcal{Q}$ meets $\mathcal{R}$ in a constant number $m$ of points?

### Theorem 1.2
For every even prime power $q$ and every odd integer $N \ge 1$, the elliptic quadric $\mathcal{Q}^-(2N+1,q)$ has no relative hemisystem with respect to a non-degenerate parabolic hyperplane section $\mathcal{Q}(2N,q)$. Equivalently, for every even prime power $q$ and every integer $n \ge 1$, the elliptic quadric $\mathcal{Q}^-(4n-1,q)$ has no relative hemisystem with respect to a non-degenerate parabolic hyperplane section $\mathcal{Q}(4n-2,q)$.

### Corollary 1.3
1. For every prime power $q$ and every integer $n \ge 1$, the elliptic quadric $\mathcal{Q}^-(4n-1,q)$ has no nontrivial relative $m$-ovoid with respect to a non-degenerate parabolic hyperplane section $\mathcal{Q}(4n-2,q)$.
2. For every prime power $q$ and every integer $N \ge 2$, the elliptic quadric $\mathcal{Q}^-(2N+1,q)$ has a relative hemisystem with respect to a non-degenerate parabolic hyperplane section $\mathcal{Q}(2N,q)$ if and only if $q$ is even and $N$ is even.

### Theorem 1.4
Let $q = 2^e$ be an even prime power, let $N \ge 1$ be an integer, and let $\mathrm{Tr}\colon \mathbb{F}_q \to \mathbb{F}_2$ be the absolute trace. Let $V = \mathbb{F}_q^N \oplus \mathbb{F}_q^N$ be equipped with the hyperbolic quadratic form $Q_N(u,u^*) = u \cdot u^*$ and its polar form $B((u,u^*),(v,v^*)) = u \cdot v^* + u^* \cdot v$, and let $X = \{w \in V : \mathrm{Tr}(Q_N(w)) = 1\}$. Fix $\delta \in \mathbb{F}_q$ with $\mathrm{Tr}(\delta) = 1$, and for each $w \in X$ fix a root $a_0(w) \in \mathbb{F}_q$ of $a^2 + a = Q_N(w) + \delta$. Let $\beta(w,w') = B(w,w') + a_0(w) + a_0(w')$, and let $S_q$ be the $X \times X$ matrix with zero diagonal and, for $w \neq w'$,
$$
(S_q)_{w,w'} = \begin{cases} (-1)^{\beta(w,w')} & \text{if } \beta(w,w') \in \mathbb{F}_2, \\ 0 & \text{otherwise.} \end{cases}
$$
Then every vector $y \in \mathbb{Z}^X$ satisfying $S_q y = -(q^N+1)y$ satisfies
$$
\|y\|^2 = \sum_{w \in X} y(w)^2 \equiv 0 \pmod{q+1}.
$$

### Corollary 1.5
Let $q$ be an even prime power and let $N \ge 2$ be an even integer. Let $\mathcal{Q}^-(2N+1,q)$ be an elliptic quadric and let $\mathcal{Q} = \mathcal{Q}(2N,q)$ be a non-degenerate parabolic hyperplane section. If $\mathcal{R}$ and $\mathcal{R}'$ are relative hemisystems of $\mathcal{Q}^-(2N+1,q)$ with respect to the same hyperplane section $\mathcal{Q}$, then
$$
|\mathcal{R} \cap \mathcal{R}'| \equiv 0 \pmod{q+1}.
$$
In particular, for every collineation $g$ of $\mathcal{Q}^-(2N+1,q)$ fixing $\mathcal{Q}$,
$$
|\mathcal{R} \cap \mathcal{R}^g| \equiv 0 \pmod{q+1}.
$$

### Theorem 1.6
Let $q$ be an even prime power and let $N \ge 1$ be an integer. With the notation of Theorem 1.4, let $\psi(x) = (-1)^{\mathrm{Tr}(x)}$ for $x \in \mathbb{F}_q$, let $\mathcal{F}\colon \mathbb{C}^V \to \mathbb{C}^{\mathbb{F}_q^N \times \mathbb{F}_q^N}$ be the partial Fourier transform $(\mathcal{F}f)(u,\hat u) = \sum_{u^* \in \mathbb{F}_q^N} \psi(\hat u \cdot u^*) f(u,u^*)$, and let $\omega(g) = \mathcal{F}^{-1} R_g \mathcal{F}$ be the Weil representation of $\mathrm{SL}(2,q)$ on $\mathbb{C}^V$, where $(R_g \Phi)(u,\hat u) = \Phi(au+c\hat u, bu+d\hat u)$ for $g = \left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$. Let $c_0 \in \mathbb{F}_q$ with $\mathrm{Tr}(c_0)=1$, and let $T = \{I\} \cup \bigl\{(c_0+r+r^2)^{-1}\left(\begin{smallmatrix}r^2&c_0^2\\1&r^2+1\end{smallmatrix}\right) : r \in \mathbb{F}_q\bigr\} \le \mathrm{SL}(2,q)$ be the nonsplit torus of order $q+1$. Let $P$ be the projection of $\mathbb{C}^X$ onto the subspace of functions on $X$ that are invariant under $T$ in the Weil representation $\omega$, and let $D = \mathrm{diag}(\psi(c_0 a_0(w)))_{w \in X}$ be a diagonal $\pm 1$-matrix. Then
$$
D(S_q+I)D = q^{N-1}\bigl(I - (q+1)P\bigr).
$$

### Theorem 1.7
Let $q$ be an even prime power and let $N \ge 2$ be an integer. Let $\mathcal{Q}^-(2N+1,q)$ be an elliptic quadric and let $\mathcal{Q} = \mathcal{Q}(2N,q)$ be a non-degenerate parabolic hyperplane section. Then the collinearity graph on $\mathcal{Q}^-(2N+1,q) \setminus \mathcal{Q}$ (where two points are adjacent if and only if they are distinct and collinear on $\mathcal{Q}^-(2N+1,q)$) is regular of valency $k = (q^N+1)(q^{N-1}-1)$ and has the following eigenvalues and multiplicities:
- Eigenvalue $k = (q^N+1)(q^{N-1}-1)$, with multiplicity $1$;
- Eigenvalue $q^{N-1}-1$, with multiplicity $\dfrac{q(q^{2N}-1)}{2(q+1)} + \dfrac{(q-2)(q^{2N}-1)}{2(q-1)}$;
- Eigenvalue $2q^{N-1}-q^N-1$, with multiplicity $\dfrac{(q^N-1)(q^N-q+2)}{2(q-1)} - 1$;
- Eigenvalue $-(q^N+1)$, with multiplicity $\dfrac{(q^N-1)(q^N-q)}{2(q+1)}$.

### Proposition 2.1
Let $q$ be an even prime power, let $N \ge 1$ be an integer, let $\mathcal{O} = \mathcal{Q}^-(2N+1,q) \setminus \mathcal{Q}(2N,q)$, and let $A$ be the adjacency (collinearity) matrix of the collinearity graph on $\mathcal{O}$. A subset $\mathcal{R} \subseteq \mathcal{O}$ is a relative hemisystem of $\mathcal{Q}^-(2N+1,q)$ with respect to $\mathcal{Q}(2N,q)$ if and only if the vector $\sigma = 2 \cdot 1_{\mathcal{R}} - 1 \in \{\pm 1\}^{\mathcal{O}}$ satisfies
$$
A\sigma = -(q^N+1)\sigma.
$$

### Proposition 2.2
With the notation of Theorem 1.4 and Proposition 2.1, identify $\mathcal{O} = \mathcal{Q}^-(2N+1,q) \setminus \mathcal{Q}(2N,q)$ with $\{\langle(w, a_0(w)+\varepsilon, 1)\rangle : w \in X, \varepsilon \in \mathbb{F}_2\}$, let $\iota\colon (w,a,b) \mapsto (w,a+b,b)$ be the isometry of $Q(w,a,b) = Q_N(w)+a^2+ab+\delta b^2$ swapping the two points of $\mathcal{O}$ over each $w \in X$, and let $|S_q|$ be the entrywise absolute value of $S_q$. Then the collinearity matrix $A$ of $\mathcal{O}$ commutes with $\iota$. Furthermore, on $\iota$-odd functions $\sigma(w, a_0(w)+\varepsilon) = (-1)^\varepsilon y(w)$ ($y \in \mathbb{C}^X$), $A$ acts as $S_q$ acts on $y$; and on $\iota$-even functions $\sigma(w, a_0(w)+\varepsilon) = s(w)$ ($s \in \mathbb{C}^X$), $A$ acts as $|S_q|$ acts on $s$.

### Lemma 2.3
With the notation of Theorem 1.4 and Proposition 2.2, the set $X = \{w \in \mathbb{F}_q^{2N} : \mathrm{Tr}(Q_N(w)) = 1\}$ has cardinality $|X| = q^N(q^N-1)/2$, and the matrix $|S_q|$ has constant row sums equal to $k = (q^N+1)(q^{N-1}-1)$.

### Lemma 3.1
Let $q = 2^e$ be an even prime power, let $N \ge 1$ be an integer, let $U = \mathbb{F}_q^N$, and let $V = U \oplus U$ with $Q_N(u,u^*) = u \cdot u^*$ and $B((u,u^*),(v,v^*)) = u \cdot v^* + u^* \cdot v$. Let $\psi(x) = (-1)^{\mathrm{Tr}(x)}$ for $x \in \mathbb{F}_q$. For $g = \left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$ and $\Phi \in \mathbb{C}^{U \times U}$, let $(R_g \Phi)(u,\hat u) = \Phi(au+c\hat u, bu+d\hat u)$, let $\mathcal{F}\colon \mathbb{C}^V \to \mathbb{C}^{U \times U}$ be defined by $(\mathcal{F}f)(u,\hat u) = \sum_{u^* \in U} \psi(\hat u \cdot u^*) f(u,u^*)$, and let $\omega(g) = \mathcal{F}^{-1} R_g \mathcal{F}$ on $\mathbb{C}^V$. For $x \in \mathbb{F}_q$, write $n(x) = \left(\begin{smallmatrix}1&x\\0&1\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$. Then:
1. $\omega$ is a representation of $\mathrm{SL}(2,q)$ on $\mathbb{C}^V$, and $\omega(g)^\top = \omega(g^{-1})$ for all $g \in \mathrm{SL}(2,q)$.
2. For every $x \in \mathbb{F}_q$, the operator $\omega(n(x))$ on $\mathbb{C}^V$ is pointwise multiplication by $\psi(x Q_N(w))$ for $w \in V$.
3. If $g = \left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$ satisfies $c \neq 0$, then in the standard basis of $\mathbb{C}^V$, $\omega(g)$ has the matrix entries
$$
\omega(g)_{w,v} = q^{-N} \psi\bigl(c^{-1}(a Q_N(w) + B(w,v) + d Q_N(v))\bigr) \quad \text{for all } w,v \in V.
$$

### Remark 3.2
Let the notation be as in Lemma 3.1. The representation $\omega$ is the characteristic-$2$ analogue of the Weil representation attached to the dual pair $\mathrm{SL}(2,q) \times \mathrm{O}^+(2N,q)$. For any subgroup $T \le \mathrm{SL}(2,q)$, defining $\Pi_T = |T|^{-1} \sum_{t \in T} \omega(t)$, it follows from Lemma 3.1(1) that $\Pi_T$ is a symmetric idempotent operator on $\mathbb{C}^V$, that $\omega(t)\Pi_T = \Pi_T$ for all $t \in T$, and that the image of $\Pi_T$ is the subspace of $\omega(T)$-invariant functions in $\mathbb{C}^V$.

### Lemma 4.1
Let $q = 2^e$ be an even prime power, and let $c_0 \in \mathbb{F}_q$ satisfy $\mathrm{Tr}(c_0) = 1$, where $\mathrm{Tr}\colon \mathbb{F}_q \to \mathbb{F}_2$ is the absolute trace. For each $r \in \mathbb{F}_q$, put $\kappa_r = c_0 + r + r^2$ (so that $\mathrm{Tr}(\kappa_r) = 1$ and $\kappa_r \neq 0$) and
$$
t_r = \kappa_r^{-1} \begin{pmatrix} r^2 & c_0^2 \\ 1 & r^2+1 \end{pmatrix}.
$$
Let $n(1) = \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$. Then $T = \{I\} \cup \{t_r : r \in \mathbb{F}_q\}$ is a subgroup of $\mathrm{SL}(2,q)$ of order $q+1$, $n(1) t n(1) = t^{-1}$ for all $t \in T$, and no $t \in T \setminus \{I\}$ fixes a nonzero row vector of $\mathbb{F}_q^2$ under right multiplication.

### Lemma 4.2
Let $q = 2^e$ be an even prime power. For each $r \in \mathbb{F}_q \setminus \{0,1\}$, put $\lambda_r = r + r^2 \neq 0$ and
$$
s_r = \lambda_r^{-1} \begin{pmatrix} r^2 & 0 \\ 1 & r^2+1 \end{pmatrix}.
$$
Let $n(1) = \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$. Then $T_{\mathrm{s}} = \{I\} \cup \{s_r : r \in \mathbb{F}_q \setminus \{0,1\}\}$ is equal to the subgroup $\bigl\{\left(\begin{smallmatrix}a&0\\a+a^{-1}&a^{-1}\end{smallmatrix}\right) : a \in \mathbb{F}_q^\times\bigr\}$ of $\mathrm{SL}(2,q)$, has order $q-1$, and satisfies $n(1) t n(1) = t^{-1}$ for all $t \in T_{\mathrm{s}}$.

### Lemma 5.1
Let $q = 2^e$ be an even prime power, let $\mathrm{Tr}\colon \mathbb{F}_q \to \mathbb{F}_2$ be the absolute trace, and let $\psi(x) = (-1)^{\mathrm{Tr}(x)}$ for $x \in \mathbb{F}_q$. Let $N \ge 1$, let $X = \{w \in \mathbb{F}_q^{2N} : \mathrm{Tr}(Q_N(w)) = 1\}$, let $\delta \in \mathbb{F}_q$ with $\mathrm{Tr}(\delta) = 1$, and for each $w \in X$ let $a_0(w) \in \mathbb{F}_q$ be a root of $a^2 + a = Q_N(w) + \delta$. Then for every $\beta \in \mathbb{F}_q$ (where $[\beta \in \mathbb{F}_2]$ denotes the Iverson bracket, equal to $1$ if $\beta \in \mathbb{F}_2$ and $0$ otherwise),
$$
[\beta \in \mathbb{F}_2](-1)^\beta = \frac{2}{q} \sum_{\substack{c \in \mathbb{F}_q \\ \mathrm{Tr}(c)=1}} \psi(c\beta) \quad \text{and} \quad [\beta \in \mathbb{F}_2] = \frac{2}{q} \sum_{\substack{c \in \mathbb{F}_q \\ \mathrm{Tr}(c)=0}} \psi(c\beta).
$$
Furthermore, for every $w \in X$ and every $r \in \mathbb{F}_q$,
$$
\psi\bigl((r+r^2)a_0(w)\bigr) = \psi\bigl(r^2(Q_N(w)+\delta)\bigr).
$$

### Proposition 5.2
With the notation of Theorem 1.4, Lemma 3.1, Remark 3.2, and Lemma 4.1, let $T \le \mathrm{SL}(2,q)$ be the subgroup of order $q+1$ from Lemma 4.1, let $D = \mathrm{diag}\bigl(\psi(c_0 a_0(w))\bigr)_{w \in X}$, and let $P$ be the restriction of $\Pi_T = (q+1)^{-1} \sum_{t \in T} \omega(t)$ to $\mathbb{C}^X$ (viewed as the subspace of functions in $\mathbb{C}^V$ vanishing off $X$). Then $P$ maps $\mathbb{C}^X$ to itself, $P$ is a symmetric idempotent on $\mathbb{C}^X$, and
$$
D(S_q+I)D = q^{N-1}\bigl(I - (q+1)P\bigr).
$$

### Proposition 5.3
With the notation of Theorem 1.4, Proposition 2.2, Lemma 3.1, Remark 3.2, and Lemma 4.2, let $T_{\mathrm{s}} \le \mathrm{SL}(2,q)$ be the subgroup of order $q-1$ from Lemma 4.2, let $P_{\mathrm{s}}$ be the restriction of $\Pi_{T_{\mathrm{s}}} = (q-1)^{-1} \sum_{t \in T_{\mathrm{s}}} \omega(t)$ to $\mathbb{C}^X$ (viewed as the subspace of functions in $\mathbb{C}^V$ vanishing off $X$), and let $J$ be the $X \times X$ all-one matrix. Then $P_{\mathrm{s}}$ maps $\mathbb{C}^X$ to itself, $P_{\mathrm{s}}$ is a symmetric idempotent on $\mathbb{C}^X$, and
$$
|S_q| + I = \tfrac{2}{q} J + q^{N-1} I - (q-1)q^{N-1} P_{\mathrm{s}}.
$$

### Corollary 6.1
With the notation of Theorem 1.4, let $L = \{y \in \mathbb{Z}^X : S_q y = -(q^N+1)y\}$ be the integral eigenlattice, and let $\langle y, y' \rangle = \sum_{w \in X} y(w)y'(w)$ be the standard inner product on $\mathbb{Z}^X$. Then
$$
\langle y, y' \rangle \equiv 0 \pmod{q+1} \quad \text{for all } y, y' \in L;
$$
that is, the Gram matrix of every $\mathbb{Z}$-basis of $L$ has all entries divisible by $q+1$.

### Remark 6.2
With the notation of Theorem 1.4, Proposition 2.2, Lemma 3.1, and Lemma 4.2, for every $t = \left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right) \in \mathrm{SL}(2,q)$ with $c \neq 0$, the operator $K_t = q^N \omega(t)$ is $q^N$ times an isometry, so $\langle s, K_t s \rangle \le q^N \|s\|^2$ for all $s \in \mathbb{R}^X$ by the Cauchy–Schwarz inequality. By Lemma 5.1 and Lemma 3.1(3), the exact integer matrix identity
$$
q(|S_q|+I) = 2J - \sum_{r \in \mathbb{F}_q \setminus \{0,1\}} K_{s_r}
$$
holds on $X \times X$. Consequently, if $s \in \mathbb{R}^X$ satisfies $|S_q|s = -(q^N+1)s$, taking the inner product with $s$ yields
$$
-q^{N+1}\|s\|^2 = 2(\mathbf{1}^\top s)^2 - \sum_{r \in \mathbb{F}_q \setminus \{0,1\}} \langle s, K_{s_r} s \rangle \ge -(q-2)q^N \|s\|^2,
$$
which implies $2q^N \|s\|^2 \le 0$ and hence $s = 0$, without using the fact that $T_{\mathrm{s}}$ is a group.

### Proposition 6.3
With the notation of Theorem 1.4, Lemma 3.1, Lemma 4.1, and Proposition 5.2, let $\Delta = \langle T, n(1) \rangle \le \mathrm{SL}(2,q)$ be the dihedral group of order $2(q+1)$ generated by $T$ and $n(1) = \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$, and let $\epsilon\colon \Delta \to \{\pm 1\}$ be the group character of $\Delta$ with kernel $T$. Viewing elements of $\mathbb{C}^X$ as functions on $V$ vanishing off $X$, and identifying $U \times U$ with the space of $N \times 2$ matrices over $\mathbb{F}_q$, the map $y \mapsto \mathcal{F}(Dy)$ is a $\mathbb{C}$-linear bijection from $\ker(S_q + (q^N+1)I) \subseteq \mathbb{C}^X$ onto the space of functions $G$ on $N \times 2$ matrices over $\mathbb{F}_q$ satisfying
$$
G(Mg) = \epsilon(g)G(M) \quad \text{for all } g \in \Delta \text{ and all } M \in \mathbb{F}_q^{N \times 2}.
$$
Every such function $G$ vanishes on all $N \times 2$ matrices of rank at most $1$, and $\Delta$ acts freely by right multiplication on the set of $N \times 2$ matrices of rank $2$. In particular,
$$
\dim_{\mathbb{C}} \ker\bigl(S_q + (q^N+1)I\bigr) = \frac{(q^N-1)(q^N-q)}{2(q+1)}.
$$

### Remark 6.4
With the notation of Proposition 6.3, the group $\mathrm{SL}(2,q)$ acts freely by right multiplication on the set of $N \times 2$ matrices of rank $2$ over $\mathbb{F}_q$, so the space of complex-valued functions on the rank-$2$ matrices is a direct sum of $(q^N-1)(q^{N-1}-1)/(q+1)$ copies of the regular representation of $\mathrm{SL}(2,q)$, and the $-(q^N+1)$-eigenspace of $S_q$ is isomorphic to its $\epsilon$-isotypic subspace under $\Delta$. Among the irreducible representations of $\mathrm{SL}(2,q)$, the trivial representation, the Steinberg representation, and the principal series representations have no $\epsilon$-isotypic vectors, while each of the $q/2$ cuspidal irreducible representations (of degree $q-1$) has a unique $1$-dimensional $T$-fixed subspace on which $n(1)$ acts by $-1$. This accounts for all $|\mathrm{SL}(2,q)|/|\Delta| = \frac{q}{2}(q-1)$ linearly independent $\epsilon$-isotypic vectors in the regular representation and yields the dimension $\frac{q}{2} \cdot \frac{(q^N-1)(q^{N-1}-1)}{q+1}$ of the eigenspace. Moreover, $\mathcal{F}$ carries the eigenvectors to functions on $\mathbb{F}_{q^2}^N \setminus \{0\} = (\mathbb{F}_q^2)^N \setminus \{0\}$ invariant under the norm-one subgroup $\mu_{q+1} \cong T$.

### Proposition 7.1
Let $N \ge 1$ be an integer, let $V_N = \mathbb{F}_2^N \oplus \mathbb{F}_2^N$ with $Q_N(u,u^*) = u \cdot u^*$ and $B((u,u^*),(v,v^*)) = u \cdot v^* + u^* \cdot v$, and let $X_N = \{w \in V_N : Q_N(w) = 1\}$. Let $S = S_2$ be the $X_N \times X_N$ matrix with zero diagonal and $S_{w,w'} = (-1)^{B(w,w')}$ for $w \neq w'$. Let $\mathcal{F}_N\colon \mathbb{R}^{V_N} \to \mathbb{R}^{V_N}$ be the full symplectic Fourier transform defined by $(\mathcal{F}_N f)(w) = \sum_{v \in V_N} (-1)^{B(w,v)} f(v)$, and let
$$
E_N^- = \{f\colon V_N \to \mathbb{R} : f|_{V_N \setminus X_N} = 0 \text{ and } \mathcal{F}_N f = -2^N f\}.
$$
Then a vector $y \in \mathbb{R}^{X_N}$ satisfies $Sy = -(2^N+1)y$ if and only if its extension $f\colon V_N \to \mathbb{R}$ by zero outside $X_N$ lies in $E_N^-$.

### Lemma 7.2
With the notation of Proposition 7.1, let $N \ge 1$ and decompose $V_N = H \perp V_{N-1}$ orthogonally with respect to $B$, where $H = \{0, e, e^*, e^+\}$ is a hyperbolic plane with $e^+ = e + e^*$, $Q_N(e) = Q_N(e^*) = 0$, and $Q_N(e^+) = 1$. For $f \in E_N^-$ and $h \in H$, define $f_h\colon V_{N-1} \to \mathbb{R}$ by $f_h(v) = f(h+v)$ for $v \in V_{N-1}$, and put $g_\pm = f_0 \pm f_{e^+}$ and $h_\pm = f_e \pm f_{e^*}$. Then $h_- \in E_{N-1}^-$, $\|h_+\|^2 = \|g_+\|^2$, and
$$
2\|f\|^2 = 3\|g_+\|^2 + \|h_-\|^2.
$$

### Theorem 7.3
With the notation of Proposition 7.1, let $N \ge 1$ be an integer. If $f \in E_N^-$ is integer-valued (i.e., $f(w) \in \mathbb{Z}$ for all $w \in V_N$), then
$$
\|f\|^2 = \sum_{w \in V_N} f(w)^2 \equiv 0 \pmod 3.
$$

### Proposition 7.4
With the notation of Proposition 7.1, let $N \ge 2$ be an even integer and let $\theta\colon \mathbb{F}_2^N \to \mathbb{F}_2^N$ be an $\mathbb{F}_2$-linear map satisfying $\theta^2 + \theta + \mathrm{id} = 0$. Define $f\colon V_N \to \mathbb{R}$ by $f(u,u^*) = (-1)^{u \cdot \theta(u^*)} 1_{X_N}(u,u^*)$. Then $f \in E_N^-$. Consequently, the elliptic quadric $\mathcal{Q}^-(2N+1,2)$ has a relative hemisystem with respect to a non-degenerate parabolic hyperplane section $\mathcal{Q}(2N,2)$ for every even integer $N \ge 2$.

### Corollary 7.5
With the notation of Proposition 7.1, let $\Omega_N^-$ be the symplectic regular two-graph on $X_N$ with Seidel matrix $S$. For every odd integer $N \ge 1$, the switching class of $\Omega_N^-$ contains no regular graph of valency $2^{2N-2} + 2^{N-2}$. In particular, for $N = 5$, there is no strongly regular graph with parameters $(496, 264, 144, 136)$ in the switching class of the symplectic two-graph $\Omega_5^-$ on $496$ points, and no strongly regular graph with parameters $(496, 231, 102, 112)$ in the switching class of its complement.

---

### List of Ambiguities Found
None. All 25 numbered statements and their underlying notations and hypotheses are unambiguous in the text.