import RelHemi.Basic

/-!
# The number of points of `X_N = {Q_N = 1}`

* `cardX_succ`     : `|X_{n+1}| = 2 |X_n| + 4^n`;
* `cardX_formula`  : `2 |X_N| + 2^N = 4^N`, i.e. `|X_N| = 2^{N-1} (2^N - 1)`;
* `cardX_mod_three`: `|X_N| ≡ N (mod 2)` read modulo `3`, i.e. `|X_N| % 3 = N % 2`.
-/

namespace RelHemi

open Finset

/-- `|X_N|`, the number of `w ∈ 𝔽₂^{2N}` with `Q_N(w) = 1`. -/
def cardX (N : ℕ) : ℕ := (univ.filter (fun w : V N => Q w = 1)).card

lemma cardX_eq (N : ℕ) : cardX N = ∑ w : V N, if Q w = 1 then 1 else 0 := by
  unfold cardX; rw [Finset.card_filter]

lemma cardX_zero : cardX 0 = 0 := by
  rw [cardX_eq]
  refine Finset.sum_eq_zero fun w _ => ?_
  have : Q w = 0 := by simp [Q]
  simp [this]

lemma cardX_succ (n : ℕ) : cardX (n + 1) = 2 * cardX n + 4 ^ n := by
  have hcomp : (∑ w : V n, if Q w = 0 then 1 else 0) + cardX n = 4 ^ n := by
    rw [cardX_eq, ← Finset.sum_add_distrib, ← card_V n, ← Finset.card_univ,
      Finset.card_eq_sum_ones]
    refine Finset.sum_congr rfl fun w _ => ?_
    rcases zmod2_cases (Q w) with h | h <;> simp [h]
  have h11 : ∀ w : V n, (if (1 : ZMod 2) * 1 + Q w = 1 then 1 else 0) =
      (if Q w = 0 then 1 else 0 : ℕ) := by
    intro w
    rcases zmod2_cases (Q w) with h | h
    · simp [h]
    · rw [h]; decide
  rw [cardX_eq, sum_V_succ, sum_H]
  simp only [Q_cons, h11]
  simp only [mul_zero, zero_mul, zero_add]
  rw [← cardX_eq]
  omega

lemma cardX_formula (N : ℕ) : 2 * cardX N + 2 ^ N = 4 ^ N := by
  induction N with
  | zero => simp [cardX_zero]
  | succ n ih => rw [cardX_succ, pow_succ, pow_succ]; omega

lemma cardX_mod_three (N : ℕ) : cardX N % 3 = N % 2 := by
  induction N with
  | zero => simp [cardX_zero]
  | succ n ih =>
    rw [cardX_succ]
    have h4 : 4 ^ n % 3 = 1 := by
      rw [Nat.pow_mod]; norm_num
    generalize 4 ^ n = t at h4 ⊢
    rcases Nat.mod_two_eq_zero_or_one n with h | h
    · have h' : (n + 1) % 2 = 1 := by omega
      rw [h'] ; rw [h] at ih; omega
    · have h' : (n + 1) % 2 = 0 := by omega
      rw [h'] ; rw [h] at ih; omega

end RelHemi
