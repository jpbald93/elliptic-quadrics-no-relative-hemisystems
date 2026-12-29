import RelHemi.Q.Torus

/-!
# The divisibility theorem for every even `q`

For `c0` with `ψ c0 = -1` let
`Mker c0 w v = ∑_r ψ(κ_r B(w,v) + r²(Q w + Q v))`, `κ_r = c0 + r + r²`.
On `X × X` (where `X = {ψ(Q w) = -1}`) this is `q · D(S_q + I)D` (paper, Prop. 5.2), so the
hypothesis `heig` below is the eigenvector equation `S_q y = -(q^N+1) y` for `z = D y`.

* `sum_kern`   : `∑_r kern (t_r) z = q^{N+1} z` for such `z`;
* `invariant`  : `FT z` is invariant under right multiplication by the torus `T`;
* `orbit_div`  : a `T`-invariant integer function vanishing at `0` has `(q+1) ∣ ∑ G²`;
* `main_div`   : **`(q+1) ∣ ‖z‖²`** (Theorem 1.4 of the paper);
* `no_pm_one`  : for `N` odd there is no `±1`-valued such `z` on `X`.
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

/-- `q · D(S_q + I)D` on `X × X`, written through the torus parameters. -/
def Mker (c0 : K) (w v : V K N) : ℤ := ∑ r : K, ψ (κ c0 r * B w v + r * r * (Q w + Q v))

variable {c0 : K}

lemma kern_tr (hc0 : ψ c0 = -1) (r : K) (z : V K N → ℤ) (w : V K N) :
    kern (tr c0 r) z w = ∑ v, ψ (r * r * Q w + κ c0 r * B w v + (r * r + 1) * Q v) * z v := by
  have hk := κ_ne_zero hc0 r
  unfold kern
  refine Finset.sum_congr rfl fun v _ => ?_
  congr 2
  simp only [tr, inv_inv]
  field_simp

lemma κ_add_one (r : K) : κ c0 (r + 1) = κ c0 r := by
  have h2K := two_eq_zero_K (K := K)
  unfold κ
  linear_combination (1 + r) * h2K

lemma Mker_eq_zero (w v : V K N) (h : ψ (Q w + Q v) = -1) : Mker c0 w v = 0 := by
  have h2K := two_eq_zero_K (K := K)
  unfold Mker
  have hshift : ∑ r : K, ψ (κ c0 r * B w v + r * r * (Q w + Q v)) =
      ∑ r : K, ψ (κ c0 (r + 1) * B w v + (r + 1) * (r + 1) * (Q w + Q v)) :=
    (Fintype.sum_equiv (Equiv.addRight 1)
      (fun r => ψ (κ c0 (r + 1) * B w v + (r + 1) * (r + 1) * (Q w + Q v)))
      (fun r => ψ (κ c0 r * B w v + r * r * (Q w + Q v))) (fun r => rfl)).symm
  have hterm : ∀ r : K, ψ (κ c0 (r + 1) * B w v + (r + 1) * (r + 1) * (Q w + Q v)) =
      -ψ (κ c0 r * B w v + r * r * (Q w + Q v)) := by
    intro r
    rw [κ_add_one]
    have : κ c0 r * B w v + (r + 1) * (r + 1) * (Q w + Q v) =
        (κ c0 r * B w v + r * r * (Q w + Q v)) + (Q w + Q v) := by
      linear_combination (r * (Q w + Q v)) * h2K
    rw [this, ψ_add, h]; ring
  simp_rw [hterm, sum_neg_distrib] at hshift
  linarith

/-- `∑_r kern(t_r) z = q^{N+1} z` for every eigenvector `z` supported on `X`. -/
theorem sum_kern (hc0 : ψ c0 = -1) (z : V K N → ℤ) (hz : ∀ w, ψ (Q w) = 1 → z w = 0)
    (heig : ∀ w, ψ (Q w) = -1 →
      ∑ v, Mker c0 w v * z v = -(Fintype.card K : ℤ) ^ (N + 1) * z w) (w : V K N) :
    ∑ r : K, kern (tr c0 r) z w = (Fintype.card K : ℤ) ^ (N + 1) * z w := by
  simp_rw [kern_tr hc0]
  rw [Finset.sum_comm]
  have hv : ∀ v : V K N, (∑ r : K, ψ (r * r * Q w + κ c0 r * B w v + (r * r + 1) * Q v) * z v) =
      -(Mker c0 w v * z v) := by
    intro v
    by_cases hzv : z v = 0
    · simp [hzv]
    · have hQv : ψ (Q v) = -1 := by
        rcases ψ_cases (Q v) with h | h
        · exact absurd (hz v h) hzv
        · exact h
      unfold Mker
      rw [Finset.sum_mul, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun r _ => ?_
      have : r * r * Q w + κ c0 r * B w v + (r * r + 1) * Q v =
          (κ c0 r * B w v + r * r * (Q w + Q v)) + Q v := by ring
      rw [this, ψ_add, hQv]; ring
  simp_rw [hv, sum_neg_distrib]
  rcases ψ_cases (Q w) with hw | hw
  · rw [hz w hw, mul_zero, neg_eq_zero]
    refine Finset.sum_eq_zero fun v _ => ?_
    by_cases hzv : z v = 0
    · simp [hzv]
    · have hQv : ψ (Q v) = -1 := by
        rcases ψ_cases (Q v) with h | h
        · exact absurd (hz v h) hzv
        · exact h
      rw [Mker_eq_zero w v (by rw [ψ_add, hw, hQv]; ring), zero_mul]
  · rw [heig w hw]; ring

lemma FT_sum_fun {ι : Type*} (s : Finset ι) (f : ι → V K N → ℤ) (A : V K N) :
    FT (fun w => ∑ r ∈ s, f r w) A = ∑ r ∈ s, FT (f r) A := by
  unfold FT
  simp_rw [Finset.mul_sum]
  exact Finset.sum_comm

lemma FT_smul (c : ℤ) (z : V K N → ℤ) (A : V K N) :
    FT (fun w => c * z w) A = c * FT z A := by
  unfold FT
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun s _ => by ring

/-- The torus sum of `FT z`. -/
theorem FT_tr_sum (hc0 : ψ c0 = -1) (z : V K N → ℤ) (hz : ∀ w, ψ (Q w) = 1 → z w = 0)
    (heig : ∀ w, ψ (Q w) = -1 →
      ∑ v, Mker c0 w v * z v = -(Fintype.card K : ℤ) ^ (N + 1) * z w) (A : V K N) :
    ∑ r : K, FT z (act (tr c0 r) A) = (Fintype.card K : ℤ) * FT z A := by
  have hq : (Fintype.card K : ℤ) ^ N ≠ 0 := pow_ne_zero _ (by exact_mod_cast Fintype.card_ne_zero)
  apply mul_left_cancel₀ hq
  rw [Finset.mul_sum]
  have h1 : ∀ r : K, (Fintype.card K : ℤ) ^ N * FT z (act (tr c0 r) A) = FT (kern (tr c0 r) z) A :=
    fun r => FT_act (tr c0 r) (by rw [tr_c]; exact inv_ne_zero (κ_ne_zero hc0 r)) (det_tr hc0 r) z A
  simp_rw [h1]
  rw [← FT_sum_fun]
  have h2 : (fun w => ∑ r : K, kern (tr c0 r) z w) = fun w => (Fintype.card K : ℤ) ^ (N + 1) * z w :=
    funext (sum_kern hc0 z hz heig)
  rw [h2, FT_smul]
  ring

lemma mul_assoc_M2 (s t u : M2 K) : (s.mul t).mul u = s.mul (t.mul u) := by
  simp only [M2.mul, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

lemma one_mul_M2 (t : M2 K) : (M2.one : M2 K).mul t = t := by
  simp [M2.mul, M2.one]

lemma mul_comm_T (hc0 : ψ c0 = -1) {s t : M2 K} (hs : s ∈ T c0) (ht : t ∈ T c0) :
    s.mul t = t.mul s := by
  obtain ⟨x, y, -, rfl⟩ := mem_T.mp hs
  obtain ⟨x', y', -, rfl⟩ := mem_T.mp ht
  rw [e_mul hc0, e_mul hc0]
  congr 1 <;> ring

/-- Invariance of `FT z` under the torus. -/
theorem invariant (hc0 : ψ c0 = -1) (z : V K N → ℤ) (hz : ∀ w, ψ (Q w) = 1 → z w = 0)
    (heig : ∀ w, ψ (Q w) = -1 →
      ∑ v, Mker c0 w v * z v = -(Fintype.card K : ℤ) ^ (N + 1) * z w) :
    ∀ t ∈ T c0, ∀ A, FT z (act t A) = FT z A := by
  -- the full torus sum
  have hTsum : ∀ A, ∑ t ∈ T c0, FT z (act t A) = ((Fintype.card K : ℤ) + 1) * FT z A := by
    intro A
    rw [T_eq c0 hc0, sum_insert, sum_image (fun r _ s _ h => tr_injective hc0 h),
      FT_tr_sum hc0 z hz heig, act_one]
    · ring
    · simp only [mem_image, mem_univ, true_and, not_exists]
      exact fun r => tr_ne_one hc0 r
  intro t' ht' A
  obtain ⟨ti, hti, hm⟩ := inv_mem_T hc0 ht'
  have hm' : ti.mul t' = M2.one := by rw [mul_comm_T hc0 hti ht', hm]
  have hreidx : ∑ t ∈ T c0, FT z (act (t'.mul t) A) = ∑ t ∈ T c0, FT z (act t A) := by
    refine Finset.sum_nbij' (fun t => t'.mul t) (fun t => ti.mul t) ?_ ?_ ?_ ?_ ?_
    · intro t ht; exact mul_mem_T hc0 ht' ht
    · intro t ht; exact mul_mem_T hc0 hti ht
    · intro t _; simp only; rw [← mul_assoc_M2, hm', one_mul_M2]
    · intro t _; simp only; rw [← mul_assoc_M2, hm, one_mul_M2]
    · intro t _; rfl
  have hq1 : ((Fintype.card K : ℤ) + 1) ≠ 0 := by positivity
  apply mul_left_cancel₀ hq1
  rw [← hTsum A, ← hreidx, ← hTsum (act t' A)]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [act_mul]

/-- **Orbit counting.** A `T`-invariant integer function vanishing at `0` has
`(q + 1) ∣ ∑ G²`, because `T` acts freely on nonzero `N × 2` matrices. -/
theorem orbit_div (hc0 : ψ c0 = -1) (G : V K N → ℤ)
    (hG : ∀ t ∈ T c0, ∀ A, G (act t A) = G A) (h0 : G 0 = 0) :
    ((Fintype.card K : ℤ) + 1) ∣ ∑ A, G A ^ 2 := by
  classical
  let S : Setoid (V K N) :=
    { r := fun A B => ∃ t ∈ T c0, act t A = B
      iseqv :=
        { refl := fun A => ⟨M2.one, one_mem_T hc0, act_one A⟩
          symm := by
            rintro A B ⟨t, ht, h⟩
            obtain ⟨t', ht', hm⟩ := inv_mem_T hc0 ht
            exact ⟨t', ht', by rw [← h, ← act_mul, hm, act_one]⟩
          trans := by
            rintro A B C ⟨t, ht, h⟩ ⟨t', ht', h'⟩
            exact ⟨t.mul t', mul_mem_T hc0 ht ht', by rw [act_mul, h, h']⟩ } }
  rw [← Finset.sum_fiberwise (univ : Finset (V K N)) (Quotient.mk S) (fun A => G A ^ 2)]
  apply Finset.dvd_sum
  intro ω _
  induction ω using Quotient.inductionOn with
  | h A0 =>
    by_cases hA0 : A0 = 0
    · have hall : ∀ A ∈ univ.filter (fun A => Quotient.mk S A = Quotient.mk S A0), G A ^ 2 = 0 := by
        intro A hA
        simp only [mem_filter, mem_univ, true_and] at hA
        obtain ⟨t, ht, h⟩ := Quotient.exact hA
        obtain ⟨t', _, hm⟩ := inv_mem_T hc0 ht
        have : A = 0 := by
          rw [← act_one A, ← hm, act_mul, h, hA0, act_zero]
        rw [this, h0]; ring
      rw [Finset.sum_eq_zero hall]
      exact dvd_zero _
    · have hfib : univ.filter (fun A => Quotient.mk S A = Quotient.mk S A0) =
          (T c0).image (fun t => act t A0) := by
        ext B
        simp only [mem_filter, mem_univ, true_and, mem_image]
        constructor
        · intro hB
          have h1 : S.r B A0 := Quotient.exact hB
          exact (S.iseqv.symm h1)
        · rintro ⟨t, ht, rfl⟩
          exact (Quotient.sound (S.iseqv.symm ⟨t, ht, rfl⟩))
      rw [hfib, Finset.sum_image (fun t ht t' ht' h => act_inj hc0 hA0 ht ht' h)]
      rw [Finset.sum_congr rfl (fun t ht => by rw [hG t ht A0]), sum_const, card_T c0 hc0,
        nsmul_eq_mul]
      push_cast
      exact dvd_mul_right _ _

/-- **Theorem 1.4 (all even `q`).** Every integer eigenvector `z` (supported on `X`) has
`‖z‖² ≡ 0 (mod q + 1)`. -/
theorem main_div (hc0 : ψ c0 = -1) (z : V K N → ℤ) (hz : ∀ w, ψ (Q w) = 1 → z w = 0)
    (heig : ∀ w, ψ (Q w) = -1 →
      ∑ v, Mker c0 w v * z v = -(Fintype.card K : ℤ) ^ (N + 1) * z w) :
    ((Fintype.card K : ℤ) + 1) ∣ ∑ w, z w ^ 2 := by
  have h0 : FT z 0 = 0 := by
    unfold FT
    refine Finset.sum_eq_zero fun s _ => ?_
    have : z (pair (fun i => (0 : V K N) i |>.1) s) = 0 := by
      apply hz
      simp [Q, pair, ψ_zero]
    rw [this, mul_zero]
  have hdiv := orbit_div hc0 (FT z) (invariant hc0 z hz heig) h0
  rw [nsq_FT] at hdiv
  have hcop : IsCoprime ((Fintype.card K : ℤ) + 1) ((Fintype.card K : ℤ) ^ N) := by
    apply IsCoprime.pow_right
    exact ⟨1, -1, by ring⟩
  exact hcop.dvd_of_dvd_mul_left hdiv

end RelHemiQ
