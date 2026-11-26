# Emerald Pasture Ride

Browser-playable immersive 3D horse ranch for Ari Horse Game.

## Stack

- **Three.js** — rendering, stylized procedural ranch & horses
- **Rapier** (`@dimforge/rapier3d-compat`) — rigid-body physics (gravity, friction, collisions)
- **Vite** — build / preview

## Play

```bash
npm install
npm run dev
```

### Controls

| Input | Action |
| --- | --- |
| ↑ | Step up gait: Halt → Walk → Trot |
| ↓ | Ease down one gait (Canter → Trot → Walk → Halt) |
| ← | Left-lead canter |
| → | Right-lead canter |
| Mouse / look pad | Orbit camera **and steer** (horse follows camera aim while moving) |
| A / D (or Q / E) | Fine turn / pivot at halt |
| Space / Jump | Jump |
| Shift / H / Halt | Halt |

Touch: gait buttons + turn stick + look pad (look also steers).

## Explorable ranch

- **Main Barn** — aisle, 8 stalls with varied breeds/colors, tack room, feed room, door to arena
- **Outdoor Arena** — sand ring, dressage letters, schooling jump
- **Round Pen** — quiet circle by the barn
- **Farmhouse** — porch, interiors, lane from the yard
- **Upper Meadow** — paddock with grazing horses
- **Willow Creek** — water crossing and willows
- **Apple Orchard** — tree rows on the south trail
- **Cross-Country Field** — log, coop, brush
- Trails and waymarkers connecting the property

## Scope

Playable explore + ride loop. Not yet: full care/show/race/quests/character creator.
