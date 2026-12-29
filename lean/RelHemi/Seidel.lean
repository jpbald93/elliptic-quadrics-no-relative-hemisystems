import RelHemi.Split
import RelHemi.Count

/-!
# The Seidel-matrix form of the main theorem

For `y : X_N → {±1}`, the equation `∑_{v ∈ X_N} (-1)^{B(w,v)} y(v) = -2^N y(w)` (for all
`w ∈ X_N`) is the eigenvector equation `S y = -(2^N+1) y` for the Seidel-type matrix
`S_{wv} = (-1)^{B(w,v)}` (`w ≠ v`) on `X_N`.

* `isE_of_weak` : the equation on `X_N` alone already forces `F f = -2^N f` everywhere
  (Parseval);
* `no_pm_one_eigenvector` : for `N` odd there is no such `y`.
-/

namespace RelHemi

open Finset

/-- The eigen-equation on `X_N` alone implies membership in `E_N` (via Parseval). -/
lemma isE_of_weak {N : ℕ} (f : V N → ℤ) (hsupp : ∀ w, Q w = 0 → f w = 0)
    (hX : ∀ w, Q w = 1 → F f w = -(2 : ℤ) ^ N * f w) : IsE N f := by
  refine ⟨hsupp, fun w => ?_⟩
  rcases zmod2_cases (Q w) with hq | hq
  · rw [hsupp w hq, mul_zero]
    have hpars := nsq_F f
    have e1 : nsq (F f) = (∑ v, if Q v = 0 then F f v * F f v else 0) +
        ∑ v, if Q v = 0 then 0 else F f v * F f v := by
      unfold nsq ip
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun v _ => by split_ifs <;> simp
    have e2 : (∑ v, if Q v = 0 then 0 else F f v * F f v) = 4 ^ N * nsq f := by
      unfold nsq ip
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun v _ => ?_
      split_ifs with hv
      · rw [hsupp v hv]; ring
      · have h1 : Q v = 1 := (zmod2_cases (Q v)).resolve_left hv
        rw [hX v h1, show (4 : ℤ) ^ N = 2 ^ N * 2 ^ N by rw [← mul_pow]; norm_num]; ring
    have key : (∑ v, if Q v = 0 then F f v * F f v else 0) = 0 := by linarith
    have hw := (Finset.sum_eq_zero_iff_of_nonneg (fun v _ => by
      split_ifs
      · exact mul_self_nonneg _
      · exact le_refl _)).mp key w (mem_univ w)
    simp only [hq, if_true] at hw
    exact mul_self_eq_zero.mp hw
  · exact hX w hq

/-- **Main theorem (Seidel form).** For `N` odd there is no `y : 𝔽₂^{2N} → ℤ`, `±1` on
`X_N`, with `∑_{v ∈ X_N} (-1)^{B(w,v)} y(v) = -2^N y(w)` for all `w ∈ X_N`. -/
theorem no_pm_one_eigenvector {N : ℕ} (hN : N % 2 = 1) (y : V N → ℤ)
    (hpm : ∀ w, Q w = 1 → y w = 1 ∨ y w = -1)
    (heig : ∀ w, Q w = 1 →
      ∑ v ∈ univ.filter (fun v => Q v = 1), sgn (B w v) * y v = -(2 : ℤ) ^ N * y w) :
    False := by
  set f : V N → ℤ := fun w => if Q w = 1 then y w else 0 with hf
  have hsupp : ∀ w, Q w = 0 → f w = 0 := fun w hw => by
    simp [f, hw]
  have hFf : ∀ w, F f w = ∑ v ∈ univ.filter (fun v => Q v = 1), sgn (B w v) * y v := by
    intro w
    unfold F
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun v _ => ?_
    simp only [f]
    split_ifs <;> simp
  have hX : ∀ w, Q w = 1 → F f w = -(2 : ℤ) ^ N * f w := fun w hw => by
    rw [hFf, heig w hw]; simp [f, hw]
  have h3 := three_dvd_nsq N f (isE_of_weak f hsupp hX)
  have hn : nsq f = (cardX N : ℤ) := by
    unfold nsq ip
    rw [cardX_eq]
    push_cast
    refine Finset.sum_congr rfl fun w _ => ?_
    simp only [f]
    split_ifs with hw
    · rcases hpm w hw with h | h <;> simp [h]
    · simp
  rw [hn] at h3
  have := cardX_mod_three N
  omega

end RelHemi
