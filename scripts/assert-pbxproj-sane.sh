#!/usr/bin/env bash
# Fail CI early if HorseGame.xcodeproj/project.pbxproj is merge-damaged.
# Catches the #32 class of bug: nested PBXFileReference assignments inside
# PBXGroup children (Xcode: "damaged and cannot be opened due to a parse error").
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PBX="$ROOT/HorseGame.xcodeproj/project.pbxproj"

if [[ ! -f "$PBX" ]]; then
  echo "missing $PBX" >&2
  exit 1
fi

if grep -nE '^(<<<<<<<|=======|>>>>>>>)' "$PBX" >/dev/null; then
  echo "pbxproj contains unresolved conflict markers" >&2
  grep -nE '^(<<<<<<<|=======|>>>>>>>)' "$PBX" >&2 || true
  exit 1
fi

# Nested object definitions inside a children = ( ... ) list — invalid OpenStep.
if grep -nE 'children = \(' -A80 "$PBX" | grep -nE '=\s*\{isa\s*=\s*PBX' >/dev/null; then
  echo "pbxproj has nested isa= object definitions inside a children list (merge damage)" >&2
  grep -nE '=\s*\{isa\s*=\s*PBX' "$PBX" | head -20 >&2 || true
  exit 1
fi

python3 - "$PBX" <<'PY'
import re, sys
from collections import Counter
from pathlib import Path

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8", errors="replace")
if not text.lstrip().startswith("// !$*UTF8*$!"):
    sys.exit("pbxproj missing Xcode UTF8 header")
if text.count("{") != text.count("}"):
    sys.exit(f"unbalanced braces {{={text.count('{')} }}={text.count('}')}")
if text.count("(") != text.count(")"):
    sys.exit(f"unbalanced parens (={text.count('(')} )={text.count(')')}")

defs = re.findall(r"^\t\t([A-F0-9]{24}) ", text, re.M)
dups = [i for i, n in Counter(defs).items() if n > 1]
if dups:
    sys.exit(f"duplicate object definitions: {dups[:10]}")

# Products group must only reference the .app product, not source files.
m = re.search(
    r"/\* Products \*/ = \{\s*isa = PBXGroup;\s*children = \((.*?)\);",
    text,
    re.S,
)
if not m:
    sys.exit("Products PBXGroup not found")
children = m.group(1)
if "PBXFileReference" in children or "isa =" in children:
    sys.exit("Products children contain nested object definitions")
if "HorseGame.app" not in children:
    sys.exit("Products children missing HorseGame.app")
# Disallow Cloud/source swift refs in Products
if re.search(r"\.swift \*/", children):
    sys.exit("Products children must not list .swift sources")

print(f"assert-pbxproj-sane: OK ({path})")
PY
