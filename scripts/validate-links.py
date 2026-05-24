#!/usr/bin/env python3
"""
Validate that all xref href and topicref href attributes in DITA files
resolve to existing files relative to the source file's directory.
Exits with code 1 if any broken references are found.
"""

import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).parent.parent
DITA_DIR = ROOT / "dita"

HREF_RE = re.compile(r'\bhref="([^"#][^"]*?\.dita[^"]*?)"')

failures = []
checked = 0


def resolve(source_file: Path, href: str) -> Path:
    # Strip fragment identifier (#anchor)
    href_path = href.split("#")[0]
    return (source_file.parent / href_path).resolve()


for dita_file in sorted(DITA_DIR.rglob("*.dita")) + sorted(DITA_DIR.rglob("*.ditamap")):
    content = dita_file.read_text(encoding="utf-8")
    for match in HREF_RE.finditer(content):
        href = match.group(1)
        target = resolve(dita_file, href)
        checked += 1
        if not target.exists():
            rel_source = dita_file.relative_to(ROOT)
            failures.append(f"  {rel_source}: href=\"{href}\" -> {target} (NOT FOUND)")

if failures:
    print(f"BROKEN REFERENCES ({len(failures)} of {checked} checked):")
    for f in failures:
        print(f)
    sys.exit(1)
else:
    print(f"All {checked} cross-references resolve correctly.")
