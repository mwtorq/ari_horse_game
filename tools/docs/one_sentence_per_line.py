#!/usr/bin/env python3
"""Rewrap Markdown prose to one sentence per line (merge-conflict fix, B812).

Git merges line by line. README.md and docs/design-decisions.md had whole sections on one line, so two PRs that
changed different sentences of the same bullet always conflicted. Markdown joins the lines of a paragraph or a
list item with a space, so the page renders the same, but each sentence is now its own line for git.

Leaves alone: headings, tables, block quotes, HTML, fenced code and anything inside a code span or a link.
Usage: python3 -I tools/docs/one_sentence_per_line.py FILE... [--check]
  --check: change nothing, exit 1 if a file is not wrapped (CI uses this).
"""
import re
import sys

ABBREV = {"st", "mr", "mrs", "ms", "dr", "jr", "mt", "vs", "etc", "no", "approx", "e.g", "i.e", "a.m", "p.m", "u.s"}
MARKER = re.compile(r"^(\s*)([-*+] |\d+[.)] )?")
END = re.compile(r"([.!?])((?:\*\*|\*|_|\)|\"|')*)( +)")
# A new line must not start like a block of its own (list item, heading, quote, table, setext underline).
BAD_START = re.compile(r"^([-+*] |\d+[.)] |#|>|\||=+\s*$|-+\s*$)")
SKIP_START = ("|", "#", "<", ">", "![", "```", "~~~", "---", "***", "[^")


LONG = 300
CLAUSE = re.compile(r"(;|\),|\);)( +)")


def clause_points(text, marks):
    """In a very long sentence (a list of places, say), also break after ';' and after '),'."""
    out = []
    for m in CLAUSE.finditer(text):
        if marks[m.start()] or BAD_START.match(text[m.end():]):
            continue
        out.append(m.end())
    return out


def split_points(text):
    """Offsets where text can break into a new line (just after the spaces that end a sentence)."""
    out = []
    code = False
    link = 0          # inside the (...) target of a link
    marks = []
    for k, ch in enumerate(text):
        if ch == "`":
            code = not code
        elif not code:
            if ch == "(" and k > 0 and text[k - 1] == "]":
                link += 1
            elif ch == ")" and link:
                link -= 1
        marks.append(code or link > 0)
    for m in END.finditer(text):
        pos = m.start(1)
        if marks[pos]:
            continue
        nxt = text[m.end():m.end() + 1]
        if not nxt or not (nxt.isupper() or nxt.isdigit() or nxt in "*\"'([`_~"):
            continue
        word = re.search(r"([A-Za-z.]+)$", text[:pos])
        if word and word.group(1).lower().rstrip(".") in ABBREV:
            continue
        if m.group(1) == "." and re.search(r"\b[A-Z]$", text[:pos]):   # initials such as "J. Smith"
            continue
        if BAD_START.match(text[m.end():]):
            continue
        out.append(m.end())
    # Long sentences break further at their clauses.
    bounds = [0] + out + [len(text)]
    extra = []
    for lo, hi in zip(bounds, bounds[1:]):
        if hi - lo > LONG:
            extra += [lo + c for c in clause_points(text[lo:hi], marks[lo:hi])]
    return sorted(out + extra)


def wrap_line(line):
    stripped = line.lstrip()
    if not stripped or stripped.startswith(SKIP_START):
        return [line]
    pm = MARKER.match(line)
    lead, marker = pm.group(1), pm.group(2) or ""
    head = lead + marker
    indent = " " * len(head)
    body = line[len(head):]
    cuts = split_points(body)
    if not cuts:
        return [line]
    parts, last = [], 0
    for c in cuts:
        parts.append(body[last:c].rstrip())
        last = c
    parts.append(body[last:])
    return [head + parts[0]] + [indent + p for p in parts[1:]]


def wrap(text):
    out, fence = [], False
    for line in text.split("\n"):
        if line.lstrip().startswith(("```", "~~~")):
            fence = not fence
            out.append(line)
            continue
        out.extend([line] if fence else wrap_line(line))
    return "\n".join(out)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    check = "--check" in sys.argv
    bad = 0
    for path in args:
        with open(path, encoding="utf-8") as f:
            old = f.read()
        new = wrap(old)
        if new == old:
            continue
        if check:
            bad += 1
            print("::error file=%s,title=One sentence per line::%s has lines with more than one sentence. Run "
                  "python3 -I tools/docs/one_sentence_per_line.py %s (keeps merges of README edits clean, B812)."
                  % (path, path, path))
        else:
            with open(path, "w", encoding="utf-8") as f:
                f.write(new)
            print("rewrapped", path)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
