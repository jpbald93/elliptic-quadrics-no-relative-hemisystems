#!/usr/bin/env python3
import json, os, time, urllib.request, sys
ROOT='/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperRelHemi/reviews'
rnd = sys.argv[1] if len(sys.argv) > 1 else 'r1'
cfg=json.load(open(os.path.expanduser('~/.config/opencode/opencode.json')))
o=cfg['provider']['genspark-gemini-proxy']['options']
prompt=open(f'{ROOT}/prompt_full_{rnd}.txt').read()
out_path=f'{ROOT}/REVIEW_FULL_{rnd.upper()}_ARGON.md'
url='https://www.genspark.ai/api/llm_proxy/gemini/v1beta/models/gemini-4-argon:generateContent'
body={"contents":[{"role":"user","parts":[{"text":prompt}]}],
      "generationConfig":{"maxOutputTokens":32000,"thinkingConfig":{"thinkingBudget":8192}}}
t0=time.time()
req=urllib.request.Request(url, data=json.dumps(body).encode(),
    headers={'x-goog-api-key':o['apiKey'],'Content-Type':'application/json'})
r=urllib.request.urlopen(req, timeout=2400)
j=json.loads(r.read().decode())
text=''
for c in j.get('candidates',[]):
    for p in c.get('content',{}).get('parts',[]):
        text+=p.get('text') or ''
    print('finishReason', c.get('finishReason'), flush=True)
open(out_path,'w').write(text)
open(f'{ROOT}/disp_argon_{rnd}_time.txt','w').write(f"start {time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime(t0))} end {time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())} chars {len(text)} secs {round(time.time()-t0)}\n")
print('chars', len(text), 'in', round(time.time()-t0), 's')
