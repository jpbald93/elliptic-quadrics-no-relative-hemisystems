**Verdict: major revision** — the central argument (Theorems 1.2, 1.4, Propositions 5.2, 5.3) checks out line by line, but the proof of Corollary 7.5 contains a sign error, and the verification record claims several things about the printed text that are not true of it.

**F1 (major) — §7, "Equivalent forms" and proof of Corollary 7.5.** The text says "Seidel matrix $S=J-I-2A_\Gamma$, its adjacency matrix is $(J-I+S)/2$", and the proof uses "adjacency matrix $(J-I+D_ySD_y)/2$". Both contradict the stated convention, under which $A_\Gamma=(J-I-S)/2$. The criterion "valency $k$ iff $Sy=(|X_N|-1-2k)y$" is the one for $(J-I-S)/2$. With the printed $(J-I+D_ySD_y)/2$, valency $2^{2N-2}+2^{N-2}$ would give $Sy=+(2^N+1)y$, which is not an eigenvalue of $S$ at all. As written the proof is internally inconsistent, and the "labelling by type depending on the sign convention" caveat is left unresolved. The corollary is true: with $A_{\Gamma_y}=(J-I-D_ySD_y)/2$, valency 264 corresponds to $Sy=-33y$, the complement is the collinearity graph on $\mathcal{R}$ with valency 231, and the srg parameters and their complements are correct. Fix: replace both "$+$" by "$-$", state once which graph is $\Gamma_y$ (adjacent iff $y(w)y(w')(-1)^{B(w,w')}=-1$), and fix which two-graph carries which parameter set. This sentence was added after review round 1 (triage Fable F16, Astra F11) and has not been reviewed.

**F2 (major) — header, §11.1, §11.4, LAYER13, LAYER14.** The header pins "the text in `records/frozen_revision_r1.txt`", but the printed text is r2: LAYER15 and the triage say so, and LAYER14's reconciliation lists the r2 changes. §11.4 says "all restatements agree with the printed statements", yet the blind restatement was made on r1. LAYER13 claims "no numbered statement changed", while LAYER14 records changes to the statements of Lemma 5.1, Corollary 7.5 and Theorem 1.6, and to the proofs of Propositions 2.1 and 2.2. The four reviews were also on r1. The post-review edits (N=1 handling, Corollary 7.5 proof, Remark 6.4 character argument, the (4,3) computation, §11–§13) have had no review, and F1 sits in one of them. Fix: pin r2; say in §11.4 that the restatement and reviews cover r1 only; redo the blind restatement for the changed statements, or list them as not restated; run a second review round or state that none was run.

**F3 (major) — REVIEW_TRIAGE versus the printed text.** Several dispositions marked "applied" are not in the paper:
- **Companion preprints.** Argon F6, Opus F16, Fable F19 and Astra F29 say §13 notes that [Bcoll; Bmov; Bcl] are unrefereed. No such sentence appears anywhere, so remit item (G) on companion preprints is not met.
- **Generator counts.** Opus F8 and Fable F7 say standard counts are cited ([CP, Section 2], [BKLP]). §8 cites nothing for them.
- **Fibre sum.** Astra F14 says $Z_c(w)=\sum_{a\in\mathrm{fib}_\delta(w)}$. §8 prints "$\sum_a\psi(ca)\sigma(w,a,1)$" over all $a$, which is not Lean's `Zt`.
- **Pin.** Opus F11 and Fable F9 say the r2 pin is applied. The header says r1.
- **Priority wording.** Astra F27 and LAYER15 row 2 quote "the only settled case we located". The text says "The only case settled before was $\mathcal{Q}^-(7,2)$", unqualified.
- **Lean content.** Opus F3 and Fable F3: see F4.
- **Totals.** The tables give 61 applied, 5 part, 5 no-change, not "60 applied, 6 partly applied, 5 declined". "No finding alleged an error" sits beside Astra F2, a wrong displayed formula in the proof of Proposition 2.2.

Fix: apply the dispositions or correct the triage.

**F4 (major) — §8, §11.5, §13 versus STATEMENT_SHEET.** §8 says `eig_Z` "contains Propositions 2.2 and 5.2". The sheet says "ingredients only … the projection identity and P idempotency are not stated in Lean", and that `eig_Z` does not give the ι block decomposition. The "not formalised" lists in §8, §11.5 and §13 omit the following, although LAYER15 asserts they list "the projection identities":
- Proposition 5.2 / Theorem 1.6 and Proposition 5.3 as stated;
- Lemma 3.1(1),(2);
- the $n(1)$-inversion of $T$ in Lemma 4.1;
- the full Proposition 2.2.

`mul_mem_T` is listed in §8 but is not among the 47 axiom checks (sweep only), and §8 does not say so. LAYER14 marks Lemma 4.2, Propositions 5.2, 5.3 and 7.1 "identical" against Lean names that do not state them. No record shows that the 13 author files at the pinned commit are byte-identical to those in the pinned supplement. Fix: replace "contains" by "is the transformed eigen-equation used in place of"; complete the not-formalised lists; add a hash comparison of the Lean tree against the supplement.

**F5 (minor) — §11.2, §9, REPRO §4, `indep_relhemi.py`.**
- **Trace check.** The text says "the trace check taken from the numerical spectrum for the two 4032-vertex cases". The code performs no trace check for $n>1200$: `exact_trace=None`, and only a label is printed. A trace computed from a spectrum already rounded and compared to the formula would be vacuous anyway. Fix: say no trace check was done for (8,2) and (4,3).
- **Six versus seven.** §1, §9 (last paragraph), the sheet, NUMBERS and the script docstring say six pairs. §11.2 and the log have seven. REPRO §4 lists seven pairs and six spectra. NUMBERS attributes the (4,3) graph spectrum to `general_q`/`exactq4` logs, which do not compute it.
- **Shared solver.** "it shares no solver or implementation with the shipped code beyond those points" (the phrase "beyond those points" is duplicated) is false: both use `numpy.linalg.eigvalsh`. The $a_0$ and $\delta$ idioms (`roots.setdefault(...)`, `next(d for d ...)`) match the author's code, which sits oddly with "written from the definitions of the paper only".
- **Wording.** "ratio $|X|\bmod(q+1)$" should be "residue".

**F6 (minor) — §12, GATE.**
- **Freeze time.** "A claim sheet of 25 rows … was frozen at 18:27Z … before the searches and before any edit" contradicts the parenthesis in the same sentence. 22 rows were frozen; C23–C25 were added, and C1, C4, C8, C11 edited, after the searches and after review. `gate_version` is still 1, and "signed" has no signature in the record. Fix: say 22 rows frozen and 3 added afterwards.
- **Unsupported verdicts.** `NONE-FOUND` for C10–C12 and C23 (Lemma 2.3, the tori, the character sums, the mixed Weil model) is not supported: no query in SCOUT concerns Weil representations, dual pairs or tori. These are standard-type facts. Fix: label them "elementary/standard, not searched", and consider citing the characteristic-2 Weil-representation literature (e.g. Gurevich–Hadani) alongside [G].
- **Self-referential rows.** C21 (computations) and C22 (the search record itself) are not novelty claims and should not carry a verdict.
- **Row lists.** §11.1's `EXISTS-PARTIAL` list omits C24 and C25. GATE framing decision 2 lists Remark 3.2 among `NONE-FOUND`, against C24. SCOUT still has the stale "C11 Lemma 3.1 (T, T_s tori)" row and a garbled §3.
- **Coverage limits.** The OpenAlex citing lists are thin (one work citing [CP]) and should not be presented as a full citation check. SCOUT's limit "the author's own Zenodo series was not searched by author id" is not carried into §12.

**F7 (minor) — Corollary 1.3(2), Proposition 7.4, §12.** Existence for $(q,N)=(2,2)$ rests solely on Proposition 7.4, since [PW] is quoted for $q\ge4$ and [CP] for $N\ge4$. §12 nonetheless says Proposition 7.4 is "not a separate existence result", and calls its formula "a specialisation" of [CP, §3] without proof. [PW] was read only through its abstract and [CP] (LAYER14, LAYER15), which §12 does not say although the range $q\ge4$ depends on it. Fix: state that $\mathcal{Q}^-(5,2)$ existence is supplied here, or cite a source; prove or drop "specialisation"; disclose the [PW] reading in §12.

**F8 (minor) — Corollary 1.3(1), proof.** For $n=1$ the proof concludes "there is no relative hemisystem", but the claim is about nontrivial relative $m$-ovoids, and "nontrivial" is never defined. Fix: define it (neither $\emptyset$ nor $\mathcal{O}$) and note that for $N=1$ one has $m\in\{0,1\}$.

**F9 (minor) — Corollary 1.5.** "For the involution $\tau$" uses an undefined symbol. The paper's involution is $\iota$, and $\mathcal{R}^\iota$ is the complement of $\mathcal{R}$. Fix: write $\iota$ and note it is [CP]'s $\tau$.

**F10 (minor) — §1, §9 versus code.**
- "without the model of Section 2": `spectrum_from_points.py` with alt=0 uses the same form and the same hyperplane $b=0$ in permuted coordinates. Only the two alt=1 runs differ.
- "three random projection columns $z$ (checked to be eigenvectors)": the code has no eigenvector check, ok2 and ok3 are printed rather than asserted, and columns may repeat. For (2,2) the rank is 1.
- "All identities used were also checked … for" five pairs: Proposition 5.3 was run for four pairs (not (2,2)), and Lemma 3.1(1) and the group property of $T_{\mathrm{s}}$ are not checked.
- §11.5 says `even_check.py` takes "$\delta=c_0$"; that script has no $c_0$.
- §9 mixes "$P^\perp$" and "point $p$" despite the notation note.

**F11 (minor) — §11.3 versus the battery report.** The numbers match the report. The wording does not:
- "the two final theorems `no_pm_one_eigenvector` and `no_relhemi_eigenvector_q`": the first is not a final theorem.
- "the uncertified ones, including the final theorems … are recorded as unresolved": `no_relhemi_eigenvector_q` and `no_relative_hemisystem_q` are stmt-invalid.
- "a failed witness search" misdescribes the 50 stmt-invalid items, which are probe-construction failures and cover almost all of the general-$q$ core (`card_AS`, `ψ_add`, `T_eq`, `card_T`, `act_inj`, `eig_Z`, …).
- Of the 112 certified, 98 are hypothesis-free or closed. Say plainly that layer 8 gives no information on Part II.
- The report's 87 "no-hyp" and 93 "hypothesis-free binders" are unreconciled.
- The layer-9 flags are unreliable both ways (`F`, `FT`, `IsE` are flagged no-bridge though Bridge.lean has lemmas for them); say so or drop the counts.

**F12 (minor) — §11.2, §11.5, REPRO.** REPRO records that the shipped `exactq4.py` tests $|S_4|+65I$ for $N=2$ while printing "+17 I", and that a corrected run exists. The paper claims "every line of the shipped non-GAP logs is matched" and does not mention the defect. `SUPPLEMENT_ERRATA.md` is not in §11.1's record list. The `sat3fast_q2.py` docstring describes a $q=4$, 5-adic test. Fix: disclose these in §11.5 and list the errata file.

**F13 (minor) — REPRO §2, NUMBERS.** The 46 commands include `vn_repro.py`, whose $M=5$ HNF "takes about 9 minutes". The local total "≈ 910 s" less the three slowest stages named (364+317+45) leaves 184 s. Triage Astra F20 says the HNF run is separate, REPRO says it runs in the suite. The header's "two independent machines" also overstates: §11.2 itself concedes shared library versions, and the mapping of the local machine to `mC_out` is not stated.

**F14 (minor) — presentation.**
- After the display of $Q(w,a,b)$ the sentence breaks: ". an elliptic quadratic form;".
- Theorem 1.6: "$\Pi_T$ of Lemma 4.1, Section 3" should point to Remark 3.2, and "for a diagonal ±1-matrix $D$" leaves $D$ unspecified (it is $\mathrm{diag}\,\psi(c_0a_0(w))$).
- Abstract: "would have norm 1" should be "squared norm".
- §9 ends with an unbulleted paragraph that refers to "Section 9" from inside it and duplicates §11.2.
- "the six pairs" in §1 has no antecedent.
- There is no author line.
- "layer-10" and similar pipeline jargon in §8 and §11 is undefined for a reader.

**F15 (minor) — Acknowledgements versus supplement README.** The README says "The proofs, computations, Lean formalisation and drafts were produced with the assistance of Claude". The paper's paragraph lists Lean, scripts, searches and drafting but not the proofs, and §8 calls the Lean development "the author's". Fix: align the statements.

**F16 (informational) — (A) checked, no issue beyond F1 and F8.**
- **Lemma 2.3:** $|X|$ and $k$.
- **Proposition 2.1:** $g_0/g_1=q^N+1$, and the $N=1$ case.
- **Proposition 2.2:** the fibre formula.
- **Lemma 3.1:** the substitution and $ad+bc=1$.
- **Lemma 4.1:** irreducibility, $T=T_0$, determinant, inversion, freeness.
- **Lemma 4.2:** the product law and $r=a/(a+1)$.
- **Lemma 5.1:** all three identities.
- **Proposition 5.2:** the cancellation of $\psi(r^2\delta)$, the sign and $q^{N-1}$.
- **Proposition 5.3:** the $\tfrac2qJ$ term.
- **Theorems 1.4 and 1.2, Remark 6.2, Corollaries 6.1 and 1.5:** each step.
- **Theorem 1.7:** $\mathrm{tr}\,P$, $\mathrm{tr}\,P_{\mathrm{s}}$, $P_{\mathrm{s}}\mathbf 1=\mathbf 1$, the multiplicities sum to $|\mathcal{O}|$, the $q=2$ sentence, and all quoted spectra.
- **Proposition 6.3:** $\nu$, the rank ≤ 1 vanishing, and the dimension.
- **Remark 6.4:** the character computations.
- **Proposition 7.1, Lemma 7.2, Theorem 7.3:** the four equations, the supports, the norm identity, and $E^-_0=0$.
- **Proposition 7.4:** the Fourier computation.
- **Corollary 7.5:** the srg parameters and their complements.

**F17 (informational) — (D) checked.** The 26 numbered results have distinct numbers and every cross-reference resolves except the Theorem 1.6 pointer (F14). The Theorem 1.6 = Proposition 5.2 duplication is marked. The 47, 42 and 89 declaration counts, the 423-constant sweep, the tamper 8/8, 2689 lines, the elementary divisors, the rank ≤ 1 counts, the 765, 45, 5 generator counts, 1020 and 85 lines, and the intersections 48, 60, 72 all agree with the logs and NUMBERS.

**F18 (informational) — (E), (G) otherwise.** The attributions to [BL, Theorems 7.3, 7.5], [CP, Theorem 2.4, Corollary 2.6, Proposition 4.3, Remark 3.5] and [BNS, §7.1] agree with the SCOUT extracts, and the search counts in §12 match SCOUT. The paper states plainly that the computations are finite confirmations, that the generator counts are hypotheses checked only for $\mathcal{Q}^-(7,2)$, that the bridge module ties nothing to Mathlib structures, and that no human referee has read it. The gaps are those in F3, F4 and F6.