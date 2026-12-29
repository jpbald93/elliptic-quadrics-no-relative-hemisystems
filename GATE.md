---
paper: PaperRelHemi
gate_version: 1
claims_frozen_at: 2026-12-29T18:27:00Z
prior_art_started_at: 2026-12-29T18:27:00Z
prior_art_finished_at: 2026-12-29T18:51:00Z
formalization_started_at: 2026-12-29T19:05:00Z
decision: GO
---

# GATE — Elliptic quadrics Q⁻(4n−1, q) have no relative hemisystems

**Input.** Josh Bald, *Elliptic quadrics Q⁻(4n−1,q) have no relative hemisystems*, Draft v4,
29 December 2026: `relhemi-Q4n-1-q-paper-draft-v4.pdf` (sha256 `363e3e59…48eea`, 351 KB),
`relhemi-Q4n-1-q-paper-draft-v4.tex` (sha256 `bafc3fb3…d22eb`, 50 KB) and
`relhemi-v4-supplement.zip` (sha256 `9e3056fc…cb19b`, 456 KB, 77 files, 76 lines in
`SHA256SUMS`, all 76 verified on a fresh unpack). Fresh unpack: `input/supplement_unpack/relhemi-v4/`;
task #62, `AFM/PaperRelHemi/`.

**Timing disclosure.** The Lean development is **the author's**, shipped inside the v4 supplement
(13 files in `RelHemi/` plus `RelHemi.lean` and `Check.lean`, 2587 lines); it predates this gate.
No new `.lean` file was written before this gate: the AFM formalization work (Layer 10 bridge,
battery harness, pins) starts after `prior_art_finished_at` (`formalization_started_at` records
that moment). The claim sheet was fixed from the v4 statement list at 18:27Z, before the searches began and before any edit of the paper text,
before the reproduction runs and before any review. The author's search of 28–29 December 2026
(supplement README, "Changes in v4") was re-run and extended on 29 December 2026
(`SCOUT.md`, raw responses in `scout_raw/`); "not found" means not found in the sources
searched (`SCOUT.md` §4).

**Scope.** Rows follow the numbered statements of Draft v4 in printed order: Problem 1.1,
Theorem 1.2, Corollary 1.3, Theorem 1.4, Corollary 1.5, Theorem 1.6, Theorem 1.7,
Proposition 2.1, Proposition 2.2, Lemma 2.3, Lemma 3.1, Remark 3.2, Lemmas 4.1–4.2, Lemma 5.1,
Propositions 5.2–5.3, Corollary 6.1, Remark 6.2, Proposition 6.3, Remark 6.4, Proposition 7.1,
Lemma 7.2 (Splitting lemma), Theorem 7.3, Proposition 7.4, Corollary 7.5, the Lean statements
of §8, the computations of §9 and the search record; Corollary 7.6 was added in r7 (row C26).
Rows C23–C25 were added in the round-1 concordance and C26 after the round-4 review; every
post-freeze edit to the sheet is listed in the amendment log at the end of this record.

## Claim sheet (frozen at `claims_frozen_at`)

| id | claim (with hypotheses) | Lean name (planned) | relies on |
|----|--------------------------|---------------------|-----------|
| C1 | **Theorem 1.2.** Let q be even and N ≥ 1 odd. Then Q⁻(2N+1,q) has no relative hemisystem (w.r.t. a non-degenerate parabolic hyperplane section Q(2N,q)); equivalently Q⁻(4n−1,q) has none for any even q, any n ≥ 1. Answers Bamberg–Lansdown Problem 7.7 negatively. | `RelHemiQ.no_relative_hemisystem_q` (all even q, generator counts as hypotheses), `RelHemiQ.no_relhemi_eigenvector_q`; `RelHemi.no_relative_hemisystem`, `RelHemi.no_relhemi_eigenvector` (q = 2) | C3, C6, C8, C9, C10, C12, C13, C14, C23, C24 |
| C2 | **Corollary 1.3.** (1) For every prime power q and n ≥ 1, Q⁻(4n−1,q) has no nontrivial relative m-ovoid. (2) For N ≥ 2, Q⁻(2N+1,q) has a relative hemisystem iff q and N are both even. | — (prose; rests on C1) | [CP] Theorem 2.4; [PW]; [CP] §3; C1 |
| C3 | **Theorem 1.4 (key divisibility).** q even, N ≥ 1: every y ∈ ℤ^X with S_q y = −(q^N+1)y satisfies ‖y‖² ≡ 0 (mod q+1); X = {w ∈ F_q^{2N} : Tr Q_N(w) = 1}. | `RelHemiQ.main_div`; q = 2: `RelHemi.three_dvd_nsq`, `RelHemi.no_pm_one_eigenvector` | C6, C8–C11 |
| C4 | **Corollary 1.5.** q even, N even: two relative hemisystems w.r.t. the same Q meet in a multiple of q+1 points; every collineation g fixing Q has \|R ∩ R^g\| ≡ 0 (mod q+1). | — (prose; rests on C3) | C3, C5, C10; [CP] Corollary 2.6 (special case τ) |
| C5 | **Corollary 6.1.** L = {y ∈ ℤ^X : S_q y = −(q^N+1)y}: ⟨y,y′⟩ ≡ 0 (mod q+1) for all y, y′ ∈ L; Gram matrix of every ℤ-basis of L is divisible by q+1. | — (prose; rests on C3) | C3 |
| C6 | **Theorem 1.6 (key identity).** q even, N ≥ 1; P the restriction of Π_T (T nonsplit torus of order q+1) to ℂ^X, D = diag(ψ(c₀a₀(w))): D(S_q+I)D = q^{N−1}(I − (q+1)P). | `RelHemiQ.eig_Z`, `RelHemiQ.char_expand` | C8–C11 |
| C7 | **Theorem 1.7 (spectrum).** q even, N ≥ 2: collinearity graph on Q⁻(2N+1,q)∖Q(2N,q) is regular of valency k = (q^N+1)(q^{N−1}−1) with eigenvalues k (mult 1), q^{N−1}−1 (mult q(q^{2N}−1)/(2(q+1)) + (q−2)(q^{2N}−1)/(2(q−1))), 2q^{N−1}−q^N−1 (mult (q^N−1)(q^N−q+2)/(2(q−1)) − 1), −(q^N+1) (mult (q^N−1)(q^N−q)/(2(q+1))). | — (not formalised) | C6, C8, C11; [BL] Theorem 7.3 for q > 2; [T; NS] for q = 2 |
| C8 | **Proposition 2.1.** R ⊆ O is a relative hemisystem iff σ = 2·1_R − 1 satisfies Aσ = −(q^N+1)σ. | — (prose) | classical generator counts g₀ = (q^N+1)g₁ |
| C9 | **Proposition 2.2.** A commutes with ι; on ι-odd functions σ(w,a₀(w)+ε) = (−1)^ε y(w) it acts as S_q on y, on ι-even functions σ(w,a₀(w)+ε) = s(w) it acts as \|S_q\| on s. | `RelHemiQ.eig_Z` (transformed eigen-equation) | |
| C10 | **Lemma 2.3.** \|X\| = q^N(q^N−1)/2 and \|S_q\| has constant row sums k = (q^N+1)(q^{N−1}−1). | `RelHemiQ.sum_ψ_Q`, `RelHemiQ.card_X_two` (the \|X\| part; row sums/valency not formalised — `nbr_sum` is only a fibre-sum identity) | |
| C11 | **Lemmas 4.1–4.2 (tori T and T_s).** T = {I} ∪ {t_r} (t_r = κ_r^{-1}[[r²,c₀²],[1,r²+1]], κ_r = c₀+r+r², Tr c₀=1) is a subgroup of SL(2,q) of order q+1, inverted by n(1), acting freely on nonzero row vectors; T_s = {[[a,0],[a+a^{-1},a^{-1}]]} is a subgroup of order q−1 inverted by n(1). | `RelHemiQ.T_eq`, `RelHemiQ.card_T`, `RelHemiQ.act_inj`, `RelHemiQ.inv_mem_T`; `RelHemiQ.spl_det`, `RelHemiQ.act_bijective` (elements only; the group property of T_s is not formalised) | |
| C12 | **Lemma 5.1 (expand).** [β ∈ F₂](−1)^β = (2/q)∑_{Tr c=1} ψ(cβ); [β ∈ F₂] = (2/q)∑_{Tr c=0} ψ(cβ); ψ((r+r²)a₀(w)) = ψ(r²(Q_N(w)+δ)). | `RelHemiQ.char_expand` | |
| C13 | **Proposition 5.2.** P (restriction of Π_T) maps ℂ^X to itself, is a symmetric idempotent, and D(S_q+I)D = q^{N−1}(I − (q+1)P). | `RelHemiQ.eig_Z`, `RelHemiQ.char_expand` | C11, C12 |
| C14 | **Proposition 5.3.** P_s (restriction of Π_{T_s}) is a symmetric idempotent on ℂ^X and \|S_q\|+I = (2/q)J + q^{N−1}I − (q−1)q^{N−1}P_s. | `RelHemiQ.even_zero`, `RelHemiQ.kern_spl` | C11, C12 |
| C15 | **Proposition 6.3.** y ↦ F(Dy) is a linear bijection from ker(S_q+(q^N+1)I) ⊆ ℂ^X onto {G on N×2 matrices : G(Mg) = ε(g)G(M) ∀g ∈ Δ}; such G vanish on rank ≤ 1, Δ acts freely on rank 2, dimension (q^N−1)(q^N−q)/(2(q+1)). | — (prose; not formalised) | C6, C13, C14 |
| C16 | **Proposition 7.1 (q=2 reduction).** y ∈ ℝ^{X_N} satisfies Sy = −(2^N+1)y iff its extension by zero lies in E_N = {f : V_N → R : f = 0 outside X_N, F_N f = −2^N f}. | `RelHemi.isE_of_weak`, `RelHemi.no_pm_one_eigenvector` | |
| C17 | **Splitting lemma 7.2 and Theorem 7.3.** f ∈ E_N, g_± = f₀ ± f_{e+}, h_± = f_e ± f_{e*}: h_− ∈ E_{N−1}, ‖h_+‖² = ‖g_+‖², 2‖f‖² = 3‖g_+‖² + ‖h_−‖²; integer f ∈ E_N ⇒ 3 \mid ‖f‖². | `RelHemi.step_D`, `RelHemi.step_norm`, `RelHemi.three_dvd_nsq` | |
| C18 | **Proposition 7.4.** N even, θ F₂-linear on F₂^N with θ²+θ+1 = 0: f = (−1)^{u·θ(u*)}1_{X_N} ∈ E_N; Q⁻(2N+1,2) has a relative hemisystem for every even N ≥ 2. | — (prose; not formalised) | [CP] §3; [PW] |
| C19 | **Corollary 7.5.** For odd N ≥ 3 the switching class of Ω_N^- contains no regular graph of valency 2^{2N−2}+2^{N−2}; for N=5 no srg(496,264,144,136) in the switching class of the symplectic two-graph on 496 points and no srg(496,231,102,112) in that of its complement. | — (prose; not formalised) | C1; [CP] Proposition 4.3; [BNS] §7.1 |
| C20 | **§8 Lean statements.** `RelHemiQ.no_relhemi_eigenvector_q`, `RelHemiQ.no_relative_hemisystem_q`, `RelHemi.no_relhemi_eigenvector`, `RelHemi.no_relative_hemisystem`, `RelHemiQ.main_div`, … formalised in Lean 4.25.0/Mathlib v4.25.0, no sorry, standard axioms. | as listed | the author's Lean development |
| C21 | **§9 computations.** Exact checks for (q,N) ∈ {(2,2),(2,3),(4,2),(4,3),(8,2)}; even part identities; collinearity spectrum Q⁻(7,4)∖Q(6,4) = {975¹, 15³⁰⁰³, (−33)⁶⁵⁰, (−65)³⁷⁸}; independent spectrum recomputation from projective points for (2,2),(2,3),(2,4),(2,5),(4,2),(8,2) and random nonsingular P; eigenlattice Gram divisibility and elementary divisors for (2,2),(2,3),(2,4),(4,2); q=2,N=4 twelve relative hemisystems meet pairwise in 48, 60 or 72; definition-level checks; generator counts for Q⁻(7,2) (765 generators, g₀=45, g₁=5). | — (computation) | supplement `code/`, `logs/`; reproduced in `REPRO.md` |
| C22 | **Search record.** Searches of 28–29 December 2026 (arXiv, OpenAlex, GitHub, Mathlib, Zenodo) found no solution of Problem 7.7 beyond Q⁻(7,2). | — (record) | re-run in `SCOUT.md` §0–4 |
| C23 | **Lemma 3.1 (mixed Weil model).** The partial Fourier transform F, the operators R_g and omega(g): (1) omega is a representation and omega(g)^T = omega(g^{-1}); (2) omega(n(x)) is multiplication by psi(x Q_N(w)); (3) the matrix of omega(g) for c ≠ 0. | `RelHemiQ.FT_act`, `RelHemiQ.nsq_FT` | [G] (odd characteristic context only) |
| C24 | **Remark 3.2.** omega is the characteristic-2 analogue of the Weil representation attached to the dual pair SL(2,q) × O^+(2N,q); for a subgroup T the average Pi_T is a symmetric idempotent with image the T-invariant functions. | `RelHemiQ.eig_Z` (uses the averaging); no separate statement | standard averaging projection; [G] context |
| C25 | **Problem 1.1** ([BL, Problem 7.7], quoted). Do relative hemisystems of Q⁻(4n−1,q), q even, n ≥ 2, exist? | — (quoted problem) | [BL] Problem 7.7 (read in full text) |
| C26 | **Corollary 7.6.** For odd N ≥ 3 the graph NO⁺(2N,2) on the nonsingular vectors of plus type (two distinct vectors adjacent iff B(w,v) = 0) has no intriguing set of size \|X_N\|/2 for its negative restricted eigenvalue −(2^{N−1}+1): no Y ⊆ X_N with \|Y\| = \|X_N\|/2 whose centred indicator **1**_Y − ½·**1** is an eigenvector of its adjacency matrix. | — (prose; rests on C1) | C1; [CPS] for the notion of an intriguing set |

## Verdicts

| id | verdict | locator | consequence |
|----|---------|---------|-------------|
| C1 | `NONE-FOUND` | SCOUT §0–2: arXiv API 29 Dec 2026 (all "relative hemisystem" 3, all "relative m-ovoid" 1, all hemisystem 14 with 1 in 2025+ unrelated, all "elliptic quadric" 36 with 5 in 2025–2026 none relative); OpenAlex ("relative hemisystem" 53, "relative hemisystems elliptic quadric" 24, "relative m-ovoid elliptic quadric" 97, citing [BL] 4, citing [CP] 1 — all titles read, none on Problem 7.7); Zenodo title searches 0; GitHub repositories 1 unrelated (TypeScript app); Mathlib rev `1ccd71f` 0 hits for "hemisystem"; web search no hit; [BL] Problem 7.7 states it open, [CP] Remark 3.5 records only Q⁻(7,2) | claim as new: the main theorem; no first-ness language beyond the search record |
| C2 | `EXISTS-PARTIAL` | [CP] Theorem 2.4 (relative m-ovoid is a relative hemisystem, q even); [CP] §3 (existence Q⁻(4n+1,q), n ≥ 2, even q); [PW] (Q⁻(5,q), even q ≥ 4); [CP] Remark 3.5 (Q⁻(7,2) none); the all-odd-N non-existence and the iff (including N=2, q=2 from C18) are C1 | state as corollary of [CP], [PW] and C1; no separate priority claim |
| C3 | `NONE-FOUND` | SCOUT §0–2; not in [CP], [BL], [PW] | claim as new (Theorem 1.4) |
| C4 | `EXISTS-PARTIAL` | [CP] Corollary 2.6 gives the special case \|R ∩ R^τ\| = 0 for the one involution τ (so ≡ 0 mod q+1); the general intersection statement and the collineation corollary are new | claim as new corollary of C3; cite [CP] Corollary 2.6 for the τ special case |
| C5 | `NONE-FOUND` | SCOUT §0–2 | claim as new corollary of C3 |
| C6 | `NONE-FOUND` | SCOUT §0–2 | claim as new (Theorem 1.6) |
| C7 | `EXISTS-PARTIAL` | [BL] Theorem 7.3 (eigenvalue matrix of the 5-class scheme for q > 2; collinearity is R3); the q = 2 spectrum is classical through the symplectic two-graph [T; NS]; the closed-form multiplicities are an independent derivation, not printed in [BL, Theorem 7.3], with no novelty claim | state eigenvalues for q > 2 as in [BL] Theorem 7.3; give the closed-form multiplicities as an independent derivation (no novelty claim); cite [T; NS] for q = 2 |
| C8 | `EXISTS-PARTIAL` | in substance the observation in the proof of [BL] Theorem 7.5 (relative m-ovoid is an intriguing set for one eigenspace; the paper says so); short direct proof given | cite [BL] Theorem 7.5; claim the direct proof only |
| C9 | `NONE-FOUND` | SCOUT §0–2 | claim as lemma (Proposition 2.2) |
| C10 | `NONE-FOUND` | elementary counting (F2 orthogonality; [BL] Theorem 7.3 parameters give the same k for q > 2) | claim as lemma |
| C11 | `NONE-FOUND` | elementary matrix computation over F_q | claim as lemma |
| C12 | `NONE-FOUND` | elementary character-sum identity (F1)–(F3) | claim as lemma |
| C13 | `NONE-FOUND` | SCOUT §0–2 | claim as new (Proposition 5.2) |
| C14 | `NONE-FOUND` | SCOUT §0–2 | claim as new (Proposition 5.3) |
| C15 | `NONE-FOUND` | SCOUT §0–2 | claim as new (Proposition 6.3) |
| C16 | `NONE-FOUND` | elementary Fourier argument | claim as proposition |
| C17 | `NONE-FOUND` | elementary splitting identities | claim as lemma/theorem |
| C18 | `EXISTS-PARTIAL` | existence of relative hemisystems for even N ≥ 4 is [CP] §3 and N = 2, even q ≥ 4 is [PW] (read through its abstract and [CP] only); the case (q,N)=(2,2) is supplied by Proposition 7.4 itself; the explicit F4-form description and its proof are here, relation to [CP, Theorem 3.3] not determined | cite [CP], [PW] for existence; state Proposition 7.4 as an explicit description whose relation to [CP, Theorem 3.3] is not determined; no "first existence" language, no identification claim |
| C19 | `EXISTS-PARTIAL` | [CP] Proposition 4.3 (the graph on R is srg(v,k,λ,μ)); [BNS] §7.1 (odd m: srg(v,k2±,λ2±,μ2±) existence in general not known); the exclusion from the switching class is C1 | cite [CP] Prop 4.3 and [BNS] §7.1; claim only the exclusion as corollary of C1 |
| C20 | `NONE-FOUND` | Mathlib rev `1ccd71f` (v4.25.0): grep "hemisystem" 0 files incl. docs/*.yaml; GitHub repositories "hemisystem" 1 unrelated; arXiv/OpenAlex/Zenodo no Lean formalisation found | claim the formalisation as new; state what is and is not formalised |
| C21 | `NONE-FOUND` | computation record; fresh reproduction on three machines (`REPRO.md`, `NUMBERS.md`) and an independent re-implementation | claim the computations only for the stated cases; report the full status |
| C22 | `NONE-FOUND` | re-run 29 December 2026: SCOUT §0 (counts above); coverage limits: citation indexes lag, zbMATH not searched, Mathlib PRs/Zulip not searched | replace the search record by the re-run with the updated counts and coverage limits |
| C23 | `NONE-FOUND` | SCOUT §0–2; [G] is the odd-characteristic reference only, cited as such; the characteristic-2 model is proved in full | claim as lemma; no priority beyond the search record |
| C24 | `EXISTS-PARTIAL` | standard averaging projection: for a finite group T the average of omega(t) over t is a symmetric idempotent onto the T-invariants (elementary; context [G]) | state as a standard remark; no novelty claim |
| C25 | `EXISTS-PARTIAL` | [BL] Problem 7.7 (arXiv:2107.05207 line 839), quoted in full text | quoted as the problem; no claim |
| C26 | `NONE-FOUND` | SCOUT §5 addendum: arXiv, OpenAlex and zbMATH queries on intriguing sets of orthogonal/strongly regular graphs found nothing on NO⁺(2N,2) (related literature on intriguing sets of strongly regular graphs only, [CPS]); Corollary 7.6 is a corollary of Theorem 1.2 (C1) | state as a corollary of Theorem 1.2; no separate priority claim |

## Decision: GO

No claim row is `EXISTS-FULL`. The new claims are Theorem 1.2 (C1, the answer to
Bamberg–Lansdown Problem 7.7), the key divisibility Theorem 1.4 (C3), its corollaries (C4, C5),
the key identity Theorem 1.6 (C6), the lemmas and propositions of §§2–7 (C9–C17), the
exclusion corollary (C19, from [CP] Proposition 4.3 and [BNS] §7.1) and Corollary 7.6 (C26,
from Theorem 1.2), the Lean formalisation (C20) and the computations (C21). The spectrum
Theorem 1.7 (C7) carries the closed-form multiplicities as an independent derivation with no
novelty claim (eigenvalues for q > 2 cited to [BL] Theorem 7.3; q = 2 cited to [T; NS]);
Proposition 7.4 (C18) is an explicit description with its relation to [CP, Theorem 3.3] not
determined (existence prior in [CP]/[PW]). The `EXISTS-PARTIAL` rows are worded as corollaries of the cited prior work
and the new theorem; the paper's own "changes in v4" already credits [CP] Remark 3.5 for
Q⁻(7,2), [BL] Theorem 7.3 for the q > 2 eigenvalues, [BL] Theorem 7.5 for Proposition 2.1,
[CP] Proposition 4.3 for the strongly regular graphs and [CP]/[PW] for the existence half of
Corollary 1.3. No first-ness language beyond the search record.

## Framing decisions (applied in the house-format paper)

1. **Cited, not claimed.** The q > 2 eigenvalues of Theorem 1.7 to [BL] Theorem 7.3; the
   intriguing-set observation of Proposition 2.1 to [BL] Theorem 7.5; the existence half of
   Corollary 1.3 and the Q⁻(7,2) case to [CP] §2–§3, Remark 3.5 and [PW]; the strongly regular
   graph parameters to [CP] Proposition 4.3 and the open existence question to [BNS] §7.1; the
   Weil representation to Gérardin [G] (only the characteristic-2 mixed model is proved here).
2. **What is new.** The house paper's "what is new" paragraph names the `NONE-FOUND` rows
   (Theorem 1.2, Theorem 1.4, Corollary 6.1, Theorem 1.6 / Proposition 5.2, Proposition 2.2,
   Lemma 2.3, Lemmas 4.1–4.2, Lemma 5.1, Propositions 5.2–5.3, Proposition 6.3, Proposition 7.1,
   Lemma 7.2, Theorem 7.3, the Lean formalisation, the computations, Lemma 3.1, Corollary 7.6)
   and, separately as new parts of `EXISTS-PARTIAL` rows, the general case of Corollary 1.5
   beyond the involution τ of [CP, Corollary 2.6] and the exclusion part of Corollary 7.5.
   The closed-form multiplicities of Theorem 1.7 are an independent derivation (not printed in
   [BL, Theorem 7.3]) with no novelty claim; the q = 2 case of Theorem 1.7 [T; NS], the
   explicit F_4-form description of Proposition 7.4 (relation to [CP, Theorem 3.3] not
   determined) and the existence statements are cited or recorded without a priority claim.
   Corollary 1.3 is stated as a corollary of [CP], [PW] and Theorem 1.2 without a priority claim.
3. **Lean formalisation.** The author's Lean development is the formal core; the paper states
   exactly which statements are formalised (`no_relhemi_eigenvector_q`, `no_relative_hemisystem_q`,
   the q = 2 pair, `main_div`, and the supporting lemmas listed in §8) and which are not; the
   generator counts are hypotheses of the final theorems.
4. **Search record.** §Prior art is replaced by the re-run of 29 December 2026 (`SCOUT.md` §0)
   with the coverage limits of the gate.
5. **Computations.** §9 claims are limited to the exact cases actually run and reproduced
   (`REPRO.md`, `NUMBERS.md`); the finite checks are confirmation only, never a proof for
   all q or all N.

## Concordance after review round 1 (29 December 2026)

Amendments, recorded after the round-1 reports (Astra, Opus, Fable, Argon) and before the
frozen revision r2:

- Rows **C23–C25** added: C23 Lemma 3.1 (mixed Weil model), C24 Remark 3.2 (averaging
  projection), C25 Problem 1.1 (quoted from [BL, Problem 7.7]). The claim sheet is now 25 rows.
- Row **C11** was headed "Lemma 3.1" but stated the tori; it is now headed
  "Lemmas 4.1–4.2 (tori T and T_s)", and the actual Lemma 3.1 is C23.
- Row **C8** now reads "R ⊆ O" (was "A ⊆ O"); row **C1**'s "relies on" no longer lists the
  corollary C4 that depends on C1; row **C4** relies on C3, C5, C10 (and [CP] Cor. 2.6).
- Scope and framing decision 2: stale draft numbers ("5.1, 5.3, 6.2", "Lemma 7.1",
  "Theorem 7.2") corrected to the printed numbering (Lemma 5.1, Propositions 5.2–5.3,
  Proposition 6.3, Lemma 7.2, Theorem 7.3).
- `formalization_started_at` filled with 19:05Z (when the layer-10 bridge and gate script
  were first written in the working Lean tree; the author's Lean tree of the supplement
  predates the gate and is an input, 2587 lines, 13 modules + 2 root files).
- `prior_art_finished_at` 18:51Z (the SCOUT log's figure; the earlier 18:52Z was the writing
  time of the file header).
- C21 (computations) and C22 (search record) are record rows, not prior-art novelty claims; their
  `NONE-FOUND` enum value records that no prior claim was located for them.
- After round 2 the Lean columns of C10 and C11 were qualified (`nbr_sum` and `act_bijective` are
  not the valency or the T_s group property) and framing decision 2 was corrected; no verdict
  changed.
- Verdicts unchanged: all three added rows are `NONE-FOUND` / `EXISTS-PARTIAL` (no
  `EXISTS-FULL`); decision stays GO.

## Amendment log of the frozen claim sheet (all post-freeze edits)

The claim sheet was frozen with 22 rows at `claims_frozen_at` (18:27Z, 29 December 2026). Every
edit made to the sheet and to this record after that instant is listed here; the sheet printed
above is the amended version.

| when | rows changed | what changed |
|---|---|---|
| round-1 concordance (before r2) | C23–C25 added; C11; C8; C1; C4; C10; scope | C23 Lemma 3.1, C24 Remark 3.2, C25 Problem 1.1 added; C11 heading corrected from "Lemma 3.1" to "Lemmas 4.1–4.2 (tori T and T_s)"; C8 "A ⊆ O" → "R ⊆ O"; C1 "relies on" no longer lists C4; C4 relies on C3, C5, C10 and [CP] Cor. 2.6; scope stale draft numbers corrected; C21/C22 noted as record rows |
| round-2 (before r3) | C10, C11; framing decision 2 | Lean columns qualified: `nbr_sum` is not the valency, `act_bijective` is not the group property of T_s; framing decision 2 corrected |
| round-3 (r6) | C19; C12; GATE and SCOUT tables | C19 limited to "odd N ≥ 3"; C12 written with the factor [β ∈ F₂] (−1)^β; inner vertical bars escaped; the duplicate SCOUT C23 row removed; the row C7 wording unchanged until round 4 |
| round-4 (r7) | C7; C18; C26 added; decision; framing decision 2 | C7: q = 2 cited to [T; NS], multiplicities an independent derivation with no novelty claim; C18: explicit description, relation to [CP, Theorem 3.3] not determined, [PW] read only via abstract and [CP]; C26 Corollary 7.6 added (NONE-FOUND, corollary of C1); decision and framing decision 2 aligned |

Verdicts are unchanged by these edits except the added rows (C23, C25 `NONE-FOUND`/`EXISTS-PARTIAL`
as recorded at their addition; C26 `NONE-FOUND`); no row is `EXISTS-FULL`; the decision stays GO.
