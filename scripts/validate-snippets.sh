#!/usr/bin/env bash
# Extract shell code blocks from DITA codeblock elements and run shellcheck
# on each snippet. Skips snippets that begin with SQL, Python, YAML, or JSON
# (identified by leading keywords).
set -euo pipefail

if ! command -v shellcheck >/dev/null 2>&1; then
  echo "shellcheck not found — skipping snippet lint (install: brew install shellcheck)"
  exit 0
fi

TMPDIR_BASE=$(mktemp -d)
export TMPDIR_BASE
trap 'rm -rf "$TMPDIR_BASE"' EXIT

pass=0
skip=0
fail=0
total=0

# Extract text between <codeblock ...> and </codeblock>, write to temp files
python3 - <<'PYEOF'
import re, os, pathlib

root = pathlib.Path("dita")
out_dir = pathlib.Path(os.environ.get("TMPDIR_BASE", "/tmp/snippets"))
out_dir.mkdir(parents=True, exist_ok=True)

block_re = re.compile(r'<codeblock[^>]*>(.*?)</codeblock>', re.DOTALL)
idx = 0

for dita_file in sorted(root.rglob("*.dita")):
    text = dita_file.read_text(encoding="utf-8")
    for m in block_re.finditer(text):
        snippet = m.group(1).strip()
        # Unescape common XML entities
        snippet = snippet.replace("&lt;", "<").replace("&gt;", ">").replace("&amp;", "&")
        # Write each snippet to a numbered file
        out = out_dir / f"snippet_{idx:04d}.sh"
        out.write_text(snippet + "\n")
        idx += 1

print(f"Extracted {idx} snippets to {out_dir}")
PYEOF

SNIPPET_DIR="$TMPDIR_BASE"

# Non-shell leading patterns to skip
SKIP_PATTERNS=(
    'SELECT ' 'INSERT ' 'UPDATE ' 'DELETE ' 'CREATE ' 'VACUUM '    # SQL
    'EXPLAIN ' 'psql ' 'pg_restore ' 'pg_dump '                     # psql output
    'import ' 'from ' 'async def ' 'def '                           # Python
    '{"' '[{'                                                         # JSON
    'resource "' 'variable "' 'output "'                            # Terraform HCL
    '---' 'apiVersion:'                                              # YAML
    'Title:' 'Status:' 'Subject:'                                   # prose templates
    '# Each line'                                                    # comment-only
)

for snippet_file in "$SNIPPET_DIR"/snippet_*.sh; do
    total=$((total + 1))
    first_line=$(head -1 "$snippet_file" | sed 's/^[[:space:]]*//')

    should_skip=false
    for pat in "${SKIP_PATTERNS[@]}"; do
        if [[ "$first_line" == "$pat"* ]]; then
            should_skip=true
            break
        fi
    done

    if $should_skip; then
        skip=$((skip + 1))
        continue
    fi

    # Only lint if there is at least one shell-ish token
    if ! grep -qE '^\s*(#|export |aws |fly |docker |git |curl |dig |whois |for |if |while |echo |cd |mkdir )' "$snippet_file"; then
        skip=$((skip + 1))
        continue
    fi

    if shellcheck --shell=bash --severity=warning \
        --exclude=SC2086,SC2181,SC2034 \
        "$snippet_file" > /tmp/sc_out.txt 2>&1; then
        pass=$((pass + 1))
    else
        fail=$((fail + 1))
        echo "FAIL: $snippet_file"
        cat /tmp/sc_out.txt
    fi
done

echo ""
echo "Snippet validation: $pass passed, $fail failed, $skip skipped (of $total total)"

if [ "$fail" -gt 0 ]; then
    exit 1
fi
