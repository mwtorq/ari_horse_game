# Sound

The game's sound system: hoof beats and footsteps that match the ground, the horse's own sounds, action
sounds, and background sound for each region. It lives in its own folder and attaches itself to the game when
a scene loads, so the ranch and world code don't have to call it (they can, through `GameSounds.Play`).

Code is ready before the sounds are: a missing sound is silent, and in development builds it is logged once
as `[Sound] no clips yet for ...`. Adding a sound is just dropping a file into the right folder.

## How the pieces fit

| Script | What it does |
|---|---|
| `SoundBootstrap` | Starts at scene load. Every 2 s finds `RanchHorse`, `RanchPlayer`, `RanchGate`, `RanchStation` (by type name) and adds the sound components. Adds a Ranch ambient zone and a Barn indoor zone with a wooden-room echo if nobody placed zones. |
| `SurfaceProbe` / `SurfaceRules` / `SurfaceTag` | What is under a hoof or foot: a `SurfaceTag` on the collider (also on water or mud triggers), else the strongest terrain layer at that spot, else the material of the mesh face hit, else the object name, else the zone's ground (sand on a beach), else dirt. Names are matched by keyword (`Layer_path` → Dirt, `planks_weathered` → Wood, `hay` → Straw, `corrugated_iron` → Metal). |
| `HoofSounds` | One beat per hoof landing, timed from the animation (the lowest bone in each corner of the skeleton coming down onto the ground). Falls back to a timer with the real gait rhythms: walk four even beats, trot two diagonal beats, canter three beats then suspension, gallop four beats then suspension. Jump landings play a heavy double beat. |
| `HorseBlowing` | Blowing after work (B1003): one breath per stride at canter and gallop; below that, hard breaths in time with `RanchHorseFace`'s belly and nostrils (its `BreathState`), fading over about 35 s as the horse cools; a blow when pulling up; fluttering blows while cooling and now and then at a walk. Only the ridden horse and horses within 15 m, from two sources at the nostrils. |
| `HorseVoice` | Breathing loops that build with work (about a minute) and settle at rest (two to three minutes); snorts; a nicker when someone walks up or brings hay; a rare whinny; chewing, grazing and drinking from the horse's needs; bit jingle and saddle creak in step with the stride while ridden; mount and dismount. |
| `FootstepSounds` | The player's steps every stride length travelled (walk or run), quiet while riding. |
| `GateSounds`, `CareSounds`, `GameSounds` | Gate creak and latch from the gate's swing; pump strokes and pouring when the trough fills; hay rustle on pick-up and hand-over. `GameSounds.Play(key, position)` for anything else. |
| `AmbientZone` / `AmbientDirector` | Regions with their own background: a day or night bed loop, a detail loop and occasional spot sounds placed around the listener. Higher-priority zones take over (the barn inside the ranch). Gusting wind that grows with height, rain bed (`AmbientDirector.Rain`), indoor muffling, and a low-pass filter underwater. `AmbientDirector.Hour` is the hook for a day/night clock. |
| `SoundOut` / `SoundBank` / `LoopVoice` | Pooled 3D one-shots with natural pitch and volume variation, volume groups (`Bus`), clip lookup with no-repeat random variations, and fading loops. |

### For the world builder

```csharp
// One per region; higher priority wins where they overlap.
GameSound.AmbientZone.Create("Forest", center, radius: 300f, blend: 80f, priority: 1);
GameSound.AmbientZone.Create("Beach", shoreCenter, 200f, 60f, 2);
GameSound.AmbientZone.Create("Underwater", cityCenter, 400f, 10f, 5);   // also muffles everything
```

Name terrain layers (or their textures) with a surface word (`sand`, `snow`, `gravel`, `mud`, `cobble`, `path`,
`grass`, `dry`) and hooves pick them up. Put a `SurfaceTag` on bridges, stall floors, puddles and streams
(trigger colliders work for water). Call `SurfaceProbe.ClearCache()` after streaming in a tile that reuses names.

Biome names in use: `Ranch`, `Forest`, `Beach`, `Town`, `Desert`, `Tundra`, `City`, `Underwater`, `Cave`,
`Racetrack`, `Barn`. Any new name works; it only needs a folder of sounds.

## Where sounds go

Everything is under `Resources/Sound/`. A key `Folder/Sub/name` means every clip in `Resources/Sound/Folder/Sub/`
whose file name starts with `name` (so `walk_01.ogg`, `walk_02.ogg` are variations of `Hoof/Grass/walk`).
Use mono `.ogg` (or `.wav`) at 44.1 or 48 kHz, trimmed tight, peaks near -3 dBFS, 3 to 8 variations each.
Loops must loop cleanly.

| Key | Used for |
|---|---|
| `Hoof/{Surface}/walk`, `trot`, `canter`, `gallop`, `land`, `splash` | One hoof strike per file. Missing gaits fall back to `walk`; missing surfaces fall back (DryGrass → Grass → Dirt, Concrete → Stone, Straw → DryGrass, Ice → Snow, Mud → Water, Metal → Wood, Sand → Gravel, then Dirt). |
| `Foot/{Surface}/walk`, `run`, `land` | One boot step per file. |
| `Horse/Breath/calm`, `hard` (loops) | Breathing loops (none yet). |
| `Horse/Blowing/breath` (one hard breath), `snort` (a fluttering blow; `Horse/Voice/blow` is mixed in) | Blowing after work. |
| `Horse/Voice/snort`, `blow`, `nicker`, `whinny`, `effort` | Voice. |
| `Horse/Eat/chew`, `graze` (loops), `drink` (loop) | Eating and drinking. |
| `Tack/Bit/jingle`, `Tack/Saddle/creak`, `mount`, `dismount` | Tack. |
| `Action/Gate/open`, `close`, `latch`; `Action/Pump/stroke`; `Action/Water/pour`; `Action/Hay/pickup`, `drop`; `Action/Brush/stroke`; `Action/Bucket/set`; `Action/Feed/scoop`; `Action/Door/open`, `close` | Actions. |
| `Ambient/{Biome}/bed_day`, `bed_night`, `bed` (loops); `detail_day`, `detail_night`, `detail` (loops); `spot_day`, `spot_night`, `spot` (one-shots) | Background per region. |
| `Ambient/Wind/loop`, `Ambient/Rain/loop` | Weather. |
| `Ui/tap`, `Ui/confirm` | Menus. |

Surfaces: `Grass`, `DryGrass`, `Dirt`, `Mud`, `Gravel`, `Sand`, `Snow`, `Ice`, `Water`, `Wood`, `Straw`, `Stone`,
`Concrete`, `Metal`.

## Sample set (v2, Dec 19, 2026)

102 files cut from modern CC0 field recordings (see `unity/THIRD_PARTY_NOTICES.md`; cut times in
`sound-slices.json`). Hooves: grass (walk, gallop), dirt (walk, trot, canter), stone (walk, trot, gallop),
gravel, wood and water (layered hoof strike plus surface texture). Player steps on dirt, grass, gravel, wood
and water. Whinnies, snorts, blows, chewing. No continuous background beds (v5): every bed tried read as hiss, drone or white noise on device, so the ranch and forest are silent underneath with sparse single bird and crow calls (`spot_day`) placed 12 to 45 m away every 5 to 16 s. What plays follows the game clock (`GameClock` reads `RanchClock` by reflection and uses the same seasonal sunrise and sunset as the sky): dawn has busier birds and now and then a rooster (`rooster_dawn`); day has songbirds and crows (`spot_day`); songbirds stop 1.5 h before sunset; dusk and night have sparse crickets and owls (`spot_night`) and, rarely, a far coyote (`coyote_night`). Night never falls back to day clips. Any future bed or wind loop must pass the hiss, tonal-line and buzz checks in docs/sound-sources.md and be approved by ear first.

One-shots are mono 16-bit WAV (imported as PCM, no codec); loops are Vorbis q8 OGG; ambience keeps its stereo.
The first set (Craig Smith's vintage tape library) was dropped: it was band-limited to about 3 to 6 kHz with
audible hiss, which sounded grainy on device. Not yet covered: tack, drinking, gate and pump, breathing loops,
straw (falls back to grass), and the other regions.

## Licenses

Only CC0 or CC-BY sounds go in this public repo, and every file is listed with its source, author and license
in `unity/THIRD_PARTY_NOTICES.md`. Not allowed here: Pixabay, Mixkit, ElevenLabs, BBC Sound Effects
(non-commercial), Sonniss GDC bundles (no redistribution as files), Freesound sounds under CC-BY-NC or
Sampling+, and anything bought. See `docs/sound-sources.md` for the shortlist.
