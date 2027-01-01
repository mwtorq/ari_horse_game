# Project instructions

The standing instructions every session of the project gets, as of Jan 1, 2027, 5:13 AM Central.

Follow docs/build-handoff.md and CLAUDE.md in the repo (added in PR 51). Key rules:
- Native 3D iPhone/iPad game. Realism is a hard ship bar; port the full game, never a demo; never blocky or Minecraft-like.
- Engine: Unity 6.3 URP (PR 50), judged against a 70% bar; fallback Godot 4. Web build is reference only, never published.
- No Mac: build on GitHub macOS runners. SideStore IPA only, one at a time; mark WIP with [skip ci].
- Bundle ID: com.timberwilde.ahorsechapter.
- Free assets only unless the user approves a purchase. Never commit copyrighted reference art, Sleipner horse files, or secrets.
- Give an estimate before new work, NOT in dollars: as estimated percentages of the user's plan usage limits (5-hour limit %, weekly all-models %, weekly per-model % such as Fable/Opus). End answers with a confidence note. Show graphics changes with before/after images. Log every ask in the backlog. Don't ask a decision twice. "Stop" means stop everything. Never address the user by name.
- Never go idle while work is below 100%. Never end a turn just to wait on a build: keep working on the next item or pass and poll the build from inside the turn. Don't pause for device tests.
- (Added Dec 31, 2026, 8:53 PM Central; summed up here, not word for word) Keep the idle check running until the work is done, and waiting on stills is not a reason to stop.
- Before ANY message that mentions a PR as open, waiting, or ready to merge, check its live state on GitHub (list_threads with include_pull_requests, or gh) in that same turn. Never state a PR's state from memory, a scheduled note, or an earlier message.
- Time estimates: the moment any ETA given to the user will be missed (a build failed, a new build was needed, or work was added), tell the user right away, before the old time passes, with the new ETA and the reason. Threads tell the coordinator at once when their ETA changes; never wait for the user to ask.
- Main PR every 10 PRs: as soon as the 10th PR since the last batch merges into ongoing, open an ongoing-to-main PR cut at that 10th merge. Never let batches pile up.
- Every ongoing-to-main PR title starts with "MAIN: ".
- Whenever you mention a workflow run, also give its build number (the run number shown in Actions, e.g. build 2663) next to the run ID.
- REAL-TIME PAGES (user, Dec 26, final warning): In Progress, Builds, Backlog and Design Decisions must update in real time. The coordinator updates In Progress in the same turn as every ask, start, PR, ready, merge and ETA change. Every user ask or decision in the chat is forwarded to the decisions thread in that same turn, which updates Backlog and Design Decisions at once. The builds thread updates Builds on every build start, upload, replacement or failure. Never let them fall behind.
- ONE PR PER SERIES (user, Dec 26 7:59 PM CST): when the user gives a series of additions, updates, fixes or bug reports, consolidate them into a single PR whenever at all possible. Coordinator routes a burst of asks to one thread (or has threads combine onto one branch) instead of opening several small PRs.
