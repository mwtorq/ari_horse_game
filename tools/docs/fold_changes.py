#!/usr/bin/env python3
"""Fold per-PR change files into the shared docs (merge-conflict fix, B812).

Feature PRs don't edit docs/request-backlog.md or docs/design-decisions.md directly: many threads added rows at
the same spot, so their PRs conflicted. Each PR adds its own file in docs/changes/ instead (see
docs/changes/README.md), and after each merge into `ongoing` the "Fold doc changes" workflow runs this script,
which moves the lines into place and deletes the change files.

A change file holds sections, each a heading and the lines to fold:

  ## backlog: Open
  | B812 | New row ... |
  ## decisions: Builds, CI and repository
  - **Dec 24, 2026:** ...

- `backlog: <heading>`: table rows for docs/request-backlog.md. A row whose ID ("| B812 |") is already in the file
  replaces that row where it stands (a status update); a new row goes at the top of the table under <heading>.
- `decisions: <heading>`: lines for docs/design-decisions.md, added at the end of the section under <heading>.
<heading> is matched against the file's headings, ignoring case and any leading "21." number.

Usage: python3 -I tools/docs/fold_changes.py [repo root] [--check]
  --check: fold nothing, just report problems (bad section, unknown heading) and exit 1 if any.
"""
import glob
import os
import re
import sys

TARGETS = {"backlog": "docs/request-backlog.md", "decisions": "docs/design-decisions.md"}
SECTION = re.compile(r"^##\s+(backlog|decisions)\s*:\s*(.+?)\s*$", re.I)
HEADING = re.compile(r"^(#{1,6})\s+(.*?)\s*$")
ROW_ID = re.compile(r"^\|\s*(B\d+[a-z]?)\s*\|")


def norm(title):
    return re.sub(r"^\d+\.\s*", "", title).strip().lower()


def parse(path):
    sections, current, problems = [], None, []
    with open(path, encoding="utf-8") as f:
        for n, line in enumerate(f.read().split("\n"), 1):
            m = SECTION.match(line)
            if m:
                current = (m.group(1).lower(), m.group(2), [])
                sections.append(current)
                continue
            if HEADING.match(line):
                problems.append("%s:%d: heading must be '## backlog: <section>' or '## decisions: <section>'"
                                % (path, n))
                current = None
                continue
            if not line.strip() or line.strip().startswith("<!--"):
                continue
            if current is None:
                problems.append("%s:%d: line outside a '## backlog:' or '## decisions:' section" % (path, n))
                continue
            current[2].append(line.rstrip())
    return sections, problems


def find_section(lines, title):
    """(heading index, end index) of the first heading whose text matches title."""
    want = norm(title)
    for i, line in enumerate(lines):
        m = HEADING.match(line)
        if m and norm(m.group(2)) == want:
            level = len(m.group(1))
            end = len(lines)
            for j in range(i + 1, len(lines)):
                h = HEADING.match(lines[j])
                if h and len(h.group(1)) <= level:
                    end = j
                    break
            return i, end
    return None


def fold_backlog(lines, title, rows):
    where = find_section(lines, title)
    if where is None:
        return "no heading '%s' in %s" % (title, TARGETS["backlog"])
    start, end = where
    new = []
    for row in rows:
        m = ROW_ID.match(row)
        hit = None
        if m:
            for i, line in enumerate(lines):
                mm = ROW_ID.match(line)
                if mm and mm.group(1) == m.group(1):
                    hit = i
                    break
        if hit is not None:
            lines[hit] = row
        else:
            new.append(row)
    if new:
        sep = next((i for i in range(start, end) if re.match(r"^\|\s*-{2,}", lines[i])), None)
        if sep is None:
            return "no table under '%s' in %s" % (title, TARGETS["backlog"])
        lines[sep + 1:sep + 1] = new
    return None


def fold_decisions(lines, title, items):
    where = find_section(lines, title)
    if where is None:
        return "no heading '%s' in %s" % (title, TARGETS["decisions"])
    start, end = where
    at = end
    while at > start + 1 and (not lines[at - 1].strip() or lines[at - 1].strip() == "---"):
        at -= 1
    lines[at:at] = items
    return None


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    root = args[0] if args else "."
    check = "--check" in sys.argv
    files = sorted(p for p in glob.glob(os.path.join(root, "docs/changes/*.md"))
                   if os.path.basename(p).lower() != "readme.md")
    docs = {}
    for key, rel in TARGETS.items():
        with open(os.path.join(root, rel), encoding="utf-8") as f:
            docs[key] = f.read().split("\n")
    problems, done = [], []
    for path in files:
        sections, bad = parse(path)
        problems += bad
        for kind, title, body in sections:
            err = (fold_backlog if kind == "backlog" else fold_decisions)(docs[kind], title, body)
            if err:
                problems.append("%s: %s" % (path, err))
        done.append(path)
    for p in problems:
        print("::error title=Change file::" + p)
    if check:
        print("%d change file(s) checked." % len(files))
        sys.exit(1 if problems else 0)
    if problems:
        sys.exit(1)
    for key, rel in TARGETS.items():
        with open(os.path.join(root, rel), "w", encoding="utf-8") as f:
            f.write("\n".join(docs[key]))
    for path in done:
        os.remove(path)
        print("folded", path)


if __name__ == "__main__":
    main()
