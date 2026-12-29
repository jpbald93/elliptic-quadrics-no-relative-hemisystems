#!/usr/bin/env python3
"""Build the frozen full-remit review prompt for PaperRelHemi (revision rN)."""
from pathlib import Path
import hashlib, sys, glob

ROOT = Path('/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperRelHemi')
paper = (ROOT / 'PAPER.md').read_text()
sheet = (ROOT / 'STATEMENT_SHEET.md').read_text()
gate = (ROOT / 'GATE.md').read_text()
sco = (ROOT / 'SCOUT.md').read_text()
repro = (ROOT / 'REPRO.md').read_text()
nums = (ROOT / 'NUMBERS.md').read_text()
l13 = (ROOT / 'LAYER13_BLIND.md').read_text()
l14 = (ROOT / 'LAYER14.md').read_text()
l15 = (ROOT / 'LAYER15_CLAIMS.md').read_text()
triage = (ROOT / 'REVIEW_TRIAGE.md').read_text() if (ROOT / 'REVIEW_TRIAGE.md').exists() else '(no rounds recorded yet)'
leanstmts = (ROOT / 'records/lean_statements_full.txt').read_text() if (ROOT / 'records/lean_statements_full.txt').exists() else ''
leancheck = (ROOT / 'lean/Check.lean').read_text() if (ROOT / 'lean/Check.lean').exists() else ''
leanbridge = (ROOT / 'lean/RelHemi/Bridge.lean').read_text() if (ROOT / 'lean/RelHemi/Bridge.lean').exists() else ''
leanbatt = ''
for p in sorted((ROOT / 'records/lean_battery').glob('*.md')):
    leanbatt += '\n\n--- records/lean_battery/' + p.name + ' ---\n' + p.read_text()
leangate = ''
for p in sorted((ROOT / 'records/lean_gate').glob('*.log')):
    leangate += '\n\n--- records/lean_gate/' + p.name + ' ---\n' + p.read_text()[-5000:]
sup = ROOT / 'input/supplement_unpack/relhemi-v4'
code = ''
for f in ('README.md', 'code/general_q/torus_check.py', 'code/general_q/even_check.py',
          'code/general_q/gen_counts_q2.py', 'code/v4_checks/spectrum_from_points.py',
          'code/v4_checks/new_checks.py', 'code/q2_and_q4_v1/buildq4.py', 'code/q2_and_q4_v1/exactq4.py',
          'code/q2_and_q4_v1/sat5fast.py', 'code/q2_and_q4_v1/sat3fast_q2.py',
          'code/q2_and_q4_v1/defcheck_q4.py', 'code/q2_and_q4_v1/posctl.py',
          'code/q2_and_q4_v1/direct_check.py', 'code/q2_and_q4_v1/even_construction.py',
          'code/q2_and_q4_v1/relhemi.py', 'code/q2_and_q4_v1/solve_rel.py', 'code/q2_and_q4_v1/splitcheck.py'):
    code += '\n\n--- supplement/' + f + ' ---\n' + (sup / f).read_text()
logs = ''
for f in ('logs/v4_checks/spectrum_from_points.log', 'logs/v4_checks/new_checks.log',
          'logs/v4_checks/intersections_q2N4.log', 'logs/general_q/log_torus_q4N3.txt',
          'logs/general_q/log_even_q4N3.txt', 'logs/general_q/log_gen_counts_q2N3.txt',
          'logs/q2_and_q4_v1/direct_check_N4.log', 'logs/q2_and_q4_v1/q4_defcheck_N2.log',
          'logs/q2_and_q4_v1/q4_exact_N3.log', 'logs/q2_and_q4_v1/gap_mod3_lattice.log',
          'logs/q2_and_q4_v1/q4_N2_gap.log'):
    logs += '\n\n--- supplement/' + f + ' ---\n' + (sup / f).read_text()
indep = ''
for f in ('records/repro/independent/indep_relhemi.py', 'records/repro/independent/indep_relhemi.log',
          'records/repro/vn_repro.py', 'records/repro/compare_outputs.txt'):
    p = ROOT / f
    if p.exists(): indep += '\n\n--- ' + f + ' ---\n' + p.read_text()

intro = (
    "You are reviewing a mathematics paper for a strict, careful referee report. Read everything below and then write the report only (no preamble).\n\n"
    "This is a full review of the current revision of the paper: the whole text below is the revision under review. The paper is a mathematics paper with detailed prose proofs, supplementary computer programs, and a Lean 4 development (Sections 8 and 11.3: the author's Lean core for every even q, plus the layer-10 bridge module and the battery harness; the supplementary computer programs are a confirmation, not a proof). Judge the text as a referee for a good journal: correctness, rigour, adequacy of the verification record and honesty of the claims.\n\n"
    "THE PAPER (Markdown, house format):\n\n")

what = ("\n\nEXTRA RECORDS:\n\n--- STATEMENT_SHEET.md ---\n" + sheet +
        "\n\n--- GATE.md (signed prior-art gate) ---\n" + gate +
        "\n\n--- SCOUT.md (search log) ---\n" + sco +
        "\n\n--- REPRO.md ---\n" + repro +
        "\n\n--- NUMBERS.md ---\n" + nums +
        "\n\n--- LAYER13_BLIND.md ---\n" + l13 +
        "\n\n--- LAYER14.md ---\n" + l14 +
        "\n\n--- LAYER15_CLAIMS.md ---\n" + l15 +
        "\n\n--- REVIEW_TRIAGE.md (all rounds so far) ---\n" + triage +
        "\n\n--- INDEPENDENT SOURCES AND CONTROL LOGS ---\n" + indep +
        "\n\n--- lean/Check.lean (kernel axioms of the 47 main declarations) ---\n" + leancheck +
        "\n\n--- records/lean_statements_full.txt (#check @ of the 47 + 42 bridge declarations) ---\n" + leanstmts +
        "\n\n--- lean/RelHemi/Bridge.lean (layer 10) ---\n" + leanbridge +
        "\n\n--- records/lean_gate (gate and tamper logs) ---\n" + leangate +
        leanbatt +
        "\n\n--- THE AUTHOR'S SUPPLEMENT (README, selected code and logs) ---\n" + code + logs + """

YOUR REMIT — check all of it, and report findings:

(A) Mathematics. Is every numbered statement TRUE as stated, with its hypotheses? Check the proofs line by line:
Theorem 1.2 and its proof through Theorem 1.4 / Proposition 2.1 / Proposition 5.2 / Remark 6.2; the counting in
Lemma 2.3 (|X|, row sums k); the fibre identity of Proposition 2.2; Lemma 3.1 (Weil model: R_g, F, the c^{-1}
substitution in (3), ad+bc=1); Lemma 4.1 (T closed, T = T_0, t_r shape, determinant, n(1) inversion, free action)
and Lemma 4.2 (T_s); Lemma 5.1 (character sums, c+c_0 trace 0, the factor 2/q and the "each twice" claim);
Proposition 5.2 (the D(S_q+I)D identity: the cancellation of ψ(r²δ), the signs, q^{N-1}); Proposition 5.3 (the
even identity: the 2/q J term, the two summands over Tr c = 0); Corollary 6.1; Theorem 1.7 (the statement, the
multiplicities m_1,m_2,m_3, trace computations tr P and tr P_s, the q = 2 sentence, the two summands of the second
multiplicity); Proposition 6.3 (Δ action, rank ≤ 1 vanishing, freeness, dimension); Proposition 7.1 (the Parseval
step, the "cF f = 0 off X_N" line); Lemma 7.2 (all four equations, the supports, the norm identity); Theorem 7.3
(induction base E_0 = 0); Proposition 7.4 (the F_4 construction, F_N Φ = 2^N (−1)^{Q_N} Φ, θ^{-1}=θ+1);
Corollary 7.5 (switching class, valency, srg parameters (496,231,102,112) and (496,264,144,136), the open
question sentence). Look for edge cases: N = 1 (Theorem 1.2 says n ≥ 1; does the proof work for N = 1? is Q⁻(3,q)
covered?), q = 2 in Theorem 1.7 (q−1 denominator in the formula — the "second summand vanishes" sentence), N = 2
(existence via PW for q = 2? the proof cites Proposition 7.4), q = 4, characteristic 2 only, δ with Tr δ = 1.

(B) Prose versus code. Compare the paper's description of the computations (Section 9) and of the Lean
development (Section 8, Section 11.3) with the shipped programs and logs and the Lean statements: do the
programs implement the stated checks (torus_check: group order q+1, inversion, kernel identity, rank, mixed-model
invariance; even_check: Proposition 5.3, idempotency, spectrum; spectrum_from_points: the six pairs and alt runs;
new_checks: rank, Gram divisibility, elementary divisors, rank-≤1/T-invariance/anti-invariance; the v1 scripts:
direct_check definition-level check, buildq4/exactq4, sat5fast/sat3fast, defcheck_q4, posctl, solve_rel, splitcheck)?
Does the paper claim any property the code does not have, or omit something the code does? Check the paper's
numbers against the shipped logs and NUMBERS.md.

(C) Verification record. Are the claims of Sections 11.1–11.5 supported by REPRO.md, NUMBERS.md, the logs and
records: the 76 hashes, three-machine reproduction, the comparison, the GAP replacement by HNF kernels, the
independent re-implementation (what it does and does not cover: the six spectra, four eigenlattices, the control),
the battery numbers in §11.3 (do they match the battery report?), the gate/tamper numbers, the layer records? Is
anything overstated for what the reproduction or the independent check establishes?

(D) Numbers and the internal statement apparatus. Build two inventories: every printed numbered result
(Problem 1.1, Theorems 1.2, 1.4, 1.6, 1.7, 7.3, Corollaries 1.3, 1.5, 6.1, 7.5, Propositions 2.1, 2.2, 5.2, 5.3,
6.3, 7.1, 7.4, Lemmas 2.3, 3.1, 4.1, 4.2, 5.1, 7.2, Remarks 3.2, 6.2, 6.4 — 26 in all) and every numbered
cross-reference and section reference; verify that each reference resolves, that no two statements share a
number, that no stale numbering survives (note Theorem 1.6 = Proposition 5.2 statement duplication), and that the
statement sheet, the verification text and the paper agree. Check every number in the text against NUMBERS.md.

(E) Prior art and novelty. Are the claims of Section 12 correctly scoped against the signed gate (GO; NONE-FOUND
rows: Theorem 1.2, Theorem 1.4, Corollary 6.1, Theorem 1.6, multiplicities and q=2 of Theorem 1.7, Prop 2.2,
5.2, 5.3, 6.3, 7.1, Lemma 7.2, Thm 7.3, Cor 7.5 exclusion, Lean core, computations; EXISTS-PARTIAL: Cor 1.3,
Cor 1.5, Thm 1.7, Prop 2.1, Prop 7.4, Cor 7.5)? Is the "what is new" listing exactly the gate's NONE-FOUND rows?
Is the search record honest (counts, dates, coverage limits)? Are the attributions of Theorem 1.7 (BL Theorem
7.3), Proposition 2.1 (BL Theorem 7.5), Corollary 1.3 (CP/PW), Corollary 7.5 (CP Prop 4.3, BNS 7.1) accurate?

(F) Consistency and presentation. Abstract against the body (word count 130–300, no citations, no display
formulas); references cited in the text and vice versa; house format rules (British spelling, no machine or host
names, no version token, canonical AI paragraph); headings and numbering; notational clashes; the section 8 lists.

(G) Limits and interpretation gap. Does the paper say plainly what is proved and what is not claimed
(Section 13), what the Lean core does and does not formalise and its hypotheses (Section 8), that the computations
are finite confirmations only, that the generator counts are hypotheses, and that the author's companion
preprints are not peer reviewed?

(H) Any other mathematical, logical or referencing defect, or a statement whose proof has a gap.

OUTPUT FORMAT. Start with one line: "**Verdict: <accept | minor revision | major revision>**" and one
sentence. Then a numbered list of findings, each: "**F<n> (<major|minor|informational>) — <section>.**
<what is wrong> <why it matters> <the concrete fix>". Be specific and terse; quote the offending
phrase. If you find no issue in a category, say so in one line ("Checked: ...; no issue."). Do not
invent problems; do not praise.
""")
rnd = sys.argv[1] if len(sys.argv) > 1 else 'r1'
out = intro + paper + what
(ROOT / 'reviews' / ('prompt_full_' + rnd + '.txt')).write_text(out)
print('prompt', len(out), 'chars; paper sha', hashlib.sha256(paper.encode()).hexdigest()[:16])
