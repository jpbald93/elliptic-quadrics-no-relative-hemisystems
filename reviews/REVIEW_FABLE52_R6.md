**Verdict: minor revision** — I found no error in any numbered statement or proof, but the novelty scoping of three items, several computation and record descriptions, and the internal bookkeeping of the verification record need correction.

**F1 (informational) — (A) Mathematics, §§2–7.** Checked line by line; no issue.
- **§2:** Lemma 2.3 (|X| and k=(q−1)|Q⁻(2N−1,q)|); Proposition 2.1 (g₀/g₁=q^N+1, the N=1 vacuous case); Proposition 2.2.
- **§§3–4:** Lemma 3.1(1)–(3), including the û=c⁻¹(v+au) substitution and ad+bc=1; Lemma 4.1 (det t₀=1, irreducibility via Tr c₀²=1, the t_r shape, n(1)-inversion, freeness); Lemma 4.2 (closure, r=a/(a+1)).
- **§5:** Lemma 5.1; Proposition 5.2 (ψ(r²δ)² cancels, "each c twice" gives 1/q, sign from ψ(Q(v))=−1); Proposition 5.3.
- **§6:** Theorems 1.2 and 1.4; Remark 6.2 (the inequality reduces to 2q^N‖s‖²≤0); Corollaries 1.5 and 6.1; Theorem 1.7 (tr P, tr P_s, P_s𝟙=𝟙, all multiplicities, the q=2 sentence); Proposition 6.3 (ν is the norm, ν(v·n(1))=ν(v), the rank-2 count).
- **§7:** Proposition 7.1; Lemma 7.2 (all four equations); Theorem 7.3 (E₀⁻=0 since X₀=∅); Proposition 7.4; Corollary 7.5 (264, 231, the complement parameters, n−1−2k=−(2^N+1)).
- **Spot checks:** the Theorem 1.7 multiplicity formulas were recomputed for all seven pairs and agree with the logs. The N=3 case of Corollary 7.5 gives srg(28,9,0,4), which is indeed excluded by the Krein condition.

**F2 (minor) — §12, §13, §1: the q=2 case of Theorem 1.7 is not new.** §12 lists "the closed-form multiplicities and $q=2$ case of Theorem 1.7" among the new parts. For q=2 the paper itself shows the even block is J−I and the odd block is the Seidel matrix S of the symplectic regular two-graph, "with eigenvalues $2^{N-1}-1$ and $-(2^N+1)$" cited to [T; NS]. So the q=2 collinearity graph is the Taylor double cover of that two-graph and its spectrum with multiplicities is classical. Fix: move the q=2 case to "cited, not claimed" in §1, §12, §13 and gate row C7.

**F3 (minor) — §12: multiplicities for q>2.** The multiplicities of an association scheme are determined by its eigenmatrix, so they follow routinely from [BL, Theorem 7.3]. §1's "independent derivation" is the right wording. §12's listing of them as a "new part" is not, and the round-3 finding on this (Astra F51, major) was declined without a text change. Fix: say "independent derivation; closed forms not printed in [BL]" and make no novelty claim.

**F4 (minor) — §12, GATE C18, LAYER15 row 25: Proposition 7.4.** The gate's framing decision 2 and LAYER15 call the formula "a specialisation of [CP, §3]". §12 says "we did not check an identification of the two families" and still claims "the explicit formula" as new. These cannot both stand. The claimed new existence case (q,N)=(2,2) also rests on [PW], which was "read through its abstract and [CP], not in full text". Fix: read [PW] in full, decide the relation to [CP, Theorem 3.3], and align §12, GATE and LAYER15. Until then claim only "an explicit description, relation to [CP] not determined".

**F5 (minor) — §7, last paragraph: unnumbered result outside the claim apparatus.** The paragraph opens "Indeed $\sum_{v\in X_N}…$" with no antecedent; it sits after the [BNS] discussion. It ends with a new result: "for odd $N\ge3$ the graph $NO^+(2N,2)$ has no intriguing set of size $|X_N|/2$". That claim has no number, no gate row, no statement-sheet or layer-14/15 row, and no prior-art check. It also reuses $T$ (the torus) for a subset of $X_N$, and cites [BKLP] (polar spaces) for intriguing sets of a strongly regular graph. Fix: number it (e.g. Corollary 7.6) with a proof line, add a gate row and a search, rename the set, and give an appropriate reference.

**F6 (minor) — §11.2, REPRO §§1–3, NUMBERS: machine labels are inconsistent.** REPRO gives `mA_out` the 910 s total (`direct_check_4` 364 s, `exactq4_3` 317 s). NUMBERS and REPRO "Limits" assign exactly those timings to the *local* machine, with A at 215 s and B at 180 s. So `mA_out` is the local run, and "against machine A's outputs (`mA_out`)" in §11.2 and REPRO §3 is wrong. Fix: rename the directories or correct the sentence. Also delete one of the two near-identical sentences "share the same `python-flint` and `ortools` versions, so the two-machine part…/three-machine runs…".

**F7 (minor) — §9, bullet 5: floating-point check called exact.** The text says "corroborated blockwise by the exact block checks (… `even_check` spectrum of $|S_4|$)". `even_check.py` obtains that spectrum by `np.round(np.linalg.eigvalsh(...))` with no residual test. Only the identity, the idempotency and the row sums are exact. Fix: say the multiplicities 1365 and 650 follow exactly from tr P_s (or compute them from the exact trace of the verified idempotent, as `torus_check` does), and drop "exact" for the eigvalsh output.

**F8 (minor) — §9 versus §11.2/§11.5: scripts referred to but not described.** §11.5 speaks of "The CP-SAT runs of Section 9 … `solve_rel_2_3` and `solve_rel_2_4`", and §11.2 says "Every computation claimed in Section 9 was re-run". §9 never mentions `solve_rel.py` (the INFEASIBLE run for Q⁻(7,2) and the OPTIMAL run for Q⁻(9,2)), `posctl.py`, `relhemi.py`, `buildq4.py`, `mkmat.py`, or the bent-function check in `even_construction.py`. Separately, `even_check.py` asserts regularity with row sum k exactly in four cases, which is a check of Lemma 2.3 that the paper does not report. Fix: add one bullet listing these, or reword §11.2 and §11.5.

**F9 (minor) — §8, NUMBERS: "630 exterior and 135 in Π".** `gen_counts_q2.py` and its log print only "generators: 765", |O|, g₀, g₁ and h2. The 630/135 split is not in the cited log, although NUMBERS attributes it to `gen_counts_q2.log`. The numbers are correct (56·45/4=630, and 135 generators of Q(6,2)). Fix: state them as derived, or print them in a records-side script.

**F10 (minor) — §11.2: independence and exactness of the headline spectral check.**
- **Independence.** `indep_relhemi.py` uses the same form, the same coordinates, the same `eigvalsh` call, the same HNF-transform kernel as `vn_repro.py`, and the same idioms as the author's code (`roots.setdefault(mul(a,a)^a, a)`, `next(... tr==1)`). "written from the definitions of the paper only" overstates this. In substance it differs from the shipped code only in its field tables.
- **Exactness.** The two 4032-vertex spectra, (8,2) and (4,3), are floating-point only; for (4,3) this is the sole full-graph computation.
- **Fix.** Verify in int64 that (A−k)(A−θ₁)(A−θ₂)(A−θ₃)=0 and compute tr A^j for j≤3. Together these determine the four multiplicities exactly through a Vandermonde system. Tone down "independent".

**F11 (minor) — §11.1, §11.4, LAYER13/14/15: layer records are not pinned to the printed text.**
- **Conflicting pointers.** LAYER14 says "reconciled to the final text r3 (`records/frozen_revision_r4.txt`…)". LAYER15 says "`PAPER.md` r3 (`records/frozen_revision_r4.txt`)". §11.4 says "re-reconciled to r3". The paper is r6.
- **Post-r3 edits to numbered items.** LAYER13 says r4 "changes no numbered statement", yet the triage records post-r3 edits to Remark 6.4 (the principal-series argument in r4; [DM] and the q=2 case in r6), Remark 6.2 and Theorem 1.6.
- **Unreviewed mathematical correction.** The fix to S𝟙=(2^{N−1}−1)𝟙 was made in r4, which was not re-reviewed.
- **Overstated agreement.** "all 26 restatements agree with the printed statements" should read "with the r3 statements".
- **Fix.** Correct the pointers and list the three post-r3 edited items explicitly. §11.4 also describes the layer-13 redo and stage 6 twice; delete the repetition.

**F12 (minor) — REVIEW_TRIAGE: arithmetic and integrity.**
- **Round 3 totals.** The header still gives "73 findings (Astra 39 …): 63 applied, 7 partly applied, 3 no change" after the recount to 57 Astra items (total 91). It omits the three declined items (F51 major, F55, F56).
- **Round 3 Argon.** Six findings are counted; four are listed.
- **Round 2.** "68 applied" includes about twenty "no change" rows.
- **Cross-round contamination.** Round-1 Astra F29 and round-2 Astra F33 and F35 carry the disposition "applied (r6, errata)" with text identical to round-3 F29, F33 and F35, where the same text is marked "partly applied".
- **Stale entry.** Round-3 Fable F6 records "~1460 s local total", which F37 later removed.
- **Fix.** Recount, and separate the rounds' dispositions. §11.4's "every finding is dispositioned there" is true only loosely.

**F13 (minor) — §12, GATE, SCOUT: the "frozen" sheet and SCOUT §3.**
- **Unlogged edits.** The sheet headed "frozen at `claims_frozen_at`" has edits not listed in the concordance: C19 changed to "odd N ≥ 3" (triage round-3 F49, in r6), and the C12 wording.
- **SCOUT §3.** It lists "Remark 3.2 (C24)" among the `NONE-FOUND` new claims, but C24 is `EXISTS-PARTIAL`. It also omits C9–C12.
- **Fix.** Keep the original 22-row sheet verbatim plus a complete change log, and correct SCOUT §3.

**F14 (minor) — §12: search adequacy for a claim to settle an open problem.**
- **Thin safety net.** The fallback "unless it cites [BL] or [CP] — the citing lists of both were read in full" rests on an index that shows one citing work for a 2019 Discrete Mathematics paper. That list is visibly incomplete.
- **Uncovered sources.** zbMATH, MathSciNet and any forward-citation source other than OpenAlex were not searched.
- **Time window.** The whole search, including four full-text readings, is logged in 24 minutes (18:27–18:51Z).
- **Fix.** Add zbMATH/MathSciNet and a second citation index for [CP], [BL], [PW], or state plainly that the citing-list safeguard is not reliable.

**F15 (minor) — §8, §11.1, §11.3: the bridge module adds no semantic content.**
- **Counts.** 35 of the 42 bridge declarations are `rfl`/`Iff.rfl` unfoldings, and one more restates `mem_AS`. The gate headline "PASS (89 declarations…)" counts them alongside the 47 theorems.
- **Docstring.** `Bridge.lean` says "bridges to the notions they are meant to be", while §11.1 concedes "none ties a local notion to a Mathlib structure".
- **Substantive gap.** The Lean `ψ` (Artin–Schreier) is nowhere tied to `Algebra.trace`. The paper's X is defined by Tr, so this is the one identification that matters. It is disclosed.
- **Fix.** Report 47+42 separately and correct the docstring. Ideally prove `ψ x = 1 ↔ Algebra.trace (ZMod 2) K x = 0` and state `Mker`/`AdjQ` against `Matrix`/`QuadraticForm`.

**F16 (minor) — Remark 6.4 and References.**
- **Wrong description of the T-fixed vector.** "its $T$-fixed line is spanned by the indicator of the $B$-coset $B$" is incorrect. The T-fixed vector of Ind_B^G λ is f(bt)=λ(b), supported on all of G. The conclusion stands because n(1) acts by λ(n(1))=1.
- **q=2 gap.** λ(n(1))=1 needs q>2. For q=2, B=⟨n(1)⟩ has a nontrivial character and there is no principal series. Say so.
- **Reference.** [DM] is by F. Digne and J. Michel, not "J. A. Digne". Give a locator for the even-q character values used.

**F17 (minor) — (B) Lean versus prose, (C) battery.** Checked; counts and descriptions match, with caveats to state.
- **Counts.** 47 `#print axioms` lines, 42 bridge declarations, 423-constant sweep, tamper 8/8, 385/383/2 mutants, 10 without mutant, 98/87 contradiction probe, 112/23/50 satisfiability, 178 ablations, 38/18/20 inventory, 2689 lines, 14 files. All agree with the logs.
- **Statements.** The printed Lean signatures match the §8 descriptions: `main_div` in z with `Mker`, `eig_Z` for every c, `even_zero` for Z₀, family hypotheses in the two `no_relative_hemisystem` theorems, one direction of Proposition 7.1.
- **Caveats.** `isE_of_weak`, `step_D` and `mul_mem_T` are named in §8 and are among the ten declarations with no mutant. Both Part II finals are stmt-invalid in layer 8. Both points are disclosed but should sit next to the §8 list.
- **§8 wording.** "has no hypothesis beyond $N$ odd and $\psi(\delta)=-1$" should read "no geometric hypothesis"; σ still carries the ±1 and eigen-equation hypotheses.

**F18 (informational) — (D) Inventory.** Checked; no issue in the paper.
- **Statements and references.** 26 numbered statements, no number used twice; Theorem 1.6 is marked as a restatement of Proposition 5.2. All internal references resolve.
- **Numbers.** Spectra, ranks 1, 7, 18, 378, 196, Smith factors, rank-≤1 counts 10/22/46/76, 765/45/5, 1105/1020/85, 48/60/72 and 496/231/264 all agree with NUMBERS and the logs.
- **Stale items in records only.** LAYER14 has "six computed spectra" and "$eta(w,w')$" (a lost backslash). STATEMENT_SHEET has "`spectrum_from_points` (six pairs)", which is correct for that script.

**F19 (minor) — (F) Presentation.**
- **Corollary 1.3 proof.** "trivial if it is empty or all of $\mathcal{Q}^-(3,q)\setminus\mathcal{Q}$" defines triviality only for N=1; write $\mathcal{O}$.
- **§11.2.** "on two further machines (two further machines, machine A and machine B; …)" is garbled.
- **§8.** "for $\mathcal{Q}^-(7,2)$ (…), for $\mathcal{Q}^-(7,2)$ only" is redundant.
- **Proposition 5.2 proof.** "by Lemma 5.1, ψ(cβ)=… and (F3) (…)" is ungrammatical. It also uses c both as the matrix entry and as the summation variable.
- **Theorem 1.7.** The table follows the text with no blank line.
- **Spelling.** "specialization" (§8) and "centered" (§7) break British spelling.
- **Model names.** §11.4 prints `gpt-6.3-astra` and `claude-fable-5-2`, which sits badly with the product-free canonical AI paragraph; move them to the deposit.
- **Symbols.** ε (in F₂) versus ϵ (character of Δ); k (valency) versus k∈H; G (matrix function) versus G (Gram matrix); g₀, g₁ versus g_±.
- **Checked, no issue.** Abstract is about 250 words with no citations or display formulas. Every reference is cited and every citation is listed.

**F20 (minor) — (G) §13.** "not the reduction, and the reduction is confirmed by computation" overstates. The reduction is proved in prose and spot-checked only in the finite cases: `direct_check` at q=2 with N=2,4, `defcheck_q4` at (4,2), and generator counts for Q⁻(7,2). Write "spot-checked in the finite cases of Section 9". Otherwise the limits are plainly stated: Lean hypotheses, finite confirmations, generator counts as hypotheses, unrefereed companion preprints, no human referee, r4–r6 unreviewed.

**F21 (informational) — (E) Attributions.** Checked against the SCOUT full-text notes; accurate.
- **Items.** [BL, Problem 7.7], [BL, Theorem 7.3] (q>2, R₃), [BL, Theorem 7.5], [CP, Theorem 2.4, Theorem 3.3, Remark 3.5, Corollary 2.6, Proposition 4.3], [BNS, §7.1], and the "as far as we know" qualifier.
- **Gate consistency.** Search counts in §12 match SCOUT §0. The gate verdict columns match §11.1 and §12, apart from F2–F4 and F13.