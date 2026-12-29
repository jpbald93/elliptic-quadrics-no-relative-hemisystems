# Standard generative-AI usage statement (AFM)

Canonical wording for every AFM paper, sized to the level of AI involvement the series
already declares (Papers B–M, Conics, TriangleSimplex, Casey–Fuss, Baranyai). Generic:
no product, vendor or model names (standing policy). Reuse verbatim; vary only by the
optional clauses below, never by weakening or inflating what it says.

## Standard text (paper section "Acknowledgements and use of AI")

A large-language-model AI assistant was used to write the Lean proofs and the Python
checking scripts, to run the prior-art searches, the numerical checks and the verification
battery, and to draft this paper. The research idea, the choice of problem and the
direction of the work were the author's, and the assistant worked under the author's
direction throughout. The author reviewed the paper, checked each numbered statement
against its informal counterpart by hand, and takes responsibility for all content. Every
formalised statement is checked by the Lean kernel; where a numbered result has no Lean
formalisation, the paper says so in its verification section.

LaTeX:

```latex
\section*{Acknowledgements and use of AI}
A large-language-model AI assistant was used to write the Lean proofs and the Python
checking scripts, to run the prior-art searches, the numerical checks and the verification
battery, and to draft this paper. The research idea, the choice of problem and the
direction of the work were the author's, and the assistant worked under the author's
direction throughout. The author reviewed the paper, checked each numbered statement
against its informal counterpart by hand, and takes responsibility for all content. Every
formalised statement is checked by the Lean kernel; where a numbered result has no Lean
formalisation, the paper says so in its verification section.
```

**Current standard, 2026-12-03** (Josh: the idea is his, the AI worked under his
direction) — every new AFM paper uses the paragraph above.

**Use the authorship sentence only where it is literally true** — the problem and the
direction were Josh's, not suggested by the model. Papers published before 2026-12-03
(Papers B–M, L, K, N, R2Q, Paper A, the restyled series) keep the earlier wording until
they are reissued: "A large-language-model AI assistant was used to … and to draft this
paper. The author directed the work, reviewed the paper and checked each numbered
statement against its informal counterpart by hand. Every proof is checked by the Lean
kernel, and the author takes responsibility for all content."

## Condensed form (submission systems, forms, abstracts)

Generative AI was used to write the Lean proof scripts, to run the computational and
literature checks, and to draft and revise the manuscript. The idea, the problem and the
direction of the work were the author's, and the AI worked under the author's direction;
the author has checked the statements by hand, every formalised statement is checked by the
Lean kernel, and the author is responsible for all content.

## Scope variant — a paper whose numbered results are not all formalised

Keep the standard text and swap only its last sentence for the paper's own counts, stating
plainly which theorems are kernel-checked and that the remaining numbered results rest on
prose and computation and have no Lean counterpart (Paper A §7, published 2026-12-02, is
the worked example). Do not keep "Every formalised statement is checked" followed by a
list of results that were not formalised.

## Optional clauses — add only when the fact is true of this paper

1. **Cross-model checking** (Papers G, H, I): after "...and to draft this paper" insert
   `; parts of the checking were done by a different model from the one that wrote the proofs`.
2. **AI-written Layer 14/15 material** (Baranyai, Cayley–Bacharach, Conics,
   TriangleSimplex, Casey–Fuss): append
   `The Layer-14 and Layer-15 material of Section~\ref{sec:l1415} — the classical statements, the Lean versions written from them without access to the code or to this paper, the restatements and the comparison — was produced by AI agents and has not been checked by hand.`
   If the classical statements were collected by a writer whose literature reading is
   unchecked, say so, as Conics does.
3. **Statements fixed in advance** (Paper L, Paper M): insert
   `The statements were fixed before any proof was attempted.`
   This is the load-bearing distinction between a proof assistant being aimed at a fixed
   target and a model choosing the mathematics; include it whenever it is literally true.
4. **Long-form variant** (Paper L §4.4, Paper M "Note on authorship and tool use"): keep
   the same claims but split by object — proof scripts / any non-author argument / prose —
   each saying what the author did with it. Do not add claims the short form lacks.

## Rules

- **No model or product names.** If a venue asks for tool names and versions, answer in
  that venue's own field, not in the paper text; keep the paper generic.
- **The hand-check sentence is a factual claim, not a courtesy.** Include it only after
  the check has actually been done, and say what was checked (which table, which
  statements). Where it has not been done, drop the clause; do not soften it into
  "reviewed".
- **No AI is listed as an author**, and the statement must not imply it.
- **The authorship sentence is a factual claim too.** "The research idea, the choice of
  problem and the direction of the work were the author's" is written only where the topic
  came from Josh, not from a model or a scout. Where a scout or a model proposed the topic,
  say which choice was his. It never means the AI did the mathematics unaided.
- **"Reviewed the paper" ≠ "checked the mathematics".** If the author read the text but
  did not check statements against their informal counterparts, the statement must not
  collapse the two.
- Scope honesty: the kernel checks proof terms only. Every statement about prose,
  bibliography, novelty or informal correspondence is the author's, and the paper's
  limitations section carries it.
- Keep it short. The 237-word versions were cut to ~90 on Josh's instruction ("way too
  much detail, keep it vague"); detail belongs in the companion's verification section.

Source: Josh's request, target=@dm:ch_dm_66f390589f07cd0b5334 comet_message_id=12972745
date=2026-11-28 sender=human:b6ba674e-2ef4-4c87-901a-1771e2421129 (Josh Bald);
wording derived from the §"Acknowledgements and use of AI" sections of AFM Papers B–M,
Conics, TriangleSimplex, Casey–Fuss and Baranyai.
