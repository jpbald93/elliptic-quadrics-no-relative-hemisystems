```lean
import Mathlib

open Classical

noncomputable section

/-- V = U ⊕ U with U = F^N. -/
abbrev BlindV (F : Type*) (N : ℕ) := (Fin N → F) × (Fin N → F)

/-- Hyperbolic quadratic form Q_N(u,u*) = u · u*. -/
def BlindQ {F : Type*} [CommRing F] {N : ℕ} (w : BlindV F N) : F :=
  ∑ i, w.1 i * w.2 i

/-- Polar form B((u,u*),(v,v*)) = u·v* + u*·v. -/
def BlindB {F : Type*} [CommRing F] {N : ℕ} (w w' : BlindV F N) : F :=
  ∑ i, (w.1 i * w'.2 i + w.2 i * w'.1 i)

/-- Absolute trace F_q → F_2 (q = 2^e), valued in the prime subfield {0,1} ⊆ F. -/
def BlindTr {F : Type*} [Field F] [Fintype F] (x : F) : F :=
  ∑ i ∈ Finset.range (Nat.log 2 (Fintype.card F)), x ^ (2 ^ i)

/-- X = {w ∈ V : Tr Q_N(w) = 1}. -/
abbrev BlindX (F : Type*) [Field F] [Fintype F] (N : ℕ) :=
  {w : BlindV F N // BlindTr (BlindQ w) = 1}

/-- The signed matrix S_q (depends on the choice a0 of roots of a^2 + a = Q_N(w) + δ). -/
def BlindS {F : Type*} [Field F] {N : ℕ} (a0 : BlindV F N → F)
    (w w' : BlindV F N) : ℤ :=
  if w = w' then 0
  else if BlindB w w' + a0 w + a0 w' = 0 then 1
  else if BlindB w w' + a0 w + a0 w' = 1 then -1
  else 0

/-- Points of the elliptic quadric outside the hyperplane b = 0, via representatives (w,a,1). -/
abbrev BlindO (F : Type*) [Field F] (N : ℕ) (δ : F) :=
  {p : BlindV F N × F // p.2 ^ 2 + p.2 = BlindQ p.1 + δ}

/-- Collinearity on the quadric: distinct and B(w,w') = a + a'. -/
def BlindAdj {F : Type*} [Field F] {N : ℕ} {δ : F} (p p' : BlindO F N δ) : Prop :=
  p ≠ p' ∧ BlindB p.1.1 p'.1.1 = p.1.2 + p'.1.2

/-- Sign (-1)^x for x ∈ F_2. -/
def BlindSgn (x : ZMod 2) : ℝ := if x = 0 then 1 else -1

/-- X_N for q = 2: {Q_N = 1}. -/
abbrev BlindX2 (N : ℕ) := {w : BlindV (ZMod 2) N // BlindQ w = 1}

/-- S = S_2 : S_{w,w'} = (-1)^{B(w,w')} for w ≠ w', zero diagonal. -/
def BlindS2 {N : ℕ} (w w' : BlindV (ZMod 2) N) : ℝ :=
  if w = w' then 0 else BlindSgn (BlindB w w')

/-- Full symplectic Fourier transform on V_N = F_2^{2N}. -/
def BlindFourier {N : ℕ} (f : BlindV (ZMod 2) N → ℝ) (w : BlindV (ZMod 2) N) : ℝ :=
  ∑ v, BlindSgn (BlindB w v) * f v

/-- Membership in E^-_N. -/
def BlindIsE (N : ℕ) (f : BlindV (ZMod 2) N → ℝ) : Prop :=
  (∀ v, BlindQ v ≠ 1 → f v = 0) ∧ ∀ w, BlindFourier f w = -(2 : ℝ) ^ N * f w

/-- Squared norm. -/
def BlindNormSq {α : Type*} [Fintype α] (f : α → ℝ) : ℝ := ∑ x, f x ^ 2

/-- The vector h + v ∈ V_{N+1} = H ⊥ V_N, where h = a·e + b·e^* ∈ H. -/
def BlindEmb {N : ℕ} (a b : ZMod 2) (v : BlindV (ZMod 2) N) : BlindV (ZMod 2) (N + 1) :=
  (Fin.cons a v.1, Fin.cons b v.2)

-- Theorem 1.4
theorem blind_1 (F : Type*) [Field F] [Fintype F] [CharP F 2] (N : ℕ) (hN : 1 ≤ N)
    (δ : F) (hδ : BlindTr δ = 1) (a0 : BlindV F N → F)
    (ha0 : ∀ w : BlindV F N, BlindTr (BlindQ w) = 1 → a0 w ^ 2 + a0 w = BlindQ w + δ)
    (y : BlindX F N → ℤ)
    (hy : ∀ w : BlindX F N,
      ∑ w' : BlindX F N, BlindS a0 w.1 w'.1 * y w'
        = -((Fintype.card F : ℤ) ^ N + 1) * y w) :
    ((Fintype.card F : ℤ) + 1) ∣ ∑ w, y w ^ 2 := by sorry

-- Theorem 1.2 (eigenvector form, general even q, odd N)
theorem blind_2 (F : Type*) [Field F] [Fintype F] [CharP F 2] (N : ℕ) (hN : Odd N)
    (δ : F) (hδ : BlindTr δ = 1) :
    ¬ ∃ σ : BlindO F N δ → ℤ,
      (∀ x, σ x = 1 ∨ σ x = -1) ∧
      ∀ x, ∑ y ∈ Finset.univ.filter (fun y => BlindAdj x y), σ y
        = -((Fintype.card F : ℤ) ^ N + 1) * σ x := by sorry

-- Proposition 2.1 (abstract eigenvector criterion)
theorem blind_3 {α : Type*} [Fintype α] (adj : α → α → Prop)
    (G : Finset (Finset α)) (g0 g1 : ℕ)
    (h0 : ∀ x, (G.filter (fun g => x ∈ g)).card = g0)
    (h1 : ∀ x y, x ≠ y → adj x y → (G.filter (fun g => x ∈ g ∧ y ∈ g)).card = g1)
    (h2 : ∀ x y, x ≠ y → ¬ adj x y → ∀ g ∈ G, ¬ (x ∈ g ∧ y ∈ g))
    (σ : α → ℤ) (hσ : ∀ g ∈ G, ∑ x ∈ g, σ x = 0) (x : α) :
    (g0 : ℤ) * σ x
      + (g1 : ℤ) * ∑ y ∈ Finset.univ.filter (fun y => y ≠ x ∧ adj x y), σ y = 0 := by sorry

-- Proposition 7.1
theorem blind_4 (N : ℕ) (y : BlindX2 N → ℝ) :
    (∀ w : BlindX2 N, ∑ w' : BlindX2 N, BlindS2 w.1 w'.1 * y w'
        = -((2 : ℝ) ^ N + 1) * y w)
    ↔ BlindIsE N (fun v => if h : BlindQ v = 1 then y ⟨v, h⟩ else 0) := by sorry

-- Lemma 7.2 (Splitting lemma), stated for V_{N+1} = H ⊥ V_N
theorem blind_5a (N : ℕ) (f : BlindV (ZMod 2) (N + 1) → ℝ) (hf : BlindIsE (N + 1) f) :
    BlindIsE N (fun v => f (BlindEmb 1 0 v) - f (BlindEmb 0 1 v)) ∧
    BlindNormSq (fun v : BlindV (ZMod 2) N => f (BlindEmb 1 0 v) + f (BlindEmb 0 1 v))
      = BlindNormSq (fun v : BlindV (ZMod 2) N => f (BlindEmb 0 0 v) + f (BlindEmb 1 1 v)) ∧
    2 * BlindNormSq f
      = 3 * BlindNormSq (fun v : BlindV (ZMod 2) N => f (BlindEmb 0 0 v) + f (BlindEmb 1 1 v))
        + BlindNormSq (fun v : BlindV (ZMod 2) N => f (BlindEmb 1 0 v) - f (BlindEmb 0 1 v)) := by
  sorry

-- Theorem 7.3
theorem blind_5b (N : ℕ) (f : BlindV (ZMod 2) N → ℝ) (hf : BlindIsE N f)
    (hint : ∀ v, ∃ n : ℤ, f v = n) :
    ∃ k : ℤ, BlindNormSq f = 3 * (k : ℝ) := by sorry

-- Theorem 1.2 for q = 2, family form (δ = 1)
-- AMBIGUOUS: the "stated generator counts" could instead be given explicitly as
-- g0 = ∏_{i=2}^{N} (2^i+1), g1 = ∏_{i=2}^{N-1} (2^i+1); here we only assume
-- g0 = (2^N+1) * g1 with g1 > 0, which those values satisfy.
theorem blind_6 (N : ℕ) (hN : Odd N)
    (G : Finset (Finset (BlindO (ZMod 2) N 1))) (g0 g1 : ℕ)
    (hg1 : 0 < g1) (hg : g0 = (2 ^ N + 1) * g1)
    (h0 : ∀ x, (G.filter (fun g => x ∈ g)).card = g0)
    (h1 : ∀ x y, BlindAdj x y → (G.filter (fun g => x ∈ g ∧ y ∈ g)).card = g1)
    (h2 : ∀ x y, x ≠ y → ¬ BlindAdj x y → ∀ g ∈ G, ¬ (x ∈ g ∧ y ∈ g)) :
    ¬ ∃ R : Finset (BlindO (ZMod 2) N 1), ∀ g ∈ G, 2 * (R ∩ g).card = g.card := by sorry

end
```