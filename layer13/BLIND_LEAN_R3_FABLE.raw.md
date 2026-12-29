```lean
import Mathlib

open Classical

noncomputable section

/-- V = U ⊕ U with U = F^N, elements w = (u, u*). -/
abbrev BlindV (F : Type) (N : ℕ) : Type := (Fin N → F) × (Fin N → F)

/-- The hyperbolic quadratic form Q_N(u,u*) = u · u*. -/
def BlindQ (F : Type) [Field F] (N : ℕ) (w : BlindV F N) : F :=
  ∑ i, w.1 i * w.2 i

/-- The polar form B((u,u*),(v,v*)) = u·v* + u*·v. -/
def BlindB (F : Type) [Field F] (N : ℕ) (w w' : BlindV F N) : F :=
  ∑ i, (w.1 i * w'.2 i + w.2 i * w'.1 i)

/-- Absolute trace F_q → F_2 (q even). -/
def BlindTr (F : Type) [Field F] [CharP F 2] (x : F) : ZMod 2 :=
  Algebra.trace (ZMod 2) F x

/-- X = {w ∈ V : Tr Q_N(w) = 1}. -/
abbrev BlindX (F : Type) [Field F] [CharP F 2] (N : ℕ) : Type :=
  {w : BlindV F N // BlindTr F (BlindQ F N w) = 1}

/-- The signed matrix S_q, with β(w,w') = B(w,w') + a0(w) + a0(w'). -/
def BlindS (F : Type) [Field F] (N : ℕ) (a0 : BlindV F N → F)
    (w w' : BlindV F N) : ℤ :=
  if w = w' then 0
  else if BlindB F N w w' + a0 w + a0 w' = 0 then 1
  else if BlindB F N w w' + a0 w + a0 w' = 1 then -1
  else 0

/-- The point set O = Q^-(2N+1,q) \ Q : points ⟨(w,a,1)⟩ with Q_N(w) + a^2 + a + δ = 0. -/
abbrev BlindO (F : Type) [Field F] (N : ℕ) (δ : F) : Type :=
  {p : BlindV F N × F // BlindQ F N p.1 + p.2 ^ 2 + p.2 + δ = 0}

/-- Collinearity on O: distinct and B(w,w') = a + a'. -/
def BlindAdj (F : Type) [Field F] (N : ℕ) (δ : F) (p p' : BlindO F N δ) : Prop :=
  p ≠ p' ∧ BlindB F N p.1.1 p'.1.1 = p.1.2 + p'.1.2

-- Theorem 1.4
theorem blind_1 (F : Type) [Field F] [Fintype F] [CharP F 2] (N : ℕ) (hN : 1 ≤ N)
    (δ : F) (hδ : BlindTr F δ = 1)
    (a0 : BlindV F N → F)
    (ha0 : ∀ w : BlindX F N, a0 w.1 ^ 2 + a0 w.1 = BlindQ F N w.1 + δ)
    (y : BlindX F N → ℤ)
    (hy : ∀ w : BlindX F N,
      ∑ w' : BlindX F N, BlindS F N a0 w.1 w'.1 * y w'
        = -(((Fintype.card F : ℤ)) ^ N + 1) * y w) :
    ((Fintype.card F : ℤ) + 1) ∣ ∑ w : BlindX F N, y w ^ 2 := by sorry

-- Theorem 1.2 (eigenvector form, general even q, odd N)
theorem blind_2 (F : Type) [Field F] [Fintype F] [CharP F 2] (N : ℕ) (hN : Odd N)
    (δ : F) (hδ : BlindTr F δ = 1) :
    ¬ ∃ σ : BlindO F N δ → ℤ,
      (∀ x, σ x = 1 ∨ σ x = -1) ∧
      ∀ x, ∑ y ∈ Finset.univ.filter (fun y => BlindAdj F N δ x y), σ y
        = -(((Fintype.card F : ℤ)) ^ N + 1) * σ x := by sorry

-- Proposition 2.1 (abstract eigenvector criterion)
-- AMBIGUOUS: σ could be taken integer- or complex-valued; the family could be an indexed family (with repetitions).
theorem blind_3 {α : Type} [Fintype α] (Adj : α → α → Prop)
    (G : Finset (Finset α)) (g0 g1 : ℕ)
    (h0 : ∀ x : α, (G.filter (fun g => x ∈ g)).card = g0)
    (h1 : ∀ x y : α, x ≠ y → Adj x y → (G.filter (fun g => x ∈ g ∧ y ∈ g)).card = g1)
    (h2 : ∀ x y : α, x ≠ y → ¬ Adj x y → (G.filter (fun g => x ∈ g ∧ y ∈ g)).card = 0)
    (σ : α → ℝ) (hσ : ∀ g ∈ G, ∑ x ∈ g, σ x = 0) :
    ∀ x : α, (g0 : ℝ) * σ x
      + (g1 : ℝ) * ∑ y ∈ Finset.univ.filter (fun y => y ≠ x ∧ Adj x y), σ y = 0 := by sorry

/-! ### The binary case q = 2 -/

/-- X_N = {Q_N = 1} over F_2. -/
abbrev BlindX2 (N : ℕ) : Type :=
  {w : BlindV (ZMod 2) N // BlindQ (ZMod 2) N w = 1}

/-- (-1)^x for x ∈ F_2. -/
def BlindSgn (x : ZMod 2) : ℝ := if x = 0 then 1 else -1

/-- S = S_2 : S_{w,w'} = (-1)^{B(w,w')} for w ≠ w', zero diagonal. -/
def BlindS2 (N : ℕ) (w w' : BlindV (ZMod 2) N) : ℝ :=
  if w = w' then 0 else BlindSgn (BlindB (ZMod 2) N w w')

/-- Full symplectic Fourier transform on V_N = F_2^{2N}. -/
def BlindFT (N : ℕ) (f : BlindV (ZMod 2) N → ℝ) (w : BlindV (ZMod 2) N) : ℝ :=
  ∑ v : BlindV (ZMod 2) N, BlindSgn (BlindB (ZMod 2) N w v) * f v

/-- f ∈ E^-_N : f vanishes off X_N and F_N f = -2^N f. -/
def BlindIsE (N : ℕ) (f : BlindV (ZMod 2) N → ℝ) : Prop :=
  (∀ v, BlindQ (ZMod 2) N v ≠ 1 → f v = 0) ∧
  ∀ w, BlindFT N f w = -(2 : ℝ) ^ N * f w

/-- Extension by zero of a function on X_N. -/
def BlindExt (N : ℕ) (y : BlindX2 N → ℝ) (v : BlindV (ZMod 2) N) : ℝ :=
  if h : BlindQ (ZMod 2) N v = 1 then y ⟨v, h⟩ else 0

/-- ‖f‖^2 = Σ f(v)^2. -/
def BlindNormSq (N : ℕ) (f : BlindV (ZMod 2) N → ℝ) : ℝ :=
  ∑ v : BlindV (ZMod 2) N, f v ^ 2

/-- f_h(v) = f(h + v), with h = a e + b e* in the hyperbolic plane H given by the first
coordinates of u and u*, and v ∈ V_N embedded in V_{N+1} = H ⊥ V_N. -/
def BlindSlice (N : ℕ) (f : BlindV (ZMod 2) (N + 1) → ℝ) (a b : ZMod 2)
    (v : BlindV (ZMod 2) N) : ℝ :=
  f ((Fin.cons a v.1 : Fin (N + 1) → ZMod 2), (Fin.cons b v.2 : Fin (N + 1) → ZMod 2))

-- Proposition 7.1
theorem blind_4 (N : ℕ) (y : BlindX2 N → ℝ) :
    (∀ w : BlindX2 N,
      ∑ w' : BlindX2 N, BlindS2 N w.1 w'.1 * y w' = -((2 : ℝ) ^ N + 1) * y w)
    ↔ BlindIsE N (BlindExt N y) := by sorry

-- Lemma 7.2 (Splitting lemma), stated for N+1 ≥ 1 with V_{N+1} = H ⊥ V_N
theorem blind_5a (N : ℕ) (f : BlindV (ZMod 2) (N + 1) → ℝ) (hf : BlindIsE (N + 1) f) :
    BlindIsE N (fun v => BlindSlice N f 1 0 v - BlindSlice N f 0 1 v) ∧
    BlindNormSq N (fun v => BlindSlice N f 1 0 v + BlindSlice N f 0 1 v)
      = BlindNormSq N (fun v => BlindSlice N f 0 0 v + BlindSlice N f 1 1 v) ∧
    2 * BlindNormSq (N + 1) f
      = 3 * BlindNormSq N (fun v => BlindSlice N f 0 0 v + BlindSlice N f 1 1 v)
        + BlindNormSq N (fun v => BlindSlice N f 1 0 v - BlindSlice N f 0 1 v) := by sorry

-- Theorem 7.3
theorem blind_5b (N : ℕ) (f : BlindV (ZMod 2) N → ℤ)
    (hf : BlindIsE N (fun v => (f v : ℝ))) :
    (3 : ℤ) ∣ ∑ v : BlindV (ZMod 2) N, f v ^ 2 := by sorry

-- Theorem 1.2 for q = 2, family form (δ = 1)
-- AMBIGUOUS: "the stated generator counts" could instead be the explicit numbers
-- g0 = ∏_{i=2}^{N} (2^i+1), g1 = ∏_{i=2}^{N-1} (2^i+1); here we only assume g0 = (2^N+1) g1, g1 > 0.
theorem blind_6 (N : ℕ) (hN : Odd N)
    (G : Finset (Finset (BlindO (ZMod 2) N 1))) (g0 g1 : ℕ)
    (hg1 : 0 < g1) (hg : g0 = (2 ^ N + 1) * g1)
    (h0 : ∀ x : BlindO (ZMod 2) N 1, (G.filter (fun g => x ∈ g)).card = g0)
    (h1 : ∀ x y : BlindO (ZMod 2) N 1, BlindAdj (ZMod 2) N 1 x y →
      (G.filter (fun g => x ∈ g ∧ y ∈ g)).card = g1)
    (h2 : ∀ x y : BlindO (ZMod 2) N 1, x ≠ y → ¬ BlindAdj (ZMod 2) N 1 x y →
      (G.filter (fun g => x ∈ g ∧ y ∈ g)).card = 0) :
    ¬ ∃ R : Finset (BlindO (ZMod 2) N 1), ∀ g ∈ G, 2 * (R ∩ g).card = g.card := by sorry

end
```