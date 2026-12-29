**Verdict: minor revision.** The mathematics is correct as far as I checked it line by line, but there is one wrong convention sentence in §7, an under-specified statement in Theorem 1.6, and several verification-record claims that the text or deposit does not support.

**F1 (minor) — §7, "Equivalent forms for q = 2" and Corollary 7.5.**
- The text says: "For a graph with adjacency matrix $A_\Gamma$ and Seidel matrix $S=J-I-2A_\Gamma$, its adjacency matrix is $(J-I+S)/2$." From $S=J-I-2A_\Gamma$ one gets $A_\Gamma=(J-I-S)/2$, so the sentence is wrong.
- The proof of Corollary 7.5 then uses adjacency $(J-I+D_ySD_y)/2$ together with "valency $k$ iff $Sy=(|X_N|-1-2k)y$". These two are mutually inconsistent: with $(J-I+DSD)/2$ the valency is $k=(|X_N|-1+\lambda)/2$.
- For $\lambda=-33$, $N=5$, the two conventions give $k=231$ and $k=264$ respectively. The corollary excludes both parameter sets (the graph and its complement), so its conclusion survives. The intermediate claims "valency $2^{2N-2}+2^{N-2}$ corresponds to $-(2^N+1)$" and "the complement of $\Gamma_y$ is the collinearity graph on the hemisystem" depend on the sign.
- Fix: fix one convention ($S=J-I-2A_\Gamma$, $A_\Gamma=(J-I-S)/2$) and use it consistently in the paragraph and in the proof.

**F2 (minor) — Theorem 1.6.**
- "Then, for a diagonal $\pm1$-matrix $D$, $D(S_q+I)D=\dots$" reads as "for some (or any) $D$". The identity holds for the specific $D=\mathrm{diag}(\psi(c_0a_0(w)))$ of Proposition 5.2, which in turn depends on the $c_0$ of the torus.
- Fix: state $D$ explicitly, as in Proposition 5.2.

**F3 (minor) — §11.4 / REVIEW_TRIAGE versus §13.**
- Triage rows Argon F6, Opus F16 and Fable F19 record as "applied" that "§13 notes [Bcoll; Bmov; Bcl] are unrefereed preprints". Neither §13 nor §10 says so; the reference list says only "preprint, Zenodo".
- Opus F8 records "standard counts cited ([CP, Section 2], [BKLP])" in §8. §8 cites no source for the generator counts.
- Remit item (G) asks for exactly these statements.
- Fix: add both sentences, or correct the triage record.

**F4 (minor) — front matter, §11, LAYER13/14.**
- The header says the text is in `records/frozen_revision_r1.txt`. Triage Opus F11 and LAYER14/15 say the final text is r2 (`frozen_revision_r2.txt`).
- LAYER13's "Limits" says "no numbered statement changed" after r1. LAYER14's reconciliation lists changed numbered statements: Corollary 7.5 restricted to odd $N\ge3$, Lemma 5.1, Theorem 1.6, Proposition 7.4. The blind restatement was therefore made on a text whose Corollary 7.5 differs from the printed one.
- Fix: pin the correct revision in the header, and either redo the layer-13 comparison for the changed statements or state the discrepancy.

**F5 (minor) — front matter, GATE C21, §11.2.**
- "fresh reproduction on two independent machines" overstates what was done. §11.2 itself concedes the machines share python-flint/ortools versions, so the runs test determinism, not independence.
- Fix: drop "independent".

**F6 (minor) — §11.2 and indep_relhemi.py.**
- The phrase "the trace check taken from the numerical spectrum for the two 4032-vertex cases" describes a non-check. The code performs no trace computation when $n>1200$; the log prints "from-spectrum". A trace computed from the spectrum being compared is circular.
- Fix: say no trace check was done for (8,2) and (4,3).
- Also delete the garbled sentence "Beyond those points it shares no solver or implementation with the shipped code beyond those points".

**F7 (minor) — §9, "Independent recomputation".**
- "The quadric was rebuilt … in other coordinates, without the model of Section 2" is overstated. `spectrum_from_points.py` uses the same form $Q_N+a^2+ab+\delta b^2$ with interleaved coordinates. Its default $P=(0,\dots,0,1,0)$ gives $P^\perp=\{b=0\}=\Pi$, the same hyperplane as the model.
- Only the two `alt=1` runs use a different section.
- Fix: say so.

**F8 (minor) — §9 / §11.5, supplement errata.**
- The shipped `exactq4.py` tests $|S_4|+65I$ for $N=2$ while printing "+17 I" (REPRO, SUPPLEMENT_ERRATA §11).
- The `sat3fast_q2.py` docstring describes the $q=4$/5-adic case.
- The paper's verification sections omit both errata.
- Fix: mention them in §11.5.

**F9 (minor) — §9 last paragraph versus §11.2.**
- §9 says the independent program confirms the spectrum "for the six pairs". §11.2 and the log list seven pairs, including (4,3).
- Fix: harmonise the two sections.

**F10 (informational) — SCOUT.md §1.**
- Row C11 is still headed "Lemma 3.1 (T, T_s tori)", the stale label that the GATE concordance says was corrected.
- GATE C10/C11 still list `nbr_sum` and `act_bijective` as Lean support for the row sums and for Lemma 4.2, contrary to §8.
- Fix: correct these rows.

**F11 (informational) — §8.**
- `mul_mem_T` is cited as a formal result but is not among the 47 `#print axioms` checks; it is covered only by the 423-constant sweep.
- Fix: say so, or add it to `Check.lean`.

Other categories:
- **Mathematics:** checked Proposition 2.1 (the $g_0/g_1$ flag count), Lemma 2.3, Lemma 3.1(3), Lemmas 4.1–4.2, Lemma 5.1, Proposition 5.2 (signs, cancellation of $\psi(r^2\delta)$, factor $1/q$), Proposition 5.3, Remark 6.2, the traces of $P$ and $P_s$, the Theorem 1.7 multiplicities including $q=2$, Proposition 6.3 (the norm $\nu$, freeness, dimension), Remark 6.4, Proposition 7.1, Lemma 7.2, Theorem 7.3, Proposition 7.4, and the cases $N=1$, $N=2$; no issue beyond F1–F2.
- **Battery numbers:** checked §11.3 against the battery report (383/385 killed; 98+87=185 probed; 112 certified + 23 unresolved + 50 stmt-invalid = 185; 178 needed in ablation; 18/20 in the bridge inventory) and against the gate and tamper logs; no issue.
- **Prior art:** checked §12 scope against the gate verdict rows and the attributions to [BL], [CP], [PW] and [BNS]; no issue.
- **Presentation:** checked the abstract (no citations, no display formulas), the references and the numbering; the Theorem 1.6 / Proposition 5.2 duplication is disclosed; no further issue.