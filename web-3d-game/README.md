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
| ↑ | Step up gait: Halt → Walk → Trot → Canter → Gallop |
| ↓ | Step down: Gallop → Canter → Trot → Walk → Halt |
| ← / → | Steer left / right |
| Mouse / look pad | Orbit camera only — never steers, turns, or accelerates |
| A / D (or Q / E) | Fine turn |
| Space / Jump | Jump (physics impulse) |
| Shift / H / Halt | Halt |

Touch: ↑/↓ gait, ←/→ steer hold buttons, turn stick, look pad.

## Explorable ranch

Main Barn, Outdoor Arena, Round Pen, Farmhouse, Upper Meadow, Willow Creek, Apple Orchard, Cross-Country Field, trails.

## Adventure framing

Ride & Rescue trail checklist (inspired by classic Barbie Horse Adventures exploration): visit barn, arena, farmhouse, meadow, creek, orchard, and adventure field. Soft toasts celebrate each stop.

## Scope

Playable explore + ride + rescue checklist. Not yet: full care/show/race/character creator.
