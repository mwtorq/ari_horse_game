# Materials / renderer foundation (Phase 1)

**Branch:** `cursor/graphics-engine-rewrite-1fb9`  
**Commit:** `d0d0956cdca46dd78583361bb6fb7fd4755203ec`  
**Message:** `graphics(materials): ranch neutrals, satin mats, soft foundation lighting`  
**tsc:** passes with materials-stream files only (sibling WIP may leave unused imports in `avatar.ts`)

## Files changed
- `web-3d-game/src/game/materials.ts`
- `web-3d-game/src/game/dollKit.ts` (shared mat helpers + softCapsule quality)
- `web-3d-game/src/game/Game.ts` (lighting-only)

## Materials
- Canvas default size **512 → 768** for richer grain
- Grass / dirt / wood / sand / bark / stone / planks enriched with ochre, sage, cream, terracotta accents (no pink/purple)
- Blade strokes denser; wood grain + knots denser; ground grit/pebbles increased
- New exports: `RANCH`, `ROUGH`, `satinMat()`; `stdMat` defaults softer (`envMapIntensity` 0.32, roughness ~wood band)

## dollKit
- New export `SATIN` roughness band
- `vinyl` default rough **0.38 → 0.48**, sheen **0.28 → 0.16**
- `coatMaterial` rough **0.32 → 0.5**, clearcoat **0.34 → 0.14** (brushed satin, not toy plastic)
- `hairMaterial` similarly restrained
- `softCapsule` default radial **22 → 32** + extra mid-profile samples (API unchanged)

## Lighting knobs (`Game.applyFoundationLighting`)
| Knob | Before | After |
|------|--------|-------|
| `toneMappingExposure` | 1.18 (main.ts) | **1.05** (set in Game) |
| PMREM blur (`fromScene` sigma) | 0.08 | **0.16** |
| `environmentIntensity` init | 0.62 | **0.48**, then **×0.88** each sky tick |
| `sun.shadow.bias` | −0.00035 (nature) | **−0.00048** |
| `sun.shadow.normalBias` | 0.035 | **0.048** |
| `sun.shadow.radius` | 6 | **7.5** |
| Fog near/far | season-driven in nature | after each sky update: near **×0.76** (floor 48), far **×0.9** |

No gameplay / mesh redesign in this stream.
