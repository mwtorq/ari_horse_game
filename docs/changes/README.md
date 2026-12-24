# Change files: backlog rows and design decisions without merge conflicts

Feature PRs don't edit `docs/request-backlog.md` or `docs/design-decisions.md` directly (B812).
Many threads added rows at the same spot, so their PRs kept conflicting.
Each PR adds its own new file here instead, and after the PR merges into `ongoing`, the "Fold doc changes" job of [`build.yml`](../../.github/workflows/build.yml) moves the lines into place and deletes the file.

## Name

`docs/changes/<branch>-<YYYYMMDD-HHMM>.md`, with the slashes in the branch name turned into dashes, for example `docs/changes/claude-project-thread-oimccz-20261224-0340.md`.
Use a new file for each PR, so a file that was folded and deleted on `ongoing` is never edited again on a branch.

## What goes in it

Sections, each a `##` heading that names the file and the section to fold into, then the lines:

```
## backlog: Open
| B812 | New row, in the backlog's usual columns | open | User → coordinator | 2026-12-24 | Detail | Related |
| B640 | An existing row with its new status: a row whose ID is already in the backlog replaces that row | built, awaiting your check | ... |
## decisions: Builds, CI and repository
- **Dec 24, 3:29 AM (B812):** "Mitigate that": the decision, in the record's usual style.
```

- `## backlog: <section>`: table rows for `docs/request-backlog.md`.
  A row whose B-ID is already in the backlog replaces that row where it stands; a new row goes at the top of the table under that section (`Open`, `Awaiting live confirm`, `Standing rules and bans`, and so on).
  To update a row, keep the opening words of its title (the second cell): a row with a taken ID and a different title counts as two threads using the same ID, and the check fails so you can pick a free one.
  Take new IDs only from the range the coordinator gave your thread.
- `## decisions: <section>`: lines for `docs/design-decisions.md`, added at the end of that numbered section.
  Give the section's name without its number (`Builds, CI and repository`).
  To strike an old decision, write the replacing line here and say which one it replaces; the decisions thread strikes the old line.
- Blank lines and `<!-- comments -->` are ignored.

The build checks every change file on PRs and branch pushes (`python3 -I tools/docs/fold_changes.py . --check`), so a wrong section name fails before the merge.

## README.md

`README.md` is still edited in the PR itself, because its text changes in place.
It is kept one sentence per line, and very long sentences are broken at their clauses, so PRs that change different sentences of the same section merge cleanly.
Run `python3 -I tools/docs/one_sentence_per_line.py README.md` before you commit; the build fails a PR whose README has two sentences on one line.
