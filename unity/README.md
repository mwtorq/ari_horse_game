# A Horse Chapter — Unity 6 (Milestone 1)

This folder holds a Unity 6.3 LTS (`6000.3.29f1`) project that uses URP. It is separate from the Swift app in `HorseGame/`. Milestone 1 builds one ranch scene, modeled on `concept-art-gallery/nyc-opening/04a-farm-fifteen-years-ago.jpg`: a farmhouse, a board-and-batten gambrel barn, white fences and a gate, a dirt lane, leafy trees and shrubs, and instanced lawn, long grass and wildflowers. There is no horse in the scene yet (the concept frame has none); the generator places one when `layout.json` names a horse model that exists. It has a fixed camera and a color-graded URP volume.

## How it builds

The scene is **generated at build time**, so no hand-made `.unity` or `.meta` files need to be merged:

1. The iOS export job in `.github/workflows/build.yml` runs `Ranch.EditorTools.RanchBuild.BuildIOS` on Ubuntu with game-ci.
2. `RanchSceneBuilder` builds the URP asset, materials, terrain, grass and placements into `Assets/Ranch/Generated/`. That folder is git-ignored.
3. The editor renders an editor screenshot, `build/screenshots/ranch-editor.png`.
4. Unity exports the iOS Xcode project.
5. A macOS job archives the Xcode project with signing disabled and zips `Payload/` into the unsigned SideStore IPA, bundle ID `com.timberwilde.ahorsechapter`.

The CI build needs three repository secrets: `UNITY_LICENSE` (the contents of a Unity Personal `.ulf` file), `UNITY_EMAIL` and `UNITY_PASSWORD`.

## Playing

The app opens on the concept frame. One finger anywhere on the screen moves you: push up or down to walk (further to jog), left or right to turn. Two fingers together drag the camera, and the button in the top right flips that drag direction. The ground, house, barn, fences and near trees are solid, the porch steps can be climbed, and the paddock gate swings open as you walk or ride up to it.

Two horses live in the paddock, a paint horse with a Western saddle and a bay Akhal-Teke ridden bareback. Each has a physics body: it grazes or stands, wanders on its own and is stopped by fences like you are. Walk up to one and press Ride. In the saddle, left and right steer, a push up or down (or the Faster and Slower buttons) steps through halt, walk, trot, canter and gallop, and Get off puts you back on the ground. Jump is available from a trot or faster, and there are two practice jumps in the paddock. Horses are turned back at the edge of the built land, and anything that falls below the ground is put back on the last good spot.

Care: each horse has Fed, Water and Coat levels that run down as time passes (faster with work) and are saved on the device. Take hay from the hay stack and press Feed hay next to a horse, pump water at the hand pump to fill the trough (a thirsty horse walks over and drinks by itself), and press Brush next to a horse. A hungry or thirsty horse will not gallop.

In the editor use WASD and hold the right mouse button to look.

People: the rider figure sits in the saddle while you ride (walking stays first person). Townsfolk and background people from `Assets/People` stand around the ranch; `RanchSceneBuilder.BuildPeople` places them and CI saves `ranch-rider-*` and `ranch-person-*` screenshots.

## Regenerating the art

Everything is generated from the CC0 textures already committed under `Assets/Ranch/Art/Textures`. See `THIRD_PARTY_NOTICES.md`. The scripts run with Blender, or with plain Python after `pip install bpy numpy pillow scipy`.

```bash
cd unity
python3 Tools/blender/derive_art.py Assets/Ranch/Art            # foliage atlases, recolored terrain and paint, materials.json
python3 Tools/blender/make_data.py Assets/Ranch/Data            # layout, terrain height, splat and ground cover density
python3 Tools/blender/build_horse.py <unzipped Sketchfab download> Assets/Ranch/Art   # paint horse FBX, textures, Trot clip
python3 Tools/blender/build_horse_akhal.py <unzipped Sketchfab download> Assets/Ranch/Art   # Akhal-Teke FBX, textures, Walk clip
python3 Tools/blender/build_props.py Assets/Ranch/Art            # trough, pump, hay stack, practice jump
python3 Tools/blender/build_env.py -- Assets/Ranch/Art          # buildings, fences, trees, shrubs, ground cover meshes
python3 Tools/blender/preview.py -- Assets/Ranch/Art Assets/Ranch/Data /tmp/preview.png   # optional local Cycles preview
```

`prep_sky.py` made `Sky/sky_farm_2k.hdr` from the Poly Haven HDRI and only needs re-running if the sky changes.
`prep_reflection.py` then makes `Sky/sky_farm_reflect.hdr`, the same sky without its bright sun, which surfaces mirror.

The preview is a composition and color check, not a Unity screenshot. Label it that way wherever it is shown.

### Trees and ground cover

Trees are a bark tube trunk with limbs, a dark low-poly core, and a few thousand alpha-tested leaf cards whose normals follow the crown, so the canopy lights as one full volume (about 6,600 triangles for the big foreground tree, about 700 for a far tree). Lawn, long grass and wildflowers are crossed alpha-tested cards drawn by the terrain as instanced details. Their normals point up so they take the same light as the turf under them.

### Horse

No horse model is committed. A replacement must be free and licensed for redistribution in a public repository. To add one, export it as `Assets/Ranch/Art/Models/<Name>Horse.fbx` with clips whose names end in `Idle` and `Walk`, add its materials to `materials.json`, and add `"horse": {"model": "<Name>Horse", "pos": [x, y], "rot": deg, "walkTo": [x, y]}` to the layout in `make_data.py`.

Layout coordinates are Blender space (meters, Z up). Unity maps them with `(x, y, z) → (-x, z, -y)`.

CI status: runs are tracked in the pull request for this branch. Each run also force-pushes its editor render to the `ci-screenshots` branch (`ranch-editor.png`).

CI note: Unity runs are grouped per branch, so a merge into `ongoing` no longer cancels a feature branch run in flight.

Wild herds: `RanchHerd` puts each herd on random open ground a short ride from the ranch at game start (never near buildings, fences, people or care stations; the world map can veto a spot with a static `World.WorldZones.WildOk(Vector3)`). The herd follows a lead mare, and bolts together if rushed. Walk up, Pet until the horse is calm, feed it hay from the barn, then Ride; a tamed horse ridden back to the ranch stays there in later games. Herd horses share the two models with tinted coats, and far herds stop animating.

Barn and stalls: the barn is a shell you can walk and ride into (`build_env.py` writes `Assets/Ranch/Data/barn.json` with the six stall spots). Each stall has bedding and a water bucket; the back bay holds bales, feed barrels and tack pegs. Dismount inside a free stall to give that horse the stall. Each stall gate hangs on its hinge post and swings into the stall when you or a horse come up to it (`RanchGate` with `anyHorse`). The app icon is `Assets/Ranch/Icon/app_icon.png`, a render of the paint horse on blue, set by `RanchBuild.SetAppIcon`.

Gaits: `Tools/blender/gait_synth.py` builds each horse's missing gaits from its own clips (per-leg timing, planted hooves, body solved onto them) and measures the ground speed every clip covers; the data files `Assets/Ranch/Data/horse_*.json` carry clip speeds, gait speeds and jump timings, and the scene builder plays each gait at exactly its ground pace. Build `PaintHorse.fbx` before `AkhalTekeHorse.fbx` (the Akhal-Teke borrows the saddle). Both horses' jump clips are built from their gallop (`make_jump`). Jumps: a ridden horse at a trot or faster takes off by itself at the right distance from a `RanchJump`.

Water: `RanchWater` asks the world map how deep the sea is (`World.WorldSea.DepthAt`, by reflection; 0 without the world). Walkers and horses slow down when wading and, past swimming depth, float at the surface and swim instead of following the sea bed.

Trees: `build_env.py` grows each tree from a trunk, limbs at different heights and compass directions, and flattened leaf masses at the limb ends, so crowns are uneven and open underneath. Each leaf card is shaded by the mass it belongs to.

Coins, XP and tasks: `RanchWallet` keeps coins, XP (levels to 50) and bought items through `RanchStore`, so they save per profile. `RanchShop` (added to the player at start) draws the coins line and the Tasks button, and opens a shop list on foot near any `ShopDoor <name>` marker the world map places. `RanchTasks` picks three tasks a day by calendar date; game code reports events with `RanchPlayer.Did("jump")` and the like.

Daily favors: `RanchQuests` (also added to the player) finds every named person by the people system's `PersonInfo` marker and offers one favor a day each through a Talk button; `RanchPlayer.Did(...)` feeds the same events to tasks and favors.

Leading and shows: `RanchHorse.Lead(Transform)` puts a horse on a lead behind the player (null lets it go and turns it out there). `RanchShow` (added to the player) runs the 90 second jumping round beside the jump ring's host, found with `RanchQuests.PersonWithRole("jumping host")`. `RanchRace` runs the timed race lap and barrel round on the world's markers (`RaceStart`, `RaceCenter`, `BarrelStart`, `Barrel 1` to `Barrel 3`). Horse talents (speed, jumping) live in `HorseNeeds`.
