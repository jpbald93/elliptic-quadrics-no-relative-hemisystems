import RelHemi.Basic

/-!
# The splitting lemma and the mod-3 theorem

`E_N` is the set of integer functions `f` on `V N`, supported on `X_N = {Q_N = 1}`,
with `F f = -2^N f`.  Splitting off one hyperbolic pair `V (n+1) = H ⊕ V n`,
`H = {0, e*, e, c}` (written `(0,0), (0,1), (1,0), (1,1)`), we prove

* `step_D`    : `D = f_e - f_{e*}` lies in `E_n`;
* `step_norm` : `2 ‖f‖² = 3 (‖f_0‖² + ‖f_c‖²) + ‖D‖²`.

No Parseval identity is needed: the norm identity uses only the symmetry of `F`.
By induction (base case `N = 0`, where `E_0 = 0`) this gives

* `three_dvd_nsq` : every `f ∈ E_N` has `3 ∣ ‖f‖²`.
-/

namespace RelHemi

open Finset

/-- The integral eigen-lattice `E_N`. -/
def IsE (N : ℕ) (f : V N → ℤ) : Prop :=
  (∀ w, Q w = 0 → f w = 0) ∧ ∀ w, F f w = -(2 : ℤ) ^ N * f w

section Step

variable {n : ℕ} (f : V (n + 1) → ℤ)

/-- The four slices of `f` over `H`. -/
abbrev f00 : V n → ℤ := slice f (0, 0)
abbrev f01 : V n → ℤ := slice f (0, 1)
abbrev f10 : V n → ℤ := slice f (1, 0)
abbrev f11 : V n → ℤ := slice f (1, 1)

lemma F_cons_expand (h : ZMod 2 × ZMod 2) (w : V n) :
    F f (Fin.cons h w) =
      sgn (BH h (0, 0)) * F (f00 f) w + sgn (BH h (0, 1)) * F (f01 f) w +
      sgn (BH h (1, 0)) * F (f10 f) w + sgn (BH h (1, 1)) * F (f11 f) w := by
  rw [F_cons, sum_H]

variable {f}

/-- The four coset equations. -/
lemma eqs (hf : ∀ w, F f w = -(2 : ℤ) ^ (n + 1) * f w) (w : V n) :
    F (f00 f) w + F (f01 f) w + F (f10 f) w + F (f11 f) w = -(2 : ℤ) ^ (n + 1) * f00 f w ∧
    F (f00 f) w - F (f01 f) w + F (f10 f) w - F (f11 f) w = -(2 : ℤ) ^ (n + 1) * f10 f w ∧
    F (f00 f) w + F (f01 f) w - F (f10 f) w - F (f11 f) w = -(2 : ℤ) ^ (n + 1) * f01 f w ∧
    F (f00 f) w - F (f01 f) w - F (f10 f) w + F (f11 f) w = -(2 : ℤ) ^ (n + 1) * f11 f w := by
  have e00 : F f (Fin.cons (0, 0) w) = -(2 : ℤ) ^ (n + 1) * f00 f w := hf _
  have e10 : F f (Fin.cons (1, 0) w) = -(2 : ℤ) ^ (n + 1) * f10 f w := hf _
  have e01 : F f (Fin.cons (0, 1) w) = -(2 : ℤ) ^ (n + 1) * f01 f w := hf _
  have e11 : F f (Fin.cons (1, 1) w) = -(2 : ℤ) ^ (n + 1) * f11 f w := hf _
  rw [F_cons_expand] at e00 e10 e01 e11
  simp only [BH, mul_zero, add_zero, mul_one, one_mul, zero_add, sgn_zero,
    sgn_one] at e00 e10 e01 e11
  have h11 : (1 : ZMod 2) + 1 = 0 := rfl
  rw [h11, sgn_zero] at e11
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination e00
  · linear_combination e10
  · linear_combination e01
  · linear_combination e11

/-- The difference `D = f_e - f_{e*}`. -/
def Dpart (f : V (n + 1) → ℤ) : V n → ℤ := fun w => f10 f w - f01 f w

lemma step_D (hf : IsE (n + 1) f) : IsE n (Dpart f) := by
  refine ⟨fun w hw => ?_, fun w => ?_⟩
  · have a1 : f10 f w = 0 := hf.1 _ (by rw [Q_cons, hw]; rfl)
    have a2 : f01 f w = 0 := hf.1 _ (by rw [Q_cons, hw]; rfl)
    simp [Dpart, a1, a2]
  · obtain ⟨_, e10, e01, _⟩ := eqs hf.2 w
    unfold Dpart
    rw [F_sub]
    refine mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0) ?_
    linear_combination e10 - e01

lemma step_norm (hf : IsE (n + 1) f) :
    2 * nsq f = 3 * (nsq (f00 f) + nsq (f11 f)) + nsq (Dpart f) := by
  -- the auxiliary functions `U = f_e + f_{e*}` and `G = f_0 - f_c`
  set U : V n → ℤ := fun w => f10 f w + f01 f w with hU
  set G : V n → ℤ := fun w => f00 f w - f11 f w with hG
  have FU : ∀ w, F U w = -(2 : ℤ) ^ n * G w := by
    intro w
    obtain ⟨e00, _, _, e11⟩ := eqs hf.2 w
    rw [hU, F_add]
    refine mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0) ?_
    simp only [hG]
    linear_combination e00 - e11
  have FG : ∀ w, F G w = -(2 : ℤ) ^ n * U w := by
    intro w
    obtain ⟨_, e10, e01, _⟩ := eqs hf.2 w
    rw [hG, F_sub]
    refine mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0) ?_
    simp only [hU]
    linear_combination e10 + e01
  -- `‖U‖ = ‖G‖` from the symmetry of `F`
  have hUG : ip U U = ip G G := by
    have h := ip_F_comm U G
    unfold ip at h ⊢
    simp_rw [FU, FG] at h
    have h' : (-(2 : ℤ) ^ n) * ∑ v, G v * G v = (-(2 : ℤ) ^ n) * ∑ v, U v * U v := by
      rw [Finset.mul_sum, Finset.mul_sum]
      calc ∑ v, -(2 : ℤ) ^ n * (G v * G v) = ∑ v, -(2 : ℤ) ^ n * G v * G v :=
            Finset.sum_congr rfl fun v _ => by ring
        _ = ∑ v, U v * (-(2 : ℤ) ^ n * U v) := h
        _ = ∑ v, -(2 : ℤ) ^ n * (U v * U v) := Finset.sum_congr rfl fun v _ => by ring
    have h2 : (-(2 : ℤ) ^ n) ≠ 0 := neg_ne_zero.mpr (pow_ne_zero _ two_ne_zero)
    exact (mul_left_cancel₀ h2 h').symm
  -- disjoint supports of `f_0` and `f_c`
  have disj : ∀ w, f00 f w * f11 f w = 0 := by
    intro w
    rcases zmod2_cases (Q w) with hq | hq
    · have : f00 f w = 0 := hf.1 _ (by rw [Q_cons, hq]; rfl)
      simp [this]
    · have : f11 f w = 0 := hf.1 _ (by rw [Q_cons, hq]; rfl)
      simp [this]
  have hG2 : ip G G = nsq (f00 f) + nsq (f11 f) := by
    unfold nsq ip
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun w _ => ?_
    simp only [hG]
    linear_combination (-2 : ℤ) * disj w
  have hpar : ip U U + nsq (Dpart f) = 2 * nsq (f10 f) + 2 * nsq (f01 f) := by
    unfold nsq ip Dpart
    rw [← Finset.sum_add_distrib, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun w _ => ?_
    simp only [hU]; ring
  have hsplit : nsq f = nsq (f00 f) + nsq (f01 f) + nsq (f10 f) + nsq (f11 f) := by
    unfold nsq ip
    rw [sum_V_succ, sum_H]
    rfl
  linear_combination 2 * hsplit - hpar + hUG + hG2

end Step

/-- **Theorem.** Every `f ∈ E_N` has `‖f‖² ≡ 0 (mod 3)`. -/
theorem three_dvd_nsq : ∀ (N : ℕ) (f : V N → ℤ), IsE N f → (3 : ℤ) ∣ nsq f
  | 0, f, hf => by
      have h0 : ∀ w : V 0, f w = 0 := fun w => hf.1 w (by simp [Q])
      simp [nsq, ip, h0]
  | n + 1, f, hf => by
      have hD := three_dvd_nsq n _ (step_D hf)
      have hn := step_norm hf
      omega

end RelHemi
