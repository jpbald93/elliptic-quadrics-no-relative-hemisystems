#!/usr/bin/env python3
"""Compare the PaperRelHemi reproduction outputs across the three machines and with the shipped logs."""
import os, re, glob, sys
base = os.path.dirname(os.path.abspath(__file__))
ship = os.path.join(base, '..', '..', 'input', 'supplement_unpack', 'relhemi-v4', 'logs')
def norm(t):
    t = re.sub(r'\(\d+\.\d+s\)', '(Xs)', t)
    t = re.sub(r'\s+', ' ', t).strip()
    return t
def logs(d): return sorted(os.path.basename(p) for p in glob.glob(os.path.join(base, d, '*.log')))
ma, mb, mc = 'mA_out', 'mB_out', 'mC_out'
fa, fb, fc = logs(ma), logs(mb), logs(mc)
mism = []
for f in sorted(set(fa) & set(fb) & set(fc)):
    if f in ('relhemi_2_3.log', 'relhemi_2_4.log', 'vn_repro.log', 'splitcheck.log'):
        def clean(p):
            return ''.join(l for l in open(p) if not any(k in l for k in ('SyntaxWarning', 'invalid escape', 'P^perp', 'Relative hemisystems of Q^-', 'parabolic hyperplane section')))
        a, b, c = [norm(clean(os.path.join(base, d, f))) for d in (ma, mb, mc)]
    elif f.startswith('solve_rel'):
        a, b, c = [(norm(re.sub(r'\d+\.\d+s', 'Xs', open(os.path.join(base, d, f)).read()))) for d in (ma, mb, mc)]
    else:
        a, b, c = [norm(open(os.path.join(base, d, f)).read()) for d in (ma, mb, mc)]
    if not (a == b == c):
        mism.append(f)
print('compared logs:', len(set(fa) & set(fb) & set(fc)), '| mismatches (after normalisation):', mism)
# shipped log line presence in the local machine (mA_out)
def find(d, key):
    p = os.path.join(base, d, key)
    return open(p).read() if os.path.exists(p) else ''
ma_txt = {}
for key in ('torus_1_2','torus_1_3','torus_2_2','torus_2_3','torus_3_2','even_1_3','even_2_2','even_2_3','even_3_2',
            'gen_counts_q2','new_checks','new_checks_inter','direct_check_2','direct_check_4','relhemi_2_3','relhemi_2_4',
            'solve_rel_2_3','solve_rel_2_4','buildq4_2','exactq4_2','exactq4_3','sat5fast_2','sat5fast_3','defcheck_q4',
            'posctl','splitcheck','vn_repro'):
    ma_txt[key] = norm(find(ma, key+'.log'))
ma_txt['spectrum'] = norm(''.join(find(ma, 'spectrum_%s.log' % s) for s in ('120','130','131','140','220','221','150','320')))
ma_txt['even_construction'] = norm(''.join(find(ma, 'even_construction_%d.log' % n) for n in (2,4,6)))
ma_txt['mkmat'] = norm(''.join(find(ma, 'mkmat_%d.log' % m) for m in (2,3,4,5)))
ma_txt['sat3fast_q2'] = norm(''.join(find(ma, 'sat3fast_q2_%d.log' % m) for m in (3,4,5)))
shipped = {
 'torus_1_2':'general_q/log_torus_q2N2.txt','torus_1_3':'general_q/log_torus_q2N3.txt','torus_2_2':'general_q/log_torus_q4N2.txt',
 'torus_2_3':'general_q/log_torus_q4N3.txt','torus_3_2':'general_q/log_torus_q8N2.txt','even_1_3':'general_q/log_even_q2N3.txt',
 'even_2_2':'general_q/log_even_q4N2.txt','even_2_3':'general_q/log_even_q4N3.txt','even_3_2':'general_q/log_even_q8N2.txt',
 'gen_counts_q2':'general_q/log_gen_counts_q2N3.txt','new_checks':'v4_checks/new_checks.log','new_checks_inter':'v4_checks/intersections_q2N4.log',
 'spectrum':'v4_checks/spectrum_from_points.log','direct_check_2':'q2_and_q4_v1/direct_check_N2.log','direct_check_4':'q2_and_q4_v1/direct_check_N4.log',
 'even_construction':'q2_and_q4_v1/even_construction.log','relhemi_2_3':'q2_and_q4_v1/relhemi_2_3.log','relhemi_2_4':'q2_and_q4_v1/relhemi_2_4.log',
 'solve_rel_2_3':'q2_and_q4_v1/solve_rel_2_3.log','solve_rel_2_4':'q2_and_q4_v1/solve_rel_2_4.log','splitcheck':'q2_and_q4_v1/splitcheck.log',
 'buildq4_2':'q2_and_q4_v1/q4_build_N2.log','exactq4_2':'q2_and_q4_v1/q4_exact_N2.log','exactq4_3':'q2_and_q4_v1/q4_exact_N3.log',
 'sat5fast_2':'q2_and_q4_v1/q4_sat5_N2.log','sat5fast_3':'q2_and_q4_v1/q4_sat5_N3.log','defcheck_q4':'q2_and_q4_v1/q4_defcheck_N2.log',
 'posctl':'q2_and_q4_v1/relhemi.py','mkmat':'q2_and_q4_v1/mkmat.log','sat3fast_q2':'q2_and_q4_v1/q2_padic_crosscheck.log',
}
miss = []
WARN_NORM = lambda x: norm(re.sub(r'/\S*relhemi-q2/code/relhemi.py:3: SyntaxWarning.*', '', x))
WRAP = {'new_checks','new_checks_inter','spectrum','relhemi_2_3','relhemi_2_4','splitcheck','vn_repro','even_construction','direct_check_4'}
for key, rel in shipped.items():
    if key == 'posctl': continue
    st = open(os.path.join(ship, rel)).read()
    stn = WARN_NORM(st)
    t = ma_txt[key]
    if key in ('solve_rel_2_3','solve_rel_2_4'):
        t = re.sub(r'\d+\.\d+s', 'Xs', t)
        stn = re.sub(r'\d+\.\d+s', 'Xs', stn)
    if key in WRAP:
        from collections import Counter
        if key in ('relhemi_2_3','relhemi_2_4'):
            F = ('SyntaxWarning','invalid escape','P^perp','parabolic hyperplane section','Relative hemisystems of Q^-')
            stn = '\n'.join(l for l in stn.splitlines() if not any(k in l for k in F))
            t = '\n'.join(l for l in t.splitlines() if not any(k in l for k in F))
        c1 = Counter(stn.split()); c2 = Counter(t.split())
        if c1 != c2: miss.append((key, 'token multiset differs: '+str(dict((c1-c2) or (c2-c1)))[:120]))
    else:
        for line in stn.splitlines():
            ln = norm(line)
            if ln and ln not in t: miss.append((key, line[:80]))
print('shipped log lines missing from the local machine (mA_out):', miss if miss else 'none')
print('COMPARE_OK' if not mism and not miss else 'COMPARE_FAIL')
