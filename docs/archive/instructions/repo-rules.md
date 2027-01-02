<!-- Weekly copy of CLAUDE.md on the ongoing branch, Jan 2, 2027, 5:08 AM Central. Edit the original, not this. -->

# CLAUDE.md: standing rules for A Horse Chapter

The full history, decisions and verbatim user prompts are in [`docs/build-handoff.md`](docs/build-handoff.md).
Read it before design, art, CI or engine work.
When an instruction from the user is newer than that file, the newer instruction wins.

**Mandatory context for every revision:** re-read [`docs/request-backlog.md`](docs/request-backlog.md) (every bug, request and ban, by B-ID) and [`docs/game-design-42.md`](docs/game-design-42.md) (the 42-point design checklist) before each change.
Don't do vignette-only work that ignores the rest of the game.

Also read [`docs/world-map-guide.md`](docs/world-map-guide.md) (world layout and the 14 map elements that must stay) before world or map work, and [`docs/preferences.md`](docs/preferences.md) (the user's dated preference log, in which later entries override earlier ones) before art, onboarding or CI work.

## What we are building

- **A Horse Chapter** (also the app's display name;
  the user retired "Horse Game" on Dec 19, 2026, so call it A Horse Chapter everywhere): a native **3D game for iPhone and iPad, and for Android phones and tablets** (the Android copy, from Dec 23, 2026, is the same game from the same Unity project; so is the Windows PC version, from Dec 26, 2026),
  character and horse driven.
  Ride, care, show, race, plus quests.
  Full scope is the 42-point design plus the request backlog; **100% feature parity**, never a cut-down demo.
- **Look:** REALISTIC is a hard ship gate.
  Judge against the realistic concept art (Unity Milestone 1 target: the "farm fifteen years ago" storyboard frame).
  Never blocky, voxel, Minecraft-like, bubbly or chibi; matte dry turf, not wet or pond-green ground; hinged stall gates on posts; rider sits astride.
- **Nothing floats, sinks or clips** (user rule, Dec 25, 2026, B1434: "make a rule for this", after clerks stood inside Union Station's stone counter, B1433).
  Every person, horse, animal and object stands on a floor or the ground, and nothing is inside a solid: no wall, counter, shelf, prop or another body.
  Place people and animals on open floor beside or behind what they use, never in its footprint.
  The build checks it: `unity/Assets/People/Editor/PlacementCheck.cs` tests every placed person and horse when the scene is saved (feet within 8 cm of the floor under them, body touching no collider) and fails the check build on any failure; read its `[People] placement FAIL` lines.
  `unity/Assets/World/Editor/FloatCheck.cs` does the same for the models themselves (B1551): every piece of stone, brick, concrete or plaster in a town or landmark model must reach the ground or touch a piece that does; read its `[World] float FAIL` lines and fix the model's builder in `unity/Tools/world`.
  `unity/Assets/World/Editor/SinkCheck.cs` checks the other half (B1758): paving, a street or a square laid on the ground must hold up whoever stands on it, or their feet are hidden under it; read its `[World] sink FAIL` lines and give the model a collider (`col` in `unity/Tools/world/make_world.py`).
- **Landmark props stay on their own grounds** (B1586, Dec 25, 2026, after the Equestrian Center's jumps and hay stood on the sidewalk).
  Nothing that belongs to a city landmark stands on the sidewalk or in the street.
  The build checks it: `unity/Assets/World/Editor/GroundsCheck.cs` for the landmark models (read its `[World] grounds FAIL` lines) and `JobsBuild.CheckGrounds` for the props, coworkers and horses of the city jobs (`[Jobs] grounds FAIL`).
- **Every seat can be sat on** (user rule, Dec 25, 2026, B1444: "need to be able to sit on all such things").
  Every chair, bench, stool, sofa, pew, rocker, stand and theater seat in the game gets the Sit button, with Stand up to get off.
  A seat that is its own object is named as one (chair, bench, stool, sofa, pew, seat) and has a collider.
  A seat built into a bigger model gets a `seat_at(...)` or `seats_along(...)` call beside the code that builds it (`unity/Tools/world/build_town_art.py`), which writes its sit point to `unity/Assets/World/Data/seats.json`; rerun the builder (any builder takes `--seats-only` to write only that file) and commit the file.
  The build checks it: `unity/Assets/World/Editor/SeatCheck.cs` fails the check build when a placed model with seats has no sit points, or a sit point floats or is inside another object; read its `[World] seat FAIL` lines, and its `seat CLIPS` warnings for seats stuck in their own model's solids (left without Sit until the model's builder moves them).
- **Arrive facing the landmark** (user rule, Dec 25, 2026, B1477: "when teleporting, you should land facing the landmark so you don't have to look around to find it").
  Every map travel, passage and other teleport turns the player, the horse and the camera toward the place: `WorldMap.FaceLandmark` picks the direction, `RanchPlayer.FaceArrival` turns the view, and a horse is moved with `RanchHorse.PlaceAt(spot, yaw)` so it keeps the new heading.
- **World:** vast, made of interlocked pieces if needed.
  Compass: desert SW, tundra SE, city NE, underwater city NW.
  Keep every element of the user's map (see `docs/world-map-guide.md`).
  Town hub stays its current size.
- **Engine direction:** Unity 6.3 LTS (`6000.3.29f1`) with URP, Milestone 1 on PR #50 (`unity/` folder).
  Fallback is Godot 4.
  The Swift/SceneKit app in `HorseGame/` is the current shipping app until Unity passes the user's 70% judgment.
  The web build in `web-3d-game/` is a parity reference only; **do not publish it**.

## Build and distribution

- **No Mac.**
  GitHub-hosted macOS runners are the only Apple build machines.
  Check every API and symbol carefully before any CI push.
- Bundle ID for new work: **`com.timberwilde.ahorsechapter`**.
  The Swift app on `main` still uses the old `com.timberwilde.horse_game`.
- **SideStore unsigned IPA only** for packaging runs.
  Don't run the App Store job unless asked.
  The one addition (user, Dec 27, 2026, B1787: "testflight will not work due to beta testers under age of 13"; Firebase picked instead): builds of `ongoing` also send a signed copy to Firebase App Distribution once its secrets exist; SideStore stays, and a Firebase problem never fails the build.
  Every one of those builds goes to the Firebase group "Every build (owner only)" (alias `every-build`), which holds only the user (Dec 28, 2026, B1845); never add anyone else to it.
  Testers see a build and get an email only when a PR in it has the `notify testers` label (user, Dec 27, 2026, B1790: "default to no"); the user decides that, so never add the label unless asked.
  Never put the signed copy or a device ID on GitHub: the repository is public.
- **iOS and Android stay identical** (user rule, Dec 23, 2026, B660, B661: "an exact representation of the iOS version - 100% parity going forward").
  Every feature, fix, look and save ships on both from the same Unity project in `unity/`, in the same PR:
  - Never add a feature to one platform only, and never keep a second copy of the game code.
    Platform-only code (`#if UNITY_IOS`, `#if UNITY_ANDROID`, a file under `Assets/Plugins/iOS` or `Assets/Plugins/Android`, an importer setting for "iPhone") needs its match for the other platform in the same PR, or one line in the PR saying why none is needed.
  - Lay out every screen from `Screen.width`, `Screen.height` and `Screen.safeArea` (see `RanchHud`), never from a device name, so it fits any phone or tablet either way up.
  - **Words never cover buttons, and buttons never cover words** (user rule, Dec 25, 2026, B1402): draw every button through `RanchHud.Button` and every label and its backdrop through `RanchHud.Label` / `RanchHud.Shape`, so `HudSpace` can keep words off buttons. Moved words stay in edge or banner zones, never the middle of the screen (B1231). An open panel hides every other button and box until it closes (B1424).
  - **Notices have no box and never overlap** (user, Dec 27, 2026, B1784, B1785: "The leather cards are buttons. The notices are not. Make them visible depending on what it is over"): draw every passing message with `RanchHud.Notice(zone, text, style)`, never with a box or a drop shadow of its own; it stacks notices and picks light or dark words by what is behind them.
  - **No list shows a scroll bar or loses width to one** (user rule, Dec 25, 2026, B1430): scroll lists with `RanchHud.BeginScroll` / `EndScroll` (touch scrolling), never `GUI.BeginScrollView`; give the rows the list's full width. **An open panel hides everything else, never any overlays** (B1431): a panel draws its backdrop with `RanchHud.Shape` first and then its own parts, and a main-screen item drawn after it (like the three-dot button or the clock) skips itself when `HorseChapter.UiLook.HudSpace.UnderPanel(rect)` is true. The HUD check stills fail the build on any overlap (B1232).
    For "is this a tablet", use `DeviceFit.ScreenBudget.IsTablet`.
  - Draw every icon, box and bar of a game screen with `Ranch.RanchHud.Shape(...)`, never `GUI.DrawTexture`, and words and buttons with `RanchHud.Label` and `RanchHud.Button` (user, Dec 24, 2026, B1170: "Make sure no such remnants appear anywhere in game").
    These draw nothing while the menu or the world map covers the screen, so no coin, gem or other leftover shows through.
    Only the covering screens themselves (the menu, the opening, full-screen fades) draw directly.
  - The Android build is the `apk` job of [`.github/workflows/build.yml`](.github/workflows/build.yml): an APK to install by hand, package name `com.timberwilde.ahorsechapter`, **never published to a store**.
    Builds of `ongoing` also send the same APK to Firebase App Distribution once `FIREBASE_ANDROID_APP_ID` exists (Dec 28, 2026, B1866), under the same group and label rules as the iPhone version.
    Builds of `ongoing` always make the APK and put it beside the IPA on `unity-dev-latest` (`AHorseChapter-dev.apk`); on a thread branch add `[apk]` to the head commit only when a preview APK is really needed.
    It runs on Linux beside the iOS build and does not count against the one-IPA rule.
  - Don't change the APK's signing key (derived in CI from the `UNITY_LICENSE` secret by `unity/Tools/ci/android_signing_key.py`): with a different key a new APK will not install over the old one, and removing the old one removes its saves.
- **The Windows PC version is the same game too** (user, Dec 26, 2026, B1701: "could we add a port to pc?", "start it!").
  The keyboard, mouse and gamepad code is in `unity/Assets/Pc`, switched on by `PcPlay.PcInput.On`.
  - Draw every button with `RanchHud.Button` or `RanchHud.RepeatButton` and it gets a key, a gamepad button and a key cap by itself; put action buttons in `RanchHud.ActionSlot` places so their keys stay the same.
  - A control that reads `Input.touches` or fingers directly (a drag, a pinch) needs its mouse and `PcInput` match in the same PR; type names with `PcPlay.PcTextBox` where a phone opens its keyboard.
  - The build is the `windows` job of `build.yml`: builds of `ongoing` put `AHorseChapter-dev-windows.zip` on `unity-dev-latest`; on a thread branch add `[pc]` to the head commit only when it is really needed.
    Never published to a store, and it does not count against the one-IPA rule.
- **One build workflow** (user ask, Dec 23, 2026, B670): [`.github/workflows/build.yml`](.github/workflows/build.yml) runs the README check, the iOS build (Linux export, then the macOS IPA) and the Android APK as parallel jobs, each its own check, in one run per push or PR.
  Don't add separate workflows for these again.
- **Actions minutes are precious** (macOS bills 10x Linux on a private repo):
  - One IPA run in flight at a time; let it finish.
    No cancel-and-redispatch loops.
  - Put `[skip ci]` in work-in-progress commits, including docs-only PRs (a PR to `main` or `ongoing` triggers the macOS workflow).
  - Before pushing again after a CI failure, report the exact error.
  - Whenever you tell the user a build time or ETA, give the linked GitHub Actions run ID with it (user rule, Dec 19, 2026).
    Whenever you mention a run, also give its build number (user rule, Dec 25, 2026: "when you mention a run, also mention the build number").
    **Every mention of a PR, build or run links to it** (user rule, Jan 1, 2027, B2112: "Every reference to any PR or build or run should have a link to it.  Rule."): in every post, page, doc and PR body, link the PR (`https://github.com/mwtorq/ari_horse_game/pull/<n>`) and the run (`.../actions/runs/<run id>`) for a build.
    **Every GitHub link on a project page opens in the GitHub app** (user rule, Jan 1, 2027, B2119: "All artifact github links open in github app.  Rule."): give each one `target="_blank" rel="noopener"`; `/mnt/project-files/decisions/linkify.py <page>` adds them and links any plain PR, build or run number.
    The run ID is also in the release notes of each download.
  - Only builds of `ongoing` publish to the `unity-dev-latest` download; feature-branch builds go to `unity-dev-preview`.
  - **Check builds vs download builds** (Dec 23, 2026, B610-B612): a push to a thread branch is a check build (Linux only: compile, export, stills; no IPA, so it does not count against the one-IPA rule).
    Add `[ipa]` to the head commit only when a preview IPA is really needed.
    Builds of `ongoing` always make the IPA and render **no stills** (user choice) unless the commit says `[shots: ...]`.
  - Ask only for the stills you need: `[shots: breed,people]` in the head commit (file-name prefixes, such as `world-farm` or `clothes-girl`), `[no shots]` for none, `[shots: all]` for all 440 (about 10 min).
    The default on thread branches is only the `world-farm` stills (B1123, Dec 24, 2026): the full set ran out of memory on the bigger world (exit 137), so ask for it only when you need it.
    Hand-started runs take `ipa` and `shots` inputs.
  - A new push no longer cancels a running build; it waits, and only the newest waiting push builds.
    So push with `[skip ci]` until a change is ready to check.
  - Don't build IPAs whose visuals fail the realism gate unless the user asks for one.
    An IPA handed over must include the latest work from every stream.

## Assets, licenses and secrets

- **Free assets only** unless the user approves a purchase.
- Never commit copyrighted reference art (other games' screenshots or covers) or licensed models.
  The Sleipner horse may ship inside the build but must **not** be redistributed as files in the repo; it is supplied privately and git-ignored.
  Record every asset's license in `THIRD_PARTY_NOTICES.md`.
- Never commit or print secret values, and never ask the user to paste one into chat.
  Refer to secrets by name only.

## Working with the user

- Never address the user by a name, and don't ask for one.
  Use American English.
- **American terms only, never British** (user rule, Dec 26, 2026, B1733: "stop using British terms - use American terms").
  This covers every word players see or hear, every sign, the README, the docs, PR titles and messages to the user, and it means the words as well as the spelling:
  elevator (not lift), around (not round), candy (not sweets), package (not parcel), mail (not post), rental (not hire), line (not queue), cash register (not till), sidewalk, truck, gas, trash, pants, faucet, baseboard, story.
  The user's own quoted words stay as written.
  The build checks it: `unity/Tools/ci/american_english_check.py` fails on a British term in game text, signs or the README; add new ones you meet to its list.
- Give an estimate before starting new work, as percentages with ranges of the 5-hour limit, the weekly all-models limit and the weekly per-model limit (user rule, Dec 19, 2026; no dollar figures).
  Never call it "Copilot credits."
- **Estimate from measured time, never from token guesses** (user, Dec 29, 2026, B1935: "the estimates are proving worthless", after estimates ran 3 to 6 times above the real effort; method approved the same day: "Estimate changes are good").
  The rates and the log are in `/mnt/project-files/estimates/log.md`; read it before every estimate.
  - Usage = expected working minutes per thread times the measured rate for the model in that file.
    Until the file holds a rate for the current plan, give working minutes only and say the percentage is not yet measured.
  - Take the working minutes from logged actuals of similar work, not from a guess in hours: a small fix has taken 3 to 8 minutes, a new model or art pass 10 to 45 minutes.
    The log's table gives one figure for each kind of work: quote it as it stands, with no buffer added, and use the nearest smaller row when nothing fits.
  - **Pick the row by the size of the change, and quote only the fix row while the cause is unknown** (user, Dec 29, 2026, B1935: "But you've been overestimating", after jobs quoted at 20 and 35 minutes as art passes and code features turned out to be two-edit fixes of 6 and 5 minutes).
    Two edits in one file are a fix, whatever the subject.
    Quote the job again once the cause is found, and say in one line what would add to it.
  - **A job with several parts is its largest row plus 2 minutes for each further part, never the rows added together** (user, Dec 30, 2026, B1935: "So you're content to overestimate?", after summed quotes of 18 and 18 minutes took 3 and 6).
    The same small change repeated across many screens, files or models is the `sweep` row.
  - **Every finished job tunes the table** (user, Dec 29, 2026, B1935: "Are you using this data to further tweak future estimates?").
    Add one line to `/mnt/project-files/estimates/entries.csv` and run `python3 -I /mnt/project-files/estimates/make.py`: it sets each row to the median of its jobs and rebuilds the log and the Estimates page (B1944; update steps in `PAGE.txt` beside it).
    Never edit `log.md` by hand.
  - **A clock time or ETA comes from the same table** (user, Dec 29, 2026, B1935: "You said 9:20", "Bad estimate", after a 3-minute fix was promised in 10).
    It is the time now plus the table's minutes, said to the minute and never rounded up to a tidy time.
    Add build time only when a build is really part of the job, taken from the last run of that kind.
  - Give one middle figure with a range of half to double.
    A combined estimate adds the threads' middle figures, never their high ends, and counts work shared by two threads once.
  - List builds and fix rounds that are not yet approved on a separate line, outside the main figure.
  - The rates are measured again from two of the user's meter readings whenever the plan or the mix of models changes.
- End answers with an honest confidence note, such as "(confidence: 70% ± 10%)".
- Show every new graphic for acceptance, with full-frame before/after images and honest percentage judgments against the concept.
  Label previews honestly (for example, "Blender preview, not a Unity screenshot").
- **Record every design decision** (user rule, Dec 23, 2026, B650): when the user decides how something in the game works or looks, or sets a rule, add a dated line for [`docs/design-decisions.md`](docs/design-decisions.md) in the right section, in the same PR as the work (or a docs PR with `[skip ci]` commits),
  through the PR's change file (see the merge-conflict rule under Repo and PRs).
  Strike through any line it replaces and point to the new one.
  The coordinator republishes the matching page for the user.
- Track every new ask and bug in `docs/request-backlog.md` with a new B-ID, and update its rows as work progresses, through the PR's change file (see the merge-conflict rule under Repo and PRs).
  Move a row to Done only after the user confirms it live.
  Don't drop open items when priorities shift.
- Don't re-ask decisions already made.
  Report what changed in the game, not which agents ran.
- Propose alternatives when there is a real choice.
  Be token-conservative, but don't skip steps that cause rework.
- "Stop" or "Pause everything" means everything; resume only when told.
- Prefer reading specific files and `git log` / `git show` over slow repo-wide searches.
- Say "Ride and Rescue proportions plus ranch neutrals," never "Barbie Closet."
  Say "rebublish" when speaking of the concept gallery.

## Repo and PRs

- `main` is the default branch.
  **`ongoing` is the working branch** (restored Dec 19, 2026): open every feature PR from its own branch into `ongoing`, then the user merges `ongoing` into `main`.
  There is no `dev`.
  The user merges.
- **Every 10 PRs into `ongoing`, open an `ongoing` → `main` PR** (user rule, Dec 23, 2026): count from the last `ongoing` → `main` merge.
  It holds **exactly 10** (user, Dec 23, 2026): when the 10th merges, cut a branch `ongoing-to-main-<10th PR number>` at that PR's merge commit and open the PR into `main` from it, even if more PRs merge meanwhile; the check build on that branch is its check (don't wait for a later `ongoing` build).
  Title it `MAIN: ` followed by what players get (user rule, Dec 25, 2026: "all main pr titles should be prefixed with \"MAIN: \""), list the 10 PRs in the body, and check the README is current.
  The README thread does this on its 10-minute CI watch (`/mnt/project-files/ci-watch/count.sh` prints the 10th merge commit).
  The user merges it.
- Protection: `main` requires a PR for every change, with no force-push or deletion.
  `ongoing` blocks force-push and deletion, so update it only with fast-forwards or merges.
- Keep exclusive files per work track; don't fight another stream's files.
- **One PR for a series of requests** (user rule, Dec 26, 2026, B1754: "from now on, when I give you a series of additions/updates/fixes/bug requests/etc., consolidate them all together into a single PR if at all possible").
  Requests that arrive close together go into one branch, one PR and one check build, even when several threads do the work: the first thread's PR takes in the others' branches before anyone calls it ready.
  Open a separate PR only when the work can't be combined, and say why in it.
- **Names say what is inside** (user rule, Dec 22, 2026): give every PR a title that lists what changes in the game, in plain words, and never put `[skip ci]` in a PR title (if the repository's merge commits take the PR title, a skip marker there skips the build).
  The download's release title lists the PRs in the build.
- **No merge conflicts on shared docs** (user: "Mitigate that", Dec 23, 2026, B812):
  - Don't edit `docs/request-backlog.md` or `docs/design-decisions.md` in a feature PR.
    Put new and changed backlog rows and new decision lines in a new file `docs/changes/<branch>-<YYYYMMDD-HHMM>.md` (format in [`docs/changes/README.md`](docs/changes/README.md)).
    After the merge into `ongoing`, the `fold-docs` job of `build.yml` folds them in and deletes the file.
    Use a new file for each PR.
  - Keep `README.md` and `docs/design-decisions.md` one sentence per line: run `python3 -I tools/docs/one_sentence_per_line.py README.md` before committing.
    The build fails a PR that puts two sentences on one line, or a change file whose section doesn't exist.
  - **README in bullets, not walls of text** (user, Dec 25, 2026: "Use subbullets to describe things in readme instead of large walls of text", "Do not cut content"): each feature is a `- ` bullet with one short lead sentence, and every further sentence about it is its own `  - ` sub-bullet; never drop content when restructuring.
  - Before reporting a PR ready, merge the latest `ongoing` into it and check that GitHub shows it mergeable.
- **Keep `README.md` up to date** (user rule, Dec 20, 2026): every PR that adds or changes a player-facing feature also updates the README's "The game" and "What's in the game" sections (and the 42-point status table when a design point moves) in the same PR.
  Mark unmerged work as in progress, and refresh the screenshots when the look changes noticeably.
  The **README check** (the `readme` job of `.github/workflows/build.yml`, B641) fails any PR into `ongoing` or `main` that changes `unity/Assets/**` without changing `README.md`; for a change no player can see, write `[no readme]` in the PR description.
  Describe a PR's own features as built (they are, once it merges); mark *in progress* only work that is not in that PR, and put new lines in the section they belong to, not at the end of Riding.
