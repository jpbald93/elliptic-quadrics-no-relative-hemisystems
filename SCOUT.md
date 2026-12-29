# SCOUT — prior-art search for PaperRelHemi

Elliptic quadrics Q⁻(4n−1,q) have no relative hemisystems (Josh Bald, Draft v4 of 29 December 2026,
`relhemi-Q4n-1-q-paper-draft-v4.pdf` sha256 `363e3e59…48eea`; `relhemi-Q4n-1-q-paper-draft-v4.tex`
sha256 `bafc3fb3…d22eb`; `relhemi-v4-supplement.zip` sha256 `9e3056fc…cb19b`, 77 files, 76 lines in
`SHA256SUMS`, all verified). Task #62, `AFM/PaperRelHemi/`.

**Date:** 2026-12-29, 18:27–18:51Z. **Tools:** arXiv API (`export.arxiv.org`), OpenAlex API
(`api.openalex.org`, including the citing-works lists of [BL] and [CP]), Zenodo API
(`zenodo.org/api/records`), GitHub REST API (repository search), Crossref API (noisy, discounted),
the full source of Mathlib at rev `1ccd71f89cbbd82ae7d097723ce1722ca7b01c33` (the v4.25.0 pin of
the paper's Lean tree), and full texts of [BL], [CP], [BM] and [BNS] from arXiv
(`scout_raw/*.txt`). **Classification enum:** EXISTS-FULL / EXISTS-PARTIAL / NONE-FOUND.

**Timing disclosure.** The gate is written on the frozen v4 claim sheet (`GATE.md`, 18:51Z) before
any edit of the paper text, before the reproduction runs and before any review. The Lean
development in the supplement is the author's and predates the gate. Everything below is the
29 December 2026 record; the author's own search of 28–29 December 2026 (supplement README,
"Changes in v4") is re-run and extended here.

## 0. Dated log

| # | what | command / URL | result |
|---|------|---------------|--------|
| 1 | arXiv quoted queries | `search_query=all:"relative hemisystem"` (3), `all:"relative hemisystems"` (3), `all:"relative m-ovoid"` (1), `all:"relative m-ovoids"` (1), `all:"elliptic quadric" AND all:hemisystem` (1), `all:"Q^-(4n-1"` (2), `all:"Bamberg" AND all:"Lansdown"` (9), `au:Cossidente_A AND all:hemisystem` (1), `au:Pavese_F AND all:hemisystem` (1), `au:Smaldore_V` (0) → `scout_raw/arxiv_*.xml`, `arxiv_summary.json` | the only relative-hemisystem items are [CP] 1610.00570 (2016), [BLS] 1608.03055 (2016), [BLS2] 1504.03435 (2015); the two "Q^-(4n-1" hits are [CP] and an unrelated Erdős–Ko–Rado paper; no solution of Problem 7.7 |
| 2 | arXiv wide queries (newest 150, 2025+ titles read) | `all:hemisystem` 14 (1 in 2025+: 2511.15280, Hermitian polar spaces, not relative, carries a disclaimer); `all:hemisystems` 14 (same); `all:"elliptic quadric"` 36 (5 in 2025–2026: none relative); `all:"relative m-ovoid"` 1 (0 in 2025+); `all:"two-graph" AND all:symplectic` 5 (1 in 2025+: 2611.01241, symplectic matroids, unrelated); `all:"intriguing set"` 18 (0 in 2025+); `all:"Bamberg-Lansdown"` 0; `all:"Krein parameters" AND all:Delsarte` 2 (0 in 2025+) → `scout_raw/arxiv_wide_*.xml` (the exact author query `au:Smaldore_V` returned 0 — an author-field query fault; [BNS] itself was retrieved by the title/term queries and in row 9) | no 2025–2026 preprint solves Problem 7.7 or states the divisibility/spectrum results |
| 3 | OpenAlex relevance | `search=relative hemisystem` (53), `relative hemisystems elliptic quadric` (24), `relative m-ovoid elliptic quadric` (97), `Bamberg Lansdown Delsarte designs vanishing Krein parameters` (4) → `scout_raw/openalex_*.json` | top hits read: Cossidente 2012/2013, [BLee] 2017, [BLS] 2016, [CP] 2019, [PW] 2010, [BM] 2019, *Hemisystems and strongly regular graphs* 2025, *A family of hemisystems on the parabolic quadrics* 2020, *Tactical decompositions in finite polar spaces* 2024, *On Geometry and Combinatorics of Finite Classical Polar Spaces* 2024; none contains the non-existence theorem, the divisibility theorem or the spectrum multiplicities |
| 4 | OpenAlex citing works | `filter=cites:W3177973635` ([BL]) = **4**: 2026 perfect-matching scheme, 2026 thesis (*The generalised symmetric group*), 2025 *Regular sets of lines in rank 3 polar spaces*, 2026 arXiv 2612.10412 (*Nonexistence of Steiner systems in finite classical polar spaces*); `filter=cites:W2963819265` ([CP]) = **1** ([BL] itself) → `scout_raw/openalex_cites_*.json` | none of the citing works concerns relative hemisystems of Q⁻(4n−1,q); [BL] Problem 7.7 stands as posed |
| 5 | Zenodo | `q=title:"relative hemisystem"` 0, `q="relative hemisystem"` 0, `"relative hemisystems"` 0, `"relative m-ovoid"` 0; unrestricted `relative hemisystem` queries return a generic full-text pile (114 705) with no relevant title among the top hits → `scout_raw/zenodo_*.json` | no Zenodo record on relative hemisystems beyond the author's own series; the author's own relhemi record did not exist at search time |
| 6 | GitHub repositories | `search/repositories?q=hemisystem` = **1** (`tanneeruvamshi/HemiSystems`, TypeScript app, 2026-06-21); `relative+hemisystem`, `relhemi`, `elliptic+quadric+hemisystem` = 0 | no code repository with a proof or enumeration of relative hemisystems |
| 7 | Mathlib | full source of mathlib4 at `1ccd71f89cbbd82ae7d097723ce1722ca7b01c33` (v4.25.0): `grep -ril "hemisystem"` over the whole tree, incl. `docs/100.yaml`, `docs/1000.yaml`, `docs/overview.yaml`, `docs/undergrad.yaml`: **0 files** | no formalisation of hemisystems or of this theorem in Mathlib |
| 8 | Web search | queries `"relative hemisystems" elliptic quadric non-existence 2026` and `Bamberg Lansdown Problem 7.7 relative hemisystems elliptic quadric Q-(4n-1,q)` | hits are the known papers (Bamberg, Cossidente, Pavese, Penttila–Williford) and the survey literature; no solution of Problem 7.7 |
| 9 | Primary sources read in full text | `scout_raw/2107.05207.txt` [BL] (arXiv 2107.05207 = Algebr. Comb. 6 (2023) 197–212): lines 839 Problem 7.7 ("Do there exist relative hemisystems of Q⁻(4n−1,q), q even and n ≥ 2?"); line 702 Theorem 7.3 (5-class scheme on Q⁻(2n−1,q) ∖ Π for q > 2, eigenvalue matrix, R3 = collinear and not σ-swapped); line 779 Theorem 7.5 (intriguing sets of type 1/3 or {2,4}-design have \|θ\| = \|Ω\|/2); `scout_raw/1610.00570.txt` [CP] (arXiv 1610.00570 = Discrete Math. 342 (2019) 1481–1488): Theorem 2.4 (relative m-ovoid is a relative hemisystem, q even), Corollary 2.6 (\|R ∩ R^τ\| = 0), §3 Theorem 3.3 (relative hemisystems of Q⁻(4n+1,q), n ≥ 2, even q, with PSp(2n,q²)), Remark 3.5 ("Q⁻(7,2) has no relative hemisystems", Magma), Proposition 4.3 (graph on R is srg(v=2^{n−1}(2^n−1), k=(2^{n−2}−1)(2^n+1), λ=2(2^{n−1}+1)(2^{n−3}−1), μ=2^{n−1}(2^{n−2}−1))); `scout_raw/2608.30330.txt` [BNS]: §7.1 quotes v± = 2^{2m−1} ± 2^{m−1}, k2± = 2^{2m−2} ± 3·2^{m−2} − 1, and "If m is odd, then, in general, it is not known if an srg(v±,k2±,λ2±,μ2±) exists" (m=5, minus type: (496,231,102,112)); `scout_raw/1902.03695.txt` [BM] read for the Penttila–Williford scheme (no non-existence result) | all attributions of the paper verified against the full texts; Problem 7.7 open in [BL] (2023); only Q⁻(7,2) settled in [CP] Remark 3.5; the strongest SRG parameters are an open existence question in [BNS] §7.1 |
| 10 | Crossref | `query.bibliographic=relative hemisystem` (183 833, generic), `relative m-ovoid elliptic quadric` (243 714, generic) → `scout_raw/crossref_*.json` | noisy relevance, discounted; top 12 titles read: known hemisystem papers only, nothing on Problem 7.7 |
| 11 | Series prior records | `AFM/NOVELTY_SCOUT_PROTOCOL.md`; prior gates of the series | no earlier paper of the series claims this theorem or a relative-hemisystem formalisation |

## 1. Verdict rows (claim-sheet numbering of `GATE.md`)

| id | claim | verdict | locator / gap |
|----|-------|---------|----------------|
| C1 | Theorem 1.2: Q⁻(2N+1,q) has no relative hemisystem for q even, N odd | `NONE-FOUND` | #1–11; [BL] Problem 7.7 open; [CP] Remark 3.5 only Q⁻(7,2) |
| C2 | Corollary 1.3: no nontrivial relative m-ovoid for Q⁻(4n−1,q); exists iff q and N even | `EXISTS-PARTIAL` | [CP] Thm 2.4, §3 Thm 3.3; [PW]; [CP] Remark 3.5; new: all odd N non-existence, N=2 q=2 |
| C3 | Theorem 1.4: ‖y‖² ≡ 0 (mod q+1) on the −(q^N+1)-eigenspace | `NONE-FOUND` | #1–11 |
| C4 | Corollary 1.5: intersections of relative hemisystems ≡ 0 (mod q+1); collineations | `EXISTS-PARTIAL` | [CP] Cor 2.6 special case τ; general case new |
| C5 | Corollary 6.1: Gram matrix of the eigenlattice divisible by q+1 | `NONE-FOUND` | #1–11 |
| C6 | Theorem 1.6: D(S_q+I)D = q^{N−1}(I − (q+1)P) | `NONE-FOUND` | #1–11 |
| C7 | Theorem 1.7: spectrum with multiplicities | `EXISTS-PARTIAL` | [BL] Thm 7.3 eigenvalues for q > 2; q = 2 spectrum classical through the symplectic two-graph [T; NS], cited; closed-form multiplicities an independent derivation, not printed in [BL], no novelty claim |
| C8 | Proposition 2.1: relative hemisystem ↔ eigenvector | `EXISTS-PARTIAL` | in substance in the proof of [BL] Thm 7.5 |
| C9 | Proposition 2.2: ι-symmetry and reduction to S_q, \|S_q\| | `NONE-FOUND` | #1–11 |
| C10 | Lemma 2.3: \|X\| and row sums | `NONE-FOUND` | elementary; parameters agree with [BL] Thm 7.3 for q > 2 |
| C11 | Lemmas 4.1–4.2 (tori T, T_s) | `NONE-FOUND` | #1–11 |
| C12 | Lemma 5.1: character-sum identity | `NONE-FOUND` | elementary |
| C13 | Proposition 5.2 (odd identity) | `NONE-FOUND` | #1–11 |
| C14 | Proposition 5.3 (even identity) | `NONE-FOUND` | #1–11 |
| C15 | Proposition 6.3 (rank-2 model), Remark 6.4 (cuspidal) | `NONE-FOUND` / classical | #1–11; Remark 6.4 uses the classical representation theory of SL(2,q) (cuspidal characters of degree q−1) |
| C16 | Proposition 7.1 (q = 2 Fourier criterion) | `NONE-FOUND` | #1–11 |
| C17 | Splitting lemma 7.2, Theorem 7.3 (3 \mid ‖f‖²) | `NONE-FOUND` | #1–11 |
| C18 | Proposition 7.4: even-N construction over F4 | `EXISTS-PARTIAL` | existence prior in [CP] §3 (N ≥ 4) and [PW] (N = 2, read through its abstract and [CP] only); (q,N)=(2,2) supplied by the construction of Proposition 7.4 itself; explicit description here, relation to [CP, Theorem 3.3] not determined |
| C19 | Corollary 7.5: switching-class exclusions; srg(496,264,144,136) and srg(496,231,102,112) | `EXISTS-PARTIAL` | [CP] Prop 4.3 graph parameters; [BNS] §7.1 open existence for odd m; exclusion new from C1 |
| C20 | Lean formalisation | `NONE-FOUND` | #6–7; Mathlib 1ccd71f 0 hits; no formalisation repository found |
| C21 | §9 computations | `NONE-FOUND` | computation; reproduced in `REPRO.md` |
| C22 | Search record | `NONE-FOUND` | re-run above (#1–11) |
| C23 | Lemma 3.1: mixed Weil model | `NONE-FOUND` | [G] odd-characteristic context only; characteristic-2 model proved in full |
| C24 | Remark 3.2: averaging projection Pi_T | `EXISTS-PARTIAL` | standard averaging projection; [G] context |
| C25 | Problem 1.1 (quoted [BL, Problem 7.7]) | `EXISTS-PARTIAL` | [BL] Problem 7.7 read in full text |
| C26 | Corollary 7.6: NO⁺(2N,2) has no intriguing set of size \|X_N\|/2 for the negative restricted eigenvalue | `NONE-FOUND` | §5 addendum: arXiv, OpenAlex, zbMATH queries on intriguing sets of orthogonal / strongly regular graphs; none on NO⁺(2N,2); corollary of C1 |

## 2. Sources read in detail

- **[BL]** J. Bamberg, J. Lansdown, *Implications of vanishing Krein parameters on Delsarte designs,
  with applications in finite geometry*, Algebr. Comb. 6 (2023) 197–212 (arXiv:2107.05207). Read:
  §7 Problem 7.7, Theorem 7.3 and its eigenvalue matrix, Lemma 7.4, Theorem 7.5 and the start of its
  proof; §2 (Penttila–Williford scheme on Ω). It poses Problem 7.7, gives the q > 2 association
  scheme (collinearity is R3), and observes that a relative hemisystem is an intriguing set; it does
  not settle the odd-dimension case or give the multiplicities in the paper's closed form.
- **[CP]** A. Cossidente, F. Pavese, *Relative m-ovoids of elliptic quadrics*, Discrete Math. 342
  (2019) 1481–1488 (arXiv:1610.00570). Read: Definition 2.1, Lemma 2.2, Theorem 2.4, Corollary 2.6,
  §3 Theorem 3.3 and Remark 3.5, §4 Proposition 4.3.
- **[BNS]** R. F. Bailey, G. P. Nagy, V. Smaldore, *Vertex-transitive strongly regular graphs in the
  switching class of doubly transitive two-graphs*, arXiv:2608.30330v2 (25 Nov 2026). Read: §7.1 and
  the parameters of symplectic two-graphs; the odd-m existence question is stated open.
- **[BM]** J. Bamberg, K. Metsch, *On intriguing sets of the Penttila–Williford association scheme*,
  arXiv:1902.03695. Read for the scheme; no non-existence statement.
- **[PW]** T. Penttila, J. Williford, *New families of Q-polynomial association schemes*, J. Combin.
  Theory Ser. A 118 (2011) 502–509 (cited through [CP]): relative hemisystems of H(3,q²) (dually
  Q⁻(5,q)) for even q ≥ 4.
- **[G]** P. Gérardin, *Weil representations associated to finite fields*, J. Algebra 46 (1977) 54–101
  (cited through the paper): odd characteristic; the characteristic-2 mixed model is proved in the
  paper.

## 3. What may be claimed

The paper's new claims are exactly the `NONE-FOUND` rows: Theorem 1.2 (C1), Theorem 1.4 (C3),
Corollary 6.1 (C5), Theorem 1.6 (C6), Proposition 2.2 (C9), Lemma 2.3 (C10), Lemmas 4.1–4.2
(C11), Lemma 5.1 (C12), Propositions 5.2 and 5.3 (C13–C14), Proposition 6.3 (C15), Proposition 7.1
(C16), Lemma 7.2 and Theorem 7.3 (C17), the Lean formalisation (C20), the computations (C21), the
search record (C22), Lemma 3.1 (C23) and Corollary 7.6 (C26). The new parts of `EXISTS-PARTIAL`
rows are the general case of Corollary 1.5 (C4) and the exclusion part of Corollary 7.5 (C19).
The `NONE-FOUND` rows C10–C12, C16, C23 and C24 (standard/elementary) carry no novelty claim for
that reason, and C21/C22 are record rows. The closed-form multiplicities of Theorem 1.7 (C7) are
an independent derivation, not printed in [BL, Theorem 7.3], with no novelty claim; its q = 2
spectrum is classical [T; NS]. The explicit F4-form description of Proposition 7.4 (C18) is
recorded without an identification claim (relation to [CP, Theorem 3.3] not determined).
`EXISTS-PARTIAL` rows are worded as corollaries of the cited prior results.

## 4. Coverage limits

- arXiv and OpenAlex citation data lag by days to weeks; a solution posted after 29 December 2026
  is outside this search. MathSciNet was not searched (zbMATH Open was searched only in the §5
  addendum); Mathlib pull requests, the Lean Zulip and other proof assistants' libraries (AFP,
  HOL Light, Rocq, Mizar) were not searched beyond the arXiv / GitHub / web queries.
- The search is title/abstract-based (arXiv, OpenAlex, Zenodo, zbMATH) plus repository search
  (GitHub) and a full-text grep of Mathlib; a paper using different terminology ("coherent
  configuration", "Delsarte design", "relative intriguing set") could be missed unless it cites
  [BL] or [CP]. The OpenAlex citing lists of both were read in full (4 and 1 works) but are thin;
  a second index (Semantic Scholar: 4 citing works of [BL], 2 of [CP]; Crossref counts 2 and 1)
  adds nothing relevant, so the citing-list safeguard is not reliable.
- The author's own Zenodo series was not searched by author id at this run; it contains no
  relative-hemisystem paper in its titles.

## 5. Addendum after review round 4 (29 December 2026, 21:5xZ)

Searches added for the round-4 review points (search adequacy, F14; the reinterpreted
intriguing-set corollary, F5/C26). Raw responses in `scout_raw/zbmath_*.json`,
`scout_raw/s2_cites_cp.json`, `scout_raw/s2_cites_bl.json`.

| # | what | command / URL | result |
|---|------|---------------|--------|
| 12 | zbMATH Open API | `api.zbmath.org/v1/document/_search?search_string=…&results_per_page=20`: `relative hemisystem` (**9**), `relative hemisystems` (**7**), `relative m-ovoid` (**3**), `intriguing set orthogonal graph` (**5**) → `scout_raw/zbmath_*.json` | titles: the known hemisystem/relative-hemisystem papers ([PW], Cossidente, Cossidente–Pavese's lineage, Hermitian-surface families, *Intriguing sets of W(5,q)*, *Combinatorial structures in finite classical polar spaces*); none solves Problem 7.7 or states Corollary 7.6. The last query returns *Intriguing sets of strongly regular graphs and their related structures* (Crnković–Pavese–Švob 2023, [CPS]) and *Intriguing sets of points of Q(2n,2)\Q⁺(2n−1,2)*, related terminology only |
| 13 | second citation index for [BL] and [CP] | Semantic Scholar Graph API `paper/DOI:<doi>/citations` (DOI 10.5802/alco.246 and 10.1016/j.disc.2019.01.038); Crossref `is-referenced-by-count` for the same DOIs → `scout_raw/s2_cites_*.json` | Semantic Scholar: 4 citing works of [BL] (2026 Steiner systems in polar spaces, 2025 perfect-matchings schemes, 2023 regular sets of lines in rank 3 polar spaces, an Alpine-combinatorics record), 2 of [CP] ([BL] plus a duplicate journal record); Crossref: 2 and 1. Titles read: none on Problem 7.7. The citation indexes are thin — the citing-list safeguard is not reliable, as stated in §12 of the paper |
| 14 | arXiv and OpenAlex for Corollary 7.6 | arXiv API `all:"intriguing set" AND all:orthogonal` (2, unrelated), `all:"intriguing sets" AND all:"orthogonal graph"` (0), `all:"intriguing set" AND all:"two-graph"` (0), `all:"negative eigenvalue" AND all:"intriguing set"` (0), `all:"intriguing set" AND all:symplectic` (0); OpenAlex `intriguing sets orthogonal graph negative eigenvalue`, `intriguing set strongly regular graph non-existence`, `NO+(2n,2) intriguing set` | related papers on intriguing sets of strongly regular graphs only; nothing on NO⁺(2N,2) or on a half-size intriguing set for its negative restricted eigenvalue |

MathSciNet and zbMATH citation lists were not available; the author's Zenodo series was not
searched by author id.
