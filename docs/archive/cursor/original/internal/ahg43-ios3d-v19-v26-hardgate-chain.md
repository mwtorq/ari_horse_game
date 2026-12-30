# AHG-43 / B9 — v19–v26 hard-gate chain (no push)

Continuous local lushPreview iterations after the user’s no-idle restatement. **None passed HT self-review.** No push / IPA / PR update.

## Shipped baseline

- Remote HEAD still **v14 / build 190** (`ab419ba`). the user rejected v14 realism.

## Passes (all discarded → `media/discarded/`)

| Pass | Focus | Hard-gate result |
| --- | --- | --- |
| v19 | Seat Game-parity, grass atlas, shadows | FAIL — clip, cuboid barn, bubbly trees, Minecraft blades |
| v20 | Layered canopy, foundation, darker eyes, ride abduction | FAIL — still prototype |
| v21 | Extreme astride + scale 0.9, lean-to barn, tiny leaf sprays | FAIL — scale pulled thighs into barrel; sparse trees |
| v22 | **Seat Y 1.6→1.88** (`seat_anchor.json` parity), thighs ±0.34 | FAIL — env still prototype |
| v23 | Hip lift +0.16, denser carpet; foliage_opacity as alpha | FAIL — **opacity wiped canopies** (bare trunks) |
| v24 | Restore leaf alpha; slim hips | FAIL |
| v25 | Hide hip-fill capsule; character cam reframed; thighs ±0.55 | FAIL — env |
| v26 | Feathered dirt stamps (kill hard rect paths) | FAIL — cuboid barn, bubbly trees, tiled turf |

## Confirmed code wins (keep)

- `HorseModel.seat.position.y = 1.88` (was 1.6; match `seat_anchor.json`)
- Wider ride abduction in `avatar.ts`
- Darker almond eyes + partial lids
- Feathered dirt trails (v26)
- Lean-to + hayloft + cupola on barn shell
- No push while hard gate fails

## Still blocking HT pass

1. Barn silhouette still reads **cuboid/prototype** vs HT storyboard.
2. Trees still read **cardboard/bubbly** at paddock distance.
3. Turf still shows **tiling** on vast plane.
4. Horse/rider still not HT-grade fidelity (mane cards, fashion-Barbie rider).

## Next

v27+: umbrella-layer photo canopies (not tip-blob sprays); moderate astride (v26 flared too wide); keep withholding ship.

## Continued (v27–v29)

| Pass | Focus | Result |
| --- | --- | --- |
| v27 | Umbrella canopies; moderate astride | FAIL — huge foreground leaf cards |
| v28 | Smaller/farther trees; seat −float | FAIL — cuboid barn, tiled turf, cardboard trees |
| v29 | Flat almond eyes (no globe sphere); dual lean-to + porch | FAIL — still prototype vs HT |

**v30 started:** exact `-hipY` seat; dual rotated hero turf layers to break tile grid.

Still **no push**. B9 In progress.

## Continued (v30–v31)

| Pass | Focus | Result |
| --- | --- | --- |
| v30 | Exact −hipY; dual rotated hero turf | FAIL |
| v31 | Softer blaze | FAIL — eye still reads white under key; trees/barn/turf prototype |

**v32 started:** MeshBasicMaterial near-black iris/pupil (Standard was washing white under bright key); lids more closed.

## Eyes root cause (v32–v34)

- Unnamed eye meshes were hit by lushPreview coat satin pass → washed toward white.
- Fix: name `eye`/`iris`/`pupil`/`eyelid`; skip `MeshBasicMaterial` + eye names in coat pass.
- Duplicate blaze spheres + near-white `sockMat` face star read as doll sclera; toned to `#d2c4a8`, named `blaze`.
- Measure confirms no `#f6f2ea` on head after v34.

## Continued

| Pass | Result |
| --- | --- |
| v32–v33 | FAIL env; eye wash diagnosed |
| v34 | Eye/blaze improved; **still FAIL** cuboid barn / cardboard trees / flat turf |
| v35 started | Hide more hip capsules; denser HT fog |

Still **no push**. B9 In progress.

## World map + B106–B112 (v36+)

Canon: `docs/world-map-guide.md` + sketch (no on-map labels).

| ID | Title | lushPreview proxy |
| --- | --- | --- |
| B106 | Hub town + spokes + regions + beaches except SE city | v36+ hub plaza/shops, neighbor farms, region pads, beaches |
| B107 | Bigger smoother racetrack | v36 RingGeometry 16–21, 96 seg, elongated |
| B108 | Scuba @ Mark’s | shop lot reserved in hub (systems later) |
| B109–B110 | Mer-horses / treat shop | underwater NE pad; systems later |
| B111 | Secret cave → underwater | v37 cave near N forest |
| B112 | Underwater NPCs | region pad only so far |

v36–v37 still **FAIL HT hard gate** (cuboid shops/barn, cardboard trees, flat turf). Discarded. **v38 started.** No push.

## Split + opening stack (2026-11-27 evening)

- This worker owns **B9 HT realism / #36 only** (not B106–B112 world-map/mer).
- Opening/B10 may stack onto same branch tip for SideStore Models+prologue — preserve those commits; prefer stack PR.
- Remote tip still `ab419ba` (v14) as of last fetch; local WIP uncommitted.
- v38–v40 discarded (still prototype vs HT). **v41** in flight: clear farm cam, dirt barn deck, near-farm trees.

## Continued (v41–v46) — opening-stack heads-up

Ack: opening/B10 stacks onto #36 tip for SideStore Models+prologue. Prefer stack PR; rebase carefully, never drop their commits. Remote tip still `ab419ba` (no opening commits yet).

| Pass | Focus | Result |
| --- | --- | --- |
| v41 | Clear farm cam + dirt deck | FAIL — cuboid, pond turf, prototype rider |
| v42 | Solid dirt deck + gate fill | FAIL — floor still washed (PointLights 22–70) |
| v43 | Slash barn lights ~8×; dark aisle; doorway cams | FAIL — cuboid stalls; floor brown in pixels but still prototype |
| v44 | Cone/wedge crowns; head scale 1.06; cupola | FAIL — boot error then still prototype |
| v45 | Seat drop; indoor hemi dim; barn-flank trees | FAIL — trees in frame; env still prototype |
| v46 | MeshBasic dirt; cylinder stall posts; wider astride | FAIL — dirt jpg ~152 avg washes beige; cuboid rails |

**v47 started:** solid dark packed earth (no bright map); muted straw; dryer meadow; less aisle fog. **No push** until HT pass.

## Continued (v47–v49)

| Pass | Focus | Result |
| --- | --- | --- |
| v47 | Solid dark earth; muted straw | FAIL — still prototype |
| v48 | Noisy packed-earth canvas; round gate rails | FAIL — env still prototype (floor grit in pixels) |
| v49 | meadow_clump.glb volume | **FAIL hard ban** — Quaternius blades read Minecraft grass; discarded |

**v50:** remove clumps; soft carpet only. Opening tip still `ab419ba`. **No push.**

## Continued (v50–v51) + opening stack branch

Opening stack already on `cursor/ios-opening-on-3d-7e28` (ab419ba + prologue + B95 phone). Before HT push: rebase onto that tip.

| Pass | Result |
| --- | --- |
| v50 | Removed Minecraft clumps; soft carpet | FAIL prototype |
| v51 | Denser crowns; darker iris/lids | FAIL — cardboard trees, cuboid barn, flat turf |

**v52 started.** No push.

## Continued (v52–v54)

| Pass | Focus | Result |
| --- | --- | --- |
| v52 | Turf grit overlay; thicker trunks; pasture reframe | FAIL |
| v53 | Denser barn-flank grove; weathered siding | FAIL — still prototype vs HT |
| v54 | Soft dark straw; darker packed earth | FAIL — cardboard trees, cuboid barn mass, flat turf |

Opening stack: `cursor/ios-opening-on-3d-7e28` on tip. **v55 started.** No push.

## Continued (v55–v57)

| Pass | Result |
| --- | --- |
| v55–v56 | FAIL prototype env |
| v57 | Soft avatar sclera | FAIL — horse eye still white oval at character cam; cardboard trees |

**v58:** dark horse eyeSocket disc. Opening tip untouched. No push.

## Continued (v58–v59)

| Pass | Result |
| --- | --- |
| v58 | Dark eyeSocket | FAIL env (pixel eyes already dark) |
| v59 | Hedge canopies; softer key | FAIL — cardboard trees, prototype barn/turf |

**v60:** stronger shadows + contact AO. No push. Opening stack branch unchanged.

## Continued (v60–v62)

| Pass | Result |
| --- | --- |
| v60–v61 | Shadows/AO; denser paths | FAIL — still prototype vs HT |
| v62 | Soft sky clouds | FAIL — ride cam ate canopy; pasture still prototype |

**v63:** clear ride cam. Opening stack branch stays. No push.

## the user 2026-11-27 evening — world-map-render quality bar

the user: world-map-render is “great”; playable must match across ranch/barn/town/regions (corrected compass). Hard ship gate ON.

| Pass | Focus | Result |
| --- | --- | --- |
| v65 | hideFar ride; card clouds | FAIL prototype |
| v66 | Red barn + compass fix (desert SW, tundra SE, city NE, water NW) | FAIL — barn red crushed charcoal under photo map |
| v67 | Bright HT red barn multiply | in review |

Compass fix landed in lushPreview region pads + busyCity + cave. No push until HT+render bar passes.

## Continued (v67–v71) vs world-map-render

| Pass | Result |
| --- | --- |
| v67–v68 | Bright/solid red barn | FAIL — plastic / fire-engine or still prototype turf/trees |
| v69 | Classic red + white battens | FAIL — white gable wash; Roblox read |
| v70–v71 | Red×grain / painted red planks | FAIL — still prototype vs world-map-render bar |

**v72:** remove rect cloud artifacts; dryer turf. Compass+red barn direction kept. No push.

## Continued (v72–v73)

| Pass | Result |
| --- | --- |
| v72 | No rect clouds; dryer turf | FAIL prototype |
| v73 | Denser opaque canopies; iOS barn red sync | in review |

World-map-render bar still not met (turf/trees/lighting). Compass + red barn direction kept. No push.


## Continued (v74–v85) — the user world-map-render bar + one NW cave

the user (2026-11-28): latest world-map-render “Looks better” — keep as layout/realism target. Then: **only one cave (nearest ocean/NW)**; map needs **more expanse**.

| Pass | Focus | Result |
| --- | --- | --- |
| v74–v81 | Circular paddocks, pines, needle atlases/billboards, aisle grit | FAIL HT realism (discarded) |
| v82 | Ground 280→460; regions/beaches/city pushed out; **one** `secretCave` at NW (−72,−88); mine→timber `mineNE` (not 2nd cave) | Layout OK; realism FAIL; world cam clipped sky |
| v83 | Sky r=700; thin near-farm grove; world cam | FAIL — cam.far 250 clipped sky → black void |
| v84 | cam.far 1200; sky restored | FAIL HT realism (still prototype vs render) |
| v85 | Larger readable NW cave mouth + turquoise underwater pad | in progress |

**Layout locked locally (not shipped):** single NW/ocean cave; expanded map; timber mine (not a second cave).  
**Correction:** latest `world-map-render.png` (2026-11-28 ~02:57 UTC) already has **one NW ocean cave + timber mine** — do not re-flag as two caves.  
Hard ship gate ON — **no push**. Opening stack tip preserved remotely.


## Continued (v86–v88)

Coordinator correction: latest world-map-render already has **one NW ocean cave + timber mine**. Prior two-cave flag retracted.

| Pass | Focus | Result |
| --- | --- | --- |
| v86 | Mine moved north of hub; open pasture cam | FAIL HT |
| v87 | White paddock rails (render match); denser pine crosses | FAIL HT (layout closer) |
| v88 | Dark packed aisle MeshBasic; avatar head 1.0 | FAIL HT (aisle browner in pixels; still prototype) |
| v89 | Lusher turf tint + pine green | FAIL HT |
| v90 | Matte coat/hair; denser carpet; avatar roughness | FAIL HT — trees/hero/turf still prototype vs render |

| v91 | Dryer photo turf | FAIL HT — still prototype pines/hero vs render |

No push. Chaining continues. Layout (one NW cave + timber mine N + white paddocks + 460 expanse) kept locally.


## the user layout 2026-11-28 evening — cave/mine/arenas

the user: cave at current mine spot; mine near city; jump+dressage closer; barrel+track closer.

| Pass | Layout | Result |
| --- | --- | --- |
| v92 | Cave → (8,-72) north ridge; mine → (98,-88) near city; jump/dressage (14,16)/(26,18); barrel/track (-14,28)/(-10,38) | layout OK in world proof; HT FAIL |

Guide updated. World proof: `media/ios3d-v92-world.png`. HT realism still open (hard gate). No push.

| v93 | Arena white rails + softer biome pads | FAIL HT (discarded) — chaining continues |


## v95–v100 chain (2026-11-27 night CT) — the user no-idle confirm

the user: never wait on orchestrator; chain HT realism until hard gate passes.

| Pass | Change | Self-review vs HT + world-map-render | Ship |
|------|--------|--------------------------------------|------|
| v95 | Denser 4-cross pine BBs | FAIL — cardboard pines, cuboid barn, doll hero, flat turf | discarded → `media/discarded/ios3d-v95-*` |
| v96 | Stacked cone+disk pines + lush underlay + mane 168 | FAIL — triangle/cardboard pines, prototype hero | discarded |
| v97 | Soft-alpha pine clusters + meadow_clump | FAIL — bubbly segmented pines, pond-green, doll hero | discarded |
| v98 | Darker soft pines denser layers + dry olive tint + mane 200 | FAIL — still pancake/bubbly pines, prototype | discarded |
| v99 | 3D soft disk cloud + more hills + desat turf | FAIL — bubbly cloud pines, flat turf, doll hero | discarded |
| v100 | Opaque soft-fir cards + darker face marking + lower key | FAIL — capsule/bubbly firs, cuboid barn, chibi rider | discarded |

**Hard ship gate:** still ON. No push / no PR proof / no IPA refresh from this worker.

**Layout:** v92 lock retained (`ios3d-v92-world.png` layout proof). Cave north ridge, mine near city, closer arenas.

**Next (v101, in progress same turn):** need non-billboard canopy that reads as world-map-render needle volume — evaluate denser Poly Haven twig-only volumes + horse/avatar fidelity leap; keep chaining without waiting.

**Opening stack:** preserve `cursor/ios-opening-on-3d-7e28` tip; rebase before any future push.


## v101–v103 — the user VAST/#39 expanse + HT gate (2026-11-27 night CT)

the user: playable world must be VAST/enormous; match #39 expanse in lushPreview/iOS proofs; keep HT hard gate; no idle.

| Pass | Change | Result |
|------|--------|--------|
| v101 | Pure twig pines | FAIL — spindly trees + cramped pre-#39 layout | discarded |
| v102 | Port `#39` `WORLD_HALF=800` coords (city 620,-560; desert/tundra/underwater corners; 5 farms; forests; mine/cave; 1600 ground) | World cam fog-wiped to empty plane (bug: `Fog(…,160,520)` overwrite). HT FAIL. discarded except lessons |
| v103 | Fixed world fog overwrite; barn scene-root visible; expansive fog 420–2100 | **Expanse PASS for layout** — hub-spoke, huge track, far NE city, biome pads. HT FAIL (bubbly firs, doll hero, flat turf). Keep `media/ios3d-v103-world.png` + `ios3d-v103-expanse-world.png` as expanse proof; other views discarded |

**Hard ship gate:** still ON (HT realism). No push.

**Next v104:** HT pine/hero/turf leap **without shrinking** #39 expanse coords.

## Ship bar update (the user 2026-11-27 23:03 CT)

**Hard ship gate = HT realism AND overall look/graphic styling of** `media/concept-art/world-map-render.png` **for the WHOLE game** (not overview-only). Path: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/world-map-render.png`.

Also applied the user layout prefs into lushPreview v106 sync with latest #39 (`WORLD_HALF=3600`):
- Mer-city more hidden (tiny lagoon hint; **no surface trail**; cave access only)
- Venues: **one** jump (with rails), **one** dressage (empty), **one** barrel (3 barrels), **one** racetrack — removed white `farmArena` show oval → wood `roundPen` practice only
- Landmark coords synced to current #39 layout.ts (city 2800/-2550, cave 40/-2200, etc.)

No IPA/push until this combined gate honestly passes. Continuing #36.

### v106 / v107 tip sync
- v106: #39 WORLD_HALF=3600 coords + venues one-each + map-style ship bar declared. Partial capture (pasture/barn/world). **FAIL** map-art/HT (flat void world, capsule trees). World kept as expanse WIP.
- v107: synced tip `85940cf` — mer-city at (-2450,-2900) with **cliff rim** group; tiny lagoon pad; cave-primary; venues unchanged (jump 780/-40, dressage 820/-40, barrel -180/560, track -180/700).


### v108 — full checklist visibility (the user 23:07)
the user: every original prototype map element must stay on every revision; never omit desert or other biomes.
- World cam reframed `(200, 2800, 900)` lookAt origin so **desert SW** is in frame (was behind prior cam)
- Fog 1200–8500; desert dunes + tundra snow mounds; named neighbor farms; checklist force-visible on world/ride
- Code audit: all 14 guide rows present in lushPreview (#39 tip coords)


### v109 — mainland not island (the user 23:13)
the user: world is mainland (drive from NYC), not an island. Sync when #39 lands; keep HT + map-art ship bar.
- Removed N/E encircling beach wrap from lushPreview (island read)
- Kept S ocean edge + Silver Beach spur + limited W/SW Sunset Coast
- Added north mainland mountains + land continuation pad
- Full checklist + #39 tip mer-city cliffs retained

- v109 capture: mainland coast code landed (S/SW only + N mountains). **Ship bar FAIL** — world still reads sparse pads in void vs world-map-render continuous mainland; HT FAIL (capsule trees/prototype). Kept `ios3d-v109-mainland-world.png`. No push.


### v111 — irregular desert + smaller grass track (the user 23:20)
- Desert: removed circular/square pad; irregular ShapeGeometry footprint + elongated dune ridges + oasis pocket
- Racetrack: grass infield; scale cut vs town (town r64 remains larger hub read); still one track west with barrel
- HT + world-map-render ship bar still ON; no IPA


### v112 — mainland reaffirm (the user 23:22)
the user: overview went island again — keep lushPreview mainland; sync #39 when fixed.
- Fixed parse (stray `}` after racetrack replace from v111)
- Kept mainland coasts (S + Silver Beach + limited W/SW; N mountains; no N/E ring)
- Irregular desert + smaller grass track retained


### v113 — continuous mainland overview (the user 23:22 island regression)
- #39 tip still has perimeter `beachEdgeK` (island ring) — **do not sync** until #39 mainland-fixed
- lushPreview keeps mainland coasts; added S + limited SW ocean plates so land edge reads
- Brighter/larger meadowGround + tiled mainlandFill; world fog near pushed to 4500 so land ≠ void
- World cam angled south; denser mid-expanse trees


### v114 — unlit mainland overview (the user 23:22)
v113 camera/fog made overview near-black FAIL.
- meadowGround → MeshBasic bright grass (Lambert photo washed to void at altitude)
- world fog = null; sky Color fallback; cam far 20k; frame S ocean
- #39 beachEdgeK still island — no sync


### v115 — HT photo pines + pasture cam (the user: v114 terrible)
- Never share FAIL shots
- Billboard/soft ClampToEdge; cone+sphere canopy + photo BBs
- No overlapping mainlandFill; closer cams; denser turf
- Hard gate HT + world-map-render; no IPA until pass


### v116 — seat + no broccoli + no world shadow-square
User: not the user — do not address as the user. HT gate continues; never share FAIL.
v115 FAIL: cone broccoli trees, floating rider, world shadow frustum square.
- plantTree: photo BBs + needle shelves only (no Cone/Sphere canopy)
- seat drop hipY-0.22; world disables key.castShadow; pasture frames horse


### CI asset health (2026-11-27 23:51 CT)
See `internal/ios36-asset-health.md`: Models/ OK (53 paths, folder ref), **no .scnassets by design**. Fat SideStore ~64MB. HT FAIL = runtime look (materials/lighting/turf), not missing Models. No IPA until HT gate.


### v117 — OBJ trees + clean pasture/world frame
- CI: Models OK / no scnassets by design — HT = runtime look
- Load `/models/tree.obj` + `meadow_clump.obj` with foliage/bark maps
- SE camera corridor cleared; world hides photo overlay z-fight; no IPA / no FAIL share


### Asset health update (2026-11-27 ~23:58 CT)
#36 tip `ab419ba`: CI no Metal shader warnings; Models CpResource OK. HT gate continues — no IPA; never share FAIL shots.


### RanchSCNWorld runtime mesh swap (2026-11-28 ~00:01 CT)
Inventory `ios36-models-inventory.md`: Models OK; barn_kit/tree intentional low-poly; HT egg trees/flat turf from **RanchSCNWorld runtime SCNPlane/SCNSphere**, not missing Models.
- `addTree` → `BundledModel3D.node("tree")` + photo `Materials3D.foliage` (turf map) + meadow_clump understory
- `addGrassTuft` → photo turf carpet + grassClump overlay; periodic `meadow_clump`
- `addShrub` → meadow_clump; TextureFactory grass prefers `grass_color.jpg`
- No IPA; never share FAIL shots; HT gate still open until honest in-game pass
