**Verdict: minor revision.** The mathematics checks out line by line; the defects are one internally inconsistent formula, one misleading sentence on Theorem 1.7, and several inconsistencies in the verification record and presentation.

**F1 (minor) — §7, "Equivalent forms", final paragraph.**
- The text says "$S\mathbf 1=2^{N-1}\mathbf 1$ is an eigenvector for the other eigenvalue $2^{N-1}-1$". This contradicts itself. $S$ has zero diagonal, so $\sum_{v\in X_N}(-1)^{B(w,v)}=2^{N-1}$ gives $S\mathbf 1=(2^{N-1}-1)\mathbf 1$. For example, for $N=2$ the spectrum has $S\mathbf 1=\mathbf 1$.
- Fix: write $S\mathbf 1=(2^{N-1}-1)\mathbf 1$.

**F2 (minor) — §1, sentence after the Theorem 1.7 table.**
- The text says "for $q=2$ the even component is zero, the second summand vanishes and the third eigenvalue is $-1$". Read literally, "the even component is zero" is false.
- For $q=2$, $|S_2|=J-I$. The $\iota$-even part therefore carries eigenvalue $-1$ with multiplicity $|X|-1$, and this is exactly the third row of the table.
- What vanishes is only the $\iota$-even component of the $(q^{N-1}-1)$-eigenspace.
- Fix: "for $q=2$ the $\iota$-even part of the $(q^{N-1}-1)$-eigenspace is zero (the second summand vanishes), and the third eigenvalue $2q^{N-1}-q^N-1$ equals $-1$."

**F3 (minor) — §11.2 versus REPRO.md §4 and the independent script.**
- The tolerances and case counts disagree:
  - §11.2 says the residual is "$<10^{-3}$". REPRO §4 says "residual of eigenvalues $<10^{-11}$ in all cases". The script asserts $10^{-3}$; the log shows at most $2.5\cdot10^{-12}$.
  - REPRO §4 says seven pairs but lists only six spectra, omitting $(4,3)$.
  - The script docstring still says "(2,2),…,(8,2)" (six pairs) and "(C) … for (2,3) $|X|=28$", although the code checks the residue for all four cases.
- Fix: state the threshold as asserted ($10^{-3}$) and the observed maximum ($2.5\cdot10^{-12}$). List the $(4,3)$ spectrum in REPRO §4. Update the docstring.

**F4 (minor) — REPRO.md §5 and GATE C21 versus §11.2.**
- REPRO §5 says "reproduced … on three independent machines". GATE C21 says "two independent machines".
- §11.2 correctly says the machines share library versions, so the runs "test determinism rather than library independence".
- Fix: remove "independent" from REPRO §5 and C21, and say "three machines" consistently.

**F5 (minor) — §11.3 wording of the battery results.**
- "both the trivial mutant `False` $\to$ `True` of `no_pm_one_eigenvector` (the intermediate Seidel form) and `no_relhemi_eigenvector_q`, which remains a true statement" is garbled. It should say that the two survivors are the False→True mutants of these two theorems, and that each mutant ($H\to$ True) is trivially provable.
- "$H	o\mathrm{False}$" contains a literal tab character: a lost `\to`.
- Fix both.

**F6 (minor) — §9, first bullet, versus `torus_check.py`.**
- The paper says "$\mathrm{rank}(q^{N-1}I-M)=\dots$". The script computes $\mathrm{tr}(\cdot)/((q+1)q^{N-1})$, which equals the rank only because idempotency was verified first.
- The script builds $T$ as $\mathbb{F}_q[t_0]\cap\mathrm{SL}(2,q)$, not from the $t_r$ formula of Lemma 4.1. The explicit $t_r$ parametrisation is exercised only in `new_checks.py`.
- Fix: say "rank (computed as the trace of the verified idempotent)". Note that the $t_r$ shape is checked in `new_checks`.

**F7 (minor) — Records, GATE/SCOUT/LAYER15.**
- The gate has no row for Remark 6.2 or Remark 6.4, yet LAYER15 assigns them verdicts ("C6/C14", "C15").
- SCOUT §3 lists "the splitting/mod-3 argument (C16–C18 …)" among claimable new results. This contradicts C18 being `EXISTS-PARTIAL`.
- GATE C12 still carries the old wording "$[\beta\in\mathbb{F}_2](-1)^\beta$".
- Fix: add the two remark rows, or state that remarks are covered under the named rows. Correct SCOUT §3 to C16–C17. Update C12.

**F8 (minor) — §12 novelty scope.**
- The paper claims elementary items as "not located": Lemma 2.3, Lemma 5.1 and Lemmas 4.1–4.2 (C10–C12). These are routine counts and character sums.
- Listing them alongside Theorem 1.2 overstates novelty.
- Fix: describe C10–C12 as "standard computations included for completeness", with no novelty claim.

**F9 (informational) — Remark 6.4.**
- The principal-series assertion ("its $T$-fixed line is spanned by a function on which $n(1)$ acts by $+1$") is stated without argument. The dimension count depends on it.
- It is a remark and is not used in the proofs.
- Fix: add one line, e.g. the $T$-fixed function on $B\backslash G$ is the indicator of a $B$-coset invariant under $n(1)\in B$; or mark the claim as standard with a reference.

**F10 (minor) — §11.2 and the house format.**
- "(machine A and machine B; the paper does not name them)" refers to the paper in the third person from inside the paper.
- Version-shaped tokens `relhemi-v4-supplement.zip` and `code/v4_checks` remain in the text. These are disclosed in the triage as fixed inputs.
- Fix: delete the parenthesis. Leave the tokens, but state once that they are file names of the deposit.

**F11 (informational) — §8 and §13, Lean.**
- `inO`, `AdjQ` and $\psi$ (defined through the Artin–Schreier subgroup) carry no formal bridge to projective points or to the trace. The bridge lemmas are definitional unfoldings only.
- Satisfiability of the hypotheses of `no_relative_hemisystem_q` is shown only for $\mathcal{Q}^-(7,2)$.
- Both points are disclosed. No change is required beyond keeping the §13 wording.

Checked, no issue:
- **Category (A):** Lemma 2.3, Proposition 2.1 (flag count $g_0/g_1=q^N+1$), Proposition 2.2, Lemma 3.1(1)–(3), Lemma 4.1 (irreducibility via $\mathrm{Tr}(c_0^2)=1$, the shape $a/c=r^2$, the determinant, $n(1)$-inversion, freeness), Lemma 4.2 (the parametrisation $r=a/(a+1)$), Lemma 5.1, Propositions 5.2 and 5.3 (cancellation of $\psi(r^2\delta)$, the factor $\tfrac2q\cdot\tfrac12$, the sign), Theorem 1.4, Corollary 6.1, Remark 6.2 (the inequality gives $2q^N\|s\|^2\le0$), and the proof of Theorem 1.2 including $N=1$.
- **Further (A) items:** Theorem 1.7 (all four multiplicities re-derived from $\mathrm{tr}\,P$ and $\mathrm{tr}\,P_{\mathrm s}$, and $P_{\mathrm s}\mathbf 1=\mathbf 1$), Proposition 6.3 ($\nu$-invariance under $n(1)$, rank-$\le1$ vanishing, the dimension), Proposition 7.1, Lemma 7.2 (supports and the norm identity), Theorem 7.3, Proposition 7.4, and Corollary 7.5 (valency $2^{2N-2}+2^{N-2}=264$; complement parameters $(496,264,144,136)$ against $(496,231,102,112)$; the complement of $\Gamma_y$ is collinearity on $\mathcal{R}$).
- **Category (B):** the remaining numbers in §9 against the logs and NUMBERS.md: ranks $1,7,18,378,196$; Smith factors; spectra; 765/45/5; 1105/85/1020; intersections 48/60/72; the `exactq4` erratum. No issue beyond F3 and F6.
- **Category (D):** all 26 numbered statements resolve and no number is duplicated. Theorem 1.6 is presented as a restatement of Proposition 5.2.
- **Category (E):** attributions to [BL, Thm 7.3, Thm 7.5], [CP, Thm 2.4, §3, Rem 3.5, Prop 4.3, Cor 2.6], [PW] and [BNS, §7.1] match the gate. No issue beyond F7 and F8.
- **Category (G):** §§8, 11.5 and 13 state the formalised scope, that the generator counts are hypotheses, that the computations are finite confirmations, and that the companion preprints are unrefereed. No issue.