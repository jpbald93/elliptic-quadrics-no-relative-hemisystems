#!/bin/bash
# tests/tamper.sh — eight planted statement defects for PaperRelHemi (RelHemi/RelHemiQ).
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log()  { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0
mutate() {
  local f="$1" old="$2" new="$3"
  cp "$f" "$f.bak"
  python3 - "$f" "$old" "$new" <<'PY'
import sys
f, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(f).read()
assert s.count(old) >= 1, "pattern not found: " + old[:60]
t = s.replace(old, new, 1)
assert t != s
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}
check() {
  local name="$1" f="$2" old="$3" new="$4"
  mutate "$f" "$old" "$new" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}
check card_AS_value RelHemi/Q/Field.lean 'lemma card_AS : 2 * (AS K).card = Fintype.card K := by' 'lemma card_AS : 2 * (AS K).card = Fintype.card K + 1 := by'
check card_T_value RelHemi/Q/Torus.lean 'lemma card_T (hc0 : ψ c0 = -1) : (T c0).card = Fintype.card K + 1 := by' 'lemma card_T (hc0 : ψ c0 = -1) : (T c0).card = Fintype.card K + 2 := by'
check main_div_mod RelHemi/Q/Main.lean '    ((Fintype.card K : ℤ) + 1) ∣ ∑ w, z w ^ 2 := by' '    ((Fintype.card K : ℤ) + 2) ∣ ∑ w, z w ^ 2 := by'
check no_eig_parity RelHemi/Q/Final.lean 'theorem no_relhemi_eigenvector_q (hN : Odd N) (hδ : ψ δ = -1) (σ : P K N → ℤ)' 'theorem no_relhemi_eigenvector_q (hN : Even N) (hδ : ψ δ = -1) (σ : P K N → ℤ)'
check no_hemisystem_half RelHemi/Incidence.lean '    (R : Finset (P N)) (hR : ∀ i, 2 * (G i ∩ R).card = (G i).card) : False := by' '    (R : Finset (P N)) (hR : ∀ i, 3 * (G i ∩ R).card = (G i).card) : False := by'
check inO_iff_value RelHemi/Quadric.lean 'lemma inO_iff {N : ℕ} (w : V N) (a b : ZMod 2) : inO ((w, a, b) : P N) ↔ Q w = 1 ∧ b = 1 := by' 'lemma inO_iff {N : ℕ} (w : V N) (a b : ZMod 2) : inO ((w, a, b) : P N) ↔ Q w = 1 ∧ b = 0 := by'
check three_dvd_nsq_value RelHemi/Split.lean 'theorem three_dvd_nsq : ∀ (N : ℕ) (f : V N → ℤ), IsE N f → (3 : ℤ) ∣ nsq f' 'theorem three_dvd_nsq : ∀ (N : ℕ) (f : V N → ℤ), IsE N f → (2 : ℤ) ∣ nsq f'
check eigen_of_balanced_coef RelHemi/Incidence.lean '    g0 * σ x + g1 * ∑ y ∈ S.filter (adj x), σ y = 0 := by' '    g0 * σ x + 2 * g1 * ∑ y ∈ S.filter (adj x), σ y = 0 := by'
if [ "$FAILED" -eq 0 ]; then
  echo "ALL 8 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
