# Emerald Pasture Ride

Browser-playable 3D horse riding slice for Ari Horse Game.

## Stack

- **Three.js** — rendering, stylized procedural horse & farm
- **Rapier** (`@dimforge/rapier3d-compat`) — rigid-body physics (gravity, friction, collisions, impulses)
- **Vite** — build / preview

## Play

```bash
npm install
npm run dev
```

Open the local URL, click the canvas to capture the mouse, then ride.

### Controls

| Input | Action |
| --- | --- |
| W / ↑ or left stick | Forward (harder stick = faster gait) |
| S / ↓ | Reverse |
| A/D or ←/→ | Turn |
| Mouse / right look pad | Orbit camera |
| Space / Jump | Jump |
| Shift / Halt | Hard stop |

Gaits emerge from physics speed: **Halt → Walk → Trot → Canter → Gallop**.

## Scope

Playable ride loop in a painterly Emerald Valley–inspired pasture (barn, fences, trees, path, pond). Not yet: care, show, race, quests, character creator.
