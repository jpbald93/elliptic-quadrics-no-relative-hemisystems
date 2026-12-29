import RelHemi

/-! Kernel check of the main statements; every axiom list must be
`[propext, Classical.choice, Quot.sound]` (or a subset). -/

open RelHemi

/-! ## Part I: q = 2, elementary proof (splitting lemma, mod-3 theorem) -/
-- symplectic Fourier analysis on 𝔽₂^{2N}
#print axioms RelHemi.sum_sgn_B
#print axioms RelHemi.F_F
#print axioms RelHemi.ip_F_comm
#print axioms RelHemi.nsq_F
-- splitting lemma and the mod-3 theorem
#print axioms RelHemi.step_D
#print axioms RelHemi.step_norm
#print axioms RelHemi.three_dvd_nsq
-- |X_N|
#print axioms RelHemi.cardX_succ
#print axioms RelHemi.cardX_formula
#print axioms RelHemi.cardX_mod_three
-- Seidel form
#print axioms RelHemi.isE_of_weak
#print axioms RelHemi.no_pm_one_eigenvector
-- the elliptic quadric Q⁻(2N+1,2)
#print axioms RelHemi.aniso
#print axioms RelHemi.QE_add
#print axioms RelHemi.inO_iff
#print axioms RelHemi.adj_sum
#print axioms RelHemi.no_relhemi_eigenvector
-- eigenvector criterion and the final statement
#print axioms RelHemi.eigen_of_balanced
#print axioms RelHemi.no_relative_hemisystem

/-! ## Part II: every even q (finite field K of characteristic 2), torus proof -/
-- the additive character ψ (Artin–Schreier), orthogonality
#print axioms RelHemiQ.card_AS
#print axioms RelHemiQ.ψ_add
#print axioms RelHemiQ.ψ_mul_self
#print axioms RelHemiQ.sum_ψ_dot
-- mixed model of the Weil representation
#print axioms RelHemiQ.FT_act
#print axioms RelHemiQ.nsq_FT
-- the nonsplit torus
#print axioms RelHemiQ.det_e_ne_zero
#print axioms RelHemiQ.inv_mem_T
#print axioms RelHemiQ.act_inj
#print axioms RelHemiQ.T_eq
#print axioms RelHemiQ.card_T
-- divisibility theorem (Theorem 1.4)
#print axioms RelHemiQ.sum_kern
#print axioms RelHemiQ.invariant
#print axioms RelHemiQ.orbit_div
#print axioms RelHemiQ.main_div
-- the quadric Q⁻(2N+1,q) and the transformed eigen-equation
#print axioms RelHemiQ.aniso_q
#print axioms RelHemiQ.QE_add
#print axioms RelHemiQ.fib_eq_pair
#print axioms RelHemiQ.nbr_sum
#print axioms RelHemiQ.char_expand
#print axioms RelHemiQ.eig_Z
-- the even part (split torus, Cauchy–Schwarz)
#print axioms RelHemiQ.norm_kern
#print axioms RelHemiQ.inner_le
#print axioms RelHemiQ.even_zero
-- counting and the final statements
#print axioms RelHemiQ.sum_ψ_Q
#print axioms RelHemiQ.card_X_two
#print axioms RelHemiQ.no_relhemi_eigenvector_q
#print axioms RelHemiQ.no_relative_hemisystem_q

-- the statements themselves
#check @RelHemi.three_dvd_nsq
#check @RelHemi.no_relative_hemisystem
#check @RelHemiQ.main_div
#check @RelHemiQ.no_relhemi_eigenvector_q
#check @RelHemiQ.no_relative_hemisystem_q
