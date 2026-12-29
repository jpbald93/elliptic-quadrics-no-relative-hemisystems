import RelHemi.Q.Mixed

/-!
# A nonsplit torus of `SL(2, q)` inverted by `n(1)`

Fix `c0 ∈ K` with `ψ c0 = -1` (i.e. `Tr c0 = 1`).  The matrices
`e x y = x·I + y·t₀ = [[x, y c0], [y c0⁻¹, x + y c0⁻¹]]` span the field `K[t₀] ≅ 𝔽_{q²}`;
`T` is the set of those of determinant `1`.

* `det_e_ne_zero` : `e x y` is invertible unless `x = y = 0`;
* `T` is closed under products and inverses and contains `1`;
* `tr r` (`r ∈ K`) are the elements `≠ 1`: `T = insert 1 (image tr)`, `card T = q + 1`;
* `act_free_inj` : `t ↦ A t` is injective on `T` for `A ≠ 0` (free action).
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

/-- The determinant (in characteristic `2`). -/
def M2.det (t : M2 K) : K := t.a * t.d + t.b * t.c

/-- Matrix product. -/
def M2.mul (s t : M2 K) : M2 K :=
  ⟨s.a * t.a + s.b * t.c, s.a * t.b + s.b * t.d, s.c * t.a + s.d * t.c, s.c * t.b + s.d * t.d⟩

/-- The identity matrix. -/
def M2.one : M2 K := ⟨1, 0, 0, 1⟩

lemma act_mul (s t : M2 K) (A : V K N) : act (s.mul t) A = act t (act s A) := by
  funext i
  simp only [act, M2.mul, Prod.mk.injEq]
  constructor <;> ring

lemma act_one (A : V K N) : act (M2.one : M2 K) A = A := by
  funext i
  simp [act, M2.one]

lemma act_zero (t : M2 K) : act t (0 : V K N) = 0 := by
  funext i
  simp [act]

/-- A row vector killed by a matrix of nonzero determinant is zero. -/
lemma row_eq_zero (M : M2 K) (hM : M.det ≠ 0) (p s : K)
    (h1 : M.a * p + M.c * s = 0) (h2 : M.b * p + M.d * s = 0) : p = 0 ∧ s = 0 := by
  have h2K := two_eq_zero_K (K := K)
  have hp : M.det * p = 0 := by
    simp only [M2.det]
    linear_combination M.d * h1 + M.c * h2 - (M.c * M.d * s) * h2K
  have hs : M.det * s = 0 := by
    simp only [M2.det]
    linear_combination M.b * h1 + M.a * h2 - (M.a * M.b * p) * h2K
  exact ⟨(mul_eq_zero.mp hp).resolve_left hM, (mul_eq_zero.mp hs).resolve_left hM⟩

section Torus

variable (c0 : K)

/-- `x·I + y·t₀`. -/
def e (x y : K) : M2 K := ⟨x, y * c0, y * c0⁻¹, x + y * c0⁻¹⟩

variable {c0}

lemma c0_ne_zero (hc0 : ψ c0 = -1) : c0 ≠ 0 := by
  rintro rfl
  rw [ψ_zero] at hc0
  norm_num at hc0

lemma e_mul (hc0 : ψ c0 = -1) (x y x' y' : K) :
    (e c0 x y).mul (e c0 x' y') = e c0 (x * x' + y * y') (x * y' + x' * y + y * y' * c0⁻¹) := by
  have h0 := c0_ne_zero hc0
  simp only [e, M2.mul, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> field_simp <;> ring

lemma det_e (hc0 : ψ c0 = -1) (x y : K) : (e c0 x y).det = x * x + x * y * c0⁻¹ + y * y := by
  have h0 := c0_ne_zero hc0
  simp only [e, M2.det]
  field_simp
  try ring

lemma e_one : e c0 1 0 = M2.one := by
  simp [e, M2.one]

/-- The key fact: `x² + x y c0⁻¹ + y² = 0` forces `x = y = 0`, because `c0² ∉ AS`. -/
lemma det_e_ne_zero (hc0 : ψ c0 = -1) {x y : K} (hxy : ¬ (x = 0 ∧ y = 0)) :
    (e c0 x y).det ≠ 0 := by
  have h0 := c0_ne_zero hc0
  rw [det_e hc0]
  intro h
  by_cases hy : y = 0
  · subst hy
    simp only [mul_zero, zero_mul, add_zero] at h
    exact hxy ⟨mul_self_eq_zero.mp h, rfl⟩
  · -- `c0² = u² + u` with `u = x c0 / y`
    set u := x * c0 / y with hu
    have h2K := two_eq_zero_K (K := K)
    have hid : u * u + u + c0 * c0 = (c0 * c0 / (y * y)) * (x * x + x * y * c0⁻¹ + y * y) := by
      rw [hu]
      field_simp
    rw [h, mul_zero] at hid
    have key : c0 * c0 = u * u + u := (eq_of_add_eq_zero_K (x := u * u + u) (y := c0 * c0) hid).symm
    have hmem : c0 * c0 ∈ AS K := by rw [key]; exact mul_self_add_mem_AS u
    have := ψ_mul_self c0
    rw [hc0] at this
    simp [ψ, hmem] at this

variable (c0)

/-- The torus: matrices `x·I + y·t₀` of determinant `1`. -/
def T : Finset (M2 K) :=
  (univ.filter (fun p : K × K => (e c0 p.1 p.2).det = 1)).image (fun p => e c0 p.1 p.2)

variable {c0}

lemma mem_T {t : M2 K} : t ∈ T c0 ↔ ∃ x y, (e c0 x y).det = 1 ∧ e c0 x y = t := by
  simp [T]

lemma one_mem_T (hc0 : ψ c0 = -1) : (M2.one : M2 K) ∈ T c0 :=
  mem_T.mpr ⟨1, 0, by rw [det_e hc0]; ring, e_one⟩

lemma det_mul (s t : M2 K) : (s.mul t).det = s.det * t.det := by
  have h2K := two_eq_zero_K (K := K)
  simp only [M2.mul, M2.det]
  linear_combination (s.a * s.c * t.a * t.b + s.b * s.d * t.c * t.d) * h2K

lemma mul_mem_T (hc0 : ψ c0 = -1) {s t : M2 K} (hs : s ∈ T c0) (ht : t ∈ T c0) :
    s.mul t ∈ T c0 := by
  obtain ⟨x, y, hd, rfl⟩ := mem_T.mp hs
  obtain ⟨x', y', hd', rfl⟩ := mem_T.mp ht
  refine mem_T.mpr ⟨_, _, ?_, (e_mul hc0 x y x' y').symm⟩
  rw [← e_mul hc0, det_mul, hd, hd', one_mul]

/-- The inverse of `e x y` (of determinant one). -/
lemma inv_mem_T (hc0 : ψ c0 = -1) {t : M2 K} (ht : t ∈ T c0) :
    ∃ t' ∈ T c0, t.mul t' = M2.one := by
  obtain ⟨x, y, hd, rfl⟩ := mem_T.mp ht
  have h2K := two_eq_zero_K (K := K)
  refine ⟨e c0 (x + y * c0⁻¹) y, mem_T.mpr ⟨_, _, ?_, rfl⟩, ?_⟩
  · rw [det_e hc0] at hd ⊢
    linear_combination hd + (y * y * c0⁻¹ * c0⁻¹ + x * y * c0⁻¹) * h2K
  · rw [e_mul hc0, ← e_one]
    rw [det_e hc0] at hd
    congr 1
    · linear_combination hd
    · linear_combination (x * y + y * y * c0⁻¹) * h2K

/-- `act` is additive in the matrix: used for `e x y - e x' y' = e (x - x') (y - y')`. -/
lemma act_e_sub (x y x' y' : K) (A : V K N) (i : Fin N) :
    (act (e c0 x y) A i).1 - (act (e c0 x' y') A i).1 = (act (e c0 (x - x') (y - y')) A i).1 ∧
    (act (e c0 x y) A i).2 - (act (e c0 x' y') A i).2 = (act (e c0 (x - x') (y - y')) A i).2 := by
  simp only [act, e]
  constructor <;> ring

/-- `T` acts freely: `t ↦ A t` is injective for `A ≠ 0`. -/
lemma act_inj (hc0 : ψ c0 = -1) {A : V K N} (hA : A ≠ 0) {t t' : M2 K}
    (ht : t ∈ T c0) (ht' : t' ∈ T c0) (h : act t A = act t' A) : t = t' := by
  obtain ⟨x, y, -, rfl⟩ := mem_T.mp ht
  obtain ⟨x', y', -, rfl⟩ := mem_T.mp ht'
  by_cases hxy : x - x' = 0 ∧ y - y' = 0
  · rw [sub_eq_zero.mp hxy.1, sub_eq_zero.mp hxy.2]
  · exfalso
    apply hA
    funext i
    have hi := congrFun h i
    obtain ⟨h1, h2⟩ := act_e_sub (c0 := c0) x y x' y' A i
    rw [hi, sub_self] at h1 h2
    simp only [act] at h1 h2
    have := row_eq_zero _ (det_e_ne_zero hc0 hxy) (A i).1 (A i).2 h1.symm h2.symm
    exact Prod.ext this.1 this.2

/-- The parametrisation of `T \ {1}`. -/
def κ (c0 r : K) : K := c0 + r + r * r

lemma ψ_κ (hc0 : ψ c0 = -1) (r : K) : ψ (κ c0 r) = -1 := by
  have : κ c0 r = c0 + (r * r + r) := by unfold κ; ring
  rw [this, ψ_add, hc0]
  simp [ψ, mul_self_add_mem_AS]

lemma κ_ne_zero (hc0 : ψ c0 = -1) (r : K) : κ c0 r ≠ 0 := by
  intro h
  have := ψ_κ hc0 r
  rw [h, ψ_zero] at this
  norm_num at this

variable (c0)

/-- `t_r = κ⁻¹ [[r², c0²], [1, r² + 1]]`. -/
def tr (r : K) : M2 K :=
  ⟨r * r * (κ c0 r)⁻¹, c0 * c0 * (κ c0 r)⁻¹, (κ c0 r)⁻¹, (r * r + 1) * (κ c0 r)⁻¹⟩

variable {c0}

lemma tr_eq_e (hc0 : ψ c0 = -1) (r : K) : tr c0 r = e c0 (r * r * (κ c0 r)⁻¹) (c0 * (κ c0 r)⁻¹) := by
  have h0 := c0_ne_zero hc0
  have hcc : c0 * (κ c0 r)⁻¹ * c0⁻¹ = (κ c0 r)⁻¹ := by
    rw [mul_comm c0, mul_assoc, mul_inv_cancel₀ h0, mul_one]
  apply M2.ext
  · rfl
  · show c0 * c0 * (κ c0 r)⁻¹ = c0 * (κ c0 r)⁻¹ * c0
    ring
  · show (κ c0 r)⁻¹ = c0 * (κ c0 r)⁻¹ * c0⁻¹
    rw [hcc]
  · show (r * r + 1) * (κ c0 r)⁻¹ = r * r * (κ c0 r)⁻¹ + c0 * (κ c0 r)⁻¹ * c0⁻¹
    rw [hcc]
    ring

lemma det_tr (hc0 : ψ c0 = -1) (r : K) : (tr c0 r).det = 1 := by
  have hk := κ_ne_zero hc0 r
  have h2K := two_eq_zero_K (K := K)
  simp only [tr, M2.det]
  field_simp
  unfold κ
  linear_combination (-(c0 * r + c0 * r * r + r * r * r)) * h2K

lemma tr_mem_T (hc0 : ψ c0 = -1) (r : K) : tr c0 r ∈ T c0 := by
  refine mem_T.mpr ⟨_, _, ?_, (tr_eq_e hc0 r).symm⟩
  rw [← tr_eq_e hc0]
  exact det_tr hc0 r

lemma tr_c (r : K) : (tr c0 r).c = (κ c0 r)⁻¹ := rfl

lemma tr_ne_one (hc0 : ψ c0 = -1) (r : K) : tr c0 r ≠ M2.one := by
  intro h
  have := congrArg M2.c h
  simp only [tr, M2.one] at this
  exact inv_ne_zero (κ_ne_zero hc0 r) this

lemma tr_injective (hc0 : ψ c0 = -1) : Function.Injective (tr c0) := by
  intro r s h
  have hc := congrArg M2.c h
  have ha := congrArg M2.a h
  simp only [tr] at hc ha
  rw [hc] at ha
  have hk := inv_ne_zero (κ_ne_zero hc0 s)
  exact mul_self_inj_K (mul_right_cancel₀ hk ha)

lemma sqrt_exists (α : K) : ∃ r : K, r * r = α := by
  have hinj : Function.Injective (fun r : K => r * r) := fun a b h => mul_self_inj_K h
  exact (Finite.injective_iff_surjective.mp hinj) α

lemma eq_tr_of_mem (hc0 : ψ c0 = -1) {t : M2 K} (ht : t ∈ T c0) (h1 : t ≠ M2.one) :
    ∃ r, tr c0 r = t := by
  have h0 := c0_ne_zero hc0
  have h2K := two_eq_zero_K (K := K)
  obtain ⟨x, y, hd, rfl⟩ := mem_T.mp ht
  rw [det_e hc0] at hd
  have hy : y ≠ 0 := by
    rintro rfl
    apply h1
    rw [← e_one]
    have : x * x = 1 * 1 := by linear_combination hd
    rw [mul_self_inj_K this]
  set c := y * c0⁻¹ with hcdef
  have hc : c ≠ 0 := mul_ne_zero hy (inv_ne_zero h0)
  obtain ⟨r, hr⟩ := sqrt_exists (x / c)
  -- `c κ = 1`
  have hck : c * κ c0 r = 1 := by
    have hsq : (c * κ c0 r) * (c * κ c0 r) = 1 * 1 := by
      have hx : x = r * r * c := by rw [hr]; field_simp
      have hyc : y = c0 * c := by rw [hcdef]; field_simp
      unfold κ
      rw [hx, hyc] at hd
      field_simp at hd ⊢
      linear_combination hd + (c * c * c0 * r + c * c * c0 * r * r + c * c * r * r * r) * h2K
    exact mul_self_inj_K hsq
  refine ⟨r, ?_⟩
  rw [tr_eq_e hc0]
  have hkinv : (κ c0 r)⁻¹ = c := by
    rw [eq_comm, ← mul_eq_one_iff_eq_inv₀ (κ_ne_zero hc0 r)] ; exact hck
  rw [hkinv]
  congr 1
  · rw [hr]; field_simp
  · rw [hcdef]; field_simp

variable (c0)

lemma T_eq (hc0 : ψ c0 = -1) : T c0 = insert M2.one (univ.image (tr c0)) := by
  ext t
  simp only [mem_insert, mem_image, mem_univ, true_and]
  constructor
  · intro ht
    by_cases h1 : t = M2.one
    · exact Or.inl h1
    · exact Or.inr (eq_tr_of_mem hc0 ht h1)
  · rintro (rfl | ⟨r, rfl⟩)
    · exact one_mem_T hc0
    · exact tr_mem_T hc0 r

lemma card_T (hc0 : ψ c0 = -1) : (T c0).card = Fintype.card K + 1 := by
  rw [T_eq c0 hc0, card_insert_of_notMem, card_image_of_injective _ (tr_injective hc0), card_univ]
  simp only [mem_image, mem_univ, true_and, not_exists]
  exact fun r => tr_ne_one hc0 r

end Torus

end RelHemiQ
