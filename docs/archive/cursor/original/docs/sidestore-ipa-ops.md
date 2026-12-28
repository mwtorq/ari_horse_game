````markdown
# SideStore IPA ops (B17 / B18)

## Event-driven (no empty pulses)

**IPA PAUSE (2026-11-27 ~23:47 CT):** Do **not** refresh opening or latest IPA while visuals fail HT — until explicitly asked or HT gate passes. Watch CI only; fix reds. #33 untouched. (Do not address the chat user as the user.)

Wake only on:

1. **Real CI failures** — diagnose/fix; do not vanity-poll.
2. **[#33](https://github.com/mwtorq/ari_horse_game/pull/33) merges** — restore green SideStore on `main`; refresh latest only if pause is lifted and IPA is fat (≥50MB).
3. **New green fat IPA on immersive #36** — refresh `latest` only after pause lifts / HT gate passes.

Between events: useful hardening (pbxproj guards, IPA policy scripts), not 35-check loops. **No compile/refresh of B10 IPAs under pause.**

**Ops posture:** event-driven ≠ stopped. Agent sleeps on GitHub watches and wakes on real events; under pause, wakes = reds only.

## Latest IPA policy

| Path | Role |
|------|------|
| `media/horse-game-latest-sidestore.ipa` | the user’s download — immersive #36 line only |
| `media/horse-game-b10-opening-*.ipa` | B10 confirm IPA — never overwrite `latest` |
| #39 / web CI ~273KB stubs | **Refuse** — exit 2 via gate script |

Repo helper:

```bash
./scripts/refresh-sidestore-latest.sh <source.ipa> <dest-latest.ipa> [min-bytes]
# default min-bytes = 50000000
```

## pbxproj hardening

`./scripts/assert-pbxproj-sane.sh` runs in GitHub Actions before xcodebuild (SideStore + App Store jobs). Catches nested `PBXFileReference` blobs inside `Products` children (the #32 damage mode).

## CI IPA size policy (in-repo)

`scripts/package-ios-sidestore.sh` writes `ipa_bytes=` into `ios-build-note.txt`.

| Tree | Behavior |
|------|----------|
| Has `HorseGame/Models` or `*.scnassets` (immersive #36/#37) | **Fail** if IPA &lt; 50MB (exit 3) — no silent stubs |
| Mainline SpriteKit (#33/#34/#39) | Thin IPA OK; log NOTE; ops must not refresh `latest` from it |

## Current pins (2026-11-27 ~22:58 CT)

- #33 head `324c340`: **the user-ready** (`mergeable_state=clean`; SideStore + App Store success)
- Commits on #33: `c251eb9` pbxproj · `a9645e0` assert+refresh gate · `324c340` immersive thin-IPA fail + PR trigger for immersive base
- #33 SideStore artifact stays mainline thin — **do not** refresh `latest` from it
- #36 head still `ab419ba` (1.2.0/190); #37 tip `3c375d8` green (B10 fat path separate from `latest`)
- Latest media: **1.2.0 / 190** (68MB, md5 `e241a2b0…`)
````
