#!/bin/bash
set -e
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS | tail -2
python3 namecheck.py
python3 scripts/check_paper_format.py PAPER.md --final --pdf paper.pdf --canonical AI_USAGE_STATEMENT.md --lean-tree lean | tail -3
python3 scripts/check_gate.py . | tail -2
echo VERIFY-OK
