#!/usr/bin/env python3
"""Build layer-13 blind text for PaperRelHemi: the mathematical part of PAPER.md (Abstract, Sections 1-7,
10), proofs, computations, Lean section, verification, prior art, limits, acknowledgements and references
removed; any sentence naming the formalisation removed."""
import re
text = open('work/PAPER_r3.md', encoding='utf-8').read()
lines = text.split('\n')
# Elliptic quadrics $$\mathcal{Q}^-(4n-1,q)$$ have no relative hemisystems
secs = re.split(r'(?m)^(## .*)$', text)
out = []
title = secs[0].split('\n\n')[0]
out.append(title)
keep_titles = ['## Abstract', '## 1. Introduction', '## 2. The model', '## 3. The Weil',
               '## 4. Two tori', '## 5. The two key', '## 6. Proofs', '## 7. The binary', '## 10. Further']
i = 1
while i < len(secs):
    head = secs[i]; body = secs[i+1] if i+1 < len(secs) else ''
    if any(head.startswith(k) for k in keep_titles):
        # strip proofs: drop from paragraph starting with *Proof until paragraph containing *q.e.d.*
        paras = body.split('\n\n')
        kept = []; inproof = False
        for p in paras:
            st = p.lstrip()
            if st.startswith('*Proof'):
                inproof = True
                if '*q.e.d.*' in p: inproof = False
                continue
            if inproof:
                if '*q.e.d.*' in p: inproof = False
                continue
            kept.append(p)
        body2 = '\n\n'.join(kept)
        out.append(head + body2)
    i += 2
blind = '\n'.join(out)
# Elliptic quadrics $$\mathcal{Q}^-(4n-1,q)$$ have no relative hemisystems
def clean(text):
    for bad in ['a Lean 4 core', 'with a Lean 4 core']:
        text = text.replace(bad, '')
    outl = []
    for para in text.split('\n\n'):
        if re.search(r'\b(Lean|Mathlib|formalised|formalisation|sorry)\b', para) and not para.startswith('$'):
            # drop sentences containing these words
            parts = re.split(r'(?<=[.!?])\s+', re.sub(r'\s*\n\s*', ' ', para))
            kept = [s for s in parts if not re.search(r'\b(Lean|Mathlib|formalised|formalisation|sorry)\b', s)]
            if kept: outl.append(' '.join(kept))
        else:
            outl.append(para)
    return '\n\n'.join(outl)
blind = clean(blind)
blind = re.sub(r'^# .*$', lambda m: '# Elliptic quadrics $\\mathcal{Q}^-(4n-1,q)$ have no relative hemisystems', blind, count=1, flags=re.M)
blind = blind.replace('the cardinality $|\\mathcal{O}|=q^N(q^N-1)$ and the valency $(q^N+1)(q^{N-1}-1)$ of `AdjQ`, and', '')
blind = re.sub(r'\n{3,}', '\n\n', blind)
open('layer13/blind_text_r3.md', 'w', encoding='utf-8').write(blind)
# Elliptic quadrics $$\mathcal{Q}^-(4n-1,q)$$ have no relative hemisystems
bad = re.findall(r'RelHemi\w*|no_relhemi\w*|main_div|three_dvd_nsq|eig_Z|char_expand|[A-Za-z]+\.lean|\bLean\b|Mathlib|sorry|GATE|SCOUT|REPRO|4ea35259|scout_raw|records/', blind)
print('blind chars', len(blind), 'words', len(blind.split()), 'leaks', len(bad), sorted(set(bad))[:10])
