# #1257 SideStore hang investigation (565d923aa9)

Run: https://github.com/mwtorq/ari_horse_game/actions/runs/46290562894  
Build step started: 2026-11-29T17:36:53Z (~5.4+ min and still going; same pattern as #1243).  
No cancel / no requeue. Local `skip_appstore` commit `121dcd7213` remains unpushed.

## 1. Workflow timeout

`ios` (SideStore) job in `.github/workflows/build-ios-ipa.yml` has **no `timeout-minutes`**.  
GitHub-hosted default job timeout = **360 minutes** (~6 h) before kill.

## 2. Densify Swift mass vs Nov 28 fat IPA tip

| | Nov 28 tip `a041557` (run 46120024023) | Combined tip `565d923` |
|---|---|---|
| Swift files | **37** | **10,640** |
| Swift bytes | **0.47 MB** | **179.3 MB** |
| SideStore build step | **~32 s** (success) | **5.4+ min**, still in progress |

Largest at `565d923`:

| File | Bytes | Lines | Nov 28 size |
|---|---:|---:|---:|
| `HorseGame/RanchSCNWorld.swift` | 52.5 MB | 1,051,710 | 168 KB |
| `HorseGame/GeometryKit3D.swift` | 50.7 MB | 833,109 | 8.7 KB |
| Soft* tips | 10,137 files / 71.3 MB | ~155 lines each | ~0 |
| Look*3D-ish | 10,601 files / 75.3 MB | — | few |

## 3. Estimate

**Pathological compile / effective hang**, not a healthy “slow but finishing soon” build.  
Nov 28 packaged in ~32 s on a 37-file tree; this tip asks `swiftc`/Xcode to ingest two ~50 MB / ~1 M-line sources plus ~10k densify Soft tips. That matches the #1243 stall pattern. Job will not be killed by a workflow timeout until ~6 h; whether it ever emits an IPA is uncertain (type-check thrash / memory pressure more likely than a clean finish in tens of minutes).

Still watching #1257 only; will download fat `ios-sidestore` to store paths if it succeeds.
