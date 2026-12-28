````markdown
---
cursor:
  subagentId: "bc-f1cb7f34-c334-5735-972b-aedffb02da5e"
---

# SideStore IPA CI pause — dry-run / design

**When:** 2026-11-27 23:53 CT (America/Chicago)  
**Goal:** Keep tip CI as a **compile check** without emitting fat SideStore IPA zips while HT/visuals fail. Agent store IPA refreshes already paused. **#33** stays merge-ready (land this as a **separate PR** off `cursor/fix-pbxproj-ci-da5e`).

## Baseline workflow (pre-#40 / still on open tips)

Workflow: `.github/workflows/build-ios-ipa.yml` job `iOS (SideStore IPA)`

1. `assert-pbxproj-sane`
2. Select Xcode 26
3. `./scripts/package-ios-sidestore.sh` → `xcodebuild archive` **then** Payload zip → `releases/horse-game-*-sidestore.ipa` + fat-gate (≥50MB when `Models/`/`.scnassets` present)
4. Upload artifact `ios-sidestore` (`if-no-files-found: error`)

**Status:** [#40](https://github.com/mwtorq/ari_horse_game/pull/40) adds compile-only skip (verified green). **Open tips still use this baseline** until #33 then #40 merge and tips rebase — see below. App Store job already skippable via missing secrets — out of scope.

## Proposed minimal change (safe)

### 1. Script flag — `scripts/package-ios-sidestore.sh`

Env: `SIDESTORE_SKIP_IPA_PACKAGE` ∈ `{1,true,yes}` (case-insensitive).

- Still run **archive** (compile/link proof).
- If skip set: **do not** build Payload zip / copy `.ipa`; write `releases/ios-build-note.txt` with `ipa_packaging=skipped`, version/build from archived app Info.plist, `ipa_bytes=0`; exit **0**.
- If unset/false: existing full package + fat gate unchanged.

### 2. Workflow — env + conditional upload

On job `ios`:

```yaml
env:
  SIDESTORE_SKIP_IPA_PACKAGE: ${{ ... }}
```

Resolution order (first match wins in expression):

| Situation | Skip packaging? |
|-----------|-----------------|
| `vars.SIDESTORE_SKIP_IPA_PACKAGE` = `0`/`false`/`no` | **No** (force full IPA) |
| `vars.SIDESTORE_SKIP_IPA_PACKAGE` = `1`/`true`/`yes` | **Yes** |
| `workflow_dispatch` input `skip_sidestore_ipa` | honor input |
| `pull_request` (default during HT pause) | **Yes** — compile-only |
| `push` to `main`/`ongoing` | **No** — keep fat artifact for post-merge refresh when pause lifts |

Upload step:

- Always upload `releases/ios-build-note.txt`.
- Upload `releases/horse-game-*-sidestore.ipa` only when packaging not skipped (`if-no-files-found: ignore` for IPA glob, or split steps). Prefer **two-path** upload: note always; IPA when `SIDESTORE_SKIP_IPA_PACKAGE` is off. Artifact name stays `ios-sidestore` so consumers that only need the note still work; ops must not treat note-only as refreshable IPA (already true under store pause).

### 3. Why not touch #33 commits

Putting this on #33 risks delaying the user-ready pbxproj fix. Ship as `cursor/sidestore-ipa-skip-da5e` → PR vs `main` (or stack on #33 only if required for script inheritance — scripts already exist on tip of #33 / base branch).

Base: `cursor/fix-pbxproj-ci-da5e` so assert + fat-gate scripts are present.

## Risks / mitigations

| Risk | Mitigation |
|------|------------|
| Accidental skip on main | Default skip **only** on `pull_request`; push to main still packages |
| Ops refreshes from empty artifact | Store IPA refresh already paused; note has `ipa_packaging=skipped`; refresh script ≥50MB gate refuses thin/missing |
| Var typo | Explicit `0`/`1` docs in workflow comment + this file |
| Compile not actually tested | Archive still runs under skip |

## Out of scope

- Agent media refresh (`horse-game-latest` / B10 opening)
- App Store packaging
- Disabling the job entirely (would lose compile signal)

## Implemented (2026-11-27 23:53 CT)

| Item | Detail |
|------|--------|
| Branch | `cursor/sidestore-ipa-skip-da5e` @ `dabd12c` |
| Base | `cursor/fix-pbxproj-ci-da5e` (#33) — **#33 tip `324c340` unchanged** |
| Files | `scripts/package-ios-sidestore.sh`, `.github/workflows/build-ios-ipa.yml` |
| Behavior | PR tips: compile/archive only by default; `main`/`ongoing` push: full IPA; var/dispatch override |

Noted separately: tip `4fb0725` greened — **no store IPA refresh** under pause.

## Important: tip branches still fat-zip until #40 merges

**#40 only affects workflows that contain `dabd12c`.** Open tips (#36/#37/#39/…) still run the **pre-skip** SideStore job → full archive **and** ~70MB IPA zip on every tip until:

1. **[#33](https://github.com/mwtorq/ari_horse_game/pull/33)** merges to `main` (`324c340` — pbxproj / gate baseline; leave merge-ready / untouched by ops), then
2. **[#40](https://github.com/mwtorq/ari_horse_game/pull/40)** merges (stacked on #33; AHG-47 for-review) so `SIDESTORE_SKIP_IPA_PACKAGE` + PR-default compile-only lands on `main`, then
3. Tip branches **rebase/retarget** onto that `main` (or otherwise pick up the workflow file).

Until then: expect continued fat SideStore artifacts on those tips. **Do not** refresh agent store IPAs (`horse-game-latest-sidestore.ipa` / B10 opening) from them while the HT pause holds. **#33 / #40 untouched** by this ops agent.

Optional force without waiting for merge: repo Actions variable `SIDESTORE_SKIP_IPA_PACKAGE=1` only helps **after** a tip already has the #40 workflow; it does nothing on pre-#40 tips.

## Watch posture (2026-11-27 23:56 CT)

- **Event-wait on CI failures only** (existing GitHub CI branch/PR subscriptions). **No empty reds-scan turns / vanity pulses.**
- No store IPA refresh.
- Wake immediately on any **failure**; greens under pause → no action / no IPA.

## #40 CI verified (2026-11-27 23:55 CT)

Run `46114208886` @ `dabd12c`: **success**. Log: `SideStore mode: compile/archive only` → packaging skipped / archive OK (`0.3.4/7`). Artifact `ios-sidestore` **296 bytes** (note-only). No store IPA refresh. #33 still `324c340` CLEAN. Leave #40 for review.
````
