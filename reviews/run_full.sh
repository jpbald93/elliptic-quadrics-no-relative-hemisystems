#!/bin/bash
cd "$(dirname "$0")"
D=../../tools/dispatch.py
R=${1:-r1}
RU=$(echo $R | tr a-z A-Z)
date -u +%FT%TZ > disp_start_${R}_time.txt
( python3 $D --model gpt-6.3-astra --effort high --prompt prompt_full_${R}.txt --out REVIEW_ASTRA63_${RU}.md --max-tokens 32000 > log_${R}_astra63.txt 2>&1; echo "astra $R rc=$? $(date -u +%FT%TZ)" >> status_${R}.txt ) &
( python3 $D --model claude-opus-5-5 --effort low --prompt prompt_full_${R}.txt --out REVIEW_OPUS55_${RU}.md --max-tokens 32000 > log_${R}_opus55.txt 2>&1; echo "opus $R rc=$? $(date -u +%FT%TZ)" >> status_${R}.txt ) &
( python3 $D --model claude-fable-5-2 --effort medium --prompt prompt_full_${R}.txt --out REVIEW_FABLE52_${RU}.md --max-tokens 128000 > log_${R}_fable52.txt 2>&1; echo "fable $R rc=$? $(date -u +%FT%TZ)" >> status_${R}.txt ) &
( python3 run_argon_full.py $R > log_${R}_argon.txt 2>&1; echo "argon $R rc=$? $(date -u +%FT%TZ)" >> status_${R}.txt ) &
wait
echo ${RU}_DONE
