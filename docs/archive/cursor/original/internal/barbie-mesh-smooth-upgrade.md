# Barbie mesh smooth upgrade

Branch: `cursor/web-3d-horse-ride-1fb9` (no commit/push per assignment).

## Files changed

- `/agent/repos/ari_horse_game/web-3d-game/src/game/dollKit.ts`
- `/agent/repos/ari_horse_game/web-3d-game/src/game/horseModel.ts`
- `/agent/repos/ari_horse_game/web-3d-game/src/game/avatar.ts`

## Mesh / material upgrades

### dollKit
- Default loft radial 24, subdiv 4; limb lathe radial 20 with fuller end caps.
- New `strand()` ribbon/tube lock helper (wavy flattened lathe).
- New `softCapsule()`, `hairMaterial()`.
- `vinyl` + `coatMaterial` → `MeshStandardMaterial` (soft satin, no clearcoat plastic glare).
- Coat uses a subtle shared roughness-map grain.

### Horse
- Denser BODY/HEAD ring silhouettes; loft radial up to 36 body / 32 neck / 28 head.
- Soft shoulder/haunch blend spheres; leg stump blends; higher-radial lathed limbs.
- Natural mane: 3 ribbon `strand` layers per crest lock + denser crest shelf; multi-strand forelock.
- Tail: 5 ribbon strands per segment (was 3), 7 segments, wavy taper.
- Coronet feathering = small strands (not hard torus block).
- Coat/hair/hoof/eyes on Standard materials; `setCondition` roughness-only.
- Animation hooks preserved (`legs`, `neck`, `head`, `seat`, `mane`, `tail`, `update`, reins, tack).

### Avatar
- Narrower Barbie waist; denser pelvis/torso lofts (radial 28–30).
- Head SphereGeometry 56×40 with soft cheek/chin taper; head scale 1.14.
- Soft shoulder/hip/elbow blend spheres; arm/leg radial 18–22.
- Hair: Standard `hairMaterial`, fuller crown, ribbon strands on long/ponytail/pigtails.
- Dress/look APIs unchanged (`dressFromLook`, shirt/pants/shoes/hair catalog).

## Verification

- `cd web-3d-game && npx tsc --noEmit` → exit 0.
