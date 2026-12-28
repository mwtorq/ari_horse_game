# Barbie-closet HUD/UI polish

## Scope

- Changed: `/agent/repos/ari_horse_game/web-3d-game/src/style.css` only
- Not changed: `ui.ts` (existing class hooks sufficient), 3D/world/menus/shops
- Not committed / not pushed (per assignment)

## Palette & tokens

Expanded `:root` with intentional Barbie pink + cream + soft teal:

- `--pink`, `--pink-hot`, `--pink-soft`, `--pink-mist`, `--pink-deep`
- `--lavender`, `--lavender-mist`, `--cream`, `--cream-warm`
- `--teal`, `--teal-soft`
- Soft dual-layer `--shadow` / `--shadow-soft` / `--shadow-float`
- Radius tokens `--radius-sm|md|lg|pill`
- Gradients `--grad-pink`, `--grad-header`, `--grad-panel`, `--grad-surface`
- Fonts: system display stacks only (`Trebuchet MS` / `Segoe UI` / `Avenir Next`) — no Google Fonts; `index.html` had none loaded

## Restyled elements

| Area | What changed |
|------|----------------|
| Buttons / chips / tabs | Pill shapes, soft pink gradients, float shadows; segmented-control feel on creator/map tabs |
| Title screen | Soft pink→cream sky gradient, frosted white card, stronger logo letter-spacing |
| Creator panel | Frosted rounded panel, pill tab rail, softer inputs with pink focus ring |
| HUD top / person / horse / gait | Larger radii (~22px), glass-cream surfaces, soft borders, blur |
| Bars (XP / needs / stats) | Pill tracks with pink-tinted empty fills |
| Minimap | Soft white ring border |
| Quests panel | Softer translucent card |
| Modals | Frosted backdrop, gradient header, circular close, cream panel gradient |
| Items / quest boxes / chat | Rounded tiles, pink selection ring instead of harsh outline |
| Action / touch buttons | Softer cream pills; pink gradient when active |
| Toasts / saved / prompts | Softer pills; teal accent on info toasts |
| Travel panel | Soft pink gradient card |
| Mobile | Kept quests hide + smaller minimap; tightened person/horse/gait widths |

## Interaction

No class renames or DOM changes — all existing `ui.ts` hooks still match.
