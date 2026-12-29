# Elliptic quadrics Q⁻(4n−1, q) have no relative hemisystems — supplementary material

Joshua Bald (ORCID 0009-0002-1317-6489). Draft v4, 29 December 2026.

Changes from v3 are listed at the end of this file. The Lean sources are unchanged from v3.

## Main results (paper.pdf)

* **Theorem 1.2.** For every even q and every odd N, the elliptic quadric Q⁻(2N+1, q) has no relative hemisystem
  (with respect to a parabolic hyperplane section Q(2N, q)). Equivalently, Q⁻(4n−1, q) has none, for all even q and n ≥ 1.
  This answers Problem 7.7 of Bamberg–Lansdown in the negative.
* **Corollary 1.3.** Q⁻(4n−1, q) has no nontrivial relative m-ovoid for any q; and for N ≥ 2, Q⁻(2N+1, q) has a
  relative hemisystem iff q and N are both even.
* **Theorem 1.4 (key lemma).** Every integer vector y on X = {w ∈ F_q^{2N} : Tr Q_N(w) = 1} with S_q y = −(q^N+1) y
  has ‖y‖² ≡ 0 (mod q+1). For N odd, |X| = q^N(q^N−1)/2 ≡ 1 (mod q+1).
* **Corollary 1.5 / 6.1.** Inner products in the integral eigenlattice are divisible by q+1; for N even, two relative
  hemisystems with respect to the same Q meet in a multiple of q+1 points.
* **Theorem 1.7.** The spectrum of the collinearity graph on Q⁻(2N+1, q) \ Q(2N, q), with multiplicities (for q > 2 the
  eigenvalues are contained in Bamberg–Lansdown, Theorem 7.3).
* **Proposition 6.3.** The eigenspace corresponds to the functions on N×2 matrices of rank 2 that are T-invariant and
  change sign under n(1).

Proof idea for general even q: an explicit model of the Weil representation of SL(2, q) (a partial Fourier
transform turns it into the action of SL(2, q) on N×2 matrices) shows that the eigenvectors are exactly the
twisted functions invariant under a nonsplit torus T of order q+1; T acts freely on nonzero N×2 matrices, which
forces the divisibility.

**What is proved how.**
* **The core of the non-existence proof is formalised in Lean 4 / Mathlib** for an arbitrary finite field `K` of
  characteristic 2 (this directory, namespace `RelHemiQ`): `RelHemiQ.no_relhemi_eigenvector_q` (for N odd, the collinearity graph of
  Q⁻(2N+1, q) \ Q(2N, q) has no ±1-eigenvector for −(q^N+1)) and `RelHemiQ.no_relative_hemisystem_q` (no set meets
  every member of a family with the classical generator counts in half of its points). The only input taken on trust
  is the classical number of generators through a point and through a line (hypotheses of the last theorem; checked by
  computer for Q⁻(7,2): `logs/general_q/log_gen_counts_q2N3.txt`). No `sorry`; only the standard axioms.
  Not formalised: the definition of generators and their counts, the equivalence of all parabolic hyperplane sections,
  Corollaries 1.3, 1.5, 6.1 and 7.5, Theorem 1.7, Propositions 6.3 and 7.4.
* q = 2: a second, elementary proof (paper, Section 7) is also formalised (namespace `RelHemi`).
* The paper (Sections 2–6) gives the hand proof; every identity used was also checked by exact computation for
  (q, N) = (2,2), (2,3), (4,2), (4,3), (8,2) — `code/general_q`.

## Lean formalisation

Part II — every even q (`RelHemi/Q/`, namespace `RelHemiQ`):

| file | contents |
|---|---|
| `Q/Field.lean` | Artin–Schreier subgroup {r²+r} of index 2 (`card_AS`), the character ψ (`ψ_add`, `ψ_mul_self`, `exists_ψ_neg`), orthogonality on K^N (`sum_ψ_dot`) |
| `Q/Mixed.lean` | partial Fourier transform `FT`, action on N×2 matrices, kernel formula `FT_act` (q^N·FT z (M t) = FT (kern t z) M), Parseval `nsq_FT` |
| `Q/Torus.lean` | the nonsplit torus T = {x·I + y·t₀ : det = 1}: closure, inverses, `T_eq` (T = {1} ∪ {t_r}), `card_T` (= q+1), free action `act_inj` |
| `Q/Main.lean` | `sum_kern`, `invariant` (FT z is T-invariant), `orbit_div`, **`main_div`**: (q+1) ∣ ‖z‖² (Theorem 1.4) |
| `Q/Geometry.lean` | the quadric Q_N(w)+a²+ab+δb² (`aniso_q`, `QE_add`), O (`inO`), collinearity (`AdjQ`), fibres (`fib_eq_pair`), `nbr_sum`, `char_expand`, **`eig_Z`** (transformed eigen-equation) |
| `Q/Even.lean` | split-torus elements, `norm_kern` (isometry), `inner_le` (Cauchy–Schwarz), **`even_zero`** |
| `Q/Final.lean` | `sum_ψ_Q`, `card_X_two`, **`no_relhemi_eigenvector_q`**, **`no_relative_hemisystem_q`** |

Part I — elementary proof for q = 2 (namespace `RelHemi`):

| file | contents |
|---|---|
| `RelHemi/Basic.lean` | V N = Fin N → 𝔽₂ × 𝔽₂, Q, B, Fourier transform F; character orthogonality `sum_sgn_B`, `F_F` (F² = 4^N), `ip_F_comm`, Parseval `nsq_F`, splitting `F_cons` |
| `RelHemi/Split.lean` | splitting lemma `step_D`, `step_norm` (2‖f‖² = 3‖Ψ‖² + ‖D‖²); mod-3 theorem `three_dvd_nsq` |
| `RelHemi/Count.lean` | `cardX_succ`, `cardX_formula` (2|X_N| + 2^N = 4^N), `cardX_mod_three` |
| `RelHemi/Seidel.lean` | `isE_of_weak` (Parseval), `no_pm_one_eigenvector` (Seidel form) |
| `RelHemi/Quadric.lean` | the quadric Q_N(w) + a² + ab + b² (`aniso`, `QE_add`), `inO_iff`, `adj_sum`, `no_relhemi_eigenvector` (graph form) |
| `RelHemi/Incidence.lean` | `eigen_of_balanced` (abstract eigenvector criterion, used in both parts), `no_relative_hemisystem` |
| `Check.lean` | `#print axioms` for 47 results and `#check` of the main statements |

Build (Lean 4.25.0, Mathlib v4.25.0):

```
lake exe cache get && lake build && lake env lean Check.lean
```

Expected: no errors, and every `#print axioms` line lists only `propext`, `Classical.choice`, `Quot.sound`
(see `logs/lean_check.txt`). 13 files in `RelHemi/` plus `RelHemi.lean` and `Check.lean`, about 2600 lines; Check.lean runs in about 10 s after the build.

## Computational checks

| script | what it checks | log |
|---|---|---|
| `code/general_q/torus_check.py e N` (q = 2^e) | T = {I} ∪ {t_r} is a group of order q+1 inverted by n(1); the identity Σ_{t≠I} ω(t)|_{X×X} = −q^{1−N} D(S_q+I)D entrywise in integers; (q^{N−1}I − M)² = (q+1)q^{N−1}(q^{N−1}I − M), rank = (q^N−1)(q^N−q)/(2(q+1)); T-invariance of 𝓕z and 𝓕z(0) = 0 for eigenvectors z | `logs/general_q/log_torus_*.txt` |
| `code/general_q/even_check.py e N` | the split-torus identity for \|S_q\| (Prop. 5.3), idempotency of P'', spectrum of \|S_q\| | `logs/general_q/log_even_*.txt` |
| `code/general_q/gen_counts_q2.py` | the 765 generators of Q⁻(7,2): g₀ = 45 = (2³+1)·5 through each point of O, g₁ = 5 through each collinear pair, none through non-collinear pairs (hypotheses of the Lean theorem) | `logs/general_q/log_gen_counts_q2N3.txt` |
| `code/v4_checks/spectrum_from_points.py e,N,alt` | independent: quadric built from projective points in other coordinates; spectrum of the collinearity graph outside a hyperplane P^⊥ equals Theorem 1.7 for (q,N) = (2,2), (2,3), (2,4), (2,5), (4,2), (8,2), and for a random nonsingular P for (2,3), (4,2) | `logs/v4_checks/spectrum_from_points.log` |
| `code/v4_checks/new_checks.py e N` | Z-basis of the eigenlattice by Hermite normal form; Gram ≡ 0 mod q+1 and its elementary divisors (Cor. 6.1); 𝓕(Dy) vanishes on matrices of rank ≤ 1, is T-invariant and n(1)-anti-invariant (Prop. 6.3) | `logs/v4_checks/new_checks.log` |
| `code/v4_checks/new_checks.py inter` | twelve relative hemisystems of Q⁻(9,2) meet pairwise in 48, 60 or 72 points (Cor. 1.5) | `logs/v4_checks/intersections_q2N4.log` |
| `code/q2_and_q4_v1/*` | the checks of draft v1: GAP integer kernels for q = 2 (ranks 1, 7, 35, 155; Gram ≡ 0 mod 3), splitting identities, definition-level checks of the even-N construction, CP-SAT on Q⁻(7,2) and Q⁻(9,2), the 5-adic computer proof for Q⁻(7,4), and a relative hemisystem of Q⁻(5,4) checked on all 1105 lines | `logs/q2_and_q4_v1/*` |

Commands (Python 3 with numpy; `code/v4_checks` also needs python-flint; v1 checks also need GAP 4 and ortools):

```
cd code/general_q
python3 torus_check.py 1 2; python3 torus_check.py 1 3; python3 torus_check.py 2 2
python3 torus_check.py 2 3; python3 torus_check.py 3 2        # a few minutes each
python3 even_check.py 1 3; python3 even_check.py 2 2; python3 even_check.py 2 3; python3 even_check.py 3 2
python3 gen_counts_q2.py
```

See `code/q2_and_q4_v1` and the v1 README text in the paper's Section 9 for the older checks
(`python3 mkmat.py M && gap -q check.g`, `python3 buildq4.py 3 && python3 exactq4.py 3 && python3 sat5fast.py 3`, …).

## Changes in v4

* Attribution: Q⁻(7,2) is Cossidente–Pavese, Remark 3.5; the eigenvalues of Theorem 1.7 for q > 2 are in
  Bamberg–Lansdown, Theorem 7.3, and Proposition 2.1 is in substance in the proof of their Theorem 7.5; the strongly
  regular graphs of Corollary 7.5 are those of Cossidente–Pavese, Proposition 4.3.
* New: Corollaries 1.5 and 6.1, Theorem 1.6 (the key identity, displayed), Proposition 6.3 (replaces the unproved part of
  the old Remark 6.2).
* Wording: the abstract and this file no longer say that the whole argument is formalised.
* Notation: T″, P″ are now T_s, P_s; the symbols of Section 7 no longer clash with D, U, G, π of Sections 2–6.
* Section 9: independent recomputation and the checks in `code/v4_checks`.
* The "Novelty" paragraph was removed from the paper. Searches on 28 and 29 December 2026 in arXiv (by web search),
  OpenAlex, GitHub (by web search), Mathlib and Zenodo did not find a solution of Problem 7.7 of Bamberg–Lansdown beyond
  Q⁻(7,2).

## AI assistance

The proofs, computations, Lean formalisation and drafts were produced with the assistance of Claude (Anthropic). The
author has checked the arguments and takes responsibility for the content.
