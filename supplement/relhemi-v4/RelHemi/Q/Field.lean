import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.FieldTheory.Finite.Basic

/-!
# The canonical additive character of a finite field of characteristic two

`K` is a finite field of characteristic `2` with `q` elements.  The Artin–Schreier image
`AS K = {r² + r}` is an additive subgroup of index `2` (it is the kernel of the absolute
trace), and `ψ x = 1` for `x ∈ AS K`, `ψ x = -1` otherwise.  We prove
* `ψ_add`       : `ψ (x + y) = ψ x * ψ y`,
* `ψ_mul_self`  : `ψ (x * x) = ψ x`,
* `exists_ψ_neg`: `ψ` is nontrivial,
* `sum_ψ_mul`   : `∑ₓ ψ (c x) = q [c = 0]`,
* `sum_ψ_dot`   : `∑_{s ∈ K^N} ψ (x · s) = q^N [x = 0]`.
No trace map is needed.
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2]

lemma two_eq_zero_K : (2 : K) = 0 := by
  have := CharP.cast_eq_zero K 2
  exact_mod_cast this

lemma add_self_K (x : K) : x + x = 0 := CharTwo.add_self_eq_zero x

lemma neg_K (x : K) : -x = x := CharTwo.neg_eq x

lemma eq_of_add_eq_zero_K {x y : K} (h : x + y = 0) : x = y := by
  have : x = -y := eq_neg_of_add_eq_zero_left h
  rwa [neg_K] at this

lemma mul_self_inj_K {x y : K} (h : x * x = y * y) : x = y := by
  have h1 : (x + y) * (x + y) = 0 := by
    rw [CharTwo.add_mul_self, h, add_self_K]
  exact eq_of_add_eq_zero_K (mul_self_eq_zero.mp h1)

variable (K) in
/-- The Artin–Schreier image `{r² + r}`. -/
def AS : Finset K := univ.image (fun r : K => r * r + r)

lemma mem_AS {x : K} : x ∈ AS K ↔ ∃ r, r * r + r = x := by
  simp [AS]

lemma zero_mem_AS : (0 : K) ∈ AS K := mem_AS.mpr ⟨0, by ring⟩

lemma mul_self_add_mem_AS (x : K) : x * x + x ∈ AS K := mem_AS.mpr ⟨x, rfl⟩

lemma AS_add {x y : K} (hx : x ∈ AS K) (hy : y ∈ AS K) : x + y ∈ AS K := by
  obtain ⟨r, rfl⟩ := mem_AS.mp hx
  obtain ⟨s, rfl⟩ := mem_AS.mp hy
  exact mem_AS.mpr ⟨r + s, by rw [CharTwo.add_mul_self]; ring⟩

lemma fiber_AS (r : K) :
    univ.filter (fun a : K => a * a + a = r * r + r) = {r, r + 1} := by
  ext a
  simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
  constructor
  · intro h
    have h2 := two_eq_zero_K (K := K)
    have hprod : (a + r) * (a + r + 1) = 0 := by
      linear_combination h + (a * r + r * r + r) * h2
    rcases mul_eq_zero.mp hprod with h3 | h3
    · exact Or.inl (eq_of_add_eq_zero_K h3)
    · right
      have : a = -(r + 1) := by linear_combination h3
      rwa [neg_K] at this
  · rintro (rfl | rfl)
    · rfl
    · have h2 := two_eq_zero_K (K := K)
      linear_combination (r + 1) * h2

lemma card_AS : 2 * (AS K).card = Fintype.card K := by
  have h := Finset.card_eq_sum_card_image (fun r : K => r * r + r) univ
  rw [Finset.card_univ] at h
  rw [h]
  have hfib : ∀ b ∈ AS K, (univ.filter (fun a : K => a * a + a = b)).card = 2 := by
    intro b hb
    obtain ⟨r, rfl⟩ := mem_AS.mp hb
    rw [fiber_AS, card_pair]
    intro hr
    have : (1 : K) = 0 := by linear_combination -hr
    exact one_ne_zero this
  change 2 * (AS K).card = ∑ b ∈ AS K, (univ.filter (fun a : K => a * a + a = b)).card
  rw [Finset.sum_congr rfl hfib, sum_const, smul_eq_mul, mul_comm]

lemma card_not_AS : (univ.filter (fun z : K => z ∉ AS K)).card = (AS K).card := by
  have h := Finset.filter_card_add_filter_neg_card_eq_card (s := (univ : Finset K)) (fun z => z ∈ AS K)
  have h1 : (univ.filter (fun z : K => z ∈ AS K)) = AS K := by
    ext z; simp
  rw [h1, card_univ] at h
  have h2 := card_AS (K := K)
  omega

lemma add_mem_AS_of_not {x y : K} (hx : x ∉ AS K) (hy : y ∉ AS K) : x + y ∈ AS K := by
  have hsub : (AS K).image (fun a => x + a) ⊆ univ.filter (fun z => z ∉ AS K) := by
    intro z hz
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hz
    simp only [mem_filter, mem_univ, true_and]
    intro h
    apply hx
    have := AS_add h ha
    rwa [add_assoc, add_self_K, add_zero] at this
  have hcard : (univ.filter (fun z => z ∉ AS K)).card ≤ ((AS K).image (fun a => x + a)).card := by
    rw [card_image_of_injective _ (add_right_injective x), card_not_AS]
  have heq := eq_of_subset_of_card_le hsub hcard
  have hy' : y ∈ univ.filter (fun z => z ∉ AS K) := by simp [hy]
  rw [← heq] at hy'
  obtain ⟨a, ha, rfl⟩ := mem_image.mp hy'
  rwa [← add_assoc, add_self_K, zero_add]

/-- The canonical additive character `(-1)^{Tr x}` of `K`. -/
def ψ (x : K) : ℤ := if x ∈ AS K then 1 else -1

lemma ψ_zero : ψ (0 : K) = 1 := by simp [ψ, zero_mem_AS]

lemma ψ_add (x y : K) : ψ (x + y) = ψ x * ψ y := by
  by_cases hx : x ∈ AS K <;> by_cases hy : y ∈ AS K
  · simp [ψ, hx, hy, AS_add hx hy]
  · have : x + y ∉ AS K := by
      intro h; apply hy
      have := AS_add h hx
      rwa [add_comm x y, add_assoc, add_self_K, add_zero] at this
    simp [ψ, hx, hy, this]
  · have : x + y ∉ AS K := by
      intro h; apply hx
      have := AS_add h hy
      rwa [add_assoc, add_self_K, add_zero] at this
    simp [ψ, hx, hy, this]
  · simp [ψ, hx, hy, add_mem_AS_of_not hx hy]

lemma ψ_mul_ψ (x : K) : ψ x * ψ x = 1 := by
  unfold ψ; split_ifs <;> norm_num

lemma ψ_cases (x : K) : ψ x = 1 ∨ ψ x = -1 := by
  unfold ψ; split_ifs <;> simp

lemma ψ_mul_self (x : K) : ψ (x * x) = ψ x := by
  have h : x * x = x + (x * x + x) := by
    rw [← add_assoc, add_comm x (x * x), add_assoc, add_self_K, add_zero]
  rw [h, ψ_add]
  simp [ψ, mul_self_add_mem_AS]

lemma exists_ψ_neg : ∃ c : K, ψ c = -1 := by
  have h := card_AS (K := K)
  have hpos : 0 < Fintype.card K := Fintype.card_pos
  have : AS K ≠ univ := by
    intro he
    rw [he, card_univ] at h
    omega
  obtain ⟨c, hc⟩ : ∃ c, c ∉ AS K := by
    by_contra hcon
    push_neg at hcon
    exact this (eq_univ_of_forall hcon)
  exact ⟨c, by simp [ψ, hc]⟩

lemma sum_ψ : ∑ x : K, ψ x = 0 := by
  obtain ⟨c, hc⟩ := exists_ψ_neg (K := K)
  have h : ∑ x : K, ψ x = ∑ x : K, ψ (x + c) :=
    (Fintype.sum_equiv (Equiv.addRight c) _ _ (fun x => rfl)).symm
  simp_rw [ψ_add, hc, mul_neg, mul_one, sum_neg_distrib] at h
  linarith

lemma sum_ψ_mul (c : K) : ∑ x : K, ψ (c * x) = if c = 0 then (Fintype.card K : ℤ) else 0 := by
  by_cases hc : c = 0
  · simp [hc, ψ_zero]
  · rw [if_neg hc, ← sum_ψ (K := K)]
    exact Fintype.sum_bijective (fun x => c * x) (mulLeft_bijective₀ c hc) _ _ (fun x => rfl)

lemma ψ_sum {ι : Type*} (s : Finset ι) (f : ι → K) : ψ (∑ i ∈ s, f i) = ∏ i ∈ s, ψ (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [ψ_zero]
  | insert a s ha ih => rw [sum_insert ha, prod_insert ha, ψ_add, ih]

/-- Character orthogonality on `K^N`. -/
lemma sum_ψ_dot {N : ℕ} (x : Fin N → K) :
    ∑ s : Fin N → K, ψ (∑ i, x i * s i) = if x = 0 then (Fintype.card K : ℤ) ^ N else 0 := by
  simp_rw [ψ_sum]
  rw [← Fintype.prod_sum (fun i (si : K) => ψ (x i * si))]
  simp_rw [sum_ψ_mul]
  by_cases hx : x = 0
  · simp [hx]
  · rw [if_neg hx]
    obtain ⟨i, hi⟩ : ∃ i, x i ≠ 0 := by
      by_contra h
      push_neg at h
      exact hx (funext h)
    exact Finset.prod_eq_zero (mem_univ i) (by simp [hi])

end RelHemiQ
