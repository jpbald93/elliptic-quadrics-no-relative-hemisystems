import RelHemi.Quadric

/-!
# From relative hemisystems to eigenvectors, and the final statement

`eigen_of_balanced` is the (abstract) eigenvector criterion: if a family `𝒢` of subsets of a
finite set `S` has `g₀` members through every point, `g₁` members through every adjacent
pair and none through a non-adjacent pair of distinct points, then every `σ` with zero sum on
every member satisfies `g₀ σ + g₁ A σ = 0`.

For the generators of `Q⁻(2N+1, q)` not contained in `Π`, intersected with `O`, these
hypotheses hold with `g₀ = ∏_{i=2}^{N} (q^i + 1)` (generators through a point) and
`g₁ = ∏_{i=2}^{N-1} (q^i + 1)` (generators through a line), so `g₀ = (q^N + 1) g₁`; two
points of `O` on a common generator are collinear.  These classical counts are hypotheses of
`no_relative_hemisystem` (they are not formalised here).

`no_relative_hemisystem` : for `N` odd and any such family over `𝔽₂`, no set `R` meets
every member in exactly half of its points.
-/

namespace RelHemi

open Finset

/-- **Abstract eigenvector criterion.** -/
theorem eigen_of_balanced {α ι : Type*} [DecidableEq α] [Fintype ι]
    (S : Finset α) (G : ι → Finset α) (hGS : ∀ i, G i ⊆ S)
    (adj : α → α → Prop) [DecidableRel adj] (g0 g1 : ℤ)
    (h0 : ∀ x ∈ S, ((univ.filter fun i => x ∈ G i).card : ℤ) = g0)
    (h1 : ∀ x ∈ S, ∀ y ∈ S, adj x y →
      ((univ.filter fun i => x ∈ G i ∧ y ∈ G i).card : ℤ) = g1)
    (h2 : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ¬ adj x y → ∀ i, ¬ (x ∈ G i ∧ y ∈ G i))
    (hirr : ∀ x, ¬ adj x x)
    (σ : α → ℤ) (hbal : ∀ i, ∑ y ∈ G i, σ y = 0) (x : α) (hx : x ∈ S) :
    g0 * σ x + g1 * ∑ y ∈ S.filter (adj x), σ y = 0 := by
  have key : ∑ i ∈ univ.filter (fun i => x ∈ G i), ∑ y ∈ G i, σ y = 0 :=
    Finset.sum_eq_zero fun i _ => hbal i
  have e1 : ∑ i ∈ univ.filter (fun i => x ∈ G i), ∑ y ∈ G i, σ y =
      ∑ y ∈ S, ((univ.filter fun i => x ∈ G i ∧ y ∈ G i).card : ℤ) * σ y := by
    rw [Finset.sum_filter]
    have h : ∀ i, (if x ∈ G i then ∑ y ∈ G i, σ y else 0) =
        ∑ y ∈ S, if (x ∈ G i ∧ y ∈ G i) then σ y else 0 := by
      intro i
      by_cases hxi : x ∈ G i
      · rw [if_pos hxi, ← Finset.sum_filter]
        congr 1
        ext y
        simp only [mem_filter, hxi, true_and]
        exact ⟨fun hy => ⟨hGS i hy, hy⟩, fun hy => hy.2⟩
      · rw [if_neg hxi]
        symm
        exact Finset.sum_eq_zero fun y _ => by simp [hxi]
    simp_rw [h]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  have e2 : ∀ y ∈ S, ((univ.filter fun i => x ∈ G i ∧ y ∈ G i).card : ℤ) * σ y =
      (if y = x then g0 * σ y else 0) + (if adj x y then g1 * σ y else 0) := by
    intro y hy
    by_cases hyx : y = x
    · subst hyx
      simp only [and_self, if_true, hirr, if_false, add_zero]
      rw [h0 y hy]
    · by_cases hadj : adj x y
      · simp only [hyx, hadj, if_true, if_false, zero_add]
        rw [h1 x hx y hy hadj]
      · simp only [hyx, hadj, if_false, add_zero]
        have hempty : (univ.filter fun i => x ∈ G i ∧ y ∈ G i) = ∅ := by
          ext i
          simp only [mem_filter, mem_univ, true_and, Finset.notMem_empty, iff_false]
          exact h2 x hx y hy (Ne.symm hyx) hadj i
        simp [hempty]
  rw [e1, Finset.sum_congr rfl e2, Finset.sum_add_distrib, Finset.sum_ite_eq' S x,
    if_pos hx, ← Finset.sum_filter, ← Finset.mul_sum] at key
  exact key

/-- **Main theorem.** Let `N` be odd and let `𝒢` be a family of subsets of
`O ⊂ Q⁻(2N+1, 2)` with `(2^N + 1) g₁` members through every point of `O`, `g₁ > 0` members
through every pair of collinear points and none through a pair of distinct non-collinear
points (as for the generators of `Q⁻(2N+1, 2)` not contained in `Π`).  Then no set `R`
meets every member of `𝒢` in exactly half of its points: `Q⁻(4n-1, 2)` has no relative
hemisystem. -/
theorem no_relative_hemisystem {N : ℕ} (hN : N % 2 = 1) {ι : Type*} [Fintype ι]
    (G : ι → Finset (P N)) (hG : ∀ i, ∀ x ∈ G i, inO x) (g1 : ℤ) (hg1 : 0 < g1)
    (h0 : ∀ x, inO x → ((univ.filter fun i => x ∈ G i).card : ℤ) = (2 ^ N + 1) * g1)
    (h1 : ∀ x y, inO x → inO y → Adj x y →
      ((univ.filter fun i => x ∈ G i ∧ y ∈ G i).card : ℤ) = g1)
    (h2 : ∀ x y, inO x → inO y → x ≠ y → ¬ Adj x y → ∀ i, ¬ (x ∈ G i ∧ y ∈ G i))
    (R : Finset (P N)) (hR : ∀ i, 2 * (G i ∩ R).card = (G i).card) : False := by
  set S := univ.filter (fun x : P N => inO x) with hS
  set σ : P N → ℤ := fun x => if x ∈ R then 1 else -1 with hσ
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
  refine no_relhemi_eigenvector hN σ (fun x _ => by simp only [σ]; split_ifs <;> simp)
    (fun x hx => ?_)
  have hxS : x ∈ S := by simp [hS, hx]
  have hGS : ∀ i, G i ⊆ S := fun i y hy => by simp [hS, hG i y hy]
  have hmain := eigen_of_balanced S G hGS Adj ((2 ^ N + 1) * g1) g1
    (fun x hx => h0 x (by simpa [hS] using hx))
    (fun x hx y hy hxy => h1 x y (by simpa [hS] using hx) (by simpa [hS] using hy) hxy)
    (fun x hx y hy hne hna => h2 x y (by simpa [hS] using hx) (by simpa [hS] using hy) hne hna)
    (fun x h => h.1 rfl) σ hbal x hxS
  have hfilt : S.filter (Adj x) = univ.filter (fun y => inO y ∧ Adj x y) := by
    rw [hS, Finset.filter_filter]
  rw [hfilt] at hmain
  have : g1 * (∑ y ∈ univ.filter (fun y => inO y ∧ Adj x y), σ y + (2 ^ N + 1) * σ x) = 0 := by
    linear_combination hmain
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hg1.ne'
  · linear_combination h

end RelHemi
