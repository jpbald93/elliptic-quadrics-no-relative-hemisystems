# NUMBERS — numbers in the paper and where they come from

All computations are in `supplement/relhemi-v4/` (the fresh unpack of the author's zip) and
`records/repro/`. Commands are run from the unpack's `code/` subdirectory named in the README.

## Inputs

- `relhemi-v4-supplement.zip` sha256 `9e3056fc64475aa31e7a22989f27e5b29ccf193bba648a7a69c1b7ea9b9cb19b`,
  466 716 B, 77 files, 76 lines in `SHA256SUMS`; `sha256sum -c SHA256SUMS`: 76/76 OK on three machines.
- `relhemi-Q4n-1-q-paper-draft-v4.pdf` sha256 `363e3e59866b29261170f749d6037b7afa1edf841db609bd53dcd00851248eea`;
  `relhemi-Q4n-1-q-paper-draft-v4.tex` sha256 `bafc3fb3b3095610436a59df5ffd0d8f4dff90908e81925798dd38e3e43d22eb`
  (= `paper.tex`/`paper.pdf` in the zip, identical).

## Lean core (§8)

- `lean/`: 14 files in `RelHemi/` (6 Part I: `Basic, Split, Count, Seidel, Quadric, Incidence`; 7 Part II:
  `Q/Field, Q/Mixed, Q/Torus, Q/Main, Q/Geometry, Q/Even, Q/Final`; plus `Bridge.lean`), `RelHemi.lean`,
  `Check.lean`; 2689 lines total; commit `49bc185b28e961eade1435813016d40bda7e8228`.
- `Check.lean`: 47 `#print axioms` checks, all `[propext, Classical.choice, Quot.sound]` (`records/lean_check.txt`).
- gate: `PASS (89 declarations, standard axioms only)` = 47 Check declarations + 42 bridge declarations;
  sweep 423 constants, 0 nonstandard (`records/lean_gate/gate_last.log`); the 47 Check declarations
  and 42 bridge declarations are reported separately (34 of the 42 are `rfl`/`Iff.rfl` unfoldings).
- tamper: 8/8 planted defects rejected (`records/lean_gate/tamper_last.log`).
- battery (`records/lean_battery/relhemi_lean_report.md`): 191 theorems; 385 mutants, 383 killed, 2 survivors
  (both the trivial mutant False->True of `no_pm_one_eigenvector`, `no_relhemi_eigenvector_q`); contradiction
  probe 0 contradictory, 98 ok, 87 hypothesis-free, 0 invalid; satisfiability 113 of 185 certified (13 with
  hypotheses, 95 hypothesis-free binders, 5 closed), 22 unresolved, 50 stmt-invalid; hypothesis ablation 178
  needed, 0 unused, 0 skipped; linter 0 warnings in 14 files; layer 9 inventory 38 notions, 18 has-bridge,
  20 no-bridge (heuristic; Bridge.lean has 42 declarations); baseline build 14/14 files.

## Theorem 1.7 — spectra (all computed, `records/repro/mA_out/spectrum_*.log` and `independent/indep_relhemi.log`)

| (q,N) | \|O\| | valency k | spectrum `eigenvalue: multiplicity` |
|---|---|---|---|
| (2,2) | 12 | 5 | `-5:1, 1:5, -1:5, 5:1` |
| (2,3) | 56 | 27 | `27:1, 3:21, -1:27, -9:7` |
| (2,4) | 240 | 119 | `119:1, 7:85, -1:119, -17:35` |
| (2,5) | 992 | 495 | `495:1, 15:341, -1:495, -33:155` |
| (4,2) | 240 | 51 | `51:1, 3:187, -9:34, -17:18` |
| (8,2) | 4032 | 455 | `455:1, 7:3575, -49:260, -65:196` |
| (4,3) | 4032 | 975 | `975:1, 15:3003, -33:650, -65:378` (separately written programme, certified exactly by `exact_spectrum_4032.py`) |

- Q⁻(7,4)∖Q(6,4) collinearity graph: `{975:1, 15:3003, -33:650, -65:378}` (`logs/general_q` and `exactq4`,
  `buildq4_3.log` multiplicity of −65 = 378; `q4_exact_N3.log`).
- The multiplicities in the Theorem 1.7 table sum to $|O|=q^N(q^N-1)$ in the seven cases above
  (independent check in `independent/indep_relhemi.log`).
- Exact certification of the two 4032-vertex cases (`records/repro/independent/exact_4032.log`, 27 s):
  $(8,2)$: $(A-kI)(A-\lambda_1I)(A-\lambda_2I)(A-\lambda_3I)=0$ entrywise True,
  tr(A^1..3) = [0, 1 834 560, 11 007 360], multiplicities [1,196,260,3575] = formula;
  $(4,3)$: identity True, tr(A^1..3) = [0, 3 931 200, 809 827 200], multiplicities
  [1,378,650,3003] = formula; `EXACT_4032_ALL_OK`.
- torus_check ranks $\mathrm{rank}(q^{N-1}I-M)$: 1, 7, 18, 378, 196 for (2,2),(2,3),(4,2),(4,3),(8,2), matching
  $(q^N-1)(q^N-q)/(2(q+1))$.

## Theorem 1.4 / Corollary 6.1 — eigenlattices (`new_checks.log`, `indep_relhemi.log`, `vn_repro.log`)

| (q,N) | \|X\| | rank L | Gram mod q+1 | elementary divisors of Gram |
|---|---|---|---|---|
| (2,2) | 6 | 1 | 0 | `6:1` |
| (2,3) | 28 | 7 | 0 | `6:6, 12:1` |
| (2,4) | 120 | 35 | 0 | `6:26, 12:8, 24:1` |
| (4,2) | 120 | 18 | 0 | `10:8, 20:10` |

- minimum squared norm of a basis vector (diagonal of the Gram matrix): 6, 12, 24, 40; all basis vectors: F(Dy) vanishes on 10, 22, 46, 76 matrices of rank ≤ 1 and
  is T-invariant and n(1)-anti-invariant.
- $q=2$ integer kernels via HNF (the GAP check's replacement): ranks 1, 7, 35, 155 for $N=2,3,4,5$, Gram
  entries not divisible by 3: 0; $q=4$: rank 18, Gram entries not divisible by 5: 0, by 3: 241, norms mod 5 [0].
- $q=2$, $N=4$: 12 relative hemisystems from Proposition 7.4, pairwise intersections 48, 60, 72 (all divisible by 3).
- generators of Q⁻(7,2): 765 enumerated (`gen_counts_q2.log`: `generators: 765`, |O|=56, g0=45,
  g1=5, h2); the 630/135 split is derived, not printed by the script: 630 = 56·45/4 exterior
  generators and 135 generators of Q(6,2) lie in Π; every generator not in Π meets O in 4 points.

## v1 checks reproduced

- `even_construction`: N=2,4,6 residual max 0, bent twisted-self-dual True.
- `direct_check`: N=2 (27 points, 45 generators, 30 generators with 2 outside points, 1 in R); N=4 (495 points,
  19 635 generators dim 2, 75 735 dim 3, 25 245 dim 4; 22 950 generators with 8 outside points and 4 in R).
- `buildq4`/`exactq4`: N=2 |X4|=120, multiplicity of −17 = 18, T² = 20T, rank 120 of 120; N=3 |X4|=2016,
  multiplicity −65 = 378, T² = 80T, rank 2016 of 2016.
- `sat5fast`: q=4 N=2 dim ker 102, dim L 18; N=3 dim ker 1638, dim L 378, Gram mod 5 zero.
- `sat3fast_q2`: N=3 dim ker 21, dim L 7; N=4 dim ker 85, dim L 35; N=5 dim ker 341, dim L 155, Gram mod 3 zero.
- `defcheck_q4`: Q⁻(5,4) 325 points, 1105 generators, (4,2): 1020 occurrences, expected only.
- `posctl`: q=4 N=2 OPTIMAL, S4 y = −17 y verified.
- `relhemi.py`: (2,3) |Q⁻|=119, |Q|=63, |O|=56, deg 27, spectrum as above, mult(−9)=7; (2,4) |Q⁻|=495,
  |Q|=255, |O|=240, deg 119, mult(−17)=35.
- `solve_rel`: (2,3) INFEASIBLE; (2,4) OPTIMAL, check {68} 120.
- `splitcheck`: M=3,4 True on 200 random vectors.

## Reproduction machines / timings (REPRO.md §2)

Local: Python 3.12.3, numpy 2.4.3, python-flint 0.9.0, ortools 9.15.6755; 46 commands, ≈910 s wall, slowest
`direct_check_4` 364 s, `exactq4_3` 317 s. Machine A: Python 3.14.4, numpy 2.5.5, flint 0.9.0, ortools 9.15.6755;
46 commands, ≈215 s (`direct_check_4` 110, `exactq4_3` 48). Machine B: Python 3.12.15, numpy 2.5.5, flint 0.9.0,
ortools 9.15.6755; 46 commands, ≈180 s (`direct_check_4` 97, `exactq4_3` 32). The log directories are
`mA_out` = local machine (910 s), `mB_out` = machine A (215 s), `mC_out` = machine B (180 s).
Separately written programme: 22 s (`INDEP_ALL_OK`); exact certification of the two 4032-vertex
cases: 27 s (`EXACT_4032_ALL_OK`).
