"""No C# table lists the same key twice (B1676).

`new Dictionary<string, X> { { "a", ... }, { "a", ... } }` compiles, then throws the first time the class is used.
Two merged features once each added "t_adobe" to WorldTown.Specs, and every build after that came out with no towns,
land or city. Run:  python3 -I dup_keys_check.py <repo root>
"""
import os, re, sys

OPEN = re.compile(r"new\s+(?:System\.Collections\.Generic\.)?Dictionary<\s*string\s*,[^{};]*?>\s*(?:\([^(){};]*\))?\s*\{")
TOKEN = re.compile(r'//[^\n]*|/\*.*?\*/|@"(?:[^"]|"")*"|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\])+\'|[{}]', re.S)
KEY = re.compile(r'\s*("(?:\\.|[^"\\\n])*")\s*,')


def repeats(text):
    """(line, key) of every key that repeats within one dictionary initializer."""
    found = []
    for start in OPEN.finditer(text):
        depth, seen = 1, set()
        for tok in TOKEN.finditer(text, start.end()):
            if tok.group() == "{":
                depth += 1
                key = KEY.match(text, tok.end()) if depth == 2 else None
                if key:
                    if key.group(1) in seen:
                        found.append((text.count("\n", 0, tok.start()) + 1, key.group(1)))
                    seen.add(key.group(1))
            elif tok.group() == "}":
                depth -= 1
                if depth == 0:
                    break
    return found


def main(root):
    bad = files = 0
    for folder, _, names in os.walk(os.path.join(root, "unity", "Assets")):
        for name in names:
            if not name.endswith(".cs"):
                continue
            path = os.path.join(folder, name)
            files += 1
            for line, key in repeats(open(path, encoding="utf-8", errors="replace").read()):
                bad += 1
                print("::error file=%s,line=%d::%s is in this table twice; the class throws when it is first used" % (os.path.relpath(path, root), line, key))
    print("dup keys check: %d files, %d repeated key(s)" % (files, bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
