# LAYER13_BLIND — blind restatement of the numbered statements (PaperRelHemi), redone on r3

Text: the mathematical part of the frozen house text r3 (`PAPER.md`, sha256
`940c35ed5a0d0fa74691c72d3e141fc0912cd2716c82f859a0119386178a81a5`, `records/frozen_revision_r3.txt`;
the last reviewed revision) — Abstract, Sections 1–7 and 10 — extracted by `layer13/make_blind_text_r3.py`
to `layer13/blind_text_r3.md` (24 228 chars, 3 094 words): all proofs, Section 8 (Formal verification in
Lean), Section 9 (Computations), Sections 11–13, acknowledgements and references removed; sentences naming
the formalisation removed. Leak check: 0 occurrences of Lean names, `.lean` files, Lean/Mathlib/sorry, the
commit pin, `GATE`, `SCOUT`, `REPRO`, `records/`.

This is the redo of layer 13 requested after the hand-back (2026-12-29T20:50Z), on the last reviewed text
r3. The r1 run (`blind_text_r1.md`, `BLIND_RESTATEMENT_ARGON.raw.md`, `BLIND_LEAN_FABLE.raw.md`) is kept
in `layer13/` as history and is superseded by the r3 run below; r4 applies the round-3 review fixes and
changes no numbered statement.

Blind writer: `gpt-6.3-astra` (effort high; one of the layer-12 reviewing families), given only the blind
text with the instruction to restate every numbered statement (Problem, Theorem, Corollary, Proposition,
Lemma, Remark) as a self-contained LaTeX proposition with all hypotheses, quantifiers and clauses explicit,
add no results and no proofs, and list ambiguities. Prompt `layer13/prompt_blind_r3_astra.txt`; raw answer
`layer13/BLIND_RESTATEMENT_R3_ASTRA.raw.md` (36 352 chars, 176 s, 2026-12-29T20:52:28–20:55:24Z). It
produced 26 restatements (every numbered statement, Remark 3.2 included; the writer's enumeration in the
prompt omitted Remark 3.2 and it restated it anyway) plus an ambiguity list of 3 items.

## Comparison, item by item

| item | blind restatement | comparison with the printed r3 statement |
|---|---|---|
| Problem 1.1 | q even prime power, n≥2; Q⁻(4n−1,q) with a non-degenerate parabolic section Q; existence of R ⊂ Q⁻\Q with |R∩G|=½|G\Q| for every generator not in Q | identical in substance (the writer spells out the relative hemisystem definition; Q=Q(4n−2,q) named explicitly) — see A1 |
| Theorem 1.2 | q even, N≥1 odd: no relative hemisystem; equivalently Q⁻(4n−1,q) none for every even q, n≥1 | identical |
| Corollary 1.3 | (1) every prime power q, n≥1: no nontrivial relative m-ovoid of Q⁻(4n−1,q); nontrivial = neither empty nor all of E\Q; (2) N≥2: relative hemisystem iff q and N both even | identical |
| Theorem 1.4 | all definitions of §2 pulled in (Q_N, B, Tr, X, δ, a0, β, S_q); y∈ℤ^X, S_qy=−(q^N+1)y ⇒ ‖y‖²≡0 mod q+1 | identical |
| Corollary 1.5 | q even, N even: two relative hemisystems meet in ≡0 mod q+1; collineation clause; parenthetical ι case (|R∩R^ι|=0 is [CP, Cor. 2.6]) | identical |
| Theorem 1.6 | (restatement of Proposition 5.2) T of Lemma 4.1, P the restriction of Π_T onto T-invariants, D=diag(ψ(c_0a_0(w))); D(S_q+I)D=q^{N−1}(I−(q+1)P) | identical |
| Theorem 1.7 | q even, N≥2; k=(q^N+1)(q^{N−1}−1); the four eigenvalues with the same multiplicity formulas; the two summands of the second multiplicity as the ι-odd/even parts; q=2 sentence | identical (table and all formulas match) |
| Proposition 2.1 | q even, N≥1; O=E\Q, A collinearity matrix; R⊆O relative hemisystem iff σ=2·1_R−1 satisfies Aσ=−(q^N+1)σ | identical |
| Proposition 2.2 | A commutes with ι; on ι-odd functions acts as S_q, on ι-even as |S_q| | identical |
| Lemma 2.3 | |X|=q^N(q^N−1)/2; |S_q| has constant row sums k=(q^N+1)(q^{N−1}−1) | identical |
| Lemma 3.1 | (1) ω representation with ω(g)^⊤=ω(g^{−1}); (2) ω(n(x)) multiplication by ψ(xQ_N(w)); (3) matrix formula for c≠0 | identical |
| Remark 3.2 | ω char-2 analogue of the Weil representation (dual pair SL(2,q)×O⁺(2N,q)), [G] odd characteristic, nothing beyond Lemma 3.1; Π_T symmetric idempotent, ω(t)Π_T=Π_T, im Π_T the invariant functions | identical in content |
| Lemma 4.1 | c0 with Tr c0=1, κ_r=c0+r+r² (Tr=1, ≠0), t_r formula; T={I}∪{t_r} subgroup of order q+1; n(1)tn(1)=t^{−1}; free on nonzero row vectors | identical |
| Lemma 4.2 | s_r formula; T_s={diag(a,a^{−1}) with lower entry a+a^{−1}} subgroup of order q−1; n(1)tn(1)=t^{−1} | identical |
| Lemma 5.1 | both character-sum identities and ψ((r+r²)a_0(w))=ψ(r²(Q_N(w)+δ)); adds the Iverson-bracket definition | identical |
| Proposition 5.2 | P restriction of Π_T to ℂ^X maps ℂ^X to itself, symmetric idempotent, D(S_q+I)D=q^{N−1}(I−(q+1)P) | identical |
| Proposition 5.3 | P_s restriction of Π_{T_s}, symmetric idempotent, |S_q|+I=(2/q)J+q^{N−1}I−(q−1)q^{N−1}P_s | identical |
| Corollary 6.1 | L={y∈ℤ^X: S_qy=−(q^N+1)y}; ⟨y,y′⟩≡0 mod q+1; Gram matrix divisible by q+1 | identical |
| Remark 6.2 | K_t=q^Nω(t) is q^N times an isometry; ⟨s,K_ts⟩≤q^N‖s‖²; q(|S_q|+I)=2J−ΣK_{s_r}; pairing gives the inequality and s=0 | identical in content — see A2 |
| Proposition 6.3 | y↦F(Dy) bijection onto Δ-equivariant functions; vanishes on rank ≤1; Δ free on rank 2; dimension (q^N−1)(q^N−q)/(2(q+1)) | identical |
| Remark 6.4 | representation-theoretic description: free action, regular-rep multiple, ε-isotypic part, q/2 cuspidal representations, character values, dimension q(q−1)/2, trivial/Steinberg/principal series facts, dimension formula q/2·(q^N−1)(q^{N−1}−1)/(q+1), the μ_{q+1} sentence | identical in content — see A3 |
| Proposition 7.1 | y∈ℝ^{X_N}: Sy=−(2^N+1)y iff the zero extension lies in E_N⁻ | identical |
| Lemma 7.2 | splitting lemma with V_N=H⊥V_{N−1}; h_−∈E_{N−1}⁻, ‖h_+‖²=‖g_+‖², 2‖f‖²=3‖g_+‖²+‖h_−‖² | identical |
| Theorem 7.3 | integer-valued f∈E_N⁻ ⇒ 3 | ‖f‖² | identical |
| Proposition 7.4 | even N, θ F_2-linear with θ²+θ+I=0 (companion-matrix blocks exist); f=(−1)^{u·θ(u*)}1_{X_N}∈E_N⁻; hence a relative hemisystem for every even N≥2 | identical |
| Corollary 7.5 | odd N≥3: no regular graph of valency 2^{2N−2}+2^{N−2} in the switching class of Ω_N⁻; N=5: no srg(496,264,144,136) and no srg(496,231,102,112) | identical |

All 26 numbered statements of the r3 text are restated faithfully; there is no DIFFERENCE.

The r7 text adds Corollary 7.6, which is not in the r3 blind text and was not part of this blind
comparison, and revises after r3 the wording of three numbered items (Remark 6.4 in r4 and r6,
Remark 6.2 in r6, Theorem 1.6 in r6) without changing their mathematical content; the blind
comparison is claimed for the r3 statements only.

## Ambiguities returned and their disposition

- **A1 — Problem 1.1, quantification over (q,n).** The question is existential ("do relative hemisystems
  ... exist?") and does not name the quantifier over the pair. The paper answers it uniformly in the
  negative (Theorem 1.2 for every even q and every n≥1), which settles every reading; no statement
  change. **Resolved in r6: text unchanged.**
- **A2 — Remark 6.2, scalar field of s.** The inequalities ⟨s,K_ts⟩≤q^N‖s‖² are written for real s while
  the surrounding representation is over ℂ. |S_q| is a real symmetric matrix and −(q^N+1) is real, so the
  real and imaginary parts of a complex eigenvector are real eigenvectors and the argument gives s=0 for
  complex s as well; the blind writer's ℝ^{X} reading is the intended one. No statement change. **Resolved in r6: Remark 6.2 now opens "It suffices to consider real $s$, extended by zero to $V$: as $|S_q|$ is a real symmetric matrix, the real and imaginary parts of a complex eigenvector are eigenvectors of $|S_q|$ again."**
- **A3 — Remark 6.4, "F carries the eigenvectors".** Proposition 6.3 is stated for the twisted vector
  Dy, and §10 item 2 also writes F(Dy); the remark's final sentence reads correctly with "the twisted
  eigenvectors Dy". A wording point in a remark, no statement change. **Resolved in r6: the final sentence of Remark 6.4 now reads "$\mathcal{F}$ carries the twisted eigenvectors $Dy$ (Proposition 6.3) to functions ...".**

## Stage 6 — blind Lean restatement of the formalised statements

Input: the same r3 blind text. Prompt `layer13/prompt_blind_lean_r3_fable.txt`: write Lean 4 statements
for Theorem 1.4, Theorem 1.2 (eigenvector form, general even q), Proposition 2.1, Proposition 7.1,
Lemma 7.2, Theorem 7.3, and Theorem 1.2 for q=2 (family form), with own `Blind…` definitions and
`:= by sorry` bodies. Writer: `claude-fable-5-2` (medium; one of the reviewing families; read only the
blind text); raw reply `layer13/BLIND_LEAN_R3_FABLE.raw.md` (6 249 chars, 102 s,
2026-12-29T20:52:28–20:54:10Z). The draft is a statement draft only, compared by inspection.

Type-check attempt on the pinned tree (commit `4ea35259`, file removed afterwards; log
`layer13/blind_lean_r3_typecheck.log`): one elaboration error, in the auxiliary definition `BlindTr`
(`Algebra.trace` needs an `Algebra (ZMod 2) F` instance; line 20), and the seven theorem statements reach
`sorry` (7 `sorry` warnings). Not repaired: the draft is not type-checked, as in r1; the error is in the
trace abbreviation, not in the statements.

Pairing and comparison (by inspection against `lean/`, commit `4ea35259f40053e133b539185c778a0ef81ac6e4`;
no compiled comparison file):

| blind | item | real declaration(s) | difference |
|---|---|---|---|
| blind_1 | Theorem 1.4 with explicit S_q, δ, a0 | `RelHemiQ.main_div` (on z vanishing off X with `Mker` eigen-equation, Mker = q·D(S_q+I)D, ψ(c0)=−1) | equivalent formulation: z=Dy and ψδ=−1↔Trδ=1 give the printed statement (same correspondence as §8); no content difference |
| blind_2 | Theorem 1.2 eigenvector form: no ±1 σ on O with Aσ=−(q^N+1)σ | `RelHemiQ.no_relhemi_eigenvector_q` (coordinates (w,a,b), b=1, `inO`/`AdjQ`; ψδ=−1 for Trδ=1) | equivalent (same model, `inO` is b=1) |
| blind_3 | Proposition 2.1 abstract criterion, Finset family, σ:α→ℝ, g0,g1∈ℕ, h2 as card=0 | `RelHemi.eigen_of_balanced` (indexed family, S, adj irreflexive, G i⊆S, σ:α→ℤ) | equivalent for the printed statement (σ=2·1_R−1 is integer-valued): the blind version is real-valued, more general than the Lean integer version; h2 card=0 equals Lean's ∀i ¬; the writer's `-- AMBIGUOUS` (σ integer vs real; indexed family) is dispositioned as no statement change |
| blind_4 | Proposition 7.1 (both directions Sy=−(2^N+1)y ↔ extension in E_N⁻) | `RelHemi.isE_of_weak` (the direction S y equation on X ⇒ IsE), used in `no_pm_one_eigenvector` | REAL: the Lean core states only the direction needed for the proof; the converse is not formalised. The printed proposition is an iff; §8 lists it as not fully formalised |
| blind_5a | Lemma 7.2 in the shifted form V_{N+1}=H⊥V_N (clauses h_−∈E_N⁻, ‖h_+‖²=‖g_+‖², 2‖f‖²=3‖g_+‖²+‖h_−‖²) | `RelHemi.step_D`, `RelHemi.step_norm` | equivalent in content for the integral setting: Lean gives the sliced-space membership (`step_D`) and the final norm identity (`step_norm`), not a separate equality ‖h_+‖²=‖g_+‖² over ℝ |
| blind_5b | Theorem 7.3 for integer-valued f: 3 | ‖f‖² | `RelHemi.three_dvd_nsq` (ℤ-valued f: 3 ∣ nsq f) | identical |
| blind_6 | Theorem 1.2 q=2 family form with G a finset of finsets of O, g0=(2^N+1)g1, g1>0, h0/h1/h2, no R meeting every member in half | `RelHemi.no_relative_hemisystem` (indexed family ι→Finset (P N), hG⊆inO, g1>0, h0/h1/h2, R, hR) | equivalent (Finset family vs indexed family, ℕ vs ℤ); the writer's `-- AMBIGUOUS` on whether the generator counts should be the explicit products is dispositioned as intended (the paper takes them as hypotheses, §8) |

Summary: 6 pairs agree (blind_1, blind_2, blind_3, blind_5a, blind_5b, blind_6), and blind_4 is
stronger than the Lean core because the Lean core formalises only the direction of Proposition 7.1 needed
for the proof; §8 lists the two directions as not both formalised (the Lean lemma `isE_of_weak` is its
direction). No blind statement contradicts the Lean declarations. Changes from the r1 stage-6 draft:
`blind_3` is now real-valued (the r1 draft was ℤ-valued) and `blind_5b` is now stated directly for an
integer-valued f (the r1 draft used a real-valued f with integer values).

## Limits

The blind writers' "read only the blind text" is self-reported; their tool history is not auditable here.
The prose restatement was made on r3 (the frozen reviewed text; no reconciliation to a later text is
claimed); the r4 text applies the round-3 review fixes, the r5 text changes only the verification
paragraph that reports this redo, and the r6 text applies the three ambiguity resolutions (the
wording of Remarks 6.2 and 6.4; Problem 1.1 unchanged), no change of statement content; the r7
text adds Corollary 7.6 and edits the wording of Remark 6.4, Remark 6.2 and Theorem 1.6 after
r3 (the correction $S\mathbf 1=(2^{N-1}-1)\mathbf 1$ of r4 included), none of which is in the r3
blind text or claimed as blind-compared. The stage-6 draft was not type-checked
(one elaboration error in the trace abbreviation, seven `sorry` warnings) and its comparison is by
inspection by the same agent that ran the dispatch; both writers are layer-12 review families (not
independent of the review rounds).
