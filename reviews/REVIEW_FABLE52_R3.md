**Verdict: minor revision** — I found no error in Theorems 1.2, 1.4, 1.6, 1.7 or their proofs, but the verification record is misdescribed in several places, one displayed equation in §7 is wrong, and the text, the triage and the layer records disagree with one another.

**F1 (major) — §11.1, §11.4, title line.** "reviewed by four automated review families … on frozen revisions r1, r2 and r3" is not supported: `REVIEW_TRIAGE.md` contains rounds 1 and 2 only, and §11.4 itself says only "Review round 1: four families." The other layers are also stale relative to the pinned r3:
- `LAYER13_BLIND.md` was made on r1 and reconciled to r2 only ("agree with the r2 wording"), not "r2/r3" as §11.1 says.
- `LAYER14.md` and `LAYER15_CLAIMS.md` audit r2.
- r3 changed numbered material: the Seidel sign convention and the proof of Corollary 7.5, the statement of Theorem 1.6, the proof of Corollary 1.3.
- LAYER14 certified Corollary 7.5 "identical" on r2, the revision with the sign error, so that audit demonstrably does not detect such errors.

Fix: state exactly which revision each layer covered, re-run or re-reconcile layers 13–15 on r3, and delete the r3 review claim (or deposit that round). Drop "Final version" until then.

**F2 (minor) — §7, last paragraph.** "$S\mathbf 1=2^{N-1}\mathbf 1$ is an eigenvector for the other eigenvalue $2^{N-1}-1$" is wrong as displayed and contradicts itself. The character sum $\sum_{v\in X_N}(-1)^{B(w,v)}=2^{N-1}$ includes $v=w$, so $(S+I)\mathbf 1=2^{N-1}\mathbf 1$ and $S\mathbf 1=(2^{N-1}-1)\mathbf 1$. The opening "Indeed" also does not follow from the preceding sentence about the open srg question. Fix the display and start a new paragraph.

**F3 (minor) — §8, bullet `Q/Geometry`.** "(`eig_Z`; this contains Propositions 2.2 and 5.2)" contradicts "What is not formalised" in the same section, which lists Proposition 5.2 as stated and the full ι-decomposition of Proposition 2.2. The Lean statement of `eig_Z` is only the transformed eigen-equation for $Z_c$. The triage (round 2, Fable F4, Astra F18) records this as applied; it is not. Likewise the Part I bullet says "`Seidel`: Proposition 7.1" although only `isE_of_weak` (one direction) exists. Fix: "the consequence of Propositions 2.2 and 5.2 needed for the proof" and "one direction of Proposition 7.1".

**F4 (minor) — `REVIEW_TRIAGE.md`, round 2 totals and dispositions.** "68 applied, 6 partly applied, 2 declined" does not match the tables. By my count: 53 applied, 3 part, 20 "no change", no stand-alone decline. Several dispositions marked "applied" are absent from the text under review:
- round 2 Fable F2: "§11.4 says … round 2 run on r2, round 3 on r3" — not there.
- Fable F1: "$\Gamma_y$ defined by adjacency…" — $\Gamma_y$ is used in §7 but never defined.
- Astra F20: the "$Z_{c_0}=2Dy$ factor-4 note" — absent.
- Astra F16: the $NO^+$ adjacency convention — absent.
- Astra F5: counts reference "in the proof" of Proposition 2.1 — absent there (present in §8).
- Fable F6: "standard-fact rows labelled", "C21/C22 noted as record rows" — absent in §12.
- Astra F39 / Fable F13: "REPRO … ~1460 s local total" — absent in `REPRO.md`.

Fix: recount, and either apply the dispositions or mark them not applied.

**F5 (minor) — `LAYER14.md` versus §8 and `STATEMENT_SHEET.md`.** LAYER14 still reports Lean coverage that §8 denies, each marked "identical":
- Proposition 5.2: "Lean `eig_Z`, `char_expand`".
- Proposition 5.3: "Lean `even_zero`, `kern_spl`".
- Proposition 7.1: "Lean `isE_of_weak`" (only one direction exists).
- Lemma 2.3: lists `nbr_sum`, which §8 says is not the valency.
- Lemma 4.2: "`spl_det`, `act_bijective`", and "even_check verifies" — `even_check.py` checks neither closure nor inversion of $T_{\mathrm s}$.

Triage round 1 (Astra F13) claims LAYER14 was adjusted. Fix: align it with the statement sheet.

**F6 (minor) — `REPRO.md` §2 timing, §5; `GATE.md` C21.**
- The local suite is "46 commands, ≈ 910 s", with slowest stages 364, 317 and 45 s. The 46 commands include `vn_repro.py`, whose M = 5 HNF "takes about 9 minutes". 726 s + 540 s exceeds 910 s, and `vn_repro` is not listed as the slowest stage. The accounting is inconsistent.
- REPRO §5 says "three independent machines" and GATE C21 "two independent machines". The paper correctly says the machines share `python-flint`/`ortools` and test determinism only.

Fix both records. Also delete the duplicated sentence in §11.2 ("the three reproduction machines share … library independence" appears twice, and says "two-machine part").

**F7 (minor) — §11.2, independence of `indep_relhemi.py`.** The text discloses shared libraries and coordinates. It does not disclose that Part B computes the saturated kernel by the identical construction used in `new_checks.py` and `vn_repro.py` (rows of the HNF transform $U$ where $UA^{\top}$ vanishes), although triage round 1 (Opus F5) says this was stated. For (4,3) the full-graph spectrum rests on this single program, `eigvalsh` only, no trace check, and the author's `spectrum_from_points.py` never ran (4,3). The exact block checks (`torus_check` rank 378, `even_check` spectrum of $|S_4|$) do support it. Fix: state the shared method, and say in §9 that the (4,3) full spectrum is floating-point from one program, corroborated blockwise by the exact checks. The script docstring still lists six pairs while `main` runs seven.

**F8 (minor) — §1, "Formal verification and checks".** "The matrix identities of Sections 5–7 were checked … for $(q,N)\in\{(2,2),(2,3),(4,2),(4,3),(8,2)\}$" overstates. Proposition 5.3 was run for four pairs (not (2,2)). The §7 identities are $q=2$ only: `splitcheck` M = 3, 4; `even_construction` N = 2, 4, 6. Fix: say which identity was checked for which pairs.

**F9 (minor) — §9 versus the code.** §9 does not describe several checks that the code runs and that §11.2 and §11.5 refer to: `solve_rel.py` (CP-SAT on $\mathcal{Q}^-(7,2)$, $\mathcal{Q}^-(9,2)$), `posctl.py`, `relhemi.py`, `even_construction.py`, `splitcheck.py`, `sat3fast_q2.py`. §11.5 speaks of "The CP-SAT runs of Section 9", which §9 never lists. Further:
- "Independent recomputation (scripts in `code/v4_checks`)" and "further independent checks" describe the author's own scripts in the same form; call them a second computation.
- "the same interleaved form" has no antecedent: §2 uses $(u,u^*)$, not interleaved.
- §11.5 mentions "Two errata", while the triage cites `SUPPLEMENT_ERRATA.md` §§11–15 (the `posctl` docstring "confirm the full A_O model by lifting" is not implemented; README "1105 lines"; README AI note). List them all, or say "among others".

**F10 (minor) — Theorem 1.6 statement.** "the averaging operator $\Pi_T$ of Lemma 4.1, Section 3" is a garbled reference: $\Pi_T$ is defined in Remark 3.2 and $T$ in Lemma 4.1. Fix the reference.

**F11 (minor) — §7, "Equivalent forms".**
- "for $N=2$ it is $K_6$ or its complement": at the stated valency $2^{2}+2^{0}=5$ it is $K_6$ only; the complement is the (empty) collinearity graph on $\mathcal R$.
- "strongly regular)..": double full stop.
- $\Gamma_y$ undefined (see F4).
- "For $N\ge2$, the quadratic forms of minus type…": the restriction $N\ge2$ is unexplained.

**F12 (minor) — §12 and `GATE.md`/`SCOUT.md`, scoping.**
- GATE framing decision 2 lists Remark 3.2 among the `NONE-FOUND` rows, while verdict C24 is `EXISTS-PARTIAL`.
- SCOUT §3 says the new claims are "exactly the `NONE-FOUND` rows" and then lists C7, C18, C19 (all `EXISTS-PARTIAL`). Its §1 table carries C23 twice.
- The "frozen" claim sheet was edited after round 1 (recorded) and again after round 2 (C10/C11 Lean columns, framing decision 2 — no concordance entry).
- §12 presents C10–C12, C16, C23 as "not located in the sources checked". These are textbook facts: $|X|$, the nonsplit torus of $\mathrm{SL}(2,q)$, character sums, and the $\mathrm{SL}_2\times\mathrm{O}(V)$ Weil representation on an even-dimensional quadratic space with its partial-Fourier (mixed) model. The keyword search did not target them. Label them standard and remove them from any novelty reading.
- C21 and C22 are record rows, not prior-art claims.
- Proposition 7.4 is called both a new "explicit formula" and "a specialisation of the $\mathbb{F}_{q^2}$-construction" of [CP]. Decide which; the specialisation claim is not checked anywhere in the record.

**F13 (minor) — §12, search adequacy; Corollary 1.3(2).**
- OpenAlex returns one work citing [CP] (2019), namely [BL]. That list is evidently incomplete, yet "the citing lists of both were read in full" is offered as the safeguard against differing terminology. For a claim to settle a published open problem, run zbMATH/MathSciNet and a second citation index before submission. The limits are disclosed, so this is a request, not a misstatement.
- [PW] is a source for the sufficiency half of Corollary 1.3(2) ($N=2$, even $q\ge4$), yet was "read through its abstract and [CP], not in full text". Read it and cite the theorem number.
- "arXiv:2511.15280 … carries a disclaimer" is unexplained.

**F14 (minor) — §11.4, blind restatement.** "all restatements agree with the printed statements, and the ambiguity list … was empty" needs qualifying. The restatement was of r1. The blind writer reported "25 numbered statements" against 26. Its Corollary 7.5 reads "odd $N\ge1$" against printed "odd $N\ge3$". The stage-6 Lean draft was not type-checked, was compared "by inspection by the same agent", and differs on Proposition 7.1 (iff versus one direction). Say so in §11.4, not only in the deposit.

**F15 (minor) — presentation and house format.**
- "layer-10", "layers 1–9", "layer 11", "layer 12" and so on are used throughout §8 and §11 and never defined in the paper.
- §11.3 has a corrupted formula "$H	o\mathrm{False}$" (for `\to`). `LAYER14.md` has "$eta(w,w')$", and `REPRO.md` has doubled backslashes.
- The Theorem 1.7 table lacks a blank line before it.
- Corollary 1.3's proof uses $\mathcal{O}$ before §2 defines it.
- Symbol overload remains: $M$ (incidence matrix, $N\times2$ matrix, $D(S_q+I)D$ in §8–§9); $G$ ($\mathcal F z$ and the Lean family); $k$ (valency and element of $H$); $\varepsilon\in\mathbb F_2$ versus the character $\epsilon$ of $\Delta$; $T_0$ versus $t_0$.
- Version-like tokens remain in the paper: "`relhemi-v4-supplement.zip`", "`code/v4_checks`", "r1/r2/r3". The triage claims an exemption; confirm it.
- The supplement README names an AI product and words the responsibility statement differently from the paper's paragraph.
- `STATEMENT_SHEET.md` (Theorem 1.7: "six pairs") and `NUMBERS.md` ("six cases above" under a seven-row table) are stale. The `NUMBERS.md` provenance for the (4,3) full spectrum cites `logs/general_q`, `exactq4` and `buildq4_3.log`, none of which contains it.

**F16 (informational) — §8, §11.3, interpretation of the Lean core.** The statements in `lean_statements_full.txt` match the paper's descriptions of `main_div`, `no_relhemi_eigenvector_q`, `no_relative_hemisystem_q` and the q = 2 finals. The paper discloses the limits accurately: generator counts as hypotheses, checked only for $\mathcal{Q}^-(7,2)$; 42 bridges that are essentially `rfl`; satisfiability probes that give no information on Part II. Two things to add in §8:
- $\psi$ is defined through the Artin–Schreier subgroup, and its identification with $(-1)^{\mathrm{Tr}}$ (F3) is not formalised.
- `M2`, `T`, `act` are ad hoc structures, so the reading "collinearity graph of $\mathcal{Q}^-(2N+1,K)\setminus\mathcal{Q}$" is by inspection only.

**F17 (informational) — timeline and unverifiable records.**
- By the deposit's own timestamps the run from claim freeze (18:27Z) to the round-2 reports (20:07Z) took about 100 minutes: gate, r1 text, battery, two review rounds, 147 triaged findings, hardening and re-run of the independent program. The prior-art search including "full texts read" took 24 minutes.
- The statement "The author … checked each numbered statement against its informal counterpart by hand" should be dated relative to r3.
- I could not inspect `SUPPLEMENT_ERRATA.md`, `records/frozen_revision_r3.txt`, `fix_exactq4.py`/log, `lean_vs_supplement.txt` or the `namecheck` log. Claims resting on them are taken on trust.

**Checked, no issue:**
- (A) Line-by-line: Propositions 2.1, 2.2; Lemma 2.3 ($|X|$, $k$, including $N=1$); Lemma 3.1 (1)–(3) (substitution, $ad+bc=1$); Lemma 4.1 ($t_r$ shape, determinant, $T=T_0$, $n(1)$-inversion, freeness); Lemma 4.2; Lemma 5.1; Proposition 5.2 (signs, cancellation of $\psi(r^2\delta)$, factor $q^{N-1}$); Proposition 5.3; Remark 6.2; Theorem 1.4; Corollaries 6.1, 1.5; Theorem 1.2 (including $N=1$ and $q=2$, where $P_{\mathrm s}=I$); Theorem 1.7 ($\mathrm{tr}\,P$, $\mathrm{tr}\,P_{\mathrm s}$, all three multiplicities, the $q=2$ sentence); Proposition 6.3 ($\nu$, rank ≤ 1 vanishing, dimension); Remark 6.4 counts; Proposition 7.1; Lemma 7.2 (all four equations, supports, norm identity); Theorem 7.3 (base $E_0^-=0$); Proposition 7.4; the valency and srg parameters $(496,231,102,112)$/$(496,264,144,136)$ of Corollary 7.5; Corollary 1.3.
- (B, D) Every number in §9 and Theorem 1.7 against the shipped logs and `NUMBERS.md` (spectra for all seven pairs, ranks 1, 7, 18, 378, 196, Smith factors, 10/22/46/76, 765/45/5, 1020/85/1105, 22950); `torus_check`, `even_check`, `spectrum_from_points`, `new_checks`, `direct_check`, `defcheck_q4`, `sat5fast` implement the stated checks; the `exactq4` and `sat3fast` errata are disclosed.
- (C) 76/76 hashes; gate 47 + 42 = 89; tamper 8/8; every battery figure in §11.3 matches the battery report; triage round-1 totals reconcile.
- (D) The 26 numbered statements have unique numbers and the cross-references resolve, apart from F10.
- (E) §12's `NONE-FOUND`/`EXISTS-PARTIAL` row lists match the gate verdict table; the attributions to [BL, Thms 7.3, 7.5], [CP, Thm 2.4, Cor 2.6, Rem 3.5, Prop 4.3], [BNS §7.1] agree with the search log's quotations.
- (F) Abstract within length, no citations or displays; all references are cited.
- (G) §13 states the limits plainly, including the unrefereed companion preprints.