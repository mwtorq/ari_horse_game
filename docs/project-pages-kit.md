# Project pages kit: live artifact pages for a Claude project

Exported Dec 30, 2026 from the project "A Horse Chapter".
This one file holds everything needed to set up the same live pages in another project or session: what each page is, the rules they follow, the upkeep routines, ready-to-paste prompts, and the full source of every generator script (Appendix).

**How to use it:** attach this file to a new project (or paste it into a session) and send the prompt in section 1.
The receiving session needs no access to the original project.

**What was checked for this export:** every instruction file and script quoted here was read from the project's shared folder on Dec 30, 2026, and the scripts in the Appendix are copied byte for byte by a script, not retyped.
The scripts were **not** run in a second project, so expect small fixes on first use (mostly the constants in section 3).

---

## Contents

1. Quick start prompt
2. The pages at a glance
3. What to change for a new project
4. What the session needs
5. Rules every page follows
6. How to publish and republish
7. Page by page: what it shows, how it is built, how it stays current, and a prompt for it
8. The records behind the pages (backlog, decisions, change files, IDs)
9. Keeping pages current: the sweep and the build watch
10. Standing rules to put in the new project's instructions and memory
11. Pitfalls already hit, so you don't hit them again
12. Appendix: full source of every script and page skeleton

---

## 1. Quick start prompt

Paste this, with the file attached, and fill in the four bracketed values.

```
Read the attached "Project pages kit" from start to finish before doing anything.

Set up its pages for this project:
- Repository: [owner/name]
- Working branch that feature PRs merge into: [branch], default branch: [branch]
- My time zone: [zone, for example America/Chicago]
- Pages I want: [all | In progress, Backlog, Design decisions, Builds, Build progress, Estimates]

Do this in order:
1. Create the folder layout from section 3 in the shared project folder and write each script from the Appendix into it, changing only the constants listed in section 3.
2. If docs/request-backlog.md and docs/design-decisions.md don't exist in the repository, create them in the formats of section 8 and open one docs PR. Fill them from the project's chat history, memory and existing docs; quote my words exactly and date every line.
3. Build each page once, publish it as a new private artifact with the title given in section 7, and save each page's link, slug and version where section 6 says.
4. Save the notes of section 10 to project memory, and show me the text to add to the project instructions.
5. Start the upkeep routines of section 9, and tell me in one line how often each page refreshes.
6. Reply with the list of page links. Say plainly which pages could not be built and why.

Follow every rule in sections 5 and 11. Don't restyle the pages.
```

---

## 2. The pages at a glance

| Page | What the reader gets | Source of truth | Generator | Refresh |
|---|---|---|---|---|
| **In progress** | What needs the owner, what is building, what is new in each build, what is parked, what was done today | Live PR and build state from GitHub, the project chat, thread states | Hand-edited HTML (`decisions/progress/index.html`), guarded by `state.sh` and `stamp.sh` | Every 10 minutes, and in the same turn as any start, PR, merge, failure or ETA change |
| **Backlog** | Every ask, bug and ban, each with an ID, status, area and the owner's original words | `docs/request-backlog.md` in the repository, plus open PRs and a queue | `decisions/build_backlog_page.py` via `refresh.sh` | Same 10-minute sweep; published only when changed |
| **Design decisions** | Every decision the owner made, dated, by area, newest first, with search, status pills and the original prompt under each | `docs/design-decisions.md` in the repository, plus open PRs and a queue | `decisions/build_page.py` via `refresh.sh` | Same sweep; published only when changed |
| **Builds** | Latest download for each device at the top, then recent builds newest first with what each contains | GitHub Actions runs and releases | `builds-page/make.py` | On every build check (2 minutes while anything builds) |
| **Build progress** | A live card per running build: each job, each step with start time, duration and state, compared with a reference build | GitHub Actions jobs and logs | `build-progress/progress.py` | Every 3 minutes while anything builds |
| **Estimates** | Minutes to quote per kind of work, the measured usage rate, and a log of quote versus actual | `estimates/entries.csv` | `estimates/make.py` (also writes `log.md`, which sessions read before quoting) | Each time a job ends and a line is added |
| **World map** | The labeled map picture, with a numbered close-up and a list of landmarks | Game data files and a map image | `world-map/labelmap.py` draws labels; the page is a small hand-written HTML file with two images | When the layout changes |
| **Setup guides for testers** (two pages: Android, iPhone/iPad) | Step-by-step install guide for a parent, with a QR code | Hand-written HTML | None | When the install steps change |

The first six are the reusable system.
The world map and the tester guides are ordinary one-off pages; section 7 covers them briefly.

How the pieces connect:

```
owner's words in chat ──► change file (queue or PR) ──► overlay.py ──► Backlog page
                                                            │      └─► Design decisions page
repository docs on the working branch ──────────────────────┘
GitHub PRs + Actions runs ──► state.sh ──► In progress page (hand-edited, stamped every sweep)
GitHub Actions runs + releases ──► make.py ──► Builds page
GitHub Actions jobs + logs ──► progress.py ──► Build progress page
entries.csv (one line per finished job) ──► estimates/make.py ──► log.md + Estimates page
```

---

## 3. What to change for a new project

### Folder layout (in the project's shared folder, `/mnt/project-files/` here)

```
decisions/            build_page.py  build_backlog_page.py  overlay.py  fold_changes.py
                      join_lines.py  tag_status.py  refresh.sh  take-id.sh  SWEEP.md
                      pending.md  sources.json  line-edits.sed  next-id.txt  taken-ids.txt
                      page-versions.txt  chat-cursor.txt
decisions/ids/        one empty folder per claimed ID (the lock)
decisions/queue/      change files shown on the pages before they reach a PR
decisions/progress/   index.html  state.sh  stamp.sh  state.txt  version.txt
builds-page/          make.py  index.html  uploaded.html  state.txt  cache.json
build-progress/       progress.py  index.html  version.txt  etas.json  ref.json  cache/
ci-watch/             check.sh  downloads.py  count.sh  sweep.sh  uploaded.sh  WATCH.md
                      downloads.json  handled.txt  since.txt  last_batch.txt
estimates/            make.py  entries.csv  log.md  index.html  PAGE.txt
```

### Constants to replace

| Where | Value in the original | Replace with |
|---|---|---|
| Every script | `mwtorq/ari_horse_game` | your `owner/name` |
| `refresh.sh`, `check.sh`, `labelmap.py` | `/home/user/ari_horse_game` (the clone) | your clone's path |
| Every script and page | `/mnt/project-files/...` | your shared folder |
| `refresh.sh`, `overlay.py`, `state.sh`, `downloads.py`, `count.sh` | branch `ongoing` (working) and `main` (default) | your branches |
| `build_page.py` | `REPO = ".../blob/ongoing/"` | your repository URL and branch |
| `build_backlog_page.py` | `AREAS` (ID ranges per area) and `WORDS` (keyword fallback) | your areas; leave `AREAS` empty to start and let the keywords sort rows |
| `make.py` (Builds), `downloads.py` | release tags `unity-dev-latest`, `unity-dev-preview`; file kinds IPA, APK, Windows zip; workflow file `build.yml` | your release tags, file types and workflow |
| `progress.py` | `NOISE`, `SPECIAL` log patterns (Unity build logs) | patterns that matter in your build logs |
| `estimates/make.py` | `KINDS` (kinds of work and starting quotes), `RATE`, `RATE_RANGE`, `READINGS` | your kinds; a rate only after you measure one (section 7.6) |
| All time handling | Central time, written as a fixed UTC-6 offset in the Python scripts and `TZ=America/Chicago` in the shell scripts; the label "CST" | your zone. Prefer a real zone name over a fixed offset, so daylight time is right |
| Page text | "A Horse Chapter", iPhone/iPad/Android/Windows wording | your project's words |
| `SWEEP.md`, `WATCH.md`, `PAGE.txt` | artifact slugs and links | the slugs of your new pages (filled in after the first publish) |

A project with no builds drops Builds, Build progress and `ci-watch/`.
A project with no repository can still run In progress (from thread states) and Estimates; Backlog and Design decisions then read their two markdown files from the shared folder instead of a branch (call `build_page.py` and `build_backlog_page.py` directly and skip `overlay.py`).

---

## 4. What the session needs

- **Artifact tools**: `list_project_artifacts`, `get_artifact`, `read_artifact`, `publish_files`, `edit_version`. Publishing from files is the normal path, because the generators write `index.html` to disk.
- **GitHub read access** through `gh api` (REST only in this environment). Used calls: pulls, actions/runs, actions/runs/ID/jobs, actions/jobs/ID/logs, releases, compare.
- **A shared project folder** that outlives sessions. Everything that must survive (scripts, state, versions) lives there, never only on a session's own disk.
- **Scheduling tools**: `send_later` (a one-off wake, used as a chain) and `create_trigger` (a recurring task, hourly at the fastest).
- **Project memory** for the notes of section 10.
- Python 3 and a POSIX shell. `labelmap.py` also needs Pillow.

---

## 5. Rules every page follows

These came from the owner's corrections over two weeks. Each one fixed a real complaint.

**Look**
- One look for every page: a green header band, a cream page, Libre Franklin from Google Fonts, the same CSS variables, light and dark by `light-dark()`. Never restyle a page while updating it. If a page's source file is lost, read the live page back (`read_artifact`) and edit that.
- The shared base CSS (from the In progress page):

```css
:root{color-scheme:light dark;--bg:light-dark(#fbf8f1,#13201a);--ink:light-dark(#1d2620,#eef1ea);--mut:light-dark(#6b746d,#97a39a);--acc:light-dark(#2f6b45,#7fcf98);--band:light-dark(#2f6b45,#1d3a29);--line:light-dark(#e3ddcf,#2a3b31)}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.55 "Libre Franklin",system-ui,sans-serif;overflow-x:clip}
header{background:var(--band);color:#f6f3ea;padding:28px 16px 22px}
.w{max-width:900px;margin:0 auto}
h1{font-weight:800;font-size:clamp(30px,6vw,44px);line-height:1.05;margin:0 0 10px}
.up{opacity:.85;font-size:15px}
main{padding:8px 16px 48px}
h2{font-size:21px;margin:30px 0 6px;color:var(--acc)}
ul{padding-left:20px;margin:0}
li{padding:6px 0;border-bottom:1px solid var(--line)}
.th{display:block;font-size:13px;color:var(--mut);margin-top:2px}
```

- Phone first. The owner reads these on a phone, so long lists fold, tables scroll inside their own box, and nothing needs sideways scrolling of the page.

**Content**
- Every page shows when it was last updated, in the owner's time zone. The owner reads that time as proof the routine ran, so the In progress page is stamped and published on every sweep even when nothing changed.
- Short items. On In progress, one item per piece of work, at most two lines. **Replace** an item when it changes; never append history to it. The header line stays one or two short sentences.
- No walls of text: every item is its own bullet, including "Done today".
- Every mention of a build gives its build number and its linked run ID. Every time is in the owner's zone.
- "Needs you" lists only things truly waiting on the owner, rebuilt from live PR states each time. Check a PR's live state in the same turn before calling it open or ready.
- A passed ETA is never left standing: read the run's steps and write the new time.
- Quote the owner's words exactly, with the date and time they said them.

**Links**
- Links from a page to a thread do **not** work (two URL forms were tried and failed). Show the thread's exact title as small text instead: `<span class="th">Thread: exact title</span>`.
- Links from one artifact page to a row or section of another do **not** land on the row (the `#anchor` is dropped). Put the needed text inline instead; the Design decisions page shows each backlog row's original prompt in a fold under the decision.
- Links to GitHub (PRs, runs, release files) and to another artifact's top work as plain `<a href>`.

**Technical (artifact host rules)**
- A page is one complete HTML document starting with `<!DOCTYPE html>`, with a `<title>` and, right after it, `<meta name="claude:search" content="...">`: two to four plain sentences on what the page is and how it looks, with no personal details.
- Only inline CSS and scripts, Google Fonts, and a short list of CDNs load. Remote images do not load: embed images as `data:` URIs, or publish them as files beside the page.
- No `fetch` to other hosts, so a page cannot call GitHub itself. All data is baked in at build time; that is why the pages are regenerated and republished instead of being "live" in the browser. Small scripts on the page only do local things (search, filters, folds, a ticking "x minutes ago").
- A new artifact is private to its owner. Sharing is done by the owner from the page; the session cannot change it.
- Everyone who can open a page can read everything in its HTML, so bake in only what the page shows. Never put secrets, signed files or device IDs on a page.

---

## 6. How to publish and republish

**First publish (new page)**
1. `list_project_artifacts`, so an existing page is updated and not duplicated.
2. Write `index.html` to the page's folder in the shared folder.
3. `publish_files` with `files: [{"as": "index.html", "path": "<absolute path>"}]`, a `title` and a one-word `icon`. No slug.
4. Save the returned `slug`, `url` and `version` in the page's state file (table below) and in project memory.

**Republish (existing page)**
1. Rebuild `index.html`.
2. `publish_files` with the `slug`, `base_version` = the last version you saved, and the same `files`. Leave `title` and `icon` out so they are kept.
3. Save the new version.

**When the publish is refused with a conflict (409)**: someone else published since. Call `get_artifact` (or `read_artifact`) for the live version, redo your change on the current content, and publish with that version. Never retry your old content against the new version. If a `publish_files` after an `edit_version` still conflicts, read the artifact's file list first, then publish.

**Small text change**: `edit_version` with `slug`, `base_version` and `edits` (exact old text, new text). Good for one line; not for anything a generator will overwrite on the next run.

**If the page is shared**: when `get_artifact` reports a read value of `users`, `org` or `public`, pass `shared_live` with that word on every republish.

**Where each page keeps its version**

| Page | State file | Format |
|---|---|---|
| In progress | `decisions/progress/version.txt` | first line is the version |
| Backlog, Design decisions | `decisions/page-versions.txt` | `backlog <version> decisions <version>` |
| Builds | `builds-page/state.txt` | `slug=... version=... url=...`; `ci-watch/uploaded.sh <version>` updates it |
| Build progress | `build-progress/version.txt` | the version |
| Estimates | none; call `get_artifact` each time (`estimates/PAGE.txt`) |

**Publish only on change.** Each generator has a way to tell: `refresh.sh` prints `CHANGED decisions` or `CHANGED backlogpage` by comparing a hash that ignores the time stamp; `check.sh` prints `PAGE CHANGED` by comparing `index.html` with `uploaded.html` without the "Last updated" text; `state.sh` prints `CHANGED` or `SAME`. The one exception is the In progress stamp (section 5).

---

## 7. Page by page

### 7.1 In progress

**Title:** `In progress`. **Icon:** `list`.

**What it shows**, as `<h2>` sections of `<ul>` lists, in this order:
1. **Needs you**: open PRs to merge, builds to try on a device, answers owed. Each item starts with a bold lead and ends with the thread's title.
2. **Building now**: each running or waiting build, with build number, run ID, what it adds and the time given.
3. **New in build N (run ID), from PR(s) X**: one section per recent build, newest first, one bullet per change the owner can see.
4. **Todo (waiting for your go)**: parked work.
5. **Downloads**: the current download for each device, with times.
6. **Done today (date)**: starts over each day.

The header line reads: `Updated <date, time zone> · checked every 10 minutes · <one short status>`.

**How it is built:** by hand. The session edits `decisions/progress/index.html` directly, because the content is judgment (what matters to the owner), not a table dump. Two small scripts keep it honest:
- `state.sh` writes the live PR and build state to `state.new` and prints `CHANGED` with a diff, or `SAME`. After publishing, `mv state.new state.txt`.
- `stamp.sh` sets the "Updated" time to now.

**Refresh:** steps 2, 3 and 5 of the sweep in section 9. Also in the same turn as every ask, start, PR, ready, merge, failure and ETA change.

**Skeleton:** in the Appendix (`decisions/progress/index.html` skeleton).

**Prompt**

```
Create the "In progress" page from the kit's skeleton (Appendix) with the sections of 7.1.
Fill it from live data only: run decisions/progress/state.sh for PRs and builds, read the project chat
since the last cursor, and list the threads with their states. One item per piece of work, at most two
lines, bold lead, thread title in <span class="th">. Needs you holds only what is really waiting on me.
Publish it private with the title "In progress", save slug and version, then start the 10-minute sweep
of section 9. From now on update this page in the same turn as any change, and replace items; never append.
```

### 7.2 Backlog

**Title:** `Backlog`. **Icon:** `list`.

**What it shows:** every row of `docs/request-backlog.md`: ID, title, a status label, an area, date, detail and the owner's original words. Search box, status and area filters, rows that open, an `id` on each row.

**How it is built:** `build_backlog_page.py <request-backlog.md> <out index.html> "Updated <time>."`
- The **area** of a row comes from its ID range (`AREAS`), else from keywords in the title (`WORDS`), else "General".
- The **status label** comes from the row's Status text and the section it sits in (the same logic as `tag_status.py`): planned, in progress, built and awaiting your check, confirmed by you, standing rule.

**Input format:** section 8.

**Refresh:** `sh decisions/refresh.sh`, then publish if it prints `CHANGED backlogpage`, then `mv /home/user/backlogpage.pending-hash /home/user/backlogpage.published` and write `page-versions.txt`.

**Prompt**

```
Build the "Backlog" page with decisions/build_backlog_page.py from docs/request-backlog.md on the working
branch, overlaid with open PRs and the queue (decisions/refresh.sh). First set AREAS and WORDS for this
project's areas. Publish it private with the title "Backlog" and save slug and version in
decisions/page-versions.txt. Republish whenever refresh.sh prints CHANGED backlogpage.
```

### 7.3 Design decisions

**Title:** `Design decisions`. **Icon:** `book`.

**What it shows:** every decision in `docs/design-decisions.md`, phone first: a "Recent" block, then areas as folds, one line per decision with details under it, replaced decisions struck through, a status pill per decision, a search box and status filters, and under each decision an "Original prompt" fold with the owner's exact words. A top section "Just decided, not in the game yet" shows lines from `pending.md` at once.

**How it is built:** `build_page.py <design-decisions.md> <out index.html> <request-backlog.md> "<time stamp>"`
- The third argument lets it show each referenced backlog row's prompt inline.
- `sources.json` holds rows of `[substring of the decision line, thread id, label, the owner's exact words]` for decisions that came from the chat and have no backlog ID.
- The fourth argument replaces the file's hand-written "Last updated" time, so the page never shows a stale time.

**The pipeline in `refresh.sh`:**
1. `git fetch` the working branch.
2. `overlay.py`: start from the branch's two record files; 3-way merge in each open PR that touches them (a conflicting PR is skipped); fold in every change file still on the branch, every open PR's change files, and everything in `queue/`. Result: pages show decisions and rows minutes after they are made, before any merge.
3. `join_lines.py`: the repository keeps the docs one sentence per line (to avoid merge conflicts); this joins them back into whole bullets.
4. `line-edits.sed`: optional page-only fixes of old lines.
5. `tag_status.py`: ends each decision line that names a backlog ID with ` _(Status: ...)_`, taken from the backlog; the page turns it into a colored pill. It is safe to run repeatedly.
6. `build_page.py` and `build_backlog_page.py`.
7. Prints `CHANGED <page>` for each page whose content (ignoring time stamps) differs from the last publish.

**Prompt**

```
Build the "Design decisions" page with decisions/refresh.sh (overlay.py, join_lines.py, tag_status.py,
build_page.py). Publish it private with the title "Design decisions". Keep it phone first: Recent at the
top, folded areas, one line per decision, search and status filters, the original prompt under each
decision. Don't lose any content when changing the layout. Republish whenever refresh.sh prints
CHANGED decisions, and within minutes of every decision I make.
```

### 7.4 Builds

**Title:** `Builds`. **Icon:** `download`.

**What it shows:** "Latest downloads" cards at the top (one per device, each with build number, linked run, time generated, size and the newest change in it), then about 30 recent builds newest first. Each build lists when each file was generated, direct download links, the per-run zip links, the branch, and the PRs it contains compared with the previous build on the same branch. Running builds on the working and default branches appear too.

**How it is built:** `python3 -I builds-page/make.py`, run from the repository clone; writes `index.html` beside itself. Answers that can no longer change (finished runs, compares of two fixed commits) are kept in `cache.json`, so a rebuild costs a few API calls.

**Assumptions to adapt:**
- Releases whose **name** contains `run <id>` and whose **notes** contain lines like `Android APK: ... run <id>` and `Windows PC: ... run <id>`. Your build workflow has to write those, or `make.py` has to read the run another way.
- A log line `Unity: yes, IPA: yes, APK: no` from a "Decide what this build makes" step tells the page what a run planned to make.

**Refresh:** `bash ci-watch/check.sh` on every build check. When it prints `PAGE CHANGED`, publish `builds-page/index.html` with the printed version, then `ci-watch/uploaded.sh <new version>`. Same turn, always.

**Prompt**

```
Build the "Builds" page with builds-page/make.py after adapting it to this repository's workflow file,
release tags and file types. Latest download for each device at the top, then recent builds newest first,
each with build number, linked run, time, branch, files and the PRs it contains. Publish it private with the
title "Builds". Keep it current as you watch builds: run ci-watch/check.sh on every check and republish in
the same turn whenever it prints PAGE CHANGED.
```

### 7.5 Build progress

**Title:** `Build progress`. **Icon:** `chart`.

**What it shows:** one card for each build that is running or ended in the last hour. For each job: a table of steps with start time, duration and state chips. For a finished job, what its log shows, one line per part. For a running job, how long the same step took in a reference build and where that build stood at this point. A line "Times I gave" with the ETAs told to the owner. Small scripts tick the elapsed times in the browser between refreshes.

**How it is built:** `python3 -I build-progress/progress.py`. After a full build of the working branch succeeds, `progress.py --ref <run id>` makes it the comparison build (`ref.json`). ETAs told go in `etas.json` as `{"<build number>": "words"}`. Job data is cached in `cache/`.

**Refresh:** every 3 minutes while anything builds: run it, publish with the version in `version.txt`, write the new version.

**Prompt**

```
Build the "Build progress" page with build-progress/progress.py after setting its log patterns for this
project's build. One card per running or just-finished build, every job and step with start time, duration
and state, compared with a reference build. Publish it private with the title "Build progress". While
anything builds, redraw and republish it every 3 minutes, and record every ETA you give me in etas.json.
```

### 7.6 Estimates

**Title:** `Estimates`. **Icon:** `chart`.

**Why it exists:** estimates guessed from token counts ran 3 to 6 times too high. The fix was to quote from measured working minutes per kind of work, and to let every finished job tune the table.

**What it shows:** four summary cards (usage rate per working minute, actual divided by quoted for table quotes and for other quotes, how many jobs landed within half to double), the table of minutes to quote by kind of work with the actuals behind each, the meter readings behind the rate, and the log of every job, newest first.

**How it is built:** `python3 -I estimates/make.py` reads `entries.csv` and writes two files: `log.md`, which every session reads before it quotes, and `index.html`, the page. Each kind's quote is the **median** of its logged actuals (the starting value in `KINDS` is used until a kind has two).

**`entries.csv` columns:** `date,thread,work,kind,quote_min,actual_min,from_table,note`
- `date`: local time, `2026-12-30 14:05`. `kind`: one key from the table, by what the work turned out to be; join several with `+`.
- `quote_min`: the minutes quoted, or empty. `actual_min`: working minutes, without waiting on builds. `from_table`: `y` if the quote was the table's figure. No commas inside a field.

**The quoting method (put this in the project's instructions):**
1. Pick the row by the size of the change, not by the subject. Two edits in one file are a fix.
2. While the cause is unknown, quote only the fix row, and quote again once it is found.
3. Quote the figure as it stands, with no buffer. The range is half to double.
4. A job with several known parts is the sum of its rows, each counted once.
5. A clock ETA is the time now plus the row's minutes, said to the minute. Add build time only when a build is part of the job, taken from the last run of that kind.
6. Usage in percent = working minutes times the measured rate. Until a rate is measured, give minutes only and say so.

**Measuring the rate:** ask the owner for two readings of their plan's usage meter some minutes apart, note how many thread-minutes of work ran between them, and divide. Measure again when the plan or the mix of models changes. (Here: 0.05 points of the 5-hour limit per working minute, range 0.03 to 0.07.)

**Refresh:** when a job ends: read `entries.csv` again, append one line, run `make.py`, `get_artifact` for the version, `publish_files`.

**Prompt**

```
Set up the estimates log from the kit: estimates/entries.csv (header only), estimates/make.py with kinds
of work that fit this project, and the "Estimates" page. Before every estimate read estimates/log.md and
quote the table's figure for the kind of work, as one middle figure with a range of half to double. When a
job ends, append one line to entries.csv, run make.py and republish the page. Ask me for two readings of my
usage meter to measure the rate; until then give working minutes only.
```

### 7.7 World map (one-off)

**Title:** `World map`. A small hand-written page (`world-map/page/index.html`, in the Appendix) with two JPEG images published as files beside it: the labeled map and a numbered close-up of the city, then the landmarks in three columns at every width. `labelmap.py` draws the labels onto the game's map image from the game's data files; it is specific to this game and is included only as an example of baking a labeled image for a page. Lesson: read the live version before editing, and keep images as files beside the page instead of `data:` URIs when they are large.

### 7.8 Setup guides for testers (one-off)

Two hand-written pages in the same look ("Android setup for parents", "iPad/iPhone setup for parents"): numbered steps and a QR code embedded as an image. Nothing is generated. They hold no private values: no signed files, no device IDs, no email addresses.

---

## 8. The records behind the pages

### 8.1 `docs/request-backlog.md`

A markdown file of `##` sections, each with one table. Sections used here: `Open`, `Awaiting live confirm`, `Done` (with a `Confirmed by the user` table), `Standing rules and bans`, `Superseded`.

```
## Open
| ID | Ask | Status | Source | Date | Detail | Related |
|---|---|---|---|---|---|---|
| B812 | No merge conflicts on shared docs | in progress | User → coordinator | 2026-12-24 | "Mitigate that": the owner's words, then what is being done | B650 |
```

- IDs are `B<number>`, never reused. A row moves to Done only after the owner confirms it live.
- Status text starts with one of: `open`, `planned`, `in progress`, `built, awaiting your check`, `done`, `standing`. The pages derive their labels from the first words.

### 8.2 `docs/design-decisions.md`

```
# Design decisions

Last updated: Dec 24, 2026, 3:29 AM CST (kept current by the page build)

## 1. World and map
- **Dec 23, 4:19 PM (B700):** "the owner's exact words": what was decided, in one or two sentences.
- ~~**Dec 20, 9:00 AM:** an older decision.~~ Replaced by the Dec 23, 4:19 PM line.

## 2. Builds, CI and repository
...
```

- Numbered `##` sections by area. Every line dated in the owner's zone. A replaced decision is struck through with a pointer to the new one. A choice the session made itself is marked "thread's reading".
- One sentence per line in the repository (the next sentence indented two spaces under the bullet), so two PRs that touch the same section merge cleanly.

### 8.3 Change files: no merge conflicts on the shared records

Feature PRs never edit the two record files. Each PR adds one new file `docs/changes/<branch>-<YYYYMMDD-HHMM>.md`:

```
## backlog: Open
| B812 | New row, in the backlog's usual columns | open | User → coordinator | 2026-12-24 | Detail | Related |
| B640 | An existing row with its new status replaces that row where it stands | built, awaiting your check | ... |
## decisions: Builds, CI and repository
- **Dec 24, 3:29 AM (B812):** "Mitigate that": the decision, in the record's usual style.
```

- `## backlog: <section>`: a row whose ID exists replaces that row (keep the opening words of its title, or the check treats it as an ID clash); a new row goes to the top of that section's table.
- `## decisions: <section name without its number>`: lines appended to that section.
- After the PR merges, a CI job runs `fold_changes.py`, which moves the lines into the two files and deletes the change file. `fold_changes.py <repo> --check` on PRs fails a wrong section name before the merge.
- The same file format dropped into `decisions/queue/` shows on both pages at the next `refresh.sh`, with no PR. Batch the queue into the next docs PR, then delete the queued files.

### 8.4 Giving out IDs without clashes

`sh decisions/take-id.sh <how many> "<thread, what for>"` prints the IDs you now own. Each ID is claimed by creating the folder `decisions/ids/B<n>`, which only one session can do; a plain "next ID" file handed the same ID out twice, because a shared folder can show an old copy of a file. `taken-ids.txt` logs who took what. To start: create `ids/` and write `Next free backlog ID: B1` to `next-id.txt`.

---

## 9. Keeping pages current

Scheduled tasks cannot repeat faster than hourly. So fast routines are a **chain**: each run first books the next one with `send_later`, and one hourly task restarts the chain if it ever breaks.

### 9.1 The 10-minute sweep (In progress, Backlog, Design decisions)

One session owns all three pages. Write this as `decisions/SWEEP.md` with your slugs:

```
Steps, every time:
1. FIRST book the next sweep: list_triggers (enabled, not recurring). If a "10-minute page sweep" is already
   booked for this session, don't book another (never two chains). Otherwise send_later, delay_minutes 9,
   name "10-minute page sweep", message "10-minute sweep: follow <shared folder>/decisions/SWEEP.md."
2. sh decisions/progress/state.sh (PRs and builds, with build numbers and run IDs). Read the project chat
   from chat-cursor.txt and save the new cursor. List threads when anything looks different; read the last
   few messages of a thread whose state moved.
3. In progress: if state.sh says CHANGED, or the chat or a thread shows a start, finish, merge, failure, new
   ETA or a new ask, edit decisions/progress/index.html, publish (slug, base_version from version.txt), save
   the new version, then mv progress/state.new progress/state.txt. On a conflict, read the live page and keep
   its content.
4. Backlog and Design decisions: record any unrecorded ask, decision or live confirmation as a queue file,
   run refresh.sh, publish each page it calls CHANGED, move the pending hashes, write page-versions.txt.
   Empty pending.md.
5. ALWAYS stamp and publish In progress, even when nothing changed (sh progress/stamp.sh). The owner reads
   that time as proof the sweep ran. End silently: no message to the owner.
```

Plus one recurring task, hourly: "If no '10-minute page sweep' is booked, run the sweep now (it books the next)."

### 9.2 The build watch (Builds, Build progress)

Write this as `ci-watch/WATCH.md`:

```
Every check: bash ci-watch/check.sh (once; it consumes its own state). Then:
1. PAGE CHANGED: publish builds-page/index.html with the printed base_version, then uploaded.sh <new version>.
2. NEW download file: tell the owner at once: build number, run link, download link, what is new, what it
   lacks and which build brings that.
3. CANCELLED or FAILED: tell the owner the replacement build and new ETA, with the exact error, run ID and
   build number. Add a handled run's ID to handled.txt.
4. An ETA about to be missed: say so before it passes, with the new time and the reason.
5. Run build-progress/progress.py and publish it (version in build-progress/version.txt).
6. Book the next check: 2 to 3 minutes while anything builds or waits, 10 to 15 when nothing does, 60 when
   the owner is away too.
```

`check.sh` runs four things side by side and prints only what changed: `downloads.py` (new download files, with the PRs each has and lacks, and failed or cancelled jobs), `make.py` (the Builds page), `count.sh` (PRs merged since the last release batch) and `sweep.sh` (failed runs since the last check, with each failed job's error lines).

### 9.3 Real time, not only on a timer

The timers are the backstop. The rule the owner set is that pages change **in the same turn** as the event: an ask or decision is recorded and both record pages are republished at once; a build start, upload, replacement or failure updates Builds at once; every start, PR, merge and ETA change updates In progress at once.

---

## 10. Standing rules for the new project

### For the project instructions

```
- LIVE PAGES: In progress, Builds, Build progress, Backlog, Design decisions and Estimates must stay current
  in real time. Update a page in the same turn as the event that changes it; the 10-minute sweep and the
  build watch are only a backstop. Never let a page fall behind, and never restyle one.
- Every ask or decision I make is recorded in the backlog and the design decisions, quoted exactly and
  dated, in the same turn, through a change file (never by editing the two record files in a feature PR).
- Before any message that calls a PR open, waiting or ready, check its live state in that same turn.
- Whenever a run is mentioned, give its build number and its linked run ID. Times are in my time zone.
- The moment an ETA will be missed, tell me the new time and the reason, before the old time passes.
- Estimates come from estimates/log.md: working minutes per kind of work, one middle figure with a range of
  half to double, never padded. Add a line to estimates/entries.csv when a job ends.
```

### For project memory (one note per subject)

- **Pages index**: each page's title, link, slug, owner thread, generator path and state file.
- **Page rules**: the rules of section 5, each with the date and the owner's words that set it.
- **Sweep**: that the sweep is a `send_later` chain with an hourly safety net, the trigger's id, and the path of `SWEEP.md`.
- **Build watch**: the path of `WATCH.md`, measured durations of each job, and what to report unasked.
- **Estimates**: the method, the measured rate and when it was measured.

---

## 11. Pitfalls already hit

| What went wrong | What to do instead |
|---|---|
| The In progress page went stale for hours across a session handoff | One session owns the page; the sweep stamps and publishes it every time; an hourly task restarts a broken chain |
| The header line grew into a run-on, and items became walls of text | Replace, never append. Two lines an item, one or two sentences in the header. Rebuild the lists from live state when they drift |
| A page was rebuilt in a new style after its source file was lost | Keep sources in the shared folder, not on a session's disk. If lost, read the live page back and edit it |
| Links to threads and to rows of another page did nothing | Show the thread's title as text; put the needed text inline |
| The decisions page showed a stale "Last updated" time | Never hand-write the time; the build sets it |
| The same backlog ID was handed out twice | Claim IDs with `take-id.sh` (a folder per ID is the lock) |
| Many PRs conflicted on the two record files | Change files, one sentence per line, folded by CI after the merge |
| A publish was refused with a conflict | Read the live version, redo the change on current content, publish with that version |
| Two sweep chains ran at once | Check `list_triggers` before booking the next sweep |
| Two sessions wrote the same shared file | Read a shared file again just before changing it; keep each session's files in its own subfolder |
| A shared folder showed an old copy of a file just written | Re-read about ten seconds after writing before trusting it |
| The owner had to work out which download held which fix | Report every new download unasked, with what it has and what it lacks |
| Estimates ran 3 to 6 times too high | Quote measured minutes by the size of the change (section 7.6) |
| A scheduled task was asked to run every 10 or 30 minutes and was rejected | Hourly is the fastest; use a `send_later` chain for anything faster |

---

## 12. Appendix: full source

Every file below is copied as it stood on Dec 30, 2026.
Paths are relative to the shared project folder.
Change the constants of section 3 before the first run.
State files (`cache.json`, `state.txt`, `downloads.json`, `version.txt` and the like) are created by the scripts or by the first publish and are not included.

### `decisions/progress/index.html (skeleton)`

The live page's own head and styles, with one sample item for each kind of section.

`````html
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>In progress</title>
<link href="https://fonts.googleapis.com/css2?family=Libre+Franklin:wght@400;600;800&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light dark;--bg:light-dark(#fbf8f1,#13201a);--ink:light-dark(#1d2620,#eef1ea);--mut:light-dark(#6b746d,#97a39a);--acc:light-dark(#2f6b45,#7fcf98);--band:light-dark(#2f6b45,#1d3a29);--line:light-dark(#e3ddcf,#2a3b31)}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.55 "Libre Franklin",system-ui,sans-serif;overflow-x:clip}
header{background:var(--band);color:#f6f3ea;padding:28px 16px 22px}
.w{max-width:900px;margin:0 auto}
h1{font-weight:800;font-size:clamp(30px,6vw,44px);line-height:1.05;margin:0 0 10px}
.up{opacity:.85;font-size:15px}
main{padding:8px 16px 48px}
h2{font-size:21px;margin:30px 0 6px;color:var(--acc)}
ul{padding-left:20px;margin:0}
li{padding:6px 0;border-bottom:1px solid var(--line)}
.th{display:block;font-size:13px;color:var(--mut);margin-top:2px}
</style></head><body>
<header><div class="w"><h1>In progress</h1><div class="up">Updated Dec 30, 12:34 PM CST · checked every 10 minutes · one short status sentence</div></div></header>
<main class="w">
<!-- RULE: one short item per piece of work, at most 2 lines. Replace old text; never append history. -->

<h2>Needs you</h2>
<ul>
<li><b>Merge <a href="https://github.com/OWNER/REPO/pull/123">PR 123</a></b>: what it changes, in plain words.<span class="th">Thread: exact thread title</span></li>
<li><b>Try build 456 (<a href="https://github.com/OWNER/REPO/actions/runs/789">run 789</a>)</b>: what to look at.<span class="th">Several threads</span></li>
</ul>

<h2>Building now</h2>
<ul>
<li><b>Build 457 (run 790)</b>, everything through PR 124: what it adds; due 1:06 PM.<span class="th">Thread: exact thread title</span></li>
</ul>

<h2>New in build 456 (run 789), from PRs 121 to 123</h2>
<ul>
<li><b>Lead words</b>: one change the owner can see.<span class="th">Thread: exact thread title</span></li>
</ul>

<h2>Todo (waiting for your go)</h2>
<ul>
<li><b>Parked item</b>: what it is and what starts it.</li>
</ul>

<h2>Downloads (CST)</h2>
<ul>
<li><b>Device</b>: build 456, generated 12:18 PM, <a href="https://github.com/OWNER/REPO/releases">download</a>.</li>
</ul>

<h2>Done today (Dec 30)</h2>
<ul>
<li><b>PR 120 merged</b>: what it changed.</li>
</ul>
</main></body></html>
`````

### `decisions/refresh.sh`

`````sh
#!/bin/sh
# Rebuild both pages from origin/ongoing. Output: /home/user/decisions/index.html and /home/user/backlogpage/index.html
set -e
R=/home/user/ari_horse_game; D=/mnt/project-files/decisions
git -C $R fetch -q origin ongoing
python3 -I $D/overlay.py $R /tmp/dd.md /tmp/bl.md  # ongoing plus open PRs that touch the records
T1=$(TZ=America/Chicago date +'%b %-d, %Y, %-I:%M %p')  # rebuild time: always the latest of git, pending.md and the rebuild
T2=$T1
mkdir -p /home/user/decisions /home/user/backlogpage
python3 -I $D/join_lines.py /tmp/dd.md
[ -f $D/line-edits.sed ] && sed -i -f $D/line-edits.sed /tmp/dd.md  # page-only edits of lines already on ongoing
python3 -I $D/tag_status.py /tmp/dd.md /tmp/bl.md >/dev/null
python3 -I $D/build_page.py /tmp/dd.md /home/user/decisions/index.html /tmp/bl.md "$T1 CST"
python3 -I $D/build_backlog_page.py /tmp/bl.md /home/user/backlogpage/index.html "Updated $T2 CST." | cut -c1-12
git -C $R rev-parse origin/ongoing > /home/user/last_built.txt
# report which pages changed since the last publish (ignoring the time stamps)
for p in decisions backlogpage; do
  h=$(sed -E 's/(Last updated: |Updated )[A-Z][a-z]{2} [0-9]+, [0-9]{4}, [0-9]+:[0-9]{2} [AP]M CST//' /home/user/$p/index.html | md5sum | cut -c1-32)
  if [ "$h" != "$(cat /home/user/$p.published 2>/dev/null)" ]; then echo "CHANGED $p"; echo $h > /home/user/$p.pending-hash; fi
done
`````

### `decisions/overlay.py`

`````python
"""Overlay open PRs' changes to the two record files onto origin/ongoing's copies.
Usage: python3 -I overlay.py <repo> <out design-decisions.md> <out request-backlog.md>
Each open PR into ongoing that touches a file is 3-way merged in (merge base -> PR head); a PR that conflicts is skipped."""
import json, subprocess, sys, tempfile, os
R, OUT = sys.argv[1], {"docs/design-decisions.md": sys.argv[2], "docs/request-backlog.md": sys.argv[3]}
def g(*a, ok=False):
    r = subprocess.run(["git", "-C", R, *a], capture_output=True, text=True)
    if r.returncode and not ok: raise SystemExit(r.stderr)
    return r
prs = json.loads(subprocess.run(["gh", "api", "repos/mwtorq/ari_horse_game/pulls?state=open&base=ongoing&per_page=100"], capture_output=True, text=True).stdout)
cur = {f: g("show", f"origin/ongoing:{f}").stdout for f in OUT}
used = []
for pr in prs:
    n = pr["number"]
    if g("fetch", "-q", "origin", f"pull/{n}/head:refs/ovl/{n}", ok=True).returncode: continue
    base = g("merge-base", "origin/ongoing", f"refs/ovl/{n}", ok=True).stdout.strip()
    if not base: continue
    for f in OUT:
        if not g("diff", "--quiet", base, f"refs/ovl/{n}", "--", f, ok=True).returncode: continue
        with tempfile.TemporaryDirectory() as d:
            a, b, c = (os.path.join(d, x) for x in "abc")
            open(a, "w").write(cur[f]); open(b, "w").write(g("show", f"{base}:{f}", ok=True).stdout); open(c, "w").write(g("show", f"refs/ovl/{n}:{f}", ok=True).stdout)
            r = subprocess.run(["git", "merge-file", "-p", a, b, c], capture_output=True, text=True)
            if r.returncode == 0: cur[f] = r.stdout; used.append(f"{n}:{f.split('/')[-1]}")
# Change files (docs/changes/*.md, B812): the ones still waiting on ongoing, then each open PR's own.
import shutil
FOLD = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fold_changes.py")
def changes(ref, base=None):
    if base:
        names = g("diff", "--name-only", "--diff-filter=AM", base, ref, "--", "docs/changes/", ok=True).stdout.split()
    else:
        names = g("ls-tree", "--name-only", f"{ref}:docs/changes/", ok=True).stdout.split()
        names = ["docs/changes/" + x for x in names]
    return [(x, g("show", f"{ref}:{x}", ok=True).stdout) for x in names if x.endswith(".md") and not x.lower().endswith("/readme.md")]
todo = changes("origin/ongoing")
for pr in prs:
    n = pr["number"]; ref = f"refs/ovl/{n}"
    base = g("merge-base", "origin/ongoing", ref, ok=True).stdout.strip()
    if base: todo += [(f"{n}:{x}", y) for x, y in changes(ref, base) if y not in [b for _, b in todo]]
# Queue (queue/*.md, same format): shown on the pages at once, waiting to be moved into the next docs PR.
Q = os.path.join(os.path.dirname(os.path.abspath(__file__)), "queue")
todo += [("queue:" + x, open(os.path.join(Q, x)).read()) for x in sorted(os.listdir(Q)) if x.endswith(".md")] if os.path.isdir(Q) else []
for name, body in todo:
    with tempfile.TemporaryDirectory() as d:
        os.makedirs(os.path.join(d, "docs/changes"))
        for f in OUT: open(os.path.join(d, f), "w").write(cur[f])
        open(os.path.join(d, "docs/changes/x.md"), "w").write(body)
        r = subprocess.run([sys.executable, "-I", FOLD, d], capture_output=True, text=True)
        if r.returncode == 0:
            for f in OUT: cur[f] = open(os.path.join(d, f)).read()
            used.append("change " + name.split("/")[-1])
for f, o in OUT.items(): open(o, "w").write(cur[f])
print("overlaid", " ".join(used) or "none")
`````

### `decisions/fold_changes.py`

`````python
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
  replaces that row where it stands (a status update), as long as its title still starts the same; a new row goes
  at the top of the table under <heading>. An ID that another item already uses is a clash (see fold_backlog).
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


def row_title(row):
    """The row's second cell (its title), lower case, letters and digits only."""
    cells = re.split(r"(?<!\\)\|", row)
    return re.sub(r"[^a-z0-9]+", " ", cells[2].lower()).strip() if len(cells) > 2 else ""


def same_item(a, b):
    """True when two rows with the same ID are the same backlog item: their titles start alike or one holds the
    other's opening words. Two threads that took the same new ID have different titles."""
    a, b = row_title(a), row_title(b)
    if not a or not b:
        return True
    return a[:24] == b[:24] or a[:24] in b or b[:24] in a


def fold_backlog(lines, title, rows, check=False):
    """Fold rows into the table under <title>. Returns a list of problems.

    A row replaces the row with its ID only when that row is the same item (same_item). The row under <title> is
    looked at first, then the rest of the file, so the "Unity coverage" audit table, which repeats old IDs on
    purpose, is only changed when a change file names it. An ID that is taken by a different item is a clash:
    --check fails the PR; the fold itself adds the row as new and warns, so one bad row can't stop the fold.
    """
    where = find_section(lines, title)
    if where is None:
        return ["no heading '%s' in %s" % (title, TARGETS["backlog"])]
    start, end = where
    new, problems = [], []
    for row in rows:
        m = ROW_ID.match(row)
        hit, clash = None, None
        if m:
            order = list(range(start, end)) + [i for i in range(len(lines)) if not start <= i < end]
            for i in order:
                mm = ROW_ID.match(lines[i])
                if mm and mm.group(1) == m.group(1):
                    if same_item(lines[i], row):
                        hit = i
                        break
                    clash = clash if clash is not None else i
        if hit is not None:
            lines[hit] = row
            continue
        if clash is not None:
            note = "%s is already used by another row (\"%s\"); give the new row a free ID, or keep the old " \
                   "row's title to update it" % (m.group(1), re.split(r"(?<!\\)\|", lines[clash])[2].strip()[:60])
            if check:
                problems.append(note)
            else:
                print("::warning title=Change file::" + note)
        new.append(row)
    if new:
        sep = next((i for i in range(start, end) if re.match(r"^\|\s*-{2,}", lines[i])), None)
        if sep is None:
            return problems + ["no table under '%s' in %s" % (title, TARGETS["backlog"])]
        lines[sep + 1:sep + 1] = new
    return problems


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
            if kind == "backlog":
                errs = fold_backlog(docs[kind], title, body, check)
            else:
                err = fold_decisions(docs[kind], title, body)
                errs = [err] if err else []
            problems += ["%s: %s" % (path, e) for e in errs]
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
`````

### `decisions/join_lines.py`

`````python
"""Join one-sentence-per-line markdown (B812) back into whole lines: an indented line after a bullet
(or after another such line) and a plain line after a plain paragraph line are joined with a space."""
import sys
p = sys.argv[1]; out = []
for l in open(p, encoding="utf-8").read().split("\n"):
    prev = out[-1] if out else ""
    plain = lambda s: s.strip() and not s.lstrip().startswith(("-", "#", "|", ">", "<", "*", "```")) and not s[:1].isdigit()
    if out and prev.strip() and l.startswith("  ") and l.strip() and not l.lstrip().startswith(("- ", "|")) and (prev.lstrip().startswith("- ") or prev.startswith("  ") or True) and not prev.startswith("|"):
        out[-1] = prev.rstrip() + " " + l.strip()
    elif out and plain(prev) and plain(l) and not l.startswith(" ") and not prev.startswith("#"):
        out[-1] = prev.rstrip() + " " + l.strip()
    else:
        out.append(l)
open(p, "w", encoding="utf-8").write("\n".join(out))
`````

### `decisions/tag_status.py`

`````python
import re,sys
exec(open('/mnt/project-files/decisions/build_backlog_page.py').read().split('def kind')[0].split('src =')[0]) if False else None
src=sys.argv[1]
def kind(section,status):
    s=(status or "").lower()
    if "Superseded" in section: return "old"
    if s.startswith("standing") or "Standing rules" in section or "mandate" in section.lower(): return "rule"
    if section.startswith("Done") or s.startswith("done") or s.startswith("user:"): return "done"
    if s.startswith("in progress") or s.startswith("open (in progress"): return "prog"
    if s.startswith(("open","diagnosed","todo","to do","noted","planned","queued","on hold","not started")): return "open"
    return "built"
K={}; sec=""; BL=sys.argv[2] if len(sys.argv)>2 else 'docs/request-backlog.md'
for ln in open(BL):
    if ln.startswith('## '): sec=ln[3:].strip(); continue
    m=re.match(r'^\| ((?:B|D)\d+) \|',ln)
    if m and m.group(1) not in K:
        c=ln.split('|'); K[m.group(1)]=kind(sec,c[3].strip() if len(c)>3 else '')
rank={'open':0,'prog':1,'built':2,'done':3,'rule':4,'old':5}
lab={'open':'planned','prog':'in progress','built':'built, awaiting your check','done':'confirmed by you','rule':'standing rule'}
L=open(src).read().split('\n'); n=0; insec=False
for i,l in enumerate(L):
    if l.startswith('## '): insec=bool(re.match(r'## \d+\.',l)) and not l.startswith('## 24.')
    if not insec or not l.startswith('- ') or l.startswith('- ~~'): continue
    l2=re.sub(r' _\(Status: [^)]*\)_$','',l)
    ids=[x for x in re.findall(r'\b([BD]\d+)\b',l2) if x in K and K[x]!='old']
    if not ids: 
        if l2!=l: L[i]=l2; n+=1
        continue
    k=min((K[x] for x in ids),key=lambda x:rank[x])
    new=l2+f' _(Status: {lab[k]})_'
    if new!=l: L[i]=new; n+=1
open(src,'w').write('\n'.join(L)); print('tagged',n)
`````

### `decisions/build_page.py`

`````python
"""Build the design decisions page from docs/design-decisions.md.
Usage: python3 -I build_page.py <design-decisions.md> <out index.html>"""
import html, os, re, sys
REPO = "https://github.com/mwtorq/ari_horse_game/blob/ongoing/"
src, out = sys.argv[1], sys.argv[2]
STAMP = sys.argv[4] if len(sys.argv) > 4 else None  # e.g. 'Dec 23, 2026, 4:16 PM CST': latest change on ongoing
lines = open(src, encoding="utf-8").read().split("\n")
_pend = os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), "pending.md")
if os.path.exists(_pend):
    _pl = [l for l in open(_pend, encoding="utf-8").read().split("\n") if l.startswith("- ")]
    if _pl:
        _i = next(i for i, l in enumerate(lines) if l.startswith("## ") and not l.startswith("## Contents"))
        lines[_i:_i] = ["## Just decided, not in the game yet", "", "Your newest decisions, added as you make them. Each moves into its section below once its work merges.", ""] + _pl + [""]
if STAMP:
    lines = [re.sub(r"Last updated: [^(]*?(\s*\()", lambda m: "Last updated: " + STAMP + m.group(1), l, count=1) if l.startswith("Last updated") or "Last updated:" in l else l for l in lines]

def slug(s):
    s = re.sub(r"[^\w\- ]", "", s.lower()).strip()
    return re.sub(r" ", "-", s)

def inline(s):
    s = html.escape(s, quote=False)
    s = re.sub(r"`([^`]+)`", r"<code>\1</code>", s)
    s = re.sub(r"~~(.+?)~~", r"<s>\1</s>", s)
    s = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", s)
    s = re.sub(r" _\(Status: ([^)]*)\)_$", lambda m: f' <span class="st st-{m.group(1).split(",")[0].split()[0]}">{m.group(1)}</span>', s)
    s = re.sub(r"(?<![\w*])\*([^*]+)\*(?![\w*])", r"<i>\1</i>", s)
    def link(m):
        text, url = m.group(1), m.group(2)
        if url.startswith("#"):
            return f'<a href="{url}">{text}</a>'
        if not url.startswith("http"):
            url = REPO + ("docs/" + url if not url.startswith("../") else url[3:])
        return f'<a href="{html.escape(url)}">{text}</a>'
    return re.sub(r"\[([^\]]+)\]\(([^)]+)\)", link, s)

body, nav, title, intro_done = [], [], "", False
in_list = None

import json, os
BL = "https://claude.ai/artifact/MmHzAa2p1FzZgTFcrhpRuC"
GH = "https://github.com/mwtorq/ari_horse_game/blob/ongoing/docs/"
CHAT = "https://claude.ai/code/project/chan_01RNqekqPkBaSG4BcnFrLLDT?overviewTab=parasol&amp;parasolOver="
_sf = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sources.json")
SOURCES = json.load(open(_sf, encoding="utf-8")) if os.path.exists(_sf) else []
PROMPTS = {}
if len(sys.argv) > 3:  # backlog file: ID -> (title = the user's words, source, date)
    for ln in open(sys.argv[3], encoding="utf-8"):
        if not ln.startswith("|"): continue
        c = [x.strip() for x in re.split(r"(?<!\\)\|", ln.strip())[1:-1]]
        if len(c) >= 2 and re.match(r"^(B\d+|D\d+|AHG-\d+)$", c[0]) and c[0] not in PROMPTS:
            PROMPTS[c[0]] = c[1]
def src(t):
    """Links to where the user said it: chat message, backlog row, handoff or design file."""
    out = []
    quotes = []; nolink = []
    for key, thread, label, *words in SOURCES:
        if key in t:
            if thread: out.append(("", "thread \"Record every design decision\""))
            else: nolink.append(1)
            if words and words[0]: quotes.append(f"<p>{inline(words[0])}</p>")
    for b in dict.fromkeys(re.findall(r"\b((?:B|D)\d{1,4}|AHG-\d+)\b", t)):
        if b in PROMPTS: quotes.append(f"<p><b>{b}:</b> {inline(PROMPTS[b])}</p>")
        else: out.append((BL, b))
    if quotes and re.search(r"Design points?\b", t): out.append((GH + "game-design-42.md", "design list"))
    if quotes:
        q = '<details class="pr"><summary>Original prompt' + ("s" if len(quotes) > 1 else "") + '</summary>' + "".join(quotes) + "</details>"
        if nolink and not out: return q + ' <span class="src">Source: your message in the project chat, at the time shown</span>'
        return q + ((' <span class="src">Source: ' + ", ".join((f'<a href="{u}">{html.escape(l)}</a>' if u else html.escape(l)) for u, l in out) + "</span>") if out else "")
    if not out:
        if re.search(r"Design points?\b", t): out.append((GH + "game-design-42.md", "design list"))
        elif re.search(r"\b(Nov \d|Nov \(|Dec 1[0-7]\b)", t) or not re.search(r"\bDec \d", t):
            out.append((GH + "build-handoff.md", "handoff prompts"))
    if not out: return ' <span class="src">Source: the project chat, at the time shown (exact message not located)</span>'
    return ' <span class="src">Source: ' + ", ".join((f'<a href="{u}">{html.escape(l)}</a>' if u else html.escape(l)) for u, l in out) + "</span>"

# ---- phone-first page (B1698): one-line decisions, details folded, recent first, search ----
MON = {"Nov": 11, "Dec": 12, "Jan": 1, "Feb": 2, "Mar": 3}
WHEN = r"(?:(?:Nov|Dec|Jan|Feb|Mar)\b|20\d\d-\d\d-\d\d|Design points?\b)"
def split_first(t):
    """First sentence and the rest, cut only where bold, strike, code, quotes and brackets are closed."""
    for m in re.finditer(r"(?<=[.!?])[\"')*~]*\s+(?=\S)", t):
        a = t[:m.end()].rstrip(); b = t[m.end():]
        if len(a) < 12 or re.search(r"\b(vs|e\.g|i\.e|St|Mr|Mrs|No)\.$", a): continue
        if a.count("**") % 2 or a.count("~~") % 2 or a.count("`") % 2 or a.count('"') % 2: continue
        if a.count("(") != a.count(")") or a.count("[") != a.count("]"): continue
        return a, b
    return t, ""
def key(label):
    m = re.search(r"\b(Nov|Dec|Jan|Feb|Mar) (\d{1,2})\b", label); d = re.match(r"(\d{4})-(\d\d)-(\d\d)", label)
    if not m and not d: return 0
    y, mo, da = (int(x) for x in d.groups()) if d else (2026 if MON[m.group(1)] > 10 else 2027, MON[m.group(1)], int(m.group(2)))
    h = re.search(r"(\d+)(?::(\d\d))? ([AP])M", label); mins = 0
    if h: mins = (int(h.group(1)) % 12 + (12 if h.group(3) == "P" else 0)) * 60 + int(h.group(2) or 0)
    return ((y * 100 + mo) * 100 + da) * 10000 + mins
ENTRIES = []
def entry(t, area):
    raw = t; old = t.startswith("~~"); st = ""
    m = re.search(r" _\(Status: ([^)]*)\)_$", t)
    if m: st = m.group(1); t = t[:m.start()]
    label = ""
    m = re.match(r"^(~~)?\*\*(" + WHEN + r"[^*]*?):\*\*\s*", t) or re.match(r"^(~~)?(" + WHEN + r"[^:]*?(?::\d\d [AP]M[^:]*?)?):\s+", t)
    if m: label = m.group(2); t = (m.group(1) or "") + t[m.end():]
    a, b = split_first(t)
    a = a[0].upper() + a[1:] if a[0].islower() else a
    e = dict(area=area, k=key(label), old=old, st=st, label=label, a=a, b=b, src=src(raw), kids=[], n=len(ENTRIES))
    ENTRIES.append(e); return e
def show(e, where=False):
    lab = re.sub(r"\s*\([^)]*\)|, 20\d\d(?=,|$)| CST", "", e["label"])
    d = re.match(r"(\d{4})-(\d\d)-(\d\d)$", lab)
    if d: lab = {"11": "Nov", "12": "Dec"}.get(d.group(2), d.group(2)) + " " + str(int(d.group(3)))
    stc = "old" if e["old"] else (e["st"].split(",")[0].split() or ["none"])[0]
    stt = "replaced" if e["old"] else e["st"]
    meta = [f"<span>{html.escape(x)}</span>" for x in ([lab] if lab else []) + ([e["area"]] if where else [])]
    if stt: meta.append(f'<span class="t t-{stc}">{html.escape(stt[0].upper() + stt[1:])}</span>')
    body = (f"<p>{inline(e['b'])}</p>" if e["b"] else "")
    if e["kids"]: body += "<ul>" + "".join(f"<li>{inline(k)}{src(k)}</li>" for k in e["kids"]) + "</ul>"
    foot = [x for x in ([e["label"]] if e["label"] and e["label"] != lab else []) + ([e["st"]] if e["old"] and e["st"] else [])]
    if foot: body += f'<p class="src">{html.escape(" · ".join(foot))}</p>'
    return (f'<details class="d{" old" if e["old"] else ""}" data-s="{stc}" data-k="{e["k"]}"><summary><span class="m">{"".join(meta)}</span>'
            f'<span class="x">{inline(e["a"])}</span></summary><div class="b">{body}{e["src"]}</div></details>')

title, about, areas, cur = "", [], [], None
for ln in lines:
    if ln.startswith("# "): title = ln[2:].strip(); continue
    if ln.startswith("## "):
        h = ln[3:].strip()
        if h == "Contents": cur = "toc"; continue
        cur = dict(id=slug(h), name=re.sub(r"^\d+\.\s*", "", h), groups=[["", [], []]]); areas.append(cur); continue
    if not ln.strip() or ln.strip() == "---" or cur == "toc": continue
    if cur is None: about.append(ln); continue
    if ln.startswith("### "): cur["groups"].append([ln[4:].strip().replace(" (newest last)", ""), [], []]); continue
    g = cur["groups"][-1]
    if re.match(r"^\s+- ", ln) and g[1]: g[1][-1]["kids"].append(ln.strip()[2:]); continue
    m = re.match(r"^(?:- |\d+\. )(.*)", ln)
    if m: g[1].append(entry(m.group(1), cur["name"]))
    else: g[2].append(ln.strip())
def newest(es): return sorted(es, key=lambda e: (-e["k"], -e["n"]))
def area_html(a):
    es = [e for g in a["groups"] for e in g[1]]; live = [e for e in es if not e["old"]]; dead = newest([e for e in es if e["old"]])
    out = ""
    for name, items, notes in a["groups"]:
        out += (f"<h3>{inline(name)}</h3>" if name else "") + "".join(f'<p class="n">{inline(n)}</p>' for n in notes)
        out += "".join(show(e) for e in newest([e for e in items if not e["old"]]))
    if dead: out += f'<details class="r"><summary>{len(dead)} replaced decision{"s" if len(dead) > 1 else ""}</summary>' + "".join(show(e) for e in dead) + "</details>"
    return f'<details class="a" id="{a["id"]}"><summary><h2>{html.escape(a["name"])}</h2><span class="c">{len(live)}</span></summary>{out}</details>'
still = [a for a in areas if a["name"] == "Decisions still open"]; just = [a for a in areas if a["name"].startswith("Just decided")]
rest = "".join(area_html(a) for a in just + still + [a for a in areas if a not in still + just])
recent = "".join(show(e, True) for e in newest([e for e in ENTRIES if e["k"] and not e["old"]])[:10])
ab = ""
for ln in about:
    if ln.startswith("- "): ab += ("" if ab.endswith("</li>") else "<ul>") + f"<li>{inline(ln[2:])}</li>"
    else: ab += ("</ul>" if ab.endswith("</li>") else "") + f"<p>{inline(ln)}</p>"
if ab.endswith("</li>"): ab += "</ul>"
CSS = """
:root{color-scheme:light dark;--bg:light-dark(#fbf8f1,#13201a);--ink:light-dark(#1d2620,#eef1ea);--mut:light-dark(#5f6962,#a0aca3);--acc:light-dark(#2f6b45,#7fcf98);--band:light-dark(#2f6b45,#1d3a29);--line:light-dark(#e3ddcf,#2a3b31);--chip:light-dark(#efe9dc,#1b2c22);--built:light-dark(#8a5a00,#e8bd6a);--prog:light-dark(#244f99,#9dbdf2);--plan:light-dark(#6a2f86,#d2a5e8)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}[hidden]{display:none!important}
html{scroll-padding-top:124px}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.45 "Libre Franklin",system-ui,sans-serif;overflow-x:clip}
.w{max-width:820px;margin:0 auto;padding-inline:16px}
header{background:var(--band);color:#f6f3ea;padding:20px 0 16px}
h1{font-weight:800;font-size:clamp(28px,6vw,40px);line-height:1.05;margin:0 0 6px}
header p{margin:0;font-size:14px;opacity:.9}
.bar{position:sticky;top:0;z-index:2;background:var(--bg);border-bottom:1px solid var(--line);padding:10px 0 8px}
input{width:100%;height:46px;border:1px solid var(--mut);border-radius:10px;background:light-dark(#fff,#0e1813);color:var(--ink);font:inherit;padding:0 14px}
input:focus-visible,button:focus-visible,summary:focus-visible{outline:3px solid var(--acc);outline-offset:1px}
.f{display:flex;gap:8px;overflow-x:auto;padding-top:8px;scrollbar-width:none}
button{flex:none;min-height:40px;border:1px solid var(--line);border-radius:20px;background:var(--chip);color:var(--ink);font:600 14px/1 inherit;font-family:inherit;padding:0 14px;cursor:pointer}
button[aria-pressed=true]{background:var(--acc);color:light-dark(#fff,#0e1813);border-color:var(--acc)}
main{padding-block:4px 48px}
h2{font-size:18px;line-height:1.25;margin:0;color:var(--acc);font-weight:700}
.top{margin:18px 0 4px}h3{font-size:15px;margin:18px 0 2px;color:var(--mut)}
summary{cursor:pointer;list-style:none}summary::-webkit-details-marker{display:none}
.a{border-bottom:1px solid var(--line)}
.a>summary{display:flex;align-items:center;gap:10px;min-height:52px;padding:10px 0}
.a>summary h2{flex:1}.c{color:var(--mut);font-size:14px}
.a>summary::after,.d>summary::after{content:"";width:8px;height:8px;border:solid var(--mut);border-width:0 2px 2px 0;transform:rotate(45deg);flex:none;margin:0 4px 4px 2px}
.a[open]>summary::after,.d[open]>summary::after{transform:rotate(225deg);margin-bottom:-4px}
.a[open]>summary{border-bottom:2px solid var(--acc)}
.d{border-bottom:1px solid var(--line)}
.d>summary{position:relative;padding:10px 26px 10px 0}
.d>summary::after{position:absolute;right:0;top:18px}
.m{display:flex;flex-wrap:wrap;gap:0 12px;font-size:13px;color:var(--mut)}
.x{display:-webkit-box;-webkit-box-orient:vertical;-webkit-line-clamp:2;overflow:hidden;overflow-wrap:anywhere}
.d[open] .x{display:block}
.t{font-weight:600}.t-confirmed{color:var(--acc)}.t-built{color:var(--built)}.t-in{color:var(--prog)}.t-planned{color:var(--plan)}
.b{padding:0 0 12px;font-size:15px}.b p{margin:0 0 8px}.b ul{margin:0 0 8px;padding-left:18px}.b li{padding:4px 0}
.old .x{color:var(--mut)}.r>summary{padding:14px 0;color:var(--acc);font-weight:600;font-size:15px}
.pr{font-size:14px}.pr summary{color:var(--acc);font-weight:600;padding:8px 0}.pr p{margin:0 0 8px;padding-left:12px;overflow-wrap:anywhere}
.src{display:block;font-size:13px;color:var(--mut)}.n{color:var(--mut);font-size:15px;margin:10px 0}
.st{font-size:13px;font-weight:600;color:var(--mut)}
#more{margin:12px 0 8px}#none{padding:24px 0;color:var(--mut)}
code{font-size:14px;background:var(--chip);padding:1px 4px;border-radius:4px;overflow-wrap:anywhere}a{color:var(--acc);overflow-wrap:anywhere}s{color:var(--mut)}
"""
JS = """{
const $=q=>[...document.querySelectorAll(q)],id=i=>document.getElementById(i);
const all=$('.a .d'),areas=$('.a'),reps=$('.r'),low=new Map(all.map(d=>[d,(d.closest('.a').querySelector('h2').textContent+' '+d.textContent).toLowerCase()]));
let st='',was=false;
const run=()=>{
 const w=id('q').value.toLowerCase().trim().split(/\\s+/).filter(Boolean),on=!!(w.length||st);let n=0;
 for(const d of all){const ok=(!st||d.dataset.s===st)&&w.every(x=>low.get(d).includes(x));d.hidden=!ok;if(ok)n++}
 for(const r of reps){r.hidden=on&&!r.querySelector('.d:not([hidden])');if(on)r.open=!r.hidden;else if(was)r.open=false}
 for(const a of areas){const c=a.querySelectorAll('.d:not([hidden])').length;a.hidden=on&&!c;if(on)a.open=!!c;else if(was)a.open=false;
  a.querySelector('.c').textContent=on?c:a.dataset.c;for(const h of a.querySelectorAll('h3,.n'))h.hidden=on}
 id('recent').hidden=on;id('none').hidden=!on||n>0;id('by').textContent=on?n+(n===1?' match':' matches'):'By area';was=on};
for(const a of areas)a.dataset.c=a.querySelector('.c').textContent;
id('q').addEventListener('input',run);
for(const b of $('.f button'))b.addEventListener('click',()=>{st=b.dataset.f;for(const o of $('.f button'))o.setAttribute('aria-pressed',o===b);run();if(scrollY>200)scrollTo(0,document.querySelector('.bar').offsetTop)});
const byDate=all.filter(d=>+d.dataset.k&&d.dataset.s!=='old').map((d,i)=>[+d.dataset.k,i,d]).sort((a,b)=>b[0]-a[0]);
const seen=new Set($('#recent .d').map(d=>d.dataset.k+d.querySelector('.x').textContent));
const left=byDate.map(x=>x[2]).filter(d=>!seen.has(d.dataset.k+d.querySelector('.x').textContent));
id('more').addEventListener('click',()=>{for(const d of left.splice(0,20)){const c=d.cloneNode(true),s=document.createElement('span');c.open=false;s.textContent=d.closest('.a').querySelector('h2').textContent;c.querySelector('.m span').after(s);id('more').before(c)}if(!left.length)id('more').hidden=true});
const go=()=>{const t=location.hash&&id(decodeURIComponent(location.hash.slice(1)));if(t&&t.matches('.a')){t.open=true;t.scrollIntoView()}};addEventListener('hashchange',go);go();
}"""
T = html.escape(title.replace("A Horse Chapter: ", "").replace(" record", "")); T = T[:1].upper() + T[1:]
live = sum(not e["old"] for e in ENTRIES)
chips = "".join(f'<button data-f="{f}" aria-pressed="{"false" if f else "true"}">{t}</button>' for f, t in
    [("", "All"), ("built", "To check"), ("in", "In progress"), ("planned", "Planned"), ("confirmed", "Confirmed"), ("standing", "Rules"), ("old", "Replaced")] if not f or any((f == "old" and e["old"]) or (not e["old"] and e["st"].startswith(f)) for e in ENTRIES))
page = f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Design decisions</title>
<meta name="claude:search" content="A dated record of every design decision for a horse ranch game. Newest decisions come first, then folded areas such as world, horses, riding, shows and economy, with a search box and status filters. Each decision is one line that opens to its details, original prompt and source. A skimmable reference page in deep green and cream.">
<link href="https://fonts.googleapis.com/css2?family=Libre+Franklin:wght@400;600;700;800&display=swap" rel="stylesheet">
<style>{CSS}</style></head><body>
<header><div class="w"><h1>{T}</h1><p>{live} in force, {len(ENTRIES)-live} replaced. Last updated: {STAMP or ""}</p></div></header>
<div class="bar"><div class="w"><input id="q" type="search" placeholder="Search decisions" aria-label="Search decisions" autocomplete="off"><div class="f">{chips}</div></div></div>
<main class="w">
<section id="recent"><h2 class="top">Recent</h2>{recent}<button id="more">Show 20 more</button></section>
<h2 class="top" id="by">By area</h2>
<p id="none" hidden>No decision matches. Try fewer words or another filter.</p>
{rest}
<details class="r" id="about"><summary>About this record</summary>{ab}</details>
</main><script>{JS}</script></body></html>"""
open(out, "w", encoding="utf-8").write(page)
print("sections", len(areas), "decisions", len(ENTRIES), "bytes", len(page))
`````

### `decisions/build_backlog_page.py`

`````python
"""Build the complete backlog page from docs/request-backlog.md.
Usage: python3 -I build_backlog_page.py <request-backlog.md> <out index.html> "<updated text>" """
import html, re, sys
src, out, updated = sys.argv[1], sys.argv[2], sys.argv[3]
REPO = "https://github.com/mwtorq/ari_horse_game/blob/ongoing/docs/request-backlog.md"

AREAS = [  # (first, last, area) by B-number, from the ranges the threads were given
 (400,409,"World"),(510,529,"World"),(150,152,"World"),(171,175,"World"),(196,198,"World"),(290,292,"World"),(342,345,"World"),(106,112,"World"),
 (410,419,"Horses and riding"),(450,486,"Horses and riding"),(530,542,"Horses and riding"),(570,572,"Horses and riding"),(620,636,"Horses and riding"),(321,328,"Horses and riding"),
 (420,429,"Economy and shops"),(550,559,"Economy and shops"),(250,253,"Economy and shops"),(600,609,"Economy and shops"),
 (430,439,"Rider and clothes"),(270,273,"Rider and clothes"),(440,449,"Graphics style"),
 (487,499,"Horse breeds and sales"),(500,509,"Horse training"),(560,569,"Camera"),
 (300,308,"People"),(573,579,"People"),(642,643,"People"),(180,183,"People"),
 (580,589,"Opening story"),(330,334,"Opening story"),(205,206,"Opening story"),(231,232,"Opening story"),
 (590,599,"Sound"),(140,141,"Sound"),(610,612,"Builds"),(640,641,"Docs"),(650,650,"Docs"),(260,267,"Barn and gear"),(310,315,"Design gaps"),
]
WORDS = [("Opening story",r"opening|phone|nyc|car ride"),("Sound",r"sound|noise"),("Builds",r"\bipa\b|\bci\b|actions|build|sidestore|workflow|bundle"),
 ("Docs",r"readme|backlog|handoff"),("World",r"map|town|cave|beach|desert|world|city|farm|shop.*enter|landmark|road"),
 ("People",r"people|townsfolk|rider.*face|human|hair|npc"),("Graphics style",r"graphic|realis|blocky|minecraft|look|art |texture|grass|tree"),
 ("Economy and shops",r"coin|shop|sell|buy|gem|xp|store"),("Horses and riding",r"horse|gait|jump|ride|riding|stall|barn|saddle|tack|dressage|race|barrel|hay|trough|water"),
 ("Accounts and saves",r"account|profile|login|save|mfa")]
def area(id_, title):
    m = re.match(r"B(\d+)$", id_ or "")
    if m:
        n = int(m.group(1))
        for a, b, name in AREAS:
            if a <= n <= b: return name
    t = title.lower()
    for name, pat in WORDS:
        if re.search(pat, t): return name
    return "General"

def inline(s):
    s = html.escape(s, quote=False)
    s = re.sub(r"`([^`]+)`", r"<code>\1</code>", s)
    s = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", s)
    def link(m):
        text, url = m.group(1), m.group(2)
        if url.startswith("https://github.com/") or url.startswith("https://claude.ai/"):
            return f'<a href="{html.escape(url)}">{text}</a>'
        return text  # old-store and relative links don't open from the page
    return re.sub(r"\[([^\]]+)\]\(([^)]+)\)", link, s)

def cells(line):
    parts = re.split(r"(?<!\\)\|", line.strip())
    return [p.strip().replace("\\|", "|") for p in parts[1:-1]]

def kind(section, status):
    s = (status or "").lower()
    if "Superseded" in section or s.startswith(("closed", "superseded")): return "old", "Superseded"
    if s.startswith("standing rule"): return "rule", "Standing rule"
    if "Standing rules" in section or "mandate" in section.lower(): return "rule", "Standing rule"
    if section.startswith("Done") or s.startswith("done") or s.startswith("user:") : return "done", "Done"
    if "audit" in section.lower(): return "audit", "Checked Dec 19"
    if s.startswith("in progress") or s.startswith("open (in progress"): return "prog", "In progress"
    if s.startswith(("open","diagnosed","todo","to do","noted","planned","queued","on hold","not started")): return "open", "Open"
    if s.startswith("done"): return "done", "Done"
    return "built", "Built, awaiting your check"

sections, cur, sub, header = [], None, "", None
for ln in open(src, encoding="utf-8"):
    ln = ln.rstrip("\n")
    if ln.startswith("## "):
        cur = {"name": ln[3:].strip(), "rows": [], "notes": []}; sections.append(cur); sub = ""; header = None; continue
    if ln.startswith("### "):
        sub = ln[4:].strip(); header = None; continue
    if cur is None: continue
    if ln.startswith("|"):
        if re.match(r"^\|\s*:?-", ln): continue
        c = cells(ln)
        if c and c[0] in ("ID", "Mandate"): header = [x.lower() for x in c]; continue
        h = header or ["id", "title", "status"]
        d = dict(zip(h, c)); d["_sub"] = sub; d["_extra"] = c[len(h):]
        cur["rows"].append(d)
    elif ln.strip() and not ln.startswith("---"):
        if not cur["rows"]: cur["notes"].append(ln)

counts, body, nav = {}, [], []
seen_ids = set()
total = 0
for sec in sections:
    if not sec["rows"]: continue
    sid = re.sub(r"[^a-z0-9]+", "-", sec["name"].lower()).strip("-")
    nav.append((sid, sec["name"], len(sec["rows"])))
    body.append(f'<section><h2 id="{sid}">{html.escape(sec["name"])} <span class="n">{len(sec["rows"])}</span></h2>')
    last_sub = None
    for d in sec["rows"]:
        total += 1
        if d["_sub"] and d["_sub"] != last_sub:
            last_sub = d["_sub"]; body.append(f"<h3>{html.escape(last_sub)}</h3>")
        id_ = d.get("id", "")
        title = d.get("title") or d.get("ask") or d.get("mandate") or ""
        status = d.get("status") or d.get("how it was confirmed") or d.get("landed") or d.get("verdict") or d.get("why superseded") or ""
        k, label = kind(sec["name"], d.get("status") if "status" in d else ("done" if sec["name"].startswith("Done") else status))
        counts[label] = counts.get(label, 0) + 1
        ar = area(id_, title)
        extra = []
        for key, name in (("status","Status"),("how it was confirmed","Confirmed"),("landed","Landed"),("verdict","Verdict"),("why superseded","Why superseded"),
                          ("in the unity game today","In the Unity game"),("detail","Detail"),("repeated","Repeated"),("source","Source"),("related","Related")):
            if d.get(key): extra.append(f"<p><b>{name}:</b> {inline(d[key])}</p>")
        for x in d["_extra"]:
            if x: extra.append(f"<p>{inline(x)}</p>")
        date = d.get("date", "")
        anchor = ""
        if id_ and id_ not in seen_ids and re.match(r"^[A-Za-z0-9-]+$", id_):
            seen_ids.add(id_); anchor = f' id="{id_}"'

        body.append(f'<details{anchor} class="r {k}" data-k="{k}"><summary><span class="id">{html.escape(id_)}</span>'
                    f'<span class="t">{inline(title)}</span><span class="m"><span class="b">{label}</span>'
                    f'<span>{html.escape(ar)}</span><span>{html.escape(date)}</span></span></summary>{"".join(extra)}</details>')
    body.append("</section>")

order = ["Open", "In progress", "Built, awaiting your check", "Done", "Standing rule", "Superseded", "Checked Dec 19"]
keys = {"Open":"open","In progress":"prog","Built, awaiting your check":"built","Done":"done","Standing rule":"rule","Superseded":"old","Checked Dec 19":"audit"}
chips = '<button data-f="" class="on">All ' + str(total) + '</button>' + "".join(
    f'<button data-f="{keys[o]}">{o} {counts[o]}</button>' for o in order if o in counts)
navhtml = "".join(f'<a href="#{s}">{html.escape(n)} ({c})</a>' for s, n, c in nav)
page = f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Backlog</title>
<meta name="claude:search" content="The complete request and bug backlog for a horse ranch game: every row with its ID, title, status, area and date, with details that open on tap. A search box and status filters narrow the list. Deep green and cream palette.">
<link href="https://fonts.googleapis.com/css2?family=Libre+Franklin:wght@400;600;800&display=swap" rel="stylesheet">
<style>
:root{{color-scheme:light dark;--bg:light-dark(#fbf8f1,#13201a);--ink:light-dark(#1d2620,#eef1ea);--mut:light-dark(#6b746d,#97a39a);--acc:light-dark(#2f6b45,#7fcf98);--band:light-dark(#2f6b45,#1d3a29);--line:light-dark(#e3ddcf,#2a3b31);--chip:light-dark(#efe9dc,#1b2c22);--warn:light-dark(#b06d0c,#e0a045)}}
:root[data-theme=light]{{color-scheme:light}}:root[data-theme=dark]{{color-scheme:dark}}
*{{box-sizing:border-box;min-width:0}}
body{{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 "Libre Franklin",system-ui,sans-serif;overflow-x:clip;overflow-wrap:anywhere}}
header{{background:var(--band);color:#f6f3ea;padding:28px 16px 22px}}
header a{{color:#f6f3ea}}
.w{{max-width:900px;margin:0 auto}}
h1{{font-weight:800;font-size:clamp(30px,6vw,44px);line-height:1.05;margin:0 0 8px}}
header p{{margin:0;opacity:.85}}
.bar{{background:var(--chip);border-bottom:1px solid var(--line);padding:12px 16px;position:sticky;top:0;z-index:2}}
input{{width:100%;font:16px "Libre Franklin",system-ui,sans-serif;padding:10px 12px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink)}}
.chips{{display:flex;flex-wrap:wrap;gap:6px;margin-top:8px}}
button{{font:600 13px "Libre Franklin",system-ui,sans-serif;padding:7px 10px;border-radius:999px;border:1px solid var(--line);background:var(--bg);color:var(--ink);cursor:pointer}}
button.on{{background:var(--acc);color:var(--bg);border-color:var(--acc)}}
nav a{{display:block;padding:4px 0;color:var(--acc);text-decoration:none;font-weight:600;font-size:15px}}
main{{padding:8px 16px 48px}}
h2{{font-size:21px;margin:28px 0 6px;color:var(--acc)}}
h2 .n{{font-size:14px;color:var(--mut);font-weight:600}}
h3{{font-size:15px;margin:16px 0 4px;color:var(--mut)}}
details{{border-bottom:1px solid var(--line);padding:8px 0}}
summary{{cursor:pointer;display:grid;grid-template-columns:52px minmax(0,1fr);gap:2px 8px;list-style:none}}
summary::-webkit-details-marker{{display:none}}
.id{{font-weight:800;color:var(--acc)}}
.m{{grid-column:2;display:flex;flex-wrap:wrap;gap:4px 12px;font-size:13px;color:var(--mut)}}
.b{{font-weight:600;color:var(--acc)}}
.open .b,.prog .b{{color:var(--warn)}}.done .b,.old .b,.audit .b{{color:var(--mut)}}
.old .t{{color:var(--mut)}}
details p{{margin:8px 0 0 60px;font-size:15px;overflow-wrap:anywhere}}
@media(max-width:600px){{details p{{margin-left:0}}}}
code{{font-size:13px;background:var(--chip);padding:1px 4px;border-radius:4px;overflow-wrap:anywhere}}
a{{color:var(--acc)}}
#none{{display:none;padding:24px 0;color:var(--mut)}}
</style></head><body>
<header><div class="w"><h1>Backlog</h1><p>Every request, bug, rule and ban, {total} rows. {html.escape(updated)} Tap a row for its detail. The source is <a href="{REPO}">docs/request-backlog.md</a>.</p></div></header>
<div class="bar"><div class="w"><input id="q" type="search" placeholder="Search by ID or words, such as B626 or stirrups" aria-label="Search the backlog"><div class="chips" id="chips">{chips}</div></div></div>
<main class="w">
<nav>{navhtml}</nav>
<p id="none">Nothing matches.</p>
{chr(10).join(body)}
</main>
<script>{{
const q=document.getElementById('q'),chips=document.getElementById('chips'),rows=[...document.querySelectorAll('details.r')],secs=[...document.querySelectorAll('section')],none=document.getElementById('none');
let f='';const text=rows.map(r=>r.textContent.toLowerCase());
function run(){{const s=q.value.trim().toLowerCase();let any=0;rows.forEach((r,i)=>{{const ok=(!f||r.dataset.k===f)&&(!s||text[i].includes(s));r.hidden=!ok;any+=ok}});
secs.forEach(x=>x.hidden=!x.querySelector('details.r:not([hidden])'));none.style.display=any?'none':'block'}}
q.addEventListener('input',run);
function go(){{const h=decodeURIComponent(location.hash.slice(1));const r=h&&document.getElementById(h);if(r&&r.tagName==='DETAILS'){{r.open=true;r.scrollIntoView({{block:'center'}})}}}}
addEventListener('hashchange',go);go();
chips.addEventListener('click',e=>{{const b=e.target.closest('button');if(!b)return;f=b.dataset.f;[...chips.children].forEach(c=>c.classList.toggle('on',c===b));run()}});
}}</script>
</body></html>"""
open(out, "w", encoding="utf-8").write(page)
print("rows", total, counts, "bytes", len(page))
`````

### `decisions/take-id.sh`

`````sh
#!/bin/sh
# Take backlog IDs without clashes: sh take-id.sh <how many> "<thread and what for>"
# Prints the IDs you now own. The log of who took what is taken-ids.txt.
# Each ID is claimed by making the folder ids/B<n>, which only one thread can do.
# (next-id.txt alone gave B1651 and B1652 out twice on Dec 26: the shared folder can show an old copy of a file.)
D=/mnt/project-files/decisions; n=${1:-1}; who=${2:-unnamed}
a=$(cat "$D/next-id.txt" "$D/taken-ids.txt" 2>/dev/null | sed -n 's/^Next free backlog ID: B\([0-9][0-9]*\).*/\1/p; s/^B\([0-9][0-9]*\) .*/\1/p' | sort -n | tail -1)
[ -n "$a" ] || { echo "next-id.txt unreadable" >&2; exit 1; }
[ -d "$D/ids" ] || { echo "ids folder missing" >&2; exit 1; }
got=0; tries=0
while [ $got -lt $n ]; do
  if mkdir "$D/ids/B$a" 2>/dev/null; then
    echo "B$a"; echo "B$a $(date -u +%FT%TZ) $who" >> "$D/taken-ids.txt"; got=$((got+1))
  else tries=$((tries+1)); [ $tries -gt 300 ] && { echo "cannot claim an ID" >&2; exit 1; }; fi
  a=$((a+1))
done
echo "Next free backlog ID: B$a (take it with: sh $D/take-id.sh 1 \"thread, what for\")" > "$D/next-id.txt"
`````

### `decisions/progress/state.sh`

`````sh
#!/bin/sh
# Prints the live PR and build state for the In progress page, then CHANGED or SAME against the last published state.
# After publishing the page: mv state.new state.txt
D=/mnt/project-files/decisions/progress; R=repos/mwtorq/ari_horse_game
{
gh api "$R/pulls?state=open&per_page=50" --jq '.[]|"open PR \(.number) into \(.base.ref) draft=\(.draft): \(.title)"' || exit 1
gh api "$R/pulls?state=closed&sort=updated&direction=desc&per_page=15" --jq '.[]|select(.merged_at)|"merged PR \(.number) into \(.base.ref) \(.merged_at): \(.title)"' || exit 1
gh api "$R/actions/runs?per_page=15" --jq '.[]?|arrays|.[]|select(.path|endswith("build.yml"))|"build \(.run_number) run \(.id) \(.head_branch) \(.event) \(.status) \(.conclusion) started \(.run_started_at)"' || exit 1
for f in $(gh api "$R/actions/runs?per_page=15" --jq '.workflow_runs[]|select(.status!="completed")|.id'); do
gh api "$R/actions/runs/$f/jobs" --jq '.jobs[]|"  job of \(.run_id): \(.name) \(.status) \(.conclusion)"'; done
} > $D/state.new
if [ ! -s $D/state.new ]; then echo "FAILED: no state from GitHub"; exit 1; fi
if cmp -s $D/state.new $D/state.txt; then echo SAME; else echo CHANGED; diff $D/state.txt $D/state.new 2>/dev/null | grep '^[<>]' || cat $D/state.new; fi
`````

### `decisions/progress/stamp.sh`

`````sh
#!/bin/sh
sed -i "s/Updated [A-Z][a-z]* [0-9]*, [0-9:]* [AP]M CST/Updated $(TZ=America/Chicago date +'%b %-d, %-I:%M %p') CST/" /mnt/project-files/decisions/progress/index.html
grep -o "Updated [^·]*" /mnt/project-files/decisions/progress/index.html
`````

### `builds-page/make.py`

`````python
#!/usr/bin/env python3
"""Builds page: recent IPA, APK and Windows builds, newest first. Writes index.html beside this script.
Windows shows up by itself once a run has a Windows job that made or is making a build (user, Dec 26, 2026: "add tracking Windows builds to the Builds page", "when ready")."""
import re, json, subprocess, html, datetime, os, sys
R = "mwtorq/ari_horse_game"
def api(p):
    return json.loads(subprocess.run(["gh", "api", p], capture_output=True, text=True, check=True).stdout)
CACHE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cache.json")
try: kept = json.load(open(CACHE))
except (OSError, ValueError): kept = {}
used = {}
KINDS = ("IPA", "APK", "Windows")
MON = ("Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec")
def kind_of(n): return "IPA" if n.endswith(".ipa") else "APK" if n.endswith(".apk") else "Windows"
def fixed(p):
    """api() for answers that no longer change (finished runs, two fixed commits), kept in cache.json."""
    if p not in used: used[p] = kept[p] if p in kept else api(p)
    return used[p]
CST = datetime.timezone(datetime.timedelta(hours=-6))
def cst(t):
    d = datetime.datetime.fromisoformat(t.replace("Z", "+00:00")).astimezone(CST)
    return d.strftime("%b %-d, %-I:%M %p")
import re
rel = {}
FILES = {"IPA": [], "APK": [], "Windows": []}  # kind -> (asset, run id that made it, tag), from both download tags
for r in api(f"repos/{R}/releases?per_page=10"):
    name = r.get("name") or ""; body = r.get("body") or ""
    if "run " in name:
        rid = name.split("run ")[1].split(":")[0].strip()
        apk = re.search(r"^Android APK: .*?run (\d+)", body, re.M); win = re.search(r"^Windows PC: .*?run (\d+)", body, re.M)
        made = {"IPA": rid, "APK": apk[1] if apk else rid, "Windows": win[1] if win else None}
        for a in r["assets"]:
            k = kind_of(a["name"])
            if made[k]:
                FILES[k].append((a, made[k], r["tag_name"]))
                rel.setdefault(made[k], (r["tag_name"], {}))[1][a["name"]] = a["browser_download_url"]
import re
rows = []
def plan(jobs):
    """What the run decided to make, from its "Decide what this build makes" log line ("Unity: yes, IPA: yes, APK: no"),
    never from which jobs GitHub lists: it lists the IPA job only once the iOS export has ended. None if not decided yet."""
    d = next((j for j in jobs if j["name"].startswith("Decide") and j["conclusion"] == "success"), None)
    if not d: return None
    log = subprocess.run(["gh", "api", f"repos/{R}/actions/jobs/{d['id']}/logs"], capture_output=True, text=True).stdout
    m = re.search(r"Unity: (?:yes|no), IPA: (yes|no), APK: (yes|no)(?:, Windows: (yes|no))?", log)
    return {"IPA": m[1] == "yes", "APK": m[2] == "yes", "Windows": m[3] == "yes" if m[3] else any("Windows" in j["name"] and j["conclusion"] != "skipped" for j in jobs)} if m else None
def state(k, jobs, want):
    """One line on a run's IPA or APK while the run is going."""
    if want is None: return "not decided yet"
    if not want[k]: return "not made by this build"
    j = next((j for j in jobs if k in j["name"]), None)
    if j and j["conclusion"] == "success": return cst(j["completed_at"])
    if j and j["status"] == "completed": return j["conclusion"]
    if j: return "building" if j["status"] == "in_progress" else "waiting its turn"
    if k != "IPA": return "waiting its turn"
    ex = next((j for j in jobs if "export" in j["name"]), None)  # the IPA job follows the export
    if ex and ex["status"] == "completed": return "packing next" if ex["conclusion"] == "success" else ex["conclusion"]
    return "building (exporting the iPhone project, then packing the IPA)" if ex and ex["status"] == "in_progress" else "waiting its turn"
seen = set()
for st in ("in_progress", "queued", "pending"):
    for run in api(f"repos/{R}/actions/runs?per_page=50&status={st}")["workflow_runs"]:
        if run["name"] != "A Horse Chapter build" or run["id"] in seen: continue
        seen.add(run["id"])
        jobs = api(f"repos/{R}/actions/runs/{run['id']}/jobs?per_page=50")["jobs"]
        want = plan(jobs)
        ok = {**{k: False for k in KINDS}, "live": True}
        for k in KINDS: ok[k + "_t"] = state(k, jobs, want)
        dead = ("not made by this build", "not decided yet", "cancelled", "failure", "timed_out", "skipped")
        if any(ok[k + "_t"] not in dead for k in KINDS):
            rows.append((run, ok, {}))
for page in (1, 2, 3):
    runs = api(f"repos/{R}/actions/runs?per_page=100&page={page}&status=completed")["workflow_runs"]
    for run in runs:
        if run["name"] != "A Horse Chapter build":
            continue
        jobs = fixed(f"repos/{R}/actions/runs/{run['id']}/jobs?per_page=50&attempt={run['run_attempt']}")["jobs"]
        jobs = [{k: j[k] for k in ("name", "conclusion", "completed_at")} for j in jobs]
        used[f"repos/{R}/actions/runs/{run['id']}/jobs?per_page=50&attempt={run['run_attempt']}"] = {"jobs": jobs}
        ok = {}
        for k in KINDS:
            j = next((j for j in jobs if k in j["name"]), None)
            ok[k] = bool(j and j["conclusion"] == "success")
            ok[k + "_t"] = cst(j["completed_at"]) if ok[k] else ((j["conclusion"] or "not built") if j else "not made by this build")
        if not any(ok[k] for k in KINDS):
            continue
        arts = {a["name"]: a for a in fixed(f"repos/{R}/actions/runs/{run['id']}/artifacts?per_page=50")["artifacts"] if not a["expired"]}
        rows.append((run, ok, arts))
        if len(rows) >= 30:
            break
    if len(rows) >= 30:
        break
def link(u, t):
    return f'<a href="{html.escape(u)}">{html.escape(t)}</a>'
rows.sort(key=lambda x: x[0]["created_at"], reverse=True)
PRRE = re.compile(r"\(#(\d+)\)\s*$|^Merge pull request #(\d+)")
def covers(run, idx):
    prev = next((r for r, o, a in rows[idx + 1:] if r["head_branch"] == run["head_branch"]), None)
    out, seen = [], set()
    if prev:
        try:
            cm = api(f"repos/{R}/compare/{prev['head_sha']}...{run['head_sha']}")["commits"]
        except Exception:
            cm = []
    else:
        cm = []
    for c in reversed(cm):
        first = c["commit"]["message"].split("\n")[0]
        m = PRRE.search(first)
        if m:
            n = m.group(1) or m.group(2)
            if n in seen: continue
            seen.add(n)
            t = re.sub(r"\s*\(#\d+\)\s*$", "", first)
            if t.startswith("Merge pull request"):
                body = c["commit"]["message"].split("\n")
                t = next((b for b in body[1:] if b.strip()), t)
            out.append((n, t))
    if not out and not prev:
        out = []
    return out, bool(prev)
LABEL = "notify testers"
def testers(run, ok, prs):
    """"Email testers: yes/no" (user, Dec 27, 2026, B1790). Finished IPA jobs of ongoing: from their log, kept in cache.json.
    Going: the labels of the PRs in it. Empty for builds from before Firebase and for other branches."""
    n = run["run_number"]
    if run["head_branch"] != "ongoing" or n < 3578: return ""
    if n == 3578: return "yes"  # sent by hand from a one-time run
    if n == 3609: return "no, only you have it in Firebase"  # shared by hand
    if n == 3599: return "yes, sent by hand after the build"
    key = f"testers:{run['id']}:{run['run_attempt']}"
    if key in kept: used[key] = kept[key]; return used[key]
    jobs = api(f"repos/{R}/actions/runs/{run['id']}/jobs?per_page=50")["jobs"]
    j = next((j for j in jobs if "IPA" in j["name"]), None)
    if j and j["status"] == "completed":
        if j["conclusion"] != "success": return ""
        log = subprocess.run(["gh", "api", f"repos/{R}/actions/jobs/{j['id']}/logs"], capture_output=True, text=True).stdout
        a = "yes" if f"Sent build {n} to the Firebase testers" in log else "no, only you have it in Firebase" if f"Uploaded build {n} to Firebase and sent it to the owner's group only" in log else "no" if f"Uploaded build {n} to Firebase without" in log else "no, it did not reach Firebase" if log else ""
        if a: used[key] = a
        return a
    if n < 3589: return "yes"  # built before the flag: every build emailed the testers
    on = [p for p, _ in prs if any(l["name"] == LABEL for l in api(f"repos/{R}/pulls/{p}")["labels"])]
    return f"yes (label on #{', #'.join(on)})" if on else f'no (add the "{LABEL}" label to one of its PRs before the IPA is done to change it)'
HASWIN = any(o["Windows"] or o["Windows_t"] not in ("not made by this build", "not decided yet", "skipped", "not built") for _, o, _ in rows)
items = []
count = {}
for i, (run, ok, arts) in enumerate(rows):
    rid = str(run["id"]); base = f"https://github.com/{R}/actions/runs/{rid}"
    dl = []
    tag = rel.get(rid)
    if tag:
        for n, u in tag[1].items():
            dl.append(link(u, kind_of(n) + " (direct)"))
    for k, an in (("IPA", "unity-sidestore-ipa"), ("APK", "unity-android-apk"), ("Windows", "unity-windows")):
        if ok[k] and an in arts:
            dl.append(link(f"{base}/artifacts/{arts[an]['id']}", f"{k} (zip)"))
        elif ok[k]:
            dl.append(f"<span>{k} expired</span>")
    title = run["display_title"]
    prs, hasprev = covers(run, i)
    if prs:
        cov = '<details open><summary>Covers ' + str(len(prs)) + ' PR' + ('s' if len(prs) != 1 else '') + ' since the build before it</summary><ul class="prs">' + "".join(f'<li>{link(f"https://github.com/{R}/pull/{n}", "#" + n)} {html.escape(t)}</li>' for n, t in prs) + '</ul></details>'
    elif hasprev:
        cov = '<div class="meta">No new PRs since the build before it on this branch (a rebuild or docs-only change).</div>'
    else:
        cov = '<div class="meta">Head change shown above; earlier PRs are in older builds.</div>'
    live = ok.get("live")
    em = testers(run, ok, prs)
    em = f'<div class="meta">Email testers: <b>{html.escape(em)}</b></div>' if em else ""
    gen = '<div class="gen">' + "".join(f'<span><b>{k}</b> {html.escape(ok[k + "_t"])}{" CST" if ok[k + "_t"][:3] in MON else ""}</span>' for k in KINDS if k != "Windows" or HASWIN) + '</div>'
    gone = ("not made by this build", "not decided yet", "skipped", "cancelled", "failure", "timed_out", "not in this run", "not built")
    kinds = [k for k in KINDS if ok[k] or (live and ok[k + "_t"] not in gone)]
    for k in kinds: count[k] = count.get(k, 0) + 1
    br = run["head_branch"]
    badge = "latest" if tag and tag[0] == "unity-dev-latest" else ("preview" if tag else "")
    items.append(
        f'<li class="b" data-k="{" ".join(kinds)}"><div class="top"><b>Build {run["run_number"]}</b>'
        + (f' <span class="tag">{badge}</span>' if badge else "")
        + (' <span class="tag run">building now</span>' if live else '') + f'<span class="when">{"started " + cst(run["run_started_at"]) if live else cst(run["updated_at"])} CST</span></div>'
        f'<div class="what">{html.escape(title)}</div>' + gen + em + cov +
        f'<div class="meta">Branch <code>{html.escape(br)}</code> · {link(base, "run " + rid)}</div>'
        f'<div class="dl">{" ".join(dl)}</div></li>')
summ = ""
chips = "".join(f'<button type="button" data-f="{f}" aria-pressed="{"false" if f else "true"}">{t}</button>' for f, t in (("", f"All {len(items)}"), ("IPA", f"IPA {count.get('IPA', 0)}"), ("APK", f"APK {count.get('APK', 0)}")) + ((("Windows", f"Windows {count.get('Windows', 0)}"),) if HASWIN else ()))
cells = []
for k, label in (("IPA", "iPhone / iPad (IPA)"), ("APK", "Android (APK)"), ("Windows", "Windows PC (zip)")):
    # The ongoing download first; Windows takes the newest file of either tag (user, Dec 26, 2026: "show latest Windows download at top of builds page, too").
    # With no file on the ongoing download (a cancel during its upload removes the old one), show the preview's instead.
    fs = ([f for f in FILES[k] if f[2] == "unity-dev-latest"] or FILES[k]) if k != "Windows" else FILES[k]
    if not fs: continue
    a, r_, tag_ = max(fs, key=lambda f: f[0]["updated_at"])
    run = api(f"repos/{R}/actions/runs/{r_}")
    cells.append(f'<div class="card"><div class="lab">{label}</div>{link(a["browser_download_url"], "Download latest")}'
                 f'<div class="meta">Build {run["run_number"]} ({link(run["html_url"], "run " + r_)}) · generated {cst(a["updated_at"])} CST · {a["size"] // 1048576} MB</div>'
                 f'<div class="meta">{html.escape(run["display_title"])}</div>' + (f'<div class="meta">From the preview download, branch {html.escape(run["head_branch"])}</div>' if tag_ != "unity-dev-latest" else "") + '</div>')
if cells:
    summ = ('<section class="sum"><div class="w"><h2>Latest downloads</h2><p class="meta">The newest file for each device. They can come from different builds.</p><div class="cards">' + "".join(cells) + '</div></div></section>')
now = datetime.datetime.now(CST).strftime("%b %-d, %Y, %-I:%M %p")
page = f'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Builds</title>
<meta name="claude:search" content="A list of recent iPhone, iPad and Android builds of a horse ranch game, newest first. Each entry gives the build number, time, branch, what changed and links to the run and its IPA and APK downloads. Green header band on a cream page.">
<link href="https://fonts.googleapis.com/css2?family=Libre+Franklin:wght@400;600;800&display=swap" rel="stylesheet">
<style>
:root{{color-scheme:light dark;--bg:light-dark(#fbf8f1,#13201a);--ink:light-dark(#1d2620,#eef1ea);--mut:light-dark(#6b746d,#97a39a);--acc:light-dark(#2f6b45,#7fcf98);--band:light-dark(#2f6b45,#1d3a29);--line:light-dark(#e3ddcf,#2a3b31);--chip:light-dark(#efe9dc,#1b2c22)}}
:root[data-theme=light]{{color-scheme:light}}:root[data-theme=dark]{{color-scheme:dark}}
*{{box-sizing:border-box;min-width:0}}
body{{margin:0;background:var(--bg);color:var(--ink);font:16px/1.55 "Libre Franklin",system-ui,sans-serif;overflow-x:clip}}
header{{background:var(--band);color:#f6f3ea;padding:28px 16px 22px}}
header a{{color:#f6f3ea}}
.w{{max-width:900px;margin:0 auto}}
h1{{font-weight:800;font-size:clamp(30px,6vw,44px);line-height:1.05;margin:0 0 10px}}
header p{{margin:8px 0 0;opacity:.88}}
main{{padding:8px 16px 48px}}
ul{{list-style:none;padding:0;margin:0}}
li{{padding:14px 0;border-bottom:1px solid var(--line)}}
.top{{display:flex;flex-wrap:wrap;gap:8px;align-items:baseline}}
.when{{margin-left:auto;color:var(--mut);font-size:14px}}
.tag{{font-size:12px;font-weight:600;padding:1px 8px;border-radius:9px;background:#dff3e4;color:#1d6b35}}
.what{{margin:4px 0;font-weight:600}}
.gen{{display:flex;flex-wrap:wrap;gap:6px 18px;font-size:14px;margin:2px 0 4px}}.gen b{{color:var(--acc)}}
details{{margin:4px 0 2px;font-size:15px}}summary{{cursor:pointer;color:var(--acc);font-weight:600;font-size:14px}}
ul.prs li{{padding:3px 0;border:0}}.tag.run{{background:#fff1d6;color:#7a5200}}
.meta{{font-size:14px;color:var(--mut)}}
.dl{{margin-top:6px;display:flex;flex-wrap:wrap;gap:8px}}
.dl a,.dl span{{display:inline-block;padding:8px 12px;border-radius:8px;background:var(--chip);font-weight:600;font-size:14px;text-decoration:none;color:var(--acc)}}
.dl span{{color:var(--mut)}}
.sum{{background:var(--chip);border-bottom:1px solid var(--line);padding:16px}}.sum h2{{margin:0 0 4px;font-size:21px;color:var(--acc)}}
.cards{{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,260px),1fr));gap:12px;margin-top:10px}}
.card{{background:var(--bg);border:1px solid var(--line);border-radius:10px;padding:12px 14px}}.lab{{font-weight:800;margin-bottom:6px}}
.card a{{display:inline-block;padding:10px 14px;border-radius:8px;background:var(--acc);color:var(--bg);font-weight:700;text-decoration:none}}
.card .meta a{{display:inline;padding:0;background:none;color:var(--acc);font-weight:600;text-decoration:underline}}
code{{font-size:14px;background:var(--chip);padding:1px 4px;border-radius:4px;overflow-wrap:anywhere}}
a{{color:var(--acc)}}
.bar{{background:var(--bg);border-bottom:1px solid var(--line);padding:10px 16px;position:sticky;top:env(safe-area-inset-top,0px);z-index:2}}
.chips{{display:flex;flex-wrap:wrap;gap:8px}}
button{{font:600 14px "Libre Franklin",system-ui,sans-serif;min-height:40px;padding:8px 16px;border-radius:999px;border:1px solid var(--line);background:var(--bg);color:var(--ink);cursor:pointer}}
button[aria-pressed=true]{{background:var(--acc);color:var(--bg);border-color:var(--acc)}}
#hint{{margin:10px 0 0}}[hidden]{{display:none!important}}
</style></head><body>
<header><div class="w"><h1>Builds</h1>
<p>Recent iPhone/iPad (IPA), Android (APK) and Windows PC builds of <b>A Horse Chapter</b>, newest at the top. Direct links are the current files on a download tag (<i>latest</i> is the ongoing download, <i>preview</i> a branch build). The zip links are each run's own copy, kept about 14 days, and need a GitHub sign-in.</p>
<p>Each build shows when its IPA, APK and Windows download were generated (the finish time of each job, CST), or that one is still building, was skipped or failed.</p>
<p>Last updated: {now} CST.</p></div></header>
{summ}
<div class="bar"><div class="w chips" id="chips" role="group" aria-label="Show builds with">{chips}</div></div>
<main class="w"><p class="meta" id="hint" hidden>Each PR list still counts from the build before it in the full list, so read the lists in between too.</p><ul id="list">
{"".join(items)}
</ul></main>
<script>
const chips = document.getElementById('chips'), hint = document.getElementById('hint');
chips.addEventListener('click', e => {{
  const b = e.target.closest('button'); if (!b) return;
  const f = b.dataset.f;
  for (const x of chips.children) x.setAttribute('aria-pressed', String(x === b));
  for (const li of document.querySelectorAll('li.b')) li.hidden = !!f && !li.dataset.k.split(' ').includes(f);
  hint.hidden = !f;
}});
</script></body></html>
'''
open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "index.html"), "w").write(page.replace("</b> cancelled</span>", "</b> canceled</span>"))
json.dump(used, open(CACHE, "w"))
print(len(items), "builds")
`````

### `build-progress/progress.py`

`````python
#!/usr/bin/env python3
"""Writes /mnt/project-files/build-progress/index.html: the live build progress page (B1936).

One card for each build that is running or ended in the last hour. For each job: its steps with start time,
duration and state. For a finished job: what its log shows (one line per part of the game's build, checks, sends).
For a running job: how long the same step took in the reference build, and where that build was at this point.
Run it on every build check, then publish the file. Usage: progress.py [--ref RUN_ID]
"""
import datetime as dt, html, json, os, re, subprocess, sys

REPO = "mwtorq/ari_horse_game"
DIR = "/mnt/project-files/build-progress"
CACHE = DIR + "/cache"
KEEP_MIN = 60
NOISE = {"Licensing", "UnityMemory", "Performance", "Physics", "Subsystems", "PhysX", "Project", "Package", "INFO",
         "WARN", "ERROR", "ScriptCompilation", "UnityConnectServicesConfig", "SignatureVerifier", "command", "Gfx",
         "Worker", "Timing", "API", "DEBUG", "LAYOUT", "MODES", "Exiting", "Unloading", "System"}
TS = re.compile(r"^(\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d)\.\d+Z (.*)")
TAG = re.compile(r"^\[([A-Z][A-Za-z]{1,14})\] (.*)")
SPECIAL = re.compile(r"(Email testers: .*|Tester notes: .*|Recorded build .*|\*\* (?:ARCHIVE|EXPORT|BUILD) SUCCEEDED \*\*"
                     r"|Build (?:succeeded|completed).*|##\[error\].*|Signed for \d+ registered device.*"
                     r"|Uploaded build \d+ .*|Cache hit for.*|Cache not found.*|Cache restored from key.*)")


def gh(path):
    r = subprocess.run(["gh", "api", path], capture_output=True, text=True)
    return json.loads(r.stdout) if r.returncode == 0 and r.stdout.strip() else {}


def t(s):
    return dt.datetime.strptime(s[:19], "%Y-%m-%dT%H:%M:%S").replace(tzinfo=dt.timezone.utc) if s else None


def cst(d, secs=False):
    if not d: return ""
    x = d - dt.timedelta(hours=6)
    return x.strftime("%-I:%M:%S %p" if secs else "%-I:%M %p")


def dur(a, b):
    if not a or not b: return ""
    s = int((b - a).total_seconds())
    return f"{s // 60} min {s % 60:02d} s" if s >= 60 else f"{s} s"


def log_facts(job_id):
    """One row per tag of the game's build log: first time, last time, count, first words. Cached by job."""
    p = f"{CACHE}/{job_id}.json"
    if os.path.exists(p): return json.load(open(p))
    tmp = f"/tmp/bp-{job_id}.log"
    with open(tmp, "wb") as f:
        r = subprocess.run(["gh", "api", f"repos/{REPO}/actions/jobs/{job_id}/logs"], stdout=f, stderr=subprocess.DEVNULL)
    if r.returncode != 0 or os.path.getsize(tmp) < 200: return None
    tags, order, special, fails = {}, [], [], []
    nfail = 0
    with open(tmp, errors="replace") as f:
        for line in f:
            m = TS.match(line)
            if not m: continue
            when, rest = m.group(1), m.group(2).strip()
            if "FAIL" in rest and rest.startswith("["):
                nfail += 1
                if len(fails) < 8: fails.append([when, rest[:200]])
            g = TAG.match(rest)
            if g and g.group(1) not in NOISE and not g.group(1).startswith("Worker"):
                k = g.group(1)
                if k not in tags:
                    tags[k] = {"first": when, "last": when, "n": 0, "say": g.group(2)[:150]}
                    order.append(k)
                tags[k]["last"] = when; tags[k]["n"] += 1
                continue
            s = SPECIAL.search(rest)
            if s and len(special) < 30: special.append([when, s.group(1)[:220]])
    os.remove(tmp)
    out = {"tags": [[k, tags[k]] for k in order], "special": special, "fails": fails, "nfail": nfail}
    json.dump(out, open(p, "w"))
    return out


def reference(run_id):
    """Step lengths and log facts of a finished build, by job name, to compare a running build with."""
    p = f"{DIR}/ref.json"
    if not run_id and os.path.exists(p): return json.load(open(p))
    if not run_id: return {}
    run = gh(f"repos/{REPO}/actions/runs/{run_id}")
    ref = {"build": run.get("run_number"), "jobs": {}}
    for j in gh(f"repos/{REPO}/actions/runs/{run_id}/jobs?per_page=50").get("jobs", []):
        if j["conclusion"] != "success": continue
        steps = {s["name"]: [(t(s["started_at"]) - t(j["started_at"])).total_seconds(),
                              (t(s["completed_at"]) - t(s["started_at"])).total_seconds()]
                 for s in j["steps"] if s.get("started_at") and s.get("completed_at")}
        facts = log_facts(j["id"]) or {"tags": []}
        marks = [[k, (t(v["first"]) - t(j["started_at"])).total_seconds(), v["say"]] for k, v in facts["tags"]]
        ref["jobs"][j["name"]] = {"steps": steps, "marks": marks,
                                  "total": (t(j["completed_at"]) - t(j["started_at"])).total_seconds()}
    json.dump(ref, open(p, "w"))
    return ref


E = html.escape
CHIP = {"success": ("done", "ok"), "failure": ("failed", "bad"), "cancelled": ("canceled", "off"), "skipped": ("skipped", "off"),
        "in_progress": ("running", "run"), "queued": ("waiting", "wait"), "pending": ("waiting", "wait"), "waiting": ("waiting", "wait")}


def chip(status, concl):
    words, cls = CHIP.get(concl or status, (concl or status, "off"))
    return f'<span class="chip {cls}">{E(words)}</span>'


def job_html(j, ref, now, blocker=None):
    js, jc = t(j.get("started_at")), t(j.get("completed_at"))
    running = j["status"] == "in_progress"
    rj = ref.get("jobs", {}).get(j["name"], {})
    head = f'<summary><b>{E(j["name"])}</b> {chip(j["status"], j["conclusion"])}'
    if j["status"] in ("queued", "pending", "waiting"):
        head += (f' <span class="meta">waiting for <b>build {blocker[0]}</b> to finish its {E(j["name"])} (running {dur(blocker[1], now)} so far)</span>'
                 if blocker else ' <span class="meta">waiting for a build machine</span>')
    elif running:
        head += f' <span class="meta">started {cst(js)}, running <span class="tick" data-start="{js.isoformat()}">{dur(js, now)}</span>'
        if rj.get("total"): head += f' (took {int(rj["total"] // 60)} min in build {ref["build"]})'
        head += "</span>"
    else:
        head += f' <span class="meta">{cst(js)} to {cst(jc)}, {dur(js, jc)}</span>'
    out = [f'<details class="job"{" open" if running or j["conclusion"] == "failure" else ""}>{head}</summary>']
    rows = []
    live = None
    for s in j.get("steps", []):
        ss, sc = t(s.get("started_at")), t(s.get("completed_at"))
        if s["status"] == "queued" or not ss:
            rows.append(f'<tr class="todo"><td></td><td>{E(s["name"])}</td><td></td><td>not started</td></tr>'); continue
        typ = rj.get("steps", {}).get(s["name"])
        if s["status"] == "in_progress":
            live = (s, ss, typ)
            d = f'<span class="tick" data-start="{ss.isoformat()}">{dur(ss, now)}</span>'
            extra = f'<div class="meta">took {dur(ss, ss + dt.timedelta(seconds=typ[1]))} in build {ref["build"]}</div>' if typ else ""
            if typ and typ[1] > 30:
                pct = min(99, int(100 * (now - ss).total_seconds() / typ[1]))
                extra += f'<div class="bar"><i style="width:{pct}%"></i></div>'
            rows.append(f'<tr class="now"><td>{cst(ss, True)}</td><td><b>{E(s["name"])}</b>{extra}</td><td>{d}</td><td>{chip("in_progress", None)}</td></tr>')
        else:
            if s["conclusion"] == "skipped": continue
            rows.append(f'<tr><td>{cst(ss, True)}</td><td>{E(s["name"])}</td><td>{dur(ss, sc)}</td><td>{chip(s["status"], s["conclusion"])}</td></tr>')
    if rows:
        out.append('<table><tr><th>Start</th><th>Step</th><th>Took</th><th>State</th></tr>' + "".join(rows) + "</table>")
    if live and rj.get("marks"):
        s, ss, typ = live
        off = (ss - js).total_seconds()
        el = (now - js).total_seconds()
        marks = [m for m in rj["marks"] if m[1] >= off - 5]
        if marks:
            li = "".join(f'<li class="{"past" if m[1] <= el else "next"}"><b>{E(m[0])}</b> at +{int((m[1] - off) // 60)} min: {E(m[2])}</li>' for m in marks)
            out.append(f'<p class="meta"><b>Inside this step, by the clock of build {ref["build"]} (an estimate, GitHub shows no live log):</b> '
                       f'parts in bold green were reached by this point in that build.</p><ul class="marks">{li}</ul>')
    if j["status"] == "completed" and j["conclusion"] in ("success", "failure"):
        f = log_facts(j["id"])
        if f:
            li = []
            for when, say in f["fails"]: li.append(f'<li class="bad"><span>{cst(t(when), True)}</span> {E(say)}</li>')
            if f["nfail"] > len(f["fails"]): li.append(f'<li class="bad">and {f["nfail"] - len(f["fails"])} more FAIL lines</li>')
            for when, say in f["special"]: li.append(f'<li><span>{cst(t(when), True)}</span> {E(say)}</li>')
            for k, v in f["tags"]:
                li.append(f'<li><span>{cst(t(v["first"]), True)}</span> <b>{E(k)}</b>, {v["n"]} line{"s" if v["n"] != 1 else ""}'
                          f'{", until " + cst(t(v["last"]), True) if v["last"] != v["first"] else ""}: {E(v["say"])}</li>')
            if li: out.append('<details class="log"><summary>From the log</summary><ul class="marks">' + "".join(li) + "</ul></details>")
    out.append("</details>")
    return "".join(out)


def main():
    os.makedirs(CACHE, exist_ok=True)
    ref = reference(sys.argv[2] if len(sys.argv) > 2 and sys.argv[1] == "--ref" else None)
    now = dt.datetime.now(dt.timezone.utc)
    etas = json.load(open(DIR + "/etas.json")) if os.path.exists(DIR + "/etas.json") else {}
    cards, nrun = [], 0
    runs = []
    for r in gh(f"repos/{REPO}/actions/runs?per_page=30").get("workflow_runs", []):
        done = r["status"] == "completed"
        if done and (now - t(r["updated_at"])).total_seconds() > KEEP_MIN * 60: continue
        # Canceled parts and canceled builds are not shown (user, Dec 29 7:01 PM CST).
        jobs = [j for j in gh(f"repos/{REPO}/actions/runs/{r['id']}/jobs?per_page=50").get("jobs", [])
                if j["conclusion"] not in ("skipped", "cancelled")]
        big = [j for j in jobs if re.search(r"export|APK|Windows|IPA", j["name"])]
        if big: runs.append((r, jobs, big))
    # What a waiting part waits for: the same part of another build on the same branch that is running now.
    busy = {}
    for r, jobs, big in runs:
        for j in big:
            if j["status"] == "in_progress": busy[(r["head_branch"], j["name"])] = (r["run_number"], t(j["started_at"]))
    for r, jobs, big in runs:
        done = r["status"] == "completed"
        if not done: nrun += 1
        rstat = "in_progress" if any(j["status"] == "in_progress" for j in jobs) else r["status"]
        rconc = r["conclusion"]
        if rconc == "cancelled": rconc = "failure" if any(j["conclusion"] == "failure" for j in jobs) else "success"
        kind = "download build" if r["head_branch"] == "ongoing" else "check build"
        eta = etas.get(str(r["run_number"]))
        eta_html = ("<p class='eta'><b>Times I gave:</b> " + E(eta) + "</p>") if eta and not done else ""
        small = [j for j in jobs if j not in big]
        small_html = ""
        if small:
            small_html = '<p class="meta">Quick checks: ' + ", ".join(f'{E(j["name"])} {chip(j["status"], j["conclusion"])}' for j in small) + "</p>"
        wait_html = ""
        if rstat != "in_progress" and not done:
            bl = sorted({busy[(r["head_branch"], j["name"])][0] for j in big if (r["head_branch"], j["name"]) in busy})
            if bl: wait_html = f'<p class="eta"><b>Waiting for build {" and build ".join(str(b) for b in bl)}</b> to finish the same parts first.</p>'
        cards.append(
            f'<section class="build"><div class="top"><h2>Build {r["run_number"]}</h2>{chip(rstat, rconc)}'
            f'<span class="tag2">{kind}</span><span class="when">started {cst(t(r["run_started_at"] or r["created_at"]))} CST</span></div>'
            f'<p class="what">{E(r["display_title"])}</p>'
            f'<p class="meta">Branch <code>{E(r["head_branch"])}</code>, run <a href="{E(r["html_url"])}">{r["id"]}</a></p>{wait_html}{eta_html}'
            + "".join(job_html(j, ref, now, busy.get((r["head_branch"], j["name"])) if j["status"] != "in_progress" else None) for j in big)
            + small_html + "</section>")
    stamp = now.isoformat()
    body = "".join(cards) or '<p class="none">Nothing is building right now, and nothing finished in the last hour.</p>'
    page = PAGE.replace("@BODY@", body).replace("@STAMP@", stamp).replace("@WHEN@", (now - dt.timedelta(hours=6)).strftime("%b %-d, %-I:%M %p CST")) \
               .replace("@N@", str(nrun)).replace("@REF@", str(ref.get("build", "an earlier build")))
    open(DIR + "/index.html", "w").write(page)
    print(f"progress page: {nrun} running, {len(cards)} shown")


PAGE = """<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Build progress</title>
<meta name="claude:search" content="A live view of game builds that are running now. Each build has a card with its jobs and every step's start time, duration and state, plus details read from the finished logs. It looks like a status board with green, amber and red chips.">
<link href="https://fonts.googleapis.com/css2?family=Libre+Franklin:wght@400;600;800&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light dark;--bg:light-dark(#fbf8f1,#13201a);--ink:light-dark(#1d2620,#eef1ea);--mut:light-dark(#6b746d,#97a39a);--acc:light-dark(#2f6b45,#7fcf98);--band:light-dark(#2f6b45,#1d3a29);--line:light-dark(#e3ddcf,#2a3b31);--chipbg:light-dark(#efe9dc,#1b2c22);--warn:light-dark(#7a5200,#f0c36a);--bad:light-dark(#a3271d,#ff9d92)}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 "Libre Franklin",system-ui,sans-serif;overflow-x:clip}
header{background:var(--band);color:#f6f3ea;padding:24px 16px 18px}
.w{max-width:900px;margin:0 auto}
h1{font-weight:800;font-size:clamp(28px,6vw,40px);line-height:1.05;margin:0 0 8px}
header p{margin:6px 0 0;opacity:.9}
main{padding:8px 16px 48px}
.build{border:1px solid var(--line);border-radius:12px;padding:14px 16px;margin:16px 0}
.top{display:flex;flex-wrap:wrap;gap:8px;align-items:center}
h2{margin:0;font-size:22px;font-weight:800}
.when{margin-left:auto;color:var(--mut);font-size:14px}
.what{margin:6px 0 2px;font-weight:600}
.meta{font-size:14px;color:var(--mut);margin:2px 0}
.eta{font-size:14px;margin:6px 0;padding:6px 10px;background:var(--chipbg);border-radius:8px}
.chip{font-size:12px;font-weight:700;padding:1px 8px;border-radius:9px;white-space:nowrap;background:var(--chipbg);color:var(--mut)}
.chip.ok{color:var(--acc)}.chip.run{color:var(--warn)}.chip.bad{color:var(--bad)}
.tag2{font-size:12px;font-weight:600;color:var(--mut)}
details.job{border-top:1px solid var(--line);padding:10px 0 4px;margin-top:10px}
summary{cursor:pointer}
table{width:100%;border-collapse:collapse;font-size:14px;margin:8px 0}
th{text-align:left;color:var(--mut);font-weight:600;font-size:12px;padding:2px 6px 2px 0}
td{padding:4px 6px 4px 0;border-top:1px solid var(--line);vertical-align:top;overflow-wrap:anywhere}
td:first-child,td:nth-child(3){white-space:nowrap;font-variant-numeric:tabular-nums}
tr.now td{background:var(--chipbg)}tr.todo td{color:var(--mut)}
.bar{height:6px;border-radius:3px;background:var(--line);margin-top:4px;overflow:hidden}.bar i{display:block;height:100%;background:var(--acc)}
ul.marks{list-style:none;padding:0;margin:4px 0 8px;font-size:13px}
ul.marks li{padding:2px 0;overflow-wrap:anywhere}ul.marks span{color:var(--mut);font-variant-numeric:tabular-nums}
li.past b{color:var(--acc)}li.next{color:var(--mut)}li.bad{color:var(--bad)}
details.log summary{color:var(--acc);font-weight:600;font-size:14px}
code{font-size:13px;background:var(--chipbg);padding:1px 4px;border-radius:4px;overflow-wrap:anywhere}
a{color:var(--acc)}.none{padding:24px 0;color:var(--mut)}
#age.old{color:#ffd9a0;font-weight:700}
</style></head><body>
<header><div class="w"><h1>Build progress</h1>
<p><b>@N@ building now.</b> Last refreshed @WHEN@ <span id="age" data-stamp="@STAMP@"></span>.</p>
<p>This page is redrawn each time the builds are checked, about every 3 minutes while something builds. Running times keep counting on your screen in between. Finished builds stay for an hour.</p></div></header>
<main class="w">@BODY@
<p class="meta">Times are CST. "Took in build @REF@" compares with the last full build that finished. GitHub gives no log while a job runs, so the parts inside a running step are an estimate from that build's clock; a finished job shows what its own log says.</p></main>
<script>
function fmt(s){s=Math.max(0,Math.floor(s));return s>=60?Math.floor(s/60)+" min "+String(s%60).padStart(2,"0")+" s":s+" s"}
function tick(){var n=Date.now();document.querySelectorAll(".tick").forEach(function(e){e.textContent=fmt((n-Date.parse(e.dataset.start))/1000)});
var a=document.getElementById("age"),m=Math.floor((n-Date.parse(a.dataset.stamp))/60000);a.textContent="("+(m<1?"just now":m+" min ago")+")";a.className=m>8?"old":""}
tick();setInterval(tick,1000);
</script></body></html>"""

if __name__ == "__main__":
    main()
`````

### `ci-watch/check.sh`

`````bash
#!/bin/bash
# One quick build check. Prints only what changed since the last check, and says whether the Builds page must be republished.
cd /home/user/ari_horse_game || exit 1
P=/mnt/project-files/builds-page; W=/mnt/project-files/ci-watch; T=$(mktemp -d)
strip() { sed -E 's/Last updated:[^<]*//' "$1"; }
date -u +"%H:%M UTC"
# the four parts don't depend on each other
python3 -I $W/downloads.py >$T/dl 2>&1 &
{ python3 -I $P/make.py >$T/make 2>&1 || echo FAIL >$T/makefail; } &
bash $W/count.sh >$T/count 2>&1 &
bash $W/sweep.sh >$T/sweep 2>&1 &
wait
cut -c1-420 $T/dl | grep -v '^live:'
[ -f $T/makefail ] && { echo "PAGE ERROR"; tail -3 $T/make; }
[ -f $P/uploaded.html ] || : > $P/uploaded.html
if [ "$(strip $P/index.html)" != "$(strip $P/uploaded.html)" ]; then
  echo "PAGE CHANGED: upload $P/index.html with base_version $(grep -o 'version=[^ ]*' $P/state.txt), then run: $W/uploaded.sh <new version>"; grep '^live:' $T/dl
fi
sed -E 's/.*(merged into ongoing since.*)/\1/' $T/count | sed -n '1p'
grep -v '^Sweep from' $T/sweep | cut -c1-400
rm -rf "$T"
exit 0
`````

### `ci-watch/downloads.py`

`````python
"""Prints what changed in the downloads since the last run: a new IPA or APK on unity-dev-latest (with the PRs it has
and the merged ones it lacks), and iOS/Android jobs of ongoing builds that were cancelled or failed.
Run from the repo: python3 -I /mnt/project-files/ci-watch/downloads.py"""
import json, os, re, subprocess
R = 'repos/mwtorq/ari_horse_game'
S = '/mnt/project-files/ci-watch/downloads.json'
def gh(p): return json.loads(subprocess.run(['gh', 'api', f'{R}/{p}'], capture_output=True, text=True, check=True).stdout)
def git(*a): return subprocess.run(['git', *a], capture_output=True, text=True)
first = not os.path.exists(S)
st = {'assets': {}, 'jobs': []} if first else json.load(open(S))
git('fetch', '-q', 'origin', 'ongoing', 'main')
runs = gh('actions/runs?branch=ongoing&per_page=40')['workflow_runs']
runs = [r for r in runs if r['name'] == 'A Horse Chapter build' or 'build.yml' in r['path']]
prs = [p for p in gh('pulls?state=closed&base=ongoing&sort=updated&direction=desc&per_page=40') if p['merged_at']]
prs.sort(key=lambda p: p['number'], reverse=True)
rel = gh('releases/tags/unity-dev-latest')
pre = gh('releases/tags/unity-dev-preview')
# Windows: the newer file of either tag, as on the Builds page.
files = [(a, rel['body']) for a in rel['assets'] if not a['name'].endswith('.zip')]
files += sorted([(a, r['body']) for r in (rel, pre) for a in r['assets'] if 'windows' in a['name']], key=lambda f: f[0]['updated_at'])[-1:]
for a, body in files:
    kind = 'APK' if a['name'].endswith('.apk') else 'IPA' if a['name'].endswith('.ipa') else 'Windows'
    if st['assets'].get(kind) == a['updated_at']: continue
    st['assets'][kind] = a['updated_at']
    m = re.search(r'Android APK: .*?run \[?(\d+)' if kind == 'APK' else r'(?m)^Windows PC: .*?run \[?(\d+)' if kind == 'Windows' else r'Run (\d+)', body)
    if not m: print(f'NEW {kind} {a["updated_at"]} but its run is not in the notes'); continue
    run = gh(f'actions/runs/{m[1]}')
    has = [p for p in prs if git('merge-base', '--is-ancestor', p['merge_commit_sha'], run['head_sha']).returncode == 0]
    no = [p for p in prs if p not in has]
    print(f'NEW {kind} build {run["run_number"]} (run {run["id"]}) uploaded {a["updated_at"]} {a["browser_download_url"]}')
    print('  HAS (newest 12): ' + '; '.join(f'#{p["number"]} {p["title"]}' for p in has[:12]))
    print('  LACKS: ' + ('; '.join(f'#{p["number"]} {p["title"]}' for p in no) or 'nothing merged so far'))
for r in runs:
    for j in gh(f'actions/runs/{r["id"]}/jobs')['jobs']:
        if not re.search('export|IPA|APK|Windows', j['name']): continue
        if j['status'] != 'completed': print(f'live: build {r["run_number"]} (run {r["id"]}) {j["name"]} {j["status"]} since {j["started_at"]}')
        elif j['conclusion'] not in ('success', 'skipped') and j['id'] not in st['jobs']:
            st['jobs'].append(j['id'])
            if not first: print(f'{j["conclusion"].upper()}: build {r["run_number"]} (run {r["id"]}) {j["name"]} at {j["completed_at"]}')
st['jobs'] = st['jobs'][-200:]
json.dump(st, open(S, 'w'))
`````

### `ci-watch/count.sh`

`````bash
#!/usr/bin/env bash
# PRs merged into ongoing since the last ongoing->main merge (user rule Dec 23: every 10, open ongoing->main).
# The PR holds exactly 10: it comes from a branch ongoing-to-main-<10th PR> cut at the 10th PR's merge commit.
set -uo pipefail
R=mwtorq/ari_horse_game
isrel='(.head.ref=="ongoing" or (.head.ref|startswith("ongoing-to-main-")))'
last="$(gh api "repos/$R/pulls?state=closed&base=main&per_page=50&sort=updated&direction=desc" --jq "[.[] | select(.merged_at != null and $isrel)] | max_by(.merged_at) | .merged_at")"
# Count from the 10th PR of the last batch (last_batch.txt), not from the main merge time,
# so PRs that merge into ongoing while a batch PR is open are not dropped.
[ -s "$(dirname "$0")/last_batch.txt" ] && last="$(cat "$(dirname "$0")/last_batch.txt")"
open="$(gh api "repos/$R/pulls?state=open&base=main&per_page=50" --jq "[.[] | select($isrel) | .number] | first // empty")"
rows="$(for p in 1 2; do gh api "repos/$R/pulls?state=closed&base=ongoing&per_page=100&page=$p&sort=updated&direction=desc" --jq ".[] | select(.merged_at != null and .merged_at > \"$last\") | \"\(.merged_at) \(.merge_commit_sha) #\(.number) \(.title)\""; done | sort -u | sort)"
n="$(printf '%s\n' "$rows" | grep -c '#' || true)"
tenth="$(printf '%s\n' "$rows" | sed -n '10p')"
echo "Last ongoing->main merge: $last; open ongoing->main PR: ${open:-none}; merged into ongoing since: $n"
[ -n "$tenth" ] && echo "10th merge: $(echo "$tenth" | cut -d' ' -f3) at commit $(echo "$tenth" | cut -d' ' -f2) (branch ongoing-to-main-$(echo "$tenth" | cut -d' ' -f3 | tr -d '#'))"
printf '%s\n' "$rows" | head -10 | cut -d' ' -f3-
`````

### `ci-watch/sweep.sh`

`````bash
#!/usr/bin/env bash
# CI watch sweep (README thread). Lists failed GitHub Actions runs since the last sweep on ongoing, main
# and open-PR branches, with each failed job's error lines. State: last sweep time in /mnt/project-files/ci-watch/since.txt
# (falls back to 30 minutes ago). Usage: bash sweep.sh [since-ISO-time]
set -uo pipefail
R=mwtorq/ari_horse_game
since="${1:-$(cat /mnt/project-files/ci-watch/since.txt 2>/dev/null || date -u -d '-30 min' +%Y-%m-%dT%H:%M:%SZ)}"
now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
prs="$(gh api "repos/$R/pulls?state=open&per_page=100" --jq '.[] | "\(.head.ref)\t\(.number)"')"
echo "Sweep from $since to $now"
# Long runs (Unity, about 25 min) finish well after they start, so look back an extra 90 minutes and skip
# runs already in handled.txt (append a run ID there once it is fixed or handed off).
from="$(date -u -d "$since - 90 min" +%Y-%m-%dT%H:%M:%SZ)"
touch /mnt/project-files/ci-watch/handled.txt
gh api "repos/$R/actions/runs?per_page=100&created=>=$from" \
  --jq '.workflow_runs[] | select(.status=="completed") | select(.conclusion=="failure" or .conclusion=="startup_failure" or .conclusion=="timed_out") | "\(.id)\t\(.name)\t\(.head_branch)\t\(.event)\t\(.conclusion)\t\(.head_sha[0:7])\t\(.display_title[0:90])"' |
while IFS=$'\t' read -r id name br ev concl sha title; do
  grep -qx "$id" /mnt/project-files/ci-watch/handled.txt && continue
  pr="$(printf '%s\n' "$prs" | awk -F'\t' -v b="$br" '$1==b{print $2}' | head -1)"
  # All branches count (Dec 24: a thread-branch push with no PR failed unseen until the user found it).
  echo "=== run $id | $name | $br${pr:+ (PR $pr)} | $ev | $concl | $sha | $title"
  gh api "repos/$R/actions/runs/$id/jobs" --jq '.jobs[] | select(.conclusion=="failure") | "\(.id)\t\(.name)"' |
  while IFS=$'\t' read -r jid jname; do
    echo "--- job $jname ($jid)"
    gh api "repos/$R/actions/jobs/$jid/logs" 2>/dev/null | sed 's/^[0-9T:.Z-]* //' |
      grep -E '##\[error\]|error CS|Error:|error:|FAILED|Exception|BUILD FAILED|\*\* ARCHIVE FAILED' | grep -v 'echo "' | head -15
  done
done
echo "$now" > /mnt/project-files/ci-watch/since.txt
`````

### `ci-watch/uploaded.sh`

`````bash
#!/bin/bash
# Record the Builds page version just uploaded.
P=/mnt/project-files/builds-page
cp $P/index.html $P/uploaded.html && sed -i -E "s/version=[^ ]*/version=$1/" $P/state.txt && cut -c1-80 $P/state.txt
`````

### `estimates/make.py`

One change from the original: the owner's own usage meter readings in `READINGS` are replaced by one example row.

`````python
#!/usr/bin/env python3
"""Builds log.md (what threads read) and index.html (the Estimates page) from entries.csv.

Run:  python3 -I /mnt/project-files/estimates/make.py
Then publish index.html to the Estimates page (slug in PAGE.txt) with publish_files.
"""
import csv, html, os, statistics, datetime

HERE = os.path.dirname(os.path.abspath(__file__))

# kind key -> (label, quote used until a row has 2 actuals of its own)
KINDS = [
    ("fix", "One fix or tweak: one or two files, or one prop moved or resized", 6),
    ("page", "A page, report or small tool made from data already at hand", 6),
    ("docs", "Docs-only PR, rule text, backlog rows", 6),
    ("merge", "Merging several branches, checks and opening the PR", 8),
    ("art", "One new model, texture set or art pass on one place, with a preview", 12),
    ("research", "Research, review or hunting for a cause, with no build", 17),
    ("feature", "A new feature in code across several files, or a memory or performance pass", 25),
    ("large", "A large art or world pass: several places or 4+ models, with a world rebuild", 50),
]
RATE = "0.05"
RATE_RANGE = "0.03 to 0.07"
READINGS = [
    # (when, 5-hour %, weekly all-models %, weekly per-model %, note): one row per reading of the usage meter
    ("Jan 1, 4:01 PM", "18%", "5%", "7%", "Example row. Replace with your own readings."),
]


def load():
    rows = []
    with open(os.path.join(HERE, "entries.csv"), newline="", encoding="utf-8") as f:
        for r in csv.DictReader(f):
            r = {k: (v or "").strip() for k, v in r.items() if k}
            if not r.get("actual_min"):
                continue
            r["actual"] = float(r["actual_min"])
            r["quote"] = float(r["quote_min"]) if r.get("quote_min") else None
            rows.append(r)
    rows.sort(key=lambda r: r["date"], reverse=True)
    return rows


def num(x):
    return str(int(x)) if float(x).is_integer() else f"{x:.1f}"


def table_rows(rows):
    out = []
    for key, label, start in KINDS:
        acts = sorted(r["actual"] for r in rows if r["kind"] == key)
        quote = round(statistics.median(acts)) if len(acts) >= 2 else start
        out.append((key, label, quote, acts))
    return out


def ratio(rows, only_table):
    sel = [r for r in rows if r["quote"] and (r["from_table"] == "y") == only_table]
    q = sum(r["quote"] for r in sel)
    a = sum(r["actual"] for r in sel)
    return (len(sel), q, a, (a / q if q else 0))


def off(r):
    if not r["quote"]:
        return "no quote given"
    x = r["quote"] / r["actual"]
    if 0.5 <= x <= 2:
        return "within range"
    return f"{x:.1f}x high" if x > 1 else f"{1/x:.1f}x low"


def make_md(rows, trows, rt, ro, stamp):
    L = []
    L.append("# Estimates: rates, minutes table and log (B1935, B1944; rule in CLAUDE.md)")
    L.append("")
    L.append(f"Built {stamp} by make.py from entries.csv. DO NOT EDIT THIS FILE: it is rewritten on every run.")
    L.append("")
    L.append("## How to estimate")
    L.append("")
    L.append("1. Pick the row below by the size of the CHANGE you expect to make, not by the subject. Two edits in one file are a fix, even when the subject is art or people.")
    L.append("2. Cause not found yet? Quote ONLY the fix row first, then re-quote once the cause is found (\"if it needs a new model, add 12\"). Not sure between two rows? Quote the SMALLER one.")
    L.append("3. Quote the figure as it stands: no buffer, no rounding up. The range is half to double.")
    L.append("4. A job with several parts is the sum of its rows, each counted once, but only for parts you already know are needed.")
    L.append(f"5. Usage on Ultra = working minutes x {RATE} points of the 5-hour limit ({RATE_RANGE}). Weekly all-models = that / 3.5. Weekly Fable = that x 0.55 for work on Fable.")
    L.append("6. A clock ETA = the time now + the row's minutes, said to the minute. Add build time only when a build is part of the job, from the last run of that kind.")
    L.append("7. Unapproved builds and fix rounds go on a separate line, outside the main figure.")
    L.append("")
    L.append("## Minutes table (median of the logged actuals for each kind)")
    L.append("")
    L.append("| Kind of work | Quote (working min) | Actuals behind it |")
    L.append("|---|---|---|")
    for key, label, quote, acts in trows:
        L.append(f"| {label} (`{key}`) | {quote} | {', '.join(num(a) for a in acts) or 'none yet'} |")
    L.append("")
    L.append(f"Quotes taken from the table so far: {rt[0]} jobs, {num(rt[1])} min quoted, {num(rt[2])} min actual, actual/quote = {rt[3]:.2f}.")
    L.append(f"Quotes not taken from the table: {ro[0]} jobs, {num(ro[1])} min quoted, {num(ro[2])} min actual, actual/quote = {ro[3]:.2f}.")
    L.append("")
    L.append("## When your work ends: add one line and rebuild")
    L.append("")
    L.append("1. Append one line to `/mnt/project-files/estimates/entries.csv` (read the file again just before, other threads write it too):")
    L.append("   `date,thread,work,kind,quote_min,actual_min,from_table,note`")
    L.append("   - `date`: `2026-12-30 14:05` in Central time. `kind`: one key from the table (`fix`, `page`, `docs`, `merge`, `art`, `research`, `feature`, `large`), by what the work turned out to be; join several with `+`.")
    L.append("   - `quote_min`: the working minutes you quoted, or empty. `actual_min`: working minutes, without waiting on builds. `from_table`: `y` if the quote was the table's figure. No commas inside a field.")
    L.append("2. Run `python3 -I /mnt/project-files/estimates/make.py`. It rewrites this file and `index.html`.")
    L.append("3. Publish the page: steps are in `/mnt/project-files/estimates/PAGE.txt`. If you can't, tell the thread \"Make usage estimates accurate\".")
    L.append("")
    L.append("## Log (newest first)")
    L.append("")
    L.append("| When (CST) | Thread | Work | Kind | Quote | Actual | Result | Note |")
    L.append("|---|---|---|---|---|---|---|---|")
    for r in rows:
        L.append(f"| {r['date']} | {r['thread']} | {r['work']} | {r['kind']} | {num(r['quote']) if r['quote'] else ''} | {num(r['actual'])} | {off(r)} | {r.get('note','')} |")
    L.append("")
    L.append("## Meter readings on Ultra (2x promo until Jan 3; measure again after it)")
    L.append("")
    L.append("| Time (CST) | 5-hour | Weekly all-models | Weekly Fable | Notes |")
    L.append("|---|---|---|---|---|")
    for t in READINGS:
        L.append("| " + " | ".join(t) + " |")
    L.append("")
    L.append("The first version of this file, with the Dec 29 notes in full, is log-old-20261229.md.")
    return "\n".join(L) + "\n"


def make_html(rows, trows, rt, ro, stamp):
    e = html.escape
    def tr(cells, cls=""):
        return f"<tr{cls}>" + "".join(f"<td>{c}</td>" for c in cells) + "</tr>"
    trs = "".join(tr([e(label), f"<b>{quote}</b>", e(", ".join(num(a) for a in acts) or "none yet")]) for _, label, quote, acts in trows)
    logs = ""
    for r in rows:
        res = off(r)
        cls = "ok" if res == "within range" else ("none" if res.startswith("no quote") else "bad")
        logs += tr([e(r["date"][5:]), e(r["thread"]), e(r["work"]) + (f"<div class='note'>{e(r.get('note',''))}</div>" if r.get("note") else ""),
                    e(r["kind"]), num(r["quote"]) if r["quote"] else "", f"<b>{num(r['actual'])}</b>", f"<span class='{cls}'>{e(res)}</span>"])
    reads = "".join(tr([e(c) for c in t]) for t in READINGS)
    within = sum(1 for r in rows if off(r) == "within range")
    quoted = sum(1 for r in rows if r["quote"])
    return f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>Estimates</title>
<meta name="claude:search" content="Estimates page for A Horse Chapter. It shows the working minutes to quote for each kind of work, the measured usage rate, the meter readings, and a log of every job with its quote and what it took, newest first. A plain cream page with a green header and tables.">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Libre+Franklin:wght@400;600;700&display=swap">
<style>
:root{{--green:#2f5d3a;--cream:#f7f2e6;--ink:#2a2620;--line:#d9cfb8;--card:#fffdf7;--muted:#6f675a;--bad:#a23b2a;--ok:#2f6b3a}}
*{{box-sizing:border-box}}
body{{margin:0;background:var(--cream);color:var(--ink);font:16px/1.5 "Libre Franklin",system-ui,sans-serif}}
header{{background:var(--green);color:#fff;padding:22px 20px}}
header h1{{margin:0;font-size:26px}}
header p{{margin:6px 0 0;opacity:.9;font-size:14px}}
main{{max-width:1000px;margin:0 auto;padding:18px 16px 60px}}
h2{{font-size:19px;margin:28px 0 8px;color:var(--green)}}
.cards{{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:12px;margin-top:6px}}
.card{{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:12px 14px}}
.card .big{{font-size:26px;font-weight:700;color:var(--green)}}
.card .lbl{{font-size:13px;color:var(--muted)}}
.wrap{{overflow-x:auto;background:var(--card);border:1px solid var(--line);border-radius:10px}}
table{{border-collapse:collapse;width:100%;font-size:14px}}
th,td{{text-align:left;padding:8px 10px;border-bottom:1px solid var(--line);vertical-align:top}}
th{{background:#efe7d3;font-weight:600;white-space:nowrap}}
tr:last-child td{{border-bottom:0}}
.note{{color:var(--muted);font-size:12.5px}}
.bad{{color:var(--bad);font-weight:600}}.ok{{color:var(--ok);font-weight:600}}.none{{color:var(--muted)}}
ol{{padding-left:22px;margin:6px 0}} li{{margin:3px 0}}
</style></head><body>
<header><h1>Estimates</h1><p>What to quote, what the work really took, and the measured usage rate. Updated {e(stamp)}.</p></header>
<main>
<div class="cards">
<div class="card"><div class="big">{RATE}</div><div class="lbl">points of the 5-hour limit for each minute one thread works (range {RATE_RANGE}, Ultra plan)</div></div>
<div class="card"><div class="big">{rt[3]:.2f}</div><div class="lbl">actual &divide; quoted, for the {rt[0]} quotes taken from the table ({num(rt[2])} of {num(rt[1])} min). 1.00 is perfect; below 1 means quotes ran high.</div></div>
<div class="card"><div class="big">{ro[3]:.2f}</div><div class="lbl">actual &divide; quoted, for the {ro[0]} quotes made before the table or without it</div></div>
<div class="card"><div class="big">{within} of {quoted}</div><div class="lbl">quoted jobs that landed within half to double of the quote</div></div>
</div>

<h2>Minutes to quote, by kind of work</h2>
<div class="wrap"><table><thead><tr><th>Kind of work</th><th>Quote (working min)</th><th>What past jobs of this kind took</th></tr></thead><tbody>{trs}</tbody></table></div>
<ol>
<li>The row is picked by the size of the change, not by the subject. Two edits in one file are a fix.</li>
<li>When the cause is not yet known, only the fix row is quoted first, and the job is quoted again once the cause is found. Between two rows, the smaller one is quoted.</li>
<li>Every finished job is added to the log below, and each row above is recomputed as the median of its jobs every time one is added.</li>
<li>The figure is quoted as it stands, with no buffer and no rounding up. The range is half to double.</li>
<li>A clock time is the time now plus these minutes. Build time is added only when a build is part of the job.</li>
<li>One hour of one thread working is about 3% of the 5-hour limit, 0.9% of weekly all-models and 1.7% of weekly Fable.</li>
</ol>

<h2>Every job: quote against actual, newest first</h2>
<div class="wrap"><table><thead><tr><th>When (CST)</th><th>Thread</th><th>Work</th><th>Kind</th><th>Quote (min)</th><th>Actual (min)</th><th>Result</th></tr></thead><tbody>{logs}</tbody></table></div>

<h2>Meter readings behind the rate</h2>
<div class="wrap"><table><thead><tr><th>Time (CST)</th><th>5-hour</th><th>Weekly all models</th><th>Weekly Fable</th><th>Notes</th></tr></thead><tbody>{reads}</tbody></table></div>
<p class="note">Measured while the 2x usage promo runs. It ends Jan 3, and the rate is measured again after that.</p>
</main></body></html>
"""


def main():
    rows = load()
    trows = table_rows(rows)
    rt, ro = ratio(rows, True), ratio(rows, False)
    now = datetime.datetime.now(datetime.timezone.utc) - datetime.timedelta(hours=6)
    stamp = now.strftime("%b %d, %Y, %I:%M %p Central").replace(" 0", " ")
    open(os.path.join(HERE, "log.md"), "w", encoding="utf-8").write(make_md(rows, trows, rt, ro, stamp))
    open(os.path.join(HERE, "index.html"), "w", encoding="utf-8").write(make_html(rows, trows, rt, ro, stamp))
    print("table:", [(k, q) for k, _, q, _ in trows])
    print("from table:", rt, "other:", ro)


if __name__ == "__main__":
    main()
`````

### `world-map/page/index.html`

`````html
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>World map</title>
<meta name="claude:search" content="The full labeled map of the game world, north up, with every town, farm, homestead, cave and landmark you can find, and the world's size in square miles. A painted top-down terrain map with the sea to the northwest, desert southwest, tundra southeast and a big city filling the northeast corner, whose landmarks are numbered with a list.">
<style>
@font-face{font-family:Signika;src:url(Signika-Regular.ttf) format("truetype");font-weight:400}
@font-face{font-family:Signika;src:url(Signika-Bold.ttf) format("truetype");font-weight:700}
:root{color-scheme:light dark;--bg:light-dark(#fff,#101418);--ink:light-dark(#101418,#e8ecef);--mut:light-dark(#4a5560,#a7b0b8);--card:light-dark(#f2f4f6,#1a2026)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.55 Signika,system-ui,sans-serif}
main{max-width:1240px;margin:0 auto;padding:20px 16px 40px}
h1{font-size:clamp(28px,5vw,44px);line-height:1.05;margin:0 0 6px}
h2{font-size:22px;margin:22px 0 8px}
p{margin:0 0 12px;color:var(--mut);max-width:70ch}
img{width:100%;height:auto;display:block;border-radius:6px}
.figs{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px;margin:14px 0 18px}
.figs div{background:var(--card);border-radius:8px;padding:10px 12px}
.figs b{display:block;font-size:26px;line-height:1.1}
ol{columns:2 12em;padding-left:30px;margin:0;font-size:17px}
.city{display:grid;grid-template-columns:minmax(0,3fr) minmax(0,2fr);gap:18px;align-items:start}
@media(max-width:760px){.city{grid-template-columns:minmax(0,1fr)}}
</style></head><body><main>
<h1>World map</h1>
<p>North is up. Red dots are the places you can find in the game; the small white dots in the city are its landmarks, numbered in the close-up below. The hidden sea city is left off on purpose. Updated Dec 24, 2026, 11:25 AM CST, from the current working build: the smaller sea (a gulf on the west edge round the hidden sea city, with Gannet Rock), the bigger City Horse Market, the east ridge places and the city canal.</p>
<div class="figs">
<div><b>31.3 sq mi</b>whole world, 5.6 mi on each side</div>
<div><b>29.2 sq mi</b>land</div>
<div><b>2.1 sq mi</b>sea</div>
<div><b>1.3 sq mi</b>city</div>
</div>
<a href="map.jpg"><img src="map.jpg" alt="Labeled top-down map of the whole game world"></a>
<p style="margin-top:12px">The scale bar on the map is 1 mile. This is the 5.6-mile world with its new land filled in. New in the south: the desert now sits in the south-west corner with an oasis and an old well; between it and the red canyon a mesa road runs through the town of Sagebrush, under the Stone Arch and past the Hoodoo Garden to the Canyon Camp, the Mesa Overlook and the Hidden Falls; the tundra has an igloo camp, the Aurora Lookout, a frozen lake and a trapper's cabin; and a coast road runs past Windmill Ridge and Seabreeze Farm to Driftwood Cove on the sea's south shore. The north has the north road, Fernhill, Mirror Lake, the castle ruins, the Old Quarry and the Ranger Station. New in the west, between the sea and the desert: a west coast road from Seabreeze Farm to the fishing town of Westport and its harbor, Heron Marsh with a boardwalk, West Range Ranch, Gannet Homestead and Larkspur Farm, a cattle trail past Cottonwood Spring to the Line Camp and the Red Bluffs, and the Old Mission ruins north of the Old Well. New in the east, between Timber Pond and the Hilltop Lookout: a ridge lane from the end of the east road to the logging camp, past Hillside Chapel and its churchyard above the pond, Ridge Vineyard with its winery barn on the east slope, and the Standing Stones on the hilltop. The east ridge places are in PR 603, which is not merged yet, so they are not in a download yet.</p>
<h2>City landmarks</h2>
<div class="city"><a href="city.jpg"><img src="city.jpg" alt="Close-up of the city with numbered landmark markers"></a>
<ol><li>City Market</li><li>City Horse Market</li><li>Grand Hotel</li><li>Central Park</li><li>City Hall</li><li>City Arena</li><li>Downtown</li><li>Old Town</li><li>Union Station</li><li>Bus Terminal</li><li>City Museum</li><li>Public Library</li><li>Courthouse</li><li>St. Mary&#x27;s Cathedral</li><li>Grand Theater</li><li>Opera House</li><li>Observation Tower</li><li>City Stadium</li><li>Equestrian Center</li><li>City University</li><li>Botanic Garden</li><li>Westgate Mall</li><li>Police Station</li><li>Fire Station</li><li>City Hospital</li><li>Market Hall</li><li>Liberty Monument</li><li>Art Gallery</li><li>Convention Center</li><li>Science Center</li><li>Old Water Tower</li><li>Lantern Street</li><li>Canal Bridge</li><li>Bandshell</li><li>Liberty Tower</li><li>Harbor Point Tower</li><li>Crown Hotel</li><li>Riverside Apartments</li><li>Department Store</li><li>City Bank</li><li>Post Office</li><li>Concert Hall</li><li>City Aquarium</li><li>City Wheel</li><li>Observatory</li><li>City Parking Garage</li><li>TV Tower</li><li>Sports Center</li><li>City Zoo</li><li>Majestic Cinema</li><li>Ice Rink</li><li>City Pool</li><li>Carousel Plaza</li><li>Horse and Rider Plaza</li></ol></div>
</main></body></html>
`````

### `world-map/labelmap.py`

`````python
import json,sys
from PIL import Image,ImageDraw,ImageFont
d=json.load(open('Assets/World/Data/props.json'))
im=Image.open('Assets/World/Art/Textures/world_map.jpg').convert('RGB')
N=im.size[0]; H=float(d.get('half',3900.0))
dr=ImageDraw.Draw(im)
F=ImageFont.truetype('/home/user/ari_horse_game/unity/Assets/Fonts/Resources/GameFont/Signika-Bold.ttf',22)
S=ImageFont.truetype('/home/user/ari_horse_game/unity/Assets/Fonts/Resources/GameFont/Signika-Bold.ttf',15)
B=ImageFont.truetype('/home/user/ari_horse_game/unity/Assets/Fonts/Resources/GameFont/Signika-Bold.ttf',40)
def px(x,z): return ((x+H)/(2*H)*N, (H-z)/(2*H)*N)
w_=json.load(open('Assets/World/Data/world.json'))
cx,cz=w_['places']['city']
pl=[p for p in d['mapPlaces'] if not p['hidden']]
city=[p for p in pl if p['name']!='City' and (p['x']-cx)**2+(p['z']-cz)**2<1400**2 and p['x']+p['z']>5900 and p['x']>=2500 and p['z']>=2450]
rest=[p for p in pl if p not in city]
boxes=[]
for p in rest:
    u,v=px(p['x'],p['z']); dr.ellipse([u-6,v-6,u+6,v+6],fill=(200,30,30),outline=(255,255,255),width=2)
base=im.copy()
for k,p in enumerate(city):
    u,v=px(p['x'],p['z']); dr.ellipse([u-4,v-4,u+4,v+4],fill=(255,255,255),outline=(0,0,0),width=1)
for p in rest:
    u,v=px(p['x'],p['z']); t=p.get('label') or p['name']; w=dr.textlength(t,font=F)
    cands=[(dx,dy) for dy in (-12,8,-34,28,-56,50,-78,72,-100,94) for dx in (10,-w-10)]
    for dx,dy in cands:
        b=(u+dx,v+dy,u+dx+w,v+dy+24)
        if b[2] < N - 4 and b[0] > 4 and b[1] > 4 and b[3] < N - 4 and all(b[2]<o[0] or b[0]>o[2] or b[3]<o[1] or b[1]>o[3] for o in boxes): break
    if abs(dy) > 34:                                    # pushed out by its neighbours: a thin leader back to the dot
        dr.line([u,v,b[0] if dx > 0 else b[2],b[1]+12],fill=(0,0,0),width=4); dr.line([u,v,b[0] if dx > 0 else b[2],b[1]+12],fill=(255,255,255),width=2)
    boxes.append(b)
    dr.text((b[0],b[1]),t,font=F,fill=(255,255,255),stroke_width=3,stroke_fill=(0,0,0))
for t,(x,z) in {"N":(0,H-200),"S":(0,-H+120),"E":(H-180,0),"W":(-H+100,0)}.items():
    u,v=px(x,z); dr.text((u-12,v-20),t,font=B,fill=(255,255,255),stroke_width=3,stroke_fill=(0,0,0))
u0,v0=60,N-60; L=1609.344/(2*H)*N
dr.rectangle([u0,v0,u0+L,v0+10],fill=(255,255,255),outline=(0,0,0),width=2)
dr.text((u0,v0-30),"1 mile",font=F,fill=(255,255,255),stroke_width=3,stroke_fill=(0,0,0))
im.save(sys.argv[1],quality=88)
# Inset: the city at 3x with big numbered markers (dark numbers on light dots, outlined)
xs=[px(p['x'],p['z']) for p in city]
u0=min(a for a,b in xs)-40; u1=max(a for a,b in xs)+40; v0=min(b for a,b in xs)-40; v1=max(b for a,b in xs)+40
side=max(u1-u0,v1-v0); u1=u0+side; v1=v0+side
Z=4; ins=base.crop((int(u0),int(v0),int(u1),int(v1))).resize((int(side*Z),int(side*Z)),Image.LANCZOS)
di=ImageDraw.Draw(ins); FN=ImageFont.truetype('/home/user/ari_horse_game/unity/Assets/Fonts/Resources/GameFont/Signika-Bold.ttf',54)
placed=[]
for k,p in enumerate(city):
    a,b=px(p['x'],p['z']); a=(a-u0)*Z; b=(b-v0)*Z
    for _ in range(200):                                    # nudge apart markers that would overlap
        hit=[q for q in placed if (q[0]-a)**2+(q[1]-b)**2<72**2]
        if not hit: break
        q=hit[0]; dx,dy=a-q[0],b-q[1]; n=max(1e-3,(dx*dx+dy*dy)**.5); a+=dx/n*8 if n>1e-3 else 8; b+=dy/n*8
    placed.append((a,b))
    ox,oy=px(p['x'],p['z']); ox=(ox-u0)*Z; oy=(oy-v0)*Z
    if (a-ox)**2+(b-oy)**2>15**2: di.line([ox,oy,a,b],fill=(20,20,20),width=3)
    di.ellipse([ox-5,oy-5,ox+5,oy+5],fill=(20,20,20))
    t=str(k+1); tw=di.textlength(t,font=FN)
    di.text((a-tw/2,b-34),t,font=FN,fill='white',stroke_width=6,stroke_fill=(15,15,15))
# cut to the landmarks, so the city fills the picture (user, Dec 25: "with the expanded city map larger")
M=70
ins=ins.crop((max(0,int(min(a for a,b in placed)-M)),max(0,int(min(b for a,b in placed)-M)),min(ins.width,int(max(a for a,b in placed)+M)),min(ins.height,int(max(b for a,b in placed)+M))))
ins.save(sys.argv[1].replace('.jpg','-city.jpg'),quality=88)
json.dump([p['name'] for p in city],open(sys.argv[2],'w'))
print(len(rest),'labels',len(city),'city landmarks')
`````
