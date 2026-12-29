# LAYER14 — restatement audit (PaperRelHemi)

Audited text: `PAPER.md`, frozen revision r1, reconciled to the text r3 (`records/frozen_revision_r4.txt`; sha256 in that file), and re-checked in the r6 pass (`records/frozen_revision_r6.txt`) and the r7 pass (`records/frozen_revision_r7.txt`: Corollary 7.6 added; the wording of Remarks 6.2 and 6.4 and Theorem 1.6 revised in r4–r6; the §12 claim wording revised; no numbered statement's mathematical content changed),
with the Lean core pinned at `49bc185b28e961eade1435813016d40bda7e8228`. `LAYER14.md` is re-made if a numbered
statement, a hypothesis or a novelty claim changes (the final reconciliation is at the end).

Question for each numbered statement: does the paper state what its source establishes — same hypotheses,
same conclusion? **S** is what the source establishes, written from the source side; **C** is the comparison with
the printed sentence. Sources: the paper's own printed proof ("prose"), the cited papers read in full text
([BL] = arXiv:2107.05207 = Algebr. Comb. 6 (2023) 197–212; [CP] = arXiv:1610.00570 = Discrete Math. 342
(2019) 1481–1488; [BNS] = arXiv:2608.30330; [BM] = arXiv:1902.03695), the Lean declarations at the pin, and the
deposited check record (`REPRO.md`, `records/repro/`). All sources were read in full where cited for a
statement; [PW], [G], [C], [BLS], [BLee], [BKLP], [T], [NS] are cited only as background (not the source of a
printed statement) and were taken as cited.

Audited statements: all 26 numbered statements of the r3 text (Problem 1.1; Theorems 1.2, 1.4, 1.6, 1.7, 7.3; Corollaries 1.3, 1.5, 6.1, 7.5; Propositions 2.1, 2.2, 5.2, 5.3, 6.3, 7.1, 7.4; Lemmas 2.3, 3.1, 4.1, 4.2, 5.1, 7.2; Remarks 3.2, 6.2, 6.4) and Corollary 7.6 added in r7 (27 in all).

| statement | S — what the source establishes | C — comparison with the printed sentence |
|---|---|---|
| Problem 1.1 | [BL] Problem 7.7: "Do there exist relative hemisystems of Q⁻(4n−1,q), q even and n ≥ 2?" (line 839 of the arXiv text) | identical (printed with `n ≥ 2`, `q even`). Theorem 1.2 also states the case $n=1$ ($N=1$): a generator of $\mathcal{Q}^-(3,q)$ not in $\mathcal{Q}$ is a point, so it has one point outside $\mathcal{Q}$ and cannot meet a relative hemisystem in half of its points; this is treated explicitly in the proofs of Propositions 2.1 and Theorem 1.2 in r2 |
| Theorem 1.2 | prose §§2–6: for even $q$, odd $N$, every $\pm1$-eigenvector would have $\|y\|^2=|X|=q^N(q^N-1)/2\equiv1\pmod{q+1}$ (Theorem 1.4) and $\equiv0\pmod{q+1}$, contradiction; Lean `RelHemiQ.no_relhemi_eigenvector_q` (N odd, ψ δ = −1), `no_relative_hemisystem_q` (families with the generator-count hypotheses), `RelHemi.no_relhemi_eigenvector`, `no_relative_hemisystem` (q=2) | identical; the Lean theorem carries the generator counts as hypotheses (stated in §8); the case $N=1$ is handled directly in r2 (a generator not in $\mathcal{Q}$ has one point outside $\mathcal{Q}$, so no relative hemisystem exists; the residue count of Proposition 2.1 is for $N\ge2$) |
| Corollary 1.3 | [CP] Theorem 2.4: a nontrivial relative m-ovoid of $\mathcal{Q}^-(2n+1,q)$ is a relative hemisystem and $q$ even; [CP] Theorem 3.3: relative hemisystems of $\mathcal{Q}^-(4n+1,q)$, $n\ge2$, even $q$; [CP] Remark 3.5: $\mathcal{Q}^-(7,2)$ has none; [PW] (abstract and as cited by [CP]): relative hemisystems of $\mathcal{H}(3,q^2)$ (dually $\mathcal{Q}^-(5,q)$) for even $q>2$, i.e. $q\ge4$; Theorem 1.2 + Prop 7.4 | (1) identical: "nontrivial relative m-ovoid of $\mathcal{Q}^-(4n-1,q)$" is a relative hemisystem, $q$ even, now none by Theorem 1.2. (2) identical: necessity from (1) and [CP]; sufficiency N=2: [PW] even $q\ge4$ and Prop 7.4 for q=2; even N≥4: [CP] §3. Attribute as in the printed proof |
| Theorem 1.4 | prose §6: $y\in\mathbb{Z}^X$, $S_qy=-(q^N+1)y$, $z=Dy$: $Pz=z$, $Fz$ T-invariant, $G(0)=0$, $\|G\|^2=q^N\|y\|^2$, orbits of $T$ size $q+1$; Lean `RelHemiQ.main_div` (same conclusion for $z$ vanishing off $X$ with $\sum_vM(w,v)z(v)=-q^{N+1}z(w)$) and q=2: `three_dvd_nsq`, `no_pm_one_eigenvector` | identical; the Lean `main_div` is the reformulation in $z=Dy$ with the scaled matrix $Mker=q\,D(S_q+I)D$ and hypothesis $\psi(Qw)=1\to z w=0$ (equivalent to the eigenspace parametrisation; the identification is prose, checked in `REPRO.md` through the rank/spectrum checks) |
| Corollary 1.5 | prose §6: $\langle y,y'\rangle\equiv0\pmod{q+1}$; for two relative hemisystems $|\mathcal{R}\cap\mathcal{R}'|=|X|-d$, $\langle y,y'\rangle=|X|-2d$, $|X|\equiv0$ for even $N$, $q+1$ odd; [CP] Corollary 2.6 gives the special case $|\mathcal{R}\cap\mathcal{R}^\tau|=0$ for the one involution τ | identical; the special case τ is contained ($0\equiv0\pmod{q+1}$), cited |
| Theorem 1.6 | prose §5 (Proposition 5.2 restated as a theorem): $D(S_q+I)D=q^{N-1}(I-(q+1)P)$; Lean `eig_Z`, `char_expand` | identical (the theorem is the content of Proposition 5.2; the duplicate numbering is the author's presentation: Theorem 1.6 = Proposition 5.2 — noted, not a defect since referenced as "Proposition 5.2" in §5) |
| Theorem 1.7 | prose §6: eigenvalues of $S_q$ and $|S_q|$ with multiplicities; [BL] Theorem 7.3: 5-class scheme for $q>2$ with eigenvalue matrix (collinearity = $R_3$), no closed-form multiplicities in the quoted matrix | identical for the $q>2$ eigenvalues (cited); the closed-form multiplicities are an independent derivation (not printed in [BL, Theorem 7.3]) with no novelty claim, and the $q=2$ spectrum is classical through the symplectic two-graph [T; NS] and cited (r7 wording); the table matches the computed spectra in the seven cases of §9 (`REPRO.md`, `records/repro/mA_out/spectrum_*.log`, `exact_4032.log` certifies the two 4032-vertex cases exactly) and the algebraic multiplicity check $\sum m_i=|\mathcal{O}|$ (checked for $N=2,3,4,5$ and $q=2,4,8$ in `independent/indep_relhemi.log`: sums equal $|O|=12,56,240,992,240,4032$) |
| Proposition 2.1 | prose §2: counting flags gives the two descriptions of a relative hemisystem; $MM^T=g_0I+g_1A$, $g_0/g_1=q^N+1$; [BL] Theorem 7.5 proof observes a relative m-ovoid is an intriguing set | identical; printed as a proposition with a short direct proof, and the source sentence credits [BL] in substance |
| Proposition 2.2 | prose §2: direct computation of $A\sigma$ on fibres over $w$; $\iota$ an automorphism | identical |
| Lemma 2.3 | prose §2: $|X|=\frac12\sum_w(1-\psi(Q_N(w)))=(q^{2N}-q^N)/2$ by (F2); valency count in the residue $\mathcal{Q}^-(2N-1,q)$; `RelHemiQ.sum_ψ_Q`, `card_X_two`, `nbr_sum` | identical; the valency count is $q|\mathcal{Q}^-(2N-1,q)|-|\mathcal{Q}^-(2N-1,q)|=(q^N+1)(q^{N-1}-1)$ (recomputed: $|\mathcal{Q}^-(2N-1,q)|=(q^N+1)(q^{N-1}-1)/(q-1)$); Lean has $|X|$ (`sum_ψ_Q`, `card_X_two`); the row-sum/valency statement and `nbr_sum` is a fibre-sum identity only |
| Lemma 3.1 | prose §3: the definitions of $R_g$, $\mathcal F$, $\omega(g)$; (1) $\omega$ representation and transpose; (2) $\omega(n(x))$ diagonal; (3) matrix formula via (F2); Lean `FT_act` (Lemma 3.1(3) in the mixed form), `nsq_FT` (Parseval) | identical; the Lean statement of (3) is the integral kernel intertwining $q^N(\mathcal F z)(Mt)=\mathcal F(K_tz)(M)$ (`FT_act`) and Parseval (`nsq_FT`); clauses (1),(2) and the general matrix formula are prose (see STATEMENT_SHEET) |
| Remark 3.2 | prose §3: ω is the characteristic-2 analogue of the Weil representation attached to the dual pair SL(2,q) × O^+(2N,q); for a subgroup T, Π_T is a symmetric idempotent with image the T-invariant functions | identical; standard averaging projection, printed as a remark with no novelty claim (gate C24) |
| Lemma 4.1 | prose §4: $T=\{I\}\cup\{t_r\}$ subgroup of order $q+1$, inverted by $n(1)$, free on nonzero vectors; Lean `T_eq`, `card_T`, `act_inj`, `inv_mem_T` | identical (recomputed: $\kappa_r\ne0$, determinant 1, and the parameter $\alpha=a/c=r^2$ is injective on $\mathbb{F}_q$ since squaring is a bijection in characteristic 2); torus_check verifies group closure, order, inversion for (2,2),(2,3),(4,2),(4,3),(8,2); Lean has `T_eq`, `card_T`, `mul_mem_T`, `inv_mem_T`, `act_inj`; the n(1)-inversion is not separately stated |
| Lemma 4.2 | prose §4: $T_s=\{I\}\cup\{s_r\}$ subgroup of order $q-1$, inverted by $n(1)$; Lean `spl_det`, `act_bijective` | identical; even_check verifies the split-torus identity and idempotency for (2,3),(4,2),(4,3),(8,2); Lean has the elements `spl`, `spl_det`, `spl_c` only, not the group property or inversion |
| Lemma 5.1 | prose §5: character sums over trace-1/trace-0 classes and the trace identity; Lean `char_expand` | identical; recomputed $\sum_{\mathrm{Tr}c=1}\psi(c\beta)=\frac q2([\beta=0]-[\beta=1])$ directly |
| Proposition 5.2 | prose §5: $\Pi_T$ symmetric idempotent, commutes with $1_X$, matrix computation yields $D(S_q+I)D=q^{N-1}(I-(q+1)P)$; Lean `eig_Z`, `char_expand` | identical; torus_check verifies the kernel identity entrywise in exact integers for the five pairs and the rank formula; Lean has the ingredients `eig_Z`, `char_expand`, not the projection identity or P idempotency |
| Proposition 5.3 | prose §5: $\Pi_{T_s}$ symmetric idempotent, identity for $|S_q|+I$; Lean `even_zero`, `kern_spl` | identical; even_check verifies for the four pairs; Lean does not state this identity (it uses the Cauchy–Schwarz route `even_zero`, `norm_kern`, `inner_le`) |
| Corollary 6.1 | prose §6: $2\langle y,y'\rangle=\|y+y'\|^2-\|y\|^2-\|y'\|^2\equiv0$, $q+1$ odd | identical; new_checks and indep_relhemi verify Gram divisibility for (2,2),(2,3),(2,4),(4,2) and the elementary divisors $6$; $6^6,12$; $6^{26},12^8,24$; $10^8,20^{10}$ |
| Remark 6.2 | prose §6: Cauchy–Schwarz with $K_t=q^N\omega(t)$ and the exact identity $q(|S_q|+I)=2J-\sum K_{s_r}$; Lean `norm_kern`, `inner_le`, `even_zero` | identical; the Lean proof of `even_zero` follows this remark (its docstring and the paper's sentence say so) |
| Proposition 6.3 | prose §6: bijection between the eigenspace and $\Delta$-equivariant functions, rank $\le1$ vanishing, free action, dimension; Lean does not state it as one theorem | identical; the rank-$\le1$/T-invariance/anti-invariance checks for basis vectors in the four cases are in `new_checks` (b); dimension $(q^N-1)(q^N-q)/(2(q+1))$ agrees with the rank of $L$ in `new_checks`; no Lean statement |
| Remark 6.4 | representation theory of $\mathrm{SL}(2,q)$ (standard, cited as classical): cuspidal characters, Steinberg, principal series, $|\mathrm{SL}(2,q)|/|\Delta|=\frac q2(q-1)$ | identical as an explanatory remark; no claim of novelty; not a numbered source claim |
| Proposition 7.1 | prose §7: Parseval argument; Lean one direction only: `isE_of_weak`, used in `no_pm_one_eigenvector`; the converse is not formalised | identical |
| Lemma 7.2 | prose §7: four equations from $\mathcal F_Nf=-2^Nf$ at $k\in H$ give $\mathcal F_{N-1}h_-=-2^{N-1}h_-$, $\mathcal F_{N-1}h_+=-2^{N-1}g_-$, $\mathcal F_{N-1}g_-=-2^{N-1}h_+$; norm identity; Lean `step_D`, `step_norm` | identical; splitcheck checks the integral identities on 200 random lattice vectors for M=3,4; Lean states the integral consequences `step_D`, `step_norm`, not the separate $\|h_+\|^2=\|g_+\|^2$ over $\mathbb R$ |
| Theorem 7.3 | prose §7: induction on $N$ with Lemma 7.2; Lean `three_dvd_nsq` | identical; also follows from Theorem 1.4 for q=2 (3 = q+1) |
| Proposition 7.4 | prose §7: $\Phi(u,u^*)=(-1)^{u\cdot\theta(u^*)}$, $\mathcal F_N\Phi=2^N(-1)^{Q_N}\Phi$ because $\theta^{-1}=\theta+1$; Lean does not formalise | identical; `even_construction` (bent twisted self-dual) and `direct_check` (definition-level meet of every generator for N=2,4) and `new_checks inter` (12 relative hemisystems, pairwise 48, 60, 72) verify |
| Corollary 7.5 | prose §7: regular graph in the switching class $\leftrightarrow$ $\pm1$-eigenvector of $S$; switching class parameters of [BNS] §7.1: for m=5 minus type $v=496$, $k_2=231$, $\lambda_2=102$, $\mu_2=112$; complement $srg(496,264,144,136)$; [CP] Proposition 4.3: graph on R is srg$(2^{n-1}(2^n-1),(2^{n-2}-1)(2^n+1),2(2^{n-1}+1)(2^{n-3}-1),2^{n-1}(2^{n-2}-1))$ | identical; recomputed: for N=5 the CP parameters are $(496,231,102,112)$, complement $(496,264,144,136)$, and $2^{2N-2}+2^{N-2}=264$; "outside it remains open as far as we know" matches [BNS] §7.1 ("If m is odd, then, in general, it is not known if an srg(v±,k2±,λ2±,μ2±) exists"); the qualification "as far as we know" is stated in §7 and §13 (r6) |
| Corollary 7.6 | prose §7: row-sum identity $\sum_{v\in X_N}(-1)^{B(w,v)}=2^{N-1}$ gives $S\mathbf 1=(2^{N-1}-1)\mathbf 1$; the adjacency matrix of $NO^+(2N,2)$ is $(J-I+S)/2$, with restricted eigenvalues $2^{N-2}-1$ and $-(2^{N-1}+1)$; a half-size set $Y$ has $\mathbf 1_Y=\frac12\mathbf 1+\frac12y$ and is intriguing for the negative restricted eigenvalue iff $Sy=-(2^N+1)y$, excluded for odd $N\ge3$ by Theorem 1.2 | identical (row added in r7); the intriguing-set notion follows [CPS]; no Lean formalisation |

## Recomputed arithmetic (no statement changed)

- $|X|=q^N(q^N-1)/2$, $2|X|=q^{2N}-q^N$; mod $q+1$: $q^N\equiv(-1)^N$, $|X|\equiv q^N(q^N-1)/2$; $N$ odd ⇒ $(-1)(-2)/2=1$.
- $k=(q^N+1)(q^{N-1}-1)$; for $(q,N)=(4,3)$: $k=975$; the full spectrum is $\{975^1,15^{3003},(-33)^{650},(-65)^{378}\}$ — the $|S_q|$ block has multiplicities $1,1365,650$ and the $S_q$ block contributes the remaining $1638$ to the eigenvalue $15$ (so $3003=1365+1638$); matches the shipped and re-run logs.
- Multiplicities: sum $=1+m_1+m_2+m_3=q^N(q^N-1)$; verified numerically for all seven computed spectra (including $(4,3)$); trace condition $\sum m_i\lambda_i=0$ and $\sum m_i\lambda_i^2=n k$ checked on the computed spectra (indep_relhemi Part A).
- Corollary 7.5 numbers: 496, 231, 102, 112, 264, 144, 136 are [BNS] §7.1 and [CP] Proposition 4.3 values with $m=N=5$.

## Numbering duplication

Theorem 1.6 is the content of Proposition 5.2 (the introduction states it as a theorem and §5 proves it as
Proposition 5.2). This is a presentation duplication, not a second claim: §5 and §12 refer to Proposition 5.2,
§1 to Theorem 1.6. The statement sheet lists both with the same content; the equivalence class is one claim
(gate C6/C13). Not changed (editing a numbered statement would break the frozen text); recorded here.

## What the audit does not cover

- The cited papers [G], [C], [BLS], [BLee], [BKLP], [T], [CPS] (cited for the terminology of an intriguing set only, read as metadata) and the open-problem remark [BNS] were taken as cited (background); [PW] is a source for Corollary 1.3(2) and was read through its abstract and its citation in [CP] (not the full text: even $q>2$); [BL], [CP], [BNS], [BM] were read in full text for the statements that cite them.
- The printed proofs were read for the audit but not re-proved line by line; the Lean core covers only the
  statements listed in §8.
- The finite computations confirm the identities in the stated cases only.

## Final reconciliation

The audit was made on r1; the r3/r4 text (frozen in `records/frozen_revision_r4.txt`) applies the review fixes
listed in `REVIEW_TRIAGE.md` round 1. Changes to numbered statements in r2: the displayed formula in the proof
of Proposition 2.2 (diagonal excluded, $\beta(w,w')$ index), the explicit N=1 sentences in Proposition 2.1 and
the proof of Theorem 1.2, the wording of Lemma 5.1's first identity ($[\beta=0]-[\beta=1]$), the statement of
Corollary 7.5 limited to odd N≥3 and supplied with a short proof, Theorem 1.6 marked as a restatement of
Proposition 5.2, the Seidel/adjacency convention and N-range sentences of §7, the character-table sentence in
Remark 6.4, and the companion-matrix sentence in Proposition 7.4; the remaining changes are wording,
references and the verification record. This reconciliation was re-read against all 26 printed statements;
all other rows stand identical.

## r7 reconciliation

The r7 text adds Corollary 7.6 (row above) after Corollary 7.5 and changes no other numbered
statement's content: Remark 6.4 (r4 principal-series argument, r6 [DM] reference and q = 2
case), Remark 6.2 (r6 real-s wording) and Theorem 1.6 (r6 reference to Remark 3.2) were re-read
and remain identical in mathematical content to their sources; the $S\mathbf 1=(2^{N-1}-1)\mathbf 1$
sentence in §7 was corrected in r4 and appears in the proof of Corollary 7.6. The r7 text also
revises the §12 claim wording (multiplicities an independent derivation with no novelty claim;
q = 2 spectrum cited to [T; NS]; Proposition 7.4 an explicit description, relation to
[CP, Theorem 3.3] not determined) and §13 accordingly; the rows above stand.
