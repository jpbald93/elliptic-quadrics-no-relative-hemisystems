import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# The binary hyperbolic space and its symplectic Fourier transform

`V N = 𝔽₂^{2N}` is written as `N` hyperbolic pairs `(uᵢ, uᵢ*)`, with the hyperbolic
quadratic form `Q_N(w) = ∑ uᵢ uᵢ*` and its polar form `B`.  The (unnormalised)
symplectic Fourier transform of `f : V N → ℤ` is `F f (w) = ∑_v (-1)^{B(w,v)} f(v)`.

Main facts proved here:
* `sum_sgn_B`   : `∑_v (-1)^{B(w,v)} = 4^N [w = 0]`  (character orthogonality),
* `F_F`         : `F (F f) = 4^N f`,
* `ip_F_comm`   : `⟨F a, b⟩ = ⟨a, F b⟩`,
* `nsq_F`       : `‖F f‖² = 4^N ‖f‖²`  (Parseval),
* `F_cons`      : the decomposition of `F` along `V (n+1) = H ⊕ V n`.
-/

namespace RelHemi

open Finset

/-- `V N = 𝔽₂^{2N}`, as `N` hyperbolic pairs. -/
abbrev V (N : ℕ) := Fin N → ZMod 2 × ZMod 2

/-- The hyperbolic quadratic form `Q_N(w) = ∑ uᵢ uᵢ*`. -/
def Q {N : ℕ} (w : V N) : ZMod 2 := ∑ i, (w i).1 * (w i).2

/-- The polar form on one hyperbolic pair. -/
def BH (h k : ZMod 2 × ZMod 2) : ZMod 2 := h.1 * k.2 + h.2 * k.1

/-- The polar (symplectic) form of `Q_N`. -/
def B {N : ℕ} (w v : V N) : ZMod 2 := ∑ i, BH (w i) (v i)

/-- The sign character `x ↦ (-1)^x` of `𝔽₂`. -/
def sgn (x : ZMod 2) : ℤ := if x = 0 then 1 else -1

/-- The unnormalised symplectic Fourier transform. -/
def F {N : ℕ} (f : V N → ℤ) (w : V N) : ℤ := ∑ v, sgn (B w v) * f v

/-- Standard inner product of integer functions on `V N`. -/
def ip {N : ℕ} (f g : V N → ℤ) : ℤ := ∑ v, f v * g v

/-- Squared norm. -/
def nsq {N : ℕ} (f : V N → ℤ) : ℤ := ip f f

/-! ### Small facts about `𝔽₂` -/

lemma zmod2_cases (x : ZMod 2) : x = 0 ∨ x = 1 := by
  fin_cases x <;> simp

@[simp] lemma sgn_zero : sgn 0 = 1 := rfl

@[simp] lemma sgn_one : sgn 1 = -1 := rfl

lemma sgn_add (x y : ZMod 2) : sgn (x + y) = sgn x * sgn y := by
  fin_cases x <;> fin_cases y <;> rfl

lemma sgn_mul_self (x : ZMod 2) : sgn x * sgn x = 1 := by
  fin_cases x <;> rfl

lemma sum_Z2 {M : Type*} [AddCommMonoid M] (g : ZMod 2 → M) : ∑ x, g x = g 0 + g 1 :=
  Fin.sum_univ_two g

lemma sum_H {M : Type*} [AddCommMonoid M] (g : ZMod 2 × ZMod 2 → M) :
    ∑ h, g h = g (0, 0) + g (0, 1) + g (1, 0) + g (1, 1) := by
  rw [Fintype.sum_prod_type, sum_Z2, sum_Z2, sum_Z2]; simp only [add_assoc]

/-! ### Bilinearity of `B` -/

lemma BH_comm (h k : ZMod 2 × ZMod 2) : BH h k = BH k h := by
  unfold BH; ring

lemma BH_add_left (h h' k : ZMod 2 × ZMod 2) : BH (h + h') k = BH h k + BH h' k := by
  unfold BH; simp only [Prod.fst_add, Prod.snd_add]; ring

lemma BH_self (h : ZMod 2 × ZMod 2) : BH h h = 0 := by
  obtain ⟨a, b⟩ := h
  fin_cases a <;> fin_cases b <;> rfl

lemma B_comm {N : ℕ} (w v : V N) : B w v = B v w := by
  unfold B; exact Finset.sum_congr rfl fun i _ => BH_comm _ _

lemma B_add_left {N : ℕ} (w u v : V N) : B (w + u) v = B w v + B u v := by
  unfold B; rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => BH_add_left _ _ _

lemma B_self {N : ℕ} (w : V N) : B w w = 0 := by
  unfold B; exact Finset.sum_eq_zero fun i _ => BH_self _

lemma V_add_eq_zero_iff {N : ℕ} (w u : V N) : w + u = 0 ↔ w = u := by
  have key : ∀ x y : ZMod 2 × ZMod 2, x + y = 0 ↔ x = y := by decide
  simp only [funext_iff, Pi.add_apply, Pi.zero_apply]
  exact forall_congr' fun i => key _ _

/-! ### Splitting off the first hyperbolic pair -/

lemma sum_V_succ {n : ℕ} {M : Type*} [AddCommMonoid M] (g : V (n + 1) → M) :
    ∑ v, g v = ∑ h : ZMod 2 × ZMod 2, ∑ w : V n, g (Fin.cons h w) := by
  rw [← Fintype.sum_prod_type' (fun h w => g (Fin.cons h w))]
  exact (Fintype.sum_equiv (Fin.consEquiv fun _ => ZMod 2 × ZMod 2) _ _ (fun p => rfl)).symm

lemma Q_cons {n : ℕ} (h : ZMod 2 × ZMod 2) (w : V n) :
    Q (Fin.cons h w : V (n + 1)) = h.1 * h.2 + Q w := by
  simp [Q, Fin.sum_univ_succ]

lemma B_cons {n : ℕ} (h k : ZMod 2 × ZMod 2) (w v : V n) :
    B (Fin.cons h w : V (n + 1)) (Fin.cons k v) = BH h k + B w v := by
  simp [B, Fin.sum_univ_succ]

lemma cons_eq_zero_iff {n : ℕ} (h : ZMod 2 × ZMod 2) (w : V n) :
    (Fin.cons h w : V (n + 1)) = 0 ↔ h = 0 ∧ w = 0 := by
  have h0 : (0 : V (n + 1)) = Fin.cons (0 : ZMod 2 × ZMod 2) (0 : V n) :=
    (Fin.cons_self_tail 0).symm
  rw [h0, Fin.cons_inj]

/-- The slice of `f : V (n+1) → ℤ` over the vector `h` of the first hyperbolic pair. -/
def slice {n : ℕ} (f : V (n + 1) → ℤ) (h : ZMod 2 × ZMod 2) : V n → ℤ :=
  fun w => f (Fin.cons h w)

lemma F_cons {n : ℕ} (f : V (n + 1) → ℤ) (h : ZMod 2 × ZMod 2) (w : V n) :
    F f (Fin.cons h w) = ∑ k, sgn (BH h k) * F (slice f k) w := by
  unfold F slice
  rw [sum_V_succ]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [B_cons, sgn_add]; ring

/-! ### Character orthogonality, inversion, symmetry and Parseval -/

lemma sum_sgn_BH (h : ZMod 2 × ZMod 2) :
    ∑ k, sgn (BH h k) = if h = 0 then (4 : ℤ) else 0 := by
  revert h; decide

lemma sum_sgn_B : ∀ {N : ℕ} (w : V N), ∑ v, sgn (B w v) = if w = 0 then (4 : ℤ) ^ N else 0
  | 0, w => by
      have hw : w = 0 := Subsingleton.elim _ _
      simp [hw, B]
  | n + 1, w => by
      obtain ⟨h, w', rfl⟩ : ∃ h w', w = (Fin.cons h w' : V (n + 1)) :=
        ⟨w 0, Fin.tail w, (Fin.cons_self_tail w).symm⟩
      rw [sum_V_succ]
      simp_rw [B_cons, sgn_add]
      rw [← Finset.sum_mul_sum, sum_sgn_BH, sum_sgn_B w']
      simp only [cons_eq_zero_iff]
      by_cases hh : h = 0 <;> by_cases hw : w' = 0 <;> simp [hh, hw, pow_succ, mul_comm]

/-- Fourier inversion: `F (F f) = 4^N f`. -/
lemma F_F {N : ℕ} (f : V N → ℤ) (w : V N) : F (F f) w = 4 ^ N * f w := by
  unfold F
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have key : ∀ u, ∑ v, sgn (B w v) * (sgn (B v u) * f u) = (∑ v, sgn (B (w + u) v)) * f u := by
    intro u
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [B_add_left, sgn_add, B_comm v u]; ring
  simp_rw [key, sum_sgn_B, V_add_eq_zero_iff]
  rw [Finset.sum_eq_single w]
  · simp
  · intro u _ hu
    simp [Ne.symm hu]
  · simp

/-- `F` is symmetric for the standard inner product. -/
lemma ip_F_comm {N : ℕ} (a b : V N → ℤ) : ip (F a) b = ip a (F b) := by
  unfold ip F
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun w _ => ?_
  rw [B_comm]; ring

/-- Parseval: `‖F f‖² = 4^N ‖f‖²`. -/
lemma nsq_F {N : ℕ} (f : V N → ℤ) : nsq (F f) = 4 ^ N * nsq f := by
  unfold nsq
  rw [ip_F_comm]
  unfold ip
  simp_rw [F_F, Finset.mul_sum]
  exact Finset.sum_congr rfl fun v _ => by ring

/-! ### Linearity -/

lemma F_add {N : ℕ} (f g : V N → ℤ) (w : V N) :
    F (fun v => f v + g v) w = F f w + F g w := by
  unfold F; rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun v _ => by ring

lemma F_sub {N : ℕ} (f g : V N → ℤ) (w : V N) :
    F (fun v => f v - g v) w = F f w - F g w := by
  unfold F; rw [← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun v _ => by ring

lemma card_V (N : ℕ) : Fintype.card (V N) = 4 ^ N := by
  simp [V, Fintype.card_prod, ZMod.card]

end RelHemi
