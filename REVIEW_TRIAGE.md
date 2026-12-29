# REVIEW_TRIAGE — review rounds and dispositions (PaperRelHemi)

## Round 1 — four families, concurrent, frozen revision r1

Frozen text r1: `PAPER.md` sha256 `05a43faa3b324ecbcabb2555280c1d006681e21d2cfa39ec6aaf0308984d4faf`,
paper.pdf sha256 `14bbb1c107a62d4c2b33d1940237d5607b02dc131c6af0c694e79bc176655aa5`, paper.tex sha256
`eb19c7c0e67f77c145352cf9ef97800c9602d225690e698a6d51506ff7e3e16e` (`records/frozen_revision_r1.txt`); Lean
commit `4ea35259f40053e133b539185c778a0ef81ac6e4`. All four prompts are the same full-remit text
(`reviews/prompt_full_r1.txt`, built by `reviews/reviews_build_prompt.py r1`); dispatch
2026-12-29T19:42:38Z; reports: Argon 19:43:31Z (8 400 chars), Opus 19:45:26Z (8 572), Astra 19:46:11Z
(24 458), Fable 19:50:51Z (15 634) — four reports received (all families returned; none failed).
Models: `gpt-6.3-astra` (effort high), `claude-opus-5-5` (low), `claude-fable-5-2` (medium),
`gemini-4-argon`.

Totals: **71 findings** (Astra 30, Opus 16, Fable 19, Argon 6). Disposition: 61 applied, 4 partly
applied, 5 no change (checked, no correction asked), 1 declined with reason (below). No finding
alleged an error in the main mathematical conclusions; the mathematical changes are the N=1
handling, the corrected displayed formula in the proof of Proposition 2.2, the wording of
Lemma 5.1, the Seidel/adjacency convention and N-range of Corollary 7.5 (with a short proof), the
character-table sentence of Remark 6.4, the companion-matrix sentence of Proposition 7.4 and the
orthogonal-projection wording of Theorem 1.6.

### Argon (6)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | minor | applied | "*Proof of Proof of …*" stutter corrected in §6 (4 places) |
| F2 | minor | applied | author's raw `\section*{Acknowledgement of AI assistance}` (and its product-naming text) removed; only the canonical paragraph remains |
| F3 | minor | applied | §12 what-is-claimed list reconciled with GATE (C4 `EXISTS-PARTIAL`, Cor 1.5 general case); GATE/SCOUT stale numbering corrected; r2 concordance added |
| F4 | minor | applied | N=1 handled explicitly in Proposition 2.1 (proof) and proof of Theorem 1.2; the residue count is stated for N≥2 |
| F5 | info | applied | §13 wording now "the converse direction of Proposition 7.1", matching §8 and the sheet |
| F6 | info | applied | §13 notes [Bcoll; Bmov; Bcl] are unrefereed preprints cited for context only |

### Opus (16)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | major | applied | `REVIEW_TRIAGE.md` now carries the round-1 reports and dispositions; §11.4 updated |
| F2 | major | applied | direct projective-point computation for (4,3) added (independent program, `{975:1,15:3003,-33:650,-65:378}`) and §9 bullet reworded to cite it |
| F3 | minor | applied | §8 and `STATEMENT_SHEET.md` now state the Lean content precisely (no statement of the projection identities; main_div is a reformulation; nbr_sum is not the valency; T_s group not formalised; Prop 7.1 one direction) |
| F4 | minor | applied | N=1 sentence in Proposition 2.1 and proof of Theorem 1.2 |
| F5 | minor | applied | §11.2 states overlaps and limits of the independent program (same coordinates/form; same HNF-transform method; (8,2) trace from numerical spectrum; shared library versions) |
| F6 | minor | applied | "1020 lines not contained in Π (85 of the 1105 lie in Π)" |
| F7 | minor | applied | §11.5 states the δ=c₀ restriction and the 3 sampled eigenvectors; `sat3fast_q2.py` docstring error recorded in `SUPPLEMENT_ERRATA.md` §12 |
| F8 | minor | applied | §8, §11.5 and §13 state the generator-count hypotheses are checked only for Q⁻(7,2), no q>2 case; standard counts cited ([CP, Section 2], [BKLP]) |
| F9 | minor | applied | §12 lists relabelled by gate rows (`NONE-FOUND` vs new parts of `EXISTS-PARTIAL`); [CP, Corollary 2.6] cited at Corollary 1.5; q=2 construction removed from the NONE-FOUND list |
| F10 | minor | applied | GATE rows C23–C25 added (Lemma 3.1, Remark 3.2, Problem 1.1), C11 relabelled to Lemmas 4.1–4.2; stale numbering fixed in GATE/SCOUT/LAYER15/STATEMENT_SHEET; LAYER15 now one row per printed statement |
| F11 | minor | applied | the final text is frozen as r2 (not r1); LAYER14 and all headers cite `records/frozen_revision_r2.txt` |
| F12 | minor | applied | NUMBERS.md battery figures updated to the final report; REPRO §3 says the comparison is against machine A's outputs (47 logs) |
| F13 | minor | applied (part) | stutter, broken table separator, duplicate acknowledgement fixed; "this edition" reworded; symbol conventions note added (Π vs Π_T; point named p in §9). The author's zip name `relhemi-v4-supplement.zip` and module names are fixed inputs and are kept (house format exempts v4-shaped tokens) |
| F14 | minor | applied | Theorem 1.6 marked "(restatement of Proposition 5.2)" |
| F15 | info | applied | §11.3 states the bridge module is definitional unfoldings plus polar identities and the layer-9 heuristic flags 20 notions no-bridge |
| F16 | minor | applied | §13 says the companion preprints are not peer reviewed |

### Fable (19)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | major | applied | triage record written; §11.1/§11.4 cite it with the round-1 four reports |
| F2 | major | applied | independent direct computation for (4,3) added; §9 bullet cites it (`indep_relhemi.log`, MATCH on the four eigenvalues and degree) |
| F3 | major | applied | STATEMENT_SHEET rewritten with "what is actually stated"; §8 bullet for eig_Z/char_expand corrected |
| F4 | minor | applied | one gate-row-labelled list in §12 separating `NONE-FOUND` rows from new parts of `EXISTS-PARTIAL` rows |
| F5 | minor | applied | GATE/SCOUT stale numbers fixed; C23 Lemma 3.1 and C25 Problem 1.1 added; C8 A→R; C1/C4 "relies on" fixed; Remark 3.2 added to STATEMENT_SHEET, LAYER14 and gate (C24) |
| F6 | minor | applied | NUMBERS.md updated (112 certified/23 unresolved/50 stmt-invalid); §11.1 "ran the battery" with its incomplete coverage stated; survivor wording fixed; "185 of 191 yielded a probe" explained |
| F7 | minor | applied | standard source cited; §8/§13 state no q>2 generator-count run |
| F8 | minor | applied | N=1 sentences; Corollary 7.5 restricted to odd N≥3; LAYER14 working notes cleaned |
| F9 | minor | applied | r2 pin; `formalization_started_at` = 19:05Z; SCOUT and GATE times reconciled to 18:51Z |
| F10 | minor | applied | `exactq4.py` bug recorded (SUPPLEMENT_ERRATA §11), corrected run `fix_exactq4.py` (N=2 |S4|+17 I rank 120/120; N=3 2016/2016); sat3fast docstring noted (§12) |
| F11 | minor | applied | exact vs floating-point wording in §9, §11.5, §13; indep trace check noted as from-spectrum for the 4032-vertex cases |
| F12 | minor | applied | §1 "the spectrum was recomputed …", §11.2 limits stated; "own HNF kernel" replaced by the same-library note |
| F13 | minor | applied | §9 "three random projection columns", "β-formula", δ=c₀ note; 1020 lines; §11.2 log comparison wording; compare_outputs vs machine A (47 logs); "residue" |
| F14 | minor | applied | [PW] read via abstract + [CP] (even q>2); Cor 1.3 proof says q≥4; LAYER14 "what the audit does not cover" corrected |
| F15 | minor | applied | §12 says "independent derivation" for the multiplicities and the q=2 case; Proposition 7.4 called a specialisation of [CP, §3] at q=2 for N≥4 |
| F16 | minor | applied | Seidel convention ($S=J-I-2A_\Gamma$, adjacency $(J-I+S)/2$) stated; short proof added to Corollary 7.5; [BNS] §7.1 context noted; "as far as we know" kept in §7 and §13 |
| F17 | minor | applied | stutter, display sentence comma, table separator, duplicate acknowledgement, Part I before Part II, §13 wording, Cor 1.5 forward reference, notational note, Witt-theorem sentence all fixed |
| F18 | info | part | SCOUT notes the `au:Smaldore_V` query fault; no additional citation index added (the citing lists of [BL] and [CP] were read in full; coverage limits stated) |
| F19 | info | applied (part) | bridge module described as definitional; linter setting noted in §11.3; `records/namecheck.log` added; [Bcoll; Bmov; Bcl] unrefereed sentence added. `mul_mem_T` remains covered by the 423-constant sweep only (not among the 47 axiom checks), as §8 says |

### Astra (30)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | major | applied | N=1 handled explicitly in Proposition 2.1 and proof of Theorem 1.2; LAYER14's "verbatim" claim corrected; "for N≥2" in the residue count |
| F2 | major | applied | displayed formula in Proposition 2.2 proof replaced by ∑_{w'≠w, β∈F₂} σ(w', ε+β(w,w')) |
| F3 | minor | applied | Witt-theorem sentence added for equivalence of parabolic sections; standard point counts described as standard |
| F4 | info | no change | checked, no correction asked |
| F5 | minor | applied | Her($\|f\|^2=\sum\|f(x)\|^2$ Hermitian, real-valued note); Lemma 5.1 first identity written $[\beta=0]-[\beta=1]$; Theorem 1.6 says orthogonal projection (restriction of Π_T) and names the torus of Lemma 4.1 |
| F6 | info | no change | checked |
| F7 | minor | applied | "two parity components of the same A-eigenspace; for q=2 the even component is zero" |
| F8 | info | no change | checked |
| F9 | major | applied | character-table argument added to Remark 6.4 (dimension 1, n(1) acts by −1) |
| F10 | info | applied | companion-matrix sentence for θ added to Proposition 7.4 |
| F11 | minor | applied | Seidel/adjacency convention, S𝟙 eigenvalue, N≥2 for the two-graph, odd N≥3 for Corollary 7.5 |
| F12 | major | applied | §9, §8, §11.5, §13 give the formalised core/reformulation wording; main_div described as the z=Dy reformulation |
| F13 | major | applied | STATEMENT_SHEET, §8, LAYER13/LAYER14 clause-by-clause wording adjusted; blind Lean comparison marked by inspection |
| F14 | minor | applied | $Z_c(w)=\sum_{a\in\mathrm{fib}_\delta(w)}$ in §8 |
| F15 | major | applied | §9/§11.5/§13 distinguish exact integer/HNF/modular checks from floating-point spectra, sampled tests and solver runs |
| F16 | major | applied | direct (4,3) computation added (independent programme); exactq4 bug recorded and corrected run deposited |
| F17 | minor | applied | 1020 lines/85 in Π; posctl and docstring discrepancies in SUPPLEMENT_ERRATA §12 |
| F18 | info | no change | checked; "elementary divisors" wording kept (Smith invariant factors of the Gram matrix) |
| F19 | major | applied | independent programme hardened: strict spectrum+degree comparison, exact trace checks for n≤1200, controls included in the aggregate Boolean; rerun INDEP_ALL_OK |
| F20 | major | applied | REPRO §2/§3 and §11.2 refined: GAP replacement semantic match, timings accounting (the ~9 min HNF run is separate from the 910 s total), literal/normalised/semantic comparison separated |
| F21 | major | applied | §11.1 "ran the battery"; §11.3 describes heuristic testing with incomplete coverage (112/185; 23 unresolved; 50 stmt-invalid; final theorems among uncertified; survivors trivial) |
| F22 | info | no change | checked |
| F23 | major | applied | triage written; blind Lean by inspection stated; r2 pin consistent |
| F24 | minor | applied | 26-item inventory; Remark 3.2 added to sheet; LAYER15 one row per item |
| F25 | minor | applied | GATE/SCOUT/LAYER records stale numbering fixed; C23–C25 rows added |
| F26 | minor | applied | LAYER13 parameter m=q^{2n−2}/2; LAYER14 parameter a/c=r², (4,3) multiplicities 1365+1638=3003, gate E_N support condition added |
| F27 | major | applied | §12 novelty wording narrowed (new parts of EXISTS-PARTIAL rows; independent derivation; no existence claim for Prop 7.4); "only settled case we located" |
| F28 | minor | applied | [PW] is a source (Cor 1.3) read via abstract/[CP]; "as far as we know" in §7 and §13 |
| F29 | minor | partly applied | abstract: "squared norm" applied r6; companion preprints marked not peer reviewed (§13) r6; table separators, proof stutter and duplicate AI acknowledgement fixed r4; "Final version" line kept per house format |
| F30 | minor | declined (part) | the paper keeps a compact verification summary and the record pointers (house format: one verification section pointing at the deposit); no mutation statistics or reviewer names in the mathematics sections; "move everything to the deposit" declined, the required summary is kept |


## Round 2 — four families, concurrent, frozen revision r2

Frozen text r2: `PAPER.md` sha256 `f0a14b7e1f9d2412c99a0ff95e0fc63139e7856ef7be6b6a50102ca8f1ec8e55`,
paper.pdf sha256 `e5cb818890204af514bbbaee1a720aaed9e5c3bb3fa1812307669feb2086e65a`, paper.tex sha256
`1c09c714b7d619f1f3adc75a95b2d46d2357a3f2d099803cecc62860ef362aa5` (`records/frozen_revision_r2.txt`).
Dispatch 2026-12-29T19:59:20Z; reports Argon 20:00:13Z (5 730 chars), Opus 20:00:56Z (6 082), Astra
20:03:04Z (39 692), Fable 20:07:4xZ (14 129) — four reports received. Same full-remit prompt
(`reviews/prompt_full_r2.txt`).

Totals: **76 findings** (Astra 41, Opus 11, Fable 18, Argon 6): 53 applied, 3 partly applied, 20
no change (checked, no correction asked); informational "checked, no issue" items are counted
under no change. Recounted in r7. The sign error of §7 / Corollary 7.5 (found independently by Opus F1, Fable F1
and Astra F14) was real and is corrected; the other findings are wording, completeness of the
not-formalised lists, record reconciliation and hardening of the independent program.

### Argon round 2 (6)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | minor | applied | $Z_c(w)=\sum_{a\in\mathrm{fib}_\delta(w)}\psi(ca)\sigma(w,a,1)$ (domain and definition) |
| F2 | minor | applied | r3 pin; §13 unrefereed sentence, §8 counts citation, §1 "only settled case we located" all in the text |
| F3 | minor | applied | six (spectrum_from_points) vs seven (indep_relhemi, incl. (4,3)) pairs harmonised in §1, §9, REPRO, NUMBERS |
| F4 | minor | applied | §11.2 and §11.5 disclose the `exactq4.py` N=2 corrected run (`fix_exactq4.py`, log) |
| F5 | minor | applied | sentence capitalised; duplicated "beyond those points" removed (paragraph rewritten) |
| F6 | info | no change | checked |

### Opus round 2 (11)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | minor | applied | Seidel convention fixed: $S=J-I-2A_\Gamma$, $A_\Gamma=(J-I-S)/2$, adjacency of $\Gamma_y$ is $(J-I-D_ySD_y)/2$; proof of Corollary 7.5 corrected |
| F2 | minor | applied | Theorem 1.6 states $D=\mathrm{diag}(\psi(c_0a_0(w)))_{w\in X}$ (matrix of Proposition 5.2) |
| F3 | minor | applied | §13 unrefereed sentence and §8 counts citation present; triage consistent |
| F4 | minor | applied | r3 pin; LAYER13 limits say the restatement was made on r1 and reconciled item-by-item to r2/r3 |
| F5 | minor | applied | "fresh reproduction on three machines" (not "independent machines") |
| F6 | minor | applied | §11.2 says "no trace check for the two 4032-vertex cases" (log label `none (n>1200)`); garbled phrase removed |
| F7 | minor | applied | §9 says same interleaved form/hyperplane $b=0$, $P^\perp$ only in the two alt runs; $p^\perp$ notation |
| F8 | minor | applied | §11.5 discloses both errata (`exactq4.py`, `sat3fast_q2.py` docstring) |
| F9 | minor | applied | §9 last paragraph says seven pairs (harmonised with §11.2) |
| F10 | info | applied | SCOUT C11 row relabelled; GATE C10/C11 Lean columns corrected (`nbr_sum` and `act_bijective` qualified) |
| F11 | info | applied | §8 notes that declarations not in the 47 checks (e.g. `mul_mem_T`) are covered by the 423-constant sweep |

### Fable round 2 (18)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | major | applied | sign convention fixed; $\Gamma_y$ defined by adjacency $y(w)y(w')(-1)^{B(w,w')}=-1$; BNS labelling caveat kept |
| F2 | major | applied | r3 pin; §11.4 says the blind restatement was made on r1 and reconciled in LAYER13; round 2 run on r2, round 3 on r3 |
| F3 | major | applied | all listed dispositions in the text (unrefereed, counts, fibre sum, pin, priority wording); triage totals corrected |
| F4 | major | applied | §8 eig_Z phrase, not-formalised lists completed (Props 5.2/5.3 as stated, Lemma 3.1(1),(2), n(1)-inversion, ι-decomposition); hash comparison `records/lean_vs_supplement.txt` added |
| F5 | minor | applied | no trace check for 4032-vertex cases; six/seven harmonised; shared-library wording corrected; "residue" |
| F6 | minor | applied | §12 says 22 rows frozen and C23–C25 added; standard-fact rows labelled; C21/C22 noted as record rows; §11.1 list includes C24/C25; GATE framing decision 2 fixed; SCOUT stale row fixed; coverage limits (thin citing lists, author Zenodo) added |
| F7 | minor | applied | §12 states $(q,N)=(2,2)$ existence is supplied by Proposition 7.4 and the formula is a specialisation for $N\ge4$; [PW] read via abstract/[CP] disclosed |
| F8 | minor | applied | "nontrivial" defined (neither empty nor O); N=1 singleton argument |
| F9 | minor | applied | $\iota$ used (plays the role of $\tau$ of [CP]) at Corollary 1.5 |
| F10 | minor | applied | §9 wording fixed (same form/coordinates; three projection columns, eigenvectors by idempotency; $p^\perp$; δ=c₀ only in torus_check/new_checks; Prop 5.3 four pairs) |
| F11 | minor | applied | survivor wording, stmt-invalid/unresolved categories, 98/112 hypothesis-free, 87 vs 93+5 explained, layer-9 heuristic unreliability noted |
| F12 | minor | applied | errata disclosed in §11.5; SUPPLEMENT_ERRATA in §11.1 record list |
| F13 | minor | applied | REPRO timing says HNF run separate (~1460 s local total); "two further machines"; local/machine-A/B naming stated |
| F14 | minor | applied (part) | display sentence, Theorem 1.6 reference to Remark 3.2 and D, abstract squared norm, §9 duplicate paragraph reworded, "six pairs" antecedent fixed, layer-10 glossed. Declined: an author line in PAPER.md — the house build prints the fixed author block on page 1 (and `check_paper_format.py` requires it) |
| F15 | minor | applied | author supplement's README AI note (which names a product) recorded as `SUPPLEMENT_ERRATA.md` §15; paper keeps the canonical paragraph; §8 calls the Lean development the author's (shipped with the supplement) |
| F16 | info | no change | checked |
| F17 | info | no change | checked |
| F18 | info | no change | checked |

### Astra round 2 (41)

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | info | no change | checked |
| F2 | minor | applied | abstract: squared norm; twist/support wording |
| F3 | minor | applied | N=1 singleton argument for Corollary 1.3(1); Proposition 2.1 residue count N≥2; Lemma 2.3 k=0 note |
| F4 | info | no change | checked |
| F5 | minor | applied | standard point count and residue reference ([CP, Section 2], [BKLP]) in the proof; counts citation in §8 |
| F6 | info | no change | checked |
| F7 | info | no change | checked |
| F8 | info | no change | checked |
| F9 | info | no change | checked |
| F10 | info | no change | checked |
| F11 | info | no change | checked |
| F12 | minor | applied | Remark 6.4 says "dimension of the ε-isotypic subspace"; "standard character table" wording |
| F13 | info | no change | checked |
| F14 | major | applied | sign convention and adjacency formulas corrected; complement identified; BNS caveat |
| F15 | minor | applied | strong regularity restricted to N≥3 (K_6 note); two-graph convention stated |
| F16 | minor | applied | row-sum character calculation $\sum_{v\in X_N}(-1)^{B(w,v)}=2^{N-1}$ added; $NO^+$ adjacency convention noted |
| F17 | info | no change | checked |
| F18 | major | applied | §8 eig_Z/char_expand described as the transformed eigen-equation and fibre expansion, not the projection identities; statement sheet aligned |
| F19 | minor | applied | §8 Part I: integral one-direction Prop 7.1, step_D/step_norm integral versions noted |
| F20 | minor | applied | $Z_c$ domain stated; $M_{c_0}=qD(S_q+I)D$ on $X\times X$; $Z_{c_0}=2Dy$ factor-4 note |
| F21 | info | no change | checked |
| F22 | minor | applied | counts qualified N≥2; §10(1) adds "together with the identification of the Lean family with the projective generator family" |
| F23 | minor | applied | bridge module described as predominantly definition-level with elementary identities; no formal link to a Mathlib projective quadric |
| F24 | minor | applied | stmt-invalid vs unresolved classifications stated; probe-failure explanation; counts explained |
| F25 | minor | applied | satisfiability interpretation paragraph (H→False) added |
| F26 | info | no change | checked (the deposit ships the full tree and harness) |
| F27 | major | applied | §1 "matrix identities … exact, spectra floating-point, one generator-count case" wording |
| F28 | minor | part | limitations recorded in SUPPLEMENT_ERRATA §14; shipped script unchanged (verbatim), booleans verified by the comparator |
| F29 | minor | part | docstring inconsistency recorded in §12/§14; shipped script unchanged; spectra rounding noted |
| F30 | info | no change | checked |
| F31 | minor | applied | "nonzero Smith invariant factors" terminology in §9; NUMBERS |
| F32 | major | applied | §11.2/REPRO say no trace check for the two 4032-vertex cases; log label `none (n>1200)` |
| F33 | minor | applied | independent programme hardened: residual-checked integer clustering without overwriting, cardinality and symmetry checks, complete multiset comparison; rerun INDEP_ALL_OK |
| F34 | minor | applied | "separately written implementation sharing numpy eigvalsh and python-flint HNF"; six/seven reconciled |
| F35 | minor | applied (r6) | corrected exactq4 run deposited (records/repro/fix_exactq4.py, .log), SUPPLEMENT_ERRATA §11, referenced in §11.2/§11.5 |
| F36 | minor | applied | erratum consolidated (`SUPPLEMENT_ERRATA.md` §§11–13): sat3fast docstring, posctl wording, 1105/1020 |
| F37 | info | no change | checked |
| F38 | minor | applied | §11.2 compares normalised logs and semantic GAP values; splitcheck seed note in §14 |
| F39 | minor | applied | REPRO §2 states 910 s excludes the separate ~9 min HNF run (~1460 s local total) |
| F40 | info | no change | checked |
| F41 | info | no change | checked |

## Round 3 — four families, concurrent, frozen revision r3

Frozen text r3: `PAPER.md` sha256 `940c35ed5a0d0fa74691c72d3e141fc0912cd2716c82f859a0119386178a81a5`
(`records/frozen_revision_r3.txt`). Dispatch 2026-12-29T20:17:4xZ; reports Argon 20:18:07Z (accept,
2 767 chars), Opus 20:20:02Z (7 377), Astra 20:21:39Z (31 791), Fable 20:24:32Z (14 246) — four
reports received. Totals: **89 findings** (Astra 57, Opus 11, Fable 17, Argon 4): 56 applied, 5
partly applied, 25 no change (checked, no issue), 3 declined with reason. Argon verdict accept; the other three minor/major
revision with no error found in Theorems 1.2, 1.4, 1.6, 1.7 or their proofs. The round-3 fixes
are applied in the final text r4 (`records/frozen_revision_r4.txt`), which was not re-reviewed
(disclosed in §11.4).

*Recount (r6, completed in r7).* The Astra report has 57 numbered items — 10 major, 25 minor, 22
informational (the totals line now counts them: Astra 57, total 89: 56 applied, 5 partly, 25 no
change, 3 declined). The Astra table below lists all 57 with a disposition; items applied in the
round-3 fix pass are marked r4, those applied in the r6 pass are marked r6.

Round-3 findings and dispositions (by family):

- **Argon**: F1 double full stop — applied; F2 raw tab in $H\to$False — applied; F3 record pointers
  to r3 and (4,3) in docstring/REPRO — applied; F4 informational — no change.
- **Opus**: F1 $S\mathbf 1=(2^{N-1}-1)\mathbf 1$ — applied; F2 $q=2$ even-component sentence —
  applied; F3 tolerance/seven pairs/docstring — applied; F4 "three machines" in REPRO/GATE —
  applied; F5 survivor wording and tab — applied; F6 torus rank as trace of the verified
  idempotent, $t_r$ shape checked in `new_checks` — applied; F7 Remark 6.2/6.4 rows covered
  under C6/C14/C15, SCOUT C16–C17, GATE C12 wording — applied; F8 standard rows C10–C12 labelled
  no novelty claim — applied; F9 principal-series argument — applied; F10 third-person parenthesis
  removed — applied; F11 informational — no change.
- **Fable**: F1 layers 13–15 on r3 and review-round claim — §11.4 rewritten (r1–r3 reviews, blind
  on r1 reconciled); r4 not re-reviewed; applied. F2 $S\mathbf 1$ and paragraph break — applied.
  F3 eig_Z/Part I wording — applied. F4 triage totals and disposition list — recounted and fixes
  applied. F5 LAYER14 coverage aligned to §8/STATEMENT_SHEET — applied. F6 REPRO timing/GATE
  "independent" wording — applied (HNF separate; the ~1460 s figure was superseded in r6 by the
  three timings.txt sums 910/215/180 s, each including its vn_repro stage). F7 Part B shared HNF
  method and (4,3) single-program note — applied. F8 intro identity ranges — applied. F9 §9
  v1-script paragraph and erratum list wording — applied. F10 Theorem 1.6 reference — applied.
  F11 $K_6$, double stop, $\Gamma_y$ definition — applied. F12 gate/SCOUT scoping, standard rows,
  record rows, Prop 7.4 wording — applied. F13 search adequacy/[PW] — limits stated (giving rule:
  [PW] read via abstract/[CP]; no new citation index — partly applied). F14 blind restatement
  qualification — applied. F15 terminology/tokens/symbols — mostly applied (house-format tokens
  stay per checker exemption); partly applied. F16 ψ identification and ad hoc structures —
  applied to §8 not-formalised list. F17 informational — no change.
### Astra round 3 — full dispositions (57 items; re-audited and completed in r6)

The round-3 Astra report has 57 numbered items (10 major, 25 minor, 22 informational). The r4 pass
dispositioned the ones fixed there; the r6 pass re-audited every item against the final text and
records and applied those still open. "r4" = applied in the round-3 fix pass; "r6" = applied in
this pass.

| id | sev | disposition | what changed |
|---|---|---|---|
| F1 | info | no change | checked |
| F2 | minor | applied (r6) | abstract and §9 "squared norm" (was "norm"); NUMBERS.md "minimum squared norm of a basis vector"; REPRO.md "(squared norm 6)" |
| F3 | minor | applied (r6) | §1: the nonzero orbits have size q+1; the zero orbit contributes nothing since F(Dy)(0)=0 |
| F4 | info | no change | checked |
| F5 | info | no change | checked |
| F6 | minor | applied (r4, r6) | Witt order sentence (r4); residue point-count reference [CP, Section 2], [BKLP] (r6) |
| F7 | info | no change | checked |
| F8 | info | no change | checked |
| F9 | info | no change | checked |
| F10 | info | no change | checked |
| F11 | info | no change | checked |
| F12 | info | no change | checked; the real-s wording is in r6 (A2) |
| F13 | info | no change | checked |
| F14 | info | no change | checked |
| F15 | minor | applied (r6) | [DM] (Digne–Michel) added to the references and cited in Remark 6.4 for the standard character values, with the q=2 case; Remark 3.2 already says [G] is odd-characteristic and Lemma 3.1 is proved in full |
| F16 | info | no change | checked |
| F17 | major | applied (r4) | (S+I)1 = 2^{N−1}1, S1 = (2^{N−1}−1)1 |
| F18 | minor | applied (r6) | adjacency convention and centred-indicator correspondence in §7 |
| F19 | minor | applied (r4, r6) | K6 sentence (r4); §7 states the representative S, not −S (r6) |
| F20 | info | no change | checked |
| F21 | minor | applied (r6) | §13 "as far as we know"; LAYER14 row qualified |
| F22 | major | applied (r4) | eig_Z/char_expand description |
| F23 | major | applied (r4) | factor-4 note; r6 fixes the stray tab in the same sentence (X\times X) |
| F24 | minor | applied (r6) | §8: N≥2 specialization of the family theorems, N=1 handled separately; `eigen_of_balanced` described as the forward implication |
| F25 | info | no change | checked |
| F26 | minor | applied (r4) | LAYER13_BLIND stage-6 table and STATEMENT_SHEET give the integral scope and the missing ‖h+‖²=‖g+‖² equality |
| F27 | major | applied (r4, r6) | §1/§9 per-check ranges (r4); SUPPLEMENT_ERRATA item 16 records the README "every identity used" overstatement |
| F28 | info | no change | checked |
| F29 | minor | partly applied | SUPPLEMENT_ERRATA 12 and 14 record the even_check docstring, the floating-point spectrum and the q=2 printed prediction; shipped scripts remain verbatim |
| F30 | info | no change | checked |
| F31 | info | no change | checked |
| F32 | minor | applied (r4, r6) | 765/630/135 in §8 (r4); NUMBERS.md the same (r6) |
| F33 | minor | partly applied | corrected exactq4 run deposited (records/repro/fix_exactq4.py, .log); SUPPLEMENT_ERRATA 11–12 record the hard-coded 65, the sat5fast docstring and the sat3fast_q2 docstring |
| F34 | minor | applied (r4) | "original computational nonexistence check" |
| F35 | minor | partly applied | SUPPLEMENT_ERRATA 14 records the printed booleans and unseeded splitcheck; nonzero exit added to the independent programme; shipped scripts verbatim |
| F36 | major | applied (r4) | deposit ships manifests, run_suite.sh, compare_outputs.py, per-machine logs and fix_exactq4 run |
| F37 | major | applied (r6) | REPRO §2 now cites the three `timings.txt` files (46 stages each: 910 / 215 / 180 s, each including its `vn_repro` stage 23 / 6 / 6 s) and the GAP paragraph no longer quotes the uncounted nine-minute figure |
| F38 | minor | applied (r4) | §11.2/REPRO wording: rerun vs replacement vs independent programme |
| F39 | info | no change | checked |
| F40 | minor | applied (r4) | seven-pair inventories in REPRO/NUMBERS/independent docstring |
| F41 | major | applied (r4) | deposit ships the complete pinned tree and the gate/tamper/battery harness |
| F42 | info | no change | checked |
| F43 | minor | applied (r6) | §11.3: unsupported "no information on Part II" clause replaced (no Part II final statement is among the certified); six declarations without a probe recorded (not itemised) |
| F44 | info | no change | checked |
| F45 | major | applied (r4–r6) | r3–r6 freeze files, round-3 dispositions (this section), LAYER14/15 reconciled to r3, §11.4 rewritten |
| F46 | major | applied (r6) | re-audit of all Astra round-3 items against the final text (this table); text fixes listed above |
| F47 | info | no change | checked |
| F48 | minor | applied (r6) | Theorem 1.6 cites the averaging operator of Remark 3.2 (was "Lemma 4.1, Section 3") |
| F49 | minor | applied (r6) | GATE C19 "odd N ≥ 3"; GATE and SCOUT inner vertical bars escaped; SCOUT duplicate C23 row removed |
| F50 | minor | applied (r4) | §12 concordance consistent with the gate |
| F51 | major | declined (no text change) | standard rows carry no novelty claim and the Theorem 1.7 multiplicities are an independent closed-form derivation (§1); the novelty wording was not cut further (house style) |
| F52 | minor | applied (r4) | [PW] read through its abstract and [CP]; wording qualified |
| F53 | minor | applied (r4) | Prop 7.4 wording: consistent in size, no identification claim |
| F54 | minor | applied (r6) | §13 opening rewritten (prose theorem, formal coordinate obstruction); precise [BL, Theorem 7.3] reference |
| F55 | minor | declined (no text change) | house format keeps artifact file names (`relhemi-v4-supplement.zip`); no revision-process language added |
| F56 | minor | declined (no text change) | the series house format keeps the verification record in the paper (§11–§12) |
| F57 | info | no change | checked |

## Round 4 — Fable 5.2 full review of the frozen r6 text

Frozen text r6: `PAPER.md` sha256 `13881050d1b8adad96d449b198d4f5486c8d351620ea8f55540d0c174ec19d8f`
(`records/frozen_revision_r6.txt`). Prompt `reviews/prompt_full_r6.txt` (full-remit review
prompt built from the r6 text by `reviews/reviews_build_prompt.py r6`); dispatch 2026-12-29
21:42Z; report `reviews/REVIEW_FABLE52_R6.md` (14 734 chars; verdict minor revision, 21 findings:
0 major, 18 minor, 3 informational; no error found in any numbered statement or proof) by
`claude-fable-5-2` (medium; log `reviews/log_r6_fable52.txt`, 511 s). All 21 findings are
dispositioned; the fixes are applied in r7 (`records/frozen_revision_r7.txt`).

| id | sev | disposition | what changed / disposition |
|---|---|---|---|
| F1 | info | no change | mathematics checked line by line; no issue |
| F2 | minor | applied | q=2 case of Theorem 1.7 moved to cited, not claimed ([T; NS]) in §1, §12, §13, GATE C7, SCOUT C7, LAYER15 row 7 |
| F3 | minor | applied | multiplicities: "independent derivation, not printed in [BL]", no novelty claim (§1, §12, §13, GATE C7, SCOUT, LAYER15) |
| F4 | minor | applied | Proposition 7.4 worded as an explicit description, relation to [CP, Theorem 3.3] not determined; [PW] recorded as read through abstract and [CP] only (§12, GATE C18, SCOUT, LAYER15 row 25). [PW] full text not accessible (publisher 403); the "until then" wording adopted |
| F5 | minor | applied | §7 final paragraph numbered Corollary 7.6 with a proof; the set T renamed Y; intriguing-set definition inline with reference [CPS]; gate row C26, SCOUT §5 addendum, STATEMENT_SHEET, LAYER14, LAYER15 |
| F6 | minor | applied | machine labels corrected (§11.2, REPRO §§1–3, compare_outputs.py + .txt: mA_out = local, mB_out = A, mC_out = B); duplicated determinism sentence deleted |
| F7 | minor | applied | §9 bullet: "exact" dropped for the eigvalsh spectrum of |S_4| (even_check), exact trace formulas named; the new exact 4032 certification cited |
| F8 | minor | applied | §9 new bullet describing relhemi.py, solve_rel.py, posctl.py, buildq4.py, defcheck_q4.py, mkmat.py, sat3fast_q2.py, even_construction.py (bent identity), even_check.py row-sum checks |
| F9 | minor | applied | §8/NUMBERS: 630/135 split stated as derived (630 = 56·45/4; 135 generators of Q(6,2) lie in Π); log attribution fixed |
| F10 | minor | applied | §11.2/REPRO: "independent" toned down (same coordinates, eigvalsh and HNF construction, shared idioms; own field tables only); exact_spectrum_4032.py added and run (exact identity, traces, Vandermonde multiplicities for (8,2) and (4,3), 27 s, EXACT_4032_ALL_OK) |
| F11 | minor | applied | layer records pinned to r7: LAYER14 pointer, LAYER15 pointer, §11.4 "r3 statements"; the three post-r3 edited numbered items listed; duplicated layer-13/stage-6 sentences in §11.4 removed |
| F12 | minor | applied | REVIEW_TRIAGE: round-3 totals recounted (89: 56 applied, 5 partly, 25 no change, 3 declined; Argon 4), round-2 totals recounted (53/3/20), contaminated round-1/2 Astra rows F29/F33/F35 restored to their own findings, stale "~1460 s" Fable F6 entry corrected |
| F13 | minor | applied | GATE: complete amendment log added (all post-freeze edits incl. C19 and C12) and scope updated; SCOUT §3 rewritten to the correct NONE-FOUND list (adds C9–C12, drops Remark 3.2 from NONE-FOUND, C7 wording updated) |
| F14 | minor | applied | §12/SCOUT §5 addendum: zbMATH Open searched (relative hemisystem 9, relative hemisystems 7, relative m-ovoid 3; none relevant), Semantic Scholar/Crossref citation counts for [BL]/[CP] read, citing-list safeguard declared unreliable; MathSciNet not searched |
| F15 | minor | applied (part) | bridge module: 47 and 42 reported separately in §8/§11.1/§11.3/NUMBERS; Bridge.lean docstring corrected (new commit 49bc185b, docstring only; battery re-run on it: gate/tamper/mutation/contradiction/ablation/linter identical; layer 8 heuristic stage 113/185 certified, 22 unresolved, 50 stmt-invalid vs 112/23/50 before); 34 of the 42 counted as rfl/Iff.rfl; the ψ–trace bridge not proved (the "ideally" part, disclosed as not formalised) |
| F16 | minor | applied | Remark 6.4: T-fixed vector described as f(bt)=λ(b) on G=BT (not the indicator of the B-coset); q=2 case explained (U=B, only trivial principal-series parameter); [DM] author corrected to F. Digne; locator given as the character table of SL(2,q) in [DM] (no chapter number; not verified) |
| F17 | minor | applied | §8: caveat that isE_of_weak, step_D, mul_mem_T are among the ten declarations without a mutant and both Part II finals are stmt-invalid; "no hypothesis beyond ..." reworded to "only geometric hypotheses ... (the function σ carries the ±1 and eigen-equation hypotheses)" |
| F18 | info | no change | inventory checked; LAYER14 "seven computed spectra" (was six) and the lost-backslash β fixed |
| F19 | minor | applied (part) | Cor 1.3 proof "all of O"; §11.2 garbled phrase fixed; §8 redundancy removed; Prop 5.2/5.3 proof summation variable c → u and grammar; blank line before the Theorem 1.7 table; "specialisation", "centred"; model names removed from §11.1/§11.4 (kept in the deposit records); character ε renamed η; §7 dummy k ∈ H renamed x. Not renamed: k (valency) vs k ∈ H across sections (local scope), G (function) vs Gram matrix wording, g0,g1 vs g_± (no statement affected) |
| F20 | minor | applied | §13 "the reduction is spot-checked in the finite cases of Section 9" |
| F21 | info | no change | attributions checked; accurate |

Round-4 totals: 21 findings; 18 minor, 3 informational; 0 major; dispositions: 16 applied, 2
applied (part), 3 no change. The r7 text is not re-reviewed.
