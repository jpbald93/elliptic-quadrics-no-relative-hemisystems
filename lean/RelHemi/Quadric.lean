import RelHemi.Seidel

/-!
# The elliptic quadric `Q⁻(2N+1, 2)` and its collinearity graph off a parabolic section

Points of `PG(2N+1, 2)` are the nonzero vectors of `P N = 𝔽₂^{2N} × 𝔽₂ × 𝔽₂`, with
coordinates `(w, a, b)`.  The elliptic quadric is `QE(w, a, b) = Q_N(w) + a² + ab + b²`
(the binary form `a² + ab + b²` is anisotropic, `aniso`), its polar form is `BE`
(`QE_add`), and `Π = {b = 0}` is a parabolic hyperplane section `Q(2N, 2)`.

`O` (`inO`) is the set of points of the quadric not in `Π`; over `𝔽₂` every such point
has the unique representative with `b = 1`.  Two points of the quadric are collinear on it
iff they are distinct and orthogonal (`Adj`).

**Main theorem** (`no_relhemi_eigenvector`): for `N` odd there is no `σ : O → {±1}` with
`A σ = -(2^N + 1) σ`, where `A` is the collinearity matrix on `O`.  By the classical
eigenvector criterion (relative hemisystems give such `σ = 2·1_R - 1`, see
`RelHemi.Incidence`), `Q⁻(2N+1, 2)` has no relative hemisystem for `N` odd.
-/

namespace RelHemi

open Finset

/-- Vectors `(w, a, b)` of `𝔽₂^{2N+2}`. -/
abbrev P (N : ℕ) := V N × ZMod 2 × ZMod 2

/-- The elliptic quadratic form `Q_N(w) + a² + ab + b²`. -/
def QE {N : ℕ} (x : P N) : ZMod 2 :=
  Q x.1 + (x.2.1 * x.2.1 + x.2.1 * x.2.2 + x.2.2 * x.2.2)

/-- Its polar form. -/
def BE {N : ℕ} (x y : P N) : ZMod 2 := B x.1 y.1 + (x.2.1 * y.2.2 + x.2.2 * y.2.1)

/-- The binary form `a² + ab + b²` is anisotropic over `𝔽₂`. -/
lemma aniso (a b : ZMod 2) : a * a + a * b + b * b = 0 ↔ a = 0 ∧ b = 0 := by
  revert a b; decide

lemma Q_add {N : ℕ} (w v : V N) : Q (w + v) = Q w + Q v + B w v := by
  unfold Q B BH
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]; ring

/-- `BE` is the polar form of `QE`. -/
lemma QE_add {N : ℕ} (x y : P N) : QE (x + y) = QE x + QE y + BE x y := by
  unfold QE BE
  simp only [Prod.fst_add, Prod.snd_add, Q_add]
  have h2 : (2 : ZMod 2) = 0 := rfl
  linear_combination (x.2.1 * y.2.1 + x.2.2 * y.2.2) * h2

/-- The points of `Q⁻(2N+1, 2)` not on the parabolic section `Π = {b = 0}`. -/
def inO {N : ℕ} (x : P N) : Prop := QE x = 0 ∧ x.2.2 = 1

instance {N : ℕ} (x : P N) : Decidable (inO x) := by unfold inO; infer_instance

/-- Collinearity on the quadric: distinct and orthogonal. -/
def Adj {N : ℕ} (x y : P N) : Prop := x ≠ y ∧ BE x y = 0

instance {N : ℕ} (x y : P N) : Decidable (Adj x y) := by unfold Adj; infer_instance

lemma inO_iff {N : ℕ} (w : V N) (a b : ZMod 2) : inO ((w, a, b) : P N) ↔ Q w = 1 ∧ b = 1 := by
  simp only [inO, QE]
  generalize Q w = q
  revert q a b; decide

lemma char2_solve (p a a' : ZMod 2) : p + (a * 1 + 1 * a') = 0 ↔ a' = a + p := by
  revert p a a'; decide

/-- The neighbours of `(w, a, 1)` in `O` are the points `(v, a + B(w,v), 1)`, `v ∈ X_N`,
`v ≠ w`. -/
lemma adj_sum {N : ℕ} (g : P N → ℤ) (w : V N) (a : ZMod 2) :
    ∑ y ∈ univ.filter (fun y => inO y ∧ Adj ((w, a, 1) : P N) y), g y =
      ∑ v ∈ univ.filter (fun v => Q v = 1 ∧ v ≠ w), g (v, a + B w v, 1) := by
  refine Finset.sum_nbij' (fun y => y.1) (fun v => ((v, a + B w v, 1) : P N)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨v, a', b'⟩ hy
    simp only [mem_filter, mem_univ, true_and, inO_iff, Adj, BE] at hy ⊢
    obtain ⟨⟨hv, rfl⟩, hne, hB⟩ := hy
    refine ⟨hv, fun hvw => hne ?_⟩
    subst hvw
    rw [char2_solve, B_self, add_zero] at hB
    rw [hB]
  · intro v hv
    simp only [mem_filter, mem_univ, true_and] at hv ⊢
    refine ⟨(inO_iff _ _ _).mpr ⟨hv.1, rfl⟩, ?_⟩
    unfold Adj
    refine ⟨fun h => hv.2 ((Prod.mk.inj h).1.symm), ?_⟩
    simp only [BE]
    exact (char2_solve _ _ _).mpr rfl
  · rintro ⟨v, a', b'⟩ hy
    simp only [mem_filter, mem_univ, true_and, inO_iff, Adj, BE] at hy
    obtain ⟨⟨_, rfl⟩, _, hB⟩ := hy
    rw [char2_solve] at hB
    rw [hB]
  · intro v _; rfl
  · rintro ⟨v, a', b'⟩ hy
    simp only [mem_filter, mem_univ, true_and, inO_iff, Adj, BE] at hy
    obtain ⟨⟨_, rfl⟩, _, hB⟩ := hy
    rw [char2_solve] at hB
    rw [hB]

lemma sum_X_erase {N : ℕ} (g : V N → ℤ) (w : V N) (hw : Q w = 1) :
    ∑ v ∈ univ.filter (fun v => Q v = 1 ∧ v ≠ w), g v =
      (∑ v ∈ univ.filter (fun v => Q v = 1), g v) - g w := by
  have h : univ.filter (fun v : V N => Q v = 1 ∧ v ≠ w) =
      (univ.filter (fun v : V N => Q v = 1)).erase w := by
    ext v; simp [Finset.mem_erase, and_comm]
  rw [h, Finset.sum_erase_eq_sub (by simp [hw])]

/-- **Main theorem (graph form).** For `N` odd, the collinearity graph of `O ⊂ Q⁻(2N+1, 2)`
has no `±1`-valued eigenvector for the eigenvalue `-(2^N + 1)`. -/
theorem no_relhemi_eigenvector {N : ℕ} (hN : N % 2 = 1) (σ : P N → ℤ)
    (hpm : ∀ x, inO x → σ x = 1 ∨ σ x = -1)
    (heig : ∀ x, inO x →
      ∑ y ∈ univ.filter (fun y => inO y ∧ Adj x y), σ y = -((2 : ℤ) ^ N + 1) * σ x) :
    False := by
  set X := univ.filter (fun v : V N => Q v = 1) with hXdef
  have hO : ∀ v a, Q v = 1 → inO ((v, a, 1) : P N) := fun v a hv => (inO_iff v a 1).mpr ⟨hv, rfl⟩
  have E : ∀ w a, Q w = 1 →
      ∑ v ∈ univ.filter (fun v => Q v = 1 ∧ v ≠ w), σ (v, a + B w v, 1) =
        -((2 : ℤ) ^ N + 1) * σ (w, a, 1) := fun w a hw => by
    rw [← adj_sum σ w a]; exact heig _ (hO w a hw)
  -- even and odd parts in the `a`-coordinate
  set s : V N → ℤ := fun v => σ (v, 0, 1) + σ (v, 1, 1) with hs
  set d : V N → ℤ := fun v => σ (v, 0, 1) - σ (v, 1, 1) with hd
  have pt_s : ∀ v (c : ZMod 2), σ (v, 0 + c, 1) + σ (v, 1 + c, 1) = s v := by
    intro v c
    rcases zmod2_cases c with rfl | rfl
    · simp [s]
    · simp only [s, zero_add, show (1 : ZMod 2) + 1 = 0 from rfl]; ring
  have pt_d : ∀ v (c : ZMod 2), σ (v, 0 + c, 1) - σ (v, 1 + c, 1) = sgn c * d v := by
    intro v c
    rcases zmod2_cases c with rfl | rfl
    · simp [d]
    · simp only [d, zero_add, show (1 : ZMod 2) + 1 = 0 from rfl, sgn_one]; ring
  have Es : ∀ w, Q w = 1 →
      ∑ v ∈ univ.filter (fun v => Q v = 1 ∧ v ≠ w), s v = -((2 : ℤ) ^ N + 1) * s w := by
    intro w hw
    have h0 := E w 0 hw
    have h1 := E w 1 hw
    rw [← Finset.sum_congr rfl fun v _ => pt_s v (B w v), Finset.sum_add_distrib, h0, h1]
    simp only [s]; ring
  have Ed : ∀ w, Q w = 1 →
      ∑ v ∈ univ.filter (fun v => Q v = 1 ∧ v ≠ w), sgn (B w v) * d v =
        -((2 : ℤ) ^ N + 1) * d w := by
    intro w hw
    have h0 := E w 0 hw
    have h1 := E w 1 hw
    rw [← Finset.sum_congr rfl fun v _ => pt_d v (B w v), Finset.sum_sub_distrib, h0, h1]
    simp only [d]; ring
  -- the even part vanishes on `X_N`
  set T := ∑ v ∈ X, s v with hT
  have hTw : ∀ w, Q w = 1 → T = -(2 : ℤ) ^ N * s w := by
    intro w hw
    have := Es w hw
    rw [sum_X_erase s w hw, ← hXdef, ← hT] at this
    linear_combination this
  have hT0 : T = 0 := by
    have hsum : (cardX N : ℤ) * T = -(2 : ℤ) ^ N * T := by
      calc (cardX N : ℤ) * T = ∑ w ∈ X, T := by
              rw [Finset.sum_const, nsmul_eq_mul]; rfl
        _ = ∑ w ∈ X, -(2 : ℤ) ^ N * s w := Finset.sum_congr rfl fun w hw =>
              hTw w (by simpa [hXdef] using hw)
        _ = -(2 : ℤ) ^ N * T := by rw [hT, Finset.mul_sum]
    have hpos : (0 : ℤ) < (cardX N : ℤ) + 2 ^ N := by positivity
    have : ((cardX N : ℤ) + 2 ^ N) * T = 0 := by linear_combination hsum
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hpos.ne'
    · exact h
  have hs0 : ∀ w, Q w = 1 → s w = 0 := by
    intro w hw
    have h := hTw w hw
    rw [hT0] at h
    have h2 : (2 : ℤ) ^ N ≠ 0 := pow_ne_zero _ two_ne_zero
    have : (2 : ℤ) ^ N * s w = 0 := by linear_combination h
    exact (mul_eq_zero.mp this).resolve_left h2
  -- the odd part gives a `±1` eigenvector of the Seidel-type matrix
  set y : V N → ℤ := fun v => σ (v, 0, 1) with hy
  have hdy : ∀ v, Q v = 1 → d v = 2 * y v := by
    intro v hv
    have := hs0 v hv
    simp only [s] at this
    simp only [d, y]; linear_combination -this
  refine no_pm_one_eigenvector hN y (fun w hw => hpm _ (hO w 0 hw)) (fun w hw => ?_)
  have h := Ed w hw
  rw [sum_X_erase (fun v => sgn (B w v) * d v) w hw, B_self, sgn_zero, one_mul] at h
  have hsum : ∑ v ∈ univ.filter (fun v => Q v = 1), sgn (B w v) * d v =
      2 * ∑ v ∈ univ.filter (fun v => Q v = 1), sgn (B w v) * y v := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun v hv => ?_
    rw [hdy v (by simpa using hv)]; ring
  rw [hsum, hdy w hw] at h
  refine mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0) ?_
  linear_combination h

end RelHemi
