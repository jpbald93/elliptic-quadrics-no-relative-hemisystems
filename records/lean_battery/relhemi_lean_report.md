# leancheck — relhemi_lean (2026-12-29 21:53 UTC)

- path: /home/jackagent/relhemi_lean
- HEAD: 49bc185b28e961eade1435813016d40bda7e8228
- uncommitted entries: 0

## Layers 1-2 — gate and tamper
```
PASS (89 declarations, standard axioms only)
ok card_AS_value rejected
ok card_T_value rejected
ok main_div_mod rejected
ok no_eig_parity rejected
ok no_hemisystem_half rejected
ok inO_iff_value rejected
ok three_dvd_nsq_value rejected
ok eigen_of_balanced_coef rejected
ALL 8 TAMPERING TESTS REJECTED
```
## Layers 4,5,8 — mutations, contradiction probe, satisfiability
# Lean statement audit (jack)

Generated 2026-12-29 22:17 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 191, "mut": 385, "killed": 383, "surv": 2, "tout": 0, "contra": 0, "sat": 113, "unres": 72, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## relhemi_lean
- theorems: 191
- step 1 mutants: 385 | killed 383 | killed-timeout 0 | SURVIVED 2 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 98 | no-hyp 87 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 113 | unresolved 22 | stmt-invalid 50 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 0 [0 of them not certified by step 2b] | rejected claims 0
  - SURVIVED detail: 
  - SURVIVOR `no_pm_one_eigenvector` [False->True@5]: `False` -> `True`
  - SURVIVED detail: own proof compiled; downstream errors at lines [134]
  - SURVIVOR `no_relhemi_eigenvector_q` [False->True@5]: `False` -> `True`
  - needs manual satisfiability check: `bridge_kern_apply` (unresolved)
  - needs manual satisfiability check: `eigen_of_balanced` (unresolved)
  - needs manual satisfiability check: `no_relative_hemisystem` (unresolved)
  - needs manual satisfiability check: `no_relhemi_eigenvector` (unresolved)
  - needs manual satisfiability check: `no_pm_one_eigenvector` (unresolved)
  - needs manual satisfiability check: `eqs` (stmt-invalid)
  - needs manual satisfiability check: `step_D` (stmt-invalid)
  - needs manual satisfiability check: `step_norm` (stmt-invalid)
  - needs manual satisfiability check: `lam_ne_zero` (unresolved)
  - needs manual satisfiability check: `spl_det` (unresolved)
  - needs manual satisfiability check: `spl_c` (unresolved)
  - needs manual satisfiability check: `kern_spl` (unresolved)
  - needs manual satisfiability check: `norm_kern` (unresolved)
  - needs manual satisfiability check: `inner_le` (unresolved)
  - needs manual satisfiability check: `even_zero` (unresolved)
  - needs manual satisfiability check: `mem_AS` (stmt-invalid)
  - needs manual satisfiability check: `zero_mem_AS` (stmt-invalid)
  - needs manual satisfiability check: `mul_self_add_mem_AS` (stmt-invalid)
  - needs manual satisfiability check: `AS_add` (stmt-invalid)
  - needs manual satisfiability check: `fiber_AS` (stmt-invalid)
  - needs manual satisfiability check: `card_AS` (stmt-invalid)
  - needs manual satisfiability check: `card_not_AS` (stmt-invalid)
  - needs manual satisfiability check: `add_mem_AS_of_not` (stmt-invalid)
  - needs manual satisfiability check: `ψ_zero` (stmt-invalid)
  - needs manual satisfiability check: `ψ_add` (stmt-invalid)
  - needs manual satisfiability check: `ψ_mul_ψ` (stmt-invalid)
  - needs manual satisfiability check: `ψ_cases` (stmt-invalid)
  - needs manual satisfiability check: `ψ_mul_self` (stmt-invalid)
  - needs manual satisfiability check: `exists_ψ_neg` (stmt-invalid)
  - needs manual satisfiability check: `sum_ψ` (stmt-invalid)
  - needs manual satisfiability check: `sum_ψ_mul` (stmt-invalid)
  - needs manual satisfiability check: `ψ_sum` (stmt-invalid)
  - needs manual satisfiability check: `sum_ψ_dot` (stmt-invalid)
  - needs manual satisfiability check: `no_relhemi_eigenvector_q` (stmt-invalid)
  - needs manual satisfiability check: `no_relative_hemisystem_q` (stmt-invalid)
  - needs manual satisfiability check: `aniso_q` (stmt-invalid)
  - needs manual satisfiability check: `fib_add_one` (stmt-invalid)
  - needs manual satisfiability check: `fib_eq_empty` (unresolved)
  - needs manual satisfiability check: `fib_eq_pair` (unresolved)
  - needs manual satisfiability check: `ψ_fib` (stmt-invalid)
  - needs manual satisfiability check: `nbr_sum` (stmt-invalid)
  - needs manual satisfiability check: `eig_Z` (stmt-invalid)
  - needs manual satisfiability check: `Zt_eq_zero` (unresolved)
  - needs manual satisfiability check: `Mker_eq_zero` (unresolved)
  - needs manual satisfiability check: `sum_kern` (unresolved)
  - needs manual satisfiability check: `FT_tr_sum` (unresolved)
  - needs manual satisfiability check: `mul_comm_T` (unresolved)
  - needs manual satisfiability check: `inner_sum` (unresolved)
  - needs manual satisfiability check: `act_mul` (unresolved)
  - needs manual satisfiability check: `act_zero` (unresolved)
  - needs manual satisfiability check: `c0_ne_zero` (stmt-invalid)
  - needs manual satisfiability check: `e_mul` (stmt-invalid)
  - needs manual satisfiability check: `det_e` (stmt-invalid)
  - needs manual satisfiability check: `e_one` (stmt-invalid)
  - needs manual satisfiability check: `det_e_ne_zero` (stmt-invalid)
  - needs manual satisfiability check: `mem_T` (stmt-invalid)
  - needs manual satisfiability check: `one_mem_T` (stmt-invalid)
  - needs manual satisfiability check: `mul_mem_T` (stmt-invalid)
  - needs manual satisfiability check: `inv_mem_T` (stmt-invalid)
  - needs manual satisfiability check: `act_e_sub` (stmt-invalid)
  - needs manual satisfiability check: `act_inj` (stmt-invalid)
  - needs manual satisfiability check: `ψ_κ` (stmt-invalid)
  - needs manual satisfiability check: `κ_ne_zero` (stmt-invalid)
  - needs manual satisfiability check: `tr_eq_e` (stmt-invalid)
  - needs manual satisfiability check: `det_tr` (stmt-invalid)
  - needs manual satisfiability check: `tr_mem_T` (stmt-invalid)
  - needs manual satisfiability check: `tr_c` (stmt-invalid)
  - needs manual satisfiability check: `tr_ne_one` (stmt-invalid)
  - needs manual satisfiability check: `tr_injective` (stmt-invalid)
  - needs manual satisfiability check: `eq_tr_of_mem` (stmt-invalid)
  - needs manual satisfiability check: `T_eq` (stmt-invalid)
  - needs manual satisfiability check: `card_T` (stmt-invalid)
  - no mutants generated (manual look): AS_add, act_bijective, add_mem_AS_of_not, isE_of_weak, mul_mem_T, mul_self_add_mem_AS, one_mem_T, step_D, tr_injective, tr_mem_T

## Layers 6,9 — hypothesis ablation and bridge inventory
# gap checks (ablation + bridge inventory)

## hypothesis ablation
jobs 178 | UNUSED 0 | NEEDED 178 | SKIP 0 | timeout 0 | bad-control decls 0


see inventory.md for the definition table
## Layer 7 — unused-variable linter
linter (library): 0 warnings in 14 files
linter (scratch): 0 warnings in 0 files

## Verdict
| check | result |
|---|---|
| gate (layer 1) | PASS (89 declarations, standard axioms only) |
| tamper (layer 2) | 8/8 planted defects rejected, ALL TAMPERING TESTS REJECTED |
| baseline build | 14 of 14 files ok |
| conclusion mutations (layer 4) | **383/385 rejected** (383 by error, 0 by timeout/heartbeat); 2 SURVIVED, 0 unattributed |
| contradiction probe (layer 5) | 0 contradictory, 98 probed ok — no-hyp 87 |
| satisfiability (layer 8) | 113/185 certified [13 with hypotheses, 95 hypothesis-free binders, 5 closed], 22 unresolved, 50 stmt-invalid |
| satisfiability by linked hand-written witness (layer 8b, separate) | 0 theorems linked (0 not certified by layer 8); 0 rejected claims; layer 8 + 8b: 113/185 credited, 72 unresolved |
| hypothesis ablation (layer 6) | 178 needed, **0 unused**, 0 skipped, 0 timeout; bad controls 0 |
| linter, library (layer 7) | 0 warnings in 14 files |
| linter, scratch (layer 7) | 0 warnings in 0 files |
| bridge inventory (layer 9) | 38 notions, 18 has-bridge, 20 NO-BRIDGE (see inventory.md) |

mutation survivors (classify by hand): `no_pm_one_eigenvector` [False->True@5] ; `no_relhemi_eigenvector_q` [False->True@5] own proof compiled; downstream errors at lines [134]

satisfiability not certified (recorded as unresolved, not success): `bridge_kern_apply` (unresolved), `eigen_of_balanced` (unresolved), `no_relative_hemisystem` (unresolved), `no_relhemi_eigenvector` (unresolved), `no_pm_one_eigenvector` (unresolved), `eqs` (stmt-invalid), `step_D` (stmt-invalid), `step_norm` (stmt-invalid), `lam_ne_zero` (unresolved), `spl_det` (unresolved), `spl_c` (unresolved), `kern_spl` (unresolved), `norm_kern` (unresolved), `inner_le` (unresolved), `even_zero` (unresolved), `mem_AS` (stmt-invalid), `zero_mem_AS` (stmt-invalid), `mul_self_add_mem_AS` (stmt-invalid), `AS_add` (stmt-invalid), `fiber_AS` (stmt-invalid), `card_AS` (stmt-invalid), `card_not_AS` (stmt-invalid), `add_mem_AS_of_not` (stmt-invalid), `ψ_zero` (stmt-invalid), `ψ_add` (stmt-invalid), `ψ_mul_ψ` (stmt-invalid), `ψ_cases` (stmt-invalid), `ψ_mul_self` (stmt-invalid), `exists_ψ_neg` (stmt-invalid), `sum_ψ` (stmt-invalid)
LEANCHECK DONE Tue Dec 29 10:25:43 PM UTC 2026
