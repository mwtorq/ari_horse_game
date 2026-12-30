# HUD/UI shape + ranch palette polish

## Files

- Changed: `/agent/repos/ari_horse_game/web-3d-game/src/style.css`
- Not changed: `ui.ts` (no new class hooks needed), 3D files
- Not committed / not pushed (per assignment)

## Palette note (not pink-washed)

Primary chrome is ranch-neutral:

| Role | Token | Hex / value |
|------|-------|-------------|
| Cream surfaces | `--cream` / `--grad-panel` | `#f7f3eb` → cream panel gradient |
| Soft wood headings | `--wood` / `--wood-deep` | `#8a6a48` / `#5c4636` |
| Sage/teal CTAs | `--accent` / `--grad-accent` | `#3d8a6e` sage primary buttons |
| Teal support | `--teal` | `#4a9a8e` toast edge |
| Tiny blush only | `--blush` | `#c9958a` ribbon text only — not buttons/chrome |

Legacy `--pink*` / `--grad-pink` aliases remap to sage/wood so leftover rules cannot reintroduce hot pink. Title sky, travel panel, call card, XP bars, action mounts, and modal selection borders are cream/sage/wood — not Barbie pink.

## Shape polish

- Radii: sm 16 / md 24 / lg 32; HUD cards ~26px; modals/creator use `--radius-lg`
- Softer warm-brown layered shadows (`--shadow`, `--shadow-soft`, `--shadow-float`)
- Extra blur + lighter panel borders on title, creator, HUD, modals
- Mobile `@media (max-width: 820px)` / `700px` rules preserved

Related prior notes: `internal/ui-palette-de-pink.md` (older pink-theme experiment archived).
