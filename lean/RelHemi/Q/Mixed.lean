import RelHemi.Q.Field

/-!
# The mixed model of the Weil representation of `SL(2, q)`

`V K N = Fin N → K × K` is `K^{2N} = U ⊕ U*` written as pairs `(uᵢ, uᵢ*)`, with the hyperbolic
form `Q` and its polar form `B`.  The same type is used for `N × 2` matrices with rows `(uᵢ, ûᵢ)`.

* `FT`   : the partial Fourier transform `(FT z)(u, û) = ∑_{s} ψ(û · s) z(u, s)`;
* `act`  : right multiplication of an `N × 2` matrix by a `2 × 2` matrix `t`;
* `kern` : the unnormalised kernel `∑_v ψ(c⁻¹(a Q w + B(w,v) + d Q v)) z v`.

Main results:
* `FT_act` : `q^N · FT z (A t) = FT (kern t z) A` whenever `c ≠ 0` and `ad + bc = 1`
  (so `kern t = q^N ω(t)` where `ω(t) = FT⁻¹ ∘ R_t ∘ FT`);
* `nsq_FT` : `‖FT z‖² = q^N ‖z‖²` (Parseval).
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

/-- `K^{2N}` as `N` pairs (also: `N × 2` matrices). -/
abbrev V (K : Type*) (N : ℕ) := Fin N → K × K

/-- The hyperbolic quadratic form. -/
def Q (w : V K N) : K := ∑ i, (w i).1 * (w i).2

/-- Its polar form. -/
def B (w v : V K N) : K := ∑ i, ((w i).1 * (v i).2 + (w i).2 * (v i).1)

/-- Glue two coordinate vectors into a vector of pairs. -/
def pair (u s : Fin N → K) : V K N := fun i => (u i, s i)

lemma sum_V (f : V K N → ℤ) :
    ∑ w, f w = ∑ u : Fin N → K, ∑ s : Fin N → K, f (pair u s) := by
  rw [← Fintype.sum_prod_type' (fun u s => f (pair u s))]
  exact Fintype.sum_equiv (Equiv.arrowProdEquivProdArrow _ _ _) _ _ (fun w => rfl)

/-- The partial Fourier transform. -/
def FT (z : V K N → ℤ) (A : V K N) : ℤ :=
  ∑ s : Fin N → K, ψ (∑ i, (A i).2 * s i) * z (pair (fun i => (A i).1) s)

/-- `2 × 2` matrices `[[a, b], [c, d]]`. -/
@[ext] structure M2 (K : Type*) where
  a : K
  b : K
  c : K
  d : K
deriving DecidableEq

/-- Right multiplication of the `N × 2` matrix with rows `A i` by `t`. -/
def act (t : M2 K) (A : V K N) : V K N :=
  fun i => (t.a * (A i).1 + t.c * (A i).2, t.b * (A i).1 + t.d * (A i).2)

/-- The unnormalised kernel of `ω(t)` (for `c ≠ 0`). -/
def kern (t : M2 K) (z : V K N → ℤ) (w : V K N) : ℤ :=
  ∑ v, ψ (t.c⁻¹ * (t.a * Q w + B w v + t.d * Q v)) * z v

lemma exp_identity (a c d : K) (u uh s v1 v2 : Fin N → K) :
    (∑ i, uh i * s i) + c⁻¹ * (a * Q (pair u s) + B (pair u s) (pair v1 v2) + d * Q (pair v1 v2)) =
      (∑ i, (uh i + c⁻¹ * (a * u i + v1 i)) * s i) +
        c⁻¹ * ((∑ i, u i * v2 i) + d * Q (pair v1 v2)) := by
  simp only [Q, B, pair, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

lemma inner_sum (t : M2 K) (hc : t.c ≠ 0) (hdet : t.a * t.d + t.b * t.c = 1)
    (u uh v1 v2 : Fin N → K) :
    ∑ s : Fin N → K, ψ (∑ i, uh i * s i) *
        ψ (t.c⁻¹ * (t.a * Q (pair u s) + B (pair u s) (pair v1 v2) + t.d * Q (pair v1 v2))) =
      if v1 = (fun i => t.a * u i + t.c * uh i) then
        (Fintype.card K : ℤ) ^ N * ψ (∑ i, (t.b * u i + t.d * uh i) * v2 i) else 0 := by
  have h2 := two_eq_zero_K (K := K)
  simp_rw [← ψ_add, exp_identity, ψ_add]
  rw [← Finset.sum_mul]
  rw [sum_ψ_dot]
  have hiff : (fun i => uh i + t.c⁻¹ * (t.a * u i + v1 i)) = 0 ↔
      v1 = (fun i => t.a * u i + t.c * uh i) := by
    constructor
    · intro h
      funext i
      have hi := congrFun h i
      simp only [Pi.zero_apply] at hi
      have : t.c * (uh i + t.c⁻¹ * (t.a * u i + v1 i)) = 0 := by rw [hi, mul_zero]
      rw [mul_add, ← mul_assoc, mul_inv_cancel₀ hc, one_mul] at this
      have := eq_of_add_eq_zero_K (x := v1 i) (y := t.a * u i + t.c * uh i)
        (by linear_combination this)
      exact this
    · intro h
      funext i
      rw [h]
      simp only [Pi.zero_apply]
      field_simp
      linear_combination (t.c * uh i + t.a * u i) * h2
  by_cases hv : v1 = (fun i => t.a * u i + t.c * uh i)
  · rw [if_pos (hiff.mpr hv), if_pos hv]
    congr 1
    congr 1
    rw [hv]
    simp only [Q, pair, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hb : t.c⁻¹ * (1 + t.a * t.d) = t.b := by
      have : 1 + t.a * t.d = t.b * t.c := by linear_combination -hdet + (t.a * t.d) * h2
      rw [this, mul_comm t.b, ← mul_assoc, inv_mul_cancel₀ hc, one_mul]
    rw [← hb]
    field_simp
    ring
  · rw [if_neg (fun h => hv (hiff.mp h)), if_neg hv, zero_mul]

/-- **The kernel formula.** If `c ≠ 0` and `ad + bc = 1`, then
`q^N · FT z (A t) = FT (kern t z) A`. -/
theorem FT_act (t : M2 K) (hc : t.c ≠ 0) (hdet : t.a * t.d + t.b * t.c = 1)
    (z : V K N → ℤ) (A : V K N) :
    (Fintype.card K : ℤ) ^ N * FT z (act t A) = FT (kern t z) A := by
  set u : Fin N → K := fun i => (A i).1 with hu
  set uh : Fin N → K := fun i => (A i).2 with huh
  unfold FT kern
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  rw [sum_V]
  have key : ∀ v1 v2 : Fin N → K,
      ∑ s : Fin N → K, ψ (∑ i, (A i).2 * s i) *
          (ψ (t.c⁻¹ * (t.a * Q (pair (fun i => (A i).1) s) + B (pair (fun i => (A i).1) s) (pair v1 v2)
            + t.d * Q (pair v1 v2))) * z (pair v1 v2)) =
        if v1 = (fun i => t.a * u i + t.c * uh i) then
          (Fintype.card K : ℤ) ^ N * ψ (∑ i, (t.b * u i + t.d * uh i) * v2 i) * z (pair v1 v2)
        else 0 := by
    intro v1 v2
    have := inner_sum t hc hdet u uh v1 v2
    simp_rw [← mul_assoc]
    rw [← Finset.sum_mul, this]
    split_ifs <;> ring
  simp_rw [key]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true]
  refine Finset.sum_congr rfl fun v2 _ => ?_
  simp only [act, hu, huh]
  ring

/-- Parseval for the partial Fourier transform. -/
theorem nsq_FT (z : V K N → ℤ) :
    ∑ A, FT z A ^ 2 = (Fintype.card K : ℤ) ^ N * ∑ w, z w ^ 2 := by
  rw [sum_V, sum_V, Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  -- for fixed `u`
  have hsq : ∀ uh : Fin N → K, FT z (pair u uh) ^ 2 =
      ∑ s : Fin N → K, ∑ s' : Fin N → K,
        ψ (∑ i, (s i + s' i) * uh i) * (z (pair u s) * z (pair u s')) := by
    intro uh
    unfold FT
    rw [sq, Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun s' _ => ?_
    simp only [pair]
    have : ψ (∑ i, (s i + s' i) * uh i) = ψ (∑ i, uh i * s i) * ψ (∑ i, uh i * s' i) := by
      rw [← ψ_add, ← Finset.sum_add_distrib]
      congr 1
      exact Finset.sum_congr rfl fun i _ => by ring
    rw [this]; ring
  simp_rw [hsq]
  rw [Finset.sum_comm]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, sum_ψ_dot]
  rw [Finset.sum_eq_single s]
  · have : (fun i => s i + s i) = (0 : Fin N → K) := by
      funext i; exact add_self_K _
    rw [if_pos this]; ring
  · intro s' _ hs'
    have : (fun i => s i + s' i) ≠ (0 : Fin N → K) := by
      intro h
      apply hs'
      funext i
      exact (eq_of_add_eq_zero_K (congrFun h i)).symm
    rw [if_neg this, zero_mul]
  · simp

end RelHemiQ
