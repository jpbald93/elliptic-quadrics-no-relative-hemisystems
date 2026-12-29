import RelHemi.Q.Main

/-!
# The elliptic quadric `Q⁻(2N+1, q)`, `q` even, and the transforms `Zt`

Fix `δ` with `ψ δ = -1`.  On `P = K^{2N} × K × K` (coordinates `(w, a, b)`) the form
`QE = Q_N(w) + a² + ab + δb²` is elliptic (`aniso_q`), with polar form `BE` (`QE_add`), and
`Π = {b = 0}` is a parabolic section.  `inO δ` = points of the quadric off `Π` (normalised
`b = 1`); `AdjQ` = collinearity.  Over `w` the points are `(w, a, 1)`, `a ∈ fib δ w`, and
`fib δ w = {a₀, a₀ + 1}` if `ψ(Q w) = -1`, empty otherwise.

For `σ : P → ℤ` and `c ∈ K` put `Zt c w = ∑_{a ∈ fib w} ψ(c a) σ(w, a, 1)`.

* `eig_Z` : if `A σ = -(q^N+1) σ` on `O` then `∑_v Mker c w v · Zt c v = -q^{N+1} Zt c w`
  for every `c` and every `w` with `ψ(Q w) = -1`.
-/

set_option linter.unusedSectionVars false

namespace RelHemiQ

open Finset

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

/-- Vectors `(w, a, b)` of `K^{2N+2}`. -/
abbrev P (K : Type*) (N : ℕ) := V K N × K × K

variable (δ : K)

/-- The elliptic quadratic form `Q_N(w) + a² + ab + δ b²`. -/
def QE (x : P K N) : K := Q x.1 + (x.2.1 * x.2.1 + x.2.1 * x.2.2 + δ * (x.2.2 * x.2.2))

/-- Its polar form (`δ` drops out in characteristic `2`). -/
def BE (x y : P K N) : K := B x.1 y.1 + (x.2.1 * y.2.2 + x.2.2 * y.2.1)

/-- Points of `Q⁻(2N+1, q)` outside `Π = {b = 0}` (unique representative with `b = 1`). -/
def inO (x : P K N) : Prop := QE δ x = 0 ∧ x.2.2 = 1

instance (x : P K N) : Decidable (inO δ x) := by unfold inO; infer_instance

/-- Collinearity on the quadric: distinct and orthogonal. -/
def AdjQ (x y : P K N) : Prop := x ≠ y ∧ BE x y = 0

instance (x y : P K N) : Decidable (AdjQ x y) := by unfold AdjQ; infer_instance

variable {δ}

/-- `a² + ab + δ b²` is anisotropic. -/
lemma aniso_q (hδ : ψ δ = -1) (a b : K) (h : a * a + a * b + δ * (b * b) = 0) : a = 0 ∧ b = 0 := by
  by_cases hb : b = 0
  · subst hb
    simp only [mul_zero, add_zero] at h
    exact ⟨mul_self_eq_zero.mp h, rfl⟩
  · exfalso
    set u := a / b
    have hu : u * u + u = δ := by
      have hbb : b * b ≠ 0 := mul_ne_zero hb hb
      have : (u * u + u + δ) * (b * b) = 0 := by
        simp only [u]; field_simp; linear_combination h
      have h0 := (mul_eq_zero.mp this).resolve_right hbb
      exact eq_of_add_eq_zero_K h0
    have : δ ∈ AS K := mem_AS.mpr ⟨u, hu⟩
    simp [ψ, this] at hδ

lemma Q_add (w v : V K N) : Q (w + v) = Q w + Q v + B w v := by
  unfold Q B
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]; ring

/-- `BE` is the polar form of `QE`. -/
lemma QE_add (x y : P K N) : QE δ (x + y) = QE δ x + QE δ y + BE x y := by
  have h2K := two_eq_zero_K (K := K)
  unfold QE BE
  simp only [Prod.fst_add, Prod.snd_add, Q_add]
  linear_combination (x.2.1 * y.2.1 + δ * x.2.2 * y.2.2) * h2K

variable (δ)

/-- The fibre of `O` over `w`. -/
def fib (w : V K N) : Finset K := univ.filter (fun a => Q w + a * a + a + δ = 0)

variable {δ}

lemma inO_iff_fib (w : V K N) (a b : K) : inO δ (w, a, b) ↔ b = 1 ∧ a ∈ fib δ w := by
  simp only [inO, QE, fib, mem_filter, mem_univ, true_and]
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨rfl, by linear_combination h⟩
  · rintro ⟨rfl, h⟩
    exact ⟨by linear_combination h, rfl⟩

lemma mem_fib_iff {w : V K N} {a : K} : a ∈ fib δ w ↔ a * a + a = Q w + δ := by
  simp only [fib, mem_filter, mem_univ, true_and]
  constructor
  · intro h
    exact eq_of_add_eq_zero_K (by linear_combination h)
  · intro h
    have h2K := two_eq_zero_K (K := K)
    linear_combination -h + (a * a + a) * h2K

lemma fib_add_one {w : V K N} {a : K} (ha : a ∈ fib δ w) : a + 1 ∈ fib δ w := by
  rw [mem_fib_iff] at ha ⊢
  have h2K := two_eq_zero_K (K := K)
  linear_combination ha + (a + 1) * h2K

lemma fib_eq_empty (hδ : ψ δ = -1) {w : V K N} (hw : ψ (Q w) = 1) : fib δ w = ∅ := by
  ext a
  simp only [Finset.notMem_empty, iff_false]
  intro ha
  rw [mem_fib_iff] at ha
  have : Q w + δ ∈ AS K := mem_AS.mpr ⟨a, ha⟩
  have h1 : ψ (Q w + δ) = 1 := by simp [ψ, this]
  rw [ψ_add, hw, hδ] at h1
  norm_num at h1

lemma fib_eq_pair (hδ : ψ δ = -1) {w : V K N} (hw : ψ (Q w) = -1) :
    ∃ a0, fib δ w = {a0, a0 + 1} := by
  have hmem : Q w + δ ∈ AS K := by
    by_contra h
    have h1 : ψ (Q w + δ) = -1 := by simp [ψ, h]
    rw [ψ_add, hw, hδ] at h1
    norm_num at h1
  obtain ⟨a0, ha0⟩ := mem_AS.mp hmem
  refine ⟨a0, ?_⟩
  rw [← fiber_AS a0]
  ext a
  rw [mem_fib_iff, ha0]
  simp

lemma a_ne_a_add_one (a : K) : a ≠ a + 1 := by
  intro h
  have : (1 : K) = 0 := by linear_combination -h
  exact one_ne_zero this

lemma ψ_fib (r : K) {w : V K N} {a : K} (ha : a ∈ fib δ w) :
    ψ ((r + r * r) * a) = ψ (r * r * (Q w + δ)) := by
  rw [mem_fib_iff] at ha
  have h1 : ψ (r * a) = ψ ((r * a) * (r * a)) := (ψ_mul_self _).symm
  have : (r + r * r) * a = r * a + r * r * a := by ring
  rw [this, ψ_add, h1, ← ψ_add, ← ha]
  congr 1; ring

lemma sum_fib_neg {e : K} (he : ψ e = -1) (w : V K N) (g : ℤ) :
    ∑ a ∈ fib δ w, ψ (e * a) * g = 0 := by
  have h2K := two_eq_zero_K (K := K)
  have hshift : ∑ a ∈ fib δ w, ψ (e * a) * g = ∑ a ∈ fib δ w, ψ (e * (a + 1)) * g := by
    refine Finset.sum_nbij' (fun a => a + 1) (fun a => a + 1) ?_ ?_ ?_ ?_ ?_
    · intro a ha; exact fib_add_one ha
    · intro a ha; exact fib_add_one ha
    · intro a _; simp only; linear_combination h2K
    · intro a _; simp only; linear_combination h2K
    · intro a _
      simp only
      congr 2
      linear_combination (-e) * h2K
  simp_rw [mul_add, mul_one, ψ_add, he] at hshift
  have : ∑ a ∈ fib δ w, ψ (e * a) * -1 * g = -∑ a ∈ fib δ w, ψ (e * a) * g := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun a _ => by ring
  linarith

variable (δ)

/-- `Zt c w = ∑_{a ∈ fib w} ψ(c a) σ(w, a, 1)`. -/
def Zt (σ : P K N → ℤ) (c : K) (w : V K N) : ℤ := ∑ a ∈ fib δ w, ψ (c * a) * σ (w, a, 1)

variable {δ}

lemma Zt_twist (σ : P K N → ℤ) (c r : K) (v : V K N) :
    Zt δ σ (c + (r + r * r)) v = ψ (r * r * (Q v + δ)) * Zt δ σ c v := by
  unfold Zt
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun a ha => ?_
  rw [add_mul, ψ_add, ψ_fib r ha]
  ring

lemma Zt_eq_zero (hδ : ψ δ = -1) (σ : P K N → ℤ) (c : K) {w : V K N} (hw : ψ (Q w) = 1) :
    Zt δ σ c w = 0 := by
  unfold Zt
  rw [fib_eq_empty hδ hw, sum_empty]

/-- Twice a sum over the coset `c1 + AS` equals the sum over the parameter `r`. -/
lemma sum_reparam (c1 : K) (f : K → ℤ) (hf : ∀ c, c + c1 ∉ AS K → f c = 0) :
    2 * ∑ c, f c = ∑ r : K, f (c1 + (r + r * r)) := by
  have h2K := two_eq_zero_K (K := K)
  rw [← Finset.sum_fiberwise (univ : Finset K) (fun r => c1 + (r + r * r))
    (fun r => f (c1 + (r + r * r)))]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_congr rfl (fun r hr => by rw [(mem_filter.mp hr).2]), sum_const, nsmul_eq_mul]
  by_cases hc : c + c1 ∈ AS K
  · obtain ⟨r0, hr0⟩ := mem_AS.mp hc
    have hfilt : univ.filter (fun r => c1 + (r + r * r) = c) = {r0, r0 + 1} := by
      rw [← fiber_AS r0]
      ext r
      simp only [mem_filter, mem_univ, true_and]
      constructor
      · intro h; linear_combination h - hr0 - c1 * h2K
      · intro h; linear_combination h + hr0 + c1 * h2K
    rw [hfilt, card_pair (a_ne_a_add_one r0)]
    push_cast; ring
  · rw [hf c hc]; ring

/-- Splitting the neighbour sum of a point `(w, a, 1)` of `O` along the fibres. -/
lemma nbr_sum (σ : P K N → ℤ) (w : V K N) (a : K) (ha : a ∈ fib δ w) :
    (∑ y ∈ univ.filter (fun y => inO δ y ∧ AdjQ (w, a, (1 : K)) y), σ y) + σ (w, a, 1) =
      ∑ v : V K N, ∑ a' ∈ fib δ v, if B w v + a + a' = 0 then σ (v, a', 1) else 0 := by
  have h2K := two_eq_zero_K (K := K)
  set x : P K N := (w, a, 1) with hx
  have hxO : inO δ x := (inO_iff_fib w a 1).mpr ⟨rfl, ha⟩
  have hBx : BE x x = 0 := by
    simp only [hx, BE, B, mul_one, one_mul]
    have : ∑ i, ((w i).1 * (w i).2 + (w i).2 * (w i).1) = 0 :=
      Finset.sum_eq_zero fun i _ => by linear_combination ((w i).1 * (w i).2) * h2K
    rw [this]; linear_combination a * h2K
  -- step 1: add the point itself
  have step1 : (∑ y ∈ univ.filter (fun y => inO δ y ∧ AdjQ x y), σ y) + σ x =
      ∑ y ∈ univ.filter (fun y => inO δ y ∧ BE x y = 0), σ y := by
    have hsplit : univ.filter (fun y => inO δ y ∧ BE x y = 0) =
        insert x (univ.filter (fun y => inO δ y ∧ AdjQ x y)) := by
      ext y
      simp only [mem_filter, mem_univ, true_and, mem_insert, AdjQ]
      constructor
      · rintro ⟨h1, h2⟩
        by_cases hy : y = x
        · exact Or.inl hy
        · exact Or.inr ⟨h1, fun h => hy h.symm, h2⟩
      · rintro (rfl | ⟨h1, -, h2⟩)
        · exact ⟨hxO, hBx⟩
        · exact ⟨h1, h2⟩
    rw [hsplit, sum_insert]
    · ring
    · simp [AdjQ]
  rw [step1, Finset.sum_filter]
  -- step 2: the sum over `P = V × K × K`
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Fintype.sum_prod_type, ← Finset.sum_filter_add_sum_filter_not univ (fun a' => a' ∈ fib δ v)]
  have hout : ∑ a' ∈ univ.filter (fun a' => ¬ a' ∈ fib δ v),
      ∑ b' : K, (if inO δ (v, a', b') ∧ BE x (v, a', b') = 0 then σ (v, a', b') else 0) = 0 := by
    refine Finset.sum_eq_zero fun a' ha' => Finset.sum_eq_zero fun b' _ => ?_
    simp only [mem_filter, mem_univ, true_and] at ha'
    rw [if_neg]
    rintro ⟨h1, -⟩
    exact ha' ((inO_iff_fib v a' b').mp h1).2
  rw [hout, add_zero]
  have hfilt : univ.filter (fun a' => a' ∈ fib δ v) = fib δ v := by ext; simp
  rw [hfilt]
  refine Finset.sum_congr rfl fun a' ha' => ?_
  rw [Finset.sum_eq_single (1 : K)]
  · have hO : inO δ (v, a', 1) := (inO_iff_fib v a' 1).mpr ⟨rfl, ha'⟩
    have hBE : BE x (v, a', 1) = B w v + a + a' := by
      simp only [hx, BE]; ring
    simp only [hO, true_and, hBE]
  · intro b' _ hb'
    rw [if_neg]
    rintro ⟨h1, -⟩
    exact hb' ((inO_iff_fib v a' b').mp h1).1
  · simp

/-- The character expansion of the collinearity relation. -/
lemma char_expand (σ : P K N → ℤ) (w : V K N) (a : K) :
    (Fintype.card K : ℤ) * ∑ v : V K N, ∑ a' ∈ fib δ v,
        (if B w v + a + a' = 0 then σ (v, a', 1) else 0) =
      ∑ c : K, ψ (c * a) * ∑ v : V K N, ψ (c * B w v) * Zt δ σ c v := by
  have hind : ∀ x : K, (Fintype.card K : ℤ) * (if x = 0 then 1 else 0) = ∑ c : K, ψ (c * x) := by
    intro x
    have := sum_ψ_mul x
    simp_rw [mul_comm x] at this
    rw [this]; split_ifs <;> ring
  rw [Finset.mul_sum]
  simp_rw [Finset.mul_sum]
  have : ∀ v (a' : K), (Fintype.card K : ℤ) * (if B w v + a + a' = 0 then σ (v, a', 1) else 0) =
      ∑ c : K, ψ (c * a) * (ψ (c * B w v) * (ψ (c * a') * σ (v, a', 1))) := by
    intro v a'
    have h1 := hind (B w v + a + a')
    have h2 : (if B w v + a + a' = 0 then σ (v, a', 1) else 0) =
        (if B w v + a + a' = 0 then 1 else 0) * σ (v, a', 1) := by split_ifs <;> ring
    rw [h2, ← mul_assoc, h1, Finset.sum_mul]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [show c * (B w v + a + a') = c * a + c * B w v + c * a' by ring, ψ_add, ψ_add]
    ring
  simp_rw [this]
  unfold Zt
  simp_rw [Finset.mul_sum]
  symm
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finset.sum_comm]

/-- **The transformed eigen-equation.** -/
theorem eig_Z (hδ : ψ δ = -1) (σ : P K N → ℤ)
    (heig : ∀ x, inO δ x →
      ∑ y ∈ univ.filter (fun y => inO δ y ∧ AdjQ x y), σ y = -((Fintype.card K : ℤ) ^ N + 1) * σ x)
    (c1 : K) (w : V K N) (hw : ψ (Q w) = -1) :
    ∑ v, Mker c1 w v * Zt δ σ c1 v = -(Fintype.card K : ℤ) ^ (N + 1) * Zt δ σ c1 w := by
  have h2K := two_eq_zero_K (K := K)
  set q : ℤ := (Fintype.card K : ℤ) with hq
  -- the eigen-equation along the fibre
  have E : ∀ a ∈ fib δ w, q * ∑ v : V K N, ∑ a' ∈ fib δ v,
      (if B w v + a + a' = 0 then σ (v, a', 1) else 0) = -(q ^ (N + 1)) * σ (w, a, 1) := by
    intro a ha
    rw [← nbr_sum σ w a ha, heig _ ((inO_iff_fib w a 1).mpr ⟨rfl, ha⟩)]
    ring
  -- f c
  set f : K → ℤ := fun c => (∑ a ∈ fib δ w, ψ ((c1 + c) * a)) *
    ∑ v : V K N, ψ (c * B w v) * Zt δ σ c v with hf
  have hsum : -(q ^ (N + 1)) * Zt δ σ c1 w = ∑ c, f c := by
    set S : K → ℤ := fun c => ∑ v : V K N, ψ (c * B w v) * Zt δ σ c v with hS
    unfold Zt
    rw [Finset.mul_sum]
    have h1 : ∀ a ∈ fib δ w, -(q ^ (N + 1)) * (ψ (c1 * a) * σ (w, a, 1)) =
        ψ (c1 * a) * ∑ c : K, ψ (c * a) * S c := by
      intro a ha
      have := char_expand (δ := δ) σ w a
      rw [E a ha] at this
      rw [hS]; simp only; rw [← this]; ring
    rw [Finset.sum_congr rfl h1]
    have h3 : ∀ a ∈ fib δ w, ψ (c1 * a) * ∑ c : K, ψ (c * a) * S c =
        ∑ c : K, ψ ((c1 + c) * a) * S c := by
      intro a _
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun c _ => ?_
      rw [add_mul, ψ_add]; ring
    rw [Finset.sum_congr rfl h3, Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => ?_
    simp only [hf]
    rw [Finset.sum_mul]
  have hvan : ∀ c, c + c1 ∉ AS K → f c = 0 := by
    intro c hc
    have he : ψ (c1 + c) = -1 := by rw [add_comm]; simp [ψ, hc]
    simp only [hf]
    have := sum_fib_neg (δ := δ) he w 1
    simp only [mul_one] at this
    rw [this, zero_mul]
  have hrep := sum_reparam c1 f hvan
  -- evaluate `f (c1 + (r + r r))`
  obtain ⟨a0, ha0⟩ := fib_eq_pair hδ hw
  have hval : ∀ r : K, f (c1 + (r + r * r)) =
      2 * ∑ v : V K N, ψ (κ c1 r * B w v + r * r * (Q w + Q v)) * Zt δ σ c1 v := by
    intro r
    simp only [hf]
    have hfibsum : ∑ a ∈ fib δ w, ψ ((c1 + (c1 + (r + r * r))) * a) = 2 * ψ (r * r * (Q w + δ)) := by
      have hcc : ∀ a : K, (c1 + (c1 + (r + r * r))) * a = (r + r * r) * a := by
        intro a; linear_combination (c1 * a) * h2K
      simp_rw [hcc]
      rw [Finset.sum_congr rfl (fun a ha => ψ_fib r ha), sum_const, ha0,
        card_pair (a_ne_a_add_one a0)]
      simp
    rw [hfibsum, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [Zt_twist]
    have hk : κ c1 r = c1 + (r + r * r) := by unfold κ; ring
    rw [hk]
    have : ψ ((c1 + (r + r * r)) * B w v + r * r * (Q w + Q v)) =
        ψ (r * r * (Q w + δ)) * (ψ ((c1 + (r + r * r)) * B w v) * ψ (r * r * (Q v + δ))) := by
      rw [← ψ_add, ← ψ_add]
      congr 1
      linear_combination (-(r * r * δ)) * h2K
    rw [this]; ring
  simp_rw [hval] at hrep
  rw [← Finset.mul_sum] at hrep
  have hM : ∑ v, Mker c1 w v * Zt δ σ c1 v =
      ∑ r : K, ∑ v : V K N, ψ (κ c1 r * B w v + r * r * (Q w + Q v)) * Zt δ σ c1 v := by
    unfold Mker
    simp_rw [Finset.sum_mul]
    exact Finset.sum_comm
  rw [hM]
  have h2 : (2 : ℤ) ≠ 0 := by norm_num
  apply mul_left_cancel₀ h2
  rw [← hrep, ← hsum]

end RelHemiQ
