# #36 tip asset / compile-health audit

**When:** 2026-11-27 23:51 CT (America/Chicago)  
**Tip:** `ab419ba0988298ce51f72f26eb2440d72d2243a0` on `cursor/ios-immersive-3d-74b3` ([PR #36](https://github.com/mwtorq/ari_horse_game/pull/36))  
**Scope:** tree + pbxproj + CI evidence only. **No** SideStore package, **no** store IPA write.  
**Related:** [ahg43-ios-immersive-3d.md](./ahg43-ios-immersive-3d.md)

## Verdict

Compile/package health for tip `ab419ba` looks **healthy**. `HorseGame/Models/` is present, wired into Resources as a **folder reference**, and CI SideStore succeeded with a **fat** artifact (~64.4 MB zip). **No `.scnassets`** on this tip — by design: SceneKit loads authored meshes from the `Models/` bundle folder via `BundledModel3D` (USDZ/OBJ/ModelIO), not `.scnassets` catalogs.

## Models /

| Check | Result |
|-------|--------|
| Path | `HorseGame/Models/` present |
| File count | **53** tracked paths |
| Layout | root meshes + `barn_kit/` (26) + `turf/` (5) |
| Extensions | 18× `.obj`, 18× `.glb`, 4× `.png`, 4× `.jpg`, 3× `.mtl`, 2× `.usdz`, + `manifest.json` / `seat_anchor.json` / attribution md |
| Heroes | `morgan.{usdz,obj,glb,mtl}` + albedo/hair PNG; `rider.{usdz,obj,glb,mtl}` + albedo; `tree`, `meadow_clump`, `cloud_puff`; Kenney `barn_kit/*`; turf color/roughness JPGs |
| pbxproj | `PBXFileReference` `path = Models` / `lastKnownFileType = folder`; **Models in Resources** build phase |
| Runtime | `BundledModel3D` resolves `Bundle.main` under `Models/` (+ `barn_kit` subdir); prefers usdz → obj → scn |

## .scnassets

| Check | Result |
|-------|--------|
| Tree paths matching `*.scnassets` | **0** |
| pbxproj `.scnassets` refs | **0** |

**Interpretation:** absence is **not** a missing-asset failure for this architecture. Gate scripts that key fat-IPA policy on `HorseGame/Models` **or** `*.scnassets` still see Models and apply the ≥50MB immersive rule. Do not treat “no scnassets” as red unless a future tip migrates loaders to scnassets and drops the Models folder.

## Compile / pbx health (no local xcodebuild)

Linux agent cannot run Xcode. Proxies used:

| Check | Result |
|-------|--------|
| Tip PR checks | SideStore **SUCCESS**, App Store job **SUCCESS** (skip note path) |
| Green run | `46075740810` @ tip `ab419ba` |
| SideStore artifact (API metadata only) | `ios-sidestore` **64,373,339** bytes zip, `expired=false` — fat, not stub |
| Tip `project.pbxproj` structure | UTF8 header OK; braces/parens balanced; **no** conflict markers; **no** nested `isa = PBX*` inside `children` (the #32 damage class) |
| Products children | no nested `PBXFileReference` definitions in Products block |
| Swift sources on tip | 37 under `HorseGame/` (incl. `ImmersiveGameView`, `RanchSCNWorld`, `BundledModel3D`, `Horse3DNode`, …) |

Note: repo `scripts/assert-pbxproj-sane.sh` always resolves pbxproj relative to the script’s git root (current checkout), so tip health above was validated by **copying tip pbxproj** and re-running the same structural checks, not by trusting a bare script invocation against this VM’s checked-out branch.

## Ops constraints observed during audit

- **IPA pause:** no opening / latest refresh (B10 remains **1.2.0/323**; latest md5 `e241a2b0…`).
- **#33** untouched (`324c340` CLEAN).
- Noted separately: #37 tip `a3f534e` greened — **no IPA** under pause.

## Follow-ups for immersive worker (not blockers on tip health)

1. If HT / visuals still fail, cause is likely **runtime look** (materials, lighting, turf sampling), not missing Models folder or CI compile.
2. `.glb` files exist in tree but `BundledModel3D.node` preference list is usdz/obj/scn — confirm glb is used elsewhere or accepted as source/export only.
3. Keep Models folder-reference packaging; adding empty `.scnassets` would not improve compile health.

## Red wake

No open-PR / recent-run **failures** at audit time. CI branch watches remain armed; wake and fix on any red — still **no IPA** until pause lifts / HT gate passes.

## CI log skim — Metal / assets (2026-11-27 23:57 CT)

Source: SideStore job logs for tip `ab419ba`, run [`46075740810`](https://github.com/mwtorq/ari_horse_game/actions/runs/46075740810) (Xcode 26.3 / iPhoneOS 26.2 SDK). No store IPA refresh; #33/#40 untouched.

### Metal

- **No Metal shader / MTLCompiler / pipeline warnings** in the log.
- `Metal` appears only as normal Swift module / toolchain paths (`Metal.swiftmodule`, `MobileAsset.MetalToolchain` via `builtin-swiftStdLibTool`) — not a product issue.
- Link line includes `-framework SceneKit -framework ModelIO` (expected for immersive). SceneKit uses Metal under the hood; CI does not surface GPU validation here.

### Assets / Models

| Signal | Finding |
|--------|---------|
| `HorseGame/Models` → app bundle | **`CpResource` … `HorseGame.app/Models`** — folder reference copied into the archive product (success path; no copy error) |
| `.scnassets` | **None** in build steps (matches tree audit) |
| `Assets.xcassets` | `actool` GenerateAssetSymbols + CompileAssetCatalogVariant **thinned** with `--warnings`; produced `Assets.car` + AppIcons — **no actool warning lines** |
| Packaging | `SideStore IPA ready: …/horse-game-1.2.0-190-sidestore.ipa` (fat artifact zip ~64.4MB per API) |

### Compiler / misc warnings (not Metal/asset blockers)

1. `GameFlowViews.swift:142` — `variable 'save' was never mutated; consider 'let'`
2. `GameScene.swift:354` — unused `wid` (prefer boolean test)
3. `ImmersiveGameController.swift:491` — unused `wid` (same)
4. Bundle ID UTI warning: `invalid character in Bundle Identifier` — underscore in `com.timberwilde.horse_game` (pre-existing; archive still succeeded)
5. `appintentsmetadataprocessor` — Metadata extraction skipped (no AppIntents dependency) — noise

**error: count in SideStore log:** 0

### Implication for HT / visuals

CI log skim does **not** show missing Models packaging or Metal compile failure. Visual HT issues remain likely **runtime** (materials/lighting/load paths for usdz/obj, turf sampling) rather than CI asset omission. Immersive worker: treat unused-`wid` / `save` as drive-by cleanups only if touching those files.
