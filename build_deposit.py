#!/usr/bin/env python3
"""Build PaperRelHemi-deposit from AFM/PaperRelHemi (with Lean core)."""
import os, shutil, hashlib, zipfile
# The public reviews folder carries referee reports, logs and triage only; reviewer briefs never ship.
import re as _re
_BRIEF_RE = _re.compile(r'^(prompt[^/]*\.(txt|sha256)|blind_prompt\.txt|PROMPT7B_OVERLAP\.txt|build_prompt[^/]*\.py|reviews_build_prompt[^/]*\.py|BRIEF\.txt)$')
def _is_review_brief(fn): return bool(_BRIEF_RE.match(fn))
def _write_review_note(dst):
    os.makedirs(dst, exist_ok=True)
    p = os.path.join(dst, 'README.md')
    if not os.path.exists(p):
        open(p, 'w', encoding='utf-8').write(
            "# Reviews\n\n"
            "The review of this paper was commissioned: the author provided the paper, and an independent referee review was commissioned for it.\n\n"
            "The referee reports from the review families are included in this folder, with the dispatch logs and timing records. "
            "The disposition of every finding is in `REVIEW_TRIAGE.md` at the repository root.\n\n"
            "The reviewer briefs are not archived in this repository.\n")
ROOT = '/home/work/.genteam/agents/agent_r7dvtqfv8ctz'
SRC = os.path.join(ROOT, 'AFM/PaperRelHemi')
D = os.path.join(SRC, 'deposit', 'PaperRelHemi-deposit')
if os.path.exists(D): shutil.rmtree(D)
os.makedirs(D)
FILES = ['PAPER.md', 'GATE.md', 'SCOUT.md', 'STATEMENT_SHEET.md', 'REVIEW_TRIAGE.md', 'REPRO.md',
         'NUMBERS.md', 'LAYER13_BLIND.md', 'LAYER14.md', 'LAYER15_CLAIMS.md', 'SUPPLEMENT_ERRATA.md',
         'PIN.md', 'README.md', 'namecheck.py', 'verify.sh', 'build_deposit.py',
         'README.md']
for f in FILES:
    p = os.path.join(SRC, f)
    if os.path.exists(p):
        os.makedirs(os.path.dirname(os.path.join(D, f)), exist_ok=True)
        shutil.copy2(p, os.path.join(D, f))
for f in ('paper.pdf', 'paper.tex'):
    shutil.copy2(os.path.join(SRC, f), os.path.join(D, f))

def copytree(src, dst, skip_names=(), skip_ext=('.pyc',)):
    for root, dirs, files in os.walk(src):
        dirs[:] = [d for d in dirs if d not in ('__pycache__', '.git', '.lake')]
        rel = os.path.relpath(root, src)
        t = os.path.join(dst, rel) if rel != '.' else dst
        os.makedirs(t, exist_ok=True)
        for fn in files:
            if _is_review_brief(fn): continue
            if fn in skip_names or fn.endswith(skip_ext): continue
            shutil.copy2(os.path.join(root, fn), os.path.join(t, fn))

copytree(os.path.join(SRC, 'scripts'), os.path.join(D, 'scripts'))
copytree(os.path.join(SRC, 'reviews'), os.path.join(D, 'reviews'))
_write_review_note(os.path.join(D, 'reviews'))
copytree(os.path.join(SRC, 'layer13'), os.path.join(D, 'layer13'))
copytree(os.path.join(SRC, 'records'), os.path.join(D, 'records'))
copytree(os.path.join(SRC, 'scout_raw'), os.path.join(D, 'scout_raw'))
copytree(os.path.join(SRC, 'lean'), os.path.join(D, 'lean'), skip_names=('Statements.lean',))
supd = os.path.join(D, 'supplement'); os.makedirs(supd, exist_ok=True)
shutil.copy2(os.path.join(SRC, 'input/relhemi-v4-supplement.zip'), os.path.join(supd, 'relhemi-v4-supplement.zip'))
shutil.copy2(os.path.join(SRC, 'input/relhemi-Q4n-1-q-paper-draft-v4.pdf'), os.path.join(supd, 'relhemi-Q4n-1-q-paper-draft-v4.pdf'))
shutil.copy2(os.path.join(SRC, 'input/relhemi-Q4n-1-q-paper-draft-v4.tex'), os.path.join(supd, 'relhemi-Q4n-1-q-paper-draft-v4.tex'))
shutil.copytree(os.path.join(SRC, 'input/supplement_unpack/relhemi-v4'), os.path.join(supd, 'relhemi-v4'))
shutil.copy2(os.path.join(ROOT, 'AFM/AI_USAGE_STATEMENT.md'), os.path.join(D, 'AI_USAGE_STATEMENT.md'))

def _sha(path): return hashlib.sha256(open(path, 'rb').read()).hexdigest()
pin = ['# PIN — PaperRelHemi', '',
 'The text is pinned in `records/frozen_revision_r7.txt`; the Lean core at commit `49bc185b28e961eade1435813016d40bda7e8228`.', '',
 '* `PAPER.md` sha256 `%s`' % _sha(os.path.join(D, 'PAPER.md')),
 '* `paper.pdf` sha256 `%s`' % _sha(os.path.join(D, 'paper.pdf')),
 '* `paper.tex` sha256 `%s`' % _sha(os.path.join(D, 'paper.tex')),
 '* author supplement `supplement/relhemi-v4-supplement.zip` sha256 `%s`' % _sha(os.path.join(supd, 'relhemi-v4-supplement.zip')),
 '* `records/frozen_revision_r7.txt` sha256 `%s`' % _sha(os.path.join(D, 'records/frozen_revision_r7.txt')),
 '* `lean/` commit `49bc185b28e961eade1435813016d40bda7e8228` (gate PASS 89 declarations; see `records/lean_gate/`).',
 '* the deposit is pinned by `SHA256SUMS` (all files except itself).', '']
open(os.path.join(D, 'PIN.md'), 'w').write('\n'.join(pin))

cp = os.path.join(D, 'scripts/check_paper_format.py')
if os.path.exists(cp):
    t = open(cp, encoding='utf-8').read()
    t = t.replace("default=os.environ.get(\n        'AFM_AI_STATEMENT', '/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/AI_USAGE_STATEMENT.md'))",
                  "default=os.environ.get(\n        'AFM_AI_STATEMENT', os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'AI_USAGE_STATEMENT.md')))")
    open(cp, 'w', encoding='utf-8').write(t)

h = []
for root, dirs, files in os.walk(D):
    for fn in sorted(files):
        if fn == 'SHA256SUMS': continue
        fp = os.path.join(root, fn)
        rel = './' + os.path.relpath(fp, D)
        h.append((hashlib.sha256(open(fp, 'rb').read()).hexdigest(), rel))
h.sort(key=lambda x: x[1])
open(os.path.join(D, 'SHA256SUMS'), 'w').write(''.join('%s  %s\n' % x for x in h))
zip_path = os.path.join(SRC, 'deposit', 'PaperRelHemi-deposit.zip')
if os.path.exists(zip_path): os.remove(zip_path)
z = zipfile.ZipFile(zip_path, 'w', zipfile.ZIP_DEFLATED, compresslevel=9)
for root, dirs, files in os.walk(D):
    for fn in sorted(files):
        fp = os.path.join(root, fn)
        z.write(fp, 'PaperRelHemi-deposit/' + os.path.relpath(fp, D))
z.close()
print('deposit files', len(h), 'zip bytes', os.path.getsize(zip_path))
print('zip sha256', hashlib.sha256(open(zip_path, 'rb').read()).hexdigest())
