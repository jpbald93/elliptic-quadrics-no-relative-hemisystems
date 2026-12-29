**Verdict: minor revision.** The mathematics checks out line by line. The changes needed concern the verification record (an empty review log, a "computed directly" claim with no shipped source, Lean coverage overstated in places), stale numbering in the gate apparatus, an N = 1 edge case in Proposition 2.1, and presentation.

**F1 (major) — §11.1, §11.4.** The text says "The text was reviewed by four automated review families … (layer 12, `REVIEW_TRIAGE.md`)" and "Review round 1: four families". The deposited `REVIEW_TRIAGE.md` contains only its header ("round records are appended below as they complete"). No review report or disposition is on record. This is the one verification-record claim with no support at all. Either deposit the round-1 reports and dispositions, or delete the review sentences from the header, §11.1 and §11.4.

**F2 (major) — §9, third bullet; §1.** The text says "The collinearity graph of $\mathcal{Q}^-(7,4)\setminus\mathcal{Q}(6,4)$, computed directly, has the spectrum … $\{975^1,15^{3003},(-33)^{650},(-65)^{378}\}$."
- No shipped script builds this graph. `relhemi.py`/`solve_rel` are run only for q = 2, and `spectrum_from_points` covers six pairs that exclude (4,3).
- The q = 4, N = 3 logs give the spectrum of $|S_4|$ (`log_even_q4N3`), the relation $T^2=80T$ for $S_4$ and the multiplicity 378.
- The stated spectrum is therefore assembled through Proposition 2.2, not computed from the geometry.

NUMBERS.md cites `buildq4_3.log`/`q4_exact_N3.log`, which are about $S_4$, not $A$. Reword to "assembled from the spectra of $S_4$ and $|S_4|$ (Proposition 2.2)", or ship and run the direct computation.

**F3 (minor) — §8, §9, §1, STATEMENT_SHEET.** Several Lean coverage claims are overstated.
- "`eig_Z`; this contains Propositions 2.2 and 5.2" and the sheet's mapping of Theorem 1.6/Proposition 5.2 to `eig_Z`, `char_expand` overstate what is formalised. Lean never states $D(S_q+I)D=q^{N-1}(I-(q+1)P)$, never defines $S_q$, $P$ or $D$, and never proves that $P$ is an idempotent.
- §9's "Theorems 1.2 and 1.4 are also proved in Lean" is likewise too strong. `main_div` is stated for $z$ and `Mker`, and the identification $\mathrm{Mker}=q\,D(S_q+I)D$ (i.e. $z=Dy$) is prose. LAYER14 "checks" it only numerically.
- The sheet maps Lemma 2.3's row sums to `nbr_sum`. That lemma is a fibre-sum identity, not the valency, and §10 itself says the valency of `AdjQ` is not formalised.
- The sheet maps Lemma 4.2 to `spl_det`/`act_bijective`, but the group property of $T_{\mathrm s}$ is not formalised (Remark 6.2 avoids it).
- The sheet lists Proposition 7.1 with Lean declarations, while §8 lists it as not formalised.

Fix: say "a reformulation of Theorem 1.4 in the variable $z=Dy$" and correct the sheet so that it agrees with §8.

**F4 (minor) — §2, Proposition 2.1; Theorem 1.2 for N = 1.** For $N=1$ there are no lines on the quadric, so $g_1=0$, and "$g_0/g_1=q^N+1$" is a division by zero. The statement survives: $MM^\top=g_0I$, $A=0$, and both sides of the equivalence are false. Theorem 1.2 with $n=1$ is also trivially true, since a generator has one point outside $\mathcal{Q}$ and cannot meet $\mathcal R$ in half a point. Add one sentence treating $N=1$ separately, or restrict Proposition 2.1 to $N\ge2$.

**F5 (minor) — §11.2, independent re-implementation.** The claim that it "shares with the shipped code only the mathematical definitions" overstates its independence.
- Part A uses the same interleaved coordinates and the same form as `spectrum_from_points.py`.
- Part B uses the same HNF-transform kernel method as `new_checks.py`.
- For $(8,2)$ ($|\mathcal O|=4032>1200$) the trace check is computed from the numerically obtained spectrum, so it is circular.

State these overlaps and limits.

**F6 (minor) — §9, definition-level checks.** "meets all $1105$ lines correctly" overstates the check. The log `q4_defcheck_N2.log` covers the $1020$ lines not contained in $\Pi$; the other 85 are vacuous. Say "all 1020 lines not contained in $\Pi$".

**F7 (minor) — §9, checks for general q.** `torus_check.py`, `even_check.py` and `new_checks.py` all set $\delta=c_0$, whereas the proof uses independent choices. Mixed-model invariance is tested on 3 columns per case. State these restrictions. Separately, `sat3fast_q2.py` carries the q = 4 docstring ("5-divisibility … $S+65I$"); correct it.

**F8 (minor) — §8 and §13, non-vacuity of hypotheses.** The generator-count hypotheses of `no_relative_hemisystem_q` are checked only for $\mathcal Q^-(7,2)$. The battery records the main theorems' satisfiability as "stmt-invalid"/"unresolved", so no case with $q>2$ is checked, even numerically. Say so in §8 and §13.

**F9 (minor) — §12 against the gate.**
- The "not located in the sources checked" list includes Corollary 1.5 and "the q=2 construction". The gate marks both EXISTS-PARTIAL: [CP, Cor. 2.6] for 1.5, and C18 for the construction.
- [CP, Corollary 2.6] is cited only in §12, not at Corollary 1.5.

Remove both items from the not-located list, and cite [CP, Cor. 2.6] at Corollary 1.5.

**F10 (minor) — GATE/SCOUT/LAYER15/STATEMENT_SHEET numbering.** Stale draft numbering survives:
- GATE scope and framing decision 2, and SCOUT §3, read "Propositions 5.1 and 5.3, Lemma 5.2, Proposition 6.2, Lemma 7.1, Theorem 7.2" and "Propositions 2.2, 5.1, 5.3, 6.2".
- Gate row C11 is headed "Lemma 3.1" but states the torus lemmas, yet the sheet cites C11 for Lemma 3.1.
- LAYER15 gives Problem 1.1 an EXISTS-PARTIAL verdict, but the gate has no row for it.

Reconcile the records with the printed numbering.

**F11 (minor) — header against LAYER14.** The header pins the text at `records/frozen_revision_r1.txt`, but LAYER14 says the final text is r2, differing in §11.3/§11.4. Pin r2.

**F12 (minor) — NUMBERS.md.** It reports "satisfiability 75–84 certified, 8–11 unresolved/invalid", which contradicts the battery report and §11.3 (112/185; 23 unresolved; 50 stmt-invalid). REPRO §3 says shipped lines were checked "in the local outputs", but `compare_outputs.txt` reports machine A. Update both.

**F13 (minor) — presentation.**
- "*Proof of Proof of …*" appears four times in §6.
- The Theorem 1.7 table separator "|–-|–-|" is broken.
- A LaTeX remnant "\section*{Acknowledgement of AI assistance}" duplicates, and differs from, the closing AI paragraph. Keep one canonical paragraph.
- Version tokens are present ("v4_checks", "relhemi-v4-supplement.zip", "this edition").
- Symbols clash: $\Pi$ is both the hyperplane and $\Pi_T$; $P$ is both the projection and the point $P$ in §9; $M$ is the matrix, the incidence matrix and the Lean kernel. Rename where they collide.

**F14 (minor) — §1, Theorem 1.6 and Proposition 5.2.** The same statement carries two numbers. Mark Theorem 1.6 explicitly as "restated from Proposition 5.2" or drop one number; the 26-item inventory counts it twice.

**F15 (informational) — §8, §11.3.** The layer-10 bridges are `rfl` unfoldings plus polar-form identities. None ties `ψ`/`AS` to the absolute trace ((F3)), or `inO`/`AdjQ` to a Mathlib quadric. The layer-9 inventory also flags `sgn`, `F`, `FT`, `kern`, `Zt` and `spl` as NO-BRIDGE although Bridge.lean contains apply-lemmas for them. Say that the bridges are definitional only.

**F16 (minor) — references.** [Bcoll], [Bmov] and [Bcl] are the author's own Zenodo preprints. State that they are not peer reviewed.

Checked with no further issue:
- **Lemmas 2.3, 3.1, 4.1, 4.2, 5.1:** $|X|$ and $k$; the $c^{-1}$ substitution and $ad+bc=1$; $t_r=T_0$, the determinant, the $n(1)$ inversion and freeness; the $s_r$ parametrisation; the trace-1/trace-0 sums, the factor $2/q$, "each twice" and the $\psi(r^2\delta)$ cancellation.
- **Propositions 5.2/5.3 and Remark 6.2:** signs and powers of $q$.
- **Theorem 1.7:** $\mathrm{tr}\,P$, $\mathrm{tr}\,P_{\mathrm s}$, all multiplicities, and the q = 2 sentence.
- **Proposition 6.3 and Remark 6.4:** $\nu$-invariance under $n(1)$, the dimension count, and the cuspidal count.
- **Proposition 7.1, Lemma 7.2, Theorem 7.3, Proposition 7.4:** the supports, the norm identity, $E_0=0$, and $\theta^{-1}=\theta+1$.
- **Corollaries 1.5, 6.1 and 7.5:** valency $2^{2N-2}+2^{N-2}$; the parameters (496,264,144,136) and (496,231,102,112).
- **Numbers and hashes:** the §9 numbers against logs and NUMBERS.md; 76/76 hashes; gate PASS 89; tamper 8/8; mutation, contradiction, ablation and linter figures match the battery report.
- **Attributions:** [BL] Theorems 7.3 and 7.5, [CP] and [BNS].