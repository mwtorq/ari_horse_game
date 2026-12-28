**Latest tip `446ef6e7c` (batches 1279–3958 SoftShear→SoftBootRaceBarn)


# HT art match — batch 1

Branch: `cursor/ht-art-match-1982` (from `main`)
Owns: materials / lighting / look — **not** RanchSCNWorld densify (#42), biome map (#43), GameFlowViews (#44).

## Visual deltas

1. **Palette** — saturated HT emerald meadow greens + bright sky blues; cool shadow / sun-key tokens; grass/foliage multiply for lush dry turf (no pond-green).
2. **Materials3D** — softer satin, lambert grass with HT multiply, coat satin with cool wash, rock + cloud helpers.
3. **TextureFactory3D** — richer sky (768), HT soft cool contact AO, rock albedo, meadow wash, leather + fabric noise, painterly coat noise with cool underside.
4. **HorseTalesLook3D** (new) — post-build lighting retune, camera bloom/sat, env + character material polish, contact AO; applied from ImmersiveGameController after world build.
5. **BundledModel3D** — soft PBR satin (not flat Lambert washout / not plastic).
6. **GeometryKit3D** — chunky rock, foliage puff, graceful limb loft helpers for R&R proportions.

## Review images (kept older sheets)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v1-pasture.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v1-before-after.jpg`

## Avoided

RanchSCNWorld.swift, GameFlowViews.swift, Horse3DNode/Rider3DNode exclusive densify edits, web biome map configs.

## Batch 2 — tip `372df78c`

- Day/night HT lighting sync; fence/barn material polish; meadow flower + chunky rock accents near pasture
- Saddle-pad quilt, leather, bark, water-foam textures; HUD emerald wash
- Review: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v1-meadow-accents.jpg`

PR: https://github.com/mwtorq/ari_horse_game/pull/45

## Batch 3 — tip `207c9bb3`

- Tree bark + foliage multiply polish; bright HT water + soft foam cards near well pond
- Cool character rim lights (no black outlines); western/english tack blanket maps; ranch plaids; mane strand atlas
- Commits on PR: `21b11e48` → `372df78c` → `207c9bb3`

## Batch 4 — tip `d24df05d`

- New `HorseTalesCoatMaps3D` — dapple/blaze/sock storyboard coat overlays (B12) without editing densify Horse3DNode
- Dry-turf multiply (B15); trail path stamps house→barn; town planters; soft cloud billboards; distant hill haze
- Geometry helpers: hill mound, flower tuft, fence bay; stone pavers / soft cloud / dry turf textures
- Review: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v2-coat-trail.jpg`

## Batch 5 — tip `a83c1037`

- New `HorseTalesEnvAccents3D` — arena dust, wash mats, orchard fruit, beach foam, forest needles, garden beds, race AO, porch shade (sibling accents; not RanchSCNWorld densify)
- Prefer bundled `morgan_albedo` / `morgan_hair`; Theme ↔ RanchPalette sync; sand/rope/needle textures
- **Review still policy fix:** replaced HT-marketing-looking GenerateImage stills with (1) genuine prior SceneKit captures from this project and (2) honest boards composed only from `HorseGame/Models/` assets — labeled as such, no HT title branding

### Honest review paths (batch 5)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3-pasture-scenekit.png` (copy of project `ios3d-v11b-pasture.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3-ride-scenekit.png` (copy of project `ios3d-v11b-ride.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3-repo-materials.jpg` (Models/ material board)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3-morgan-turf.jpg` (morgan_albedo + turf)
- Overwrote promo-looking `ht-ios3d-look-v2-coat-trail.jpg` + v1 stills with the above honest sources

## Batch 6 — tip `1515110d`

- New `HorseTalesRiderLook3D` — plaid/quilt fabric, boots leather, hair strands, helmet accent, seat gap fill (no Rider3DNode densify rewrite)
- Env accents: well cobbles, plaza stone ring, Gary tack display, Mary treat barrels, meadow lantern glow, lawn stepping pads
- Honest stills (v3 approach): SceneKit v14 captures + Models/ rider-coat board

### Honest review paths (batch 6)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3b-pasture-scenekit.png` (from `ios3d-v14-pasture.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3b-ride-scenekit.png` (from `ios3d-v14-ride.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3b-rider-coat-board.jpg` (Models/ only)

## Batch 7 — tip `63a18a39`

- New `HorseTalesShopLook3D` — shop front polish + Rosa banners, Juan plaque, Mark scuba crate, Ray rack, Frank sacks, jump flower boxes, dressage letter bases
- Coat: muzzle shade + ear tips via `polishCoatFull`
- Honest stills: v14 barn SceneKit + Models/ shop-hub board

### Honest review paths (batch 7)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3c-barn-scenekit.png` (from `ios3d-v14-barn.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3c-shop-hub-board.jpg`

## Batch 8 — tip `3440e852`

- New `HorseTalesArenaLook3D` — dry arena surfaces, barrel pads, race flags, jump lines, dressage diamond, benches, water buckets, paddock posts, entry cones
- Texture: flag fabric + wood end-grain
- Honest stills: v14 ride SceneKit + Models/ arena-dirt board

### Honest review paths (batch 8)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3d-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3d-arena-dirt-board.jpg`

## Batch 9 — tip `880ffa6b` (+ follow-up `8642351e`)

- New `HorseTalesNatureLook3D` — orchard canopy puffs, forest ferns, beach driftwood, meadow wildflowers, distant hills, path-edge grass, pond reeds, trail rocks (sibling accents; not #43 biome configs)
- GeometryKit: `waterTrough`, `hitchRail`, `hayBale`; env accents place trough/hitch at pasture + hay stack at barn
- Honest stills (v3 approach): SceneKit pasture capture + Models/ nature board

### Honest review paths (batch 9)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3e-pasture-scenekit.png` (from `ios3d-v14-pasture.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3e-nature-board.jpg` (Models/ only)

## Batch 10 — tip `1d5dcc8d`

- New `HorseTalesAtmosphereLook3D` — horizon haze ribbons, distant ridge silhouettes, soft sun disc, meadow petal motes, arena dust motes, barn god-ray cards, porch warm glow, bird flock cards + fog-proxy polish
- TextureFactory: hazeRibbon, ridgeSilhouette, sunDisc, petalMote, dustMote, godRayShaft, warmGlowDisc, birdSilhouette
- Honest stills (v3 approach): SceneKit ride/pasture captures + Models/ atmosphere board

### Honest review paths (batch 10)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3f-ride-scenekit.png` (from `ios3d-v14-ride.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3f-pasture-scenekit.png` (from `ios3d-v14-pasture.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3f-atmosphere-board.jpg` (Models/ only)

## Batch 11 — tip `6d92f05c`

- New `HorseTalesFenceLook3D` — pasture paddock ring, barn yard gate, wash rack rails, lawn pickets, meadow split-rails, arena outer posts, garden stakes + fence material polish
- GeometryKit: `splitRailBay`, `fencePost`, `softRailBar`, `ranchGate`, `picketRun`
- TextureFactory: `fenceBoard`, `picketFace`, `gatePanel`
- Honest stills (v3 approach): SceneKit barn capture + Models/ fence board

### Honest review paths (batch 11)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3g-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3g-fence-board.jpg` (Models/ only)

## Batch 12 — tip `134782e8`

- New `HorseTalesWaterLook3D` — well foam ring, beach wet-sand edge, lily pads, stream ribbons, wash puddles, orchard irrigation dish, beach drift foam + water material polish (bright HT blue; ban pond-green)
- GeometryKit: `foamCard`, `lilyPad`
- TextureFactory: `foamRipple`, `wetSand`, `lilyPad`, `streamRibbon`
- Honest stills (v3 approach): SceneKit pasture/ride captures + Models/ water board

### Honest review paths (batch 12)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3h-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3h-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3h-water-board.jpg` (Models/ only)

## Batch 13 — tip `3e191b89`

- New `HorseTalesBuildingLook3D` — house porch posts/deck, window flower boxes, chimney smoke puffs, barn loft frame/door, barn corner trim, town shop awnings, roof ridge caps, weather vane + building material polish
- GeometryKit: `windowBox`, `doorFrame`, `awningCard`, `weatherVane`
- TextureFactory: `smokePuff`, `barnLoftDoor`, `awningStripe(base:)`
- Honest stills (v3 approach): SceneKit barn capture + Models/ building board

### Honest review paths (batch 13)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3i-barn-scenekit.png` (from `ios3d-v14-barn.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3i-building-board.jpg` (Models/ only)

## Batch 14 — tip `4a36d133`

- New `HorseTalesPropLook3D` — barn buckets, porch lanterns, pasture wheelbarrow, feed sacks, wash brush rack, saddle stand, lawn picnic bench, trail mile markers + prop material polish
- GeometryKit: `ranchBucket`, `ranchLantern`, `wheelbarrow`, `feedSack`, `brushRack`, `saddleStand`, `picnicBench`, `trailMarker`
- TextureFactory: `bucketSide`, `lanternGlass`, `sackCloth`, `signBoard`
- Honest stills (v3 approach): SceneKit barn capture + Models/ props board

### Honest review paths (batch 14)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3j-barn-scenekit.png` (from `ios3d-v14-barn.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3j-props-board.jpg` (Models/ only)

## Batch 15 — tip `24f8bd9d`

- New `HorseTalesTrailLook3D` — house→barn path ribbons, hoof-print stamps, wayfinding cairns, trail culvert, meadow spur path, beach boardwalk planks, forest needle path + path material polish
- GeometryKit: `waystoneCairn`, `trailCulvert`, `boardwalkPlank`
- TextureFactory: `hoofPrint`, `needlePath`
- Honest stills (v3 approach): SceneKit pasture capture + Models/ trail board

### Honest review paths (batch 15)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3k-pasture-scenekit.png` (from `ios3d-v14-pasture.png`)
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3k-trail-board.jpg` (Models/ only)

## Batch 16 — tip `d47bc6d8`

- New `HorseTalesGardenLook3D` — Frank plot beds, trellis arch, herb planters, scarecrow, orchard crates, lawn flower beds, compost bin
- GeometryKit: `raisedGardenBed`, `trellisArch`, `herbPlanter`, `scarecrow`, `fruitCrate`, `compostBin`
- TextureFactory: `gardenSoil`, `terracottaPot`, `crateWood`
- Honest stills: SceneKit pasture + Models/ garden board

### Honest review paths (batch 16)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3l-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3l-garden-board.jpg`

## Batch 17 — tip `a276c0ad`

- New `HorseTalesStableLook3D` — stall rails, name plates, feed tubs, tack peg rail, straw bedding, blanket rack, pitchfork
- GeometryKit: `stallNamePlate`, `feedTub`, `tackPegRail`, `blanketRack`, `pitchfork`
- TextureFactory: `strawBedding`, `stallPlate`
- Honest stills: SceneKit barn + Models/ stable board

### Honest review paths (batch 17)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3m-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3m-stable-board.jpg`

## Batch 18 — tip `4060c56f`

- New `HorseTalesBeachLook3D` — sand dunes, umbrella, shells, pier posts, tide pools, drift fence, towels
- GeometryKit: `beachUmbrella`, `seashell`, `tidePool`, `beachTowel`
- TextureFactory: `sandDune`, `seashell`, `umbrellaCanopy`, `towelStripe`
- Honest stills: SceneKit ride + Models/ beach board

### Honest review paths (batch 18)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3n-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3n-beach-board.jpg`

## Batch 19 — tip `2b83b411`

- New `HorseTalesForestLook3D` — understory, mossy logs, mushrooms, canopy shafts, owl perch, stump ring, fern carpet
- GeometryKit: `mossyLog`, `mushroomCluster`, `owlPerch`, `treeStump`
- TextureFactory: `fernFrond`, `mossBark`, `mushroomCap`
- Honest stills: SceneKit pasture + Models/ forest board

### Honest review paths (batch 19)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3o-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3o-forest-board.jpg`

## Batch 20 — tip `4cfaa02a`

- New `HorseTalesOrchardLook3D` — fruit canopies, ladder, baskets, blossoms, irrigation, fallen fruit, fence spur
- GeometryKit: `orchardFruit`, `pickingLadder`, `harvestBasket`
- TextureFactory: `blossomPetal`, `basketWeave`
- Honest stills: v3p pasture + orchard board

### Honest review paths (batch 20)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3p-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3p-orchard-board.jpg`

## Batch 21 — tip `3d3ba7f1`

- New `HorseTalesMeadowLook3D` — tall grass, clover, butterflies, stone seats, wildflowers, haycocks, fence gap
- GeometryKit: `haycock`
- TextureFactory: `tallGrass`, `cloverPatch`, `butterflyWing`
- Honest stills: v3q pasture + meadow board

### Honest review paths (batch 21)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3q-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3q-meadow-board.jpg`

## Batch 22 — tip `c51d96ff`

- New `HorseTalesTownLook3D` — plaza fountain, market stalls, lamps, benches, signs, cobbles, planters
- GeometryKit: `plazaFountain`, `marketStall`, `townLampPost`
- TextureFactory: `cobbleStone`
- Honest stills: v3r

## Batch 23 — tip `2839df57` (247 edits)

- New `HorseTalesWellLook3D` — curb, sweep, bucket, moss, path, herbs, lantern, seats
- GeometryKit: `wellSweep`; TextureFactory: `wellStone`
- Honest stills: v3s

## Batch 24 — tip `0cbb63b3`

- New `HorseTalesRaceLook3D` — start gate, banners, finish bunting, grandstand, dust, flowers, paddock numbers, winner circle
- GeometryKit: `raceBanner`; TextureFactory: `raceBunting`
- Honest stills: v3t ride + race board

### Honest review paths (batches 22–24)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3r-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3r-town-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3s-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3s-well-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3t-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3t-race-board.jpg`

## Batch 25 — tip `6bb8e574`

- New `HorseTalesDressageLook3D` — letters, centerline, mirrors, judges booth, corner flowers/cones, low rail, sand cards
- GeometryKit: `dressageLetter`, `arenaMirror`, `judgesBooth`, `entryCone`
- TextureFactory: `dressageLetterFace`, `centerlineStripe`, `arenaSand`
- Honest stills: v3u

## Batch 26 — tip `8a2f94e7`

- New `HorseTalesJumpLook3D` — oxers, standards, ground lines, flower boxes, timer booth, warmup rails, numbers, liverpool
- GeometryKit: `jumpStandard`, `jumpOxer`; TextureFactory: `jumpRail`
- Honest stills: v3v

### Honest review paths (batches 25–26)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3u-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3u-dressage-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3v-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3v-jump-board.jpg`

## Batch 27 — tip `c5eb07af`

- New `HorseTalesBarrelLook3D` — cloverleaf barrels, timers, alley, dirt pads, flowers, spectator rail, practice barrel, cones
- GeometryKit: `barrelProp`; TextureFactory: `barrelStripe`
- Honest stills: v3w

## Batch 28 — tip `7062ba4f`

- New `HorseTalesWashLook3D` — mats, hose reel, shampoo shelf, cross-ties, drain, towels, soap buckets
- GeometryKit: `hoseReel`, `shampooShelf`, `drainGrate`
- TextureFactory: `washMat`, `drainGrate`
- Honest stills: v3x

### Honest review paths (batches 27–28)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3w-ride-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3w-barrel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3x-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3x-wash-board.jpg`

## Batch 29 — tip `6997e899`

- New `HorseTalesTackRoomLook3D` — bridle rack, saddle pads, bit board, boot rack, girth hooks, tack trunk, mirror
- GeometryKit: `bridleLoop`, `saddlePadFold`, `bitBoard`, `bootRack`, `leatherStrap`, `tackTrunk`
- TextureFactory: `bitMetal`
- Honest stills: v3y

## Batch 30 — tip `3d67114d`

- New `HorseTalesNightLook3D` — path lanterns, barn flood, window glows, stars, campfire, moon, fireflies
- GeometryKit: `campfire`
- TextureFactory: `windowGlow`, `starField`, `moonDisc`, `firefly`, `flameGlow`
- Honest stills: v3z

### Honest review paths (batches 29–30)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3y-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3y-tack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3z-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3z-night-board.jpg`

## Batch 31 — tip `31228e2a`

- New `HorseTalesBreedingLook3D` — Juan plaques, pedigree board, paddock, foaling straw, exam table, record shelf, gate, bucket
- GeometryKit: `pedigreeBoard`, `examTable`, `recordShelf`
- TextureFactory: `pedigreeChart`
- Honest stills: v3aa

## Batch 32 — tip `a5f63ba1`

- New `HorseTalesFarrierLook3D` — anvil, hoof stand, shoe wall, rasp rack, forge glow, apron, scrap bin, nail caddy
- GeometryKit: `farrierAnvil`, `hoofStand`, `shoeWall`, `raspRack`, `forgePot`, `leatherApron`, `scrapBin`, `nailCaddy`
- TextureFactory: `shoeRackBoard`, `forgeCoal`
- Honest stills: v3ab

## Batch 33 — tip `f4cbbb90`

- New `HorseTalesPastureLook3D` — salt lick, shade shelter, mineral feeder, grazing markers, spare trough, manure rake, hitch posts, fly-sheet rail
- GeometryKit: `saltLick`, `shadeShelter`, `mineralFeeder`, `grazingMarker`, `manureRake`, `flySheetRail`
- TextureFactory: `saltBlock`
- Honest stills: v3ac

## Batch 34 — tip `8cb5c627`

- New `HorseTalesPorchLook3D` — rockers, welcome mat, planters, dinner bell, boot tray, swing, wind chime, milk can
- GeometryKit: `rockingChair`, `porchPlanter`, `dinnerBell`, `bootTray`, `porchSwing`, `windChime`, `milkCan`
- TextureFactory: `welcomeMat`
- Honest stills: v3ad

## Batch 35 — tip `a17d6ead`

- New `HorseTalesHayLoftLook3D` — hay stacks, loft ladder, rope pulley, loft door glow, grain chute, pitchfork rack, bale-lift rail, catwalk
- GeometryKit: `hayStack`, `loftLadder`, `ropePulley`, `loftDoorPanel`, `grainChute`, `pitchforkRack`, `baleLiftRail`
- Honest stills: v3ae

## Batch 36 — tip `f11f9687`

- New `HorseTalesLawnLook3D` — croquet, picnic, bird bath, hedges, stepping pads, clothesline, wheelbarrow, lanterns
- GeometryKit: `croquetWicket`, `malletStand`, `birdBath`, `hedgeSection`, `clothesline`
- TextureFactory: `picnicPlaid`
- Honest stills: v3af

## Batch 37 — tip `fc40fdd1`

- New `HorseTalesFeedRoomLook3D` — grain bins, scoop rack, feed scale, ration chalkboard, oat sacks, supplement shelf, feed cart, mouse guard
- GeometryKit: `grainBin`, `scoopRack`, `feedScale`, `rationChalkboard`, `supplementShelf`, `feedCart`, `mouseGuardStrip`
- TextureFactory: `rationChalk`
- Honest stills: v3ag

## Batch 38 — tip `39afb7c5`

- New `HorseTalesGroomingLook3D` — curry rack, mane combs, polish shelf, show towels, mounting block, hoof-pick caddy, mat, spray tray
- GeometryKit: `curryBrushRack`, `maneCombBoard`, `polishShelf`, `showTowelRail`, `mountingBlock`, `hoofPickCaddy`, `sprayBottleTray`
- TextureFactory: `groomingMat`
- Honest stills: v3ah

## Batch 39 — tip `ba750fd8`

- New `HorseTalesCrossCountryLook3D` — log piles, brush fences, water complex, start box, course flags, opt-out rails, timing booth, warmup
- GeometryKit: `xcLogPile`, `xcBrushFence`, `xcWaterComplex`, `xcStartBox`, `xcCourseFlag`
- Honest stills: v3ai

## Batch 40 — tip `8a0dc14c`

- New `HorseTalesBridgeLook3D` — footbridge deck, handrails, abutments, lanterns, reflection, approach planks, warning posts, moss
- GeometryKit: `footbridgeDeck`, `bridgeHandrails`, `bridgeAbutment`
- TextureFactory: `bridgeReflect`
- Honest stills: v3aj

## Batch 41 — tip `e9cc3e7d`

- New `HorseTalesGreenhouseLook3D` — glass bay, potting benches, seedling trays, misters, hose bib, shade cloth, tool pegs, water butt
- GeometryKit: `greenhouseBay`, `pottingBench`, `seedlingTray`, `misterPost`, `hoseBib`, `shadeCloth`, `gardenToolPegs`, `waterButt`
- TextureFactory: `greenhouseGlass`
- Honest stills: v3ak

## Batch 42 — tip `2623c4b3`

- New `HorseTalesPondLook3D` — lily pads, reeds, fishing dock, ripples, stepping stones, dragonfly posts, frog logs, bench
- GeometryKit: `lilyPadNode`, `reedClump`, `fishingDock`, `dragonflyPost`
- Honest stills: v3al

## Batch 43 — tip `478b19e0`

- New `HorseTalesMarketLook3D` — awnings, produce crates, scale, hanging signs, bushels, bunting, price boards, barrel planters
- GeometryKit: `marketAwning`, `hangingMarketSign`, `festivalBunting`, `barrelPlanter`
- Honest stills: v3am

## Batch 44 — tip `d8e4a3f7`

- New `HorseTalesCampLook3D` — tents, bedrolls, cookfire, lanterns, hitch, crates, wash basin, trail map
- GeometryKit: `canvasTent`, `bedroll`, `campWashBasin`, `trailMapBoard`
- TextureFactory: `trailMap`
- Honest stills: v3an

## Batch 45 — tip `dd390a8f`

- New `HorseTalesCarriageLook3D` — wagon, wheel rack, shaft stand, harness pegs, step, chest, lanterns, whip rack
- GeometryKit: `ranchWagon`, `wheelRack`, `shaftStand`, `harnessPegRail`, `whipRack`
- Honest stills: v3ao

## Batch 46 — tip `a63e85b6`

- New `HorseTalesKennelLook3D` — dog runs, houses, bowls, toy basket, shade, groom table, leash pegs
- GeometryKit: `dogRunPen`, `dogHouse`, `petBowl`, `toyBasket`, `leashPegRail`
- Honest stills: v3ap

## Batch 47 — tip `7f3b5ff9`

- New `HorseTalesSmithyLook3D` — bellows, quench tub, tongs, bar stock, chimney glow, bench, slag bucket, apron
- GeometryKit: `forgeBellows`, `quenchTub`, `tongsRack`, `barStockRack`, `smithyChimney`
- Honest stills: v3aq

## Batch 48 — tip `51111c6e`

- New `HorseTalesGazeboLook3D` — pavilion, benches, hanging baskets, string lights, path, planters, bird feeder, spinner
- GeometryKit: `gazeboPavilion`, `hangingBasket`, `birdFeeder`, `windSpinner`
- Honest stills: v3ar

## Batch 49 — tip `50045c98`

- New `HorseTalesSiloLook3D` — tower, ladder, chute, auger, catwalk, warning stripe, fill cap, foundation
- GeometryKit: `grainSiloTower`, `augerPipe`, `siloCatwalkRing`, `siloFillCap`, `siloFoundation`
- TextureFactory: `siloWarning`
- Honest stills: v3as

## Batch 50 — tip `ac8cf59a`

- New `HorseTalesWindmillLook3D` — tower, sails, gear house, millstone, sacks, vane, stairs, mill-pond rim
- GeometryKit: `windmillTower`, `windmillSails`, `millGearHouse`, `millstone`, `millTailVane`
- Honest stills: v3at

## Batch 51 — tip `a2f7bd72`

- New `HorseTalesChapelLook3D` — nave, steeple, pews, stained glass, bell, path, flower beds, notice board
- GeometryKit: `chapelNave`, `chapelSteeple`, `chapelPew`, `stainedGlassPane`
- TextureFactory: `stainedGlass`
- Honest stills: v3au

## Batch 52 — tip `78ed48f9`

- New `HorseTalesIceHouseLook3D` — bermed shell, ice blocks, tongs, sawdust bins, ramp, latch, drain, shade
- GeometryKit: `iceHouseShell`, `iceBlock`, `sawdustBin`, `iceLoadRamp`, `heavyDoorLatch`
- TextureFactory: `iceBlock`, `sawdust`
- Honest stills: v3av

## Batch 53 — tip `7357043d`

- New `HorseTalesCoachHouseLook3D` — bay doors, stalls, clock, drive apron, harness, lanterns, shafts, cobble
- GeometryKit: `coachBayDoors`, `coachClock`
- TextureFactory: `driveApron`, `clockFace`
- Honest stills: v3aw

## Batch 54 — tip `9f4931cf`

- New `HorseTalesBoathouseLook3D` — shed, skiff, oars, dock piles, life rings, rope coils, ramp, net drying
- GeometryKit: `boatShed`, `beachSkiff`, `oarRack`, `dockPile`, `lifeRing`, `ropeCoil`, `netDryingRack`
- Honest stills: v3ax

## Batch 55 — tip `d913725a`

- New `HorseTalesApiaryLook3D` — hives, smoker, veil, wildflowers, honey jars, shade, bee bath, sign
- GeometryKit: `beeHive`, `beeSmoker`, `veilPegPost`, `honeyJarShelf`, `beeBath`
- TextureFactory: `honeyJar`
- Honest stills: v3ay

## Batch 56 — tip `217c025a`

- New `HorseTalesVineyardLook3D` — vine rows, end posts, grapes, wine press, barrels, trellis, crush pad, sign
- GeometryKit: `vineRow`, `vineEndPost`, `grapeCluster`, `winePress`, `wineBarrel`
- Honest stills: v3az

## Batch 57 — tip `12fb815a`

- New `HorseTalesDairyLook3D` — milk cans, parlor rail, cream separator, cheese press, churn, trough, stool, sink
- GeometryKit: `creamSeparator`, `cheesePress`, `butterChurn`, `milkingStool`, `dairyWashSink`
- Honest stills: v3ba

## Batch 58 — tip `7813fc5e`

- New `HorseTalesSmokehouseLook3D` — shed, racks, woodpile, chimney, brine, haze, table, salt, ash pit, hooks
- GeometryKit: `smokeShed`, `smokeRack`, `ashPit`, `meatHookRail`
- Honest stills: v3bb

## Batch 59 — tip `e9b20f6b`

- New `HorseTalesLumberYardLook3D` — sawbuck, planks, stump, axe rack, log cart, sawdust, measuring stick, cradle
- GeometryKit: `sawbuck`, `plankStack`, `axeRack`, `logCart`, `measuringStick`, `timberCradle`
- Honest stills: v3bc

## Batch 60 — tip `fa549b60`

- New `HorseTalesPotteryLook3D` — kiln, wheel, clay bins, glaze jars, drying shelf, greenware, pug mill, tools
- GeometryKit: `potteryKiln`, `potterWheel`, `clayBin`, `glazeJarShelf`, `wareDryingShelf`, `greenwarePot`, `slipCup`, `wheelBatStack`, `clayToolRack`, `bisquePot`, `pugMill`
- Honest stills: v3bd

## Batch 61 — tip `d875c613`

- New `HorseTalesCorncribLook3D` — slatted crib, cob piles, husk bins, scoop, ladder, mesh, shelling bench, stalks
- GeometryKit: `slattedCorncrib`, `cornCobPile`, `huskBin`, `grainScoop`, `cribLadder`, `cribMeshPanel`, `shellingBench`, `bushelBasket`, `cornStalkBundle`, `cribRatGuard`, `cribVentCupola`, `cobHandCart`
- Honest stills: v3be

## Batch 62 — tip `48009fdf`

- New `HorseTalesRootCellarLook3D` — bermed door, shelves, potato bins, jars, carrot crates, onion braids, vents, steps
- GeometryKit: `rootCellarDoor`, `rootCellarShelves`, `potatoBin`, `preserveJarShelf`, `carrotCrate`, `onionBraid`, `cellarCoolingVent`, `cellarStoneSteps`, `appleBarrel`, `turnipSack`, `cellarLantern`, `cellarMossPatch`
- Honest stills: v3bf

## Batch 63 — tip `a9304d7c`

- New `HorseTalesBlacksmithExpandLook3D` — anvil stump, coal hopper, scrap, shoes, grind wheel, rivets, flux, hood, coil, keg
- GeometryKit: `anvilOnStump`, `coalHopper`, `ironScrapPile`, `horseshoeDisplayRack`, `treadleGrindWheel`, `rivetBin`, `fluxPot`, `hardieToolSet`, `forgeSmokeHood`, `waterCoolingCoil`, `nailKeg`
- Honest stills: v3bg

## Batch 64 — tip `5527469c`

- New `HorseTalesMillLook3D` + `HorseTalesCiderPressLook3D` — mill wheel/race/hopper/stones; cider press/bins/pomace/barrels
- Honest stills: v3bh–v3bi

## Batch 65 — tip `240f1e35`

- New `HorseTalesChickenCoopLook3D` + `HorseTalesSheepFoldLook3D` — coop/nests/run; fold/wool/shearing/shelter
- Honest stills: v3bj–v3bk

## Batch 66 — tip `911102de`

- New `HorseTalesGranaryLook3D` + `HorseTalesPumpHouseLook3D` — granary bin/auger/catwalk; pump jack/cistern/pipes
- Honest stills: v3bl–v3bm

## Batch 67 — tip `31a76100`

- New `HorseTalesToolShedLook3D` + `HorseTalesWagonShopLook3D` — tool rack/bench/barrow; wheel stand/axles/hub press
- Honest stills: v3bn–v3bo

## Batch 68 — tip `48872ad2`

- New `HorseTalesIceCreamStandLook3D` + `HorseTalesFlowerShopLook3D` — cream cart/scoops/awning; bloom buckets/wreath/wrap
- Honest stills: v3bp–v3bq

## Batch 69 — tip `514aba20`

- New `HorseTalesMailboxLook3D` + `HorseTalesSchoolHouseLook3D` — mailbox/flag/parcels; bell/desks/slate/globe
- Honest stills: v3br–v3bs

## Batch 70 — tip `7830e9e1`

- New `HorseTalesFirewoodLook3D` + `HorseTalesClotheslineLook3D` — cords/chop/maul; posts/sheets/basket
- Honest stills: v3bt–v3bu

## Batch 71 — tip `2a307fe2`

- New `HorseTalesPicnicLook3D` + `HorseTalesBirdBathLook3D` — blanket/basket/umbrella; basin/perch/nest
- Honest stills: v3bv–v3bw

## Batch 72 — tip `54b64f21`

- New `HorseTalesSundialLook3D` + `HorseTalesHerbGardenLook3D` — dial/gnomon/bench; herb beds/labels/drying
- Honest stills: v3bx–v3by

## Batch 73 — tip `dfcc4a48`

- New `HorseTalesScarecrowLook3D` + `HorseTalesCompostLook3D` — scarecrow figure/hat/coat; compost bin/pile/fork
- Honest stills: v3bz–v3ca

## Batch 74 — tip `c59985a4`

- New `HorseTalesBeehiveExpandLook3D` + `HorseTalesRainBarrelLook3D` — extra hives/smoker/extractor; rain barrels/spigot
- Honest stills: v3cb–v3cc

### Honest review paths (batches 31–74)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aa-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aa-breeding-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ab-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ab-farrier-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ac-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ac-pasture-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ad-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ad-porch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ae-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ae-hayloft-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3af-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3af-lawn-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ag-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ag-feedroom-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ah-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ah-grooming-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ai-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ai-xc-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aj-bridge-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ak-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ak-greenhouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3al-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3al-pond-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3am-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3am-market-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3an-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3an-camp-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ao-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ao-carriage-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ap-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ap-kennel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aq-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aq-smithy-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ar-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ar-gazebo-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3as-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3as-silo-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3at-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3at-windmill-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3au-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3au-chapel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3av-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3av-icehouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aw-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3aw-coachhouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ax-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ax-boathouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ay-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ay-apiary-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3az-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3az-vineyard-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ba-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ba-dairy-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bb-smokehouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bc-lumberyard-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bd-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bd-pottery-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3be-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3be-corncrib-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bf-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bf-rootcellar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bg-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bg-blacksmith-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bh-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bh-mill-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bi-cider-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bj-coop-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bk-sheep-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bl-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bl-granary-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bm-pumphouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bn-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bn-toolshed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bo-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bo-wagon-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bp-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bp-icecream-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bq-flower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3br-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3br-mailbox-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bs-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bs-school-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bt-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bt-firewood-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bu-clothesline-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bv-picnic-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bw-birdbath-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bx-sundial-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3by-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3by-herb-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3bz-scarecrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ca-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ca-compost-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cb-beehive-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cc-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cc-rainbarrel-board.jpg`

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cd-trellis-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ce-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ce-potting-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cf-stonewall-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cg-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cg-gatearch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ch-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ch-weathervane-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ci-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ci-watertower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cj-flagpole-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ck-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ck-wheelbarrow-board.jpg`

## Batch 75 — tip `87eb1f89`

- New `HorseTalesTrellisLook3D` + `HorseTalesPottingShedLook3D` — Frank’s trellis (frame, vines, roses, arch) + potting shed (shell, pots, flats, shelf); GeometryKit helpers; pbx A110–A111
- Honest stills: v3cd trellis / v3ce potting (SceneKit pasture + Models/ boards)

## Batch 76 — tip `35c7aac9`

- New `HorseTalesStoneWallLook3D` + `HorseTalesGateArchLook3D` — lawn dry-stone wall (caps, moss, stile) + house gate arch (posts, gate, latch, wreath); pbx A112–A113
- Honest stills: v3cf stonewall / v3cg gatearch

## Batch 77 — tip `ad3ae048`

- New `HorseTalesWeathervaneLook3D` + `HorseTalesWaterTowerLook3D` — barn weathervane (pole, arrow, horse ornament, cardinals) + well water tower (legs, tank, braces, ladder, valve); GeometryKit densify helpers; pbx A114–A115
- Honest stills: v3ch weathervane / v3ci watertower
- Note: caller tip `911102de` (batch66 Granary/Pump) and ToolShed/Wagon/IceCream/Flower were already on branch; continued from HEAD Trellis→Wheelbarrow

## Batch 78 — tip `3bdcd169` (HEAD)

- New `HorseTalesFlagPoleLook3D` + `HorseTalesWheelbarrowLook3D` — lawn flagpole (shaft, cloth, pennants, bench/path) + Frank’s wheelbarrow (basin, wheel, dirt, rake); pbx A116–A117
- Honest stills: v3cj flagpole / v3ck wheelbarrow
- PR #45 only; avoided RanchSCNWorld / biome / GameFlowViews
- Next densify stream: VegetablePatch / BerryPatch / PumpkinPatch / FarmStand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cl-vegetable-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cm-berry-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cn-pumpkin-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3co-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3co-farmstand-board.jpg`

## Batch 79 — tip `6964983f`

- New `HorseTalesVegetablePatchLook3D` + `HorseTalesBerryPatchLook3D` — garden raised beds + orchard berry patch; GeometryKit helpers; pbx A118–A119
- Honest stills: v3cl vegetable / v3cm berry

## Batch 80 — tip `fde6bd77` (HEAD)

- New `HorseTalesPumpkinPatchLook3D` + `HorseTalesFarmStandLook3D` — meadow pumpkin patch + town farm stand; pbx A120–A121
- Honest stills: v3cn pumpkin / v3co farmstand
- PR #45 only; avoided #42/#43/#44
- Next densify stream: MountingBlock / TackTrunk / FeedBin / SaltBlock

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cp-mounting-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cq-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cq-tacktrunk-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cr-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cr-feedbin-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cs-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cs-saltblock-board.jpg`

## Batch 81 — tip `8a342df2`

- New `HorseTalesMountingBlockLook3D` + `HorseTalesTackTrunkLook3D` — pasture mounting block + barn tack trunk; GeometryKit helpers; pbx A122–A123
- Honest stills: v3cp mounting / v3cq tacktrunk
- Stale timer tip `c59985a4` (batch74 Trellis) ignored; continued from HEAD `fde6bd77`

## Batch 82 — tip `140bddd9` (HEAD)

- New `HorseTalesFeedBinLook3D` + `HorseTalesSaltBlockLook3D` — barn feed bin + pasture salt block; pbx A124–A125
- Honest stills: v3cr feedbin / v3cs saltblock
- PR #45 only; avoided #42/#43/#44
- Next densify stream: HitchRail / WaterTroughExpand / HayNet / BlanketRack

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ct-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ct-hitchrail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cu-trough-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cv-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cv-haynet-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cw-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cw-blanketrack-board.jpg`

## Batch 83 — tip `ed04bc12`

- New `HorseTalesHitchRailLook3D` + `HorseTalesWaterTroughExpandLook3D` — pasture hitch rail + wash-rack trough expand; GeometryKit helpers; pbx A126–A127
- Honest stills: v3ct hitchrail / v3cu trough
- Stale timers (3bdcd169 Vegetable / fde6bd77 Mounting) ignored; continued from HEAD `140bddd9`

## Batch 84 — tip `0d1a0097` (HEAD)

- New `HorseTalesHayNetLook3D` + `HorseTalesBlanketRackLook3D` — barn hay net + Gary’s blanket rack; pbx A128–A129
- Honest stills: v3cv haynet / v3cw blanketrack
- PR #45 only; avoided #42/#43/#44
- Next densify stream: GroomingBox / BootJack / HelmetPeg / LeadHook

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cx-grooming-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cy-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cy-bootjack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3cz-helmetpeg-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3da-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3da-leadhook-board.jpg`

## Batch 85 — tip `58290323`

- New `HorseTalesGroomingBoxLook3D` + `HorseTalesBootJackLook3D` — wash-rack grooming box + barn boot jack; GeometryKit helpers; pbx A130–A131
- Honest stills: v3cx grooming / v3cy bootjack
- Stale timer tip `140bddd9` (HitchRail) ignored; continued from HEAD `0d1a0097`

## Batch 86 — tip `4d0c29da` (HEAD)

- New `HorseTalesHelmetPegLook3D` + `HorseTalesLeadHookLook3D` — jump-arena helmet peg + pasture lead hook; pbx A132–A133
- Honest stills: v3cz helmetpeg / v3da leadhook
- PR #45 only; avoided #42/#43/#44
- Next densify stream: StallNamePlate / GrainScoop / Pitchfork / WheelbarrowExpand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3db-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3db-stallplate-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dc-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dc-grainscoop-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dd-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dd-pitchfork-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3de-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3de-wheelexpand-board.jpg`

## Batch 87 — tip `0345cb66`

- New `HorseTalesStallNamePlateLook3D` + `HorseTalesGrainScoopLook3D` — barn stall name plate + grain scoop; GeometryKit helpers; pbx A134–A135
- Honest stills: v3db stallplate / v3dc grainscoop
- Stale timer tip `0d1a0097` (GroomingBox) ignored; continued from HEAD `4d0c29da`

## Batch 88 — tip `42896fe0` (HEAD)

- New `HorseTalesPitchforkLook3D` + `HorseTalesWheelbarrowExpandLook3D` — barn pitchfork rack + Frank’s wheelbarrow expand; pbx A136–A137
- Honest stills: v3dd pitchfork / v3de wheelexpand
- PR #45 only; avoided #42/#43/#44
- Next densify stream: StallDoor / CrossTies / WashBucket / SweatScraper

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3df-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3df-stalldoor-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dg-crossties-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dh-washbucket-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3di-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3di-sweatscraper-board.jpg`

## Batch 89 — tip `7d2cc18b`

- New `HorseTalesStallDoorLook3D` + `HorseTalesCrossTiesLook3D` — barn stall door + wash-rack cross ties; GeometryKit helpers; pbx A138–A139
- Honest stills: v3df stalldoor / v3dg crossties
- Stale timer tip `4d0c29da` (StallNamePlate) ignored; continued from HEAD `42896fe0`

## Batch 90 — tip `5f111fe5` (HEAD)

- New `HorseTalesWashBucketLook3D` + `HorseTalesSweatScraperLook3D` — wash buckets + sweat scraper; pbx A140–A141
- Honest stills: v3dh washbucket / v3di sweatscraper
- PR #45 only; avoided #42/#43/#44
- Next densify stream: ArenaGate / JumpStandard / BarrelPad / DressageLetter

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dj-arenagate-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dk-jumpstandard-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dl-barrelpad-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dm-dressageletter-board.jpg`

## Batch 91 — tip `3508eb29`

- New `HorseTalesArenaGateLook3D` + `HorseTalesJumpStandardLook3D` — jump-arena gate + jump standards; GeometryKit helpers; pbx A142–A143
- Honest stills: v3dj arenagate / v3dk jumpstandard
- Stale timer tip `42896fe0` (StallDoor) ignored; continued from HEAD `5f111fe5`

## Batch 92 — tip `56b10988` (HEAD)

- New `HorseTalesBarrelPadLook3D` + `HorseTalesDressageLetterLook3D` — barrel pads + dressage letters; pbx A144–A145
- Honest stills: v3dl barrelpad / v3dm dressageletter
- PR #45 only; avoided #42/#43/#44
- Next densify stream: RaceStartingGate / FinishPost / PaddockShelter / RoundPen

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dn-racegate-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3do-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3do-finishpost-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dp-paddockshelter-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dq-roundpen-board.jpg`

## Batch 93 — tip `fb5e5acd`

- New `HorseTalesRaceStartingGateLook3D` + `HorseTalesFinishPostLook3D` — race starting gate + finish post; GeometryKit helpers; pbx A146–A147
- Honest stills: v3dn racegate / v3do finishpost
- Stale timer tip `5f111fe5` (ArenaGate) ignored; continued from HEAD `56b10988`

## Batch 94 — tip `8e0f90e2` (HEAD)

- New `HorseTalesPaddockShelterLook3D` + `HorseTalesRoundPenLook3D` — paddock shelter + round pen; pbx A148–A149
- Honest stills: v3dp paddockshelter / v3dq roundpen
- PR #45 only; avoided #42/#43/#44
- Next densify stream: TrailMarker / BridgeRail / PicnicOverlook / MeadowBench

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dr-trailmarker-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ds-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ds-bridgerail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dt-picnicoverlook-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3du-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3du-meadowbench-board.jpg`

## Batch 95 — tip `34becfff`

- New `HorseTalesTrailMarkerLook3D` + `HorseTalesBridgeRailLook3D` — forest trail marker + bridge rail; GeometryKit helpers; pbx A150–A151
- Honest stills: v3dr trailmarker / v3ds bridgerail
- Stale timer tip `56b10988` (RaceGate) ignored; continued from HEAD `8e0f90e2`

## Batch 96 — tip `4658dbcd` (HEAD)

- New `HorseTalesPicnicOverlookLook3D` + `HorseTalesMeadowBenchLook3D` — picnic overlook + meadow bench; pbx A152–A153
- Honest stills: v3dt picnicoverlook / v3du meadowbench
- PR #45 only; avoided #42/#43/#44
- Next densify stream: OrchardLadder / BeeSkep / GardenHose / PottingBench

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dv-orchardladder-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dw-beeskep-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dx-gardenhose-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dy-pottingbench-board.jpg`

## Batch 97 — tip `78b6fa80`

- New `HorseTalesOrchardLadderLook3D` + `HorseTalesBeeSkepLook3D` — orchard ladder + bee skep; GeometryKit helpers; pbx A154–A155
- Honest stills: v3dv orchardladder / v3dw beeskep
- Stale timer tip `911102de` (ToolShed stream) ignored — those modules already exist; continued from HEAD after MeadowBench

## Batch 98 — tip `ff546ae9` (HEAD)

- New `HorseTalesGardenHoseLook3D` + `HorseTalesPottingBenchLook3D` — garden hose + potting bench; pbx A156–A157
- Honest stills: v3dx gardenhose / v3dy pottingbench
- PR #45 only; avoided #42/#43/#44
- Next densify stream: ForestLantern / CreekStepping / ScarecrowExpand / MilkCan (BirdBath already shipped)

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3dz-forestlantern-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ea-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ea-creekstepping-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eb-scarecrowexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ec-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ec-milkcan-board.jpg`

## Batch 99 — tip `f07e6d8c`

- New `HorseTalesForestLanternLook3D` + `HorseTalesCreekSteppingLook3D` — forest lantern + creek stepping; GeometryKit helpers; pbx A158–A159
- Honest stills: v3dz forestlantern / v3ea creekstepping
- Skipped BirdBath (already exists); used ScarecrowExpand/MilkCan for batch100

## Batch 100 — tip `726cbe78` (HEAD)

- New `HorseTalesScarecrowExpandLook3D` + `HorseTalesMilkCanLook3D` — scarecrow expand + milk can; pbx A160–A161
- Honest stills: v3eb scarecrowexpand / v3ec milkcan
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ed-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ed-butterchurn-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ee-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ee-wellbucket-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ef-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ef-clotheslineexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eg-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eg-firewoodstack-board.jpg`

## Batch 101 — tip `723d2091`

- New `HorseTalesButterChurnLook3D` + `HorseTalesWellBucketLook3D` — butter churn + well bucket; GeometryKit helpers; pbx A162–A163
- Honest stills: v3ed butterchurn / v3ee wellbucket
- Stale timer tip `8e0f90e2` (TrailMarker) ignored — those modules already shipped; continued from HEAD `726cbe78`

## Batch 102 — tip `6abcdb7b` (HEAD)

- New `HorseTalesClotheslineExpandLook3D` + `HorseTalesFirewoodStackLook3D` — clothesline expand + firewood stack; pbx A164–A165
- Honest stills: v3ef clotheslineexpand / v3eg firewoodstack
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eh-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eh-woodpile-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ei-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ei-compostbin-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ej-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ej-chickencoopexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ek-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ek-rainbarrelexpand-board.jpg`

## Batch 103 — tip `4a06e64d`

- New `HorseTalesWoodpileLook3D` + `HorseTalesCompostBinLook3D` — woodpile + compost bin; GeometryKit helpers; pbx A166–A167
- Honest stills: v3eh woodpile / v3ei compostbin
- Stale timer tip `ff546ae9` (ForestLantern) ignored — those modules already shipped; continued from HEAD `6abcdb7b`

## Batch 104 — tip `93be971e` (HEAD)

- New `HorseTalesChickenCoopExpandLook3D` + `HorseTalesRainBarrelExpandLook3D` — chicken coop expand + rain barrel expand; pbx A168–A169
- Honest stills: v3ej chickencoopexpand / v3ek rainbarrelexpand
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3el-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3el-smokehouseexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3em-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3em-grainsack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3en-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3en-herbdrying-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eo-beehiveexpand-board.jpg`

## Batch 105 — tip `8a8ad922`

- New `HorseTalesSmokehouseExpandLook3D` + `HorseTalesGrainSackLook3D` — smokehouse expand + grain sack; GeometryKit helpers; pbx A170–A171
- Honest stills: v3el smokehouseexpand / v3em grainsack
- Stale timer tip `726cbe78` (ButterChurn) ignored — those modules already shipped; continued from HEAD `93be971e`

## Batch 106 — tip `ce4f9609` (HEAD)

- New `HorseTalesHerbDryingLook3D` + `HorseTalesBeeHiveExpandLook3D` — herb drying + bee hive expand; pbx A172–A173
- Honest stills: v3en herbdrying / v3eo beehiveexpand
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ep-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ep-rootcellarexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eq-mapboard-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3er-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3er-signpost-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3es-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3es-wagonwheel-board.jpg`

## Batch 107 — tip `8775f683`

- New `HorseTalesRootCellarExpandLook3D` + `HorseTalesMapBoardLook3D` — root cellar expand + map board; GeometryKit helpers; pbx A174–A175
- Honest stills: v3ep rootcellarexpand / v3eq mapboard
- Stale timer tip `6abcdb7b` (Woodpile) ignored — those modules already shipped; continued from HEAD `ce4f9609`

## Batch 108 — tip `0c187596` (HEAD)

- New `HorseTalesSignPostLook3D` + `HorseTalesWagonWheelLook3D` — sign post + wagon wheel; pbx A176–A177
- Honest stills: v3er signpost / v3es wagonwheel
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3et-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3et-horseshoe-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eu-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3eu-postbox-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ev-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ev-lanternpost-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ew-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ew-fencegateexpand-board.jpg`

## Batch 109 — tip `8d4d8a88`

- New `HorseTalesHorseShoeLook3D` + `HorseTalesPostboxLook3D` — horseshoe + postbox; GeometryKit helpers; pbx A178–A179
- Honest stills: v3et horseshoe / v3eu postbox
- Stale timer tip `93be971e` (Smokehouse) ignored — those modules already shipped; continued from HEAD `0c187596`

## Batch 110 — tip `d3f0bbe0` (HEAD)

- New `HorseTalesLanternPostLook3D` + `HorseTalesFenceGateExpandLook3D` — lantern post + fence gate expand; pbx A180–A181
- Honest stills: v3ev lanternpost / v3ew fencegateexpand
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ex-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ex-birdhouse-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ey-barn-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ey-windchime-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ez-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ez-birdfeeder-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fa-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fa-sundialexpand-board.jpg`

## Batch 111 — tip `6717a914`

- New `HorseTalesBirdHouseLook3D` + `HorseTalesWindChimeLook3D` — birdhouse + wind chime; GeometryKit helpers; pbx A182–A183
- Honest stills: v3ex birdhouse / v3ey windchime
- Stale timer tip `ce4f9609` (RootCellar) ignored — those modules already shipped; continued from HEAD `d3f0bbe0`

## Batch 112 — tip `7d2000e7` (HEAD)

- New `HorseTalesBirdFeederLook3D` + `HorseTalesSundialExpandLook3D` — bird feeder + sundial expand; pbx A184–A185
- Honest stills: v3ez birdfeeder / v3fa sundialexpand
- PR #45 only; avoided #42/#43/#44
- Next densify stream: PicnicBasket / Hammock / SwingSet / SteppingStones

## Batch 113 — PicnicBasket + Hammock (tip `e46f9aac`)
- HorseTalesPicnicBasketLook3D + HorseTalesHammockLook3D + GeometryKit picnic/hammock helpers
- pbx A186–A187; Look.applyAll wired
- **620** insertions; pushed to `cursor/ht-art-match-1982`

## Batch 114 — SwingSet + SteppingStones (tip `86bc197d`)
- HorseTalesSwingSetLook3D + HorseTalesSteppingStonesLook3D
- pbx A188–A189; Look.applyAll wired
- **330** insertions; pushed to `cursor/ht-art-match-1982`
- Next stream: Campfire / Tent / FishingRod / BoatDock

## Batch 115 — CampfireRing + CanvasTent (tip `230bed73`)
- HorseTalesCampfireRingLook3D + HorseTalesCanvasTentLook3D + GeometryKit camp/tent helpers
- pbx A190–A191; Look.applyAll wired
- **656** insertions; pushed to `cursor/ht-art-match-1982`
- Honest stills: v3ff campfirering / v3fg canvastent

## Batch 116 — FishingRod + BoatDockExpand (tip `da24305e`)
- HorseTalesFishingRodLook3D + HorseTalesBoatDockExpandLook3D
- pbx A192–A193; Look.applyAll wired
- **316** insertions; pushed to `cursor/ht-art-match-1982`
- Honest stills: v3fh fishingrod / v3fi boatdockexpand
- Also documented stills for 113–114: v3fb–v3fe
- Next densify stream: Seesaw / GardenPlanter / BannerBunting / PergolaExpand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fb-picnicbasket-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fc-hammock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fd-swingset-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fe-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fe-steppingstones-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ff-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ff-campfirering-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fg-canvastent-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fh-fishingrod-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fi-boatdockexpand-board.jpg`

## Batch 117 — ArborArch + MarketAwning (tip `c3a53658`)
- HorseTalesArborArchLook3D + HorseTalesMarketAwningLook3D + GeometryKit arbor/awning helpers
- pbx A194–A195; Look.applyAll wired
- **634** insertions; honest stills v3fj / v3fk

## Batch 118 — CattailReed + PlayhouseExpand (tip `380bda9e`)
- HorseTalesCattailReedLook3D + HorseTalesPlayhouseExpandLook3D
- pbx A196–A197; Look.applyAll wired
- **~320** insertions; honest stills v3fl / v3fm
- Next densify stream: Seesaw / GardenPlanter / BannerBunting / PergolaExpand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fj-arborarch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fk-marketawning-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fl-cattailreed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fm-playhouseexpand-board.jpg`

## Batch 119 — Seesaw + GardenPlanter (tip `702bf7a5`)
- HorseTalesSeesawLook3D + HorseTalesGardenPlanterLook3D + GeometryKit helpers
- pbx A198–A199; Look.applyAll wired
- **630** insertions; honest stills v3fn / v3fo
- Stale timer tip `d3f0bbe0` (batch110) ignored — continued from HEAD `380bda9e`

## Batch 120 — BannerBunting + PergolaExpand (tip `9cc47491`, pbx-fix `568e623a`)
- HorseTalesBannerBuntingLook3D + HorseTalesPergolaExpandLook3D
- pbx A200–A201 (normalized to 22-char project ID width)
- **333** insertions + pbx ID fix; honest stills v3fp / v3fq
- Next densify stream: OwlNest / TreeHouseExpand / Maypole / Sandbox

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fn-seesaw-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fo-gardenplanter-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fp-bannerbunting-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fq-pergolaexpand-board.jpg`

## Batch 121 — OwlNest + TreeHouseExpand (tip `5a4e3576`)
- HorseTalesOwlNestLook3D + HorseTalesTreeHouseExpandLook3D + GeometryKit helpers
- pbx A202–A203; **644** insertions; stills v3fr / v3fs

## Batch 122 — Maypole + Sandbox (tip `7488ce2c`)
- HorseTalesMaypoleLook3D + HorseTalesSandboxLook3D
- pbx A204–A205; Look.applyAll wired
- honest stills v3ft / v3fu
- Next densify stream: Carousel / RaftDock / FlowerBoxExpand / Waterwheel

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fr-owlnest-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fs-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fs-treehouseexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ft-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ft-maypole-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fu-sandbox-board.jpg`

## Batch 123 — Carousel + RaftDock (tip `6de63a90`)
- HorseTalesCarouselLook3D + HorseTalesRaftDockLook3D + GeometryKit helpers
- pbx A206–A207; **640** insertions; stills v3fv / v3fw
- Stale timer tip `7d2000e7` (batch112 PicnicBasket) ignored — continued from HEAD `7488ce2c`

## Batch 124 — FlowerBoxExpand + Waterwheel (tip `22a034d0`)
- HorseTalesFlowerBoxExpandLook3D + HorseTalesWaterwheelLook3D
- pbx A208–A209; Look.applyAll wired; stills v3fx / v3fy
- Next densify stream: PaddleBoard / CanoeRack / StoneBench / GardenGateExpand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fv-carousel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fw-raftdock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fx-flowerboxexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fy-waterwheel-board.jpg`

## Batch 125 — PaddleBoard + CanoeRack (tip `dc3dcb60`)
- HorseTalesPaddleBoardLook3D + HorseTalesCanoeRackLook3D + GeometryKit helpers
- pbx A210–A211; **625** insertions; stills v3fz / v3ga

## Batch 126 — StoneBench + GardenGateExpand (tip `54e9b1f9`)
- HorseTalesStoneBenchLook3D + HorseTalesGardenGateExpandLook3D
- pbx A212–A213; Look.applyAll wired; stills v3gb / v3gc
- Next densify stream: Hopscotch / TireSwing / PottingShelf / WishingWellExpand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3fz-paddleboard-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ga-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ga-canoerack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gb-stonebench-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gc-gardengateexpand-board.jpg`

## Batch 127 — Hopscotch + TireSwing (tip `b8a497cf`)
- HorseTalesHopscotchLook3D + HorseTalesTireSwingLook3D + GeometryKit helpers
- pbx A214–A215; **631** insertions; stills v3gd / v3ge
- ClotheslineExpand already existed — substituted WishingWellExpand for batch128

## Batch 128 — PottingShelf + WishingWellExpand (tip `d9e43770`)
- HorseTalesPottingShelfLook3D + HorseTalesWishingWellExpandLook3D
- pbx A216–A217; **327** insertions; stills v3gf / v3gg
- Next densify stream: LemonadeStand / KiteRack / WindSock / StorybookNook

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gd-hopscotch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ge-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ge-tireswing-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gf-pottingshelf-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gg-wishingwellexpand-board.jpg`

## Batch 129 — LemonadeStand + KiteRack (tip `f7532bf2`)
- HorseTalesLemonadeStandLook3D + HorseTalesKiteRackLook3D + GeometryKit helpers
- pbx A218–A219; **641** insertions; stills v3gh / v3gi

## Batch 130 — WindSock + StorybookNook (tip `fe7b77fb`)
- HorseTalesWindSockLook3D + HorseTalesStorybookNookLook3D
- pbx A220–A221; Look.applyAll wired; stills v3gj / v3gk
- Next densify stream: BubbleTray / MarshmallowRoast / ScarecrowHat / BirdBathExpand

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gh-lemonadestand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gi-kiterack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gj-windsock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gk-storybooknook-board.jpg`

## Batch 131 — BubbleTray + MarshmallowRoast (tip `44263102`)
- HorseTalesBubbleTrayLook3D + HorseTalesMarshmallowRoastLook3D + GeometryKit helpers
- pbx A222–A223; **640** insertions; stills v3gl / v3gm
- Stale timers (Hopscotch/Lemonade) ignored — continued from HEAD `fe7b77fb`

## Batch 132 — ScarecrowHat + BirdBathExpand (tip `b76a7146`)
- HorseTalesScarecrowHatLook3D + HorseTalesBirdBathExpandLook3D
- pbx A224–A225; Look.applyAll wired; stills v3gn / v3go
- Next densify stream: PicnicTableExpand / WagonCart / HayBaleStack / PumpkinCart

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gl-bubbletray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gm-marshmallowroast-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gn-scarecrowhat-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3go-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3go-birdbathexpand-board.jpg`

## Batch 133 — PicnicTableExpand + WagonCart (tip `361f4b2d`)
- HorseTalesPicnicTableExpandLook3D + HorseTalesWagonCartLook3D + GeometryKit helpers
- pbx A226–A227; **658** insertions; stills v3gp / v3gq
- Stale timer (BubbleTray/batch130) ignored — continued from HEAD `b76a7146`

## Batch 134 — HayBaleStack + PumpkinCart (tip `fdfcb0c1`)
- HorseTalesHayBaleStackLook3D + HorseTalesPumpkinCartLook3D
- pbx A228–A229; Look.applyAll wired; stills v3gr / v3gs
- Next densify stream: CornStalk / AppleCrate / MilkPail / EggBasket

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gp-picnictableexpand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gq-wagoncart-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gr-haybalestack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gs-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gs-pumpkincart-board.jpg`

## Batch 135 — CornStalk + AppleCrate (tip `0f26259e`)
- HorseTalesCornStalkLook3D + HorseTalesAppleCrateLook3D + GeometryKit helpers
- pbx A230–A231; **650** insertions; stills v3gt / v3gu
- Stale timer (PicnicTable/batch132) ignored — continued from HEAD `fdfcb0c1`

## Batch 136 — MilkPail + EggBasket (tip `8d398006`)
- HorseTalesMilkPailLook3D + HorseTalesEggBasketLook3D
- pbx A232–A233; Look.applyAll wired; stills v3gv / v3gw
- Next densify stream: HoneyJar / BreadLoaf / CheeseWheel / JamJar

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gt-cornstalk-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gu-applecrate-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gv-milkpail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gw-eggbasket-board.jpg`

## Batch 137 — HoneyJar + BreadLoaf (tip `f079faaa`)
- HorseTalesHoneyJarLook3D + HorseTalesBreadLoafLook3D + GeometryKit helpers
- pbx A234–A235; **636** insertions; stills v3gx / v3gy
- Stale timer (CornStalk/batch134) ignored — continued from HEAD `8d398006`

## Batch 138 — CheeseWheel + JamJar (tip `a25cfe4d`)
- HorseTalesCheeseWheelLook3D + HorseTalesJamJarLook3D
- pbx A236–A237; Look.applyAll wired; stills v3gz / v3ha

## Batch 139 — PieTin + CookieJar (tip `b0a16079`)
- HorseTalesPieTinLook3D + HorseTalesCookieJarLook3D + GeometryKit helpers
- pbx A238–A239; **641** insertions; stills v3hb / v3hc

## Batch 140 — ButterDish + TeaPot (tip `d6e8678f`)
- HorseTalesButterDishLook3D + HorseTalesTeaPotLook3D
- pbx A240–A241; Look.applyAll wired; stills v3hd / v3he
- Next densify stream: FlourSack / RollingPin / WhiskBowl / MixingBowl

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gx-honeyjar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gy-breadloaf-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3gz-cheesewheel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ha-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ha-jamjar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hb-pietin-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hc-cookiejar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hd-butterdish-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3he-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3he-teapot-board.jpg`

## Batch 141 — FlourSack + RollingPin (tip `1c79a233`)
- HorseTalesFlourSackLook3D + HorseTalesRollingPinLook3D + GeometryKit helpers
- pbx A242–A243; **647** insertions; stills v3hf / v3hg
- Stale timer (HoneyJar/batch136) ignored — continued from HEAD `d6e8678f`

## Batch 142 — WhiskBowl + MixingBowl (tip `b50c1146`)
- HorseTalesWhiskBowlLook3D + HorseTalesMixingBowlLook3D
- pbx A244–A245; Look.applyAll wired; stills v3hh / v3hi

## Batch 143 — CakeStand + CupcakeTray (tip `2605898a`)
- HorseTalesCakeStandLook3D + HorseTalesCupcakeTrayLook3D + GeometryKit helpers
- pbx A246–A247; **634** insertions; stills v3hj / v3hk

## Batch 144 — RecipeBook + OvenMitt (tip `77e3a2ac`)
- HorseTalesRecipeBookLook3D + HorseTalesOvenMittLook3D
- pbx A248–A249; Look.applyAll wired; stills v3hl / v3hm
- Next densify stream: CuttingBoard / SpiceRack / PantryShelf / SkilletRack

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hf-floursack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hg-rollingpin-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hh-whiskbowl-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hi-mixingbowl-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hj-cakestand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hk-cupcaketray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hl-recipebook-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hm-ovenmitt-board.jpg`

## Batch 145 — CuttingBoard + SpiceRack (tip `498415ff`)
- HorseTalesCuttingBoardLook3D + HorseTalesSpiceRackLook3D + GeometryKit helpers
- pbx A250–A251; **647** insertions; stills v3hn / v3ho
- Stale timer (FlourSack/batch140) ignored — continued from HEAD `77e3a2ac`

## Batch 146 — PantryShelf + SkilletRack (tip `35e0e40f`)
- HorseTalesPantryShelfLook3D + HorseTalesSkilletRackLook3D
- pbx A252–A253; Look.applyAll wired; stills v3hp / v3hq

## Batch 147 — WateringCan + GardenTrowel (tip `529972d6`)
- HorseTalesWateringCanLook3D + HorseTalesGardenTrowelLook3D + GeometryKit helpers
- pbx A254–A255; **651** insertions; stills v3hr / v3hs

## Batch 148 — SeedPacket + TrellisExpand (tip `36c60987`)
- HorseTalesSeedPacketLook3D + HorseTalesTrellisExpandLook3D
- pbx A256–A257; Look.applyAll wired; stills v3ht / v3hu
- Next densify stream: FlowerCart / ToolCaddy / LadderLean / WheelbarrowDirt

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hn-cuttingboard-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ho-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ho-spicerack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hp-pantryshelf-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hq-skilletrack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hr-wateringcan-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hs-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hs-gardentrowel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ht-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ht-seedpacket-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hu-trellisexpand-board.jpg`

## Batch 149 — FlowerCart + ToolCaddy (tip `c4151960`)
- HorseTalesFlowerCartLook3D + HorseTalesToolCaddyLook3D + GeometryKit helpers
- pbx A258–A259; **661** insertions; stills v3hv / v3hw
- Stale timer (CuttingBoard/batch144) ignored — continued from HEAD `36c60987`

## Batch 150 — LadderLean + WheelbarrowDirt (tip `67bab87c`)
- HorseTalesLadderLeanLook3D + HorseTalesWheelbarrowDirtLook3D
- pbx A260–A261; Look.applyAll wired; stills v3hx / v3hy

## Batch 151 — BirdNest + NestBox (tip `7b714097`)
- HorseTalesBirdNestLook3D + HorseTalesNestBoxLook3D + GeometryKit helpers
- pbx A262–A263; **651** insertions; stills v3hz / v3ia

## Batch 152 — MossLog + FernPatch (tip `59e02639`)
- HorseTalesMossLogLook3D + HorseTalesFernPatchLook3D
- pbx A264–A265; Look.applyAll wired; stills v3ib / v3ic
- Next densify stream: DewPond / StonePath / IvyWall / MossRock

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hv-flowercart-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hw-toolcaddy-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hx-ladderlean-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hy-wheelbarrowdirt-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3hz-birdnest-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ia-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ia-nestbox-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ib-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ib-mosslog-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ic-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ic-fernpatch-board.jpg`

## Batch 153 — DewPond + StonePath (tip `887f173d`)
- HorseTalesDewPondLook3D + HorseTalesStonePathLook3D + GeometryKit helpers
- pbx A266–A267; **665** insertions; stills v3id / v3ie
- Stale timer (FlowerCart/batch148) ignored — continued from HEAD `59e02639`

## Batch 154 — IvyWall + MossRock (tip `117cc4c7`)
- HorseTalesIvyWallLook3D + HorseTalesMossRockLook3D
- pbx A268–A269; Look.applyAll wired; stills v3if / v3ig

## Batch 155 — Driftwood + ShellPile (tip `467c8f78`)
- HorseTalesDriftwoodLook3D + HorseTalesShellPileLook3D + GeometryKit helpers
- pbx A270–A271; **647** insertions; stills v3ih / v3ii

## Batch 156 — TidePool + BeachUmbrella (tip `1dc80c53`)
- HorseTalesTidePoolLook3D + HorseTalesBeachUmbrellaLook3D
- pbx A272–A273; Look.applyAll wired; stills v3ij / v3ik
- Next densify stream: SandCastle / Starfish / RopeCoil / AnchorPost

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3id-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3id-dewpond-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ie-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ie-stonepath-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3if-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3if-ivywall-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ig-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ig-mossrock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ih-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ih-driftwood-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ii-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ii-shellpile-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ij-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ij-tidepool-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ik-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ik-beachumbrella-board.jpg`

## Batch 157 — SandCastle + Starfish (tip `b9596069`)
- HorseTalesSandCastleLook3D + HorseTalesStarfishLook3D + GeometryKit helpers
- pbx A274–A275; **654** insertions; stills v3il / v3im
- Stale timer (DewPond/batch152) ignored — continued from HEAD `1dc80c53`

## Batch 158 — RopeCoil + AnchorPost (tip `185bac01`)
- HorseTalesRopeCoilLook3D + HorseTalesAnchorPostLook3D
- pbx A276–A277; Look.applyAll wired; stills v3in / v3io

## Batch 159 — WildflowerPatch + DandelionClock (tip `03647d54`)
- HorseTalesWildflowerPatchLook3D + HorseTalesDandelionClockLook3D + GeometryKit helpers
- pbx A278–A279; **671** insertions; stills v3ip / v3iq

## Batch 160 — ButterflyBush + LadybugLog (tip `4770e6a3`)
- HorseTalesButterflyBushLook3D + HorseTalesLadybugLogLook3D
- pbx A280–A281; Look.applyAll wired; stills v3ir / v3is
- Next densify stream: CloverPatch / ThistleClump / DaisyRing / ButtercupBank

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3il-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3il-sandcastle-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3im-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3im-starfish-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3in-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3in-ropecoil-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3io-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3io-anchorpost-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ip-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ip-wildflowerpatch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iq-dandelionclock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ir-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ir-butterflybush-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3is-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3is-ladybuglog-board.jpg`

## Batch 161 — CloverPatch + ThistleClump (tip `9807fcb8`)
- HorseTalesCloverPatchLook3D + HorseTalesThistleClumpLook3D + GeometryKit helpers
- pbx A282–A283; **626** insertions; stills v3it / v3iu

## Batch 162 — DaisyRing + ButtercupBank (tip `380efc45`)
- HorseTalesDaisyRingLook3D + HorseTalesButtercupBankLook3D
- pbx A284–A285; Look.applyAll wired; stills v3iv / v3iw
- Next densify stream: PoppyField / BluebellGrove / FoxgloveSpire / PrimroseBank

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3it-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3it-cloverpatch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iu-thistleclump-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iv-daisyring-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iw-buttercupbank-board.jpg`

## Batch 163 — PoppyField + BluebellGrove (tip `09dbe1e2`)
- HorseTalesPoppyFieldLook3D + HorseTalesBluebellGroveLook3D + GeometryKit helpers
- pbx A286–A287; **638** insertions; stills v3ix / v3iy

## Batch 164 — FoxgloveSpire + PrimroseBank (tip `8036a22a`)
- HorseTalesFoxgloveSpireLook3D + HorseTalesPrimroseBankLook3D
- pbx A288–A289; Look.applyAll wired; stills v3iz / v3ja
- Next densify stream: LavenderRow / MarigoldPot / SunflowerStand / HollyhockTower

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ix-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ix-poppyfield-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iy-bluebellgrove-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3iz-foxglovespire-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ja-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ja-primrosebank-board.jpg`

## Batch 165 — LavenderRow + MarigoldPot (tip `ebe7964c`)
- HorseTalesLavenderRowLook3D + HorseTalesMarigoldPotLook3D + GeometryKit helpers
- pbx A290–A291; **627** insertions; stills v3jb / v3jc

## Batch 166 — SunflowerStand + HollyhockTower (tip `0ed68757`)
- HorseTalesSunflowerStandLook3D + HorseTalesHollyhockTowerLook3D
- pbx A292–A293; Look.applyAll wired; stills v3jd / v3je
- Next densify stream: CosmosBorder / ZinniaBed / NasturtiumTrail / SweetPeaTrellis

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jb-lavenderrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jc-marigoldpot-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jd-sunflowerstand-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3je-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3je-hollyhocktower-board.jpg`

## Batch 167 — CosmosBorder + ZinniaBed (tip `6731db85`)
- HorseTalesCosmosBorderLook3D + HorseTalesZinniaBedLook3D + GeometryKit helpers
- pbx A294–A295; **627** insertions; stills v3jf / v3jg

## Batch 168 — NasturtiumTrail + SweetPeaTrellis (tip `85abb64f`)
- HorseTalesNasturtiumTrailLook3D + HorseTalesSweetPeaTrellisLook3D
- pbx A296–A297; Look.applyAll wired; stills v3jh / v3ji
- Next densify stream: PansyBox / SnapdragonSpire / GeraniumPot / TulipCluster

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jf-cosmosborder-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jg-zinniabed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jh-nasturtiumtrail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ji-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ji-sweetpeatrellis-board.jpg`

## Batch 169 — PansyBox + SnapdragonSpire (tip `a9bb3921`)
- HorseTalesPansyBoxLook3D + HorseTalesSnapdragonSpireLook3D + GeometryKit helpers
- pbx A298–A299; **627** insertions; stills v3jj / v3jk
- Stale timers (batch156–164 tips) ignored — continued from HEAD `85abb64f`

## Batch 170 — GeraniumPot + TulipCluster (tip `76b9de71`)
- HorseTalesGeraniumPotLook3D + HorseTalesTulipClusterLook3D
- pbx A300–A301; Look.applyAll wired; stills v3jl / v3jm
- Next densify stream: IrisFan / PeonyBush / HyacinthRow / DaffodilDrift

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jj-pansybox-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jk-snapdragonspire-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jl-geraniumpot-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jm-tulipcluster-board.jpg`

## Batch 171 — IrisFan + PeonyBush (tip `83f0d5bd`)
- HorseTalesIrisFanLook3D + HorseTalesPeonyBushLook3D + GeometryKit helpers
- pbx A302–A303; **627** insertions; stills v3jn / v3jo

## Batch 172 — HyacinthRow + DaffodilDrift (tip `c4a37689`)
- HorseTalesHyacinthRowLook3D + HorseTalesDaffodilDriftLook3D
- pbx A304–A305; Look.applyAll wired; stills v3jp / v3jq
- Next densify stream: LilacBush / CamelliaPot / MagnoliaBloom / ForsythiaSpray

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jn-irisfan-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jo-peonybush-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jp-hyacinthrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jq-daffodildrift-board.jpg`

## Batch 173 — LilacBush + CamelliaPot (tip `3bb949b5`)
- HorseTalesLilacBushLook3D + HorseTalesCamelliaPotLook3D + GeometryKit helpers
- pbx A306–A307; **627** insertions; stills v3jr / v3js

## Batch 174 — MagnoliaBloom + ForsythiaSpray (tip `69d5850e`)
- HorseTalesMagnoliaBloomLook3D + HorseTalesForsythiaSprayLook3D
- pbx A308–A309; Look.applyAll wired; stills v3jt / v3ju
- Next densify stream: WisteriaArch / AzaleaBank / RhododendronClump / CherryBlossomBough

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jr-lilacbush-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3js-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3js-camelliapot-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jt-magnoliabloom-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ju-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ju-forsythiaspray-board.jpg`

## Batch 175 — WisteriaArch + AzaleaBank (tip `78f896d4`)
- HorseTalesWisteriaArchLook3D + HorseTalesAzaleaBankLook3D + GeometryKit helpers
- pbx A310–A311; **627** insertions; stills v3jv / v3jw
- Stale timer (batch168 tip) ignored — continued from HEAD `69d5850e`

## Batch 176 — RhododendronClump + CherryBlossomBough (tip `c47f17d9`)
- HorseTalesRhododendronClumpLook3D + HorseTalesCherryBlossomBoughLook3D
- pbx A312–A313; Look.applyAll wired; stills v3jx / v3jy
- Next densify stream: DogwoodSpray / CrabappleBloom / HydrangeaMound / GardeniaPot

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jv-wisteriaarch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jw-azaleabank-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jx-rhododendronclump-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jy-cherryblossombough-board.jpg`

## Batch 177 — DogwoodSpray + CrabappleBloom (tip `3731a0e0`)
- HorseTalesDogwoodSprayLook3D + HorseTalesCrabappleBloomLook3D + GeometryKit helpers
- pbx A314–A315; **627** insertions; stills v3jz / v3ka

## Batch 178 — HydrangeaMound + GardeniaPot (tip `4ca8c5e5`)
- HorseTalesHydrangeaMoundLook3D + HorseTalesGardeniaPotLook3D
- pbx A316–A317; Look.applyAll wired; stills v3kb / v3kc
- Next densify stream: JasmineVine / HoneysuckleFence / ClematisSpiral / MorningGloryCoil

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3jz-dogwoodspray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ka-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ka-crabapplebloom-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kb-hydrangeamound-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kc-gardeniapot-board.jpg`

## Batch 179 — JasmineVine + HoneysuckleFence (tip `f5d07393`)
- HorseTalesJasmineVineLook3D + HorseTalesHoneysuckleFenceLook3D + GeometryKit helpers
- pbx A318–A319; **627** insertions; stills v3kd / v3ke
- Stale timer (batch172 tip) ignored — continued from HEAD `4ca8c5e5`

## Batch 180 — ClematisSpiral + MorningGloryCoil (tip `e00563a9`)
- HorseTalesClematisSpiralLook3D + HorseTalesMorningGloryCoilLook3D
- pbx A320–A321; Look.applyAll wired; stills v3kf / v3kg
- Next densify stream: TrumpetVine / IvyLattice / RoseClimbing / PassionflowerTwine

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kd-jasminevine-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ke-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ke-honeysucklefence-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kf-clematisspiral-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kg-morningglorycoil-board.jpg`

## Batch 181 — TrumpetVine + IvyLattice (tip `9d3f153f`)
- HorseTalesTrumpetVineLook3D + HorseTalesIvyLatticeLook3D + GeometryKit helpers
- pbx A322–A323; **627** insertions; stills v3kh / v3ki

## Batch 182 — RoseClimbing + PassionflowerTwine (tip `4fc7948b`)
- HorseTalesRoseClimbingLook3D + HorseTalesPassionflowerTwineLook3D
- pbx A324–A325; Look.applyAll wired; stills v3kj / v3kk
- Next densify stream: GrapeArbor / KiwiTrellis / BeanPole / SquashMound

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kh-trumpetvine-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ki-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ki-ivylattice-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kj-roseclimbing-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kk-passionflowertwine-board.jpg`

## Batch 183 — GrapeArbor + KiwiTrellis (tip `4a7eff36`)
- HorseTalesGrapeArborLook3D + HorseTalesKiwiTrellisLook3D + GeometryKit helpers
- pbx A326–A327; **627** insertions; stills v3kl / v3km
- Stale timer (batch174 tip) ignored — continued from HEAD `4fc7948b`

## Batch 184 — BeanPole + SquashMound (tip `d5371231`)
- HorseTalesBeanPoleLook3D + HorseTalesSquashMoundLook3D
- pbx A328–A329; Look.applyAll wired; stills v3kn / v3ko
- Next densify stream: TomatoCage / PepperRow / CarrotPatch / LettuceBed

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kl-grapearbor-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3km-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3km-kiwitrellis-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kn-beanpole-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ko-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ko-squashmound-board.jpg`

## Batch 185 — TomatoCage + PepperRow (tip `275ed237`)
- HorseTalesTomatoCageLook3D + HorseTalesPepperRowLook3D + GeometryKit helpers
- pbx A330–A331; **627** insertions; stills v3kp / v3kq

## Batch 186 — CarrotPatch + LettuceBed (tip `fc20c2ae`)
- HorseTalesCarrotPatchLook3D + HorseTalesLettuceBedLook3D
- pbx A332–A333; Look.applyAll wired; stills v3kr / v3ks
- Next densify stream: RadishRing / OnionBraids / HerbPlanter / BerryBush

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kp-tomatocage-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kq-pepperrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kr-carrotpatch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ks-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ks-lettucebed-board.jpg`

## Batch 187 — RadishRing + OnionBraids (tip `b9d985e8`)
- HorseTalesRadishRingLook3D + HorseTalesOnionBraidsLook3D + GeometryKit helpers
- pbx A334–A335; **627** insertions; stills v3kt / v3ku
- Stale timer (batch178 tip) ignored — continued from HEAD `fc20c2ae`

## Batch 188 — HerbPlanter + BerryBush (tip `1ac82d11`)
- HorseTalesHerbPlanterLook3D + HorseTalesBerryBushLook3D
- pbx A336–A337; Look.applyAll wired; stills v3kv / v3kw
- Next densify stream: StrawberryPatch / BlueberryRow / RaspberryCane / BlackberryThicket

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kt-radishring-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ku-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ku-onionbraids-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kv-herbplanter-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kw-berrybush-board.jpg`

## Batch 189 — StrawberryPatch + BlueberryRow (tip `a1f79011`)
- HorseTalesStrawberryPatchLook3D + HorseTalesBlueberryRowLook3D + GeometryKit helpers
- pbx A338–A339; **627** insertions; stills v3kx / v3ky

## Batch 190 — RaspberryCane + BlackberryThicket (tip `782dc01b`)
- HorseTalesRaspberryCaneLook3D + HorseTalesBlackberryThicketLook3D
- pbx A340–A341; Look.applyAll wired; stills v3kz / v3la
- Next densify stream: GooseberryClump / CurrantRow / ElderberrySpray / MulberryTree

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kx-strawberrypatch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ky-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ky-blueberryrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3kz-raspberrycane-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3la-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3la-blackberrythicket-board.jpg`

## Batch 191 — GooseberryClump + CurrantRow (tip `d21af1ee`)
- HorseTalesGooseberryClumpLook3D + HorseTalesCurrantRowLook3D + GeometryKit helpers
- pbx A342–A343; **627** insertions; stills v3lb / v3lc
- Stale timer (batch182 tip) ignored — continued from HEAD `782dc01b`

## Batch 192 — ElderberrySpray + MulberryTree (tip `9bdd9d8f`)
- HorseTalesElderberrySprayLook3D + HorseTalesMulberryTreeLook3D
- pbx A344–A345; Look.applyAll wired; stills v3ld / v3le
- Next densify stream: HazelnutGrove / WalnutShade / ChestnutGrove / AcornScatter

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lb-gooseberryclump-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lc-currantrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ld-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ld-elderberryspray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3le-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3le-mulberrytree-board.jpg`

## Batch 193 — HazelnutGrove + WalnutShade (tip `976d8db4`)
- HorseTalesHazelnutGroveLook3D + HorseTalesWalnutShadeLook3D + GeometryKit helpers
- pbx A346–A347; **627** insertions; stills v3lf / v3lg

## Batch 194 — ChestnutGrove + AcornScatter (tip `84912b86`)
- HorseTalesChestnutGroveLook3D + HorseTalesAcornScatterLook3D
- pbx A348–A349; Look.applyAll wired; stills v3lh / v3li
- Next densify stream: PineconePile / MapleSeedWhirl / BirchBarkStack / OakLeafDrift

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lf-hazelnutgrove-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lg-walnutshade-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lh-chestnutgrove-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3li-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3li-acornscatter-board.jpg`

## Batch 195 — PineconePile + MapleSeedWhirl (tip `e8ed8f08`)
- HorseTalesPineconePileLook3D + HorseTalesMapleSeedWhirlLook3D + GeometryKit helpers
- pbx A350–A351; **627** insertions; stills v3lj / v3lk
- Stale timer (batch186 tip) ignored — continued from HEAD `84912b86`

## Batch 196 — BirchBarkStack + OakLeafDrift (tip `d29b3dec`)
- HorseTalesBirchBarkStackLook3D + HorseTalesOakLeafDriftLook3D
- pbx A352–A353; Look.applyAll wired; stills v3ll / v3lm
- Next densify stream: MossCarpet / FernSpiral / MushroomRing / LichenRock

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lj-pineconepile-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lk-mapleseedwhirl-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ll-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ll-birchbarkstack-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lm-oakleafdrift-board.jpg`

## Batch 197 — MossCarpet + FernSpiral (tip `bc58de1e`)
- HorseTalesMossCarpetLook3D + HorseTalesFernSpiralLook3D + GeometryKit helpers
- pbx A354–A355; **627** insertions; stills v3ln / v3lo

## Batch 198 — MushroomRing + LichenRock (tip `b1c73eea`)
- HorseTalesMushroomRingLook3D + HorseTalesLichenRockLook3D
- pbx A356–A357; Look.applyAll wired; stills v3lp / v3lq
- Next densify stream: PuddleRipple / DewDropTrail / FireflyGlow / FireflyNest

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ln-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ln-mosscarpet-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lo-fernspiral-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lp-mushroomring-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lq-lichenrock-board.jpg`

## Batch 199 — PuddleRipple + DewDropTrail (tip `bc19c0ac`)
- HorseTalesPuddleRippleLook3D + HorseTalesDewDropTrailLook3D + GeometryKit (incl. FireflyGlow/Nest)
- pbx A358–A359; **634** insertions; stills v3lr / v3ls

## Batch 200 — FireflyGlow + FireflyNest (tip `7035e4de`)
- HorseTalesFireflyGlowLook3D + HorseTalesFireflyNestLook3D
- pbx A360–A361; **320** insertions; stills v3lt / v3lu

## Batch 201 — CattailGrove + LilyPadCluster (tip `b54a5ede`)
- HorseTalesCattailGroveLook3D + HorseTalesLilyPadClusterLook3D + GeometryKit (incl. DragonflyDart/ReedWhisper)
- prefixes htCtg / htLpc (avoid CattailReed htCat* / Lilac htLil*)
- pbx A362–A363; **634** insertions; stills v3lv / v3lw

## Batch 202 — DragonflyDart + ReedWhisper (tip `9ee94f7b`)
- HorseTalesDragonflyDartLook3D + HorseTalesReedWhisperLook3D
- prefixes htDrg / htRwh; pbx A364–A365; **320** insertions; stills v3lx / v3ly
- Next densify stream: WaterstriderSkip / FrogLilyLog / TurtleSunrock / DragonflyWing

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lr-puddleripple-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ls-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ls-dewdroptrail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lt-fireflyglow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lu-fireflynest-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lv-cattailgrove-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lw-lilypadcluster-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lx-dragonflydart-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ly-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ly-reedwhisper-board.jpg`

## Batch 203 — WaterstriderSkip + FrogLilyLog (tip `66c6885d`)
- HorseTalesWaterstriderSkipLook3D + HorseTalesFrogLilyLogLook3D + GeometryKit (incl. TurtleSunrock/DragonflyWing)
- pbx A366–A367; **634** insertions; stills v3lz / v3ma

## Batch 204 — TurtleSunrock + DragonflyWing (tip `b7404a65`)
- HorseTalesTurtleSunrockLook3D + HorseTalesDragonflyWingLook3D
- pbx A368–A369; **320** insertions; stills v3mb / v3mc
- Next densify stream: MinnowShimmer / PondSkimmer / HeronPerch / DuckweedMat

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3lz-waterstriderskip-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ma-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ma-froglilylog-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mb-turtlesunrock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mc-dragonflywing-board.jpg`

## Batch 205 — MinnowShimmer + PondSkimmer (tip `e8b47d4a`)
- HorseTalesMinnowShimmerLook3D + HorseTalesPondSkimmerLook3D + GeometryKit (incl. HeronPerch/DuckweedMat)
- prefix htMnw (avoid Mineral htMin*); pbx A370–A371; **634** insertions; stills v3md / v3me

## Batch 206 — HeronPerch + DuckweedMat (tip `0d022c98`)
- HorseTalesHeronPerchLook3D + HorseTalesDuckweedMatLook3D
- pbx A372–A373; **320** insertions; stills v3mf / v3mg
- Next densify stream: OtterSlide / KingfisherDive / BeaverLodge / SwanNest

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3md-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3md-minnowshimmer-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3me-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3me-pondskimmer-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mf-heronperch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mg-duckweedmat-board.jpg`

## Batch 207 — OtterSlide + KingfisherDive (tip `b564b97c`)
- HorseTalesOtterSlideLook3D + HorseTalesKingfisherDiveLook3D + GeometryKit (incl. BeaverLodge/SwanNest)
- pbx A374–A375; **634** insertions; stills v3mh / v3mi

## Batch 208 — BeaverLodge + SwanNest (tip `192e110f`)
- HorseTalesBeaverLodgeLook3D + HorseTalesSwanNestLook3D
- pbx A376–A377; **320** insertions; stills v3mj / v3mk
- Next densify stream: CricketChirp / LadybugTrail / SnailTrail / AntHill

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mh-otterslide-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mi-kingfisherdive-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mj-beaverlodge-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mk-swannest-board.jpg`

## Batch 209 — CricketChirp + LadybugTrail (tip `ec66ae89`)
- HorseTalesCricketChirpLook3D + HorseTalesLadybugTrailLook3D + GeometryKit (incl. SnailTrail/AntHill)
- pbx A378–A379; **634** insertions; stills v3ml / v3mm

## Batch 210 — SnailTrail + AntHill (tip `048b1de4`)
- HorseTalesSnailTrailLook3D + HorseTalesAntHillLook3D
- pbx A380–A381; **320** insertions; stills v3mn / v3mo
- Next densify stream: BeeHive / WaspNest / CaterpillarCrawl / SpiderWeb

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ml-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ml-cricketchirp-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mm-ladybugtrail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mn-snailtrail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mo-anthill-board.jpg`

## Batch 211 — BeeHive + WaspNest (tip `b8c9b2f2`)
- HorseTalesBeeHiveLook3D + HorseTalesWaspNestLook3D + GeometryKit (incl. CaterpillarCrawl/SpiderWeb)
- prefixes htBhv / htWsp (avoid BeeSkep htBee* / wasp collisions); pbx A382–A383; **634** insertions; stills v3mp / v3mq

## Batch 212 — CaterpillarCrawl + SpiderWeb (tip `c9ffba3d`)
- HorseTalesCaterpillarCrawlLook3D + HorseTalesSpiderWebLook3D
- pbx A384–A385; **320** insertions; stills v3mr / v3ms
- Next densify stream: ButterflyMeadow / MothLantern / DragonflyPond / FireflyJar

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mp-beehive-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mq-waspnest-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mr-caterpillarcrawl-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ms-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ms-spiderweb-board.jpg`

## Batch 213 — ButterflyMeadow + MothLantern (tip `a29569f9`)
- HorseTalesButterflyMeadowLook3D + HorseTalesMothLanternLook3D + GeometryKit (incl. DragonflyPond/FireflyJar)
- pbx A386–A387; **634** insertions; stills v3mt / v3mu

## Batch 214 — DragonflyPond + FireflyJar (tip `dc2d0d1d`)
- HorseTalesDragonflyPondLook3D + HorseTalesFireflyJarLook3D
- pbx A388–A389; **320** insertions; stills v3mv / v3mw

## Batch 215 — ThistleCrown + CloverBloom (tip `c97daef9`)
- HorseTalesThistleCrownLook3D + HorseTalesCloverBloomLook3D + GeometryKit (incl. DaisyChain/ButtercupPatch)
- pbx A390–A391; **634** insertions; stills v3mx / v3my

## Batch 216 — DaisyChain + ButtercupPatch (tip `e1291a83`)
- HorseTalesDaisyChainLook3D + HorseTalesButtercupPatchLook3D
- pbx A392–A393; **320** insertions; stills v3mz / v3na
- Next densify stream: QueenAnneLace / BluebellRing / WildRoseSpray / FoxgloveTower

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mt-butterflymeadow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mu-mothlantern-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mv-dragonflypond-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mw-fireflyjar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mx-thistlecrown-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3my-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3my-cloverbloom-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3mz-daisychain-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3na-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3na-buttercuppatch-board.jpg`

## Batch 217 — QueenAnneLace + BluebellRing (tip `1f791100`)
- HorseTalesQueenAnneLaceLook3D + HorseTalesBluebellRingLook3D + GeometryKit (incl. WildRoseSpray/FoxgloveTower)
- pbx A394–A395; **634** insertions; stills v3nb / v3nc

## Batch 218 — WildRoseSpray + FoxgloveTower (tip `5ab5b122`)
- HorseTalesWildRoseSprayLook3D + HorseTalesFoxgloveTowerLook3D
- pbx A396–A397; **320** insertions; stills v3nd / v3ne
- Next densify stream: LupineSpike / HollyhockSpire / DelphiniumSpike / SnapdragonRow

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nb-queenannelace-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nc-bluebellring-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nd-wildrosespray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ne-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ne-foxglovetower-board.jpg`

## Batch 219 — LupineSpike + HollyhockSpire (tip `87e29a1f`)
- HorseTalesLupineSpikeLook3D + HorseTalesHollyhockSpireLook3D + GeometryKit (incl. DelphiniumSpike/SnapdragonRow)
- prefixes htLps / htHhs (avoid HollyhockTower htHol*); pbx A398–A399; **634** insertions; stills v3nf / v3ng

## Batch 220 — DelphiniumSpike + SnapdragonRow (tip `9dfb44e3`)
- HorseTalesDelphiniumSpikeLook3D + HorseTalesSnapdragonRowLook3D
- pbx A400–A401; **320** insertions; stills v3nh / v3ni

## Batch 221 — CosmosDrift + ZinniaParade (tip `d180f944`)
- HorseTalesCosmosDriftLook3D + HorseTalesZinniaParadeLook3D + GeometryKit (incl. MarigoldRing/ConeflowerCrest)
- prefixes htCsd / htZnp (avoid Cos/Zin collisions); pbx A402–A403; **634** insertions; stills v3nj / v3nk

## Batch 222 — MarigoldRing + ConeflowerCrest (tip `9b854bc3`)
- HorseTalesMarigoldRingLook3D + HorseTalesConeflowerCrestLook3D
- pbx A404–A405; **320** insertions; stills v3nl / v3nm
- Next densify stream: BlackEyedSusan / AsterSpray / GoldenrodSpray / YarrowCluster

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nf-lupinespike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ng-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ng-hollyhockspire-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nh-delphiniumspike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ni-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ni-snapdragonrow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nj-cosmosdrift-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nk-zinniaparade-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nl-marigoldring-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nm-coneflowercrest-board.jpg`

## Batch 223 — BlackEyedSusan + AsterSpray (tip `8759bb1c`)
- HorseTalesBlackEyedSusanLook3D + HorseTalesAsterSprayLook3D + GeometryKit (incl. GoldenrodSpray/YarrowCluster)
- pbx A406–A407; **634** insertions; stills v3nn / v3no

## Batch 224 — GoldenrodSpray + YarrowCluster (tip `a66d1ea6`)
- HorseTalesGoldenrodSprayLook3D + HorseTalesYarrowClusterLook3D
- pbx A408–A409; **320** insertions; stills v3np / v3nq

## Batch 225 — IrisBlade + DaylilyClump (tip `2f1f0d24`)
- HorseTalesIrisBladeLook3D + HorseTalesDaylilyClumpLook3D + GeometryKit (incl. TulipRow/DaffodilCluster)
- pbx A410–A411; **634** insertions; stills v3nr / v3ns

## Batch 226 — TulipRow + DaffodilCluster (tip `e033798e`)
- HorseTalesTulipRowLook3D + HorseTalesDaffodilClusterLook3D
- prefixes htTlr / htDfc (avoid Tul/Daf collisions); pbx A412–A413; **320** insertions; stills v3nt / v3nu
- Next densify stream: CrocusRing / HyacinthSpike / SnowdropDrift / GrapeHyacinth

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nn-blackeyedsusan-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3no-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3no-asterspray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3np-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3np-goldenrodspray-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nq-yarrowcluster-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nr-irisblade-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ns-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ns-daylilyclump-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nt-tuliprow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nu-daffodilcluster-board.jpg`

## Batch 227 — CrocusRing + HyacinthSpike (tip `82ce9017`)
- HorseTalesCrocusRingLook3D + HorseTalesHyacinthSpikeLook3D + GeometryKit (incl. SnowdropDrift/GrapeHyacinth)
- prefix htCrk (avoid Cro*); pbx A414–A415; **634** insertions; stills v3nv / v3nw

## Batch 228 — SnowdropDrift + GrapeHyacinth (tip `208d2012`)
- HorseTalesSnowdropDriftLook3D + HorseTalesGrapeHyacinthLook3D
- pbx A416–A417; **320** insertions; stills v3nx / v3ny

## Batch 229 — PrimrosePatch + VioletCarpet (tip `b06a9340`)
- HorseTalesPrimrosePatchLook3D + HorseTalesVioletCarpetLook3D + GeometryKit (incl. ForgetMeNot/BluebellDrift)
- pbx A418–A419; **634** insertions; stills v3nz / v3oa

## Batch 230 — ForgetMeNot + BluebellDrift (tip `bacb507e`)
- HorseTalesForgetMeNotLook3D + HorseTalesBluebellDriftLook3D
- prefix htBbd (distinct from BluebellRing htBbr); pbx A420–A421; **320** insertions; stills v3ob / v3oc
- Next densify stream: TrilliumStar / BloodrootBloom / HepaticaClump / SpringBeauty

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nv-crocusring-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nw-hyacinthspike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nx-snowdropdrift-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ny-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ny-grapehyacinth-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3nz-primrosepatch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oa-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oa-violetcarpet-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ob-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ob-forgetmenot-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oc-bluebelldrift-board.jpg`


## Batch 231 — TrilliumStar + BloodrootBloom (tip `9bf459c3`)
- HorseTalesTrilliumStarLook3D + HorseTalesBloodrootBloomLook3D + GeometryKit (incl. HepaticaClump/SpringBeauty)
- pbx A422–A423; **634** insertions; stills v3od / v3oe

## Batch 232 — HepaticaClump + SpringBeauty (tip `b4e57e4b`)
- HorseTalesHepaticaClumpLook3D + HorseTalesSpringBeautyLook3D
- pbx A424–A425; **320** insertions; stills v3of / v3og

## Batch 233 — MayappleUmbrella + JackInPulpit (tip `78b018a8`)
- HorseTalesMayappleUmbrellaLook3D + HorseTalesJackInPulpitLook3D + GeometryKit (incl. TroutLily/AnemoneWind)
- prefixes htMpa / htJip (avoid htMau/Maul); pbx A426–A427; stills v3oh / v3oi

## Batch 234 — TroutLily + AnemoneWind (tip `7a4d4006`)
- HorseTalesTroutLilyLook3D + HorseTalesAnemoneWindLook3D (denser petal/bud/mulch/moss/ring)
- prefixes htTly / htAnw; pbx A428–A429; stills v3oj / v3ok

## Batch 235 — DutchmansBreeches + SquirrelCorn (tip `a0bf9ad3`)
- HorseTalesDutchmansBreechesLook3D + HorseTalesSquirrelCornLook3D + GeometryKit (incl. SolomonSeal/WildGinger)
- pbx A430–A431; **634** insertions; stills v3ol / v3om

## Batch 236 — SolomonSeal + WildGinger (tip `f084574b`)
- HorseTalesSolomonSealLook3D + HorseTalesWildGingerLook3D
- pbx A432–A433; **320** insertions; stills v3on / v3oo

## Batch 237 — Foamflower + WoodSorrel (tip `c69c4539`)
- HorseTalesFoamflowerLook3D + HorseTalesWoodSorrelLook3D + GeometryKit (incl. PartridgeBerry/Wintergreen)
- pbx A434–A435; **634** insertions; stills v3op / v3oq

## Batch 238 — PartridgeBerry + Wintergreen (tip `ecdde112`)
- HorseTalesPartridgeBerryLook3D + HorseTalesWintergreenLook3D
- pbx A436–A437; **320** insertions; stills v3or / v3os

## Batch 239 — LadySlipper + CardinalFlower (tip `a01de1fd`)
- HorseTalesLadySlipperLook3D + HorseTalesCardinalFlowerLook3D + GeometryKit (incl. MarshMarigold/GingerRoot)
- pbx A438–A439; **634** insertions; stills v3ot / v3ou

## Batch 240 — MarshMarigold + GingerRoot (tip `06a780a0`)
- HorseTalesMarshMarigoldLook3D + HorseTalesGingerRootLook3D
- pbx A440–A441; **320** insertions; stills v3ov / v3ow
- Next densify stream: SkunkCabbage / PitcherPlant / BlazingStar / JoePyeweed

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3od-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3od-trilliumstar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oe-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oe-bloodrootbloom-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3of-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3of-hepaticaclump-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3og-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3og-springbeauty-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oh-mayappleumbrella-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oi-jackinpulpit-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oj-troutlily-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ok-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ok-anemonewind-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ol-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ol-dutchmansbreeches-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3om-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3om-squirrelcorn-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3on-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3on-solomonseal-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oo-wildginger-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3op-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3op-foamflower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oq-woodsorrel-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3or-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3or-partridgeberry-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3os-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3os-wintergreen-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ot-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ot-ladyslipper-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ou-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ou-cardinalflower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ov-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ov-marshmarigold-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ow-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ow-gingerroot-board.jpg`

## Batch 241 — SkunkCabbage + PitcherPlant (tip `8fa64495`)
- HorseTalesSkunkCabbageLook3D + HorseTalesPitcherPlantLook3D + GeometryKit (incl. BlazingStar/JoePyeweed)
- pbx A442–A443; **634** insertions

## Batch 242 — BlazingStar + JoePyeweed (tip `3eb9b581`)
- HorseTalesBlazingStarLook3D + HorseTalesJoePyeweedLook3D
- pbx A444–A445; **320** insertions
- Next densify stream: BeeBalm / Ironweed / Turtlehead / Monkeyflower

## Batch 243 — BeeBalm + Ironweed (tip `17c2d8f7`)
- HorseTalesBeeBalmLook3D + HorseTalesIronweedLook3D + GeometryKit (incl. Turtlehead/Monkeyflower)
- pbx A446–A447; **634** insertions; stills v3ox / v3oy

## Batch 244 — Turtlehead + Monkeyflower (tip `0f6a0dfb`)
- HorseTalesTurtleheadLook3D + HorseTalesMonkeyflowerLook3D
- pbx A448–A449; **320** insertions; stills v3oz / v3pa

## Batch 245 — CulversRoot + Boneset (tip `ce99d8e2`)
- HorseTalesCulversRootLook3D + HorseTalesBonesetLook3D + GeometryKit (incl. Jewelweed/MilkweedPod)
- pbx A450–A451; **634** insertions; stills v3pb / v3pc

## Batch 246 — Jewelweed + MilkweedPod (tip `616f7533`)
- HorseTalesJewelweedLook3D + HorseTalesMilkweedPodLook3D
- pbx A452–A453; **320** insertions; stills v3pd / v3pe

## Batch 247 — GoldenAlexanders + PrairieClover (tip `3b4a3e63`)
- HorseTalesGoldenAlexandersLook3D + HorseTalesPrairieCloverLook3D + GeometryKit (incl. CompassPlant/RattlesnakeMaster)
- pbx A454–A455; **634** insertions; stills v3pf / v3pg

## Batch 248 — CompassPlant + RattlesnakeMaster (tip `f539223f`)
- HorseTalesCompassPlantLook3D + HorseTalesRattlesnakeMasterLook3D
- pbx A456–A457; **320** insertions; stills v3ph / v3pi
- Next densify stream: Leadplant / Pasqueflower / PrairieSmoke / BluestemTuft

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ox-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ox-beebalm-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oy-ironweed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3oz-turtlehead-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pa-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pa-monkeyflower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pb-culversroot-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pc-boneset-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pd-jewelweed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pe-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pe-milkweedpod-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pf-goldenalexanders-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pg-prairieclover-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ph-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ph-compassplant-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pi-rattlesnakemaster-board.jpg`

## Batch 249 — Leadplant + Pasqueflower (tip `78f6ba74`)
- HorseTalesLeadplantLook3D + HorseTalesPasqueflowerLook3D + GeometryKit (incl. PrairieSmoke/BluestemTuft)
- pbx A458–A459; **634** insertions; stills v3pj / v3pk

## Batch 250 — PrairieSmoke + BluestemTuft (tip `4355be8c`)
- HorseTalesPrairieSmokeLook3D + HorseTalesBluestemTuftLook3D
- pbx A460–A461; **320** insertions; stills v3pl / v3pm

## Batch 251 — IndigoBush + Spiderwort (tip `0d965c70`)
- HorseTalesIndigoBushLook3D + HorseTalesSpiderwortLook3D + GeometryKit (incl. ShootingStar/WildBergamot)
- prefix htSpd (avoid SpiderWeb htSpw); pbx A462–A463; **634** insertions; stills v3pn / v3po

## Batch 252 — ShootingStar + WildBergamot (tip `19d8e554`)
- HorseTalesShootingStarLook3D + HorseTalesWildBergamotLook3D
- pbx A464–A465; **320** insertions; stills v3pp / v3pq

## Batch 253 — Switchgrass + Dropseed (tip `5aa87074`)
- HorseTalesSwitchgrassLook3D + HorseTalesDropseedLook3D + GeometryKit (incl. SideOats/LittleBluestem)
- pbx A466–A467; **634** insertions; stills v3pr / v3ps

## Batch 254 — SideOats + LittleBluestem (tip `ba3933f4`)
- HorseTalesSideOatsLook3D + HorseTalesLittleBluestemLook3D
- pbx A468–A469; **320** insertions; stills v3pt / v3pu
- Next densify stream: IndianGrass / BigBluestem / ConeflowerSpike / PrairieDock

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pj-leadplant-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pk-pasqueflower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pl-prairiesmoke-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pm-bluestemtuft-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pn-indigobush-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3po-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3po-spiderwort-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pp-shootingstar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pq-wildbergamot-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pr-switchgrass-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ps-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ps-dropseed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pt-sideoats-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pu-littlebluestem-board.jpg`

## Batch 255 — IndianGrass + BigBluestem (tip `b6709d9b`)
- HorseTalesIndianGrassLook3D + HorseTalesBigBluestemLook3D + GeometryKit (incl. ConeflowerSpike/PrairieDock)
- pbx A470–A471; **634** insertions; stills v3pv / v3pw

## Batch 256 — ConeflowerSpike + PrairieDock (tip `f4c7cc52`)
- HorseTalesConeflowerSpikeLook3D + HorseTalesPrairieDockLook3D
- pbx A472–A473; **320** insertions; stills v3px / v3py

## Batch 257 — CupPlant + Rosinweed (tip `018ee073`)
- HorseTalesCupPlantLook3D + HorseTalesRosinweedLook3D + GeometryKit (incl. BaptisiaSpike/NewEnglandAster)
- prefix htCpl (avoid htCup); pbx A474–A475; **634** insertions; stills v3pz / v3qa

## Batch 258 — BaptisiaSpike + NewEnglandAster (tip `5e06faac`)
- HorseTalesBaptisiaSpikeLook3D + HorseTalesNewEnglandAsterLook3D
- pbx A476–A477; **320** insertions; stills v3qb / v3qc
- Next densify stream: SilphiumDisk / FalseIndigo / AniseHyssop / MountainMint

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pv-indiangrass-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pw-bigbluestem-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3px-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3px-coneflowerspike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3py-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3py-prairiedock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3pz-cupplant-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qa-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qa-rosinweed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qb-baptisiaspike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qc-newenglandaster-board.jpg`

## Batch 259 — SilphiumDisk + FalseIndigo (tip `65699a53`)
- HorseTalesSilphiumDiskLook3D + HorseTalesFalseIndigoLook3D + GeometryKit (incl. AniseHyssop/MountainMint)
- pbx A478–A479; **634** insertions; stills v3qd / v3qe

## Batch 260 — AniseHyssop + MountainMint (tip `7500ee23`)
- HorseTalesAniseHyssopLook3D + HorseTalesMountainMintLook3D
- pbx A480–A481; **320** insertions; stills v3qf / v3qg

## Batch 261 — MeadowRue + CulversSpike (tip `3caca8a4`)
- HorseTalesMeadowRueLook3D + HorseTalesCulversSpikeLook3D + GeometryKit (incl. ObedientPlant/BlueVervain)
- pbx A482–A483; **634** insertions; stills v3qh / v3qi

## Batch 262 — ObedientPlant + BlueVervain (tip `3e59a953`)
- HorseTalesObedientPlantLook3D + HorseTalesBlueVervainLook3D
- pbx A484–A485; **320** insertions; stills v3qj / v3qk
- Next densify stream: TurtleSpike / CardinaMint / SwampMilkweed / JoePyeSpire

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qd-silphiumdisk-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qe-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qe-falseindigo-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qf-anisehyssop-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qg-mountainmint-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qh-meadowrue-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qi-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qi-culversspike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qj-obedientplant-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qk-bluevervain-board.jpg`

## Batch 263 — TurtleSpike + SwampMilkweed (tip `34bf6c4e`)
- HorseTalesTurtleSpikeLook3D + HorseTalesSwampMilkweedLook3D + GeometryKit (incl. CardinalMint/JoePyeSpire)
- pbx A486–A487; **634** insertions; stills v3ql / v3qm

## Batch 264 — CardinalMint + JoePyeSpire (tip `7301ae36`)
- HorseTalesCardinalMintLook3D + HorseTalesJoePyeSpireLook3D
- pbx A488–A489; **320** insertions; stills v3qn / v3qo

## Batch 265 — Mistflower + Thoroughwort (tip `25058d17`)
- HorseTalesMistflowerLook3D + HorseTalesThoroughwortLook3D + GeometryKit (incl. SoftRush/SoftSedge)
- pbx A490–A491; **634** insertions; stills v3qp / v3qq

## Batch 266 — SoftRush + SoftSedge (tip `2e104123`)
- HorseTalesSoftRushLook3D + HorseTalesSoftSedgeLook3D
- pbx A492–A493; **320** insertions; stills v3qr / v3qs
- Next densify stream: SoftCattail / SoftFern / SoftLichen / IronweedSpike

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ql-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ql-turtlespike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qm-swampmilkweed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qn-cardinalmint-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qo-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qo-joepyespire-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qp-mistflower-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qq-thoroughwort-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qr-softrush-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qs-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qs-softsedge-board.jpg`

## Batch 267 — SoftCattail + SoftFern (tip `588a66ab`)
- HorseTalesSoftCattailLook3D + HorseTalesSoftFernLook3D + GeometryKit (incl. SoftLichen/IronweedSpike)
- pbx A494–A495; **634** insertions; stills v3qt / v3qu

## Batch 268 — SoftLichen + IronweedSpike (tip `e60f91c0`)
- HorseTalesSoftLichenLook3D + HorseTalesIronweedSpikeLook3D
- pbx A496–A497; **320** insertions; stills v3qv / v3qw

## Batch 269 — SoftReed + SoftWillow (tip `33b4b4bb`)
- HorseTalesSoftReedLook3D + HorseTalesSoftWillowLook3D + GeometryKit (incl. SoftBirch/SoftMaple)
- pbx A498–A499; **634** insertions; stills v3qx / v3qy

## Batch 270 — SoftBirch + SoftMaple (tip `a384629e`)
- HorseTalesSoftBirchLook3D + HorseTalesSoftMapleLook3D
- pbx A500–A501; **320** insertions; stills v3qz / v3ra
- Next densify stream: SoftOak / SoftPine / SoftCedar / SoftElm

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qt-softcattail-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qu-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qu-softfern-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qv-softlichen-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qw-ironweedspike-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qx-softreed-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qy-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qy-softwillow-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qz-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3qz-softbirch-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ra-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ra-softmaple-board.jpg`

## Batch 271 — SoftOak + SoftPine (tip `9776767d`)
- HorseTalesSoftOakLook3D + HorseTalesSoftPineLook3D + GeometryKit (incl. SoftCedar/SoftElm)
- pbx A502–A503; **632** insertions; stills v3rb / v3rc

## Batch 272 — SoftCedar + SoftElm (tip `fdcbf930`)
- HorseTalesSoftCedarLook3D + HorseTalesSoftElmLook3D
- pbx A504–A505; **320** insertions; stills v3rd / v3re

## Batch 273 — SoftHickory + SoftSycamore (tip `6c9144aa`)
- HorseTalesSoftHickoryLook3D + HorseTalesSoftSycamoreLook3D + GeometryKit (incl. SoftBeech/SoftAspen)
- pbx A506–A507; **632** insertions; stills v3rf / v3rg

## Batch 274 — SoftBeech + SoftAspen (tip `deca9ccf`)
- HorseTalesSoftBeechLook3D + HorseTalesSoftAspenLook3D
- pbx A508–A509; **320** insertions; stills v3rh / v3ri

## Batch 275 — SoftPoplar + SoftSpruce (tip `650cefa0`)
- HorseTalesSoftPoplarLook3D + HorseTalesSoftSpruceLook3D + GeometryKit (incl. SoftFir/SoftHemlock)
- pbx A510–A511; **633** insertions; stills v3rj / v3rk

## Batch 276 — SoftFir + SoftHemlock (tip `446b8c84`)
- HorseTalesSoftFirLook3D + HorseTalesSoftHemlockLook3D
- pbx A512–A513; **320** insertions; stills v3rl / v3rm

## Batch 277 — SoftWalnut + SoftChestnut (tip `947d7fb4`)
- HorseTalesSoftWalnutLook3D + HorseTalesSoftChestnutLook3D + GeometryKit (incl. SoftDogwood/SoftRedbud)
- pbx A514–A515; **633** insertions; stills v3rn / v3ro

## Batch 278 — SoftDogwood + SoftRedbud (tip `64fbd5c6`)
- HorseTalesSoftDogwoodLook3D + HorseTalesSoftRedbudLook3D
- pbx A516–A517; **320** insertions; stills v3rp / v3rq
- Next densify stream: SoftMagnolia / SoftServiceberry / SoftHawthorn / SoftCrabapple

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rb-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rb-softoak-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rc-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rc-softpine-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rd-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rd-softcedar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3re-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3re-softelm-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rf-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rf-softhickory-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rg-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rg-softsycamore-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rh-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rh-softbeech-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ri-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ri-softaspen-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rj-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rj-softpoplar-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rk-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rk-softspruce-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rl-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rl-softfir-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rm-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rm-softhemlock-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rn-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rn-softwalnut-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ro-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ro-softchestnut-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rp-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rp-softdogwood-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rq-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rq-softredbud-board.jpg`

## Batch 279 — SoftMagnolia + SoftServiceberry (tip `d42b98ef`)
- HorseTalesSoftMagnoliaLook3D + HorseTalesSoftServiceberryLook3D + GeometryKit (incl. SoftHawthorn/SoftCrabapple)
- pbx A518–A519; **633** insertions; stills v3rr / v3rs

## Batch 280 — SoftHawthorn + SoftCrabapple (tip `cdf4eea2`)
- HorseTalesSoftHawthornLook3D + HorseTalesSoftCrabappleLook3D
- pbx A520–A521; **320** insertions; stills v3rt / v3ru

## Batch 281 — SoftCherry + SoftPlum (tip `7e6152ba`)
- HorseTalesSoftCherryLook3D + HorseTalesSoftPlumLook3D + GeometryKit (incl. SoftPeach/SoftApricot)
- pbx A522–A523; **633** insertions; stills v3rv / v3rw

## Batch 282 — SoftPeach + SoftApricot (tip `6970f85a`)
- HorseTalesSoftPeachLook3D + HorseTalesSoftApricotLook3D
- pbx A524–A525; **320** insertions; stills v3rx / v3ry
- Next densify stream: SoftLilac / SoftForsythiaBush / SoftHydrangea / SoftAzalea

- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rr-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rr-softmagnolia-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rs-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rs-softserviceberry-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rt-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rt-softhawthorn-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ru-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ru-softcrabapple-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rv-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rv-softcherry-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rw-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rw-softplum-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rx-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3rx-softpeach-board.jpg`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ry-pasture-scenekit.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/concept-art/ht-ios3d-look-v3ry-softapricot-board.jpg`

## Batch 283 — SoftLilac + SoftForsythiaBush (tip `dbcf9f75`)
- HorseTalesSoftLilacLook3D (htSlk) + SoftForsythiaBushLook3D + GeometryKit (incl. SoftHydrangea/SoftAzalea)
- pbx A526–A527; **633** insertions; stills v3rz / v3sa

## Batch 284 — SoftHydrangea + SoftAzalea (tip `0f99a002`)
- HorseTalesSoftHydrangeaLook3D + HorseTalesSoftAzaleaLook3D
- pbx A528–A529; **320** insertions; stills v3sb / v3sc

## Batch 285 — SoftCamellia + SoftRhododendron (tip `7b5c2afb`)
- HorseTalesSoftCamelliaLook3D + HorseTalesSoftRhododendronLook3D + GeometryKit (incl. SoftOleander/SoftGardeniaBush)
- pbx A530–A531; **633** insertions; stills v3sd / v3se

## Batch 286 — SoftOleander + SoftGardeniaBush (tip `de8443c6`)
- HorseTalesSoftOleanderLook3D + HorseTalesSoftGardeniaBushLook3D
- pbx A532–A533; **320** insertions; stills v3sf / v3sg
- Next densify stream: SoftBoxwood / SoftYew / SoftHolly / SoftJuniper


## Batch 287 — SoftBoxwood + SoftYew (tip `15a3be2b`)
- HorseTalesSoftBoxwoodLook3D + SoftYewLook3D + GeometryKit (incl. SoftHolly/SoftJuniper)
- pbx A534–A535; **633** insertions; stills v3sh / v3si

## Batch 288 — SoftHolly + SoftJuniper (tip `b85ecdaf`)
- HorseTalesSoftHollyLook3D (htSly) + SoftJuniperLook3D
- pbx A536–A537; **320** insertions; stills v3sj / v3sk

## Batch 289 — SoftPrivet + SoftLaurel (tip `a6304eec`)
- HorseTalesSoftPrivetLook3D + SoftLaurelLook3D + GeometryKit (incl. SoftMyrtle/SoftIvyBush)
- pbx A538–A539; **633** insertions; stills v3sl / v3sm

## Batch 290 — SoftMyrtle + SoftIvyBush (tip `0e7095f1`)
- HorseTalesSoftMyrtleLook3D + SoftIvyBushLook3D
- pbx A540–A541; **320** insertions; stills v3sn / v3so
- Next densify stream: SoftArborvitae / SoftEuonymus / SoftSpirea / SoftWeigela


## Batch 291 — SoftArborvitae + SoftEuonymus (tip `b2b3a73a`)
- HorseTalesSoftArborvitaeLook3D + SoftEuonymusLook3D + GeometryKit (incl. SoftSpirea/SoftWeigela)
- pbx A542–A543; **628** insertions; stills v3sp / v3sq

## Batch 292 — SoftSpirea + SoftWeigela (tip `71c3d9c0`)
- HorseTalesSoftSpireaLook3D + SoftWeigelaLook3D (htWgl)
- pbx A544–A545; **320** insertions; stills v3sr / v3ss

## Batch 293 — SoftViburnum + SoftBarberry (tip `1f91923d`)
- HorseTalesSoftViburnumLook3D + SoftBarberryLook3D + GeometryKit (incl. SoftCotoneaster/SoftFirethorn)
- pbx A546–A547; **632** insertions; stills v3st / v3su

## Batch 294 — SoftCotoneaster + SoftFirethorn (tip `fce953f0`)
- HorseTalesSoftCotoneasterLook3D (htCtn) + SoftFirethornLook3D
- pbx A548–A549; **320** insertions; stills v3sv / v3sw
- Next densify stream: SoftHeather / SoftLavenderBush / SoftRosemary / SoftThymeBush


## Batch 295 — SoftHeather + SoftLavenderBush (tip `b80a03f2`)
- HorseTalesSoftHeatherLook3D (htHth) + SoftLavenderBushLook3D + GeometryKit (incl. SoftRosemary/SoftThymeBush)
- pbx A550–A551; **633** insertions; stills v3sx / v3sy

## Batch 296 — SoftRosemary + SoftThymeBush (tip `7efce392`)
- HorseTalesSoftRosemaryLook3D + SoftThymeBushLook3D
- pbx A552–A553; **320** insertions; stills v3sz / v3ta

## Batch 297 — SoftSageBush + SoftOregano (tip `1f924d20`)
- HorseTalesSoftSageBushLook3D + SoftOreganoLook3D (htOre) + GeometryKit (incl. SoftBasil/SoftMintBush)
- pbx A554–A555; **633** insertions; stills v3tb / v3tc

## Batch 298 — SoftBasil + SoftMintBush (tip `a0e839d1`)
- HorseTalesSoftBasilLook3D + SoftMintBushLook3D
- pbx A556–A557; **320** insertions; stills v3td / v3te
- Next densify stream: SoftChive / SoftParsley / SoftDill / SoftCilantro


## Batch 299 — SoftChive + SoftParsley (tip `7fa0b8df`)
- HorseTalesSoftChiveLook3D (htChv) + SoftParsleyLook3D (htPrs) + GeometryKit (incl. SoftDill/SoftCilantro)
- pbx A558–A559; **633** insertions; stills v3tf / v3tg

## Batch 300 — SoftDill + SoftCilantro (tip `ce76bdf0`)
- HorseTalesSoftDillLook3D + SoftCilantroLook3D
- pbx A560–A561; **320** insertions; stills v3th / v3ti

## Batch 301 — SoftTarragon + SoftMarjoram (tip `657db280`)
- HorseTalesSoftTarragonLook3D (htTrg) + SoftMarjoramLook3D + GeometryKit (incl. SoftBayLeaf/SoftFennel)
- pbx A562–A563; **633** insertions; stills v3tj / v3tk

## Batch 302 — SoftBayLeaf + SoftFennel (tip `43329597`)
- HorseTalesSoftBayLeafLook3D + SoftFennelLook3D
- pbx A564–A565; **320** insertions; stills v3tl / v3tm
- Next densify stream: SoftSorrel / SoftChervil / SoftLovage / SoftBorage


## Batch 303 — SoftSorrel + SoftChervil (tip `f53f231a`)
- HorseTalesSoftSorrelLook3D + SoftChervilLook3D + GeometryKit (incl. SoftLovage/SoftBorage)
- pbx A566–A567; **633** insertions; stills v3tn / v3to

## Batch 304 — SoftLovage + SoftBorage (tip `1d037a62`)
- HorseTalesSoftLovageLook3D + SoftBorageLook3D
- pbx A568–A569; **320** insertions; stills v3tp / v3tq

## Batch 305 — SoftLemonBalm + SoftCatnip (tip `19fd3ec4`)
- HorseTalesSoftLemonBalmLook3D (htLbm) + SoftCatnipLook3D (htCnp) + GeometryKit (incl. SoftAnise/SoftCaraway)
- pbx A570–A571; **633** insertions; stills v3tr / v3ts

## Batch 306 — SoftAnise + SoftCaraway (tip `c741450a`)
- HorseTalesSoftAniseLook3D (htAni) + SoftCarawayLook3D
- pbx A572–A573; **320** insertions; stills v3tt / v3tu
- Next densify stream: SoftCumin / SoftCorianderSeed / SoftMustard / SoftSesame


## Batch 307 — SoftCumin + SoftCorianderSeed (tip `5aa3f8b1`)
- HorseTalesSoftCuminLook3D (htCum) + SoftCorianderSeedLook3D + GeometryKit (incl. SoftMustard/SoftSesame)
- pbx A574–A575; **633** insertions; stills v3tv / v3tw

## Batch 308 — SoftMustard + SoftSesame (tip `3cf6a853`)
- HorseTalesSoftMustardLook3D (htMst) + SoftSesameLook3D
- pbx A576–A577; **320** insertions; stills v3tx / v3ty

## Batch 309 — SoftFlax + SoftSunflowerSeed (tip `ee8e2b49`)
- HorseTalesSoftFlaxLook3D + SoftSunflowerSeedLook3D + GeometryKit (incl. SoftPoppySeed/SoftNigella)
- pbx A578–A579; **633** insertions; stills v3tz / v3ua

## Batch 310 — SoftPoppySeed + SoftNigella (tip `43eb1a79`)
- HorseTalesSoftPoppySeedLook3D + SoftNigellaLook3D
- pbx A580–A581; **320** insertions; stills v3ub / v3uc
- Next densify stream: SoftQuinoa / SoftAmaranth / SoftBuckwheat / SoftMillet


## Batch 311 — SoftQuinoa + SoftAmaranth (tip `8d409a77`)
- HorseTalesSoftQuinoaLook3D + SoftAmaranthLook3D + GeometryKit (incl. SoftBuckwheat/SoftMillet)
- pbx A582–A583; **633** insertions; stills v3ud / v3ue

## Batch 312 — SoftBuckwheat + SoftMillet (tip `c7faa743`)
- HorseTalesSoftBuckwheatLook3D + SoftMilletLook3D
- pbx A584–A585; **320** insertions; stills v3uf / v3ug

## Batch 313 — SoftBarley + SoftOats (tip `5f574396`)
- HorseTalesSoftBarleyLook3D + SoftOatsLook3D + GeometryKit (incl. SoftRye/SoftSorghum)
- pbx A586–A587; **633** insertions; stills v3uh / v3ui

## Batch 314 — SoftRye + SoftSorghum (tip `fb74d440`)
- HorseTalesSoftRyeLook3D + SoftSorghumLook3D (htSrg)
- pbx A588–A589; **320** insertions; stills v3uj / v3uk
- Next densify stream: SoftWheat / SoftCornSilk / SoftRicePaddy / SoftTeff


## Batch 315 — SoftWheat + SoftCornSilk (tip `3e90590e`)
- HorseTalesSoftWheatLook3D + SoftCornSilkLook3D (htCsk) + GeometryKit (incl. SoftRicePaddy/SoftTeff)
- pbx A590–A591; **633** insertions; stills v3ul / v3um

## Batch 316 — SoftRicePaddy + SoftTeff (tip `d93e46a5`)
- HorseTalesSoftRicePaddyLook3D + SoftTeffLook3D
- pbx A592–A593; **320** insertions; stills v3un / v3uo

## Batch 317 — SoftSpelt + SoftFarro (tip `774017d4`)
- HorseTalesSoftSpeltLook3D + SoftFarroLook3D (htSfo) + GeometryKit SoftSpelt–SoftFarro
- pbx A594–A595; **474** insertions; stills v3up / v3uq

## Batch 318 — SoftEmmer + SoftTriticale (tip `e14f217d`)
- HorseTalesSoftEmmerLook3D + SoftTriticaleLook3D (htTrc) + GeometryKit SoftEmmer–SoftTriticale
- pbx A596–A597; **476** insertions; stills v3ur / v3us
- Next densify stream: SoftLentil / SoftChickpea / SoftPeaPod / SoftBeanRow


## Batch 319 — SoftLentil + SoftChickpea (tip `7bdcb1e5`)
- HorseTalesSoftLentilLook3D + SoftChickpeaLook3D + GeometryKit (incl. SoftPeaPod/SoftBeanRow)
- pbx A598–A599; **633** insertions; stills v3ut / v3uu

## Batch 320 — SoftPeaPod + SoftBeanRow (tip `ff8fa0cf`)
- HorseTalesSoftPeaPodLook3D (htPpd) + SoftBeanRowLook3D
- pbx A600–A601; **320** insertions; stills v3uv / v3uw

## Batch 321 — SoftSoybean + SoftKidneyBean (tip `70cbb35f`)
- HorseTalesSoftSoybeanLook3D + SoftKidneyBeanLook3D + GeometryKit (incl. SoftBlackBean/SoftPintoBean)
- pbx A602–A603; **633** insertions; stills v3ux / v3uy

## Batch 322 — SoftBlackBean + SoftPintoBean (tip `89a6317f`)
- HorseTalesSoftBlackBeanLook3D + SoftPintoBeanLook3D (htPnt)
- pbx A604–A605; **332** insertions; stills v3uz / v3va
- Next densify stream: SoftFava / SoftLima / SoftMung / SoftAdzuki


## Batch 323 — SoftFava + SoftLima (tip `f7e3596d`)
- HorseTalesSoftFavaLook3D + SoftLimaLook3D (htLim) + GeometryKit (incl. SoftMung/SoftAdzuki)
- pbx A606–A607; **633** insertions; stills v3vb / v3vc

## Batch 324 — SoftMung + SoftAdzuki (tip `9fb0ee6b`)
- HorseTalesSoftMungLook3D + SoftAdzukiLook3D (htAdz)
- pbx A608–A609; **320** insertions; stills v3vd / v3ve

## Batch 325 — SoftNavyBean + SoftGarbanzo (tip `ec3fdd79`)
- HorseTalesSoftNavyBeanLook3D + SoftGarbanzoLook3D + GeometryKit (incl. SoftEdamame/SoftCowpea)
- pbx A610–A611; **633** insertions; stills v3vf / v3vg

## Batch 326 — SoftEdamame + SoftCowpea (tip `9c8db895`)
- HorseTalesSoftEdamameLook3D + SoftCowpeaLook3D (htCwp)
- pbx A612–A613; **320** insertions; stills v3vh / v3vi
- Next densify stream: SoftPumpkinSeed / SoftSquashBlossom / SoftZucchini / SoftCucumber

## Batches 327–330 (SoftPumpkinSeed → SoftAcornSquash)

- Tip: `17d44cd5` (batch330 SoftGourd+SoftAcornSquash)
- 327 SoftPumpkinSeed+SoftSquashBlossom (htPks/htSsq) + GeometryKit SoftPumpkinSeed–SoftCucumber · pbx A614–A615 · 633
- 328 SoftZucchini+SoftCucumber · pbx A616–A617 · 320
- 329 SoftMelon+SoftWatermelon (htMel/htSwm) + GeometryKit SoftMelon–SoftAcornSquash · pbx A618–A619 · 633
- 330 SoftGourd+SoftAcornSquash (htGrd/htAcs) · pbx A620–A621 · 320
- Stills: v3vj–v3vm (honest ios3d/Models boards)
- Next free: SoftButternut / SoftSpaghettiSquash / SoftPattypan / SoftDelicata (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 331–334 (SoftButternut → SoftTurban)

- Tip: `79190dc1` (batch334 SoftCarnival+SoftTurban)
- 331 SoftButternut+SoftSpaghettiSquash (htBtn/htSgs) + GeometryKit SoftButternut–SoftDelicata · pbx A622–A623 · 635
- 332 SoftPattypan+SoftDelicata (htPtp/htSdl) · pbx A624–A625 · 322
- 333 SoftKabocha+SoftHubbard (htKbc/htShb) + GeometryKit SoftKabocha–SoftTurban · pbx A626–A627 · 635
- 334 SoftCarnival+SoftTurban (htCrn/htTrb) · pbx A628–A629 · 322
- Stills: v3vn–v3vq (honest ios3d/Models boards)
- Next free: SoftPepper / SoftBellPepper / SoftJalapeno / SoftPoblano (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 335–342 (SoftPepper → SoftArtichoke)

- Tip: `3045651e` (batch342 SoftAsparagus+SoftArtichoke)
- 335 SoftPepper+SoftBellPepper (htPpr/htBlp) + GeometryKit SoftPepper–SoftPoblano · pbx A630–A631 · 633
- 336 SoftJalapeno+SoftPoblano (htJal/htPob) · pbx A632–A633 · 320
- 337 SoftSerrano+SoftAnaheim (htSer/htAnh) + GeometryKit SoftSerrano–SoftCayenne · pbx A634–A635 · 633
- 338 SoftHabanero+SoftCayenne (htHab/htCay) · pbx A636–A637 · 320
- 339 SoftTomato+SoftCherryTomato (htTmt/htCtm) + GeometryKit SoftTomato–SoftHeirloom · pbx A638–A639 · 633
- 340 SoftRoma+SoftHeirloom (htRom/htHrl) · pbx A640–A641 · 320
- 341 SoftOkra+SoftEggplant (htOkr/htEgp) + GeometryKit SoftOkra–SoftArtichoke · pbx A642–A643 · 633
- 342 SoftAsparagus+SoftArtichoke (htAsg/htArt) · pbx A644–A645 · 320
- Stills: v3vr–v3vy (honest ios3d/Models boards)
- Next free: SoftBroccoli / SoftCauliflower / SoftBrussels / SoftKale (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 343–350 (SoftBroccoli → SoftSorrelLeaf)

- Tip: `4b00f5cf` (batch350 SoftMache+SoftSorrelLeaf)
- 343 SoftBroccoli+SoftCauliflower (htBrc/htScf) + GeometryKit SoftBroccoli–SoftKale · pbx A646–A647 · 633
- 344 SoftBrussels+SoftKale (htBrs/htKal) · pbx A648–A649 · 320
- 345 SoftCabbage+SoftCollard (htCbg/htCol) + GeometryKit SoftCabbage–SoftNapa · pbx A650–A651 · 633
- 346 SoftBokChoy+SoftNapa (htBok/htSnp) · pbx A652–A653 · 320
- 347 SoftSpinach+SoftChard (htSnc/htChd) + GeometryKit SoftSpinach–SoftEndive · pbx A654–A655 · 666 (+ Soft* braces fix)
- 348 SoftArugula+SoftEndive (htArg/htEnd) · pbx A656–A657 · 320
- 349 SoftRadicchio+SoftWatercress (htRdc/htWcr) + GeometryKit SoftRadicchio–SoftSorrelLeaf · pbx A658–A659 · 633
- 350 SoftMache+SoftSorrelLeaf (htMch/htSsl) · pbx A660–A661 · 320
- Stills: v3vz–v3wg (honest ios3d/Models boards)
- Next free: SoftBeet / SoftTurnip / SoftParsnip / SoftRutabaga (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 351–358 (SoftBeet → SoftCelery)

- Tip: `1acdeb71` (batch358 SoftFennelBulb+SoftCelery)
- 351 SoftBeet+SoftTurnip (htBet/htTrn) + GeometryKit SoftBeet–SoftRutabaga · pbx A662–A663 · 633
- 352 SoftParsnip+SoftRutabaga (htPsp/htRtb) · pbx A664–A665 · 320
- 353 SoftCarrot+SoftDaikon (htCrt/htSdk) + GeometryKit SoftCarrot–SoftSalsify · pbx A666–A667 · 633
- 354 SoftHorseradish+SoftSalsify (htHrs/htSlf) · pbx A668–A669 · 320
- 355 SoftOnion+SoftShallot (htSon/htShl) + GeometryKit SoftOnion–SoftGarlic · pbx A670–A671 · 633
- 356 SoftLeek+SoftGarlic (htLek/htSga) · pbx A672–A673 · 320
- 357 SoftScallion+SoftChiveStem (htScl/htChs) + GeometryKit SoftScallion–SoftCelery · pbx A674–A675 · 633
- 358 SoftFennelBulb+SoftCelery (htFnb/htSce) · pbx A676–A677 · 320
- Stills: v3wh–v3wo (honest ios3d/Models boards)
- Next free: SoftPotato / SoftSweetPotato / SoftYam / SoftCassava (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 359–366 (SoftPotato → SoftLathyrus)

- Tip: `257e77c7` (batch366 SoftCowVetch+SoftLathyrus)
- 359 SoftPotato+SoftSweetPotato (htPto/htSwp) + GeometryKit SoftPotato–SoftCassava · pbx A678–A679 · 633
- 360 SoftYam+SoftCassava (htYam/htCsv) · pbx A680–A681 · 320
- 361 SoftTaro+SoftYuca (htTao/htYuc) + GeometryKit SoftTaro–SoftJicama · pbx A682–A683 · 633
- 362 SoftJerusalem+SoftJicama (htJrs/htJic) · pbx A684–A685 · 320
- 363 SoftPea+SoftSnapPea (htPae/htSnq) + GeometryKit SoftPea–SoftChickling · pbx A686–A687 · 633
- 364 SoftSnowPea+SoftChickling (htSnw/htClk) · pbx A688–A689 · 320
- 365 SoftFavaPod+SoftSugarPea (htFpd/htSgp) + GeometryKit SoftFavaPod–SoftLathyrus · pbx A690–A691 · 633
- 366 SoftCowVetch+SoftLathyrus (htCvt/htLth) · pbx A692–A693 · 320
- Stills: v3wp–v3ww (honest ios3d/Models boards)
- Next free: SoftCorn / SoftSweetCorn / SoftPopcorn / SoftMaize (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 367–370 (SoftCorn → SoftFreekeh)

- Tip: `de623942` (batch370 SoftEinkorn+SoftFreekeh)
- 367 SoftCorn+SoftSweetCorn (htCnz/htSwc) + GeometryKit SoftCorn–SoftMaize · pbx A694–A695 · 633
- 368 SoftPopcorn+SoftMaize (htPcn/htMaz) · pbx A696–A697 · 320
- 369 SoftOat+SoftMilletGrain (htOaa/htMlg) + GeometryKit SoftOat–SoftFreekeh · pbx A698–A699 · 633
- 370 SoftEinkorn+SoftFreekeh (htEin/htFrk) · pbx A700–A701 · 320
- Stills: v3wx–v3xa (honest ios3d/Models boards)
- Next free: SoftSesame / SoftFlaxSeed / SoftSunflowerSeed / SoftChia (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 371–378 (SoftFlaxSeed → SoftTurmeric)

- Tip: `f73d781c` (batch378 SoftSaffron+SoftTurmeric)
- 371 SoftFlaxSeed+SoftChia (htFlx/htCia) + GeometryKit SoftFlaxSeed–SoftPumpkinKernel · pbx A702–A703 · 633
- 372 SoftHempSeed+SoftPumpkinKernel (htHmp/htPkn) · pbx A704–A705 · 320
- 373 SoftNigellaSeed+SoftCarawaySeed (htNgs/htCws) + GeometryKit SoftNigellaSeed–SoftFennelSeed · pbx A706–A707 · 633
- 374 SoftCuminSeed+SoftFennelSeed (htCms/htFns) · pbx A708–A709 · 320
- 375 SoftAniseSeed+SoftMustardSeed (htAns/htMsd) + GeometryKit SoftAniseSeed–SoftCelerySeed · pbx A710–A711 · 633
- 376 SoftDillSeed+SoftCelerySeed (htDld/htCls) · pbx A712–A713 · 320
- 377 SoftFenugreek+SoftCardamom (htFng/htCdm) + GeometryKit SoftFenugreek–SoftTurmeric · pbx A714–A715 · 633
- 378 SoftSaffron+SoftTurmeric (htSaf/htTrm) · pbx A716–A717 · 320
- Stills: v3xb–v3xi (honest ios3d/Models boards)
- Next free: SoftGinger / SoftGalangal / SoftWasabi / SoftHorseradishRoot (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 379–382 (SoftGinger → SoftTaroRoot)

- Tip: `c6bf2175` (batch382 SoftArrowroot+SoftTaroRoot)
- 379 SoftGinger+SoftGalangal + GeometryKit SoftGinger–SoftHorseradishRoot · pbx A718–A719 · 633
- 380 SoftWasabi+SoftHorseradishRoot (htSwa) · pbx A720–A721 · 320
- 381 SoftTurmericRoot+SoftLotusRoot + GeometryKit SoftTurmericRoot–SoftTaroRoot · pbx A722–A723 · 633
- 382 SoftArrowroot+SoftTaroRoot (htTrt) · pbx A724–A725 · 320
- Stills: v3xj–v3xm (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 383–386 (SoftVanilla → SoftSage)

- Tip: `9a7e0528` (batch386 SoftStarAnise+SoftSage)
- 383 SoftVanilla+SoftCinnamon (htSvn/htCin) + GeometryKit SoftVanilla–SoftClove · pbx A726–A727 · 633
- 384 SoftNutmeg+SoftClove (htNtg/htClv) · pbx A728–A729 · 320
- 385 SoftAllspice+SoftMace (htAlp/htMac) + GeometryKit SoftAllspice–SoftSage · pbx A730–A731 · 633
- 386 SoftStarAnise+SoftSage (htStn/htSge) · pbx A732–A733 · 320
- Stills: v3xn–v3xr (honest ios3d/Models boards)
- Next free: SoftRosemary / SoftThyme / SoftLavender / SoftMint (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 387–390 (SoftThyme → SoftVerbena)

- Tip: `ce2880cd` (batch390 SoftBergamot+SoftVerbena)
- 387 SoftThyme+SoftLavender (htThm/htLvd) + GeometryKit SoftThyme–SoftPeppermint · pbx A734–A735 · 633
- 388 SoftMint+SoftPeppermint (htMnt/htPpm) · pbx A736–A737 · 320
- 389 SoftSpearmint+SoftWintergreen (htSpm/htWgn) + GeometryKit SoftSpearmint–SoftVerbena · pbx A738–A739 · 633
- 390 SoftBergamot+SoftVerbena (htBrg/htVrb) · pbx A740–A741 · 320
- Stills: v3xs–v3xw (honest ios3d/Models boards)
- Next free: SoftStevia / SoftChamomile / SoftYarrow / SoftEchinacea (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 391–394 (SoftStevia → SoftGoldenrod)

- Tip: `2990b7f2` (batch394 SoftBoneset+SoftGoldenrod)
- 391 SoftStevia+SoftChamomile (htStv/htChm) + GeometryKit SoftStevia–SoftEchinacea · pbx A742–A743 · 633
- 392 SoftYarrow+SoftEchinacea (htYrw/htEch) · pbx A744–A745 · 320
- 393 SoftCalendula+SoftFeverfew (htCln/htFvf) + GeometryKit SoftCalendula–SoftGoldenrod · pbx A746–A747 · 633
- 394 SoftBoneset+SoftGoldenrod (htBne/htGnr) · pbx A748–A749 · 320
- Stills: v3xx–v3ya (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 395–398 (SoftJoePye → SoftSkullcap)

- Tip: `442bf9c5` (batch398 SoftComfrey+SoftSkullcap)
- 395 SoftJoePye+SoftMeadowsweet (htJpy/htMsw) + GeometryKit SoftJoePye–SoftMugwort · pbx A750–A751 · 633
- 396 SoftTansy+SoftMugwort (htTns/htMgw) · pbx A752–A753 · 320
- 397 SoftHyssop+SoftSavory (htHsp/htSvr) + GeometryKit SoftHyssop–SoftSkullcap · pbx A754–A755 · 633
- 398 SoftComfrey+SoftSkullcap (htCmf/htSkl) · pbx A756–A757 · 320
- Stills: v3yb–v3yf (honest ios3d/Models boards)
- Next free: SoftSummerSavory / SoftWinterSavory / SoftValerian / SoftMullein (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 399–402 (SoftSummerSavory → SoftNettle)

- Tip: `9fb19579` (batch402 SoftAniseHyssop+SoftNettle)
- 399 SoftSummerSavory+SoftWinterSavory (htSsv/htWsv) + GeometryKit SoftSummerSavory–SoftMullein · pbx A758–A759 · 633
- 400 SoftValerian+SoftMullein (htVln/htMll) · pbx A760–A761 · 320
- 401 SoftLemonVerbena+SoftBeeBalmLeaf (htLvb/htBbl) + GeometryKit SoftLemonVerbena–SoftNettle · pbx A762–A763 · 633
- 402 SoftAniseHyssop+SoftNettle (htAhs/htNtl) · pbx A764–A765 · 320
- Stills: v3yg–v3yj (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 403–406 (SoftPlantain → SoftSelfheal)

- Tip: `2adc0bf9` (batch406 SoftDandelion+SoftSelfheal)
- 403 SoftPlantain+SoftChickweed (htPln/htCkw) + GeometryKit SoftPlantain–SoftDock · pbx A766–A767 · 633
- 404 SoftCleavers+SoftDock (htClr/htDok) · pbx A768–A769 · 320
- 405 SoftYellowDock+SoftBurdock (htYdk/htBrd) + GeometryKit SoftYellowDock–SoftSelfheal · pbx A770–A771 · 633
- 406 SoftDandelion+SoftSelfheal (htDnd/htSfh) · pbx A772–A773 · 320
- Stills: v3yk–v3yo (honest ios3d/Models boards)
- Next free: SoftWoodSorrel / SoftSheepSorrel / SoftPlantainLeaf / SoftCleaversLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 407–410 (SoftWoodSorrel → SoftSheepSorrel)

- Tip: `3e7d1f5e` (batch410 SoftPurslane+SoftSheepSorrel)
- 407 SoftWoodSorrel+SoftPlantainLeaf (htWso/htPll) + GeometryKit SoftWoodSorrel–SoftPigweed · pbx A774–A775 · 633
- 408 SoftLambsquarters+SoftPigweed (htLmq/htPgw) · pbx A776–A777 · 320
- 409 SoftHenbit+SoftDeadnettle (htHnb/htDnt) + GeometryKit SoftHenbit–SoftSheepSorrel · pbx A778–A779 · 633
- 410 SoftPurslane+SoftSheepSorrel (htPur/htSws) · pbx A780–A781 · 320
- Stills: v3yp–v3ys (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 411–414 (SoftGroundsel → SoftThistle)

- Tip: `f4496f67` (batch414 SoftMorningGlory+SoftThistle)
- 411 SoftGroundsel+SoftShepherdPurse (htGnd/htShp) + GeometryKit SoftGroundsel–SoftMustardWeed · pbx A782–A783 · 633
- 412 SoftPeppergrass+SoftMustardWeed (htPpg/htMwd) · pbx A784–A785 · 320
- 413 SoftKnotweed+SoftBindweed (htKnw/htBdw) + GeometryKit SoftKnotweed–SoftThistle · pbx A786–A787 · 633
- 414 SoftMorningGlory+SoftThistle (htMgl/htThl) · pbx A788–A789 · 320
- Stills: v3yt–v3yx (honest ios3d/Models boards)
- Next free: SoftBullThistle / SoftCanadaThistle / SoftSmartweed / SoftSowThistle (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 415–418 (SoftBullThistle → SoftRagweed)

- Tip: `1ff69bf5` (batch418 SoftCocklebur+SoftRagweed)
- 415 SoftBullThistle+SoftCanadaThistle (htBth/htCth) + GeometryKit SoftBullThistle–SoftSowThistle · pbx A790–A791 · 633
- 416 SoftSmartweed+SoftSowThistle (htSmk/htSow) · pbx A792–A793 · 320
- 417 SoftTeasel+SoftBurdockSeed (htTsl/htBsd) + GeometryKit SoftTeasel–SoftRagweed · pbx A794–A795 · 633
- 418 SoftCocklebur+SoftRagweed (htCkb/htRgw) · pbx A796–A797 · 320
- Stills: v3yy–v3zb (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 419–422 (SoftGoldenrodSpike → SoftWildLettuce)

- Tip: `5a173e07` (batch422 SoftChicory+SoftWildLettuce)
- 419 SoftGoldenrodSpike+SoftBonesetSpike (htGsp/htBsp) + GeometryKit SoftGoldenrodSpike–SoftFleabane · pbx A798–A799 · 633
- 420 SoftAster+SoftFleabane (htAst/htFlb) · pbx A800–A801 · 320
- 421 SoftHawkweed+SoftCatsear (htHkw/htCts) + GeometryKit SoftHawkweed–SoftWildLettuce · pbx A802–A803 · 633
- 422 SoftChicory+SoftWildLettuce (htChc/htWlt) · pbx A804–A805 · 320
- Stills: v3zc–v3zg (honest ios3d/Models boards)
- Next free: SoftNewEnglandAster / SoftFrostAster / SoftIronweed / SoftJoePyeWeed (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 423–426 (SoftNewEnglandAster → SoftCalicoAster)

- Tip: `8447cc61` (batch426 SoftSilkyAster+SoftCalicoAster)
- 423 SoftNewEnglandAster+SoftFrostAster (htNen/htFrt) + GeometryKit SoftNewEnglandAster–SoftJoePyeWeed · pbx A806–A807 · 633
- 424 SoftIronweed+SoftJoePyeWeed (htIwd/htJwd) · pbx A808–A809 · 320
- 425 SoftHeathAster+SoftSmoothAster (htHas/htSma) + GeometryKit SoftHeathAster–SoftCalicoAster · pbx A810–A811 · 633
- 426 SoftSilkyAster+SoftCalicoAster (htSik/htCca) · pbx A812–A813 · 320
- Stills: v3zh–v3zk (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 427–430 (SoftBlazingStar → SoftCupPlant)

- Tip: `311cd98f` (batch430 SoftLanceleaf+SoftCupPlant)
- 427 SoftBlazingStar+SoftGayfeather (htBlz/htGay) + GeometryKit SoftBlazingStar–SoftPrairieDock · pbx A814–A815 · 633
- 428 SoftLiatris+SoftPrairieDock (htLia/htPrd) · pbx A816–A817 · 320
- 429 SoftSneezeweed+SoftTickseed (htSnz/htTck) + GeometryKit SoftSneezeweed–SoftCupPlant · pbx A818–A819 · 633
- 430 SoftLanceleaf+SoftCupPlant (htLnc/htCpn) · pbx A820–A821 · 320
- Stills: v3zl–v3zp (honest ios3d/Models boards)
- Next free: SoftRosinweed / SoftCompassPlant / SoftHelenium / SoftCoreopsis (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 431–434 (SoftRosinweed → SoftConeflower)

- Tip: `10a86b0d` (batch434 SoftPalePurple+SoftConeflower)
- 431 SoftRosinweed+SoftCompassPlant (htRnw/htCps) + GeometryKit SoftRosinweed–SoftCoreopsis · pbx A822–A823 · 633
- 432 SoftHelenium+SoftCoreopsis (htHln/htCrp) · pbx A824–A825 · 320
- 433 SoftDenseBlazing+SoftBlackEyed (htDnb/htBey) + GeometryKit SoftDenseBlazing–SoftConeflower · pbx A826–A827 · 633
- 434 SoftPalePurple+SoftConeflower (htPpp/htCfw) · pbx A828–A829 · 320
- Stills: v3zq–v3zt (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 435–438 (SoftPurpleCone → SoftSwampMilkweed)

- Tip: `17bf27ff` (batch438 SoftPrairieSmoke+SoftSwampMilkweed)
- 435 SoftPurpleCone+SoftNarrowleaf (htPvc/htNrl) + GeometryKit SoftPurpleCone–SoftPasqueflower · pbx A830–A831 · 633
- 436 SoftMexicanHat+SoftPasqueflower (htMxh/htPsq) · pbx A832–A833 · 320
- 437 SoftButterflyWeed+SoftCommonMilkweed (htBwd/htCmw) + GeometryKit SoftButterflyWeed–SoftSwampMilkweed · pbx A834–A835 · 633
- 438 SoftPrairieSmoke+SoftSwampMilkweed (htPsu/htSwk) · pbx A836–A837 · 320
- Stills: v3zu–v3zy (honest ios3d/Models boards)
- Next free: SoftLeadplant / SoftIndigoBush / SoftFalseIndigo / SoftBaptisia (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 439–442 (SoftLeadplant → SoftMountainMint)

- Tip: `d80c3c79` (batch442 SoftWildBergamot+SoftMountainMint)
- 439 SoftLeadplant+SoftIndigoBush (htLpl/htInb) + GeometryKit SoftLeadplant–SoftBaptisia · pbx A838–A839 · 633
- 440 SoftFalseIndigo+SoftBaptisia (htFli/htBts) · pbx A840–A841 · 320
- 441 SoftHorsemint+SoftPennyroyal (htHmt/htPny) + GeometryKit SoftHorsemint–SoftMountainMint · pbx A842–A843 · 633
- 442 SoftWildBergamot+SoftMountainMint (htWbm/htMmn) · pbx A844–A845 · 320
- Stills: v3zz–v3aac (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 443–446 (SoftCatnipLeaf → SoftBeeBalm)

- Tip: `cb5cdeb1` (batch446 SoftLobelia+SoftBeeBalm)
- 443 SoftCatnipLeaf+SoftLemonMint (htCnl/htLmn) + GeometryKit SoftCatnipLeaf–SoftMonarda · pbx A846–A847 · 633
- 444 SoftOswego+SoftMonarda (htOsw/htMnd) · pbx A848–A849 · 320
- 445 SoftWildMint+SoftCardinal (htWmn/htCrd) + GeometryKit SoftWildMint–SoftBeeBalm · pbx A850–A851 · 633
- 446 SoftLobelia+SoftBeeBalm (htLob/htBeb) · pbx A852–A853 · 320
- Stills: v3aad–v3aah (honest ios3d/Models boards)
- Next free: SoftCulvers / SoftTurtlehead / SoftSpearmintLeaf / SoftPeppermintLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 447–450 (SoftCulvers → SoftCompassLeaf)

- Tip: `613abdec` (batch450 SoftBonesetLeaf+SoftCompassLeaf)
- 447 SoftCulvers+SoftTurtlehead (htCuv/htTrh) + GeometryKit SoftCulvers–SoftPeppermintLeaf · pbx A854–A855 · 633
- 448 SoftSpearmintLeaf+SoftPeppermintLeaf (htSmf/htPml) · pbx A856–A857 · 320
- 449 SoftIronweedLeaf+SoftRattlesnakeMaster (htIwl/htRtm) + GeometryKit SoftIronweedLeaf–SoftCompassLeaf · pbx A858–A859 · 633
- 450 SoftBonesetLeaf+SoftCompassLeaf (htBnl/htCml) · pbx A860–A861 · 320
- Stills: v3aai–v3aal (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 451–454 (SoftJoePyeLeaf → SoftBlackEyedLeaf)

- Tip: `73af9cab` (batch454 SoftLiatrisLeaf+SoftBlackEyedLeaf)
- 451 SoftJoePyeLeaf+SoftBlazingLeaf (htJpl/htBzl) + GeometryKit SoftJoePyeLeaf–SoftPrairieDockLeaf · pbx A862–A863 · 633
- 452 SoftSilphiumLeaf+SoftPrairieDockLeaf (htSfl/htPdl) · pbx A864–A865 · 320
- 453 SoftRosinweedLeaf+SoftCupPlantLeaf (htRwl/htCpf) + GeometryKit SoftRosinweedLeaf–SoftBlackEyedLeaf · pbx A866–A867 · 633
- 454 SoftLiatrisLeaf+SoftBlackEyedLeaf (htLtl/htByl) · pbx A868–A869 · 320
- Stills: v3aam–v3aaq (honest ios3d/Models boards)
- Next free: SoftHeleniumLeaf / SoftCoreopsisLeaf / SoftTickseedLeaf / SoftDenseBlazingLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 455–458 (SoftHeleniumLeaf → SoftMexicanHatLeaf)

- Tip: `b63689a9` (batch458 SoftSneezeweedLeaf+SoftMexicanHatLeaf)
- 455 SoftHeleniumLeaf+SoftCoreopsisLeaf (htHll/htCql) + GeometryKit SoftHeleniumLeaf–SoftDenseBlazingLeaf · pbx A870–A871 · 633
- 456 SoftTickseedLeaf+SoftDenseBlazingLeaf (htTkl/htDbl) · pbx A872–A873 · 320
- 457 SoftPalePurpleLeaf+SoftConeflowerLeaf (htPpu/htCfe) + GeometryKit SoftPalePurpleLeaf–SoftMexicanHatLeaf · pbx A874–A875 · 633
- 458 SoftSneezeweedLeaf+SoftMexicanHatLeaf (htSzl/htMhl) · pbx A876–A877 · 320
- Stills: v3aar–v3aau (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 459–462 (SoftButterflyWeedLeaf → SoftSwampMilkweedLeaf)

- Tip: `2444a541` (batch462 SoftPrairieSmokeLeaf+SoftSwampMilkweedLeaf)
- 459 SoftButterflyWeedLeaf+SoftPasqueflowerLeaf (htBwl/htPql) + GeometryKit SoftButterflyWeedLeaf–SoftCommonMilkweedLeaf · pbx A878–A879 · 633
- 460 SoftCardinalLeaf+SoftCommonMilkweedLeaf (htCdl/htCmk) · pbx A880–A881 · 320
- 461 SoftNarrowleafLeaf+SoftPurpleConeLeaf (htNll/htPcf) + GeometryKit SoftNarrowleafLeaf–SoftSwampMilkweedLeaf · pbx A882–A883 · 633
- 462 SoftPrairieSmokeLeaf+SoftSwampMilkweedLeaf (htPsf/htSwd) · pbx A884–A885 · 320
- Stills: v3aav–v3aaz (honest ios3d/Models boards)
- Next free: SoftIndigoBushLeaf / SoftLeadplantLeaf / SoftBaptisiaLeaf / SoftFalseIndigoLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 463–466 (SoftIndigoBushLeaf → SoftMountainMintLeaf)

- Tip: `7cf1dc50` (batch466 SoftWildBergamotLeaf+SoftMountainMintLeaf)
- 463 SoftIndigoBushLeaf+SoftLeadplantLeaf (htIbl/htLdl) + GeometryKit SoftIndigoBushLeaf–SoftFalseIndigoLeaf · pbx A886–A887 · 633
- 464 SoftBaptisiaLeaf+SoftFalseIndigoLeaf (htBpl/htFnl) · pbx A888–A889 · 320
- 465 SoftHorsemintLeaf+SoftPennyroyalLeaf (htHml/htPyl) + GeometryKit SoftHorsemintLeaf–SoftMountainMintLeaf · pbx A890–A891 · 633
- 466 SoftWildBergamotLeaf+SoftMountainMintLeaf (htWbl/htMml) · pbx A892–A893 · 320
- Stills: v3aba–v3abd (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 467–470 (SoftCatnipStem → SoftCardinalStem)

- Tip: `54c6e514` (batch470 SoftBeeBalmStem+SoftCardinalStem)
- 467 SoftCatnipStem+SoftLemonMintStem (htCns/htLms) + GeometryKit SoftCatnipStem–SoftMonardaLeaf · pbx A894–A895 · 633
- 468 SoftOswegoLeaf+SoftMonardaLeaf (htOsl/htMdl) · pbx A896–A897 · 320
- 469 SoftWildMintLeaf+SoftLobeliaLeaf (htWml/htLbf) + GeometryKit SoftWildMintLeaf–SoftCardinalStem · pbx A898–A899 · 633
- 470 SoftBeeBalmStem+SoftCardinalStem (htBbe/htCds) · pbx A900–A901 · 320
- Stills: v3abe–v3abi (honest ios3d/Models boards)
- Next free: SoftAniseHyssopLeaf / SoftYarrowLeaf / SoftEchinaceaLeaf / SoftGoldenrodLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 471–474 (SoftAniseHyssopLeaf → SoftBonesetStem)

- Tip: `ffa9b0e8` (batch474 SoftFeverfewLeaf+SoftBonesetStem)
- 471 SoftAniseHyssopLeaf+SoftYarrowLeaf (htAhl/htYwl) + GeometryKit SoftAniseHyssopLeaf–SoftGoldenrodLeaf · pbx A902–A903 · 633
- 472 SoftEchinaceaLeaf+SoftGoldenrodLeaf (htEcl/htGrl) · pbx A904–A905 · 320
- 473 SoftCalendulaLeaf+SoftChamomileLeaf (htCll/htChl) + GeometryKit SoftCalendulaLeaf–SoftBonesetStem · pbx A906–A907 · 633
- 474 SoftFeverfewLeaf+SoftBonesetStem (htFfl/htBss) · pbx A908–A909 · 320
- Stills: v3abj–v3abm (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 475–478 (SoftSteviaLeaf → SoftSkullcapLeaf)

- Tip: `05de8072` (batch478 SoftSavoryLeaf+SoftSkullcapLeaf)
- 475 SoftSteviaLeaf+SoftMugwortLeaf (htStl/htMwt) + GeometryKit SoftSteviaLeaf–SoftComfreyLeaf · pbx A910–A911 · 633
- 476 SoftTansyLeaf+SoftComfreyLeaf (htTnl/htCfy) · pbx A912–A913 · 320
- 477 SoftHyssopLeaf+SoftMeadowsweetLeaf (htHyl/htMws) + GeometryKit SoftHyssopLeaf–SoftSkullcapLeaf · pbx A914–A915 · 633
- 478 SoftSavoryLeaf+SoftSkullcapLeaf (htSvl/htSkp) · pbx A916–A917 · 320
- Stills: v3abn–v3abr (honest ios3d/Models boards)
- Next free: SoftValerianLeaf / SoftNettleLeaf / SoftMulleinLeaf / SoftLemonVerbenaLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 479–482 (SoftValerianLeaf → SoftAniseHyssopStem)

- Tip: `3ef39b83` (batch482 SoftWinterSavoryLeaf+SoftAniseHyssopStem)
- 479 SoftValerianLeaf+SoftNettleLeaf (htVll/htNtf) + GeometryKit SoftValerianLeaf–SoftLemonVerbenaLeaf · pbx A918–A919 · 633
- 480 SoftMulleinLeaf+SoftLemonVerbenaLeaf (htMlf/htLvl) · pbx A920–A921 · 320
- 481 SoftBeeBalmLeafStem+SoftSummerSavoryLeaf (htBls/htSmv) + GeometryKit SoftBeeBalmLeafStem–SoftAniseHyssopStem · pbx A922–A923 · 633
- 482 SoftWinterSavoryLeaf+SoftAniseHyssopStem (htWsl/htAht) · pbx A924–A925 · 320
- Stills: v3abs–v3abv (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 483–486 (SoftSelfhealLeaf → SoftYellowDockLeaf)

- Tip: `b036fd7f` (batch486 SoftBurdockLeaf+SoftYellowDockLeaf)
- 483 SoftSelfhealLeaf+SoftPlantainLeafStem (htSfe/htPls) + GeometryKit SoftSelfhealLeaf–SoftCleaversLeaf · pbx A926–A927 · 633
- 484 SoftChickweedLeaf+SoftCleaversLeaf (htCwd/htClf) · pbx A928–A929 · 320
- 485 SoftDandelionLeaf+SoftDockLeaf (htDll/htDkl) + GeometryKit SoftDandelionLeaf–SoftYellowDockLeaf · pbx A930–A931 · 633
- 486 SoftBurdockLeaf+SoftYellowDockLeaf (htBrl/htYdl) · pbx A932–A933 · 320
- Stills: v3abw–v3aca (honest ios3d/Models boards)
- Next free: SoftWoodSorrelLeaf / SoftSheepSorrelLeaf / SoftPurslaneLeaf / SoftPigweedLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 487–490 (SoftWoodSorrelLeaf → SoftPlantainWeedLeaf)

- Tip: `9b458791` (batch490 SoftDeadnettleLeaf+SoftPlantainWeedLeaf)
- 487 SoftWoodSorrelLeaf+SoftSheepSorrelLeaf (htWsf/htSsf) + GeometryKit SoftWoodSorrelLeaf–SoftPigweedLeaf · pbx A934–A935 · 633
- 488 SoftPurslaneLeaf+SoftPigweedLeaf (htPrl/htPgf) · pbx A936–A937 · 320
- 489 SoftLambsquartersLeaf+SoftHenbitLeaf (htLql/htHbl) + GeometryKit SoftLambsquartersLeaf–SoftPlantainWeedLeaf · pbx A938–A939 · 633
- 490 SoftDeadnettleLeaf+SoftPlantainWeedLeaf (htDnl/htPwl) · pbx A940–A941 · 320
- Stills: v3acb–v3ace (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 491–494 (SoftBindweedLeaf → SoftThistleLeaf)

- Tip: `f5ca0144` (batch494 SoftGroundselLeaf+SoftThistleLeaf)
- 491 SoftBindweedLeaf+SoftMorningGloryLeaf (htBdf/htMgy) + GeometryKit SoftBindweedLeaf–SoftMustardWeedLeaf · pbx A942–A943 · 633
- 492 SoftKnotweedLeaf+SoftMustardWeedLeaf (htKwl/htMwf) · pbx A944–A945 · 320
- 493 SoftShepherdPurseLeaf+SoftPeppergrassLeaf (htSpf/htPgl) + GeometryKit SoftShepherdPurseLeaf–SoftThistleLeaf · pbx A946–A947 · 633
- 494 SoftGroundselLeaf+SoftThistleLeaf (htGsl/htThf) · pbx A948–A949 · 320
- Stills: v3acf–v3acj (honest ios3d/Models boards)
- Next free: SoftBullThistleLeaf / SoftCanadaThistleLeaf / SoftSowThistleLeaf / SoftTeaselLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 495–498 (SoftBullThistleLeaf → SoftBurdockSeedLeaf)

- Tip: `18496734` (batch498 SoftSmartweedLeaf+SoftBurdockSeedLeaf)
- 495 SoftBullThistleLeaf+SoftCanadaThistleLeaf (htBtl/htCtl) + GeometryKit SoftBullThistleLeaf–SoftTeaselLeaf · pbx A950–A951 · 633
- 496 SoftSowThistleLeaf+SoftTeaselLeaf (htSwf/htTef) · pbx A952–A953 · 320
- 497 SoftCockleburLeaf+SoftRagweedLeaf (htCbf/htRgl) + GeometryKit SoftCockleburLeaf–SoftBurdockSeedLeaf · pbx A954–A955 · 633
- 498 SoftSmartweedLeaf+SoftBurdockSeedLeaf (htSmd/htBsk) · pbx A956–A957 · 320
- Stills: v3ack–v3acn (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 499–502 (SoftCatsearLeaf → SoftBonesetSpikeLeaf)

- Tip: `5be2fc84` (batch502 SoftGoldenrodSpikeLeaf+SoftBonesetSpikeLeaf)
- 499 SoftCatsearLeaf+SoftHawkweedLeaf (htCsr/htHwk) + GeometryKit SoftCatsearLeaf–SoftFleabaneLeaf · pbx A958–A959 · 633
- 500 SoftChicoryLeaf+SoftFleabaneLeaf (htChf/htFlf) · pbx A960–A961 · 320
- 501 SoftWildLettuceLeaf+SoftAsterLeaf (htWll/htAsl) + GeometryKit SoftWildLettuceLeaf–SoftBonesetSpikeLeaf · pbx A962–A963 · 633
- 502 SoftGoldenrodSpikeLeaf+SoftBonesetSpikeLeaf (htGsk/htBsf) · pbx A964–A965 · 320
- Stills: v3aco–v3acs (honest ios3d/Models boards)
- Next free: SoftNewEnglandAsterLeaf / SoftSmoothAsterLeaf / SoftHeathAsterLeaf / SoftFrostAsterLeaf (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 503–506 (SoftNewEnglandAsterLeaf → SoftJoePyeWeedLeaf)

- Tip: `637f7ead` (batch506 SoftIronweedStem+SoftJoePyeWeedLeaf)
- 503 SoftNewEnglandAsterLeaf+SoftSmoothAsterLeaf (htNef/htSaa) + GeometryKit SoftNewEnglandAsterLeaf–SoftFrostAsterLeaf · pbx A966–A967 · 633
- 504 SoftHeathAsterLeaf+SoftFrostAsterLeaf (htHaf/htFaf) · pbx A968–A969 · 320
- 505 SoftCalicoAsterLeaf+SoftSilkyAsterLeaf (htCal/htSyf) + GeometryKit SoftCalicoAsterLeaf–SoftJoePyeWeedLeaf · pbx A970–A971 · 633
- 506 SoftIronweedStem+SoftJoePyeWeedLeaf (htIrs/htJpf) · pbx A972–A973 · 320
- Stills: v3act–v3acw (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 507–510 (SoftBlazingStarStem → SoftTickseedStem)

- Tip: `ffa7aedd` (batch510 SoftSneezeweedStem+SoftTickseedStem)
- 507 SoftBlazingStarStem+SoftGayfeatherStem (htBzt/htGfs) + GeometryKit SoftBlazingStarStem–SoftPrairieDockStem · pbx A974–A975 · 633
- 508 SoftLiatrisStem+SoftPrairieDockStem (htLis/htPds) · pbx A976–A977 · 320
- 509 SoftCupPlantStem+SoftRosinweedStem (htCpt/htRws) + GeometryKit SoftCupPlantStem–SoftTickseedStem · pbx A978–A979 · 633
- 510 SoftSneezeweedStem+SoftTickseedStem (htSzs/htTks) · pbx A980–A981 · 320
- Stills: v3acx–v3adb (honest ios3d/Models boards)
- Next free: SoftHeleniumStem / SoftCoreopsisStem / SoftConeflowerStem / SoftBlackEyedStem (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 511–514 (SoftHeleniumStem → SoftMexicanHatStem)

- Tip: `ad63d8c6` (batch514 SoftLanceleafStem+SoftMexicanHatStem)
- 511 SoftHeleniumStem+SoftCoreopsisStem (htHls/htCqs) + GeometryKit SoftHeleniumStem–SoftBlackEyedStem · pbx A982–A983 · 633
- 512 SoftConeflowerStem+SoftBlackEyedStem (htCnx/htBys) · pbx A984–A985 · 320
- 513 SoftPalePurpleStem+SoftDenseBlazingStem (htPps/htDbs) + GeometryKit SoftPalePurpleStem–SoftMexicanHatStem · pbx A986–A987 · 633
- 514 SoftLanceleafStem+SoftMexicanHatStem (htLns/htMhs) · pbx A988–A989 · 320
- Stills: v3adc–v3adf (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 515–518 (SoftButterflyWeedStem → SoftCardinalFlowerStem)

- Tip: `47fcffbe` (batch518 SoftSwampMilkweedStem+SoftCardinalFlowerStem)
- 515 SoftButterflyWeedStem+SoftCommonMilkweedStem (htBws/htCmx) + GeometryKit SoftButterflyWeedStem–SoftPurpleConeStem · pbx A990–A991 · 633
- 516 SoftNarrowleafStem+SoftPurpleConeStem (htNrs/htPcs) · pbx A992–A993 · 320
- 517 SoftPasqueflowerStem+SoftPrairieSmokeStem (htPqs/htPss) + GeometryKit SoftPasqueflowerStem–SoftCardinalFlowerStem · pbx A994–A995 · 633
- 518 SoftSwampMilkweedStem+SoftCardinalFlowerStem (htSmx/htCfr) · pbx A996–A997 · 320
- Stills: v3adg–v3adk (honest ios3d/Models boards)
- Next free: SoftLeadplantStem / SoftIndigoBushStem / SoftBaptisiaStem / SoftFalseIndigoStem (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 519–522 (SoftLeadplantStem → SoftMountainMintStem)

- Tip: `857d2bb6` (batch522 SoftWildBergamotStem+SoftMountainMintStem)
- 519 SoftLeadplantStem+SoftIndigoBushStem (htLpt/htIbs) + GeometryKit SoftLeadplantStem–SoftFalseIndigoStem · pbx A998–A999 · 633
- 520 SoftBaptisiaStem+SoftFalseIndigoStem (htBps/htFas) · pbx A1000–A1001 · 320
- 521 SoftHorsemintStem+SoftPennyroyalStem (htHms/htPys) + GeometryKit SoftHorsemintStem–SoftMountainMintStem · pbx A1002–A1003 · 633
- 522 SoftWildBergamotStem+SoftMountainMintStem (htWbs/htMms) · pbx A1004–A1005 · 320
- Stills: v3adl–v3ado (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 523–526 (SoftCatnipBloom → SoftCardinalBloom)

- Tip: `6e62aa72` (batch526 SoftBeeBalmBloom+SoftCardinalBloom)
- 523 SoftCatnipBloom+SoftLemonMintBloom (htCnb/htLmb) + GeometryKit SoftCatnipBloom–SoftMonardaStem · pbx A1006–A1007 · 633
- 524 SoftOswegoStem+SoftMonardaStem (htOss/htMds) · pbx A1008–A1009 · 320
- 525 SoftWildMintStem+SoftLobeliaStem (htWms/htLbs) + GeometryKit SoftWildMintStem–SoftCardinalBloom · pbx A1010–A1011 · 633
- 526 SoftBeeBalmBloom+SoftCardinalBloom (htBbb/htCdb) · pbx A1012–A1013 · 320
- Stills: v3adp–v3adt (honest ios3d/Models boards)
- Next free: SoftAniseHyssopBloom / SoftYarrowBloom / SoftEchinaceaBloom / SoftGoldenrodBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 527–530 (SoftAniseHyssopBloom → SoftBonesetBloom)

- Tip: `750b70ec` (batch530 SoftFeverfewBloom+SoftBonesetBloom)
- 527 SoftAniseHyssopBloom+SoftYarrowBloom (htAhb/htYwb) + GeometryKit SoftAniseHyssopBloom–SoftGoldenrodBloom · pbx A1014–A1015 · 633
- 528 SoftEchinaceaBloom+SoftGoldenrodBloom (htEcb/htGrb) · pbx A1016–A1017 · 320
- 529 SoftCalendulaBloom+SoftChamomileBloom (htClm/htChb) + GeometryKit SoftCalendulaBloom–SoftBonesetBloom · pbx A1018–A1019 · 633
- 530 SoftFeverfewBloom+SoftBonesetBloom (htFfb/htBnb) · pbx A1020–A1021 · 320
- Stills: v3adu–v3adx (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 531–534 (SoftSteviaBloom → SoftSkullcapBloom)

- Tip: `facf7ba8` (batch534 SoftSavoryBloom+SoftSkullcapBloom)
- 531 SoftSteviaBloom+SoftMugwortBloom (htStb/htMwb) + GeometryKit SoftSteviaBloom–SoftComfreyBloom · pbx A1022–A1023 · 633
- 532 SoftTansyBloom+SoftComfreyBloom (htTnb/htCfb) · pbx A1024–A1025 · 320
- 533 SoftHyssopBloom+SoftMeadowsweetBloom (htHyb/htMsb) + GeometryKit SoftHyssopBloom–SoftSkullcapBloom · pbx A1026–A1027 · 633
- 534 SoftSavoryBloom+SoftSkullcapBloom (htSvx/htSkx) · pbx A1028–A1029 · 320
- Stills: v3ady–v3aec (honest ios3d/Models boards)
- Next free: SoftValerianBloom / SoftNettleBloom / SoftMulleinBloom / SoftLemonVerbenaBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 535–538 (SoftValerianBloom → SoftAniseHyssopTuft)

- Tip: `4763e19b` (batch538 SoftWinterSavoryBloom+SoftAniseHyssopTuft)
- 535 SoftValerianBloom+SoftNettleBloom (htVlb/htNtb) + GeometryKit SoftValerianBloom–SoftLemonVerbenaBloom · pbx A1030–A1031 · 633
- 536 SoftMulleinBloom+SoftLemonVerbenaBloom (htMlb/htLvx) · pbx A1032–A1033 · 320
- 537 SoftBeeBalmTuft+SoftSummerSavoryBloom (htBbt/htSsx) + GeometryKit SoftBeeBalmTuft–SoftAniseHyssopTuft · pbx A1034–A1035 · 633
- 538 SoftWinterSavoryBloom+SoftAniseHyssopTuft (htWsb/htAhu) · pbx A1036–A1037 · 320
- Stills: v3aed–v3aeg (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 539–542 (SoftSelfhealBloom → SoftYellowDockBloom)

- Tip: `4d6385f2` (batch542 SoftBurdockBloom+SoftYellowDockBloom)
- 539 SoftSelfhealBloom+SoftPlantainBloom (htShx/htPlb) + GeometryKit SoftSelfhealBloom–SoftCleaversBloom · pbx A1038–A1039 · 633
- 540 SoftChickweedBloom+SoftCleaversBloom (htCwb/htClx) · pbx A1040–A1041 · 320
- 541 SoftDandelionBloom+SoftDockBloom (htDlb/htDkb) + GeometryKit SoftDandelionBloom–SoftYellowDockBloom · pbx A1042–A1043 · 633
- 542 SoftBurdockBloom+SoftYellowDockBloom (htBrb/htYdb) · pbx A1044–A1045 · 320
- Stills: v3aeh–v3ael (honest ios3d/Models boards)
- Next free: SoftWoodSorrelBloom / SoftSheepSorrelBloom / SoftPurslaneBloom / SoftPigweedBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 543–546 (SoftWoodSorrelBloom → SoftPlantainWeedBloom)

- Tip: `cfc0d13e` (batch546 SoftDeadnettleBloom+SoftPlantainWeedBloom)
- 543 SoftWoodSorrelBloom+SoftSheepSorrelBloom (htWxo/htSxo) + GeometryKit SoftWoodSorrelBloom–SoftPigweedBloom · pbx A1046–A1047 · 633
- 544 SoftPurslaneBloom+SoftPigweedBloom (htPrb/htPgb) · pbx A1048–A1049 · 320
- 545 SoftLambsquartersBloom+SoftHenbitBloom (htLqb/htHbb) + GeometryKit SoftLambsquartersBloom–SoftPlantainWeedBloom · pbx A1050–A1051 · 633
- 546 SoftDeadnettleBloom+SoftPlantainWeedBloom (htDnx/htPwb) · pbx A1052–A1053 · 320
- Stills: v3aem–v3aep (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 547–550 (SoftBindweedBloom → SoftThistleBloom)

- Tip: `52ab845c` (batch550 SoftGroundselBloom+SoftThistleBloom)
- 547 SoftBindweedBloom+SoftMorningGloryBloom (htBdb/htMgb) + GeometryKit SoftBindweedBloom–SoftMustardWeedBloom · pbx A1054–A1055 · 633
- 548 SoftKnotweedBloom+SoftMustardWeedBloom (htKwb/htMwx) · pbx A1056–A1057 · 320
- 549 SoftShepherdPurseBloom+SoftPeppergrassBloom (htSpx/htPgx) + GeometryKit SoftShepherdPurseBloom–SoftThistleBloom · pbx A1058–A1059 · 633
- 550 SoftGroundselBloom+SoftThistleBloom (htGsb/htThb) · pbx A1060–A1061 · 320
- Stills: v3aeq–v3aeu (honest ios3d/Models boards)
- Next free: SoftBullThistleBloom / SoftCanadaThistleBloom / SoftSowThistleBloom / SoftTeaselBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 551–554 (SoftBullThistleBloom → SoftBurdockSeedBloom)

- Tip: `63ff5471` (batch554 SoftSmartweedBloom+SoftBurdockSeedBloom)
- 551 SoftBullThistleBloom+SoftCanadaThistleBloom (htBtb/htCtb) + GeometryKit SoftBullThistleBloom–SoftTeaselBloom · pbx A1062–A1063 · 633
- 552 SoftSowThistleBloom+SoftTeaselBloom (htSwb/htTeb) · pbx A1064–A1065 · 320
- 553 SoftCockleburBloom+SoftRagweedBloom (htCkx/htRgb) + GeometryKit SoftCockleburBloom–SoftBurdockSeedBloom · pbx A1066–A1067 · 633
- 554 SoftSmartweedBloom+SoftBurdockSeedBloom (htSmz/htBsb) · pbx A1068–A1069 · 320
- Stills: v3aev–v3aey (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 555–558 (SoftCatsearBloom → SoftBonesetSpikeBloom)

- Tip: `a187fae6` (batch558 SoftGoldenrodSpikeBloom+SoftBonesetSpikeBloom)
- 555 SoftCatsearBloom+SoftHawkweedBloom (htCsb/htHwb) + GeometryKit SoftCatsearBloom–SoftFleabaneBloom · pbx A1070–A1071 · 633
- 556 SoftChicoryBloom+SoftFleabaneBloom (htChx/htFbx) · pbx A1072–A1073 · 320
- 557 SoftWildLettuceBloom+SoftAsterBloom (htWlb/htAsb) + GeometryKit SoftWildLettuceBloom–SoftBonesetSpikeBloom · pbx A1074–A1075 · 633
- 558 SoftGoldenrodSpikeBloom+SoftBonesetSpikeBloom (htGxb/htBxb) · pbx A1076–A1077 · 320
- Stills: v3aez–v3afd (honest ios3d/Models boards)
- Next free: SoftNewEnglandAsterBloom / SoftSmoothAsterBloom / SoftHeathAsterBloom / SoftFrostAsterBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 559–562 (SoftNewEnglandAsterBloom → SoftJoePyeWeedBloom)

- Tip: `40fd9b05` (batch562 SoftIronweedBloom+SoftJoePyeWeedBloom)
- 559 SoftNewEnglandAsterBloom+SoftSmoothAsterBloom (htNeb/htSab) + GeometryKit SoftNewEnglandAsterBloom–SoftFrostAsterBloom · pbx A1078–A1079 · 633
- 560 SoftHeathAsterBloom+SoftFrostAsterBloom (htHxb/htFab) · pbx A1080–A1081 · 320
- 561 SoftCalicoAsterBloom+SoftSilkyAsterBloom (htCax/htSyb) + GeometryKit SoftCalicoAsterBloom–SoftJoePyeWeedBloom · pbx A1082–A1083 · 633
- 562 SoftIronweedBloom+SoftJoePyeWeedBloom (htIrx/htJpb) · pbx A1084–A1085 · 320
- Stills: v3afe–v3afh (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 563–566 (SoftBlazingStarBloom → SoftTickseedBloom)

- Tip: `46d00dde` (batch566 SoftSneezeweedBloom+SoftTickseedBloom)
- 563 SoftBlazingStarBloom+SoftGayfeatherBloom (htBzb/htGfb) + GeometryKit SoftBlazingStarBloom–SoftPrairieDockBloom · pbx A1086–A1087 · 633
- 564 SoftLiatrisBloom+SoftPrairieDockBloom (htLib/htPdb) · pbx A1088–A1089 · 320
- 565 SoftCupPlantBloom+SoftRosinweedBloom (htCpb/htRwb) + GeometryKit SoftCupPlantBloom–SoftTickseedBloom · pbx A1090–A1091 · 633
- 566 SoftSneezeweedBloom+SoftTickseedBloom (htSzb/htTkb) · pbx A1092–A1093 · 320
- Stills: v3afi–v3afm (honest ios3d/Models boards)
- Next free: SoftHeleniumBloom / SoftCoreopsisBloom / SoftConeflowerBloom / SoftBlackEyedBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 567–570 (SoftHeleniumBloom → SoftMexicanHatBloom)

- Tip: `102902c7` (batch570 SoftLanceleafBloom+SoftMexicanHatBloom)
- 567 SoftHeleniumBloom+SoftCoreopsisBloom (htHlb/htCqb) + GeometryKit SoftHeleniumBloom–SoftBlackEyedBloom · pbx A1094–A1095 · 633
- 568 SoftConeflowerBloom+SoftBlackEyedBloom (htCny/htByb) · pbx A1096–A1097 · 320
- 569 SoftPalePurpleBloom+SoftDenseBlazingBloom (htPpb/htDbb) + GeometryKit SoftPalePurpleBloom–SoftMexicanHatBloom · pbx A1098–A1099 · 633
- 570 SoftLanceleafBloom+SoftMexicanHatBloom (htLnb/htMhb) · pbx A1100–A1101 · 320
- Stills: v3afn–v3afq (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 571–574 (SoftButterflyWeedBloom → SoftCardinalFlowerBloom)

- Tip: `c7e346a5` (batch574 SoftSwampMilkweedBloom+SoftCardinalFlowerBloom)
- 571 SoftButterflyWeedBloom+SoftCommonMilkweedBloom (htBwb/htCmb) + GeometryKit SoftButterflyWeedBloom–SoftPurpleConeBloom · pbx A1102–A1103 · 633
- 572 SoftNarrowleafBloom+SoftPurpleConeBloom (htNrb/htPcb) · pbx A1104–A1105 · 320
- 573 SoftPasqueflowerBloom+SoftPrairieSmokeBloom (htPqb/htPsb) + GeometryKit SoftPasqueflowerBloom–SoftCardinalFlowerBloom · pbx A1106–A1107 · 633
- 574 SoftSwampMilkweedBloom+SoftCardinalFlowerBloom (htSwx/htCrb) · pbx A1108–A1109 · 320
- Stills: v3afr–v3afv (honest ios3d/Models boards)
- Next free: SoftLeadplantBloom / SoftIndigoBushBloom / SoftBaptisiaBloom / SoftFalseIndigoBloom (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 575–578 (SoftLeadplantBloom → SoftMountainMintBloom)

- Tip: `59a72a0f` (batch578 SoftWildBergamotBloom+SoftMountainMintBloom)
- 575 SoftLeadplantBloom+SoftIndigoBushBloom (htLpb/htIbb) + GeometryKit SoftLeadplantBloom–SoftFalseIndigoBloom · pbx A1110–A1111 · 633
- 576 SoftBaptisiaBloom+SoftFalseIndigoBloom (htBpb/htFib) · pbx A1112–A1113 · 320
- 577 SoftHorsemintBloom+SoftPennyroyalBloom (htHmb/htPyb) + GeometryKit SoftHorsemintBloom–SoftMountainMintBloom · pbx A1114–A1115 · 633
- 578 SoftWildBergamotBloom+SoftMountainMintBloom (htWbb/htMmb) · pbx A1116–A1117 · 320
- Stills: v3afw–v3afz (honest ios3d/Models boards)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 579–582 (SoftCatnipTuft → SoftCardinalCrest)

- Tip: `98d87e9d` (batch582 SoftBeeBalmCrest+SoftCardinalCrest)
- 579 SoftCatnipTuft+SoftLemonMintTuft (htCnt/htLmt) + GeometryKit SoftCatnipTuft–SoftMonardaBloom · pbx A1118–A1119 · 633
- 580 SoftOswegoBloom+SoftMonardaBloom (htOsb/htMdb) · pbx A1120–A1121 · 320
- 581 SoftWildMintBloom+SoftLobeliaBloom (htWmb/htLbb) + GeometryKit SoftWildMintBloom–SoftCardinalCrest · pbx A1122–A1123 · 633
- 582 SoftBeeBalmCrest+SoftCardinalCrest (htBbc/htCdc) · pbx A1124–A1125 · 320
- Stills: v3aga–v3age (honest ios3d/Models boards)
- Next free: SoftAniseHyssopCrest / SoftYarrowCrest / SoftEchinaceaCrest / SoftGoldenrodCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 583–590 (SoftAniseHyssopCrest → SoftSmoothAsterCrest)

- Tip mid: `49bd6c4a` (batch590 SoftCalicoAsterCrest+SoftSmoothAsterCrest)
- 583 SoftAniseHyssopCrest+SoftYarrowCrest (htAhc/htYwc) + GeometryKit SoftAniseHyssopCrest–SoftGoldenrodCrest · pbx A1126–A1127 · 633
- 584 SoftEchinaceaCrest+SoftGoldenrodCrest (htEcc/htGrc) · pbx A1128–A1129 · 320
- 585 SoftJoePyeCrest+SoftIronweedCrest (htJpc/htIrc) + GeometryKit SoftJoePyeCrest–SoftBlazingStarCrest · pbx A1130–A1131 · 633
- 586 SoftConeflowerCrest+SoftBlazingStarCrest (htCfc/htBsc) · pbx A1132–A1133 · 320
- 587 SoftPrairieBlazing+SoftGayfeatherCrest (htPbl/htGfc) + GeometryKit SoftPrairieBlazing–SoftAsterCrest · pbx A1134–A1135 · 633
- 588 SoftLiatrisCrest+SoftAsterCrest (htLic/htAsc) · pbx A1136–A1137 · 320
- 589 SoftNewEnglandAsterCrest+SoftHeathAsterCrest (htNec/htHac) + GeometryKit SoftNewEnglandAsterCrest–SoftSmoothAsterCrest · pbx A1138–A1139 · 633
- 590 SoftCalicoAsterCrest+SoftSmoothAsterCrest (htCac/htSmc) · pbx A1140–A1141 · 320
- Stills: v3agf–v3agm

## Batches 591–598 (SoftSilkyAsterCrest → SoftNarrowleafCrest)

- Tip: `c58ff7ae` (batch598 SoftLanceleafCrest+SoftNarrowleafCrest)
- 591 SoftSilkyAsterCrest+SoftFrostAsterCrest (htSyk/htFrx) + GeometryKit SoftSilkyAsterCrest–SoftSkyBlueAsterCrest · pbx A1142–A1143 · 633
- 592 SoftAromaticAsterCrest+SoftSkyBlueAsterCrest (htArx/htSqa) · pbx A1144–A1145 · 320
- 593 SoftRosinweedCrest+SoftCupPlantCrest (htRsx/htCpx) + GeometryKit SoftRosinweedCrest–SoftSilphiumCrest · pbx A1146–A1147 · 633
- 594 SoftPrairieDockCrest+SoftSilphiumCrest (htPdx/htSix) · pbx A1148–A1149 · 320
- 595 SoftCompassPlantCrest+SoftOxeyeCrest (htCpk/htOxx) + GeometryKit SoftCompassPlantCrest–SoftHeleniumCrest · pbx A1150–A1151 · 633
- 596 SoftSneezeweedCrest+SoftHeleniumCrest (htSzx/htHlx) · pbx A1152–A1153 · 320
- 597 SoftTickseedCrest+SoftCoreopsisCrest (htTkx/htCox) + GeometryKit SoftTickseedCrest–SoftNarrowleafCrest · pbx A1154–A1155 · 633
- 598 SoftLanceleafCrest+SoftNarrowleafCrest (htLnx/htNrx) · pbx A1156–A1157 · 320
- Stills: v3agn–v3agv (honest ios3d/Models boards)
- Next free: SoftMexicanHatCrest / SoftBlackEyedCrest / SoftPalePurpleCrest / SoftPurpleConeCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 599–606 (SoftMexicanHatCrest → SoftLobeliaCrest)

- Tip mid: SoftCardinalFlowerCrest+SoftLobeliaCrest
- 599 SoftMexicanHatCrest+SoftBlackEyedCrest (htMhc/htBec) + GK SoftMexicanHatCrest–SoftPurpleConeCrest · pbx A1158–A1159 · 633
- 600 SoftPalePurpleCrest+SoftPurpleConeCrest (htPpc/htPcc) · pbx A1160–A1161 · 320
- 601 SoftPasqueflowerCrest+SoftPrairieSmokeCrest (htPqc/htPsc) + GK SoftPasqueflowerCrest–SoftCommonMilkweedCrest · pbx A1162–A1163 · 633
- 602 SoftButterflyWeedCrest+SoftCommonMilkweedCrest (htBwc/htCmz) · pbx A1164–A1165 · 320
- 603 SoftDenseBlazingCrest+SoftNarrowleafMilkweedCrest (htDbc/htNmc) + GK SoftDenseBlazingCrest–SoftWhorledMilkweedCrest · pbx A1166–A1167 · 633
- 604 SoftShowyMilkweedCrest+SoftWhorledMilkweedCrest (htSmq/htWmw) · pbx A1168–A1169 · 320
- 605 SoftButterflyMilkweedCrest+SoftSwampMilkweedCrest (htBmw/htSwz) + GK SoftButterflyMilkweedCrest–SoftLobeliaCrest · pbx A1170–A1171 · 633
- 606 SoftCardinalFlowerCrest+SoftLobeliaCrest (htCfx/htLbc) · pbx A1172–A1173 · 320
- Stills: v3agw–v3ahd

## Batches 607–614 (SoftGreatLobeliaCrest → SoftDenseSpikeCrest)

- Tip: `37f4286a` (batch614 SoftLiatrisSpikeCrest+SoftDenseSpikeCrest)
- 607 SoftGreatLobeliaCrest+SoftBlueLobeliaCrest (htGlc/htBlc) + GK SoftGreatLobeliaCrest–SoftTurtleheadCrest · pbx A1174–A1175 · 633
- 608 SoftCardinalSpikeCrest+SoftTurtleheadCrest (htCsc/htThx) · pbx A1176–A1177 · 320
- 609 SoftMonkeyflowerCrest+SoftJoePyeWeedCrest (htMfc/htJwc) + GK SoftMonkeyflowerCrest–SoftCulversCrest · pbx A1178–A1179 · 633
- 610 SoftBonesetCrest+SoftCulversCrest (htBoc/htCvc) · pbx A1180–A1181 · 320
- 611 SoftCulversRootCrest+SoftIronweedSpikeCrest (htCrv/htIsc) + GK SoftCulversRootCrest–SoftVernoniaCrest · pbx A1182–A1183 · 633
- 612 SoftNewYorkIronweedCrest+SoftVernoniaCrest (htNyc/htVnc) · pbx A1184–A1185 · 320
- 613 SoftBlazingSpikeCrest+SoftGayfeatherSpikeCrest (htBzc/htGsc) + GK SoftBlazingSpikeCrest–SoftDenseSpikeCrest · pbx A1186–A1187 · 633
- 614 SoftLiatrisSpikeCrest+SoftDenseSpikeCrest (htLsc/htDsc) · pbx A1188–A1189 · 320
- Stills: v3ahe–v3ahm (honest ios3d/Models boards)
- Next free: SoftPrairieSpikeCrest / SoftTallBlazingCrest / SoftRoughBlazingCrest / SoftMarshBlazingCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 615–622 (SoftPrairieSpikeCrest → SoftSouthernBlazingCrest)

- 615 SoftPrairieSpikeCrest+SoftTallBlazingCrest (htPsj/htTbc) + GK SoftPrairieSpikeCrest–SoftMarshBlazingCrest · 633
- 616 SoftRoughBlazingCrest+SoftMarshBlazingCrest (htRbc/htMbc) · 320
- 617 SoftMeadowBlazingCrest+SoftCylindricBlazingCrest (htMdc/htCbc) + GK SoftMeadowBlazingCrest–SoftThickspikeCrest · 633
- 618 SoftDottedBlazingCrest+SoftThickspikeCrest (htDtc/htTsc) · 320
- 619 SoftPrairieGayfeatherCrest+SoftButtonBlazingCrest (htPgc/htBbx) + GK SoftPrairieGayfeatherCrest–SoftGreatBlazingCrest · 633
- 620 SoftScalyBlazingCrest+SoftGreatBlazingCrest (htSbc/htGbc) · 320
- 621 SoftWesternBlazingCrest+SoftKansasGayfeatherCrest (htWbc/htKgc) + GK SoftWesternBlazingCrest–SoftSouthernBlazingCrest · 633
- 622 SoftNorthernBlazingCrest+SoftSouthernBlazingCrest (htNbc/htSgc) · 320
- Stills: v3ahn–v3ahu

## Batches 623–630 (SoftEasternBlazingCrest → SoftValleyBlazingCrest)

- Tip: `fe8ef7bc` (batch630 SoftHillBlazingCrest+SoftValleyBlazingCrest)
- 623 SoftEasternBlazingCrest+SoftSpikeGayfeatherCrest (htEbc/htSgf) + GK SoftEasternBlazingCrest–SoftShortheadedCrest · 633
- 624 SoftSlenderBlazingCrest+SoftShortheadedCrest (htSlx/htShc) · 320
- 625 SoftSmallheadedCrest+SoftLargeheadedCrest (htSmh/htLhc) + GK SoftSmallheadedCrest–SoftAlpineBlazingCrest · 633
- 626 SoftRockyMountainCrest+SoftAlpineBlazingCrest (htRmc/htAbc) · 320
- 627 SoftDesertBlazingCrest+SoftSandhillCrest (htDbw/htShn) + GK SoftDesertBlazingCrest–SoftCoastalBlazingCrest · 633
- 628 SoftPineBarrensCrest+SoftCoastalBlazingCrest (htPbr/htCbl) · 320
- 629 SoftWetlandBlazingCrest+SoftUplandBlazingCrest (htWbn/htUbl) + GK SoftWetlandBlazingCrest–SoftValleyBlazingCrest · 633
- 630 SoftHillBlazingCrest+SoftValleyBlazingCrest (htHbm/htVbl) · 320
- Stills: v3ahv–v3aid (honest ios3d/Models boards)
- Next free: SoftRidgeBlazingCrest / SoftCreekBlazingCrest / SoftGladeBlazingCrest / SoftSavannaBlazingCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 631–638 (SoftRidgeBlazingCrest → SoftSlopeBlazingCrest)

- 631 SoftRidgeBlazingCrest+SoftCreekBlazingCrest (htRdg/htCrj) + GK SoftRidgeBlazingCrest–SoftSavannaBlazingCrest · 633
- 632 SoftGladeBlazingCrest+SoftSavannaBlazingCrest (htGlx/htSvz) · 320
- 633 SoftPrairieBlazingCrest+SoftFenBlazingCrest (htPbc/htFbc) + GK SoftPrairieBlazingCrest–SoftDuneBlazingCrest · 633
- 634 SoftBogBlazingCrest+SoftDuneBlazingCrest (htBgc/htDnc) · 320
- 635 SoftCliffBlazingCrest+SoftCanyonBlazingCrest (htClz/htCyn) + GK SoftCliffBlazingCrest–SoftPlateauBlazingCrest · 633
- 636 SoftMesaBlazingCrest+SoftPlateauBlazingCrest (htMsa/htPlt) · 320
- 637 SoftBasinBlazingCrest+SoftHollowBlazingCrest (htBsn/htHlw) + GK SoftBasinBlazingCrest–SoftSlopeBlazingCrest · 633
- 638 SoftSummitBlazingCrest+SoftSlopeBlazingCrest (htSum/htSlp) · 320
- Stills: v3aie–v3ail

## Batches 639–646 (SoftTerraceBlazingCrest → SoftShortgrassCrest)

- Tip: `291a4e6e` (batch646 SoftTallgrassCrest+SoftShortgrassCrest)
- 639 SoftTerraceBlazingCrest+SoftBluffBlazingCrest (htTrf/htBlf) + GK SoftTerraceBlazingCrest–SoftHollowayBlazingCrest · 633
- 640 SoftKnollBlazingCrest+SoftHollowayBlazingCrest (htKnl/htHwy) · 320
- 641 SoftDrawBlazingCrest+SoftGullyBlazingCrest (htDrw/htGly) + GK SoftDrawBlazingCrest–SoftCouleeBlazingCrest · 633
- 642 SoftRavineBlazingCrest+SoftCouleeBlazingCrest (htRvn/htCou) · 320
- 643 SoftArroyoBlazingCrest+SoftWashBlazingCrest (htAry/htWsh) + GK SoftArroyoBlazingCrest–SoftBottomlandCrest · 633
- 644 SoftFloodplainBlazingCrest+SoftBottomlandCrest (htFld/htBtm) · 320
- 645 SoftUplandPrairieCrest+SoftLowlandPrairieCrest (htUpc/htLpx) + GK SoftUplandPrairieCrest–SoftShortgrassCrest · 633
- 646 SoftTallgrassCrest+SoftShortgrassCrest (htTgc/htSgt) · 320
- Stills: v3aim–v3aiu (honest ios3d/Models boards)
- Next free: SoftMixedgrassCrest / SoftSandPrairieCrest / SoftClayPrairieCrest / SoftLoessPrairieCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 647–654 (SoftMixedgrassCrest → SoftMorainePrairieCrest)

- 647 SoftMixedgrassCrest+SoftSandPrairieCrest (htMgc/htSpc) + GK SoftMixedgrassCrest–SoftLoessPrairieCrest · 633
- 648 SoftClayPrairieCrest+SoftLoessPrairieCrest (htCpc/htLss) · 320
- 649 SoftBlacksoilCrest+SoftSiltPrairieCrest (htBsj/htStp) + GK SoftBlacksoilCrest–SoftLimestonePrairieCrest · 633
- 650 SoftChalkPrairieCrest+SoftLimestonePrairieCrest (htChk/htLmx) · 320
- 651 SoftDolomitePrairieCrest+SoftSandstonePrairieCrest (htDol/htSds) + GK SoftDolomitePrairieCrest–SoftBasaltPrairieCrest · 633
- 652 SoftGranitePrairieCrest+SoftBasaltPrairieCrest (htGnt/htBsu) · 320
- 653 SoftShalePrairieCrest+SoftTillPrairieCrest (htShj/htTil) + GK SoftShalePrairieCrest–SoftMorainePrairieCrest · 633
- 654 SoftOutwashPrairieCrest+SoftMorainePrairieCrest (htOws/htMox) · 320
- Stills: v3aiv–v3ajc

## Batches 655–662 (SoftDrumlinPrairieCrest → SoftSpikerushMeadowCrest)

- Tip: `48261c33` (batch662 SoftBulrushMeadowCrest+SoftSpikerushMeadowCrest)
- 655 SoftDrumlinPrairieCrest+SoftEskerPrairieCrest (htDrm/htEsk) + GK SoftDrumlinPrairieCrest–SoftPotholePrairieCrest · 633
- 656 SoftKettlePrairieCrest+SoftPotholePrairieCrest (htKtl/htPth) · 320
- 657 SoftWetMeadowCrest+SoftDryMeadowCrest (htWmc/htDmc) + GK SoftWetMeadowCrest–SoftCoastalMeadowCrest · 633
- 658 SoftAlpineMeadowCrest+SoftCoastalMeadowCrest (htAmc/htCme) · 320
- 659 SoftSaltMeadowCrest+SoftFreshMeadowCrest (htSlt/htFmc) + GK SoftSaltMeadowCrest–SoftRushMeadowCrest · 633
- 660 SoftSedgeMeadowCrest+SoftRushMeadowCrest (htSdg/htRsh) · 320
- 661 SoftReedMeadowCrest+SoftCattailMeadowCrest (htRed/htCto) + GK SoftReedMeadowCrest–SoftSpikerushMeadowCrest · 633
- 662 SoftBulrushMeadowCrest+SoftSpikerushMeadowCrest (htBul/htSpk) · 320
- Stills: v3ajd–v3ajl (honest ios3d/Models boards)
- Next free: SoftCordgrassCrest / SoftSwitchgrassCrest / SoftIndiangrassCrest / SoftBluestemCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 663–670 (SoftCordgrassCrest → SoftBottlebrushCrest)

- 663 SoftCordgrassCrest+SoftSwitchgrassCrest (htCdg/htSwj) + GK SoftCordgrassCrest–SoftBluestemCrest · 633
- 664 SoftIndiangrassCrest+SoftBluestemCrest (htIgc/htBlx) · 320
- 665 SoftLittleBluestemCrest+SoftBigBluestemCrest (htLbu/htBbu) + GK SoftLittleBluestemCrest–SoftBuffalograssCrest · 633
- 666 SoftSideoatsCrest+SoftBuffalograssCrest (htSoc/htBfg) · 320
- 667 SoftGramagrassCrest+SoftNeedlegrassCrest (htGmg/htNdg) + GK SoftGramagrassCrest–SoftJunegrassCrest · 633
- 668 SoftDropseedCrest+SoftJunegrassCrest (htDpt/htJng) · 320
- 669 SoftPrairieDropseedCrest+SoftCanadaWildryeCrest (htPdt/htCwr) + GK SoftPrairieDropseedCrest–SoftBottlebrushCrest · 633
- 670 SoftVirginiaWildryeCrest+SoftBottlebrushCrest (htVwr/htBbq) · 320
- Stills: v3ajm–v3ajt

## Batches 671–678 (SoftFoxtailCrest → SoftHordeumCrest)

- Tip: `ad683aa0` (batch678 SoftSquirreltailCrest+SoftHordeumCrest)
- 671 SoftFoxtailCrest+SoftTimothyCrest (htFxu/htTmy) + GK SoftFoxtailCrest–SoftFescueCrest · 633
- 672 SoftOrchardgrassCrest+SoftFescueCrest (htOgc/htFsc) · 320
- 673 SoftBluegrassCrest+SoftRyegrassCrest (htBlg/htRyg) + GK SoftBluegrassCrest–SoftRedtopCrest · 633
- 674 SoftBentgrassCrest+SoftRedtopCrest (htBtg/htRtp) · 320
- 675 SoftReedCanaryCrest+SoftQuackgrassCrest (htRcn/htQkg) + GK SoftReedCanaryCrest–SoftCheatgrassCrest · 633
- 676 SoftBromeCrest+SoftCheatgrassCrest (htBrm/htCht) · 320
- 677 SoftWildOatCrest+SoftFoxtailBarleyCrest (htWoc/htFxb) + GK SoftWildOatCrest–SoftHordeumCrest · 633
- 678 SoftSquirreltailCrest+SoftHordeumCrest (htSqt/htHrd) · 320
- Stills: v3aju–v3akc (honest ios3d/Models boards)
- Next free: SoftWheatgrassCrest / SoftCrestedWheatCrest / SoftWesternWheatCrest / SoftSlenderWheatCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 679–686 (SoftWheatgrassCrest → SoftSouthernWheatCrest)

- 679 SoftWheatgrassCrest+SoftCrestedWheatCrest (htWgc/htCwc) + GK SoftWheatgrassCrest–SoftSlenderWheatCrest · 633
- 680 SoftWesternWheatCrest+SoftSlenderWheatCrest (htWwc/htSlw) · 320
- 681 SoftBluebunchWheatCrest+SoftThickspikeWheatCrest (htBbw/htTsw) + GK SoftBluebunchWheatCrest–SoftSnakeRiverWheatCrest · 633
- 682 SoftStreambankWheatCrest+SoftSnakeRiverWheatCrest (htSbv/htSrw) · 320
- 683 SoftBeardlessWheatCrest+SoftPubescentWheatCrest (htBlw/htPbw) + GK SoftBeardlessWheatCrest–SoftTallWheatCrest · 633
- 684 SoftIntermediateWheatCrest+SoftTallWheatCrest (htIwg/htTwc) · 320
- 685 SoftSiberianWheatCrest+SoftDesertWheatCrest (htSiw/htDww) + GK SoftSiberianWheatCrest–SoftSouthernWheatCrest · 633
- 686 SoftNorthernWheatCrest+SoftSouthernWheatCrest (htNww/htSox) · 320
- Stills: v3akd–v3akk

## Batches 687–694 (SoftEasternWheatCrest → SoftSeededWheatCrest)

- Tip: `f36696cd` (batch694 SoftRestoredWheatCrest+SoftSeededWheatCrest)
- 687 SoftEasternWheatCrest+SoftCoastalWheatCrest (htEww/htCow) + GK SoftEasternWheatCrest–SoftAlpineWheatCrest · 633
- 688 SoftMountainWheatCrest+SoftAlpineWheatCrest (htMww/htAww) · 320
- 689 SoftPrairieWheatCrest+SoftPlainsWheatCrest (htPww/htPlw) + GK SoftPrairieWheatCrest–SoftFoothillWheatCrest · 633
- 690 SoftBasinWheatCrest+SoftFoothillWheatCrest (htBww/htFhw) · 320
- 691 SoftCanyonWheatCrest+SoftRiparianWheatCrest (htCnw/htRpw) + GK SoftCanyonWheatCrest–SoftLowlandWheatCrest · 633
- 692 SoftUplandWheatCrest+SoftLowlandWheatCrest (htUww/htLww) · 320
- 693 SoftHybridWheatCrest+SoftNativeWheatCrest (htHyw/htNtw) + GK SoftHybridWheatCrest–SoftSeededWheatCrest · 633
- 694 SoftRestoredWheatCrest+SoftSeededWheatCrest (htRsv/htSdv) · 320
- Stills: v3akl–v3akt (honest ios3d/Models boards)
- Next free: SoftRyeCrest / SoftBarleyCrest / SoftOatCrest / SoftTriticaleCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 695–702 (SoftRyeCrest → SoftTeftCrest)

- 695 SoftRyeCrest+SoftBarleyCrest (htRye/htBaj) + GK SoftRyeCrest–SoftTriticaleCrest · 633
- 696 SoftOatCrest+SoftTriticaleCrest (htOat/htTri) · 320
- 697 SoftSpeltCrest+SoftEmmerCrest (htSpe/htEmm) + GK SoftSpeltCrest–SoftDurumCrest · 633
- 698 SoftEinkornCrest+SoftDurumCrest (htEio/htDur) · 320
- 699 SoftHardRedCrest+SoftSoftWhiteCrest (htHre/htSwo) + GK SoftHardRedCrest–SoftWinterWheatCrest · 633
- 700 SoftSpringWheatCrest+SoftWinterWheatCrest (htSpy/htWiw) · 320
- 701 SoftBuckwheatCrest+SoftMilletCrest (htBkw/htMim) + GK SoftBuckwheatCrest–SoftTeftCrest · 633
- 702 SoftSorghumCrest+SoftTeftCrest (htSri/htTeg) · 320
- Stills: v3aku–v3alb

## Batches 703–710 (SoftKamutCrest → SoftMustardSeedCrest)

- Tip: `76f7fec7` (batch710 SoftCorianderSeedCrest+SoftMustardSeedCrest)
- 703 SoftKamutCrest+SoftFreekehCrest (htKam/htFrl) + GK SoftKamutCrest–SoftAmaranthCrest · 633
- 704 SoftQuinoaCrest+SoftAmaranthCrest (htQui/htAmr) · 320
- 705 SoftChiaCrest+SoftFlaxCrest (htChj/htFlz) + GK SoftChiaCrest–SoftSesameCrest · 633
- 706 SoftHempCrest+SoftSesameCrest (htHmq/htSsm) · 320
- 707 SoftSunflowerSeedCrest+SoftPumpkinSeedCrest (htSfu/htPkt) + GK SoftSunflowerSeedCrest–SoftCarawaySeedCrest · 633
- 708 SoftPoppySeedCrest+SoftCarawaySeedCrest (htPpt/htCwt) · 320
- 709 SoftFennelSeedCrest+SoftCuminSeedCrest (htFnt/htCmu) + GK SoftFennelSeedCrest–SoftMustardSeedCrest · 633
- 710 SoftCorianderSeedCrest+SoftMustardSeedCrest (htCrs/htMse) · 320
- Stills: v3alc–v3alk (honest ios3d/Models boards)
- Next free: SoftNigellaCrest / SoftFenugreekCrest / SoftAniseSeedCrest / SoftCelerySeedCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 711–718 (SoftNigellaCrest → SoftTonkaCrest)

- 711 SoftNigellaCrest+SoftFenugreekCrest (htNig/htFnh) + GK SoftNigellaCrest–SoftCelerySeedCrest · 633
- 712 SoftAniseSeedCrest+SoftCelerySeedCrest (htAsd/htCse) · 320
- 713 SoftDillSeedCrest+SoftAjwainCrest (htDsd/htAjw) + GK SoftDillSeedCrest–SoftCloveCrest · 633
- 714 SoftCardamomCrest+SoftCloveCrest (htCrf/htClw) · 320
- 715 SoftAllspiceCrest+SoftNutmegCrest (htAlq/htNtm) + GK SoftAllspiceCrest–SoftStarAniseCrest · 633
- 716 SoftMaceCrest+SoftStarAniseCrest (htMad/htStc) · 320
- 717 SoftCinnamonCrest+SoftCassiaCrest (htCio/htCas) + GK SoftCinnamonCrest–SoftTonkaCrest · 633
- 718 SoftVanillaCrest+SoftTonkaCrest (htVao/htTnk) · 320
- Stills: v3all–v3als

## Batches 719–726 (SoftPeppercornCrest → SoftMustardRootCrest)

- Tip: `8ee8450f` (batch726 SoftHorseradishCrest+SoftMustardRootCrest)
- 719 SoftPeppercornCrest+SoftPinkPepperCrest (htPpe/htPpk) + GK SoftPeppercornCrest–SoftGreenPepperCrest · 633
- 720 SoftWhitePepperCrest+SoftGreenPepperCrest (htWpp/htGpp) · 320
- 721 SoftSzechuanPepperCrest+SoftLongPepperCrest (htSzp/htLpp) + GK SoftSzechuanPepperCrest–SoftGrainsOfParadiseCrest · 633
- 722 SoftCubebCrest+SoftGrainsOfParadiseCrest (htCub/htGop) · 320
- 723 SoftSumacCrest+SoftAsafoetidaCrest (htSuo/htAsf) + GK SoftSumacCrest–SoftGingerRootCrest · 633
- 724 SoftTurmericRootCrest+SoftGingerRootCrest (htTmr/htGns) · 320
- 725 SoftGalangalCrest+SoftWasabiCrest (htGlh/htWsc) + GK SoftGalangalCrest–SoftMustardRootCrest · 633
- 726 SoftHorseradishCrest+SoftMustardRootCrest (htHrt/htMsr) · 320
- Stills: v3alt–v3amb (honest ios3d/Models boards)
- Next free: SoftSaffronCrest / SoftAnnattoCrest / SoftPaprikaCrest / SoftCayenneCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 727–734 (SoftSaffronCrest → SoftSerranoCrest)

- 727 SoftSaffronCrest+SoftAnnattoCrest (htSah/htAnn) + GK SoftSaffronCrest–SoftCayenneCrest · 633
- 728 SoftPaprikaCrest+SoftCayenneCrest (htPaq/htCaz) · 320
- 729 SoftChiliCrest+SoftChipotleCrest (htChn/htChp) + GK SoftChiliCrest–SoftGuajilloCrest · 633
- 730 SoftAnchoCrest+SoftGuajilloCrest (htAnd/htGuj) · 320
- 731 SoftPasillaCrest+SoftMulatoCrest (htPat/htMum) + GK SoftPasillaCrest–SoftArbolCrest · 633
- 732 SoftCascabelCrest+SoftArbolCrest (htCsl/htArd) · 320
- 733 SoftHabaneroCrest+SoftScotchBonnetCrest (htHad/htScc) + GK SoftHabaneroCrest–SoftSerranoCrest · 633
- 734 SoftJalapenoCrest+SoftSerranoCrest (htJan/htSes) · 320
- Stills: v3amc–v3amj

## Batches 735–742 (SoftPoblanoCrest → SoftSantaFeCrest)

- Tip: `f576f916` (batch742 SoftGueroCrest+SoftSantaFeCrest)
- 735 SoftPoblanoCrest+SoftFresnoCrest (htPoc/htFre) + GK SoftPoblanoCrest–SoftBirdseyeCrest · 633
- 736 SoftThaiChiliCrest+SoftBirdseyeCrest (htThd/htBrf) · 320
- 737 SoftGhostPepperCrest+SoftCarolinaReaperCrest (htGhp/htCrq) + GK SoftGhostPepperCrest–SoftNagaCrest · 633
- 738 SoftTrinidadScorpionCrest+SoftNagaCrest (htTsd/htNag) · 320
- 739 SoftBhutJolokiaCrest+SoftAjiAmarilloCrest (htBhj/htAja) + GK SoftBhutJolokiaCrest–SoftRocotoCrest · 633
- 740 SoftAjiPancaCrest+SoftRocotoCrest (htAjp/htRod) · 320
- 741 SoftManzanoCrest+SoftMirisolCrest (htMnz/htMrs) + GK SoftManzanoCrest–SoftSantaFeCrest · 633
- 742 SoftGueroCrest+SoftSantaFeCrest (htGue/htSff) · 320
- Stills: v3amk–v3ams (honest ios3d/Models boards)
- Next free: SoftTabascoCrest / SoftPequinCrest / SoftDeArbolCrest / SoftChileDeArbolCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 743–750 (SoftTabascoCrest → SoftMulatoSecoCrest)

- 743 SoftTabascoCrest+SoftPequinCrest (htTab/htPeq) + GK SoftTabascoCrest–SoftChileDeArbolCrest · 633
- 744 SoftDeArbolCrest+SoftChileDeArbolCrest (htDar/htCda) · 320
- 745 SoftJaponesCrest+SoftTepinCrest (htJap/htTep) + GK SoftJaponesCrest–SoftPiquinCrest · 633
- 746 SoftChiltepinCrest+SoftPiquinCrest (htCtp/htPiq) · 320
- 747 SoftMirrasolCrest+SoftCostenoCrest (htMrr/htCot) + GK SoftMirrasolCrest–SoftChipotleMecoCrest · 633
- 748 SoftMoritaCrest+SoftChipotleMecoCrest (htMoj/htCmc) · 320
- 749 SoftPasillaDeOaxacaCrest+SoftGuajilloSecoCrest (htPdo/htGjs) + GK SoftPasillaDeOaxacaCrest–SoftMulatoSecoCrest · 633
- 750 SoftAnchoSecoCrest+SoftMulatoSecoCrest (htAnt/htMut) · 320
- Stills: v3amt–v3ana

## Batches 751–758 (SoftNewMexicoCrest → SoftMarashCrest)

- Tip: `e910b7058` (batch758 SoftUrfaCrest+SoftMarashCrest)
- 751 SoftNewMexicoCrest+SoftAnaheimCrest (htNmx/htAnj) + GK SoftNewMexicoCrest–SoftBananaPepperCrest · 633
- 752 SoftHungarianWaxCrest+SoftBananaPepperCrest (htHwx/htBnp) · 320
- 753 SoftCherryPepperCrest+SoftPimentoCrest (htChy/htPim) + GK SoftCherryPepperCrest–SoftShishitoCrest · 633
- 754 SoftPadronCrest+SoftShishitoCrest (htPaf/htShu) · 320
- 755 SoftCubanelleCrest+SoftItalianLongCrest (htCue/htItl) + GK SoftCubanelleCrest–SoftJimmyNardelloCrest · 633
- 756 SoftCornoDiToroCrest+SoftJimmyNardelloCrest (htCdt/htJnr) · 320
- 757 SoftFishPepperCrest+SoftAleppoCrest (htFsp/htAls) + GK SoftFishPepperCrest–SoftMarashCrest · 633
- 758 SoftUrfaCrest+SoftMarashCrest (htUrf/htMav) · 320
- Stills: v3anb–v3anj (honest ios3d/Models boards)
- Next free: SoftBasilCrest / SoftOreganoCrest / SoftThymeCrest / SoftRosemaryCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 759–766 (SoftBasilCrest → SoftLemonBalmCrest)

- 759 SoftBasilCrest+SoftOreganoCrest (htBau/htOrf) + GK SoftBasilCrest–SoftRosemaryCrest · 633
- 760 SoftThymeCrest+SoftRosemaryCrest (htThz/htRot) · 320
- 761 SoftSageCrest+SoftMarjoramCrest (htSaj/htMrj) + GK SoftSageCrest–SoftChervilCrest · 633
- 762 SoftTarragonCrest+SoftChervilCrest (htTas/htChw) · 320
- 763 SoftParsleyCrest+SoftCilantroCrest (htPrt/htCil) + GK SoftParsleyCrest–SoftFennelCrest · 633
- 764 SoftDillCrest+SoftFennelCrest (htDil/htFeo) · 320
- 765 SoftLovageCrest+SoftSorrelCrest (htLov/htSos) + GK SoftLovageCrest–SoftLemonBalmCrest · 633
- 766 SoftBayCrest+SoftLemonBalmCrest (htBaz/htLmc) · 320
- Stills: v3ank–v3anr

## Batches 767–774 (SoftMintCrest → SoftChamomileCrest)

- Tip: `834f58f46` (batch774 SoftYarrowHerbCrest+SoftChamomileCrest)
- 767 SoftMintCrest+SoftSpearmintCrest (htMnu/htSpq) + GK SoftMintCrest–SoftCatnipCrest · 633
- 768 SoftPeppermintCrest+SoftCatnipCrest (htPpn/htCnq) · 320
- 769 SoftLemonVerbenaCrest+SoftSteviaCrest (htLvc/htStw) + GK SoftLemonVerbenaCrest–SoftAniseHyssopHerbCrest · 633
- 770 SoftBorageCrest+SoftAniseHyssopHerbCrest (htBor/htAhh) · 320
- 771 SoftSummerSavoryCrest+SoftWinterSavoryCrest (htSsw/htWsw) + GK SoftSummerSavoryCrest–SoftRueCrest · 633
- 772 SoftHyssopCrest+SoftRueCrest (htHyt/htRue) · 320
- 773 SoftWormwoodCrest+SoftMugwortCrest (htWos/htMug) + GK SoftWormwoodCrest–SoftChamomileCrest · 633
- 774 SoftYarrowHerbCrest+SoftChamomileCrest (htYrh/htChq) · 320
- Stills: v3ans–v3aoa (honest ios3d/Models boards)
- Next free: SoftLavenderCrest / SoftCalendulaCrest / SoftEchinaceaHerbCrest / SoftGoldensealCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 775–782 (SoftLavenderCrest → SoftElderberryCrest)

- 775 SoftLavenderCrest+SoftCalendulaCrest (htLaw/htCao) + GK SoftLavenderCrest–SoftGoldensealCrest · 633
- 776 SoftEchinaceaHerbCrest+SoftGoldensealCrest (htEci/htGle) · 320
- 777 SoftEchinaceaPurpureaCrest+SoftEchinaceaAngustifoliaCrest (htEpu/htEan) + GK SoftEchinaceaPurpureaCrest–SoftConeflowerHerbCrest · 633
- 778 SoftEchinaceaPallidaCrest+SoftConeflowerHerbCrest (htEpa/htCfh) · 320
- 779 SoftBlackCohoshCrest+SoftBlueCohoshCrest (htBco/htBld) + GK SoftBlackCohoshCrest–SoftAstragalusCrest · 633
- 780 SoftGinsengCrest+SoftAstragalusCrest (htGio/htAsu) · 320
- 781 SoftLicoriceCrest+SoftMarshmallowCrest (htLid/htMsh) + GK SoftLicoriceCrest–SoftElderberryCrest · 633
- 782 SoftSlipperyElmCrest+SoftElderberryCrest (htSen/htEle) · 320
- Stills: v3aob–v3aoi

## Batches 783–790 (SoftHawthornCrest → SoftTurkeyTailCrest)

- Tip: `822cc1232` (batch790 SoftCordycepsCrest+SoftTurkeyTailCrest)
- 783 SoftHawthornCrest+SoftValerianHerbCrest (htHaw/htVlh) + GK SoftHawthornCrest–SoftSkullcapHerbCrest · 633
- 784 SoftPassionflowerCrest+SoftSkullcapHerbCrest (htPsg/htSkh) · 320
- 785 SoftMotherwortCrest+SoftLemonBalmHerbCrest (htMtw/htLbh) + GK SoftMotherwortCrest–SoftTulsiCrest · 633
- 786 SoftHolyBasilCrest+SoftTulsiCrest (htHob/htTum) · 320
- 787 SoftAshwagandhaCrest+SoftRhodiolaCrest (htAsi/htRhp) + GK SoftAshwagandhaCrest–SoftReishiCrest · 633
- 788 SoftSchisandraCrest+SoftReishiCrest (htScj/htRei) · 320
- 789 SoftMaitakeCrest+SoftShiitakeCrest (htMaj/htShi) + GK SoftMaitakeCrest–SoftTurkeyTailCrest · 633
- 790 SoftCordycepsCrest+SoftTurkeyTailCrest (htCov/htTkt) · 320
- Stills: v3aoj–v3aor (honest ios3d/Models boards)
- Next free: SoftChagaCrest / SoftLionsManeCrest / SoftTremellaCrest / SoftAgaricusCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 791–798 (SoftChagaCrest → SoftCloudEarCrest)

- 791 SoftChagaCrest+SoftLionsManeCrest (htChg/htLio) + GK SoftChagaCrest–SoftAgaricusCrest · 633
- 792 SoftTremellaCrest+SoftAgaricusCrest (htTrj/htAga) · 320
- 793 SoftEnokiCrest+SoftOysterMushroomCrest (htEno/htOys) + GK SoftEnokiCrest–SoftPortobelloCrest · 633
- 794 SoftKingOysterCrest+SoftPortobelloCrest (htKio/htPou) · 320
- 795 SoftCreminiCrest+SoftButtonMushroomCrest (htCrg/htBuu) + GK SoftCreminiCrest–SoftMorelCrest · 633
- 796 SoftChanterelleCrest+SoftMorelCrest (htCnu/htMov) · 320
- 797 SoftPorciniCrest+SoftMatsutakeCrest (htPrc/htMaw) + GK SoftPorciniCrest–SoftCloudEarCrest · 633
- 798 SoftWoodEarCrest+SoftCloudEarCrest (htWoe/htClj) · 320
- Stills: v3aos–v3aoz

## Batches 799–806 (SoftHedgehogMushroomCrest → SoftBoleteCrest)

- Tip: `d3c85cf1b` (batch806 SoftMilkCapCrest+SoftBoleteCrest)
- 799 SoftHedgehogMushroomCrest+SoftLobsterMushroomCrest (htHee/htLoc) + GK SoftHedgehogMushroomCrest–SoftHenOfWoodsCrest · 633
- 800 SoftChickenOfWoodsCrest+SoftHenOfWoodsCrest (htCoy/htHeo) · 320
- 801 SoftCauliflowerMushroomCrest+SoftBeardedToothCrest (htCaf/htBef) + GK SoftCauliflowerMushroomCrest–SoftPuffballCrest · 633
- 802 SoftCoralMushroomCrest+SoftPuffballCrest (htCrl/htPuf) · 320
- 803 SoftInkCapCrest+SoftShaggyManeCrest (htInl/htShg) + GK SoftInkCapCrest–SoftHoneyMushroomCrest · 633
- 804 SoftParasolCrest+SoftHoneyMushroomCrest (htPau/htHoq) · 320
- 805 SoftBlewitCrest+SoftRussulaCrest (htBly/htRus) + GK SoftBlewitCrest–SoftBoleteCrest · 633
- 806 SoftMilkCapCrest+SoftBoleteCrest (htMlk/htBol) · 320
- Stills: v3apa–v3api (honest ios3d/Models boards)
- Next free: SoftTruffleCrest / SoftPsilocybeCrest / SoftAmanitaCrest / SoftDeathCapCrest (check prefixes — prefer edible-safe names: SoftTruffleCrest / SoftMorelCapCrest / SoftCepCrest / SoftKingBoleteCrest)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 807–814 (SoftTruffleCrest → SoftBayBoleteCrest)

- 807 SoftTruffleCrest+SoftCepCrest (htTrv/htCep) + GK SoftTruffleCrest–SoftMorelCapCrest · 633
- 808 SoftKingBoleteCrest+SoftMorelCapCrest (htKbo/htMrc) · 320
- 809 SoftBlackTruffleCrest+SoftWhiteTruffleCrest (htBtr/htWtr) + GK SoftBlackTruffleCrest–SoftSummerTruffleCrest · 633
- 810 SoftBurgundyTruffleCrest+SoftSummerTruffleCrest (htBur/htSuq) · 320
- 811 SoftPecanTruffleCrest+SoftOregonTruffleCrest (htPec/htOrg) + GK SoftPecanTruffleCrest–SoftWinterTruffleCrest · 633
- 812 SoftDesertTruffleCrest+SoftWinterTruffleCrest (htDts/htWio) · 320
- 813 SoftPennyBunCrest+SoftBirchBoleteCrest (htPes/htBiu) + GK SoftPennyBunCrest–SoftBayBoleteCrest · 633
- 814 SoftLarchBoleteCrest+SoftBayBoleteCrest (htLar/htBba) · 320
- Stills: v3apj–v3apq

## Batches 815–822 (SoftRedBoleteCrest → SoftButterBoleteCrest)

- Tip: `3da7139a4` (batch822 SoftBoletellusCrest+SoftButterBoleteCrest)
- 815 SoftRedBoleteCrest+SoftScarletBoleteCrest (htRbo/htScg) + GK SoftRedBoleteCrest–SoftPineBoleteCrest · 633
- 816 SoftAspenBoleteCrest+SoftPineBoleteCrest (htAsq/htPio) · 320
- 817 SoftOakBoleteCrest+SoftBeechBoleteCrest (htOal/htBeg) + GK SoftOakBoleteCrest–SoftSlipperyJackCrest · 633
- 818 SoftChestnutBoleteCrest+SoftSlipperyJackCrest (htChz/htSlj) · 320
- 819 SoftStickyBunCrest+SoftSuillusCrest (htStd/htSui) + GK SoftStickyBunCrest–SoftGyroporusCrest · 633
- 820 SoftLeccinumCrest+SoftGyroporusCrest (htLec/htGyr) · 320
- 821 SoftTylopilusCrest+SoftXerocomusCrest (htTyl/htXer) + GK SoftTylopilusCrest–SoftButterBoleteCrest · 633
- 822 SoftBoletellusCrest+SoftButterBoleteCrest (htBoe/htBud) · 320
- Stills: v3apr–v3apz (honest ios3d/Models boards)
- Next free: SoftMossCrest / SoftLichenCrest / SoftFernCrest / SoftClubmossCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 823–830 (SoftMossCrest → SoftShieldLichenCrest)

- Tip: `0e832953b` (batch830 SoftMapLichenCrest+SoftShieldLichenCrest)
- 823 SoftMossCrest+SoftLichenCrest (htMoz/htLie) + GK SoftMossCrest–SoftClubmossCrest · 633
- 824 SoftFernCrest+SoftClubmossCrest (htFet/htClu) · 320
- 825 SoftSphagnumCrest+SoftPeatMossCrest (htSpj/htPeb) + GK SoftSphagnumCrest–SoftCushionMossCrest · 633
- 826 SoftHaircapCrest+SoftCushionMossCrest (htHaj/htCuu) · 320
- 827 SoftSheetMossCrest+SoftCarpetMossCrest (htShf/htCau) + GK SoftSheetMossCrest–SoftTreeMossCrest · 633
- 828 SoftRockMossCrest+SoftTreeMossCrest (htRoe/htTrk) · 320
- 829 SoftReindeerLichenCrest+SoftBritishSoldierCrest (htRej/htBrj) + GK SoftReindeerLichenCrest–SoftShieldLichenCrest · 633
- 830 SoftMapLichenCrest+SoftShieldLichenCrest (htMaq/htShd) · 320
- Stills: v3aqa–v3aqi (honest ios3d/Models boards)
- Next free: SoftDogLichenCrest / SoftPixieCupCrest / SoftIcelandMossCrest / SoftUsneaCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 831–838 (SoftDogLichenCrest → SoftFruticoseCrest)

- Tip: `8d0c6db4e` (batch838 SoftFolioseCrest+SoftFruticoseCrest)
- 831 SoftDogLichenCrest+SoftPixieCupCrest (htDoh/htPix) + GK SoftDogLichenCrest–SoftUsneaCrest · 633
- 832 SoftIcelandMossCrest+SoftUsneaCrest (htIcf/htUsn) · 320
- 833 SoftBeardLichenCrest+SoftOldMansBeardCrest (htBez/htOld) + GK SoftBeardLichenCrest–SoftTreeLungwortCrest · 633
- 834 SoftLungwortCrest+SoftTreeLungwortCrest (htLuo/htTlu) · 320
- 835 SoftOakmossCrest+SoftCladoniaCrest (htOkm/htClc) + GK SoftOakmossCrest–SoftHornLichenCrest · 633
- 836 SoftCupLichenCrest+SoftHornLichenCrest (htCuq/htHot) · 320
- 837 SoftPowderLichenCrest+SoftCrustLichenCrest (htPow/htCrw) + GK SoftPowderLichenCrest–SoftFruticoseCrest · 633
- 838 SoftFolioseCrest+SoftFruticoseCrest (htFom/htFrv) · 320
- Stills: v3aqj–v3aqr (honest ios3d/Models boards)
- Next free: SoftCrustoseCrest / SoftSquamuloseCrest / SoftLeproseCrest / SoftGelatinousCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 839–846 (SoftCrustoseCrest → SoftGreenShieldCrest)

- Tip: `4c8329a90` (batch846 SoftYellowLichenCrest+SoftGreenShieldCrest)
- 839 SoftCrustoseCrest+SoftSquamuloseCrest (htCry/htSqv) + GK SoftCrustoseCrest–SoftGelatinousCrest · 633
- 840 SoftLeproseCrest+SoftGelatinousCrest (htLep/htGel) · 320
- 841 SoftJellyLichenCrest+SoftCollemaCrest (htJel/htCop) + GK SoftJellyLichenCrest–SoftDogPeltCrest · 633
- 842 SoftPeltigeraCrest+SoftDogPeltCrest (htPel/htDop) · 320
- 843 SoftHypogymniaCrest+SoftParmeliaCrest (htHyp/htPav) + GK SoftHypogymniaCrest–SoftSunburstCrest · 633
- 844 SoftXanthoriaCrest+SoftSunburstCrest (htXan/htSur) · 320
- 845 SoftCaloplacaCrest+SoftOrangeLichenCrest (htCaq/htOra) + GK SoftCaloplacaCrest–SoftGreenShieldCrest · 633
- 846 SoftYellowLichenCrest+SoftGreenShieldCrest (htYel/htGrf) · 320
- Stills: v3aqs–v3ara (honest ios3d/Models boards)
- Next free: SoftRuffleLichenCrest / SoftLaceLichenCrest / SoftScriptLichenCrest / SoftGraphisCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 847–854 (SoftRuffleLichenCrest → SoftThreadLichenCrest)

- Tip: `40193b5ed` (batch854 SoftHairLichenCrest+SoftThreadLichenCrest)
- 847 SoftRuffleLichenCrest+SoftLaceLichenCrest (htRuf/htLac) + GK SoftRuffleLichenCrest–SoftGraphisCrest · 633
- 848 SoftScriptLichenCrest+SoftGraphisCrest (htScx/htGrg) · 320
- 849 SoftOpegraphaCrest+SoftArthoniaCrest (htOpe/htAru) + GK SoftOpegraphaCrest–SoftHieroglyphCrest · 633
- 850 SoftLetterLichenCrest+SoftHieroglyphCrest (htLeu/htHie) · 320
- 851 SoftBarkScriptCrest+SoftTreeScriptCrest (htBav/htTrw) + GK SoftBarkScriptCrest–SoftScribbleCrest · 633
- 852 SoftInkLichenCrest+SoftScribbleCrest (htInm/htSrc) · 320
- 853 SoftWhiskerLichenCrest+SoftEyelashLichenCrest (htWhj/htEye) + GK SoftWhiskerLichenCrest–SoftThreadLichenCrest · 633
- 854 SoftHairLichenCrest+SoftThreadLichenCrest (htHao/htThs) · 320
- Stills: v3arb–v3arj (honest ios3d/Models boards)
- Next free: SoftCoralLichenCrest / SoftFingerLichenCrest / SoftTubeLichenCrest / SoftTrumpetLichenCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 855–862 (SoftCoralLichenCrest → SoftScarletCupCrest)

- Tip: `b809419e1` (batch862 SoftRedCapLichenCrest+SoftScarletCupCrest)
- 855 SoftCoralLichenCrest+SoftFingerLichenCrest (htCoz/htFio) + GK SoftCoralLichenCrest–SoftTrumpetLichenCrest · 633
- 856 SoftTubeLichenCrest+SoftTrumpetLichenCrest (htTuc/htTrx) · 320
- 857 SoftFunnelLichenCrest+SoftGobletLichenCrest (htFun/htGob) + GK SoftFunnelLichenCrest–SoftBowlLichenCrest · 633
- 858 SoftChaliceCrest+SoftBowlLichenCrest (htChh/htBox) · 320
- 859 SoftMatchstickCrest+SoftTorchLichenCrest (htMax/htTor) + GK SoftMatchstickCrest–SoftWickLichenCrest · 633
- 860 SoftCandleLichenCrest+SoftWickLichenCrest (htCav/htWic) · 320
- 861 SoftPowderhornCrest+SoftBritishSoldierCapCrest (htPox/htBrk) + GK SoftPowderhornCrest–SoftScarletCupCrest · 633
- 862 SoftRedCapLichenCrest+SoftScarletCupCrest (htRdd/htSck) · 320
- Stills: v3ark–v3ars (honest ios3d/Models boards)
- Next free: SoftStarLichenCrest / SoftRosetteLichenCrest / SoftDiscLichenCrest / SoftShieldCapCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 863–870 (SoftStarLichenCrest → SoftDotLichenCrest)

- 863 SoftStarLichenCrest+SoftRosetteLichenCrest (htStg/htRov) + GK · 633
- 864 SoftDiscLichenCrest+SoftShieldCapCrest (htDit/htShk) · 320
- 865 SoftBullseyeLichenCrest+SoftTargetLichenCrest (htBum/htTat) + GK · 633
- 866 SoftRingLichenCrest+SoftCoinLichenCrest (htRin/htCoj) · 320
- 867 SoftPennyLichenCrest+SoftButtonLichenCrest (htPet/htBuv) + GK · 633
- 868 SoftMedalLichenCrest+SoftBadgeLichenCrest (htMed/htBad) · 320
- 869 SoftPlaqueLichenCrest+SoftPatchLichenCrest (htPlc/htPaw) + GK · 633
- 870 SoftSpotLichenCrest+SoftDotLichenCrest (htSpu/htDot) · 320
- Stills: v3art–v3asa

## Batches 871–878 (SoftSpeckLichenCrest → SoftChalkLichenCrest)

- Tip: `62c7ff276` (batch878 SoftDustLichenCrest+SoftChalkLichenCrest)
- 871 SoftSpeckLichenCrest+SoftFleckLichenCrest (htSpg/htFle) + GK · 633
- 872 SoftDashLichenCrest+SoftStrokeLichenCrest (htDas/htSts) · 320
- 873 SoftSmudgeLichenCrest+SoftSmearLichenCrest (htSmu/htSme) + GK · 633
- 874 SoftBlotchLichenCrest+SoftStainLichenCrest (htBlq/htStj) · 320
- 875 SoftBloomLichenCrest+SoftWashLichenCrest (htBlt/htWau) + GK · 633
- 876 SoftTintLichenCrest+SoftHueLichenCrest (htTin/htHue) · 320
- 877 SoftPaleLichenCrest+SoftAshLichenCrest (htPal/htAsj) + GK · 633
- 878 SoftDustLichenCrest+SoftChalkLichenCrest (htDut/htChr) · 320
- Stills: v3asb–v3asj
- Next free: SoftPebbleMossCrest / SoftStoneMossCrest / SoftWallMossCrest / SoftRoofMossCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## Batches 879–886 (SoftPebbleMossCrest → SoftTundraMossCrest)

- Tip: `9df4e34a9` (batch886 SoftAlpineMossCrest+SoftTundraMossCrest)
- 879 SoftPebbleMossCrest+SoftStoneMossCrest (htPee/htStq) + GK · 633
- 880 SoftWallMossCrest+SoftRoofMossCrest (htWam/htRof) · 320
- 881 SoftBankMossCrest+SoftStreamMossCrest (htBao/htStm) + GK · 633
- 882 SoftSpringMossCrest+SoftSeepMossCrest (htSpz/htSef) · 320
- 883 SoftBogMossCrest+SoftFenMossCrest (htBog/htFep) + GK · 633
- 884 SoftMarshMossCrest+SoftMireMossCrest (htMba/htMit) · 320
- 885 SoftHeathMossCrest+SoftMoorMossCrest (htHeb/htMoo) + GK · 633
- 886 SoftAlpineMossCrest+SoftTundraMossCrest (htAlr/htTun) · 320
- Stills: v3ask–v3ass
- Next free: SoftWoodlandMossCrest / SoftGladeMossCrest / SoftGroveMossCrest / SoftThicketMossCrest (check prefixes)
- Continuous densify IN PROGRESS; stay off #42/#43/#44; no IPA/CI/PR rewrite

## SoftWoodlandMossCrest stream — tip `79c14f7d1` (batches 887–894)

- SoftWoodlandMossCrest / SoftGladeMossCrest / SoftGroveMossCrest / SoftThicketMossCrest / SoftClearingMossCrest / SoftCanopyMossCrest / SoftUnderstoryMossCrest / SoftForestFloorMossCrest / SoftLogMossCrest / SoftStumpMossCrest / SoftRootMossCrest / SoftTrunkMossCrest / SoftBranchMossCrest / SoftLimbMossCrest / SoftTwigMossCrest / SoftBarkMossCrest
- Honest stills: `ht-ios3d-look-v3ast.png` … `ht-ios3d-look-v3ata.png`
- Next: SoftHaircapMossCrest densify stream

## SoftHaircapMossCrest stream — tip `9fece17e8` (batches 895–902)

- SoftHaircapMossCrest / SoftSphagnumMossCrest / SoftMatMossCrest / SoftPillowMossCrest / SoftTuftMossCrest / SoftLedgeMossCrest / SoftCliffMossCrest / SoftTrailMossCrest / SoftPathMossCrest / SoftDitchMossCrest / SoftSwaleMossCrest / SoftHollowMossCrest / SoftKnollMossCrest / SoftRidgeMossCrest / SoftSlopeMossCrest / SoftTerraceMossCrest
- Honest stills: `ht-ios3d-look-v3atb.png` … `ht-ios3d-look-v3ati.png`
- Next: SoftGladeFernCrest densify stream

## SoftGladeFernCrest stream — tip `31f4a6dce` (batches 903–910)

- SoftGladeFernCrest / SoftWoodFernCrest / SoftLadyFernCrest / SoftMaidenFernCrest / SoftBrackenFernCrest / SoftSwordFernCrest / SoftChristmasFernCrest / SoftSensitiveFernCrest / SoftCinnamonFernCrest / SoftInterruptedFernCrest / SoftOstrichFernCrest / SoftRoyalFernCrest / SoftBeechFernCrest / SoftOakFernCrest / SoftMarshFernCrest / SoftChainFernCrest
- Honest stills: `ht-ios3d-look-v3atj.png` … `ht-ios3d-look-v3atq.png`
- Next: Soft densify continues

## SoftTreeClubmossCrest stream — tip `557c3b112` (batches 911–918)

- SoftTreeClubmossCrest / SoftSpikeMossCrest / SoftHorsetailCrest / SoftScouringRushCrest / SoftLiverwortCrest / SoftThallusCrest / SoftMarchantiaCrest / SoftRicciaCrest / SoftHornwortCrest / SoftAnthocerosCrest / SoftQuillwortCrest / SoftIsoetesCrest / SoftSelaginellaCrest / SoftLycopodiumCrest / SoftGroundCedarCrest / SoftRunningPineCrest
- Honest stills: `ht-ios3d-look-v3atr.png` … `ht-ios3d-look-v3aty.png`
- Continuous densify in-progress

## SoftFirMossCrest stream — tip `8c667ee46` (batches 919–926)

- SoftFirMossCrest / SoftPrincessPineCrest / SoftStaghornMossCrest / SoftGroundPineCrest / SoftWolfClawCrest / SoftCedarClubCrest / SoftFanClubCrest / SoftBogClubCrest / SoftAlpineClubCrest / SoftShiningClubCrest / SoftStiffClubCrest / SoftInterruptedClubCrest / SoftTreeLycopodCrest / SoftCreepingPineCrest / SoftTrailingClubCrest / SoftDeerhornCrest
- Honest stills: `ht-ios3d-look-v3atz.png` … `ht-ios3d-look-v3aug.png`

## SoftSoftRushCrest stream — tip `311135641` (batches 927–934)

- SoftSoftRushCrest / SoftHardRushCrest / SoftPathRushCrest / SoftJointedRushCrest / SoftToadRushCrest / SoftSlenderRushCrest / SoftBalticRushCrest / SoftSaltmarshRushCrest / SoftBlackRushCrest / SoftNeedleRushCrest / SoftThreeSquareCrest / SoftOlneyThreesquareCrest / SoftChairmakersRushCrest / SoftCommonRushCrest / SoftSoftStemBulrushCrest / SoftHardstemBulrushCrest
- Honest stills: `ht-ios3d-look-v3auh.png` … `ht-ios3d-look-v3auo.png`
- Continuous densify in-progress (Cordgrass timer tip was stale; continued from HEAD)

## SoftLovegrassCrest stream — tip `3ab113174` (batches 935–942)

- SoftLovegrassCrest / SoftSideOatsCrest / SoftSideoatsGramaCrest / SoftBlueGramaCrest / SoftHairyGramaCrest / SoftPrairieJunegrassCrest / SoftNeedleAndThreadCrest / SoftPorcupineGrassCrest / SoftGreenNeedleCrest / SoftSandDropseedCrest / SoftAlkaliSacatonCrest / SoftInlandSaltgrassCrest / SoftSeasideArrowgrassCrest / SoftWidgeongrassCrest / SoftEelgrassCrest / SoftSurfgrassCrest
- Honest stills: `ht-ios3d-look-v3aup.png` … `ht-ios3d-look-v3auw.png`
- Continuous densify in-progress

## SoftFarroCrest stream — tip `11e7a2701` (batches 943–950)

- SoftFarroCrest / SoftPearlMilletCrest / SoftFoxtailMilletCrest / SoftProsoMilletCrest / SoftTeffCrest / SoftFonioCrest / SoftJobstearsCrest / SoftAmaranthGrainCrest / SoftCanarySeedCrest / SoftChiaSeedCrest / SoftSafflowerCrest / SoftFlaxGrainCrest / SoftHulledBarleyCrest / SoftHullessBarleyCrest / SoftWinterRyeCrest / SoftSpringRyeCrest
- Honest stills: `ht-ios3d-look-v3aux.png` … `ht-ios3d-look-v3ave.png`

## SoftNakedOatCrest stream — tip `84adada19` (batches 951–958)

- SoftNakedOatCrest / SoftBlackOatCrest / SoftRedOatCrest / SoftBeardedWheatCrest / SoftClubWheatCrest / SoftPolishWheatCrest / SoftPersianWheatCrest / SoftSoftWheatCrest / SoftHardRedWheatCrest / SoftHardWhiteWheatCrest / SoftSoftWhiteWheatCrest / SoftClubheadWheatCrest / SoftTurgidWheatCrest / SoftMachaWheatCrest / SoftSpeltberryCrest / SoftEmmerberryCrest
- Honest stills: `ht-ios3d-look-v3avf.png` … `ht-ios3d-look-v3avm.png`
- Continuous densify in-progress (RyeCrest timer tip was stale/taken)

## SoftEinkornberryCrest stream — tip `9de422784` (batches 959–966)

- SoftEinkornberryCrest / SoftRivetWheatCrest / SoftConeWheatCrest / SoftPoulardWheatCrest / SoftVavilovWheatCrest / SoftShotWheatCrest / SoftKhorasanCrest / SoftTimopheeviiCrest / SoftZhukovskyCrest / SoftUrartuWheatCrest / SoftDicoccumCrest / SoftMonococcumCrest / SoftCompactumCrest / SoftSphaerococcumCrest / SoftIspahanicumCrest / SoftVaviloviiCrest
- Honest stills: `ht-ios3d-look-v3avn.png` … `ht-ios3d-look-v3avu.png`
- Continuous densify in-progress

## SoftNagaViperCrest / chili bloom streams — tip `86014be2c` (batches 967–990)

- SoftNagaViperCrest … SoftGuajilloBloomCrest (967–974); SoftPasillaBloomCrest … SoftAleppoBloomCrest (975–982); SoftUrfaBloomCrest … SoftNardelloBloomCrest (983–990)
- Honest stills: `ht-ios3d-look-v3avv.png` … `ht-ios3d-look-v3aws.png`
- Continuous densify in-progress (TabascoCrest timer tip was stale/taken — used free chili Bloom variants)

## SoftNamekoCrest mushroom streams — tip `52425e00b` (batches 991–1014)

- SoftNamekoCrest … SoftWaxCapCrest (991–998); SoftHygrocybeCrest … SoftBirchPolyporeCrest (999–1006); SoftTinderPolyporeCrest … SoftCandleSnuffCrest (1007–1014)
- Honest stills: `ht-ios3d-look-v3awt.png` … `ht-ios3d-look-v3axq.png`
- Continuous densify in-progress (ChagaCrest timer tip was stale/taken)

## SoftDeadMansFingers / SoftSlimeMold streams — tip `a703a9f34` (batches 1015–1038)

- SoftDeadMansFingersCrest … SoftLeafyJellyCrest (1015–1022); SoftSlimeMoldCrest … SoftPinkSlimeCrest (1023–1030); SoftCeratiomyxaCrest … SoftEnteridiumCrest (1031–1038)
- Honest stills: `ht-ios3d-look-v3axr.png` … `ht-ios3d-look-v3ayo.png`
- Continuous densify in-progress (SoftMossCrest timer tip was stale/taken)

## SoftCrustoseLichen / SoftCetraria streams — tip `b76b23e96` (batches 1039–1062)

- SoftCrustoseLichenCrest … SoftSquamuloseLichenCrest (1039–1046); SoftCetrariaCrest … SoftAsahineaCrest (1047–1054); SoftDactylinaCrest … SoftLecanactisCrest (1055–1062)
- Honest stills: `ht-ios3d-look-v3ayp.png` … `ht-ios3d-look-v3azm.png`
- Continuous densify in-progress (SoftFruticoseCrest timer tip was stale/taken)

## SoftBritishSoldiers / SoftFreeloader / SoftLecanora streams — tip `eeb7913a9` (batches 1063–1086)

- SoftBritishSoldiersCrest … SoftPeltLichenCrest (1063–1070); SoftFreeloaderCrest … SoftCombeaCrest (1071–1078); SoftLecanoraCrest … SoftNiormaCrest (1079–1086)
- Honest stills: `ht-ios3d-look-v3azn.png` … `ht-ios3d-look-v3bak.png`
- Continuous densify in-progress (SoftCoralLichenCrest timer tip was stale/taken)

## SoftRusavskia / SoftWellMoss / SoftBridleMoss streams — tip `acac56330` (batches 1087–1110)

- SoftRusavskiaCrest … SoftStepMossCrest (1087–1094); SoftWellMossCrest … SoftSaddleMossCrest (1095–1102); SoftBridleMossCrest … SoftHayMossCrest (1103–1110)
- Honest stills: `ht-ios3d-look-v3bal.png` … `ht-ios3d-look-v3bbi.png`
- Continuous densify in-progress (SoftPebbleMossCrest timer tip was stale/taken)

## SoftOatMoss / SoftLaneMoss / SoftStreamsideMoss streams — tip `2b9ade851` (batches 1111–1134)

- SoftOatMossCrest … SoftNailMossCrest (1111–1118); SoftLaneMossCrest … SoftDitchbankMossCrest (1119–1126); SoftStreamsideMossCrest … SoftSaltmarshMossCrest (1127–1134)
- Honest stills: `ht-ios3d-look-v3bbj.png` … `ht-ios3d-look-v3bcg.png`
- Continuous densify in-progress

## SoftDuneMoss / SoftAlpineFell / SoftGlacierMoss streams — tip `425bcec90` (batches 1135–1158)

- SoftDuneMossCrest … SoftArchMossCrest (1135–1142); SoftAlpineFellMossCrest … SoftFellfieldMossCrest (1143–1150); SoftGlacierMossCrest … SoftPingoMossCrest (1151–1158)
- Honest stills: `ht-ios3d-look-v3bch.png` … `ht-ios3d-look-v3bde.png`
- Continuous densify in-progress

## SoftPolygonMoss / SoftDesertPavement / SoftMesaMoss streams — tip `1305e9262` (batches 1159–1182)

- SoftPolygonMossCrest … SoftGlazeIceMossCrest (1159–1166); SoftDesertPavementMossCrest … SoftBadlandsMossCrest (1167–1174); SoftMesaMossCrest … SoftAlcoveMossCrest (1175–1182)
- Honest stills: `ht-ios3d-look-v3bdf.png` … `ht-ios3d-look-v3bec.png`
- Continuous densify in-progress

## SoftAmphitheaterMoss / SoftSandstoneMoss / SoftGraniteMoss streams — tip `d9c6c716c` (batches 1183–1206)

- SoftAmphitheaterMossCrest … SoftCrossbedMossCrest (1183–1190); SoftSandstoneMossCrest … SoftBitumenMossCrest (1191–1198); SoftGraniteMossCrest … SoftSerpentineMossCrest (1199–1206)
- Honest stills: `ht-ios3d-look-v3bed.png` … `ht-ios3d-look-v3bfa.png`
- Continuous densify in-progress

## SoftGabbroMoss / SoftQuartzMoss / SoftAgateMoss streams — tip `fbf11c700` (batches 1207–1230)

- SoftGabbroMossCrest … SoftBoniniteMossCrest (1207–1214); SoftQuartzMossCrest … SoftJasperMossCrest (1215–1222); SoftAgateMossCrest … SoftAmazoniteMossCrest (1223–1230)
- Honest stills: `ht-ios3d-look-v3bfb.png` … `ht-ios3d-look-v3bfy.png`
- Continuous densify in-progress

## SoftMoonstoneMoss / SoftOreMoss / SoftNativeMetal streams — tip `461fef8db` (batches 1231–1254)

- SoftMoonstoneMossCrest … SoftPyrrhotiteMossCrest (1231–1238); SoftChalcopyriteMossCrest … SoftSideriteMossCrest (1239–1246); SoftNativeCopperMossCrest … SoftFossilMossCrest (1247–1254)
- Honest stills: `ht-ios3d-look-v3bfz.png` … `ht-ios3d-look-v3bgw.png`
- Continuous densify in-progress

## SoftTrilobiteMoss / SoftDinosaurBone / SoftStromatolite streams — tip `a961780c8` (batches 1255–1278)

- SoftTrilobiteMossCrest … SoftMoldMossCrest (1255–1262); SoftDinosaurBoneMossCrest … SoftCoccolithMossCrest (1263–1270); SoftStromatoliteMossCrest … SoftCavePearlMossCrest (1271–1278)
- Honest stills: `ht-ios3d-look-v3bgx.png` … `ht-ios3d-look-v3bhu.png`
- Continuous densify in-progress

## SoftCaveForm / SoftLightMoss / SoftSeasonMoss streams — tip `6d5f7c5ba` (batches 1279–1302)

- SoftSodaStrawMossCrest … SoftMirabiliteMossCrest (1279–1286); SoftMorningMistMossCrest … SoftTwilightMossCrest (1287–1294); SoftDawnChorusMossCrest … SoftStillLakeMossCrest (1295–1302)
- Honest stills: `ht-ios3d-look-v3bhv.png` … `ht-ios3d-look-v3bic.png`
- Continuous densify in-progress

## SoftWaterwayMoss / SoftRanchGear streams — tip `76c1dc637` (batches 1303–1318)

- SoftCreekBendMossCrest … SoftRiffleMossCrest (1303–1310); SoftFencepostMossCrest … SoftBootScraperMossCrest (1311–1318)
- Honest stills: `ht-ios3d-look-v3bid.png` … `ht-ios3d-look-v3bik.png`
- Continuous densify in-progress

## SoftGardenTool / SoftPlayYard streams — tip `f8b63fbd4` (batches 1319–1334)

- SoftWheelbarrowMossCrest … SoftWashLineMossCrest (1319–1326); SoftPicnicTableMossCrest … SoftWagonWheelMossCrest (1327–1334) incl. SoftHopscotch / SoftTireSwing / SoftClotheslineExpand / SoftPottingShelf
- Honest stills: `ht-ios3d-look-v3bil.png` … `ht-ios3d-look-v3bis.png`
- Continuous densify in-progress

## SoftYardAccent / SoftPathGarden streams — tip `53019fe38` (batches 1335–1350)

- SoftLanternHookMossCrest … SoftHummingFeederMossCrest (1335–1342); SoftSteppingStoneMossCrest … SoftLatticePanelMossCrest (1343–1350)
- Honest stills: `ht-ios3d-look-v3bit.png` … `ht-ios3d-look-v3bja.png`
- Continuous densify in-progress

## SoftCampTrail stream — tip `ec8e2cb28` (batches 1351–1358)

- SoftFirepitRingMossCrest … SoftLookoutPostMossCrest (1351–1358)
- Continuous densify in-progress

## SoftTackGroom stream — tip `6d5e8fafe` (batches 1359–1366)

- SoftSaddleBlanketMossCrest … SoftLeadRopeMossCrest (1359–1366)
- Continuous densify in-progress

## SoftStableYard / SoftShowRing / SoftYardBird / SoftWildlife streams — tip `1018ed542` (batches 1367–1398)

- SoftFeedBucketMossCrest … SoftSaddlePadRackMossCrest (1367–1374); SoftPonyClubMossCrest … SoftSurcingleMossCrest (1375–1382); SoftMeadowLarkMossCrest … SoftCardinalMossCrest (1383–1390); SoftChipmunkMossCrest … SoftSalamanderMossCrest (1391–1398)
- Honest stills: `ht-ios3d-look-v3bjb.png` … `ht-ios3d-look-v3bji.png`
- Continuous densify in-progress

## SoftInsectWing / SoftPollinator / SoftButterfly / SoftMothPupa streams — tip `9bd320a73` (batches 1399–1430)

- SoftDragonflyMossCrest … SoftStagBeetleMossCrest (1399–1406); SoftBumblebeeMossCrest … SoftLeafhopperMossCrest (1407–1414); SoftMonarchMossCrest … SoftBuckeyeMossCrest (1415–1422); SoftLunaMothMossCrest … SoftPupaCaseMossCrest (1423–1430)
- Honest stills: `ht-ios3d-look-v3bjj.png` … `ht-ios3d-look-v3bjq.png`
- Continuous densify in-progress

## SoftSeedCone / SoftBerryVine / SoftHarvestCrate / SoftKitchenPantry streams — tip `dad458fed` (batches 1431–1462)

- SoftMilkweedPodMossCrest … SoftJuniperBerryMossCrest (1431–1438); SoftRoseHipMossCrest … SoftBayberryMossCrest (1439–1446); SoftAppleCrateMossCrest … SoftMarketStallMossCrest (1447–1454); SoftMilkCanMossCrest … SoftRollingPinMossCrest (1455–1462)
- Honest stills: `ht-ios3d-look-v3bjr.png` … `ht-ios3d-look-v3bjy.png`
- Continuous densify in-progress

## SoftSewingCraft / SoftPorchFurn / SoftYardWeather / SoftFarrier streams — tip `db0d6fc7b` (batches 1463–1494)

- SoftQuiltRackMossCrest … SoftPatchworkMossCrest (1463–1470); SoftRockingChairMossCrest … SoftStormSashMossCrest (1471–1478); SoftWeatherVaneMossCrest … SoftSawhorseMossCrest (1479–1486); SoftAnvilMossCrest … SoftToeClipMossCrest (1487–1494)
- Honest stills: `ht-ios3d-look-v3bjz.png` … `ht-ios3d-look-v3bkg.png`
- Continuous densify in-progress

## SoftPaddockPath / SoftHarnessCart / SoftBoatDock / SoftPicnic streams — tip `5ba8990cf` (batches 1495–1526)

- SoftBridlePathMossCrest … SoftShadeClothMossCrest (1495–1502); SoftSleighBellMossCrest … SoftKingPinMossCrest (1503–1510); SoftRowboatMossCrest … SoftLandingNetMossCrest (1511–1518); SoftPicnicHamperMossCrest … SoftSugarBowlMossCrest (1519–1526)
- Honest stills: `ht-ios3d-look-v3bkh.png` … `ht-ios3d-look-v3bko.png`
- Continuous densify in-progress

## SoftFolkMusic / SoftSchoolhouse / SoftCoachRoad / SoftFestival streams — tip `3011e1dbd` (batches 1527–1558)

- SoftMusicStandMossCrest … SoftRosinCakeMossCrest (1527–1534); SoftSchoolBellMossCrest … SoftMagnifierMossCrest (1535–1542); SoftMailPouchMossCrest … SoftTravelRugMossCrest (1543–1550); SoftLanternParadeMossCrest … SoftFairBoothMossCrest (1551–1558)
- Honest stills: `ht-ios3d-look-v3bkp.png` … `ht-ios3d-look-v3bkw.png`
- Continuous densify in-progress

## SoftWinterFest / SoftSpringFest / SoftSummerEve / SoftAutumnFest streams — tip `3e6adad3e` (batches 1559–1590)

- SoftIceSkateMossCrest … SoftGingerbreadMossCrest (1559–1566); SoftSpringLambMossCrest … SoftJuneBugMossCrest (1567–1574); SoftLemonadeStandMossCrest … SoftFirepitGlowMossCrest (1575–1582); SoftMapleLeafMossCrest … SoftPlaidThrowMossCrest (1583–1590)
- Honest stills: `ht-ios3d-look-v3bkx.png` … `ht-ios3d-look-v3ble.png`
- Continuous densify in-progress

## SoftHarborShip / SoftTideLife / SoftShoreDune / SoftShoreBird streams — tip `5a4b6676b` (batches 1591–1622)

- SoftLighthouseMossCrest … SoftMizzenMossCrest (1591–1598); SoftTidePoolMossCrest … SoftLimpetMossCrest (1599–1606); SoftDriftwoodMossCrest … SoftShellBucketMossCrest (1607–1614); SoftOspreyNestMossCrest … SoftBitternMossCrest (1615–1622)
- Honest stills: `ht-ios3d-look-v3blf.png` … `ht-ios3d-look-v3blm.png`
- Continuous densify in-progress

## SoftWoodsGame / SoftRaptorSong / SoftTrailHike / SoftCampKit streams — tip `d7990b76d` (batches 1623–1654)

- SoftBeaverLodgeMossCrest … SoftPheasantMossCrest (1623–1630); SoftOwlPelletMossCrest … SoftNuthatchPairMossCrest (1631–1638); SoftTrailCairnMossCrest … SoftCampSpurMossCrest (1639–1646); SoftBedrollMossCrest … SoftJerkyPouchMossCrest (1647–1654)
- Honest stills: `ht-ios3d-look-v3bln.png` … `ht-ios3d-look-v3blu.png`
- Continuous densify in-progress

## SoftHikeGear / SoftFieldArt / SoftTeaGarden / SoftClimbBloom streams — tip `e16c18fa5` (batches 1655–1686)

- SoftCanteenMossCrest … SoftTrailMapCaseMossCrest (1655–1662); SoftBinocularCaseMossCrest … SoftSunHatMossCrest (1663–1670); SoftTeaTrayMossCrest … SoftPetalPlateMossCrest (1671–1678); SoftRoseTrellisMossCrest … SoftDahliaMossCrest (1679–1686)
- Honest stills: `ht-ios3d-look-v3blv.png` … `ht-ios3d-look-v3bmc.png`
- Continuous densify in-progress

## SoftHerbBed / SoftBerryPatch / SoftBorderBloom / SoftWetlandBloom streams — tip `029629b02` (batches 1687–1718)

- SoftLavenderRowMossCrest … SoftChamomileMossCrest (1687–1694); SoftStrawberryMossCrest … SoftQuinceMossCrest (1695–1702); SoftSunflowerMossCrest … SoftRanunculusMossCrest (1703–1710); SoftLilyPadMossCrest … SoftDutchmanMossCrest (1711–1718)
- Honest stills: `ht-ios3d-look-v3bmd.png` … `ht-ios3d-look-v3bmk.png`
- Continuous densify in-progress

## SoftLawnBloom / SoftPrairieBloom / SoftPrairieGrass / SoftCloverLegume streams — tip `3f37384e2` (batches 1719–1750)

- SoftVioletBedMossCrest … SoftChamomileLawnMossCrest (1719–1726); SoftGoldenrodMossCrest … SoftBlackEyedMossCrest (1727–1734); SoftSwitchgrassMossCrest … SoftCanarygrassMossCrest (1735–1742); SoftCloverPatchMossCrest … SoftPartridgePeaMossCrest (1743–1750)
- Honest stills: `ht-ios3d-look-v3bml.png` … `ht-ios3d-look-v3bms.png`
- Continuous densify in-progress

## SoftTrefoil / SoftVetch / SoftSenna / SoftGroundnut streams — tip `da1bad812` (batches 1751–1766)

- SoftTickTrefoilMossCrest … SoftLotusCloverMossCrest (1751–1758); SoftCrownVetchMossCrest … SoftAmphicarpaeaMossCrest (1759–1766)
- Honest stills: `ht-ios3d-look-v3bmt.png` … `ht-ios3d-look-v3bna.png`
- Continuous densify in-progress

## SoftBean / SoftPea / SoftLentil / SoftSoy streams — tip `57c527494` (batches 1767–1782)

- SoftLimaBeanMossCrest … SoftYardlongBeanMossCrest (1767–1782)
- Honest stills: `ht-ios3d-look-v3bnb.png` … `ht-ios3d-look-v3bni.png`
- Continuous densify in-progress

## SoftWingedBean / SoftDal / SoftBeanRow streams — tip `6694c6f16` (batches 1783–1798)

- SoftWingedBeanMossCrest … SoftScarletRowMossCrest (1783–1798)
- Honest stills: `ht-ios3d-look-v3bnj.png` … `ht-ios3d-look-v3bnq.png`
- Continuous densify in-progress

## SoftGrainRow streams — tip `349fccca8` (batches 1799–1814)

- SoftBarleyRowMossCrest … SoftWildRiceRowMossCrest (1799–1814)
- Honest stills: `ht-ios3d-look-v3bnr.png` … `ht-ios3d-look-v3bny.png`
- Continuous densify in-progress

## SoftRiceRow / SoftSeedRow streams — tip `8423b16d9` (batches 1815–1830)

- SoftUplandRiceRowMossCrest … SoftCardamomRowMossCrest (1815–1830)
- Honest stills: `ht-ios3d-look-v3bnz.png` … `ht-ios3d-look-v3bog.png`
- Continuous densify in-progress

## SoftSpiceRow / SoftHerbRow streams — tip `aedd84c16` (batches 1831–1846)

- SoftVanillaRowMossCrest … SoftChervilRowMossCrest (1831–1846)
- Honest stills: `ht-ios3d-look-v3boh.png` … `ht-ios3d-look-v3boo.png`
- Continuous densify in-progress

## SoftKitchenHerb / SoftGardenGreen streams — tip `d882c6273` (batches 1847–1862)

- SoftBasilRowMossCrest … SoftChamomileRowMossCrest (1847–1862)
- Honest stills: `ht-ios3d-look-v3bop.png` … `ht-ios3d-look-v3bow.png`
- Continuous densify in-progress

## SoftBrassica / SoftRoot / SoftVineCrop streams — tip `ec344dbc3` (batches 1863–1878)

- SoftCabbageRowMossCrest … SoftPepperBushRowMossCrest (1863–1878)
- Honest stills: `ht-ios3d-look-v3box.png` … `ht-ios3d-look-v3bpe.png`
- Continuous densify in-progress

## SoftOrchard / SoftBerryRow streams — tip `7debbaed3` (batches 1879–1894)

- SoftAppleRowMossCrest … SoftCloudberryRowMossCrest (1879–1894)
- Honest stills: `ht-ios3d-look-v3bpf.png` … `ht-ios3d-look-v3bpm.png`
- Continuous densify in-progress

## SoftNutRow / SoftCitrusRow / SoftGrapeRow streams — tip `4eea0bdf7` (batches 1895–1910)

- SoftWalnutRowMossCrest … SoftScuppernongRowMossCrest (1895–1910)
- Honest stills: `ht-ios3d-look-v3bpn.png` … `ht-ios3d-look-v3bpu.png`
- Continuous densify in-progress

## SoftOlive / SoftTropicalOrchard streams — tip `18276c69d` (batches 1911–1926)

- SoftOliveRowMossCrest … SoftPitayaRowMossCrest (1911–1926)
- Honest stills: `ht-ios3d-look-v3bpv.png` … `ht-ios3d-look-v3bqc.png`
- Continuous densify in-progress

## SoftBamboo / SoftRose / SoftHedge streams — tip `836df560a` (batches 1927–1942)

- SoftBambooGroveMossCrest … SoftPrivetHedgeMossCrest (1927–1942)
- Honest stills: `ht-ios3d-look-v3bqd.png` … `ht-ios3d-look-v3bqk.png`
- Continuous densify in-progress

## SoftGardenStructure streams — tip `ee1d46e3d` (batches 1943–1958)

- SoftLavenderHedgeMossCrest … SoftStileGateMossCrest (1943–1958)
- Honest stills: `ht-ios3d-look-v3bql.png` … `ht-ios3d-look-v3bqs.png`
- Continuous densify in-progress

## SoftPath / SoftGardenEdge streams — tip `2babadc15` (batches 1959–1974)

- SoftStonePathMossCrest … SoftBarkPathMossCrest (1959–1974)
- Honest stills: `ht-ios3d-look-v3bqt.png` … `ht-ios3d-look-v3bra.png`
- Continuous densify in-progress

## SoftFarmOutbuilding streams — tip `c17ce54a1` (batches 1975–1990)

- SoftFeedSiloMossCrest … SoftFarrierShopMossCrest (1975–1990)
- Honest stills: `ht-ios3d-look-v3brb.png` … `ht-ios3d-look-v3bri.png`
- Continuous densify in-progress

## SoftEquestrian streams — tip `25cda787f` (batches 1991–2006)

- SoftBlacksmithForgeMossCrest … SoftManureForkMossCrest (1991–2006)
- Honest stills: `ht-ios3d-look-v3brj.png` … `ht-ios3d-look-v3brq.png`
- Continuous densify in-progress

## SoftStableGear / SoftTack streams — tip `e2d911841` (batches 2007–2038)

- SoftWheelBarrowMossCrest … SoftOatScoopMossCrest (2007–2022); SoftBranMashMossCrest … SoftCurbChainMossCrest (2023–2038)
- Honest stills: `ht-ios3d-look-v3brr.png` … `ht-ios3d-look-v3bry.png`
- Continuous densify in-progress

## SoftBitBridle / SoftSaddle streams — tip `865da9d7b` (batches 2039–2070)

- SoftNosebandMossCrest … SoftLeatherReinMossCrest (2039–2054); SoftWesternSaddleMossCrest … SoftCantleBagMossCrest (2055–2070)
- Honest stills: `ht-ios3d-look-v3brz.png` … `ht-ios3d-look-v3bsg.png`
- Continuous densify in-progress

## SoftArena / SoftVetBay streams — tip `56d325ba3` (batches 2071–2102)

- SoftCavalettiPoleMossCrest … SoftCornerMarkerMossCrest (2071–2086); SoftCenterLineMossCrest … SoftVetKitMossCrest (2087–2102)
- Honest stills: `ht-ios3d-look-v3bsh.png` … `ht-ios3d-look-v3bso.png`
- Continuous densify in-progress

## SoftGroomCare / SoftShowPad streams — tip `4187ff9a5` (batches 2103–2134)

- SoftGroomTowelMossCrest … SoftLinimentBottleMossCrest (2103–2118); SoftShowSheenMossCrest … SoftBridleNumberMossCrest (2119–2134)
- Honest stills: `ht-ios3d-look-v3bsp.png` … `ht-ios3d-look-v3bsw.png`
- Continuous densify in-progress

## SoftShowKit / SoftLeatherCare streams — tip `07928ea57` (batches 2135–2166)

- SoftSaddleTicketMossCrest … SoftHuntCapMossCrest (2135–2150); SoftSkullCapMossCrest … SoftFlyTrapMossCrest (2151–2166)
- Honest stills: `ht-ios3d-look-v3bsx.png` … `ht-ios3d-look-v3bte.png`
- Continuous densify in-progress

## SoftBarnWildlife / SoftSongbird streams — tip `50d921d9c` (batches 2167–2198)

- SoftMosquitoCoilMossCrest … SoftRobinShelfMossCrest (2167–2182); SoftNuthatchBoxMossCrest … SoftThrasherNestMossCrest (2183–2198)
- Honest stills: `ht-ios3d-look-v3btf.png` … `ht-ios3d-look-v3btm.png`
- Continuous densify in-progress

## SoftPasserine / SoftRaptor streams — tip `ced402790` (batches 2199–2230)

- SoftWarblerCupMossCrest … SoftHawkNestMossCrest (2199–2214); SoftOwlRoostMossCrest … SoftPhoebeLedgeMossCrest (2215–2230)
- Honest stills: `ht-ios3d-look-v3btn.png` … `ht-ios3d-look-v3btu.png`
- Continuous densify in-progress


## SoftShorebird / SoftWader streams — tip `813b41081` (batches 2231–2262)

- SoftKingbirdPerchMossCrest … SoftCurlewNestMossCrest (2231–2246); SoftWhimbrelNestMossCrest … SoftChukarPenMossCrest (2247–2262)
- Honest stills: `ht-ios3d-look-v3btv.png` … `ht-ios3d-look-v3bty.png`
- Continuous densify in-progress

## SoftGamebird / SoftFancyPigeon streams — tip `813b41081` (batches 2263–2294)

- SoftFrancolinPenMossCrest … SoftHomingPigeonMossCrest (2263–2278); SoftFantailDoveMossCrest … SoftViennaPigeonMossCrest (2279–2294)
- Honest stills: `ht-ios3d-look-v3btz.png` … `ht-ios3d-look-v3buc.png`
- Continuous densify in-progress


## SoftShowPigeon / SoftEuroTumbler streams — tip `83b7d735b` (batches 2295–2326)

- SoftFlorentinePigeonMossCrest … SoftSerbianTumblerMossCrest (2295–2310); SoftBulgarianTumblerMossCrest … SoftLimburgTumblerMossCrest (2311–2326)
- Honest stills: `ht-ios3d-look-v3bud.png` … `ht-ios3d-look-v3bug.png`
- Continuous densify in-progress

## SoftFeedCare / SoftRugPad streams — tip `83b7d735b` (batches 2327–2358)

- SoftMineralLickMossCrest … SoftLinimentRubMossCrest (2327–2342); SoftMudFeverCreamMossCrest … SoftLatigoWrapMossCrest (2343–2358)
- Honest stills: `ht-ios3d-look-v3buh.png` … `ht-ios3d-look-v3buk.png`
- Continuous densify in-progress


## SoftTrainTack / SoftDriving streams — tip `09e2b140c` (batches 2359–2390)

- SoftOffsideBilletMossCrest … SoftBreechingSetMossCrest (2359–2374); SoftTraceCarrierMossCrest … SoftTandemBarMossCrest (2375–2390)
- Honest stills: `ht-ios3d-look-v3bul.png` … `ht-ios3d-look-v3buo.png`
- Continuous densify in-progress

## SoftCollar / SoftHarnessKit streams — tip `09e2b140c` (batches 2391–2422)

- SoftUnicornBarMossCrest … SoftBreastCollarSetMossCrest (2391–2406); SoftTeamHarnessMossCrest … SoftHayWagonMossCrest (2407–2422)
- Honest stills: `ht-ios3d-look-v3bup.png` … `ht-ios3d-look-v3bus.png`
- Continuous densify in-progress


## SoftFarmTool / SoftFarmGear streams — tip `84354ee80` (batches 2423–2454)

- SoftGrainWagonMossCrest … SoftTwineBoxMossCrest (2423–2438); SoftBaleSpearMossCrest … SoftFlywheelRimMossCrest (2439–2454)
- Honest stills: `ht-ios3d-look-v3but.png` … `ht-ios3d-look-v3buw.png`
- Continuous densify in-progress

## SoftForgeBay / SoftSmithKit streams — tip `84354ee80` (batches 2455–2486)

- SoftForgeHoodMossCrest … SoftSlackTubMossCrest (2455–2470); SoftCoalRakeMossCrest … SoftWhetstoneMossCrest (2471–2486)
- Honest stills: `ht-ios3d-look-v3bux.png` … `ht-ios3d-look-v3bva.png`
- Continuous densify in-progress


## SoftShoeTool / SoftShoeType streams — tip `a675e1568` (batches 2487–2518)

- SoftStropBoardMossCrest … SoftRacingPlateMossCrest (2487–2502); SoftAluminumPlateMossCrest … SoftWerkmanWarriorMossCrest (2503–2518)
- Honest stills: `ht-ios3d-look-v3bvb.png` … `ht-ios3d-look-v3bve.png`
- Continuous densify in-progress

## SoftBootBrand / SoftVetCare streams — tip `a675e1568` (batches 2519–2550)

- SoftStCroixEventerMossCrest … SoftGauzeRollMossCrest (2519–2534); SoftElastikonRollMossCrest … SoftHibiclensWashMossCrest (2535–2550)
- Honest stills: `ht-ios3d-look-v3bvf.png` … `ht-ios3d-look-v3bvi.png`
- Continuous densify in-progress


## SoftVetKit / SoftLabBay streams — tip `dd5a366b7` (batches 2551–2582)

- SoftSutureKitMossCrest … SoftWEEVacMossCrest (2551–2566); SoftVEEVacMossCrest … SoftLeadGlovesMossCrest (2567–2582)
- Honest stills: `ht-ios3d-look-v3bvj.png` … `ht-ios3d-look-v3bvm.png`
- Continuous densify in-progress

## SoftDental / SoftHobbleFence streams — tip `dd5a366b7` (batches 2583–2614)

- SoftThyroidCollarMossCrest … SoftWarBridleMossCrest (2583–2598); SoftBreedingHobbleMossCrest … SoftSnapLatchMossCrest (2599–2614)
- Honest stills: `ht-ios3d-look-v3bvn.png` … `ht-ios3d-look-v3bvq.png`
- Continuous densify in-progress


## SoftHardware / SoftFastener streams — tip `aad6d9be0` (batches 2615–2646)

- SoftPanicSnapMossCrest … SoftFlatWasherMossCrest (2615–2630); SoftStarWasherMossCrest … SoftFuelFilterMossCrest (2631–2646)
- Honest stills: `ht-ios3d-look-v3bvr.png` … `ht-ios3d-look-v3bvu.png`
- Continuous densify in-progress

## SoftEngine / SoftFittingLube streams — tip `aad6d9be0` (batches 2647–2678)

- SoftCabinFilterMossCrest … SoftFlareFittingMossCrest (2647–2662); SoftCompressionFittingMossCrest … SoftWDSprayMossCrest (2663–2678)
- Honest stills: `ht-ios3d-look-v3bvv.png` … `ht-ios3d-look-v3bvy.png`
- Continuous densify in-progress


## SoftShopClean / SoftPowerTool streams — tip `336f1337a` (batches 2679–2710)

- SoftBrakeCleanerMossCrest … SoftFClampMossCrest (2679–2694); SoftGClampMossCrest … SoftPozidrivBitMossCrest (2695–2710)
- Honest stills: `ht-ios3d-look-v3bvz.png` … `ht-ios3d-look-v3bwc.png`
- Continuous densify in-progress

## SoftHandTool / SoftShopPPE streams — tip `336f1337a` (batches 2711–2742)

- SoftNutDriverMossCrest … SoftRetainingRingMossCrest (2711–2726); SoftSnapRingPliersMossCrest … SoftRollCabMossCrest (2727–2742)
- Honest stills: `ht-ios3d-look-v3bwd.png` … `ht-ios3d-look-v3bwg.png`
- Continuous densify in-progress


## SoftMeasure / SoftLevelHammer streams — tip `d18da5419` (batches 2743–2774)

- SoftTopChestMossCrest … SoftPlumbBobMossCrest (2743–2758); SoftLineLevelMossCrest … SoftDrillingHammerMossCrest (2759–2774)
- Honest stills: `ht-ios3d-look-v3bwh.png` … `ht-ios3d-look-v3bwk.png`
- Continuous densify in-progress

## SoftPryChisel / SoftPlaneSaw streams — tip `d18da5419` (batches 2775–2806)

- SoftNailPullerMossCrest … SoftParingChiselMossCrest (2775–2790); SoftFirmerChiselMossCrest … SoftJigsawBladeMossCrest (2791–2806)
- Honest stills: `ht-ios3d-look-v3bwl.png` … `ht-ios3d-look-v3bwo.png`
- Continuous densify in-progress


## SoftSawBit / SoftRouterJoin streams — tip `1d14a31b4` (batches 2807–2838)

- SoftBandSawBladeMossCrest … SoftFlushTrimMossCrest (2807–2822); SoftRoundoverBitMossCrest … SoftMiterClampSetMossCrest (2823–2838)
- Honest stills: `ht-ios3d-look-v3bwp.png` … `ht-ios3d-look-v3bws.png`
- Continuous densify in-progress

## SoftGlueTile / SoftPaintKit streams — tip `1d14a31b4` (batches 2839–2870)

- SoftWoodGlueMossCrest … SoftCaulkTubeMossCrest (2839–2854); SoftPainterTapeMossCrest … SoftMixingStickMossCrest (2855–2870)
- Honest stills: `ht-ios3d-look-v3bwt.png` … `ht-ios3d-look-v3bww.png`
- Continuous densify in-progress


## SoftPaintSand / SoftAbrasive streams — tip `330b89fb8` (batches 2871–2902)

- SoftPaintCanOpenerMossCrest … SoftFlapDiscMossCrest (2871–2886); SoftFlapWheelMossCrest … SoftAxeHandleMossCrest (2887–2902)
- Honest stills: `ht-ios3d-look-v3bwx.png` … `ht-ios3d-look-v3bxa.png`
- Continuous densify in-progress

## SoftAxeDig / SoftGardenTool streams — tip `330b89fb8` (batches 2903–2934)

- SoftFellingAxeMossCrest … SoftManureForkLongMossCrest (2903–2918); SoftCompostForkMossCrest … SoftDripEmitterMossCrest (2919–2934)
- Honest stills: `ht-ios3d-look-v3bxb.png` … `ht-ios3d-look-v3bxe.png`
- Continuous densify in-progress


## SoftIrrigation / SoftDrainscape streams — tip `3cfc322d7` (batches 2935–2950)

- SoftYValveMossCrest … SoftImpactSprinklerMossCrest (2935–2942); SoftOscillatorBarMossCrest … SoftJointSandMossCrest (2943–2950)
- Honest stills: `ht-ios3d-look-v3bxf.png` … `ht-ios3d-look-v3bxi.png`
- Continuous densify in-progress

## SoftHardscape / SoftNursery streams — tip `3cfc322d7` (batches 2951–2966)

- SoftFlagstonePadMossCrest … SoftThatchScarifierMossCrest (2951–2958); SoftAeratorSpikeMossCrest … SoftTreeWrapMossCrest (2959–2966)
- Honest stills: `ht-ios3d-look-v3bxj.png` … `ht-ios3d-look-v3bxm.png`
- Continuous densify in-progress


## SoftTrellis / SoftAmend streams — tip `984a38aa0` (batches 2967–2982)

- SoftBurlapWrapMossCrest … SoftClocheDomeMossCrest (2967–2974); SoftWallOWaterMossCrest … SoftAlfalfaMealMossCrest (2975–2982)
- Honest stills: `ht-ios3d-look-v3bxn.png` … `ht-ios3d-look-v3bxq.png`
- Continuous densify in-progress

## SoftBioControl / SoftNestBox streams — tip `984a38aa0` (batches 2983–2998)

- SoftCottonseedMealMossCrest … SoftJapaneseBeetleTrapMossCrest (2983–2990); SoftSlugTrapMossCrest … SoftFlickerNestMossCrest (2991–2998)
- Honest stills: `ht-ios3d-look-v3bxr.png` … `ht-ios3d-look-v3bxu.png`
- Continuous densify in-progress


## SoftAviary / SoftFieldKit streams — tip `56a048d00` (batches 2999–3014)

- SoftTitmouseNestMossCrest … SoftBirdBathBasinMossCrest (2999–3006); SoftBirdBathHeaterMossCrest … SoftBugSprayCaddyMossCrest (3007–3014)
- Honest stills: `ht-ios3d-look-v3bxv.png` … `ht-ios3d-look-v3bxy.png`
- Continuous densify in-progress

## SoftRanchKit / SoftPantry streams — tip `56a048d00` (batches 3015–3030)

- SoftSunscreenTubeMossCrest … SoftSoapDishMossCrest (3015–3022); SoftScrubBrushMossCrest … SoftSugarBinMossCrest (3023–3030)
- Honest stills: `ht-ios3d-look-v3bxz.png` … `ht-ios3d-look-v3byc.png`
- Continuous densify in-progress


## SoftCondiment / SoftKitchenTool streams — tip `bd6d8cd26` (batches 3031–3046)

- SoftOilCruetMossCrest … SoftTrivetStandMossCrest (3031–3038); SoftHotPadMossCrest … SoftPeelerHookMossCrest (3039–3046)
- Honest stills: `ht-ios3d-look-v3byd.png` … `ht-ios3d-look-v3byg.png`
- Continuous densify in-progress

## SoftBeverage / SoftTableware streams — tip `bd6d8cd26` (batches 3047–3062)

- SoftCanOpenerMossCrest … SoftMilkFrotherMossCrest (3047–3054); SoftToastRackMossCrest … SoftCakeServerMossCrest (3055–3062)
- Honest stills: `ht-ios3d-look-v3byh.png` … `ht-ios3d-look-v3byk.png`
- Continuous densify in-progress


## SoftServing / SoftBarCart streams — tip `d54d3c5c3` (batches 3063–3078)

- SoftPieServerMossCrest … SoftCarvingSetMossCrest (3063–3070); SoftSteakKnifeMossCrest … SoftDecanterBrushMossCrest (3071–3078)
- Honest stills: `ht-ios3d-look-v3byl.png` … `ht-ios3d-look-v3byo.png`
- Continuous densify in-progress

## SoftScullery / SoftBathKit streams — tip `d54d3c5c3` (batches 3079–3094)

- SoftGlassPolishMossCrest … SoftTowelRingMossCrest (3079–3086); SoftBathMatMossCrest … SoftIronRestMossCrest (3087–3094)
- Honest stills: `ht-ios3d-look-v3byp.png` … `ht-ios3d-look-v3bys.png`
- Continuous densify in-progress


## SoftEntry / SoftFixture streams — tip `32df2a88e` (batches 3095–3110)

- SoftStarchSprayMossCrest … SoftPictureWireMossCrest (3095–3102); SoftFrameHookMossCrest … SoftSurgeProtectorMossCrest (3103–3110)
- Honest stills: `ht-ios3d-look-v3byt.png` … `ht-ios3d-look-v3byw.png`
- Continuous densify in-progress

## SoftSafety / SoftWeatherPower streams — tip `32df2a88e` (batches 3111–3126)

- SoftNightLightMossCrest … SoftEyewashStationMossCrest (3111–3118); SoftExitSignMossCrest … SoftSolarPanelSmallMossCrest (3119–3126)
- Honest stills: `ht-ios3d-look-v3byx.png` … `ht-ios3d-look-v3bza.png`
- Continuous densify in-progress


## SoftPowerShop / SoftAutoTool streams — tip `c43c4367f` (batches 3127–3142)

- SoftChargeControllerMossCrest … SoftCreeperBoardMossCrest (3127–3134); SoftOilDrainPanMossCrest … SoftVacuumGaugeAutoMossCrest (3135–3142)
- Honest stills: `ht-ios3d-look-v3bzb.png` … `ht-ios3d-look-v3bze.png`
- Continuous densify in-progress

## SoftDiag / SoftFluidWire streams — tip `c43c4367f` (batches 3143–3158)

- SoftScanToolCaseMossCrest … SoftPowerSteeringFluidMossCrest (3143–3150); SoftTransFluidMossCrest … SoftSolderSleeveMossCrest (3151–3158)
- Honest stills: `ht-ios3d-look-v3bzf.png` … `ht-ios3d-look-v3bzi.png`
- Continuous densify in-progress


## SoftBitKit / SoftPunchLayout streams — tip `2c4c38f02` (batches 3159–3174)

- SoftCrimpToolMossCrest … SoftBoltExtractorMossCrest (3159–3166); SoftEasyOutMossCrest … SoftHeightGaugeMossCrest (3167–3174)
- Honest stills: `ht-ios3d-look-v3bzj.png` … `ht-ios3d-look-v3bzm.png`
- Continuous densify in-progress

## SoftMetrology / SoftMillClamp streams — tip `2c4c38f02` (batches 3175–3190)

- SoftDialIndicatorMossCrest … SoftPinGageSetMossCrest (3175–3182); SoftThreadWireMossCrest … SoftToeClampMossCrest (3183–3190)
- Honest stills: `ht-ios3d-look-v3bzn.png` … `ht-ios3d-look-v3bzq.png`
- Continuous densify in-progress


## SoftShopClamp / SoftWeldPPE streams — tip `232bd4003` (batches 3191–3206)

- SoftTSlotNutMossCrest … SoftPictureFrameClampMossCrest (3191–3198); SoftStrapClampWoodMossCrest … SoftStingerHandleMossCrest (3199–3206)
- Honest stills: `ht-ios3d-look-v3bzr.png` … `ht-ios3d-look-v3bzu.png`
- Continuous densify in-progress

## SoftMIGKit / SoftTIGKit streams — tip `232bd4003` (batches 3207–3222)

- SoftMIGGunMossCrest … SoftContactTipMossCrest (3207–3214); SoftGasDiffuserMossCrest … SoftFaceShieldWeldMossCrest (3215–3222)
- Honest stills: `ht-ios3d-look-v3bzv.png` … `ht-ios3d-look-v3bzy.png`
- Continuous densify in-progress


## SoftPlasma / SoftWeldMaint streams — tip `708c859c5` (batches 3223–3238)

- SoftPlasmaTorchMossCrest … SoftTurntableWeldMossCrest (3223–3230); SoftRotaryGroundMossCrest … SoftFlapDiscWeldMossCrest (3231–3238)
- Honest stills: `ht-ios3d-look-v3bzz.png` … `ht-ios3d-look-v3cac.png`
- Continuous densify in-progress

## SoftGrindKit / SoftAirTool streams — tip `708c859c5` (batches 3239–3254)

- SoftGrindingDiscWeldMossCrest … SoftCutoffToolAirMossCrest (3239–3246); SoftNibblerAirMossCrest … SoftInlineOilerMossCrest (3247–3254)
- Honest stills: `ht-ios3d-look-v3cad.png` … `ht-ios3d-look-v3cag.png`
- Continuous densify in-progress


## SoftAirPlant / SoftAirDryer streams — tip `4675138f2` (batches 3255–3270)

- SoftFilterAirMossCrest … SoftSightGlassAirMossCrest (3255–3262); SoftHourMeterAirMossCrest … SoftCrossAirMossCrest (3263–3270)
- Honest stills: `ht-ios3d-look-v3cah.png` … `ht-ios3d-look-v3cak.png`
- Continuous densify in-progress

## SoftAirFit / SoftAirHose streams — tip `4675138f2` (batches 3271–3286)

- SoftPlugAirMossCrest … SoftTruFlatePlugMossCrest (3271–3278); SoftLincolnPlugMossCrest … SoftHoseCaddyAirMossCrest (3279–3286)
- Honest stills: `ht-ios3d-look-v3cal.png` … `ht-ios3d-look-v3cao.png`
- Continuous densify in-progress


## SoftPaintBooth / SoftPaintPrep streams — tip `19cd6b048` (batches 3287–3302)

- SoftPaintGunAirMossCrest … SoftDropClothPaintMossCrest (3287–3294); SoftTackClothMossCrest … SoftSandingBlockPaintMossCrest (3295–3302)
- Honest stills: `ht-ios3d-look-v3cap.png` … `ht-ios3d-look-v3cas.png`
- Continuous densify in-progress

## SoftPaintMix / SoftPaintAdd streams — tip `19cd6b048` (batches 3303–3318)

- SoftGuideCoatMossCrest … SoftPearlBottleMossCrest (3303–3310); SoftFlakeBottleMossCrest … SoftCaliperPaintMossCrest (3311–3318)
- Honest stills: `ht-ios3d-look-v3cat.png` … `ht-ios3d-look-v3caw.png`
- Continuous densify in-progress


## SoftChassisPaint / SoftPaintCover streams — tip `eb9c297f4` (batches 3319–3334)

- SoftEnginePaintMossCrest … SoftSprayWandRustMossCrest (3319–3326); SoftNeedleNozzleMossCrest … SoftTaillightBagMossCrest (3327–3334)
- Honest stills: `ht-ios3d-look-v3cax.png` … `ht-ios3d-look-v3cba.png`
- Continuous densify in-progress

## SoftAutoTape / SoftAutoGlass streams — tip `eb9c297f4` (batches 3335–3350)

- SoftWheelBagMossCrest … SoftSuctionCupGlassMossCrest (3335–3342); SoftWindshieldStandMossCrest … SoftBandClampPliersMossCrest (3343–3350)
- Honest stills: `ht-ios3d-look-v3cbb.png` … `ht-ios3d-look-v3cbe.png`
- Continuous densify in-progress


## SoftPuller / SoftBodyFile streams — tip `684209959` (batches 3351–3366)

- SoftSteeringPullerMossCrest … SoftSpoonDollyMossCrest (3351–3358); SoftPickHammerMossCrest … SoftNylonDollyMossCrest (3359–3366)
- Honest stills: `ht-ios3d-look-v3cbf.png` … `ht-ios3d-look-v3cbi.png`
- Continuous densify in-progress

## SoftDollySet / SoftMetalFab streams — tip `684209959` (batches 3367–3382)

- SoftTeeDollyMossCrest … SoftGroundMagnetMossCrest (3367–3374); SoftPanelClampBodyMossCrest … SoftOffsetSnipMossCrest (3375–3382)
- Honest stills: `ht-ios3d-look-v3cbj.png` … `ht-ios3d-look-v3cbm.png`
- Continuous densify in-progress


## SoftShear / SoftCutShop streams — tip `c17b9ab27` (batches 3383–3398)

- SoftStraightSnipMossCrest … SoftKnockoutBodyMossCrest (3383–3390); SoftGreenleePunchMossCrest … SoftOxyAcetyleneMossCrest (3391–3398)
- Honest stills: `ht-ios3d-look-v3cbn.png` … `ht-ios3d-look-v3cbq.png`
- Continuous densify in-progress

## SoftOxyKit / SoftGasPlant streams — tip `c17b9ab27` (batches 3399–3414)

- SoftCuttingTorchMossCrest … SoftApronGasMossCrest (3399–3406); SoftOxygenBottleMossCrest … SoftSoapyBottleGasMossCrest (3407–3414)
- Honest stills: `ht-ios3d-look-v3cbr.png` … `ht-ios3d-look-v3cbu.png`
- Continuous densify in-progress

## SoftForge / SoftFarrier streams — tip `212d17682` (batches 3415–3430)

- SoftForgeGasMossCrest … SoftSearchKnifeForgeMossCrest (3415–3430)
- Honest stills: `ht-ios3d-look-v3cbv.png` … `ht-ios3d-look-v3cby.png`
- Continuous densify in-progress

## SoftHoofPickForge / SoftHoofBoot streams — tip `212d17682` (batches 3431–3446)

- SoftHoofPickForgeMossCrest … SoftPoulticeBootForgeMossCrest (3431–3438); SoftMedicineBootForgeMossCrest … SoftTherapyBootForgeMossCrest (3439–3446)
- Honest stills: `ht-ios3d-look-v3cbz.png` … `ht-ios3d-look-v3ccc.png`
- Continuous densify in-progress

## SoftHoofCare / SoftHoofWrap streams — tip `5732f7aa8` (batches 3447–3462)

- SoftPineTarForgeMossCrest … SoftAnimalintexForgeMossCrest (3447–3454); SoftIchthammolForgeMossCrest … SoftSkidBootHoofMossCrest (3455–3462)
- Honest stills: `ht-ios3d-look-v3ccd.png` … `ht-ios3d-look-v3ccg.png`
- Continuous densify in-progress

## SoftProtectiveBoot / SoftSportBoot streams — tip `5732f7aa8` (batches 3463–3478)

- SoftSportsMedBootMossCrest … SoftIceBootHoofMossCrest (3463–3470); SoftSweatBootHoofMossCrest … SoftFrogSupportPadMossCrest (3471–3478)
- Honest stills: `ht-ios3d-look-v3cch.png` … `ht-ios3d-look-v3cck.png`
- Continuous densify in-progress

## SoftLiniment / SoftBarnPaste streams — tip `e8fca5e71` (batches 3479–3494)

- SoftAbsorbineLinimentMossCrest … SoftUdderCreamHoofMossCrest (3479–3486); SoftAloeVeraHoofMossCrest … SoftButePasteHoofMossCrest (3487–3494)
- Honest stills: `ht-ios3d-look-v3ccl.png` … `ht-ios3d-look-v3cco.png`
- Continuous densify in-progress

## SoftJointVial / SoftLeatherSoap streams — tip `e8fca5e71` (batches 3495–3510)

- SoftDormosedanGelMossCrest … SoftBoswelliaHoofMossCrest (3495–3502); SoftOmegaOilHoofMossCrest … SoftSilverClothTackMossCrest (3503–3510)
- Honest stills: `ht-ios3d-look-v3ccp.png` … `ht-ios3d-look-v3ccs.png`
- Continuous densify in-progress

## SoftGroomKit / SoftFlySheet streams — tip `b5f3d5c75` (batches 3511–3526)

- SoftBodyBrushBarnMossCrest … SoftDetanglerSprayBarnMossCrest (3511–3518); SoftShowSheenBarnMossCrest … SoftFlyFringeBrowMossCrest (3519–3526)
- Honest stills: `ht-ios3d-look-v3cct.png` … `ht-ios3d-look-v3ccw.png`
- Continuous densify in-progress

## SoftCoolerSheet / SoftTravelRug streams — tip `b5f3d5c75` (batches 3527–3542)

- SoftEarNetBarnMossCrest … SoftBellyBandRugMossCrest (3527–3534); SoftSurcingleRugMossCrest … SoftTravelRugBarnMossCrest (3535–3542)
- Honest stills: `ht-ios3d-look-v3ccx.png` … `ht-ios3d-look-v3cda.png`
- Continuous densify in-progress

## SoftSnaffle / SoftReins streams — tip `62e2d36e4` (batches 3543–3558)

- SoftSnaffleBitBarnMossCrest … SoftSidepullBarnMossCrest (3543–3550); SoftBitlessBridleMossCrest … SoftReinsRubberMossCrest (3551–3558)
- Honest stills: `ht-ios3d-look-v3cdb.png` … `ht-ios3d-look-v3cde.png`
- Continuous densify in-progress

## SoftMartingale / SoftSaddlePad streams — tip `62e2d36e4` (batches 3559–3574)

- SoftReinsLacedMossCrest … SoftStirrupCoverMossCrest (3559–3566); SoftSafetyStirrupMossCrest … SoftThroatlatchBarnMossCrest (3567–3574)
- Honest stills: `ht-ios3d-look-v3cdf.png` … `ht-ios3d-look-v3cdi.png`
- Continuous densify in-progress

## SoftHelmet / SoftSpur streams — tip `6b46eb6d8` (batches 3575–3590)

- SoftHelmetSchoolMossCrest … SoftStockTieBarnMossCrest (3575–3582); SoftHuntCoatBarnMossCrest … SoftSpurStrapBarnMossCrest (3583–3590)
- Honest stills: `ht-ios3d-look-v3cdj.png` … `ht-ios3d-look-v3cdm.png`
- Continuous densify in-progress

## SoftLungeKit / SoftArenaLetter streams — tip `6b46eb6d8` (batches 3591–3606)

- SoftLungeLineBarnMossCrest … SoftPlankJumpBarnMossCrest (3591–3598); SoftWallJumpBarnMossCrest … SoftArenaLetterEMossCrest (3599–3606)
- Honest stills: `ht-ios3d-look-v3cdn.png` … `ht-ios3d-look-v3cdq.png`
- Continuous densify in-progress

## SoftArenaLetter / SoftJumpType streams — tip `29f893e29` (batches 3607–3622)

- SoftArenaLetterFMossCrest … SoftPoleBlueBarnMossCrest (3607–3614); SoftPoleWhiteBarnMossCrest … SoftCoffinJumpBarnMossCrest (3615–3622)
- Honest stills: `ht-ios3d-look-v3cdr.png` … `ht-ios3d-look-v3cdu.png`
- Continuous densify in-progress

## SoftCrossCountry / SoftDressageMark streams — tip `29f893e29` (batches 3623–3638)

- SoftDitchJumpBarnMossCrest … SoftBellBoxBarnMossCrest (3623–3630); SoftDressageBellMossCrest … SoftExtendedMarkMossCrest (3631–3638)
- Honest stills: `ht-ios3d-look-v3cdv.png` … `ht-ios3d-look-v3cdy.png`
- Continuous densify in-progress

## SoftHayBarn / SoftMuckKit streams — tip `1bca034bb` (batches 3639–3654)

- SoftHayFlakeBarnMossCrest … SoftBalancerTubBarnMossCrest (3639–3646); SoftSaltBlockBarnMossCrest … SoftPelletBeddingBarnMossCrest (3647–3654)
- Honest stills: `ht-ios3d-look-v3cdz.png` … `ht-ios3d-look-v3cec.png`
- Continuous densify in-progress

## SoftStallDoor / SoftStallHook streams — tip `1bca034bb` (batches 3655–3670)

- SoftStrawBeddingBarnMossCrest … SoftGroomToteBarnMossCrest (3655–3662); SoftCrossTieBarnMossCrest … SoftClockStallBarnMossCrest (3663–3670)
- Honest stills: `ht-ios3d-look-v3ced.png` … `ht-ios3d-look-v3ceg.png`
- Continuous densify in-progress

## SoftWashRack / SoftHoofPolish streams — tip `9ac4631bb` (batches 3671–3686)

- SoftWashRackBarnMossCrest … SoftBlanketClipBarnMossCrest (3671–3678); SoftManePullBarnMossCrest … SoftFaceWhitenerBarnMossCrest (3679–3686)
- Honest stills: `ht-ios3d-look-v3ceh.png` … `ht-ios3d-look-v3cek.png`
- Continuous densify in-progress

## SoftShowPrep / SoftLinimentShow streams — tip `9ac4631bb` (batches 3687–3702)

- SoftSockWhitenerBarnMossCrest … SoftBladeWashShowMossCrest (3687–3694); SoftCoolerShowBarnMossCrest … SoftLinimentShowMossCrest (3695–3702)
- Honest stills: `ht-ios3d-look-v3cel.png` … `ht-ios3d-look-v3ceo.png`
- Continuous densify in-progress

## SoftTrailerRamp / SoftPortablePen streams — tip `0fd61755f` (batches 3703–3718)

- SoftTrailerRampBarnMossCrest … SoftTrailerJackBarnMossCrest (3703–3710); SoftTrailerLightBarnMossCrest … SoftPortablePenBarnMossCrest (3711–3718)
- Honest stills: `ht-ios3d-look-v3cep.png` … `ht-ios3d-look-v3ces.png`
- Continuous densify in-progress

## SoftCampKit / SoftEmergency streams — tip `0fd61755f` (batches 3719–3734)

- SoftCampChairBarnMossCrest … SoftInverterBarnMossCrest (3719–3726); SoftAirMattressBarnMossCrest … SoftEmergencyWhistleMossCrest (3727–3734)
- Honest stills: `ht-ios3d-look-v3cet.png` … `ht-ios3d-look-v3cew.png`
- Continuous densify in-progress

## SoftPastureGate / SoftGateHardware streams — tip `bf3234f89` (batches 3735–3750)

- SoftPastureGateBarnMossCrest … SoftFenceWireBarnMossCrest (3735–3742); SoftFenceBoardBarnMossCrest … SoftGateWheelBarnMossCrest (3743–3750)
- Honest stills: `ht-ios3d-look-v3cex.png` … `ht-ios3d-look-v3cfa.png`
- Continuous densify in-progress

## SoftRoundPen / SoftArenaFooting streams — tip `bf3234f89` (batches 3751–3766)

- SoftPaddockPanelBarnMossCrest … SoftSlowFeederBarnMossCrest (3751–3758); SoftSaltHolderBarnMossCrest … SoftFootingSamplerMossCrest (3759–3766)
- Honest stills: `ht-ios3d-look-v3cfb.png` … `ht-ios3d-look-v3cfe.png`
- Continuous densify in-progress

## SoftFoalHalter / SoftTherapyPad streams — tip `88f97d044` (batches 3767–3782)

- SoftFoalHalterBarnMossCrest … SoftMiniRugBarnMossCrest (3767–3774); SoftPonyRugBarnMossCrest … SoftMassageMittBarnMossCrest (3775–3782)
- Honest stills: `ht-ios3d-look-v3cff.png` … `ht-ios3d-look-v3cfi.png`
- Continuous densify in-progress

## SoftShowGroom / SoftMedLog streams — tip `88f97d044` (batches 3783–3798)

- SoftCurryCombShowMossCrest … SoftFlyWipeShowBarnMossCrest (3783–3790); SoftSunscreenShowMossCrest … SoftMedLogBookShowMossCrest (3791–3798)
- Honest stills: `ht-ios3d-look-v3cfj.png` … `ht-ios3d-look-v3cfm.png`
- Continuous densify in-progress

## SoftBreedingLab / SoftFoalingKit streams — tip `e5678fc23` (batches 3799–3814)

- SoftBreedingStockBarnMossCrest … SoftCryoTankBarnMossCrest (3799–3806); SoftGobletStrawBarnMossCrest … SoftNursemareHalterMossCrest (3807–3814)
- Honest stills: `ht-ios3d-look-v3cfn.png` … `ht-ios3d-look-v3cfq.png`
- Continuous densify in-progress

## SoftFoalCreep / SoftTraumaKit streams — tip `e5678fc23` (batches 3815–3830)

- SoftCreepFeederFoalMossCrest … SoftAlcoholWipeBarnMossCrest (3815–3822); SoftCottonBallBarnMossCrest … SoftTraumaShearsBarnMossCrest (3823–3830)
- Honest stills: `ht-ios3d-look-v3cfr.png` … `ht-ios3d-look-v3cfu.png`
- Continuous densify in-progress

## SoftDentalFloat / SoftAIGun streams — tip `edafe5899` (batches 3831–3846)

- SoftDentalFloatBarnMossCrest … SoftEarTwitchBarnMossCrest (3831–3838); SoftShoulderTwitchMossCrest … SoftAIGunBarnMossCrest (3839–3846)
- Honest stills: `ht-ios3d-look-v3cfv.png` … `ht-ios3d-look-v3cfy.png`
- Continuous densify in-progress

## SoftLabCoat / SoftNitrileBox streams — tip `edafe5899` (batches 3847–3862)

- SoftAIPipetteBarnMossCrest … SoftColdSterileBarnMossCrest (3847–3854); SoftCidexJugBarnMossCrest … SoftNitrileBoxBarnMossCrest (3855–3862)
- Honest stills: `ht-ios3d-look-v3cfz.png` … `ht-ios3d-look-v3cgc.png`
- Continuous densify in-progress

## SoftXRayBarn / SoftSedationVial streams — tip `61ab1745f` (batches 3863–3878)

- SoftXRayMachineBarnMossCrest … SoftArthroscopeBarnMossCrest (3863–3870); SoftScopeLightBarnMossCrest … SoftSucralfateBarnMossCrest (3871–3878)
- Honest stills: `ht-ios3d-look-v3cgd.png` … `ht-ios3d-look-v3cgg.png`
- Continuous densify in-progress

## SoftJointKit / SoftPhotoFinish streams — tip `61ab1745f` (batches 3879–3894)

- SoftDexamethasoneVialMossCrest … SoftSolariumBarnMossCrest (3879–3886); SoftTreadmillBarnMossCrest … SoftPhotoFinishBarnMossCrest (3887–3894)
- Honest stills: `ht-ios3d-look-v3cgh.png` … `ht-ios3d-look-v3cgk.png`
- Continuous densify in-progress

## SoftStartingGate / SoftBlinkers streams — tip `7f1bcaa12` (batches 3895–3910)

- SoftStartingGateBarnMossCrest … SoftCrashCartBarnMossCrest (3895–3904); SoftIceChestRaceMossCrest … SoftBlinkersBarnMossCrest (3905–3910)
- Honest stills: `ht-ios3d-look-v3cgl.png` … `ht-ios3d-look-v3cgo.png`
- Continuous densify in-progress

## SoftJockeyKit / SoftBarShoe streams — tip `7f1bcaa12` (batches 3911–3926)

- SoftShadowRollBarnMossCrest … SoftSaddleTowelMossCrest (3911–3918); SoftJockeyVestBarnMossCrest … SoftBarShoeRaceMossCrest (3919–3926)
- Honest stills: `ht-ios3d-look-v3cgp.png` … `ht-ios3d-look-v3cgs.png`
- Continuous densify in-progress

## SoftRaceBit / SoftRaceRein streams — tip `446ef6e7c` (batches 3927–3942)

- SoftEggButtRaceMossCrest … SoftThroatLatchRaceMossCrest (3927–3934); SoftNosebandRaceMossCrest … SoftBackCinchRaceMossCrest (3935–3942)
- Honest stills: `ht-ios3d-look-v3cgt.png` … `ht-ios3d-look-v3cgw.png`
- Continuous densify in-progress

## SoftRacePad / SoftRaceProtect streams — tip `446ef6e7c` (batches 3943–3958)

- SoftPadRaceQuiltMossCrest … SoftSpurStrapRaceMossCrest (3943–3950); SoftCropRaceBarnMossCrest … SoftBootRaceBarnMossCrest (3951–3958)
- Honest stills: `ht-ios3d-look-v3cgx.png` … `ht-ios3d-look-v3cha.png`
- Continuous densify in-progress

## SoftBarnBuild streams — tip `7f888cd0b` (batches 3959–3990)

- SoftBarnAisleBarnMossCrest … SoftBarnOfficeBarnMossCrest (3959–3974); SoftBarnLoungeBarnMossCrest … SoftBarnOzoneGenMossCrest (3975–3990)
- Honest stills: `ht-ios3d-look-v3chb.png` … `ht-ios3d-look-v3che.png`
- Continuous densify in-progress

## SoftStable streams — tip `2ed77fb0c` (batches 3991–4022)

- SoftStableAisleMossCrest … SoftStableLoungeMossCrest (3991–4006); SoftStableBathMossCrest … SoftStableVentMossCrest (4007–4022)
- Honest stills: `ht-ios3d-look-v3chf.png` … `ht-ios3d-look-v3chi.png`
- Continuous densify in-progress

## SoftHayloft / SoftGrain streams — tip `4b4eaba06` (batches 4023–4054)

- SoftHayloftFloorMossCrest … SoftHayloftBinMossCrest (4023–4038); SoftGrainBinSiloMossCrest … SoftGrainScrewMossCrest (4039–4054)
- Honest stills: `ht-ios3d-look-v3chj.png` … `ht-ios3d-look-v3chm.png`
- Continuous densify in-progress

## SoftFence / SoftWater streams — tip `34630d8b1` (batches 4055–4086)

- SoftFencePostBarnMossCrest … SoftFenceAmpBarnMossCrest (4055–4070); SoftWaterFloatBarnMossCrest … SoftWaterCisternBarnMossCrest (4071–4086)
- Honest stills: `ht-ios3d-look-v3chn.png` … `ht-ios3d-look-v3chq.png`
- Continuous densify in-progress

## SoftManure / SoftPasture streams — tip `3d4a231b4` (batches 4087–4118)

- SoftManurePileBarnMossCrest … SoftManureTurnBarnMossCrest (4087–4102); SoftPasturePostBarnMossCrest … SoftPasturePanelBarnMossCrest (4103–4118)
- Honest stills: `ht-ios3d-look-v3chr.png` … `ht-ios3d-look-v3chu.png`
- Continuous densify in-progress

## SoftTackShop / SoftRoundPen streams — tip `9fb86acc0` (batches 4119–4150)

- SoftTackShopShelfMossCrest … SoftTackShopCashMossCrest (4119–4134); SoftRoundPenPostMossCrest … SoftRoundPenSandBarnMossCrest (4135–4150)
- Honest stills: `ht-ios3d-look-v3chv.png` … `ht-ios3d-look-v3chy.png`
- Continuous densify in-progress

## SoftCrossTie / SoftJump streams — tip `54ff76084` (batches 4151–4182)

- SoftCrossTieRingMossCrest … SoftCrossTieClockMossCrest (4151–4166); SoftJumpStandardBarnMossCrest … SoftJumpJudgeBarnMossCrest (4167–4182)
- Honest stills: `ht-ios3d-look-v3chz.png` … `ht-ios3d-look-v3cic.png`
- Continuous densify in-progress

## SoftWashRack / SoftFeedRoom streams — tip `46e9219b1` (batches 4183–4214)

- SoftWashRackHoseMossCrest … SoftWashRackColdMossCrest (4183–4198); SoftFeedRoomBinMossCrest … SoftFeedRoomSupplementMossCrest (4199–4214)
- Honest stills: `ht-ios3d-look-v3cid.png` … `ht-ios3d-look-v3cig.png`
- Continuous densify in-progress

## SoftTackRoom / SoftStallKit streams — tip `5520bf098` (batches 4215–4246)

- SoftTackRoomShelfMossCrest … SoftTackRoomClockMossCrest (4215–4230); SoftStallKitForkMossCrest … SoftStallKitRadioMossCrest (4231–4246)
- Honest stills: `ht-ios3d-look-v3cih.png` … `ht-ios3d-look-v3cik.png`
- Continuous densify in-progress

## SoftGroomKit / SoftVetKit streams — tip `1f60dd349` (batches 4247–4278)

- SoftGroomKitBrushMossCrest … SoftGroomKitSignMossCrest (4247–4262); SoftVetKitCaseMossCrest … SoftVetKitClockMossCrest (4263–4278)
- Honest stills: `ht-ios3d-look-v3cil.png` … `ht-ios3d-look-v3cio.png`
- Continuous densify in-progress

## SoftFarrier / SoftBridle streams — tip `b5cd41272` (batches 4279–4310)

- SoftFarrierAnvilMossCrest … SoftFarrierPunchMossCrest (4279–4294); SoftBridleHeadstallMossCrest … SoftBridleCaseMossCrest (4295–4310)
- Honest stills: `ht-ios3d-look-v3cip.png` … `ht-ios3d-look-v3cis.png`
- Continuous densify in-progress

## SoftSaddle / SoftBlanket streams — tip `693f17061` (batches 4311–4342)

- SoftSaddleTreeBarnMossCrest … SoftSaddleWitherMossCrest (4311–4326); SoftBlanketFoldBarnMossCrest … SoftBlanketPressMossCrest (4327–4342)
- Honest stills: `ht-ios3d-look-v3cit.png` … `ht-ios3d-look-v3ciw.png`
- Continuous densify in-progress

## SoftHalter / SoftBootLeg streams — tip `c4b720838` (batches 4343–4374)

- SoftHalterNoseMossCrest … SoftHalterHangerMossCrest (4343–4358); SoftBootLegSportMossCrest … SoftBootLegClockMossCrest (4359–4374)
- Honest stills: `ht-ios3d-look-v3cix.png` … `ht-ios3d-look-v3cja.png`
- Continuous densify in-progress

## SoftRein / SoftGirth streams — tip `a7e52f9e8` (batches 4375–4406)

- SoftReinGripBarnMossCrest … SoftReinClipMossCrest (4375–4390); SoftGirthBuckleMossCrest … SoftGirthRingMossCrest (4391–4406)
- Honest stills: `ht-ios3d-look-v3cjb.png` … `ht-ios3d-look-v3cje.png`
- Continuous densify in-progress

## SoftStirrup / SoftMartingale streams — tip `d8003b4e9` (batches 4407–4438)

- SoftStirrupCageMossCrest … SoftStirrupNarrowMossCrest (4407–4422); SoftMartingaleIrishMossCrest … SoftMartingaleElasticMossCrest (4423–4438)
- Honest stills: `ht-ios3d-look-v3cjf.png` … `ht-ios3d-look-v3cji.png`
- Continuous densify in-progress

## SoftBit / SoftCrop streams — tip `78d09b16d` (batches 4439–4470)

- SoftBitSnaffleBarnMossCrest … SoftBitClockBarnMossCrest (4439–4454); SoftCropHandleBarnMossCrest … SoftCropHangerMossCrest (4455–4470)
- Honest stills: `ht-ios3d-look-v3cjj.png` … `ht-ios3d-look-v3cjm.png`
- Continuous densify in-progress

## SoftSpur / SoftHelmet streams — tip `a6f39cc81` (batches 4471–4502)

- SoftSpurRowelBarnMossCrest … SoftSpurYBarnMossCrest (4471–4486); SoftHelmetShellBarnMossCrest … SoftHelmetHangerMossCrest (4487–4502)
- Honest stills: `ht-ios3d-look-v3cjn.png` … `ht-ios3d-look-v3cjq.png`
- Continuous densify in-progress

## SoftGlove / SoftBoot streams — tip `45dd5a5ed` (batches 4503–4534)

- SoftGloveShowBarnMossCrest … SoftGloveKnitBarnMossCrest (4503–4518); SoftBootRidingBarnMossCrest … SoftBootSpurRestMossCrest (4519–4534)
- Honest stills: `ht-ios3d-look-v3cjr.png` … `ht-ios3d-look-v3cju.png`
- Continuous densify in-progress

## SoftChaps / SoftBreeches streams — tip `55c3fb072` (batches 4535–4566)

- SoftChapsFullBarnMossCrest … SoftChapsCaseBarnMossCrest (4535–4550); SoftBreechesKneeBarnMossCrest … SoftBreechesBlackBarnMossCrest (4551–4566)
- Honest stills: `ht-ios3d-look-v3cjv.png` … `ht-ios3d-look-v3cjy.png`
- Continuous densify in-progress

## SoftJacket / SoftShirt streams — tip `a0ebc4dcb` (batches 4567–4598)

- SoftJacketShowBarnMossCrest … SoftJacketGreenBarnMossCrest (4567–4582); SoftShirtShowBarnMossCrest … SoftShirtTanBarnMossCrest (4583–4598)
- Honest stills: `ht-ios3d-look-v3cjz.png` … `ht-ios3d-look-v3ckc.png`
- Continuous densify in-progress

## SoftTie / SoftNumber streams — tip `161c2fd8f` (batches 4599–4630)

- SoftTieStockBarnMossCrest … SoftTieGreenBarnMossCrest (4599–4614); SoftNumberBibBarnMossCrest … SoftNumberZeroBarnMossCrest (4615–4630)
- Honest stills: `ht-ios3d-look-v3ckd.png` … `ht-ios3d-look-v3ckg.png`
- Continuous densify in-progress

## SoftRibbon / SoftTrophy streams — tip `9f0b5a075` (batches 4631–4662)

- SoftRibbonBlueBarnMossCrest … SoftRibbonLoopBarnMossCrest (4631–4646); SoftTrophyCupBarnMossCrest … SoftTrophyPedestalMossCrest (4647–4662)
- Honest stills: `ht-ios3d-look-v3ckh.png` … `ht-ios3d-look-v3ckk.png`
- Continuous densify in-progress

## SoftMedal / SoftRosette streams — tip `0f4712e66` (batches 4663–4694)

- SoftMedalGoldBarnMossCrest … SoftMedalDisplayMossCrest (4663–4678); SoftRosetteBlueBarnMossCrest … SoftRosetteStandBarnMossCrest (4679–4694)
- Honest stills: `ht-ios3d-look-v3ckl.png` … `ht-ios3d-look-v3cko.png`
- Continuous densify in-progress

## SoftSash / SoftBanner streams — tip `c52f21606` (batches 4695–4726)

- SoftSashBlueBarnMossCrest … SoftSashMountBarnMossCrest (4695–4710); SoftBannerBlueBarnMossCrest … SoftBannerStandBarnMossCrest (4711–4726)
- Honest stills: `ht-ios3d-look-v3ckp.png` … `ht-ios3d-look-v3cks.png`
- Continuous densify in-progress

## SoftPennant / SoftFlag streams — tip `417e97a31` (batches 4727–4758)

- SoftPennantBlueBarnMossCrest … SoftPennantStandBarnMossCrest (4727–4742); SoftFlagBlueBarnMossCrest … SoftFlagStandBarnMossCrest (4743–4758)
- Honest stills: `ht-ios3d-look-v3ckt.png` … `ht-ios3d-look-v3ckw.png`
- Continuous densify in-progress

## SoftPlaque / SoftPodium streams — tip `f1083f942` (batches 4759–4790)

- SoftPlaqueGoldBarnMossCrest … SoftPlaqueStandBarnMossCrest (4759–4774); SoftPodiumGoldBarnMossCrest … SoftPodiumStandBarnMossCrest (4775–4790)
- Honest stills: `ht-ios3d-look-v3ckx.png` … `ht-ios3d-look-v3cla.png`
- Continuous densify in-progress

## SoftAward / SoftChampion streams — tip `95d7a6550` (batches 4791–4822)

- SoftAwardGoldBarnMossCrest … SoftAwardTrayBarnMossCrest (4791–4806); SoftChampionGoldBarnMossCrest … SoftChampionTrayBarnMossCrest (4807–4822)
- Honest stills: `ht-ios3d-look-v3clb.png` … `ht-ios3d-look-v3cle.png`
- Continuous densify in-progress

## SoftCup / SoftLaurel streams — tip `b2004922f` (batches 4823–4854)

- SoftCupGoldBarnMossCrest … SoftCupTrayBarnMossCrest (4823–4838); SoftLaurelGoldBarnMossCrest … SoftLaurelTrayBarnMossCrest (4839–4854)
- Honest stills: `ht-ios3d-look-v3clf.png` … `ht-ios3d-look-v3cli.png`
- Continuous densify in-progress

## SoftWreath / SoftCrown streams — tip `b6fb57291` (batches 4855–4886)

- SoftWreathGoldBarnMossCrest … SoftWreathTrayBarnMossCrest (4855–4870); SoftCrownGoldBarnMossCrest … SoftCrownTrayBarnMossCrest (4871–4886)
- Honest stills: `ht-ios3d-look-v3clj.png` … `ht-ios3d-look-v3clm.png`
- Continuous densify in-progress

## SoftCertificate / SoftScroll streams — tip `a9d90adb5` (batches 4887–4918)

- SoftCertificateGoldBarnMossCrest … SoftCertificateStandBarnMossCrest (4887–4902); SoftScrollGoldBarnMossCrest … SoftScrollTrayBarnMossCrest (4903–4918)
- Honest stills: `ht-ios3d-look-v3cln.png` … `ht-ios3d-look-v3clq.png`
- Continuous densify in-progress

## SoftSeal / SoftInk streams — tip `6c135a850` (batches 4919–4950)

- SoftSealGoldBarnMossCrest … SoftSealTrayBarnMossCrest (4919–4934); SoftInkGoldBarnMossCrest … SoftInkTrayBarnMossCrest (4935–4950)
- Honest stills: `ht-ios3d-look-v3clr.png` … `ht-ios3d-look-v3clu.png`
- Continuous densify in-progress

## SoftBadge / SoftDiploma streams — tip `4f2579bb9` (batches 4951–4982)

- SoftBadgeGoldBarnMossCrest … SoftBadgeDisplayMossCrest (4951–4966); SoftDiplomaGoldBarnMossCrest … SoftDiplomaTrayBarnMossCrest (4967–4982)
- Honest stills: `ht-ios3d-look-v3clv.png` … `ht-ios3d-look-v3cly.png`
- Continuous densify in-progress

## SoftShield / SoftStar streams — tip `e8a5c27c2` (batches 4983–5014)

- SoftShieldGoldBarnMossCrest … SoftShieldStandBarnMossCrest (4983–4998); SoftStarGoldBarnMossCrest … SoftStarStandBarnMossCrest (4999–5014)
- Honest stills: `ht-ios3d-look-v3clz.png` … `ht-ios3d-look-v3cmc.png`
- Continuous densify in-progress

## SoftTube / SoftRoll streams — tip `fd992e108` (batches 5015–5046)

- SoftTubeGoldBarnMossCrest … SoftTubeTrayBarnMossCrest (5015–5030); SoftRollGoldBarnMossCrest … SoftRollTrayBarnMossCrest (5031–5046)
- Honest stills: `ht-ios3d-look-v3cmd.png` … `ht-ios3d-look-v3cmg.png`
- Continuous densify in-progress

## SoftEmblem / SoftCrest streams — tip `4ab1232f7` (batches 5047–5078)

- SoftEmblemGoldBarnMossCrest … SoftEmblemStandBarnMossCrest (5047–5062); SoftCrestGoldBarnMossCrest … SoftCrestStandBarnMossCrest (5063–5078)
- Honest stills: `ht-ios3d-look-v3cmh.png` … `ht-ios3d-look-v3cmk.png`
- Continuous densify in-progress

## SoftCap / SoftCore streams — tip `f1e3259a2` (batches 5079–5110)

- SoftCapGoldBarnMossCrest … SoftCapTrayBarnMossCrest (5079–5094); SoftCoreGoldBarnMossCrest … SoftCoreTrayBarnMossCrest (5095–5110)
- Honest stills: `ht-ios3d-look-v3cml.png` … `ht-ios3d-look-v3cmo.png`
- Continuous densify in-progress

## SoftThread / SoftLid streams — tip `89d3532b0` (batches 5111–5142)

- SoftThreadGoldBarnMossCrest … SoftThreadTrayBarnMossCrest (5111–5126); SoftLidGoldBarnMossCrest … SoftLidTrayBarnMossCrest (5127–5142)
- Honest stills: `ht-ios3d-look-v3cmp.png` … `ht-ios3d-look-v3cms.png`
- Continuous densify in-progress

## SoftSpool / SoftNeedle streams — tip `0ba93fbcf` (batches 5143–5174)

- SoftSpoolGoldBarnMossCrest … SoftSpoolStandBarnMossCrest (5143–5158); SoftNeedleGoldBarnMossCrest … SoftNeedleTrayBarnMossCrest (5159–5174)
- Honest stills: `ht-ios3d-look-v3cmt.png` … `ht-ios3d-look-v3cmw.png`
- Continuous densify in-progress

## SoftBobbin / SoftEye streams — tip `9afaa15db` (batches 5175–5206)

- SoftBobbinGoldBarnMossCrest … SoftBobbinTrayBarnMossCrest (5175–5190); SoftEyeGoldBarnMossCrest … SoftEyeTrayBarnMossCrest (5191–5206)
- Honest stills: `ht-ios3d-look-v3cmx.png` … `ht-ios3d-look-v3cna.png`
- Continuous densify in-progress

## SoftShaft / SoftRim streams — tip `93f3ed34f` (batches 5207–5238)

- SoftShaftGoldBarnMossCrest … SoftShaftStandBarnMossCrest (5207–5222); SoftRimGoldBarnMossCrest … SoftRimTrayBarnMossCrest (5223–5238)
- Honest stills: `ht-ios3d-look-v3cnb.png` … `ht-ios3d-look-v3cne.png`
- Continuous densify RESUMED (user: no idle; no IPA Actions)

## SoftRod / SoftEdge streams — tip `8a9f5a4e6` (batches 5239–5270)

- SoftRodGoldBarnMossCrest … SoftRodTrayBarnMossCrest (5239–5254); SoftEdgeGoldBarnMossCrest … SoftEdgeTrayBarnMossCrest (5255–5270)
- Honest stills: `ht-ios3d-look-v3cnf.png` … `ht-ios3d-look-v3cni.png`
- Continuous densify in-progress (no IPA)

## SoftLip / SoftBand streams — tip `b9eaec526` (batches 5271–5302)

- SoftLipGoldBarnMossCrest … SoftLipTrayBarnMossCrest (5271–5286); SoftBandGoldBarnMossCrest … SoftBandStandBarnMossCrest (5287–5302)
- Honest stills: `ht-ios3d-look-v3cnj.png` … `ht-ios3d-look-v3cnm.png`
- Continuous densify in-progress (no holds; no IPA)

## SoftStrap / SoftBuckle streams — tip `1a0bfb9f4` (batches 5303–5334)

- SoftStrapGoldBarnMossCrest … SoftStrapTrayBarnMossCrest (5303–5318); SoftBuckleGoldBarnMossCrest … SoftBuckleStandBarnMossCrest (5319–5334)
- Honest stills: `ht-ios3d-look-v3cnn.png` … `ht-ios3d-look-v3cnq.png`
- Continuous densify in-progress (no holds; no IPA)

## Latest tip

- HEAD `bc2209790` — …TowelRackBarnKeepStandBarnMossCrest (batch6384); soft tips **87748** across 6 pNN parts (≤40 MB/part; clamps on). **ZERO push**. Continuous local densify in-progress.
