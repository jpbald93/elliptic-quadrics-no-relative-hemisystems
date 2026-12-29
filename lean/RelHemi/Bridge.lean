import RelHemi.Q.Final
import RelHemi.Incidence

/-!
# Layer-10 definition bridges (PaperRelHemi)

Restatements of the local definitions under the prose names of the paper: `Q` is the
hyperbolic quadratic form and `B` its polar form, `ψ` is the additive character attached
to the Artin–Schreier subgroup `AS`, `Zt` is the twisted fibre sum `Z_c`, `Mker` is the
integer matrix `q (D(S_q+I)D)_{wv}`, `inO` and `Adj`/`AdjQ` are the point set `O` and
collinearity, `spl` is the split-torus element `s_r`. Most of the 42 declarations are
`rfl`/`Iff.rfl` unfoldings; the rest are short elementary lemmas (the polar-form identity,
membership and sign restatements, existence unpackings, a character-sum restatement).
None of them identifies a local notion with a Mathlib algebraic structure.
-/

set_option linter.unusedSectionVars false

namespace RelHemi

open Finset

section Bridges

variable {N : ℕ}

lemma bridge_V_eq : V N = (Fin N → ZMod 2 × ZMod 2) := rfl
lemma bridge_Q_apply (w : V N) : Q w = ∑ i, (w i).1 * (w i).2 := rfl
lemma bridge_B_apply (w v : V N) : B w v = ∑ i, BH (w i) (v i) := rfl
lemma bridge_BH_apply (h k : ZMod 2 × ZMod 2) : BH h k = h.1 * k.2 + h.2 * k.1 := rfl
lemma bridge_B_eq_polar (w v : V N) : B w v = Q (w + v) + Q w + Q v := by
  have h := Q_add w v
  have h2m : ∀ a : ZMod 2, a * 2 = 0 := by decide
  rw [h]; ring_nf; rw [h2m (Q w), h2m (Q v), zero_add, zero_add]
lemma bridge_sgn_apply (x : ZMod 2) : sgn x = if x = 0 then 1 else -1 := rfl
lemma bridge_F_apply (f : V N → ℤ) (w : V N) : F f w = ∑ v, sgn (B w v) * f v := rfl
lemma bridge_ip_apply (f g : V N → ℤ) : ip f g = ∑ v, f v * g v := rfl
lemma bridge_nsq_apply (f : V N → ℤ) : nsq f = ip f f := rfl
lemma bridge_IsE_iff (f : V N → ℤ) :
    IsE N f ↔ (∀ w, Q w = 0 → f w = 0) ∧ ∀ w, F f w = -(2 : ℤ) ^ N * f w := Iff.rfl
lemma bridge_cardX_eq : cardX N = (univ.filter (fun w : V N => Q w = 1)).card := rfl
lemma bridge_P_exists (x : P N) : ∃ (w : V N) (a b : ZMod 2), x = (w, a, b) := ⟨x.1, x.2.1, x.2.2, rfl⟩
lemma bridge_QE_apply (x : P N) :
    QE x = Q x.1 + (x.2.1 * x.2.1 + x.2.1 * x.2.2 + x.2.2 * x.2.2) := rfl
lemma bridge_BE_apply (x y : P N) :
    BE x y = B x.1 y.1 + (x.2.1 * y.2.2 + x.2.2 * y.2.1) := rfl
lemma bridge_inO_iff (x : P N) : inO x ↔ QE x = 0 ∧ x.2.2 = 1 := Iff.rfl
lemma bridge_Adj_iff (x y : P N) : Adj x y ↔ x ≠ y ∧ BE x y = 0 := Iff.rfl

end Bridges

end RelHemi

namespace RelHemiQ

section Bridges

variable {K : Type*} [Field K] [Fintype K] [DecidableEq K] [CharP K 2] {N : ℕ}

lemma bridge_AS_mem {x : K} : x ∈ AS K ↔ ∃ r, r * r + r = x := mem_AS
lemma bridge_ψ_apply (x : K) : ψ x = if x ∈ AS K then 1 else -1 := rfl
lemma bridge_ψ_pos {x : K} : ψ x = 1 ↔ x ∈ AS K := by
  unfold ψ; split_ifs <;> simp_all
lemma bridge_ψ_neg {x : K} : ψ x = -1 ↔ x ∉ AS K := by
  unfold ψ; split_ifs <;> simp_all
lemma bridge_VQ_eq : V K N = (Fin N → K × K) := rfl
lemma bridge_Q_apply (w : V K N) : Q w = ∑ i, (w i).1 * (w i).2 := rfl
lemma bridge_B_apply (w v : V K N) :
    B w v = ∑ i, ((w i).1 * (v i).2 + (w i).2 * (v i).1) := rfl
lemma bridge_B_eq_polar (w v : V K N) : B w v = Q (w + v) + Q w + Q v := by
  have h := Q_add w v
  have h2m : ∀ a : K, a * 2 = 0 := fun a => by rw [mul_comm, two_eq_zero_K, zero_mul]
  rw [h]; ring_nf; rw [h2m (Q w), h2m (Q v), zero_add, zero_add]
lemma bridge_FT_apply (z : V K N → ℤ) (A : V K N) :
    FT z A = ∑ s : Fin N → K, ψ (∑ i, (A i).2 * s i) * z (pair (fun i => (A i).1) s) := rfl
lemma bridge_M2_det (t : M2 K) : t.det = t.a * t.d + t.b * t.c := rfl
lemma bridge_M2_mul_a (s t : M2 K) : (s.mul t).a = s.a * t.a + s.b * t.c := rfl
lemma bridge_M2_mul_b (s t : M2 K) : (s.mul t).b = s.a * t.b + s.b * t.d := rfl
lemma bridge_M2_mul_c (s t : M2 K) : (s.mul t).c = s.c * t.a + s.d * t.c := rfl
lemma bridge_M2_mul_d (s t : M2 K) : (s.mul t).d = s.c * t.b + s.d * t.d := rfl
lemma bridge_act_apply (t : M2 K) (A : V K N) (i : Fin N) :
    act t A i = (t.a * (A i).1 + t.c * (A i).2, t.b * (A i).1 + t.d * (A i).2) := rfl
lemma bridge_kern_apply (t : M2 K) (z : V K N → ℤ) (w : V K N) :
    kern t z w = ∑ v, ψ (t.c⁻¹ * (t.a * Q w + B w v + t.d * Q v)) * z v := rfl
lemma bridge_κ_apply (c0 r : K) : κ c0 r = c0 + r + r * r := rfl
lemma bridge_Mker_apply (c0 : K) (w v : V K N) :
    Mker c0 w v = ∑ r : K, ψ (κ c0 r * B w v + r * r * (Q w + Q v)) := rfl
lemma bridge_spl_apply (r : K) :
    spl r = ⟨r * r * (r + r * r)⁻¹, 0, (r + r * r)⁻¹, (r * r + 1) * (r + r * r)⁻¹⟩ := rfl
lemma bridge_PQ_exists (x : P K N) : ∃ (w : V K N) (a b : K), x = (w, a, b) := ⟨x.1, x.2.1, x.2.2, rfl⟩
lemma bridge_QE_apply (δ : K) (x : P K N) :
    QE δ x = Q x.1 + (x.2.1 * x.2.1 + x.2.1 * x.2.2 + δ * (x.2.2 * x.2.2)) := rfl
lemma bridge_BE_apply (x y : P K N) :
    BE x y = B x.1 y.1 + (x.2.1 * y.2.2 + x.2.2 * y.2.1) := rfl
lemma bridge_inO_iff (δ : K) (x : P K N) : inO δ x ↔ QE δ x = 0 ∧ x.2.2 = 1 := Iff.rfl
lemma bridge_AdjQ_iff (x y : P K N) : AdjQ x y ↔ x ≠ y ∧ BE x y = 0 := Iff.rfl
lemma bridge_Zt_apply (δ : K) (σ : P K N → ℤ) (c : K) (w : V K N) :
    Zt δ σ c w = ∑ a ∈ fib δ w, ψ (c * a) * σ (w, a, 1) := rfl
lemma bridge_ψ_sum {ι : Type*} (s : Finset ι) (f : ι → K) :
    ψ (∑ i ∈ s, f i) = ∏ i ∈ s, ψ (f i) := ψ_sum s f

end Bridges

end RelHemiQ
