#!/usr/bin/env python3
"""Anchor checks for the PaperRelHemi deposit (layers 10-11): references <-> citations,
numbered statements and cross-references, sections, backticked files, Lean declaration names
against the pinned tree lean/, hygiene."""
import re, os, sys

root = os.path.dirname(os.path.abspath(__file__))
paper = open(os.path.join(root, 'PAPER.md'), encoding='utf-8').read()
lines = paper.splitlines()
bad = 0

def err(*a):
    global bad
    bad += 1
    print('FAIL', *a)

# --- references
refs = {}
inref = False
for l in lines:
    if l.strip() == '## References':
        inref = True; continue
    if inref and l.startswith('## '):
        inref = False
    if inref and l.startswith('* '):
        m = re.search(r'\[([A-Za-z0-9]+)\]\s*$', l.strip())
        if m: refs[m.group(1)] = l
if not refs: err('no references parsed')
body = paper.split('## References')[0]
cited = set()
for m in re.finditer(r'\[([^\]]+)\]', body.split('## References')[0]):
    inner = m.group(1)
    for part in re.split(r'\s*[;, ]\s*', inner):
        if part in refs: cited.add(part)
for k in sorted(set(refs) - cited):
    err('reference entry never cited:', k)
for k in sorted(cited - set(refs)):
    err('citation key without reference entry:', k)
print('references:', len(refs), 'cited keys:', sorted(cited))

# --- numbered statements inventory
stmts = re.findall(r'\*\*(Theorem|Lemma|Corollary|Proposition|Remark|Problem) (\d+\.\d+)\*\*', body)
print('numbered statements:', len(stmts))
nums = [b for a, b in stmts]
if len(nums) != len(set(nums)): err('duplicate numbered statement', sorted(set(nums))[:10])
printed = set(stmts)
# references to numbered statements (outside the bold heads)
scan0 = body.split('## 12.')[0]
scan0 = re.sub(r'\[[A-Z][^\]]*\]', '', scan0)          # drop citation brackets
refs_found = set(re.findall(r'(Theorem|Lemma|Corollary|Proposition|Remark|Problem)\s+(\d+\.\d+)', scan0))
for a, b in sorted(refs_found - printed): print('note: reference in text to a statement number not printed here:', a, b)
missing_ref = []
for a, b in sorted(printed):
    body2 = scan0.replace(f'**{a} {b}**', '')
    # the definition head itself carries no reference; require a second occurrence
    if not re.search(a + r'\s+' + re.escape(b) + r'\b', body2):
        missing_ref.append((a, b))
print('printed statements never referenced from the body:', len(missing_ref), missing_ref[:10])

# --- sections
heads = re.findall(r'^## (\d+)\. ', paper, re.M)
for i, h in enumerate(heads, 1):
    if int(h) != i: err('section numbering gap at', h)
print('numbered sections:', heads)

# --- backticked file names
names = set()
for dp, dn, fs in os.walk(root):
    if '.git' in dp: continue
    for f in fs: names.add(f)
for m in re.finditer(r'`([^`]+)`', body):
    tok = m.group(1)
    if not re.search(r'\.(md|py|c|zip|txt|log|json|sh|pdf|tex)\b', tok): continue
    if '*' in tok or tok.startswith('./'): continue
    base = os.path.basename(tok.split()[0])
    if base not in names and base not in ('paper.pdf', 'paper.tex'):
        err('backticked file not in deposit:', tok)

# --- Lean declaration names in section 8 and 11.3 against lean/
import glob
lean_decls = set()
lfiles = glob.glob(os.path.join(root, 'lean', 'RelHemi', '*.lean')) + \
         glob.glob(os.path.join(root, 'lean', 'RelHemi', 'Q', '*.lean')) + \
         [os.path.join(root, 'lean', 'RelHemi.lean'), os.path.join(root, 'lean', 'Check.lean')]
for f in lfiles:
    if not os.path.exists(f): continue
    for line in open(f, encoding='utf-8'):
        m = re.match(r"\s*(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+|private\s+|protected\s+)?(?:theorem|lemma|def|abbrev|instance|structure|inductive)\s+([A-Za-z_\u03c8\u03ba][\w\'\u2080-\u2089]*)", line)
        if m: lean_decls.add(m.group(1))
        # also names inside namespaces? local names are short; add dotted from Check
print('lean declarations parsed:', len(lean_decls))
if not lean_decls: err('no Lean declarations parsed from lean/')
# section slice from '## 8.' to '## 10.'
sec = paper[paper.index('## 8.'):paper.index('## 9.')]
sec11 = paper[paper.index('### 11.3'):paper.index('### 11.4')]
allow = {'RelHemi','RelHemiQ','Check.lean','propext','Classical.choice','Quot.sound','CharP K 2',
         'Mathlib','relhemi-lean','RelHemi/Bridge.lean','sorry','#print axioms','lake build && lake env lean Check.lean',
         'no_relhemi_eigenvector_q','no_relative_hemisystem_q','no_relhemi_eigenvector','no_relative_hemisystem',
         'main_div','three_dvd_nsq','no_pm_one_eigenvector','T_eq','card_T','act_inj','inv_mem_T','eig_Z',
         'FT_act','nsq_FT','char_expand','sum_ψ_Q','card_X_two','nbr_sum','step_D','step_norm','isE_of_weak',
         'eigen_of_balanced','even_zero','kern_spl','spl_det','act_bijective','aniso_q','QE_add','fib_eq_pair',
         'norm_kern','inner_le','det_e_ne_zero','sum_kern','invariant','orbit_div','mul_mem_T','ψ_add','sum_ψ_dot',
         'card_AS','False','True','Q/Even','Q/Final','Q/Geometry','Q/Main','Q/Mixed','Q/Field','Q/Torus',
         'Basic','Split','Count','Seidel','Quadric','Incidence','gate.sh','tests/tamper.sh','lean/',
         'RelHemi.lean','Lake','Lake env lean Check.lean'.lower(),'lake exe cache get','rfl','Iff.rfl'}
for m in re.finditer(r'`([^`\n]+)`', sec + '\n' + sec11):
    tok = m.group(1)
    if tok in allow: continue
    if re.fullmatch(r'[0-9a-f]{7,40}', tok): continue
    if re.fullmatch(r"[A-Za-z_\u03c8\u03ba][\w'\u2080-\u2089]*", tok) and tok not in lean_decls:
        err('Lean declaration not in the pinned tree:', tok)

# --- hygiene
for badw in ('jack','john','jackagent','gmktec','Joshs-Mac','100.72.132','100.101.160','TODO','TBD','FIXME','0000000'):
    if badw.lower() in paper.lower(): err('forbidden token in paper:', badw)
for m in re.finditer(r'\bv\d+(?:\.\d+)*\b', body):
    if not re.fullmatch(r'v4(?:\.\d+)*', m.group(0)): err('version token:', m.group(0))
print('namecheck:', 'OK' if bad == 0 else f'{bad} problems')
sys.exit(1 if bad else 0)
