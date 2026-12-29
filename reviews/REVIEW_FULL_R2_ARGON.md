**Verdict: minor revision**

The mathematical proofs in Sections 1–7 are sound, complete and independently supported by the Lean 4 formalisation of the core divisibility and eigenvector results and by the finite computational checks, but several discrepancies between the manuscript, the Lean declarations, and the verification and triage records need to be corrected before publication.

### Findings

**F1 (minor) — §8 (Part II, `Q/Geometry`).**
The text defines the fibre transform in Lean as "$Z_c(w)=\sum_{a}\psi(ca)\sigma(w,a,1)$", with an unrestricted sum over $a$. In the Lean code (`RelHemiQ.bridge_Zt_apply` in `RelHemi/Bridge.lean`), `Zt` is defined by summing only over the quadric fibre: `RelHemiQ.Zt δ σ c w = ∑ a ∈ RelHemiQ.fib δ w, RelHemiQ.ψ (c * a) * σ (w, a, 1)`, and `RelHemiQ.char_expand` and `RelHemiQ.eig_Z` do not assume that $\sigma$ vanishes outside $\mathcal{O}$. Although `REVIEW_TRIAGE.md` (Astra F14) records that this was changed to $\sum_{a\in\mathrm{fib}_\delta(w)}$, the manuscript text still has $\sum_a$. Write "$Z_c(w)=\sum_{a\in\mathrm{fib}_\delta(w)}\psi(ca)\sigma(w,a,1)$ (where $\mathrm{fib}_\delta(w)=\{a\in K:a^2+a=Q_N(w)+\delta\}$)".

**F2 (minor) — Title header, §11.4, and `REVIEW_TRIAGE.md`.**
There are several inconsistencies between `REVIEW_TRIAGE.md` and the manuscript text under review:
1. The header of the paper still reads "the text in `records/frozen_revision_r1.txt`", whereas `REVIEW_TRIAGE.md` (Opus F11, Fable F9) states that the text is frozen as `r2` and that all headers cite `records/frozen_revision_r2.txt`.
2. `REVIEW_TRIAGE.md` (Argon F6, Opus F16, Fable F19, Astra F29) states that §13 notes that the companion preprints `[Bcoll; Bmov; Bcl]` are unrefereed preprints cited for context only, and (Opus F8, Fable F7) that §8 cites `[CP, Section 2]` and `[BKLP]` for the classical generator counts. Neither addition is present in §13 or §8 of the manuscript.
3. `REVIEW_TRIAGE.md` (Astra F27) and `LAYER15_CLAIMS.md` (row 2) state that §1 qualifies the prior status of Problem 1.1 as "the only settled case we located", whereas §1 line 23 still reads "The only case settled before was $\mathcal{Q}^-(7,2)$".

Reconcile the manuscript with `REVIEW_TRIAGE.md` and `LAYER15_CLAIMS.md` on all three points.

**F3 (minor) — §1, §9, and `REPRO.md` / `NUMBERS.md` (count of spectrum pairs).**
Following the round-1 addition of $(q,N)=(4,3)$ to `indep_relhemi.py`, the independent script checks the full spectrum of Theorem 1.7 for seven pairs $(q,N)\in\{(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)\}$ (as stated in §11.2 and shown in `indep_relhemi.log`). However:
1. The final paragraph of §9 still says "the independent program confirms the spectrum of Theorem 1.7 for the six pairs".
2. The final sentence of §1 says "for the six pairs (Section 9)" right after listing the five pairs $\{(2,2),(2,3),(4,2),(4,3),(8,2)\}$, without explaining which six (or seven) pairs are meant.
3. `REPRO.md` §4 states "Result for $(q,N)=(2,2),(2,3),(2,4),(2,5),(4,2),(8,2),(4,3)$: all MATCH", but the displayed list of spectra immediately following omits the $(4,3)$ spectrum $\{975^1,15^{3003},(-33)^{650},(-65)^{378}\}$, and `NUMBERS.md` ("Theorem 1.7 — spectra") lists only six rows in its table and writes "in the six cases above (independent check in `independent/indep_relhemi.log`)".

Update §1, §9, `REPRO.md` §4, and `NUMBERS.md` so that the six pairs of `spectrum_from_points.py` and the seven pairs of `indep_relhemi.py` are distinguished and stated consistently.

**F4 (minor) — §9 and `REPRO.md` (`exactq4.py` bug disclosure).**
`REPRO.md` §2 notes a bug in the shipped `code/q2_and_q4_v1/exactq4.py`: check (b) hard-codes `E + 65 * eye(n)`, so for $N=2$ it tests $|S_4|+65I$ instead of $|S_4|+17I$, and a separate script `records/repro/fix_exactq4.py` was needed to test $|S_4|+17I$. This erratum is not mentioned in §11.2 or §11.5 of the paper. Add a brief note in §11.2 or §11.5 stating that check (b) of `exactq4.py` for $N=2$ was corrected in `records/repro/fix_exactq4.py`.

**F5 (minor) — §7 (Proposition 7.4) and §11.2 (copy-editing).**
1. In Proposition 7.4, the parenthetical sentence "(for even $N$ such a $\theta$ exists, for instance as $N/2$ blocks of the companion matrix of $x^2+x+1$)." begins with a lowercase letter after a full stop. Capitalise "(For even $N$...".
2. In §11.2, the final sentence reads: "Beyond those points it shares no solver or implementation with the shipped code beyond those points, and it reads the definitions from the paper's Section 2...". Remove the duplicated phrase "beyond those points".

**F6 (informational) — Remit categories with no additional issues.**
- **(A) Mathematics:** Checked all 26 numbered items and their proofs line by line (including the $N=1$ base cases in Proposition 2.1, Theorem 1.2 and Corollary 1.3; the $q=2$ specialization in Theorem 1.7 where the second summand of the $q^{N-1}-1$ multiplicity vanishes; the $c^{-1}$ substitution in Lemma 3.1(3); the character-sum identities and $\psi(r^2\delta)$ cancellation in Lemma 5.1 and Propositions 5.2–5.3; the Cauchy–Schwarz proof in Remark 6.2; the cuspidal character values in Remark 6.4; the Parseval and splitting steps in Proposition 7.1, Lemma 7.2 and Theorem 7.3; and the Seidel switching parameters in Corollary 7.5); all mathematical arguments are correct.
- **(B)–(G) Code, verification records, internal numbering, prior art, presentation, and limits:** Apart from F1–F5 above, all cross-references, axiom checks (47 in `Check.lean` plus 42 in `Bridge.lean`), battery figures, prior-art gate classifications, and scope disclaimers in §§8, 11, 12, and 13 are accurate and complete.