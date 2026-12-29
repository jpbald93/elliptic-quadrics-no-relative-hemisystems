**Verdict: minor revision** — I re-derived every numbered statement and found no mathematical error, but the verification record, the Lean-coverage bookkeeping and several computation claims are overstated or inconsistent with the deposited records.

**Checked (A), no issue.** I verified line by line:
- §2: Proposition 2.1 for N ≥ 2 (q^{N−1} points per generator, MMᵀ = g₀I + g₁A, g₀/g₁ = q^N+1), Proposition 2.2, Lemma 2.3 (|X|; k = (q−1)|Q⁻(2N−1,q)|).
- §3–§4: Lemma 3.1(1)–(3), including the û = c⁻¹(v+au) substitution and ad+bc = 1; Lemma 4.1 (irreducibility via Tr(c₀²) = 1, the t_r shape, det, n(1) inversion, freeness); Lemma 4.2 (closure, r = a/(a+1)).
- §5: Lemma 5.1; Proposition 5.2 (ψ(r²δ) cancels, the "each c twice" factor is well defined because ψ(Q(w)+Q(v)) = 1 on X×X, sign and q^{N−1} correct); Proposition 5.3.
- §6: Theorem 1.4, Corollaries 6.1 and 1.5, Theorem 1.2 (even part, including q = 2 where P_s = I), Remark 6.2, Proposition 6.3 (ν is the norm, ν(v·n(1)) = ν(v), rank-2 freeness), the counts in Remark 6.4.
- Theorem 1.7: tr P, tr P_s, P_s𝟙 = 𝟙, both summands of the second multiplicity, the q = 2 sentence; multiplicities sum to |O|.
- §7: Proposition 7.1, Lemma 7.2 (all four equations, supports, norm identity), Theorem 7.3, Proposition 7.4, and the arithmetic of Corollary 7.5 (264, 231, (496,231,102,112), (496,264,144,136)).

**F1 (major) — §11.1, §11.4, header.** "The text was reviewed by four automated review families … (layer 12, `REVIEW_TRIAGE.md`)" and "Review round 1: four families." The deposited `REVIEW_TRIAGE.md` contains no round, no finding and no disposition. The claim that review took place is therefore unsupported, and §11.1 also cites this file as a check record for the numbered statements. Fix: deposit the round records with dispositions, or delete the claim and the header's "review".

**F2 (major) — §9, third bullet.** "The collinearity graph of Q⁻(7,4)∖Q(6,4), computed directly, has the spectrum … {975¹, 15³⁰⁰³, (−33)⁶⁵⁰, (−65)³⁷⁸}." No shipped or reproduced run builds this 4032-vertex graph. `spectrum_from_points` and `indep_relhemi` stop at (4,2) and (8,2); `relhemi.py` is run only for (2,3) and (2,4). `NUMBERS.md` sources the figure from `logs/general_q`, `buildq4_3.log` and `q4_exact_N3.log`, i.e. from the model matrices S_q and |S_q| combined through Proposition 2.2 (1365 + 1638 = 3003). That is not an independent confirmation of Theorem 1.7. Fix: run `spectrum_from_points.py 2,3,0` and ship the log, or reword to "assembled from the spectra of S_q and |S_q|".

**F3 (major) — `STATEMENT_SHEET.md` versus §8, §10(1), Remark 6.2.** The sheet marks as "prose proof + Lean" several statements the Lean core does not contain:
- Lemma 2.3: the row sum k is not formalised; §10(1) itself lists the valency of `AdjQ` as a missing "cheap addition". `nbr_sum` is a neighbour-sum rewriting.
- Lemma 4.2: `spl_det` and `act_bijective` do not state that T_s is a group of order q−1 inverted by n(1). Remark 6.2 says the Lean route deliberately avoids this.
- Proposition 5.3: `even_zero` and `kern_spl` give the Cauchy–Schwarz route, not the idempotent identity.
- Theorem 1.6 / Proposition 5.2: no declaration states D(S_q+I)D = q^{N−1}(I−(q+1)P) or that P is idempotent. §8's "`eig_Z`; this contains Propositions 2.2 and 5.2" is too strong: `eig_Z` is only the D-twisted character expansion, and the torus half is in `sum_kern`.
- Lemma 3.1(1),(2) and the n(1)-inversion of Lemma 4.1 are not among the listed declarations.

Since §11.1 says "every numbered statement has a check record", the record must match §8. Fix: change these rows to "prose; Lean covers only …" and reword the §8 sentence.

**F4 (minor) — §12, "The gate".** Three defects in the novelty lists:
- The `NONE-FOUND` list includes "the q=2 construction" and "Corollary 7.5's exclusion", which are `EXISTS-PARTIAL` in the gate (C18, C19).
- It omits the gate's `NONE-FOUND` rows C10–C12 (Lemmas 2.3, 4.1, 4.2, 5.1).
- The closing "what is claimed" list adds Corollary 1.5 (`EXISTS-PARTIAL`, C4) and drops the q=2 construction, so the two lists in one paragraph disagree with each other and with the gate.

Fix: give one list, labelled by gate row, separating "NONE-FOUND rows" from "new parts of EXISTS-PARTIAL rows".

**F5 (minor) — `GATE.md`, `SCOUT.md`, `LAYER15_CLAIMS.md`, §11.1.** Stale or wrong numbering in the signed records:
- Gate Scope: "Propositions 5.1 and 5.3, Lemma 5.2, Proposition 6.2, … Lemma 7.1 (Splitting lemma), Theorem 7.2".
- Gate framing decision 2 and SCOUT §3: "Propositions 2.2, 5.1, 5.3, 6.2".
- Row C11 is headed "Lemma 3.1" but states the tori (Lemmas 4.1/4.2). The actual Lemma 3.1 (mixed Weil model) has no gate row, yet the sheet and LAYER15 assign it "C11 NONE-FOUND".
- C8 reads "A ⊆ O is a relative hemisystem" (should be R).
- C1 "relies on … C4" while C4 relies on C1.
- LAYER15 gives Problem 1.1 the verdict `EXISTS-PARTIAL`, which is in no gate row.
- Remark 3.2 is absent from `STATEMENT_SHEET.md` (25 rows) and from `LAYER14.md`, contradicting "every numbered statement has a check record" and "audits every numbered statement".

Fix: correct the labels, add a row for Lemma 3.1 and for Remark 3.2, and derive LAYER15 only from existing gate rows.

**F6 (minor) — §11.1, §11.3, `NUMBERS.md`.** The §11.3 battery figures match the report. Four problems remain:
- `NUMBERS.md` still prints "satisfiability 75–84 certified, 8–11 unresolved/invalid as the LLM pass finished", against 112 / 23 / 50 in the report.
- §11.1 says the core "passed the battery of layers 1–9". But 73 of 185 statements are not certified and are listed as "needs manual satisfiability check", including all four final theorems, `eig_Z`, `even_zero`, `card_T` and `T_eq`. No manual check is recorded.
- §11.3 calls `no_pm_one_eigenvector` one of "the two final theorems"; it is the intermediate Seidel form.
- 191 theorems against 185 probed is unexplained.

Fix: update `NUMBERS.md`; replace "passed" with the actual outcome; say that the uncertified set includes the headline theorems; correct the survivor description.

**F7 (minor) — §8 "What is not formalised", §13.** The hypotheses of `no_relative_hemisystem_q` (through-point and through-pair counts) are shown to be satisfiable only for Q⁻(7,2) (`gen_counts_q2.py`). There is no check for any q > 2, and no reference is given for the "classical" counts beyond the flag count in Proposition 2.1. Fix: cite a standard source for the number of generators through a point and a line, and add a generator-count run for at least one q = 4 case, or state that non-vacuity for q > 2 rests on the cited counts alone.

**F8 (minor) — Theorem 1.2, Corollary 1.3(1), Proposition 2.1, Corollary 7.5: N = 1.** The theorem claims n ≥ 1, but the proof of Proposition 2.1 breaks at N = 1: there are no lines, g₁ is undefined and θ_{−1} = 0. The statements are still true (m = q⁰/2 is not an integer; A = 0), but this needs a sentence. Corollary 1.3(1) for n = 1 leans on [CP, Theorem 2.4], whose range is not stated. Corollary 7.5 "for N odd" is meaningless at N = 1, where the valency 1 + ½ is not an integer. `LAYER14.md` contains unresolved working notes on this point ("no generators? — … check: … yes … fine"). Fix: treat N = 1 in one explicit line, state N ≥ 3 in Corollary 7.5, and clean the audit rows.

**F9 (minor) — header, `LAYER14.md`, `GATE.md`.** The header pins the text at `records/frozen_revision_r1.txt`, but LAYER14's final reconciliation says the final text is `frozen_revision_r2.txt`. The gate has `formalization_started_at: null` while its text says the field "records that moment", and `Bridge.lean` and the battery exist. SCOUT says the gate was written at 18:51Z; the gate says 18:52Z. Fix: pin r2, fill the field, reconcile the times.

**F10 (minor) — `exactq4.py`, `NUMBERS.md` ("N=2 … rank 120 of 120").** Check (b) hard-codes `E + 65 * np.eye(n)` but prints `|S4| + {-lam2} I`. For N = 2 the log therefore reports "|S4| + 17 I" while the matrix tested is |S4| + 65 I. The conclusion happens to be true (the spectrum is {51, 3, −9}), but the reproduced line does not check what it says. Fix: use `-lam2` in the code and re-run. Also, the docstring of `sat3fast_q2.py` is the q = 4 text ("5-adic … ker(S + 65 I)").

**F11 (minor) — §13 "exact finite checks", §9, `indep_relhemi.py`.** The identities and lattice checks are exact. All spectra (`even_check`, `spectrum_from_points`, `relhemi.py`, `buildq4`, independent part A) are floating-point `eigvalsh` with rounding. In the independent program the trace-power check for n > 1200, i.e. the (8,2) case, is computed from the rounded spectrum itself and is vacuous. Fix: say "exact for the identities and lattices; spectra numerically with rounding", or certify the multiplicities exactly by rank mod p or the minimal polynomial.

**F12 (minor) — §1, §9, §11.2: independence.** Four overstatements:
- "rebuilt … in other coordinates, without the model of Section 2": `spectrum_from_points.py` uses the same form Σx_{2i}x_{2i+1} + a² + ab + δb² with interleaved coordinates and default P = (0,…,0,1,0), i.e. Π = {b = 0}. Only the two `alt` runs change the hyperplane.
- §1 "the main statements were recomputed independently from the projective points": only the spectrum is. Theorems 1.2 and 1.4 are checked only in the X-model.
- §11.2 "its own Hermite-normal-form kernel": this is the same `python-flint` `hnf(transform=True)` construction as `vn_repro.py` and `new_checks.py`, so a library fault would be common to all three.
- The three machines share the same flint and ortools versions, so the reproduction tests determinism rather than independence.

Fix: reword each claim accordingly.

**F13 (minor) — §9 and §11.2 wording against code and logs.**
- "for eigenvectors z the function ℱz was checked": the script checks three random columns per case (`verified for 3 eigenvectors`).
- "S_q was built from the geometry": it is built from the β-formula of the model.
- Every script sets c₀ = δ; the independent choice in Proposition 5.2 is never exercised.
- `torus_check` builds T as F_q[t₀] ∩ {det = 1}. The t_r parametrisation is used only in `new_checks`, and nowhere checked to equal T.
- "meets all 1105 lines correctly": the log has `{(4, 2): 1020}`; the other 85 lines lie in Π.
- §11.2 "every line of the shipped logs is matched": false for the two GAP logs (matched by "semantic values" only, per `REPRO.md`) and for the timing and path fields.
- `compare_outputs.txt` reports against machine A and 47 logs, while `REPRO.md` says "local outputs" and 46 commands.
- "the ratio |X| mod (q+1)": it is a residue.

Fix: state each as run.

**F14 (minor) — Corollary 1.3(2), `LAYER14.md`.** The N = 2, q ≥ 4 existence rests on [PW], which SCOUT says is "cited through [CP]" and LAYER14 "taken as cited … (background, not the source of a printed statement)". It is the source of a printed statement. Fix: read [PW], record the exact range of q, and correct the LAYER14 sentence "All sources were read in full where cited for a statement".

**F15 (minor) — §12 and gate rows C7, C18: novelty scope.**
- For q > 2 the multiplicities of an association scheme are determined by its eigenmatrix, so "closed-form multiplicities … new" is at most a computation from [BL, Theorem 7.3].
- For q = 2 the spectrum follows from the Seidel spectrum of the symplectic two-graph, which §7 itself invokes.
- Proposition 7.4 puts an F₄-structure on F₂^N; Remark 6.4 concedes [CP] uses F_{q²}-structures. No comparison shows the examples for N ≥ 4 differ from [CP, Theorem 3.3] at q = 2.

Fix: claim "independent derivation" for the first two, and either compare with [CP] or drop "the explicit F₄-construction is new" for N ≥ 4.

**F16 (minor) — Corollary 7.5 and the [BNS] sentence.** The text does not fix which of S and −S is "the symplectic two-graph" ("up to switching" does not settle complementation). [BNS] attaches k = 231 to the minus type, whereas the corollary puts 231 in "its complement". [BNS] is a paper about graphs in the switching class, so the quoted "it is not known if an srg … exists" may refer to exactly the question that Corollary 7.5 answers. I cannot verify either reading from the records. Fix: state the Seidel-sign convention, quote the [BNS] sentence in context, and adjust "does not settle that question" if needed. Corollary 7.5 also has no proof block; add a two-line proof citing Theorem 1.2 and the valency computation.

**F17 (minor) — presentation and consistency.**
- "*Proof of Proof of* Theorem 1.4 / Corollary 1.5 / Theorem 1.2 / Theorem 1.7" (four times).
- §2: the sentence breaks at "on V⊕F_q². … an elliptic quadratic form;".
- The Theorem 1.7 table separator `|–-|–-|` is malformed.
- Raw `\section*{Acknowledgement of AI assistance}` sits between §10 and §11, and there are two different AI paragraphs (one naming a product, one generic). Keep one.
- §8 presents "Part II" before "Part I".
- §13 lists Proposition 7.1 as not in the Lean core, while §8 says only its converse is missing.
- The proof of Corollary 1.5 forward-references "the proof of Theorem 1.2 below … up to this point".
- Notational clashes: Π (hyperplane) and Π_T; M (incidence matrix, N×2 matrix, D(S_q+I)D); c (matrix entry κ_r⁻¹ and summation variable κ_r in the same proof of Proposition 5.2); ε (fibre coordinate and character of Δ); θ_{N−2} and θ; P (projection and point).
- The parabolic-section equivalence in §2 has no justification; add one line (hyperplanes are P^⊥, Witt's theorem, every element of F_q is a square).

**F18 (informational) — `SCOUT.md`.** `au:Smaldore_V` returns 0 although [BNS] (arXiv:2608.30330) is fetched from arXiv in row 9, so at least that query is faulty. OpenAlex shows one citing work for [CP] and four for [BL], so the "citing lists read in full" safeguard is thin. The §12 counts agree with SCOUT and the coverage limits are stated. Fix: repair the query and add one citation index with better coverage.

**F19 (informational) — §8, §11.1, §11.3, references.**
- The 42 bridges are definitional unfoldings plus two polar identities, which §11.1 says. The layer-9 inventory still flags 20 notions, and no local notion is tied to a Mathlib object (quadratic form, subgroup).
- `Bridge.lean` disables `linter.unusedSectionVars`, which qualifies "linter 0 warnings".
- `mul_mem_T`, cited in §8, is not among the 47 axiom-checked declarations; it is covered only by the sweep.
- `namecheck.py` (layer 11) has no output in the records.
- [Bcoll], [Bmov], [Bcl] are the author's Zenodo preprints. They are not load-bearing, but the paper should say they are not peer reviewed.

**Checked (D) otherwise.** 26 numbered statements, no duplicate numbers. Theorem 1.6 duplicates Proposition 5.2 and is flagged as such. All in-text cross-references resolve. All figures in §8, §9 and §11 agree with the logs and `NUMBERS.md` apart from F2, F6 and F10. Counts 47 + 42 = 89 confirmed against `Check.lean` and `Bridge.lean`.

**Checked (F) otherwise.** The abstract is within length, with no citations or displays, and agrees with the body. All 15 references are cited and all citations are listed. Spelling is consistent. No host names appear.

**Checked (G) otherwise.** §8, §11.5 and §13 state the Lean hypotheses, the unformalised parts and the confirmation-only status of the computations plainly, apart from F3, F6 and F7.