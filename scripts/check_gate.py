#!/usr/bin/env python3
"""Check the stage-0 prior-art gate for one paper.

Usage:
    check_gate.py AFM/PaperX            # gate record valid?
    check_gate.py AFM/PaperX --lean     # also: no .lean file older than the gate

Exit 0 = pass, 1 = FAIL (blocking), 2 = usage error.

The gate record is AFM/<Paper>/GATE.md: flat YAML front matter + two tables
("Claim sheet" and "Verdicts"). No third-party YAML needed.
"""

import re
import sys
from datetime import datetime, timezone
from pathlib import Path

VERDICTS = {"EXISTS-FULL", "EXISTS-PARTIAL", "NONE-FOUND"}
DECISIONS = {"GO", "REFRAME", "STOP", "HOLD"}
REQUIRED_KEYS = [
    "paper",
    "gate_version",
    "claims_frozen_at",
    "prior_art_started_at",
    "prior_art_finished_at",
    "formalization_started_at",
    "decision",
]
EMPTY_LOCATORS = {"", "-", "--", "\u2014", "n/a", "none", "null"}


def fail(msgs, code, detail=""):
    msgs.append((code, detail))


def parse_ts(value):
    if value is None:
        return None
    v = value.strip().strip('"').strip("'")
    if v.lower() in ("null", "none", ""):
        return None
    v = v.replace("Z", "+00:00")
    try:
        dt = datetime.fromisoformat(v)
    except ValueError:
        return "BAD"
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=timezone.utc)
    return dt.astimezone(timezone.utc)


def parse_front_matter(text, msgs):
    if not text.startswith("---"):
        fail(msgs, "NO_FRONT_MATTER", "GATE.md must open with --- front matter")
        return {}
    end = text.find("\n---", 3)
    if end == -1:
        fail(msgs, "NO_FRONT_MATTER", "front matter is not closed with ---")
        return {}
    block = text[3:end].strip("\n")
    meta = {}
    for line in block.splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        m = re.match(r"^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$", line)
        if not m:
            continue
        meta[m.group(1)] = m.group(2).strip()
    return meta, text[end + 4 :]


def tables(body):
    """Return [(heading, header_cells, rows)] for every markdown table."""
    out = []
    heading = ""
    cur = None
    for raw in body.splitlines():
        line = raw.strip()
        if line.startswith("#"):
            heading = line.lstrip("# ").strip()
            cur = None
            continue
        if line.startswith("|") and line.endswith("|"):
            cells = [c.strip() for c in line.strip("|").split("|")]
            if all(re.fullmatch(r":?-{3,}:?", c) for c in cells):
                continue
            if cur is None:
                cur = {"heading": heading, "header": cells, "rows": []}
                out.append(cur)
            else:
                cur["rows"].append(cells)
        else:
            cur = None
    return out


def find_table(found, heading_kw, required_col):
    for t in found:
        cols = [c.lower() for c in t["header"]]
        if heading_kw.lower() in t["heading"].lower() and any(c.startswith(required_col) for c in cols):
            return t
    return None


def col_index(table, name):
    for i, c in enumerate(table["header"]):
        if c.lower() == name:
            return i
    for i, c in enumerate(table["header"]):
        if c.lower().startswith(name):
            return i
    return None


def rows_by_id(table):
    idx = col_index(table, "id")
    if idx is None:
        return {}
    out = {}
    for r in table["rows"]:
        if idx < len(r):
            key = r[idx].strip("` ").upper()
            if key:
                out[key] = r
    return out


def main(argv):
    args = [a for a in argv[1:] if not a.startswith("--")]
    check_lean = "--lean" in argv
    if len(args) != 1:
        print(__doc__)
        return 2
    paper_dir = Path(args[0])
    gate = paper_dir / "GATE.md"
    msgs = []

    if not gate.exists():
        fail(msgs, "GATE_MISSING", f"{gate} does not exist — no formalization may start")
        report(msgs, paper_dir, None)
        return 1

    text = gate.read_text(encoding="utf-8")
    parsed = parse_front_matter(text, msgs)
    meta, body = ({}, text) if isinstance(parsed, dict) and not parsed else parsed

    for k in REQUIRED_KEYS:
        if k not in meta:
            fail(msgs, "FIELD_MISSING", k)

    decision = meta.get("decision", "").strip().strip('"').upper()
    if decision and decision not in DECISIONS:
        fail(msgs, "DECISION_INVALID", decision)

    ts = {}
    for k in ("claims_frozen_at", "prior_art_started_at", "prior_art_finished_at", "formalization_started_at"):
        ts[k] = parse_ts(meta.get(k))
        if ts[k] == "BAD":
            fail(msgs, "TIMESTAMP_INVALID", f"{k}={meta.get(k)}")
    if "BAD" in ts.values():
        ts = {k: (v if v == "BAD" else None) for k, v in ts.items()}

    cf, ps, pf, fs = (ts.get(k) for k in ("claims_frozen_at", "prior_art_started_at",
                                          "prior_art_finished_at", "formalization_started_at"))
    if isinstance(cf, datetime) and isinstance(ps, datetime) and ps < cf:
        fail(msgs, "GATE_STARTED_BEFORE_SHEET_FROZEN", "prior_art_started_at < claims_frozen_at")
    if isinstance(ps, datetime) and isinstance(pf, datetime) and pf < ps:
        fail(msgs, "GATE_FINISH_BEFORE_START", "prior_art_finished_at < prior_art_started_at")
    if isinstance(fs, datetime) and isinstance(pf, datetime) and fs < pf:
        fail(msgs, "FORMALIZATION_PREDATES_GATE", "formalization_started_at < prior_art_finished_at")
    if decision in ("GO", "REFRAME") and pf is None:
        fail(msgs, "GATE_UNFINISHED", f"decision {decision} with prior_art_finished_at null")

    found = tables(body)
    sheet = find_table(found, "claim sheet", "claim")
    verdicts = find_table(found, "verdict", "verdict")
    if sheet is None:
        fail(msgs, "CLAIM_SHEET_MISSING", "no 'Claim sheet' table with a claim column")
        sheet_ids = set()
    else:
        sheet_ids = set(rows_by_id(sheet))

    verdict_rows = {}
    if verdicts is None:
        fail(msgs, "VERDICTS_MISSING", "no 'Verdicts' table with a verdict column")
    else:
        verdict_rows = rows_by_id(verdicts)
        if not verdict_rows:
            fail(msgs, "VERDICTS_EMPTY", "the verdict table has no claim rows")
        v_idx = col_index(verdicts, "verdict")
        l_idx = col_index(verdicts, "locator")
        for cid, row in verdict_rows.items():
            v = row[v_idx].strip("` ").upper() if v_idx is not None and v_idx < len(row) else ""
            if v not in VERDICTS:
                fail(msgs, "VERDICT_INVALID", f"{cid}: {v or '(empty)'}")
                continue
            if v != "NONE-FOUND":
                loc = row[l_idx].strip("` ") if l_idx is not None and l_idx < len(row) else ""
                if loc.lower() in EMPTY_LOCATORS:
                    fail(msgs, "LOCATOR_MISSING", f"{cid}: {v} needs a locator")
        if sheet_ids:
            for missing in sorted(sheet_ids - set(verdict_rows)):
                fail(msgs, "CLAIM_UNCHECKED", f"{missing} is in the sheet but has no verdict row")
            for extra in sorted(set(verdict_rows) - sheet_ids):
                fail(msgs, "VERDICT_WITHOUT_CLAIM", f"{extra} has a verdict but is not in the frozen sheet")

    full = [cid for cid, row in verdict_rows.items()
            if col_index(verdicts, "verdict") is not None
            and col_index(verdicts, "verdict") < len(row)
            and row[col_index(verdicts, "verdict")].strip("` ").upper() == "EXISTS-FULL"]
    if full and decision in ("GO", "HOLD", ""):
        fail(msgs, "EXISTS_FULL_WITH_GO",
             f"{', '.join(sorted(full))}: EXISTS-FULL forces REFRAME or STOP")

    lean_files = []
    if check_lean:
        lean_files = sorted(paper_dir.rglob("*.lean"))
        if lean_files and isinstance(pf, datetime):
            early = [p for p in lean_files if datetime.fromtimestamp(p.stat().st_mtime, timezone.utc) < pf]
            if early:
                fail(msgs, "LEAN_PREDATES_GATE",
                     f"{early[0].relative_to(paper_dir)} is older than the gate finish")
        if lean_files and fs is None:
            fail(msgs, "FORMALIZATION_UNRECORDED",
                 f"{len(lean_files)} .lean file(s) exist but formalization_started_at is null")

    report(msgs, paper_dir, {"decision": decision, "claims": len(sheet_ids),
                             "verdicts": len(verdict_rows), "lean_files": len(lean_files)})
    return 1 if msgs else 0


def report(msgs, paper_dir, info):
    print(f"gate: {paper_dir}/GATE.md")
    if info:
        print(f"  decision={info['decision'] or '?'} claims={info['claims']} "
              f"verdicts={info['verdicts']} lean_files={info['lean_files']}")
    if not msgs:
        print("GATE PASS — formalization may start.")
        return
    for code, detail in msgs:
        print(f"GATE FAIL  {code}: {detail}")


if __name__ == "__main__":
    sys.exit(main(sys.argv))
