"""Can the player walk into each landmark? The same walk as Unity's WorldBuilder.CanEnter, on the FBX alone (B1624).

Build 3151 failed 28 minutes in because the Observation Tower's top step was buried in its round base, so two rises
became one 0.34 m rise; check_floating.py's walk has no body width and passed it. This one uses the player's real
body (0.34 m round and 1.83 m tall with the skin, climbing under 0.31 m) on a 0.25 m grid from the street inward,
until it stands somewhere roofed with walls on three of its four sides.

Run from unity/:  /tmp/bpyenv/bin/python -I Tools/world/enter_check.py -- Assets/World/Art/Models/Town/Lm*.fbx
Prints one line per model and exits 1 if a building can't be entered. Open landmarks (OPEN, the same list as
WorldBuilder.OpenLandmarks) are skipped. It doesn't see things Unity adds later, such as people and props.
"""
import math
import sys
from collections import Counter, deque

import bpy
from mathutils import Vector
from mathutils.bvhtree import BVHTree

OPEN = {"LM_FerrisWheel", "LM_Carousel", "LM_HorsePlaza", "LmMonument", "LmCanal", "LmLanternGate", "LmBandshell", "LM_TVTower"}
SKIN = 0.04
RADIUS, TALL, CLIMB, CELL = 0.3 + SKIN, 1.75 + 2 * SKIN, 0.35 - SKIN, 0.25
LOW, HIGH = RADIUS + CLIMB + 0.05, TALL - RADIUS + 0.1              # the body's axis over the floor
BODY = [LOW + (HIGH - LOW) * k / 6 for k in range(7)]
DOWN, UP = Vector((0, 0, -1)), Vector((0, 0, 1))
SIDES = (Vector((1, 0, 0)), Vector((-1, 0, 0)), Vector((0, 1, 0)), Vector((0, -1, 0)))


def load(path):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    verts, polys = [], []
    for ob in bpy.context.scene.objects:
        if ob.type == 'MESH':
            base = len(verts)
            verts += [ob.matrix_world @ v.co for v in ob.data.vertices]
            polys += [[base + i for i in p.vertices] for p in ob.data.polygons]
    return verts, BVHTree.FromPolygons(verts, polys)


def can_enter(verts, tree):
    """None if the body gets into a room, else why not."""
    x0, x1 = min(v.x for v in verts) - 3, max(v.x for v in verts) + 3
    y0, y1 = min(v.y for v in verts) - 3, max(v.y for v in verts) + 3
    nx, ny = math.ceil((x1 - x0) / CELL), math.ceil((y1 - y0) / CELL)
    floor, rises = {}, Counter()

    def stand(i, j, frm):
        x, y = x0 + (i + 0.5) * CELL, y0 + (j + 0.5) * CELL
        hit = tree.ray_cast(Vector((x, y, frm + 1.2)), DOWN, 2.7)[0]
        z = max(0.0, hit.z) if hit else 0.0                         # the street is at 0
        if z - frm > CLIMB:
            rises[round(z - frm, 1)] += 1
            return None
        if any(tree.find_nearest(Vector((x, y, z + h)), RADIUS)[0] is not None for h in BODY):
            return None
        return z

    def inside(i, j, z):
        p = Vector((x0 + (i + 0.5) * CELL, y0 + (j + 0.5) * CELL, z + 1.2))
        return tree.ray_cast(p, UP, 60.0)[0] is not None and sum(tree.ray_cast(p, d, 80.0)[0] is not None for d in SIDES) >= 3

    todo = deque()
    for i in range(nx):
        for j in range(ny):
            if i in (0, nx - 1) or j in (0, ny - 1):
                floor[i, j] = 0.0
                todo.append((i, j))
    while todo:
        i, j = todo.popleft()
        z = floor[i, j]
        if inside(i, j, z):
            return None
        for c in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if c in floor or not (0 <= c[0] < nx and 0 <= c[1] < ny):
                continue
            s = stand(*c, z)
            if s is not None:
                floor[c] = s
                todo.append(c)
    return "walked %d spots, highest floor %.2f m; steps too high: %s" % (
        len(floor), max(floor.values()), ", ".join("%.1f m x%d" % r for r in rises.most_common(4)) or "none")


def main():
    bad = 0
    for path in sys.argv[sys.argv.index("--") + 1:]:
        name = path.split("/")[-1][:-4]
        if name in OPEN:
            print("enter check %s: open, skipped" % name, flush=True)
            continue
        why = can_enter(*load(path))
        bad += why is not None
        print("enter check %s: %s" % (name, "ok" if why is None else "FAIL " + why), flush=True)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
