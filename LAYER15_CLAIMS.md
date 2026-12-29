# LAYER15 — claim-by-claim table from the prior-art gate (PaperRelHemi)

Input: the signed gate `GATE.md` (26 rows after the round-1 concordance and the round-4 amendment — C26 added — decision **GO**, claim
sheet frozen 18:27Z on 29 December 2026, all post-freeze edits in its amendment log; search log `SCOUT.md` and §5 addendum, raw responses `scout_raw/`).
Frozen text: `PAPER.md` r3 (`records/frozen_revision_r4.txt`), carried forward in content to r6 (`records/frozen_revision_r6.txt`) and re-checked on r7 (`records/frozen_revision_r7.txt`: Corollary 7.6 added, §12 claim wording revised). One row per printed numbered
statement, in printed order (27 rows), then the computation/Lean/record rows.

| # | printed statement | gate row | verdict (source) | may say / does say |
|---|---|---|---|---|
| 1 | Problem 1.1 ([BL, Problem 7.7]) | C25 | `EXISTS-PARTIAL` (quoted from [BL] Problem 7.7, full text) | quoted as the problem; "Bamberg and Lansdown posed" |
| 2 | Theorem 1.2: no relative hemisystem of Q⁻(2N+1,q), q even, N odd / Q⁻(4n−1,q) | C1 | `NONE-FOUND` (arXiv, OpenAlex, Zenodo, GitHub, Mathlib, web; [BL] Problem 7.7 open; [CP] Remark 3.5 only Q⁻(7,2)) | claims Theorem 1.2 as new; "We answer the problem in the negative"; "the only settled case we located" (limited to the located literature) |
| 3 | Corollary 1.3(1)–(2) | C2 | `EXISTS-PARTIAL` ([CP] Theorem 2.4, §3 Theorem 3.3, Remark 3.5; [PW], even q>2 via its abstract and [CP]) | corollary of [CP], [PW] and Theorem 1.2; existence attributed; no priority claim |
| 4 | Theorem 1.4: ‖y‖²≡0 (mod q+1) | C3 | `NONE-FOUND` | claimed as new; Lean reformulation `main_div` stated as such |
| 5 | Corollary 1.5: intersection multiple of q+1 | C4 | `EXISTS-PARTIAL` ([CP] Corollary 2.6, the τ case, cited at the statement) | stated as a new corollary; general case claimed beyond the τ case; cites [CP, Corollary 2.6] at the statement |
| 6 | Theorem 1.6: key identity D(S_q+I)D=q^{N−1}(I−(q+1)P) (restatement of Proposition 5.2) | C6 | `NONE-FOUND` | claimed as new; marked as restatement of Proposition 5.2 |
| 7 | Theorem 1.7: spectrum with multiplicities | C7 | `EXISTS-PARTIAL` ([BL] Theorem 7.3 eigenvalues for q>2; q=2 classical [T; NS]) | cites [BL] Theorem 7.3 for the q>2 eigenvalues; the closed-form multiplicities are stated as an independent derivation with no novelty claim (not printed in [BL]); q=2 spectrum cited to [T; NS], not claimed; §1 says "not new for q>2" |
| 8 | Proposition 2.1: eigenvector criterion | C8 | `EXISTS-PARTIAL` (in substance [BL] Theorem 7.5 proof) | "in substance the observation in the proof of [BL, Theorem 7.5]"; short direct proof; no novelty claim |
| 9 | Proposition 2.2: ι-symmetry and reduction to S_q, \|S_q\| | C9 | `NONE-FOUND` | claims as lemma |
| 10 | Lemma 2.3: \|X\| and row sums | C10 | `NONE-FOUND` | claims as lemma |
| 11 | Lemma 3.1: mixed Weil model | C23 | `NONE-FOUND` ([G] odd-characteristic context only) | claims as lemma; says the standard reference treats odd characteristic and "we use nothing beyond Lemma 3.1, which is proved here in full" |
| 12 | Remark 3.2: char-2 analogue; averaging projection Π_T | C24 | `EXISTS-PARTIAL` (standard averaging projection) | remark; no novelty claim |
| 13 | Lemma 4.1: nonsplit torus T | C11 | `NONE-FOUND` | claims as lemma |
| 14 | Lemma 4.2: split torus T_s | C11 | `NONE-FOUND` | claims as lemma |
| 15 | Lemma 5.1: character-sum identity | C12 | `NONE-FOUND` | claims as lemma |
| 16 | Proposition 5.2: odd identity | C13 | `NONE-FOUND` | claims as new |
| 17 | Proposition 5.3: even identity | C14 | `NONE-FOUND` | claims as new |
| 18 | Corollary 6.1: Gram matrix divisible by q+1 | C5 | `NONE-FOUND` | claims as new corollary of Theorem 1.4 |
| 19 | Remark 6.2: Cauchy–Schwarz for the even part | C6/C14 | `NONE-FOUND` (supporting remark; covered under rows C6/C14) | remark, no novelty claim |
| 20 | Proposition 6.3: rank-2 model and dimension | C15 | `NONE-FOUND` | claims as new |
| 21 | Remark 6.4: cuspidal representations | C15 | `NONE-FOUND` / classical (supporting remark; covered under row C15) | explanatory remark; no priority claim |
| 22 | Proposition 7.1: q=2 Fourier criterion | C16 | `NONE-FOUND` | claims as proposition |
| 23 | Lemma 7.2 (splitting) | C17 | `NONE-FOUND` | claims as new |
| 24 | Theorem 7.3 (mod 3) | C17 | `NONE-FOUND` | claims as new |
| 25 | Proposition 7.4: even-N construction | C18 | `EXISTS-PARTIAL` (existence prior [CP] §3, [PW] read via abstract/[CP]; the explicit F4-form description) | claims the explicit description and its proof only; relation to [CP, Theorem 3.3] not determined; Q⁻(2N+1,2) has a relative hemisystem for every even N≥2; (q,N)=(2,2) supplied by this construction; no first-existence language |
| 26 | Corollary 7.5: no srg(496,264,144,136) in switching class of symplectic two-graph; no srg(496,231,102,112) in its complement | C19 | `EXISTS-PARTIAL` ([CP] Proposition 4.3 parameters; [BNS] §7.1) | cites [CP] Proposition 4.3 and [BNS] §7.1; exclusion as corollary; "remains open as far as we know" |
| 27 | Corollary 7.6: NO⁺(2N,2) has no intriguing set of size \|X_N\|/2 for its negative restricted eigenvalue −(2^{N−1}+1) (odd N≥3) | C26 | `NONE-FOUND` (corollary of C1; SCOUT §5 addendum; terminology [CPS]) | stated as a corollary of Theorem 1.2 with a proof; no separate priority claim |
| — | §8 Lean core (47 axiom checks, 42 bridge declarations) | C20 | `NONE-FOUND` (Mathlib 1ccd71f 0 hits; no formalisation repository) | claims the formalisation; §8 lists exactly what is formalised and what is not; states the generator counts as hypotheses |
| — | §9 computations | C21 | `NONE-FOUND` (computation record; reproduced on three machines; separately written programme; exact 4032 certification) | claims the finite checks for the stated cases only; §11.5 says finite confirmations |
| — | §12 search record (29 December 2026) | C22 | `NONE-FOUND` (re-run) | states the search record and coverage limits; "we did not find"; no priority claim |

## Coverage limits carried from the gate

OpenAlex and arXiv citation indexing lag; MathSciNet was not searched (zbMATH Open only in the
SCOUT §5 addendum); Mathlib pull requests, the Lean Zulip and other proof-assistant libraries
(AFP, HOL Light, Rocq, Mizar) were not searched beyond arXiv, GitHub and web queries;
arXiv/OpenAlex/Zenodo/zbMATH searches are title/abstract-based; a paper using different
terminology could be missed unless it cites [BL] or [CP]. The OpenAlex citing lists of both were
read in full (4 and 1 works; none relevant) but are thin; Semantic Scholar (4 and 2) and Crossref
(2 and 1) give the same picture: the citing-list safeguard is not reliable. [PW] was read
through its abstract and as cited in [CP], not in full text. The paper's §12 records these
limits in condensed form.

## Claims NOT made (checked against the text)

- No claim of "first" or "new" beyond the gate's `NONE-FOUND` rows and the new parts of the
  `EXISTS-PARTIAL` rows; cited results are attributed.
- No claim that the full argument is formalised: §8 and §13 list what is not (the geometric
  generator counts, the reduction to the model, Corollaries 1.3/1.5/6.1, Theorem 1.7,
  Propositions 6.3/7.4, the converse of Proposition 7.1, the projection identities).
- No claim that the computations prove anything for general $(q,N)$; the spectra are
  floating-point with rounding, the identities/HNF/modular checks exact.
- No claim on the existence of an srg(496,231,102,112) outside the switching class (left open
  "as far as we know").
