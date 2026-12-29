import RelHemi.Q.Even
import RelHemi.Incidence

/-!
# Main theorem for every even `q`: `Q⁻(4n−1, q)` has no relative hemisystem

* `sum_ψ_Q`      : `∑_w ψ(Q w) = q^N`;
* `card_X`       : `2 |X| = q^{2N} - q^N`;
* `no_relhemi_eigenvector_q` : for `N` odd the collinearity graph of
  `O = Q⁻(2N+1, q) \ Π` has no `±1`-eigenvector for the eigenvalue `-(q^N + 1)`;
* `no_relative_hemisystem_q` : the final statement, with the classical generator counts as
  hypotheses (as in `RelHemi.no_relative_hemisystem` for `q = 2`).
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

lemma sum_ψ_Q : ∑ w : V K N, ψ (Q w) = (Fintype.card K : ℤ) ^ N := by
  rw [sum_V]
  have : ∀ u : Fin N → K, ∑ s : Fin N → K, ψ (Q (pair u s)) =
      if u = 0 then (Fintype.card K : ℤ) ^ N else 0 := by
    intro u
    exact sum_ψ_dot u
  simp_rw [this]
  simp

lemma card_V_q : Fintype.card (V K N) = Fintype.card K ^ (2 * N) := by
  simp [V, Fintype.card_prod, pow_mul, sq, mul_pow]

lemma card_X_two :
    2 * ∑ w : V K N, (if ψ (Q w) = -1 then (1 : ℤ) else 0) =
      (Fintype.card K : ℤ) ^ (2 * N) - (Fintype.card K : ℤ) ^ N := by
  have h1 : ∀ w : V K N, 2 * (if ψ (Q w) = -1 then (1 : ℤ) else 0) = 1 - ψ (Q w) := by
    intro w
    rcases ψ_cases (Q w) with h | h <;> simp [h]
  rw [Finset.mul_sum, Finset.sum_congr rfl (fun w _ => h1 w), Finset.sum_sub_distrib, sum_ψ_Q]
  simp
  ring

lemma two_dvd_card : 2 ∣ Fintype.card K := by
  have h := FiniteField.cast_card_eq_zero K
  exact (CharP.cast_eq_zero_iff K 2 _).mp h

variable {δ : K}

/-- **No relative hemisystem eigenvector (all even `q`, `N` odd).** -/
theorem no_relhemi_eigenvector_q (hN : Odd N) (hδ : ψ δ = -1) (σ : P K N → ℤ)
    (hpm : ∀ x, inO δ x → σ x = 1 ∨ σ x = -1)
    (heig : ∀ x, inO δ x →
      ∑ y ∈ univ.filter (fun y => inO δ y ∧ AdjQ x y), σ y = -((Fintype.card K : ℤ) ^ N + 1) * σ x) :
    False := by
  set q : ℤ := (Fintype.card K : ℤ) with hq
  have hs := even_zero hδ σ heig
  -- the odd part
  set z : V K N → ℤ := Zt δ σ δ with hz
  have hz0 : ∀ w, ψ (Q w) = 1 → z w = 0 := fun w hw => Zt_eq_zero hδ σ δ hw
  have hzeig : ∀ w, ψ (Q w) = -1 →
      ∑ v, Mker δ w v * z v = -(q ^ (N + 1)) * z w := fun w hw => eig_Z hδ σ heig δ w hw
  have hdiv := main_div hδ z hz0 hzeig
  -- `z w ^ 2 = 4` on `X`
  have hz2 : ∀ w, z w ^ 2 = 4 * (if ψ (Q w) = -1 then 1 else 0) := by
    intro w
    rcases ψ_cases (Q w) with hw | hw
    · rw [hz0 w hw]; simp [hw]
    · rw [if_pos hw]
      obtain ⟨a0, ha0⟩ := fib_eq_pair hδ hw
      have hne := a_ne_a_add_one a0
      have hsw := hs w
      simp only [Zt, ha0, sum_pair hne, zero_mul, ψ_zero, one_mul] at hsw
      have hzw : z w = ψ (δ * a0) * σ (w, a0, 1) + ψ (δ * (a0 + 1)) * σ (w, a0 + 1, 1) := by
        simp only [hz, Zt, ha0, sum_pair hne]
      have hψ1 : ψ (δ * (a0 + 1)) = -ψ (δ * a0) := by
        rw [mul_add, mul_one, ψ_add, hδ]; ring
      have h0 : σ (w, a0 + 1, 1) = -σ (w, a0, 1) := by linarith
      have hO : inO δ (w, a0, 1) := (inO_iff_fib w a0 1).mpr ⟨rfl, by rw [ha0]; simp⟩
      rw [hzw, hψ1, h0]
      have hψ := ψ_mul_ψ (δ * a0)
      rcases hpm _ hO with h | h <;> rw [h] <;> nlinarith
  -- `‖z‖² = 4 |X| = 2 q^N (q^N - 1)`
  have hnorm : ∑ w, z w ^ 2 = 2 * (q ^ (2 * N) - q ^ N) := by
    rw [Finset.sum_congr rfl (fun w _ => hz2 w), ← Finset.mul_sum, ← card_X_two]
    ring
  rw [hnorm] at hdiv
  -- `(q + 1) ∣ q^N + 1` for `N` odd, hence `(q + 1) ∣ 4`
  have hodd : q + 1 ∣ q ^ N + 1 := by
    have := Odd.add_dvd_pow_add_pow q 1 hN
    simpa using this
  have h4 : q + 1 ∣ 4 := by
    have hid : 2 * (q ^ (2 * N) - q ^ N) = (q ^ N + 1) * (2 * q ^ N - 4) + 4 := by ring
    rw [hid] at hdiv
    have := dvd_sub hdiv (dvd_mul_of_dvd_left hodd (2 * q ^ N - 4))
    simpa using this
  have h4' : Fintype.card K + 1 ∣ 4 := by
    have : ((Fintype.card K + 1 : ℕ) : ℤ) ∣ ((4 : ℕ) : ℤ) := by push_cast; exact h4
    exact Int.natCast_dvd_natCast.mp this
  have hle := Nat.le_of_dvd (by norm_num) h4'
  have hge : 2 ≤ Fintype.card K := by
    have := Fintype.one_lt_card (α := K); omega
  have heven := two_dvd_card (K := K)
  have hle' : Fintype.card K ≤ 3 := by omega
  interval_cases hc : Fintype.card K
  all_goals omega

/-- **Main theorem (every even `q`).** Let `N` be odd and let `𝒢` be a family of subsets of
`O ⊂ Q⁻(2N+1, q)` with `(q^N + 1) g₁` members through every point of `O`, `g₁ > 0` members
through every pair of collinear points and none through a pair of distinct non-collinear
points (as for the generators of `Q⁻(2N+1, q)` not contained in `Π`).  Then no set `R` meets
every member of `𝒢` in exactly half of its points: `Q⁻(4n−1, q)` has no relative hemisystem. -/
theorem no_relative_hemisystem_q (hN : Odd N) (hδ : ψ δ = -1) {ι : Type*} [Fintype ι]
    (G : ι → Finset (P K N)) (hG : ∀ i, ∀ x ∈ G i, inO δ x) (g1 : ℤ) (hg1 : 0 < g1)
    (h0 : ∀ x, inO δ x →
      ((univ.filter fun i => x ∈ G i).card : ℤ) = ((Fintype.card K : ℤ) ^ N + 1) * g1)
    (h1 : ∀ x y, inO δ x → inO δ y → AdjQ x y →
      ((univ.filter fun i => x ∈ G i ∧ y ∈ G i).card : ℤ) = g1)
    (h2 : ∀ x y, inO δ x → inO δ y → x ≠ y → ¬ AdjQ x y → ∀ i, ¬ (x ∈ G i ∧ y ∈ G i))
    (R : Finset (P K N)) (hR : ∀ i, 2 * (G i ∩ R).card = (G i).card) : False := by
  set S := univ.filter (fun x : P K N => inO δ x) with hS
  set σ : P K N → ℤ := fun x => if x ∈ R then 1 else -1 with hσ
  have hbal : ∀ i, ∑ y ∈ G i, σ y = 0 := by
    intro i
    have hsplit := Finset.filter_card_add_filter_neg_card_eq_card (s := G i) (fun y => y ∈ R)
    have hint : (G i).filter (fun y => y ∈ R) = G i ∩ R := Finset.filter_mem_eq_inter
    rw [Finset.sum_ite, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
    have := hR i
    rw [← hint] at this
    have hc : ((G i).filter (fun y => y ∈ R)).card + ((G i).filter (fun y => y ∉ R)).card =
        (G i).card := hsplit
    omega
  refine no_relhemi_eigenvector_q hN hδ σ (fun x _ => by simp only [σ]; split_ifs <;> simp)
    (fun x hx => ?_)
  have hxS : x ∈ S := by simp [hS, hx]
  have hGS : ∀ i, G i ⊆ S := fun i y hy => by simp [hS, hG i y hy]
  have hmain := RelHemi.eigen_of_balanced S G hGS AdjQ (((Fintype.card K : ℤ) ^ N + 1) * g1) g1
    (fun x hx => h0 x (by simpa [hS] using hx))
    (fun x hx y hy hxy => h1 x y (by simpa [hS] using hx) (by simpa [hS] using hy) hxy)
    (fun x hx y hy hne hna => h2 x y (by simpa [hS] using hx) (by simpa [hS] using hy) hne hna)
    (fun x h => h.1 rfl) σ hbal x hxS
  have hfilt : S.filter (AdjQ x) = univ.filter (fun y => inO δ y ∧ AdjQ x y) := by
    rw [hS, Finset.filter_filter]
  rw [hfilt] at hmain
  have : g1 * (∑ y ∈ univ.filter (fun y => inO δ y ∧ AdjQ x y), σ y +
      ((Fintype.card K : ℤ) ^ N + 1) * σ x) = 0 := by
    linear_combination hmain
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hg1.ne'
  · linear_combination h

end RelHemiQ
