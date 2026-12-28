# Graphics overhaul plan (FULL art redo)

User correction (Nov 26): prior denser-mesh polish is **insufficient**. Need a **substantial visual overhaul** — Barbie shape/features, naturalistic ranch palette (**NOT pink**), obvious quality jump in the first 10 seconds.

## Goals
- Horse + rider read as fashion-doll sculpt (smooth connected forms, flowing hair) — not Minecraft / Lego
- Ranch palette: sage, cream, wood, meadow green, warm dirt — **strip pink props/rails/helmets/grandstands**
- Chromebook-safe density (heavy near horse/player; LOD farther)

## Work packages (this ship)

### 1. Horse (`horseModel.ts` + `dollKit.ts`)
- Body stations ≥48; loft radial ≥56 body / ≥48 neck / ≥40 head; subdiv ≥5
- Larger expressive eyes + lashes; refined muzzle rings
- Mane: more crest locks, multi-layer ribbons that clearly read as hair sheets
- Tail: fuller strand count; braided = plait strands
- Soft satin coat (subtle sheen, not plastic pink)

### 2. Rider (`avatar.ts`)
- More extreme Barbie proportions: tinier waist, longer legs (~54% height), larger head
- Denser limb/torso radials; soft joint blends
- Fuller sculpted hair masses + ribbon strands
- Riding helmet **navy** (catalog/storyboard), not pink

### 3. World (nature / materials / courses / barn / house / places)
- Replace pink jump poles, race beam, grandstand, barn ties, shop accents with wood/sage/sky/cream
- Near trees: 6+ crown lumps, higher segs
- Grass/dirt textures: richer softBlob variation
- Soft daylight already natural — keep, no pink sky wash

### 4. Acceptance
- Side-by-side: mane = hair ribbons; trees = soft canopies; no pink rails at show/race
- `tsc --noEmit` clean; commit/push; propose publish; report the user

## Out of scope
- Full GLTF pipeline
- Pink Barbie UI theme
- Tack-room UX / adopt sign (separate)
---
