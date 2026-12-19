# A Horse Chapter — Unity 6 (Milestone 1)

This folder holds a Unity 6.3 LTS (`6000.3.29f1`) project that uses URP. It is separate from the Swift app in `HorseGame/`. Milestone 1 builds one ranch scene, modeled on `concept-art-gallery/nyc-opening/04a-farm-fifteen-years-ago.jpg`: the tacked Sleipner horse looping between idle and walk, instanced terrain grass, a farmhouse, a gambrel barn, white fences and trees. It has a fixed camera and a color-graded URP volume.

## How it builds

The scene is **generated at build time**, so no hand-made `.unity` or `.meta` files need to be merged:

1. The CI job in `.github/workflows/unity-ios.yml` runs `Ranch.EditorTools.RanchBuild.BuildIOS` on Ubuntu with game-ci.
2. `RanchSceneBuilder` builds the URP asset, materials, terrain, grass and placements into `Assets/Ranch/Generated/`. That folder is git-ignored.
3. The editor renders an editor screenshot, `build/screenshots/ranch-editor.png`.
4. Unity exports the iOS Xcode project.
5. A macOS job archives the Xcode project with signing disabled and zips `Payload/` into the unsigned SideStore IPA, bundle ID `com.timberwilde.ahorsechapter`.

The CI build needs three repository secrets: `UNITY_LICENSE` (the contents of a Unity Personal `.ulf` file), `UNITY_EMAIL` and `UNITY_PASSWORD`.

## Regenerating the art

The inputs come from Poly Haven (CC0) plus the shared-store Sleipner horse working file. See `THIRD_PARTY_NOTICES.md`.

### Horse model (supplied privately)

The Sleipner Free Library Licence does not allow the horse model or its textures in a public repository, so they are not committed. Before building, copy `Assets/Ranch/Art/Models/SleipnerHorse.fbx` and `Assets/Ranch/Art/Textures/sleipner_*` from the private backup in the Project store (`internal/licensed-assets-backup/unity/`) into the same paths under `unity/`. `.gitignore` keeps them out of commits. CI needs the same files supplied as a private artifact or secret before the Unity job can import the horse.

```bash
cd unity/Tools/blender
python3 make_data.py ../../Assets/Ranch/Data                    # layout, terrain, grass density
blender -b --python build_env.py -- <polyhaven_dir> ../../Assets/Ranch/Art
blender -b <horse _work.blend> --python build_horse.py -- ../../Assets/Ranch/Art
python3 prep_textures.py <polyhaven_dir> <horse_textures_dir> ../../Assets/Ranch/Art
blender -b --python preview.py -- ../../Assets/Ranch/Art ../../Assets/Ranch/Data /tmp/preview.png   # optional local Cycles preview
```

Layout coordinates are Blender space (meters, Z up). Unity maps them with `(x, y, z) → (-x, z, -y)`.

CI status: runs are tracked in PR #50 (retry after the UNITY_PASSWORD secret fix).
