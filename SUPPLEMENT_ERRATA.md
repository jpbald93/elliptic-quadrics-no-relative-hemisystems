# SUPPLEMENT_ERRATA — notes on the author's relhemi-v4 supplement (verbatim as received)

The author's zip `relhemi-v4-supplement.zip` (sha256 `9e3056fc64475aa31e7a22989f27e5b29ccf193bba648a7a69c1b7ea9b9cb19b`,
77 files, 76 lines in `SHA256SUMS`, all 76 verified) is deposited verbatim under `supplement/`. No
program or log was edited. Notes found while reproducing it:

1. **GAP required for three v1 scripts.** `code/q2_and_q4_v1/check.g`, `exportK.g` and `q4check.g` use GAP 4
   (`NullspaceIntMat`). GAP is not installed on the reproduction machines; the checks were reproduced exactly
   with Hermite-normal-form kernels in `python-flint` (`records/repro/vn_repro.py`), giving the same ranks and
   divisibility counts (`REPRO.md` §2). The GAP programs themselves were not run.
2. **Stale bytecode shipped.** `code/general_q/__pycache__/torus_check.cpython-313.pyc` is listed in
   `SHA256SUMS`; harmless.
3. **Author's build path in two shipped logs.** `logs/q2_and_q4_v1/relhemi_2_3.log` and `relhemi_2_4.log`
   contain the author's path `/home/claude/hemi/release/relhemi-q2/code/relhemi.py` and a Python
   `SyntaxWarning: invalid escape sequence '\ '` from the docstring of `relhemi.py` (line 3 of the file as
   unpacked; line 1 of the warning message on the author's Python). The re-run prints the same warning with the
   machine's own path; the values are identical.
4. **`posctl.py` and `buildq4.py 3` have no shipped log.** The positive control `posctl.py` (q=4, N=2) and the
   N=3 build output of `buildq4.py` are shipped scripts without a dedicated log line in `logs/`; both ran in the
   reproduction (`OPTIMAL`, `S4 y = -17 y` verified; `q4mat3.g` built with |X4|=2016 and the −65 multiplicity
   378 — the latter is in `logs/q2_and_q4_v1/q4_exact_N3.log`). Not a defect; recorded so the reproduction
   table's `posctl` row has no shipped-log counterpart.
5. **`spectrum_from_points.py` argument format.** The script parses `e,N,alt` as three comma-separated fields
   (`alt` in {0,1}); the README's usage line `spectrum_from_points.py e,N,alt` is exact — a call with two
   fields raises `ValueError: not enough values to unpack`. The reproduction passes `1,2,0` etc.
6. **Paper text vs the shipped Lean tree.** Draft v4 §8 says "13 files in `RelHemi/` and two root files, about
   2600 lines". At the supplement's unpacked tree (before this edition's layer-10 module) that is 2587 lines in
   13 files + 2 root files; with the added `RelHemi/Bridge.lean` the pinned tree is 14 files in `RelHemi/` and
   2689 lines. The house paper states the pinned-tree numbers.
7. **Order of `new_checks.log` blocks.** The shipped `logs/v4_checks/new_checks.log` lists the blocks in the
   order q=2 N=2, q=2 N=3, q=4 N=2, q=2 N=4 (the author's call order); the program prints in the order of the
   arguments given. The reproduction calls `new_checks.py 1 2 1 3 1 4 2 2` and compares as a multiset of
   normalised lines (`compare_outputs.py`); values identical.
8. **Shipped `README.md` says "the symbols of Section 7 no longer clash"** (v4 changes) — editorial; no check.
9. **`solve_rel.py` timing.** The shipped logs record 0.2 s and 1.0 s; the re-run 0.1 s and 0.6 s; outcomes
   identical (INFEASIBLE / OPTIMAL, `check: {68} 120`).
10. **Theorem 1.6 = Proposition 5.2.** Draft v4 prints the key identity as Theorem 1.6 in §1 and as
    Proposition 5.2 in §5 (same statement, proved once in §5). Presentation duplication, recorded in
    `LAYER14.md`; not edited.
11. **`exactq4.py` check (b) hard-codes 65.** The shipped script uses `E + 65 * eye(n)` for every N and prints
    "|S4| + {-lam2} I": at N = 2 it tests |S4| + 65 I while the label says +17 I. The corrected check
    (`records/repro/fix_exactq4.py`) uses `-lam2`; N = 2 gives `rank of |S4| + 17 I mod 1000003: 120 of 120 ->
    nonsingular over Q: True`, N = 3 is unchanged (`2016 of 2016`). The shipped N = 2 line is therefore not a
    check of the stated matrix; the corrected run is.
12. **`sat3fast_q2.py` docstring describes q = 4.** Its opening docstring is the 5-adic q = 4 text
    ("5-divisibility … ker(S + 65 I)"), but the code computes the 3-adic q = 2 test (`p = 3`, `mat{N}.g`,
    `S + (2^N+1) I`); the output log (`q2_padic_crosscheck.log`) is the q = 2 one. `even_check.py`'s opening
    docstring writes the scaled identity as `q*sum_{t≠1} kernel = -q^N(...)`; the executable test is
    `q(|S_q|+I) = 2J - K`, which is what its output checks.
    `sat5fast.py`'s opening docstring writes $\ker(S+65I)$ (the N = 3 value) for every N; at N = 2 the matrix
    tested is $|S_4|+17I$ (the code uses `lam2 = -(4^N+1)`, so the run is correct, the docstring is not).
13. **`spectrum_from_points.py` form.** The "other coordinates" are the same interleaved form
    `Σ x_{2i} x_{2i+1} + a² + ab + δb²` with the default hyperplane `b = 0` (the two `alt` runs pick a random
    nonsingular pole); the script does not use the S_q / X model of the paper. This is stated in `REPRO.md` §4.
14. **Testing-strength notes (no correction of results).** (a) `torus_check.py` computes the rank as a rounded
    floating-point trace quotient after verifying the scaled idempotency (the rank agrees with
    $(q^N-1)(q^N-q)/(2(q+1))$ in all five cases); the kernel comparison and idempotency booleans are printed rather
    than asserted. (b) `even_check.py` rounds numerical eigenvalues and prints spectrum and prediction; its
    docstring (noted in §12) has a scaled identity differing from the executable test. Its printed prediction also lists the absent positive eigenvalue when q = 2
    (the executable test $q(|S_q|+I) = 2J - K$ is unaffected). (c) `splitcheck.py` draws
    random vectors without a fixed seed; the reproduced lines record the outcomes (True) on 200 random vectors, not
    the same vectors. (d) `spectrum_from_points.py` uses the same interleaved quadratic form and default
    hyperplane $b=0$ as the model (the two `alt=1` runs use a random nonsingular pole). None of these affects the
    reported mathematical values, which agree with the independent programme.

15. **Author supplement README AI note vs the paper's canonical paragraph.** The supplement `README.md` says
    "The proofs, computations, Lean formalisation and drafts were produced with the assistance of Claude
    (Anthropic)." The house paper carries the canonical AFM AI statement (no product or vendor names); the
    author's README is deposited verbatim and recorded here, not edited.

16. **Supplement README "every identity used".** The README sentence "every identity used was also checked by
    exact computation for [the five pairs]" is stronger than the actual ranges: `torus_check.py` covers the
    nonsplit identity for five pairs and the rank for five, `even_check.py` the split identity for four pairs,
    `new_checks.py` four eigenlattices, and the binary splitting identities are sampled on 200 random lattice
    vectors for N = 3, 4. The per-check ranges are stated in paper §9 and §1; the README is deposited verbatim.
