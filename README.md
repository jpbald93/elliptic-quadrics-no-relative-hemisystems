# PaperRelHemi deposit

*Elliptic quadrics Q⁻(4n−1,q) have no relative hemisystems, with a Lean 4 core* (house format of the
author's Draft v4 of 29 December 2026; final text r7 pinned in `records/frozen_revision_r7.txt` — r4
applied the round-3 review fixes, r5 the verification paragraph reporting the layer-13 redo on r3, r6
the round-3 Astra points that were still open plus the three layer-13 ambiguity wording fixes, and r7
the round-4 full review by `claude-fable-5-2` of the r6 text (21 findings, all dispositioned; Corollary 7.6
added; §12 claim wording revised; no other statement's mathematical content changed); prior-art gate
26 rows, decision GO; Lean core `lean/` pinned at commit `49bc185b28e961eade1435813016d40bda7e8228`).

* `PAPER.md`, `paper.pdf`, `paper.tex` — the paper and its LaTeX source.
* `GATE.md`, `SCOUT.md`, `scout_raw/` — the stage-0 prior-art gate (25 claim rows, GO) and the dated
  search log with raw responses.
* `lean/` — the Lean 4 project `relHemi` (Lean 4.25.0, Mathlib v4.25.0): the author's 13 modules
  `RelHemi/{Basic,Split,Count,Seidel,Quadric,Incidence}.lean`, `RelHemi/Q/{Field,Mixed,Torus,Main,Geometry,Even,Final}.lean`,
  root files `RelHemi.lean`, `Check.lean`, the layer-10 module `RelHemi/Bridge.lean`, `gate.sh`
  (89 REQUIRED declarations), `tests/tamper.sh` (8 planted defects), `lakefile.toml`,
  `lake-manifest.json`, `lean-toolchain`. Build with `lake build RelHemi`; check with `bash gate.sh` and
  `bash tests/tamper.sh`; kernel axioms with `lake env lean Check.lean`.
* `records/lean_gate/`, `records/lean_battery/` — the gate log and the layers 1–9 battery report on the
  pinned commit; `records/lean_statements_full.txt` (`#check @` output of the 47 + 42 declarations),
  `records/lean_check.txt` (the author's `Check.lean` output).
* `STATEMENT_SHEET.md` — the numbered statements, their status and the Lean declarations.
* `REPRO.md`, `records/repro/` — reproduction record: checksums, the three-machine logs (`mA_out`,
  `mB_out`, `mC_out`), the comparison (`compare_outputs.py`), the separately written programme
  (`independent/indep_relhemi.py`), the exact certification of the two 4032-vertex cases
  (`independent/exact_spectrum_4032.py`), the GAP-replacement HNF kernel (`vn_repro.py`), the drivers.
* `NUMBERS.md` — provenance of the numbers in the paper.
* `LAYER13_BLIND.md`, `layer13/` — blind restatement redone on the r3 text (`blind_text_r3.md`,
  `BLIND_RESTATEMENT_R3_ASTRA.raw.md`, three ambiguity notes dispositioned and applied in r6: Remarks 6.2 and 6.4); the r1 run is kept as
  history. The r7 text adds Corollary 7.6 and revises three numbered items after r3 (none in the blind text). Stage 6 is
  the blind Lean restatement of the formalised statements (r3 draft, not type-checked).
* `LAYER14.md`, `LAYER15_CLAIMS.md` — restatement audit and claim-by-claim table from the gate.
* `REVIEW_TRIAGE.md`, `reviews/` — four automated reviewer families with the same full remit, dispatched
  concurrently on frozen revisions; reports, prompts, logs and the disposition of every finding.
* `SUPPLEMENT_ERRATA.md` — notes on the author's verbatim supplement.
* `supplement/` — the author's zip as received (sha256 `9e3056fc…`), its PDF, and an unpacked copy.
* `scripts/` — the house format checker and build script, and the gate checker.
* `namecheck.py`, `verify.sh`, `PIN.md` — anchor checks, the self-check, and the pins.
