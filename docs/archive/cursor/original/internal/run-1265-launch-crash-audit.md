# #1265 launch crash audit (tip `24bd701fbc`)

Run: https://github.com/mwtorq/ari_horse_game/actions/runs/46297953761  
IPA: `com.timberwilde.ahorsechapter` (~82 MB SideStore).  
Screenshots: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/sim-preview/{opening,ranch,worldmap}.png`

## Sim evidence

| Scene | File size | What the PNG shows | Verdict |
|-------|-----------|--------------------|---------|
| opening | 2.9 MB | **iOS SpringBoard / home screen** (“Horse Game” dark-green blank icon). Not the NYC apartment. | App **did not stay alive** after `-StartScene opening` (crash/exit before 8s screenshot). |
| ranch | 271 KB | Immersive HUD + “Soft tips…” progress on a **blank white** 3D viewport. | Process alive; SceneKit frame empty/unlit while densify streams. |
| worldmap | 275 KB | 2D SpriteKit ranch map with horse/rider HUD. | OK (no SceneKit HDR path). |

Sim job log: no `Exception` / Jetsam text; launches returned PIDs; script treated screenshots as success. Crash is silent from CI’s POV.

## Likely device crash (opening / first SceneKit present)

1. **Opening SceneKit first frame (strongest)**  
   `OpeningApartment3D.buildCamera` called `HorseTalesLook3D.tuneCamera` (`wantsHDR`, bloom, exposure adaptation) **then** enabled `wantsDepthOfField`.  
   `OpeningApartment3DView` used `.multisampling4X`.  
   Matches sim: opening StartScene → SpringBoard. Normal play path after “New profile” also enters `OpeningNYCView` → same init.

2. **Densify timing**  
   Opening densify was kicked from `OpeningApartment3D.init` (StateObject construction) before the SCNView presented. Ranch densify queued during `ImmersiveGameController.buildWorld` on main-thread world build. Soft tip JSON is ~25 MB; washer bin ~4 MB in this IPA.

3. **Keychain / bundle ID**  
   `KeychainSessionStore.service = "com.timberwilde.ahorsechapter.accounts"` — already renamed. Title/Continue uses `UserDefaults` (`GameSave`), not Keychain. **Unlikely cold-launch crash** unless user is mid cloud login (not default path).

4. **Entitlements / app groups**  
   Unsigned SideStore IPA; `Info.plist` has no app-group. `UIRequiredDeviceCapabilities` includes `metal` + `arm64` (fine for modern iPhones). No embedded.mobileprovision in the artifact.

5. **Force unwraps / fatalError on launch path**  
   Densify loaders used `assertionFailure` (Debug abort in sim Debug builds). Opening densify decode for `nyc` looks healthy (cols present). `fatalError` only in `init(coder:)` paths not used at launch.

## Crash-proof changes (local, **not pushed**)

- Disable HDR / bloom / DOF in `tuneCamera` and opening camera.
- SCNView AA: 4x → 2x (opening + immersive).
- Densify **armed only on scene present** (`armForScene`); opening densify moved to `startDensifyIfNeeded` from SCNView `makeUIView`.
- Loader failures → `DensifyGate.disableForError` + log (no `assertionFailure`).
- `Layout` fields including `cols` are optional / defaulted.
- Removed unused `soft_tips.ht.json.gz` from `DensifyData` (not loaded; wasted IPA bytes).

Awaiting user crash log + confirm before push. World-map integration remains paused behind this.
