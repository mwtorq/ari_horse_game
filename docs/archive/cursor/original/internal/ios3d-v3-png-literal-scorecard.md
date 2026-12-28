# iOS 3D v3 PNG literal scorecard

Sources:
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-pasture.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-barn.png`
- `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/ios3d-v3-ride.png`

---

## 1. `ios3d-v3-pasture.png`

**Literal:** Outdoor paddock, high/side angle. Brown bay horse in profile facing right — continuous glossy mesh with muscle contours, black mane/tail, brown saddle, blue checkered pad. Rider with visible face (eyes/mouth), pale hands, navy helmet, red-black plaid shirt, tan pants, brown boots. Dark wood barn on left; open stall shows white horizontal rails and yellow straw. Dark green leaf-card grass clumps on a flat green ground with a brown dirt path. Sky is solid flat blue.

| # | Criterion | Score | Evidence |
|---|-----------|-------|----------|
| 1 | Horse body | **Yes** | Torso/neck read as one continuous organic volume with anatomical contours, not stacked cylinders/spheres. |
| 2 | Rider | **Yes** | Face features, articulated hands, and clothed limbs are all visible. |
| 3 | Vegetation | **Yes** | Grass is jagged flat vertical leaf-cards, not smooth green spheres. |
| 4 | Sky | **No** | Uniform solid blue with no gradient or clouds. |
| 5 | Barn | **Yes** | Open stall shows white bars and yellow straw/hay on the floor. |
| 6 | Materials | **Yes** | Plaid fabric, horse specular coat, wood-grain barn walls, mottled dirt. |

---

## 2. `ios3d-v3-barn.png`

**Literal:** Interior three-quarter view into a wooden barn. Same brown horse (glossy continuous body, black mane/tail) with rider (helmet, plaid shirt, tan pants, visible face/limbs/hands). Dark wood-grain walls and roof beams; right side stalls with dark posts and white rails; yellow hay blocks on floor; shelf/wall objects (boxes, circular/rectangular panels) as tack/supplies. Leaf-card green plants on floor and outside. Flat solid blue sky through open left side and skylight.

| # | Criterion | Score | Evidence |
|---|-----------|-------|----------|
| 1 | Horse body | **Yes** | Neck/torso/legs form a smooth continuous organic mesh with soft light falloff. |
| 2 | Rider | **Yes** | Eyes/mouth, distinct arms/legs, and hands on reins are visible. |
| 3 | Vegetation | **Yes** | Floor/outside plants are intersecting flat green rectangular cards. |
| 4 | Sky | **No** | Sky through opening/skylight is solid flat blue, no gradient. |
| 5 | Barn | **Yes** | Stalls with white bars, yellow hay, and wall tack/shelf objects are visible. |
| 6 | Materials | **Yes** | Wood-grain walls/beams, glossy horse coat, patterned rider clothing. |

---

## 3. `ios3d-v3-ride.png`

**Literal:** Third-person rear view on a dirt path. Horse hindquarters are a large glossy brown sphere-like volume with a dark faceted conical tail; torso reads as a separate section ahead. Rider from behind: featureless tan spherical head, long brown hair, blue/black helmet, red-black plaid shirt, blue patterned pants — no face or hands visible. Leaf-card grass clusters and flat polygonal tree foliage. Small boxy wood cabin with vertical grain and light-blue windows; white fence with dark posts. Solid flat blue sky.

| # | Criterion | Score | Evidence |
|---|-----------|-------|----------|
| 1 | Horse body | **No** | Haunches are a distinct specular sphere overlapping a separate torso, not one continuous organic mesh. |
| 2 | Rider | **No** | Head is a featureless tan sphere; no face or articulated hands visible from this angle. |
| 3 | Vegetation | **Yes** | Grass/trees use flat rectangular/polygonal leaf-cards, not smooth spheres. |
| 4 | Sky | **No** | Perfectly uniform solid blue from horizon to top edge. |
| 5 | Barn | **No** | Only a simple cabin exterior; no stalls, bars, straw, hay, or tack interior. |
| 6 | Materials | **Yes** | Wood-grain cabin, plaid shirt, mottled dirt path vs flat solid sky. |

---

## Summary matrix

| Criterion | pasture | barn | ride |
|-----------|---------|------|------|
| 1 Horse body | Yes | Yes | No |
| 2 Rider | Yes | Yes | No |
| 3 Vegetation | Yes | Yes | Yes |
| 4 Sky | No | No | No |
| 5 Barn | Yes | Yes | No |
| 6 Materials | Yes | Yes | Yes |
