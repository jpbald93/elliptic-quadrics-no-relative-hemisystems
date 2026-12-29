import RelHemi.Q.Geometry

/-!
# The even part vanishes

For a `±1`-eigenvector `σ` on `O` the `ι`-even part `s = Zt 0` (with `s(w) = σ(w,a₀,1) +
σ(w,a₀+1,1)`) satisfies `∑_v Mker 0 w v · s v = -q^{N+1} s w`.  Writing `Mker 0` through the
split torus `s_r = λ_r⁻¹ [[r², 0], [1, r² + 1]]` (`λ_r = r + r²`, `r ≠ 0, 1`) and using that
`q^{-N} kern(s_r)` is an isometry (Cauchy–Schwarz), we get `2 q^N ‖s‖² ≤ 0`, so `s = 0`.
(Equivalently: `-(q^N+1)` is not an eigenvalue of `|S_q|`.)
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

/-- Split torus elements. -/
def spl (r : K) : M2 K := ⟨r * r * (r + r * r)⁻¹, 0, (r + r * r)⁻¹, (r * r + 1) * (r + r * r)⁻¹⟩

lemma lam_ne_zero {r : K} (h0 : r ≠ 0) (h1 : r ≠ 1) : r + r * r ≠ 0 := by
  intro h
  have : r * (r + 1) = 0 := by linear_combination h
  rcases mul_eq_zero.mp this with h' | h'
  · exact h0 h'
  · exact h1 (eq_of_add_eq_zero_K h')

lemma spl_det {r : K} (h0 : r ≠ 0) (h1 : r ≠ 1) :
    (spl r).a * (spl r).d + (spl r).b * (spl r).c = 1 := by
  have h2K := two_eq_zero_K (K := K)
  have hl := lam_ne_zero h0 h1
  have hlam : (r + r * r) * (r + r * r) = r * r * (r * r + 1) := by
    linear_combination (r * r * r) * h2K
  simp only [spl]
  calc r * r * (r + r * r)⁻¹ * ((r * r + 1) * (r + r * r)⁻¹) + 0 * (r + r * r)⁻¹
      = (r * r * (r * r + 1)) * ((r + r * r)⁻¹ * (r + r * r)⁻¹) := by ring
    _ = ((r + r * r) * (r + r * r)) * ((r + r * r)⁻¹ * (r + r * r)⁻¹) := by rw [hlam]
    _ = ((r + r * r) * (r + r * r)⁻¹) * ((r + r * r) * (r + r * r)⁻¹) := by ring
    _ = 1 := by rw [mul_inv_cancel₀ hl, one_mul]

lemma spl_c {r : K} (h0 : r ≠ 0) (h1 : r ≠ 1) : (spl r).c ≠ 0 :=
  inv_ne_zero (lam_ne_zero h0 h1)

lemma kern_spl {r : K} (h0 : r ≠ 0) (h1 : r ≠ 1) (s : V K N → ℤ) (w : V K N) :
    kern (spl r) s w = ∑ v, ψ (r * r * Q w + (r + r * r) * B w v + (r * r + 1) * Q v) * s v := by
  have hl := lam_ne_zero h0 h1
  have hL : (r + r * r) * (r + r * r)⁻¹ = 1 := mul_inv_cancel₀ hl
  unfold kern
  refine Finset.sum_congr rfl fun v _ => ?_
  congr 2
  simp only [spl, inv_inv]
  calc (r + r * r) * (r * r * (r + r * r)⁻¹ * Q w + B w v + (r * r + 1) * (r + r * r)⁻¹ * Q v)
      = r * r * Q w * ((r + r * r) * (r + r * r)⁻¹) + (r + r * r) * B w v +
          (r * r + 1) * Q v * ((r + r * r) * (r + r * r)⁻¹) := by ring
    _ = r * r * Q w + (r + r * r) * B w v + (r * r + 1) * Q v := by rw [hL]; ring

/-- The adjugate (in characteristic `2`). -/
def adj (t : M2 K) : M2 K := ⟨t.d, t.b, t.c, t.a⟩

lemma act_bijective (t : M2 K) (hdet : t.a * t.d + t.b * t.c = 1) :
    Function.Bijective (act t : V K N → V K N) := by
  have h2K := two_eq_zero_K (K := K)
  have h1 : t.mul (adj t) = M2.one := by
    simp only [M2.mul, adj, M2.one, M2.mk.injEq]
    refine ⟨by linear_combination hdet, by linear_combination (t.a * t.b) * h2K,
      by linear_combination (t.c * t.d) * h2K, by linear_combination hdet⟩
  have h2 : (adj t).mul t = M2.one := by
    simp only [M2.mul, adj, M2.one, M2.mk.injEq]
    refine ⟨by linear_combination hdet, by linear_combination (t.b * t.d) * h2K,
      by linear_combination (t.a * t.c) * h2K, by linear_combination hdet⟩
  refine Function.bijective_iff_has_inverse.mpr ⟨act (adj t), fun A => ?_, fun A => ?_⟩
  · rw [← act_mul, h1, act_one]
  · rw [← act_mul, h2, act_one]

/-- `q^{-N} kern t` is an isometry. -/
lemma norm_kern (t : M2 K) (hc : t.c ≠ 0) (hdet : t.a * t.d + t.b * t.c = 1) (s : V K N → ℤ) :
    ∑ w, kern t s w ^ 2 = (Fintype.card K : ℤ) ^ (2 * N) * ∑ w, s w ^ 2 := by
  have hq : (Fintype.card K : ℤ) ^ N ≠ 0 := pow_ne_zero _ (by exact_mod_cast Fintype.card_ne_zero)
  have h1 := nsq_FT (kern t s)
  have h2 : ∀ A, FT (kern t s) A = (Fintype.card K : ℤ) ^ N * FT s (act t A) :=
    fun A => (FT_act t hc hdet s A).symm
  have h3 : ∑ A, FT s (act t A) ^ 2 = ∑ A, FT s A ^ 2 :=
    Fintype.sum_bijective (act t) (act_bijective t hdet) _ _ (fun A => rfl)
  have h4 := nsq_FT s
  simp_rw [h2, mul_pow] at h1
  rw [← Finset.mul_sum, h3, h4] at h1
  apply mul_left_cancel₀ hq
  rw [← h1]
  ring

/-- Cauchy–Schwarz for `kern t`. -/
lemma inner_le (t : M2 K) (hc : t.c ≠ 0) (hdet : t.a * t.d + t.b * t.c = 1) (s : V K N → ℤ) :
    ∑ w, s w * kern t s w ≤ (Fintype.card K : ℤ) ^ N * ∑ w, s w ^ 2 := by
  have cs := Finset.sum_mul_sq_le_sq_mul_sq univ s (kern t s)
  rw [norm_kern t hc hdet s] at cs
  have hnn : 0 ≤ (Fintype.card K : ℤ) ^ N * ∑ w, s w ^ 2 :=
    mul_nonneg (pow_nonneg (Nat.cast_nonneg _) _) (Finset.sum_nonneg fun w _ => sq_nonneg _)
  have hsq : (∑ w, s w * kern t s w) ^ 2 ≤ ((Fintype.card K : ℤ) ^ N * ∑ w, s w ^ 2) ^ 2 := by
    calc (∑ w, s w * kern t s w) ^ 2 ≤ (∑ w, s w ^ 2) *
          ((Fintype.card K : ℤ) ^ (2 * N) * ∑ w, s w ^ 2) := cs
      _ = ((Fintype.card K : ℤ) ^ N * ∑ w, s w ^ 2) ^ 2 := by ring
  nlinarith [sq_nonneg (∑ w, s w * kern t s w - (Fintype.card K : ℤ) ^ N * ∑ w, s w ^ 2)]

/-- **The even part of a relative-hemisystem eigenvector vanishes.** -/
theorem even_zero {δ : K} (hδ : ψ δ = -1) (σ : P K N → ℤ)
    (heig : ∀ x, inO δ x →
      ∑ y ∈ univ.filter (fun y => inO δ y ∧ AdjQ x y), σ y = -((Fintype.card K : ℤ) ^ N + 1) * σ x) :
    ∀ w, Zt δ σ 0 w = 0 := by
  have h2K := two_eq_zero_K (K := K)
  set s : V K N → ℤ := Zt δ σ 0 with hs
  set q : ℤ := (Fintype.card K : ℤ) with hq
  set S : Finset K := univ.filter (fun r : K => r ≠ 0 ∧ r ≠ 1) with hS
  have hsupp : ∀ w, ψ (Q w) = 1 → s w = 0 := fun w hw => Zt_eq_zero hδ σ 0 hw
  have hX : ∀ v, s v ≠ 0 → ψ (Q v) = -1 := by
    intro v hv
    rcases ψ_cases (Q v) with h | h
    · exact absurd (hsupp v h) hv
    · exact h
  -- the eigen-equation through the split torus
  have heq : ∀ w, ψ (Q w) = -1 →
      2 * (∑ v, s v) - ∑ r ∈ S, kern (spl r) s w = -(q ^ (N + 1)) * s w := by
    intro w hw
    rw [← eig_Z hδ σ heig 0 w hw]
    have hsplit : ∀ v, Mker 0 w v * s v =
        (2 - ∑ r ∈ S, ψ (r * r * Q w + (r + r * r) * B w v + (r * r + 1) * Q v)) * s v := by
      intro v
      by_cases hv : s v = 0
      · rw [hv]; ring
      · have hQv := hX v hv
        congr 1
        unfold Mker
        have huniv : (univ : Finset K) = insert 0 (insert 1 S) := by
          ext r
          simp only [hS, mem_insert, mem_filter, mem_univ, true_and, true_iff]
          by_cases h0 : r = 0
          · exact Or.inl h0
          · by_cases h1 : r = 1
            · exact Or.inr (Or.inl h1)
            · exact Or.inr (Or.inr ⟨h0, h1⟩)
        have h01 : (0 : K) ∉ insert 1 S := by
          simp [hS]
        have h1S : (1 : K) ∉ S := by simp [hS]
        rw [huniv, sum_insert h01, sum_insert h1S]
        have e0 : ψ (κ 0 0 * B w v + 0 * 0 * (Q w + Q v)) = 1 := by
          simp [κ, ψ_zero]
        have e1 : ψ (κ 0 1 * B w v + 1 * 1 * (Q w + Q v)) = 1 := by
          have : κ (0 : K) 1 = 0 := by unfold κ; linear_combination h2K
          rw [this, zero_mul, zero_add, one_mul, one_mul, ψ_add, hw, hQv]; norm_num
        rw [e0, e1]
        have e2 : ∑ r ∈ S, ψ (κ 0 r * B w v + r * r * (Q w + Q v)) =
            -∑ r ∈ S, ψ (r * r * Q w + (r + r * r) * B w v + (r * r + 1) * Q v) := by
          rw [← sum_neg_distrib]
          refine Finset.sum_congr rfl fun r _ => ?_
          have : r * r * Q w + (r + r * r) * B w v + (r * r + 1) * Q v =
              (κ 0 r * B w v + r * r * (Q w + Q v)) + Q v := by unfold κ; ring
          rw [this, ψ_add (κ 0 r * B w v + r * r * (Q w + Q v)) (Q v), hQv]; ring
        rw [e2]; ring
    rw [Finset.sum_congr rfl (fun v _ => hsplit v)]
    simp_rw [sub_mul, Finset.sum_sub_distrib, Finset.sum_mul]
    rw [← Finset.mul_sum]
    congr 1
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun r hr => ?_
    have hr' := (mem_filter.mp hr).2
    rw [kern_spl hr'.1 hr'.2]
  -- multiply by `s w` and sum
  have hmain : 2 * (∑ v, s v) ^ 2 - ∑ r ∈ S, ∑ w, s w * kern (spl r) s w =
      -(q ^ (N + 1)) * ∑ w, s w ^ 2 := by
    have hpt : ∀ w, s w * (2 * (∑ v, s v) - ∑ r ∈ S, kern (spl r) s w) =
        s w * (-(q ^ (N + 1)) * s w) := by
      intro w
      by_cases hw0 : s w = 0
      · rw [hw0]; ring
      · rw [heq w (hX w hw0)]
    have hsum : ∑ w, s w * (2 * (∑ v, s v) - ∑ r ∈ S, kern (spl r) s w) =
        ∑ w, s w * (-(q ^ (N + 1)) * s w) := Finset.sum_congr rfl fun w _ => hpt w
    have lhs_eq : ∑ w, s w * (2 * (∑ v, s v) - ∑ r ∈ S, kern (spl r) s w) =
        2 * (∑ v, s v) ^ 2 - ∑ r ∈ S, ∑ w, s w * kern (spl r) s w := by
      simp only [mul_sub, Finset.sum_sub_distrib]
      congr 1
      · rw [← Finset.sum_mul]; ring
      · simp only [Finset.mul_sum]; exact Finset.sum_comm
    have rhs_eq : ∑ w, s w * (-(q ^ (N + 1)) * s w) = -(q ^ (N + 1)) * ∑ w, s w ^ 2 := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun w _ => by ring
    rw [lhs_eq, rhs_eq] at hsum
    exact hsum
  -- the bound
  have hbound : ∑ r ∈ S, ∑ w, s w * kern (spl r) s w ≤ (S.card : ℤ) * (q ^ N * ∑ w, s w ^ 2) := by
    have : ∀ r ∈ S, ∑ w, s w * kern (spl r) s w ≤ q ^ N * ∑ w, s w ^ 2 := by
      intro r hr
      have hr' := (mem_filter.mp hr).2
      exact inner_le (spl r) (spl_c hr'.1 hr'.2) (spl_det hr'.1 hr'.2) s
    calc ∑ r ∈ S, ∑ w, s w * kern (spl r) s w ≤ ∑ r ∈ S, q ^ N * ∑ w, s w ^ 2 :=
          Finset.sum_le_sum this
      _ = (S.card : ℤ) * (q ^ N * ∑ w, s w ^ 2) := by rw [sum_const, nsmul_eq_mul]
  have hcard : (S.card : ℤ) + 1 ≤ q := by
    have h01 : ({0, 1} : Finset K) ⊆ univ := subset_univ _
    have hSeq : S = univ \ {0, 1} := by
      ext r; simp [hS, not_or]
    have : S.card = Fintype.card K - 2 := by
      rw [hSeq, card_sdiff, Finset.inter_univ, card_univ, card_pair (by exact zero_ne_one)]
    have hq2 : 2 ≤ Fintype.card K := by
      have := Fintype.one_lt_card (α := K); omega
    rw [hq, this]
    push_cast [Nat.cast_sub hq2]
    linarith
  have hnn : 0 ≤ ∑ w, s w ^ 2 := Finset.sum_nonneg fun w _ => sq_nonneg _
  have hqN : 0 < q ^ N := pow_pos (by rw [hq]; exact_mod_cast Fintype.card_pos) N
  have hzero : ∑ w, s w ^ 2 = 0 := by
    have h1 : q ^ (N + 1) = q * q ^ N := by ring
    have hsq : 0 ≤ 2 * (∑ v, s v) ^ 2 := by positivity
    have hc' := mul_le_mul_of_nonneg_right hcard (mul_nonneg hqN.le hnn)
    have hYX : q ^ N * ∑ w, s w ^ 2 ≤ 0 := by
      rw [h1] at hmain
      nlinarith
    have hX0 : ∑ w, s w ^ 2 ≤ 0 := by
      by_contra h
      push_neg at h
      have := mul_pos hqN h
      linarith
    exact le_antisymm hX0 hnn
  intro w
  have := (Finset.sum_eq_zero_iff_of_nonneg (fun w _ => sq_nonneg (s w))).mp hzero w (mem_univ w)
  exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this

end RelHemiQ
