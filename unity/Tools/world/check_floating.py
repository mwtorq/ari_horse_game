"""Flag stone or concrete pieces that hang in the air: front steps, landings, pillars and plinths (B1073).

Imports each FBX and looks at every downward-facing face of a step-like material between 5 cm and 3.5 m above
the model's ground: if nothing is under it for more than 6 cm, the piece floats (user Dec 24: "steps are
floating", "Make sure all city building steps work", "Adjacent pillars too").

Run from unity/:  /tmp/bpyenv/bin/python -I Tools/world/check_floating.py -- Assets/World/Art/Models/Town/Lm*.fbx
Prints one line per floating piece (model, material, center, size, gap) and exits 1 if any were found, and for each
model how much of its roofed floor the player reaches on foot from the street ("--maps=<dir>" saves a top-down map:
green reached, red roofed but out of reach, purple open but out of reach, dark walls).

Known, accepted results (Dec 24): pieces carried sideways rather than from below are listed but fine (parking
garage decks on columns, the canal bridge arch, door heads in the apartment towers and science center, the
station's window sills, mannequin parts, the mall fountain tiers, the Grand Hotel's sills). The Concert Hall's
closed shells and the Sports Center's seating are out of reach by design; every other model should reach 85% or more.
"""
import sys

import bpy
from mathutils import Vector
from mathutils.bvhtree import BVHTree

BASE = ("t_stone", "c_concrete", "t_plaster", "t_brick", "t_marble", "t_granite", "c_stone", "t_step", "c_step")
LOW, HIGH, GAP, MIN_AREA = 0.05, 3.5, 0.06, 0.04


def faces_of(path):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    tris, mats = [], []
    verts = []
    for ob in bpy.context.scene.objects:
        if ob.type != 'MESH':
            continue
        me = ob.evaluated_get(bpy.context.evaluated_depsgraph_get()).to_mesh()
        mw = ob.matrix_world
        base = len(verts)
        verts += [mw @ v.co for v in me.vertices]
        names = [s.material.name if s.material else "" for s in ob.material_slots]
        for p in me.polygons:
            tris.append([base + i for i in p.vertices])
            mats.append(names[p.material_index] if p.material_index < len(names) else "")
    return verts, tris, mats


SIDES = (Vector((1, 0, 0)), Vector((-1, 0, 0)), Vector((0, 1, 0)), Vector((0, -1, 0)))


def inside(tree, p):
    """True when p is inside a closed piece: the faces met sideways are back faces in at least three directions."""
    n = 0
    for d in SIDES:
        hit = tree.ray_cast(p, d, 60.0)
        if hit[0] is not None and hit[1].dot(d) > 0.3:
            n += 1
    return n >= 3


def check(path):
    verts, polys, mats = faces_of(path)
    if not verts:
        return []
    ground = 0.0
    tree0 = BVHTree.FromPolygons(verts, polys)
    NAME[0] = path.split("/")[-1][:-4]
    got, total = reach(verts, tree0)
    print("  on foot from the street: %.0f of %.0f m2 of roofed floor (%.0f%%)" % (got, total, 100 * got / max(total, 1)),
          flush=True)                                                   # the street: every model is built on z = 0
    tree = BVHTree.FromPolygons(verts, polys)
    out, seen = [], set()
    for poly, mat in zip(polys, mats):
        if not mat.lower().startswith(BASE):
            continue
        pts = [verts[i] for i in poly]
        n = (pts[1] - pts[0]).cross(pts[2] - pts[0])
        if n.length < 1e-9:
            continue
        area = n.length / 2 if len(pts) == 3 else n.length
        n.normalize()
        if n.z > -0.9 or area < MIN_AREA:
            continue
        c = sum(pts, Vector()) / len(pts)
        h = c.z - ground
        if not (LOW < h < HIGH):
            continue
        # sample the center and points toward each corner: a piece floats if some part has nothing under it
        gaps = []
        for p in [c] + [c.lerp(q, 0.8) for q in pts]:
            o = p - Vector((0, 0, 0.003))
            hit = tree.ray_cast(o, Vector((0, 0, -1)), h + 0.1)
            if (hit[0] is not None and hit[1].z < -0.5) or inside(tree, o):
                gaps.append(0.0)                                   # first face below faces down: inside a solid
            else:
                gaps.append(hit[3] + 0.003 if hit[0] is not None else p.z - ground)
        g = min(gaps)                                              # an overhang (a counter top, a cornice) is fine
        if g <= GAP:
            continue
        xs, ys = [q.x for q in pts], [q.y for q in pts]
        a, b = sorted((max(xs) - min(xs), max(ys) - min(ys)))
        if h > 2.3 and a < 0.6 * b:
            continue                                               # a door or window head, carried by the walls
        key = (mat, round(c.x, 1), round(c.y, 1), round(c.z, 1))
        if key in seen:
            continue
        seen.add(key)
        out.append("%s  %-12s at (%.1f, %.1f, %.2f)  %.1f x %.1f  gap %.2f m" % (
            path.split("/")[-1][:-4], mat, c.x, c.y, h, max(xs) - min(xs), max(ys) - min(ys), g))
    return out


STEP_UP = 0.35                                                     # the player's CharacterController.stepOffset
CELL, HEAD = 0.25, 1.7
MAP_DIR, NAME = None, [""]


def reach(verts, tree):
    """Flood-fill on foot from the street around the model: which roofed floor can the player walk onto?

    Each 0.25 m cell's floor is the first surface below 3.4 m; a cell is open when nothing is in the way between
    knee and head height; neighbors join when their floors differ by at most STEP_UP. Returns (roofed m2 reached,
    roofed m2 in all)."""
    x0, x1 = min(v.x for v in verts) - 2, max(v.x for v in verts) + 2
    y0, y1 = min(v.y for v in verts) - 2, max(v.y for v in verts) + 2
    nx, ny = int((x1 - x0) / CELL) + 1, int((y1 - y0) / CELL) + 1
    down, up = Vector((0, 0, -1)), Vector((0, 0, 1))
    floor, roof = {}, set()
    for i in range(nx):
        for j in range(ny):
            x, y = x0 + i * CELL, y0 + j * CELL
            # the lowest upward surface with head room over it (the street counts): under a ceiling or a
            # table top that is the floor; a table top itself has a floor-height jump around it
            tops, zc, last = [], 3.4, None
            for _ in range(16):
                hit = tree.ray_cast(Vector((x, y, zc)), down, zc + 0.2)
                if hit[0] is None:
                    break
                if hit[1].z > 0.5:
                    tops.append(hit[0].z)
                last, zc = hit, hit[0].z - 0.002
            if last is None or ((last[1].z > -0.5 or last[0].z > 0.05) and min(tops, default=1.0) > 0.02):
                tops.append(0.0)                                   # the street, unless a solid sits on it
            z = None
            for t in sorted(tops):
                if t > 0.02 and inside(tree, Vector((x, y, t + 0.01))):
                    continue                                       # a face buried inside another piece
                if tree.ray_cast(Vector((x, y, t + STEP_UP + 0.02)), up, HEAD - STEP_UP)[0] is None:
                    z = t
                    break
            if z is None:
                continue                                           # a wall, a post or a low beam
            floor[i, j] = z
            if tree.ray_cast(Vector((x, y, z + HEAD)), up, 40.0)[0] is not None:
                roof.add((i, j))
    todo = [c for c in floor if c[0] in (0, nx - 1) or c[1] in (0, ny - 1)]
    seen = set(todo)
    while todo:
        i, j = todo.pop()
        for c in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if c in floor and c not in seen and abs(floor[c] - floor[i, j]) <= STEP_UP:
                seen.add(c)
                todo.append(c)
    a = CELL * CELL
    if MAP_DIR:                                                    # a top-down map: reached / walled / roofed
        from PIL import Image
        im = Image.new("RGB", (nx, ny), (0, 0, 0))
        for i in range(nx):
            for j in range(ny):
                c = (i, j)
                if c not in floor:
                    col = (40, 40, 40)
                else:
                    v = min(255, int(floor[c] * 70))
                    col = (60, 120 + v // 2, 60) if c in seen else ((200, 60, 60) if c in roof else (120, 110, 160))
                im.putpixel((i, ny - 1 - j), col)
        im.resize((nx * 2, ny * 2)).save("%s/%s.png" % (MAP_DIR, NAME[0]))
    return len(roof & seen) * a, len(roof) * a


def main():
    global MAP_DIR
    args = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    if args and args[0].startswith("--maps="):                     # --maps=<dir>: save a walk map per model
        MAP_DIR, args = args[0][7:], args[1:]
    bad = []
    for p in args:
        r = check(p)
        bad += r
        print("%-28s %s" % (p.split("/")[-1], "ok" if not r else "%d floating" % len(r)), flush=True)
    for line in bad:
        print(line)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
