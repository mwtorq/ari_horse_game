# UI palette de-pink

Follow-up after [Barbie UI polish](bc-69574199-0ff2-5393-9960-68ab30b6fd9f) landed an intentional pink Barbie-closet theme.

User clarification: want that game’s **shape/feature quality**, not an all-pink brand look.

## Change

Updated `web-3d-game/src/style.css` `:root` and primary chrome to ranch neutrals:

- Accent: sage green (`--accent` / `--grad-accent`)
- Surfaces: warm cream / wood-tint gradients
- Shadows: neutral brown, not rose
- Kept radius / soft-panel shape polish from the prior pass
- Legacy `--pink*` aliases remapped to accent so leftover rules don’t reintroduce hot pink

Related: historical pink-theme experiment (archived; do not reuse).
