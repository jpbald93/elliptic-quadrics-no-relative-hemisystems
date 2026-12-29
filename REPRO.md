# REPRO — reproduction and independent verification record (PaperRelHemi)

Inputs (all on the task's source message, 29 December 2026):
- `relhemi-Q4n-1-q-paper-draft-v4.pdf` sha256 `363e3e59866b29261170f749d6037b7afa1edf841db609bd53dcd00851248eea` (359 547 B);
- `relhemi-Q4n-1-q-paper-draft-v4.tex` sha256 `bafc3fb3b3095610436a59df5ffd0d8f4dff90908e81925798dd38e3e43d22eb` (51 276 B);
- `relhemi-v4-supplement.zip` sha256 `9e3056fc64475aa31e7a22989f27e5b29ccf193bba648a7a69c1b7ea9b9cb19b` (466 716 B, 77 files, 76 lines in `SHA256SUMS`; the 77th file is `SHA256SUMS` itself).

Fresh unpack: `input/supplement_unpack/relhemi-v4/` (local machine) and a fresh unzip on each of two further machines
(machine A and machine B; the paper does not name them). The unpack's own `paper.tex`/`paper.pdf` are identical to the
author's draft files (same sha256).

## 1. Checksums

`sha256sum -c SHA256SUMS`: **76/76 OK** on the local machine, on machine A and on machine B
(`records/repro/mA_out/sha256sums.log`, `mB_out/sha256sums.log`, `mC_out/sha256sums.log`;
the log directories `mA_out`, `mB_out`, `mC_out` hold the local machine, machine A and
machine B respectively).

## 2. Full reproduction from the fresh unpack

`records/repro/run_suite.sh <unpack-root> <outdir> <python>` re-runs every computation claimed in §9 of the paper from a
fresh unpack: all `general_q` checks for every claimed pair, all `v4_checks`, and all `q2_and_q4_v1` scripts.
Commands are run from the `code/` subdirectory named in the supplement README; the shipped logs are compared line by
line.

| stage | command | shipped log | out log |
|---|---|---|---|
| torus identity, spectrum, Fourier invariance | `general_q/torus_check.py e N`, (e,N) = (1,2),(1,3),(2,2),(2,3),(3,2) | `logs/general_q/log_torus_*.txt` | `torus_*.log` |
| even part | `general_q/even_check.py e N`, (e,N) = (1,3),(2,2),(2,3),(3,2) | `logs/general_q/log_even_*.txt` | `even_*.log` |
| generator counts Q⁻(7,2) | `general_q/gen_counts_q2.py` | `logs/general_q/log_gen_counts_q2N3.txt` | `gen_counts_q2.log` |
| spectrum from projective points | `v4_checks/spectrum_from_points.py e,N,alt` for (1,2,0),(1,3,0),(1,3,1),(2,2,0),(2,2,1),(1,4,0),(1,5,0),(3,2,0) | `logs/v4_checks/spectrum_from_points.log` | `spectrum_*.log` |
| eigenlattice / rank-2 model / intersections | `v4_checks/new_checks.py 1 2 1 3 1 4 2 2`; `new_checks.py inter` | `logs/v4_checks/new_checks.log`, `intersections_q2N4.log` | `new_checks*.log` |
| v1: a relative hemisystem of Q⁻(5,4), CP-SAT search | `q2_and_q4_v1/relhemi.py 2 3`; `relhemi.py 2 4`; `solve_rel.py 2 3 60`; `solve_rel.py 2 4 60` | `logs/q2_and_q4_v1/relhemi_2_*.log`, `solve_rel_2_*.log` | same names |
| v1: even-N construction | `q2_and_q4_v1/even_construction.py 2 / 4 / 6` | `even_construction.log` | `even_construction_*.log` |
| v1: definition-level checks | `q2_and_q4_v1/direct_check.py 2`; `direct_check.py 4` (364 s local) | `direct_check_N*.log` | `direct_check_*.log` |
| v1: q = 4 matrix and exact checks | `buildq4.py 2`; `buildq4.py 3`; `exactq4.py 2`; `exactq4.py 3`; `sat5fast.py 2`; `sat5fast.py 3`; `defcheck_q4.py`; `posctl.py` | `q4_build_N2.log`, `q4_exact_N*.log`, `q4_sat5_N*.log`, `q4_defcheck_N2.log`, `posctl` in `relhemi.py` log | `buildq4_*.log`, `exactq4_*.log`, `sat5fast_*.log`, `defcheck_q4.log`, `posctl.log` |
| v1: q = 2 $p$-adic cross-check | `mkmat.py 2..5`; `sat3fast_q2.py 3 / 4 / 5` | `mkmat.log`, `q2_padic_crosscheck.log` | `mkmat_*.log`, `sat3fast_q2_*.log` |
| v1 GAP integer kernels (replacement, see below) | `vn_repro.py` (Hermite-normal-form kernels in `python-flint`) | `gap_mod3_lattice.log`, `q4_N2_gap.log` | `vn_repro.log` |
| v1 splitting-identity controls | `splitcheck.py` (uses the kernels of `vn_repro.py`) | `splitcheck.log` | `splitcheck.log` |

**GAP.** The two v1 GAP programs (`check.g`, `exportK.g`, `q4check.g`) need GAP 4, which is not installed on the
reproduction machines. The same checks were reproduced exactly with `python-flint` Hermite-normal-form kernels
(`records/repro/vn_repro.py`): a saturated integer kernel `K` of `M = A^T` is obtained from the transform `U` with
`H = U M` (rows of `U` where `H` vanishes); the outputs are `M = 2,3,4,5`: rank of integer kernel = 1, 7, 35, 155, Gram
entries not divisible by 3: 0, norms mod 3 of basis [0]; `q=4 N=2`: rank 18, Gram entries not divisible by 5: 0,
by 3: 241, norms mod 5: [0] — identical to the shipped GAP log values. `vn_repro.py` also writes `K3.txt`, `K4.txt`
so that `splitcheck.py` reproduces its two `True` lines (splitting identities and norm ≡ 0 mod 3 on 200 random
lattice vectors for M = 3, 4). The `vn_repro` stage, which includes the M = 5 HNF, is timed in the suite: 23 s in `mA_out`, 6 s in `mB_out`, 6 s in `mC_out` (`timings.txt`); in the suite runs `vn_repro.py` prints its lines before the splitcheck stage.

**Correction to `exactq4.py` (check (b)).** The shipped `exactq4.py` hard-codes `E + 65 * eye(n)` in check (b), so its
N = 2 run (`exactq4.py 2`) tests |S4| + 65 I while printing "|S4| + 17 I". The stated check for N = 2 is |S4| + 17 I. The
corrected check is `records/repro/fix_exactq4.py N` (same arithmetic, `-lam2` in place of 65): N = 2 gives
`T^2 == 20 T exactly: True` and `rank of |S4| + 17 I mod 1000003: 120 of 120 -> nonsingular over Q: True`;
N = 3 gives the same result as the shipped run (`T^2 == 80 T`, `rank 2016 of 2016`). `SUPPLEMENT_ERRATA.md` §11.

**Limits.** `solve_rel.py 2 3 60` and `solve_rel.py 2 4 60` are CP-SAT runs with a 60 s limit: they returned
INFEASIBLE (0.1 s local; 0.0 s machines) and OPTIMAL / `check: {68} 120` (0.6 s local; 0.2 s machines), same outcomes as
the shipped logs (shipped 0.2 s and 1.0 s). `direct_check.py 4` takes 364 s locally, 110 s (A), 97 s (B). The
`relhemi.py` runs print the same `SyntaxWarning` for the invalid escape sequence in the author's docstring (one
line, the path is the machine's own); the values are identical.

**Software versions.** Local: Python 3.12.3, numpy 2.4.3, python-flint 0.9.0, ortools 9.15.6755 (flint and ortools in
a virtual environment). Machine A: Python 3.14.4, numpy 2.5.5, python-flint 0.9.0, ortools 9.15.6755. Machine B:
Python 3.12.15, numpy 2.5.5, python-flint 0.9.0, ortools 9.15.6755.

**Suite totals (seconds, wall)**, from the three `records/repro/*/timings.txt` files (mA_out = local machine, mB_out = machine A, mC_out = machine B), which record every one of the 46 stages: `mA_out` sum 910 s (slowest `direct_check_4` 364, `exactq4_3` 317, `sat5fast_3` 45); `mB_out` sum 215 s (slowest `direct_check_4` 110, `exactq4_3` 48); `mC_out` sum 180 s (slowest `direct_check_4` 97, `exactq4_3` 32). Each sum includes that directory's `vn_repro` stage (23, 6, 6 s).

## 3. Comparison of outputs

`records/repro/compare_outputs.py` normalises whitespace and timing fields and compares the three machines' outputs
with each other and with the shipped logs; its summary (`compare_outputs.txt`) reports 47 logs compared against
the local machine's outputs (`mA_out`). Result: **every comparable log is identical on the three machines** except
for (i) the path in Python's SyntaxWarning lines of `relhemi_2_3.log`/`relhemi_2_4.log`, and (ii) wall-time fields
in `solve_rel_2_3.log`/`solve_rel_2_4.log` (0.1 s vs 0.0 s; 0.6 s vs 0.2 s); and **every shipped non-GAP log line is
present** in the local machine's outputs (`mA_out`) (literally, or as a multiset after normalising whitespace/wrapping; the two GAP
logs are matched by semantic values): all torus/even/gen_counts lines, the `spectrum_from_points` match lines for the eight runs,
the `new_checks` lines (four (q,N) cases + intersections), `even_construction`, `direct_check` (N = 2, 4),
`buildq4`, `exactq4` (N = 2, 3), `sat5fast` (N = 2, 3), `defcheck_q4`, `posctl` (OPTIMAL, verified), `mkmat`,
`sat3fast_q2` (N = 3, 4, 5), `splitcheck`, and the semantic values of the two GAP-replacement logs. The shipped logs'
`relhemi_2_*` line contains the author's own build path in the SyntaxWarning; the re-run prints the same warning
with the machine's own path.

## 4. Separately written programme and exact certification

`records/repro/independent/indep_relhemi.py` is a separately written programme with its own
finite-field tables (`IRRED` uses its own irreducible polynomials, with $x^3+x^2+1$ for $\mathbb{F}_8$
where the author uses $x^3+x+1$) and its own projective-point model of $\mathcal{Q}^-(2N+1,q)$,
but it uses the same interleaved form and coordinates, the same `numpy.linalg.eigvalsh`
clustering and the same `python-flint` HNF-transform construction as the shipped code (and shares
idioms with the author's programs), so it is not independent beyond its field tables. Part A
builds $\mathcal{Q}^-(2N+1,q)$ from its projective points in $\mathrm{PG}(2N+1,q)$ with
$Q(w,a,b)=\sum_i x_i y_i+a^2+ab+\delta b^2$, takes $\mathcal{O}=\{b\neq0\}$ on the quadric, and
computes the collinearity spectrum by `numpy.linalg.eigvalsh`, comparing with Theorem 1.7 (all
four eigenvalues with multiplicities and the degree, checked also by the first three trace
powers when $|\mathcal{O}|\le 1200$). Result for $(q,N)=(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)$:
all MATCH (residual-checked integer clustering of the four eigenvalues with multiplicities,
symmetry and cardinality checks, comparison of degree with the formula, and, for $|\mathcal{O}|\le1200$,
exact integer trace checks $\mathrm{tr}(A^k)$, $k=1,2,3$; for the two $n=4032$ cases no trace
check is done by this programme — the log says none (n>1200); residual of eigenvalues observed
< 2.5·10⁻¹²; the script asserts residual < 10⁻³; cardinality $|O|=q^N(q^N-1)$, symmetry and
degree checked) (`records/repro/independent/indep_relhemi.log`):
$\{5^1,1^5,(-1)^5,(-5)^1\}$, $\{27^1,3^{21},(-1)^{27},(-9)^7\}$,
$\{119^1,7^{85},(-1)^{119},(-17)^{35}\}$, $\{495^1,15^{341},(-1)^{495},(-33)^{155}\}$,
$\{51^1,3^{187},(-9)^{34},(-17)^{18}\}$, $\{455^1,7^{3575},(-49)^{260},(-65)^{196}\}$,
$\{975^1,15^{3003},(-33)^{650},(-65)^{378}\}$ (last: $(4,3)$).
Part B builds $X$ and $S_q$ from the definition of Section 2 and the saturated integer kernel of
$S_q+(q^N+1)I$ by Hermite normal form; it confirms rank $1,7,35,18$ for
$(q,N)=(2,2),(2,3),(2,4),(4,2)$ (formula $(q^N-1)(q^N-q)/(2(q+1))$), Gram and norms divisible by
$q+1$, and the control that for $q=2$, $N=2$ the kernel contains a $\pm1$-vector (squared norm
$6\equiv0\pmod3$). It runs in 22 s.

`records/repro/independent/exact_spectrum_4032.py` certifies the two 4032-vertex cases $(8,2)$
and $(4,3)$ in exact integer arithmetic (integer-preserving float64 BLAS; all intermediate
integers below $2^{53}$, checked entrywise against 0 in int64): (i) the characteristic-polynomial
identity $(A-kI)(A-\lambda_1I)(A-\lambda_2I)(A-\lambda_3I)=0$, where $k,\lambda_1,\lambda_2,\lambda_3$
are the four eigenvalues of Theorem 1.7; (ii) $\mathrm{tr}\,A^j$ for $j=1,2,3$ exact; (iii) the
four multiplicities recovered from $(n,\mathrm{tr}\,A,\mathrm{tr}\,A^2,\mathrm{tr}\,A^3)$ by solving
the Vandermonde system in rational arithmetic, equal to the Theorem 1.7 formulas. Output
(`exact_4032.log`, 27 s): `EXACT q=8 N=2 n=4032 k=455 eigs=[455,-65,-49,7] ... MATCH=True` and
`EXACT q=4 N=3 n=4032 k=975 eigs=[975,-65,-33,15] ... MATCH=True`, `EXACT_4032_ALL_OK`.

## 5. Verdict

The stated computations of the paper are reproduced from a fresh unpack on three machines (the GAP
check through an equivalent exact Hermite-normal-form kernel), judged against the shipped logs, and a separately
written programme for the two headline computational claims (the spectrum of Theorem 1.7 and the divisibility of
Theorem 1.4/Corollary 6.1) agrees in every claimed case, and the two 4032-vertex spectra are
certified exactly. No separate re-implementation of the q2_and_q4_v1 CP-SAT
searches was attempted (the searches are confirmations, not steps of a proof; their outcomes were reproduced by
the shipped solver).
