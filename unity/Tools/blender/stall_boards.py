"""Stall woodwork for the barn models: flat, sawn boards laid along the walls in place of lap siding stood on end (which
looked like a row of round logs), posts and beams cut from single boards, a cap rail along the partitions and stall
fronts, and a round rubber water bucket with a wire handle on a hook (B1984).

    python3 -I Tools/blender/stall_boards.py Assets/Ranch/Art            dresses the barn, wing and stall gate models as they are
    python3 -I Tools/blender/stall_boards.py Assets/Ranch/Art texture    makes Textures/stall_boards_diff.jpg and _nor.jpg

build_env.py, build_barn_wing.py and build_rundown.py call dress() themselves, so a rebuild gives the same woodwork.
Materials: stall_boards and stall_bucket (materials.json). One tile of the picture is 2 m: ten boards, each 20 cm wide.
"""
import math, os, random, sys

TILE, ROWS = 2.0, 10
JOINTS = (1, 4, 6, 9)       # rows, from the top of the picture, where two boards meet end to end
BOARD = TILE / ROWS
FLOOR = 0.2


def islands(bm):
    seen = set()
    for f in bm.faces:
        if f in seen:
            continue
        part, todo = [], [f]
        seen.add(f)
        while todo:
            a = todo.pop()
            part.append(a)
            for e in a.edges:
                for b in e.link_faces:
                    if b not in seen:
                        seen.add(b)
                        todo.append(b)
        yield part


def wood_uv(f, uv, rnd):
    """Boards run along the longer side of a face. A face no wider than a board is cut from the middle of one."""
    from mathutils import Vector
    n = f.normal
    L = [l.vert.co for l in f.loops]
    edge = max(((L[(i + 1) % len(L)] - L[i]) for i in range(len(L))), key=lambda e: e.length)
    along = edge.normalized()
    if max(abs(along.x), abs(along.y), abs(along.z)) == abs(min(along, key=abs)) or along.length < .5:
        along = Vector((1, 0, 0))
    k = max(range(3), key=lambda i: abs(along[i]))
    if along[k] < 0:
        along = -along
    across = n.cross(along).normalized()
    c = max(range(3), key=lambda i: abs(across[i]))
    if across[c] < 0:
        across = -across
    u, v = [p.dot(along) for p in L], [p.dot(across) for p in L]
    wide = max(v) - min(v)
    if wide <= BOARD * .95:                         # one board: a post, a beam, a rail, a cut end
        row, mid, slide = rnd.choice([k for k in range(ROWS) if ROWS - 1 - k not in JOINTS]) + .5, (max(v) + min(v)) / 2, rnd.random() * TILE
        pairs = [(a + slide, row * BOARD + (b - mid) * .88) for a, b in zip(u, v)]
    else:                                           # whole boards up from the floor
        pairs = [(a, b - (FLOOR if c == 2 else 0.0)) for a, b in zip(u, v)]
    for l, (a, b) in zip(f.loops, pairs):
        l[uv].uv = (a / TILE, b / TILE)


def box(bm, uv, mat, lo, hi, rnd):
    import bmesh
    from mathutils import Matrix, Vector
    c, s = [(a + b) / 2 for a, b in zip(lo, hi)], [b - a for a, b in zip(lo, hi)]
    r = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(Vector(c)) @ Matrix.Diagonal((*s, 1)))
    faces = {f for v in r["verts"] for f in v.link_faces}
    bmesh.ops.recalc_face_normals(bm, faces=list(faces))
    for f in faces:
        f.material_index, f.smooth = mat, False
        f.normal_update()
        wood_uv(f, uv, rnd)


def bucket(bm, uv, mats, at, wall):
    """at: middle of the bucket; wall: unit XY vector toward the wall it hangs on."""
    from mathutils import Vector
    rubber, water, wire = mats
    N, c = 22, Vector(at)
    # outside up to the rolled rim, over it and down the inside: (radius, height)
    prof = [(.118, -.135), (.126, -.13), (.148, .10), (.151, .112), (.161, .116), (.164, .126), (.158, .135), (.149, .133), (.142, .118), (.137, .05)]
    rings = [[bm.verts.new(c + Vector((r * math.cos(math.tau * i / N), r * math.sin(math.tau * i / N), h))) for i in range(N)] for r, h in prof]

    def put(vs, m, smooth=True):
        f = bm.faces.new(vs)
        f.material_index, f.smooth = m, smooth
        for l in f.loops:
            l[uv].uv = (l.vert.co.x + l.vert.co.y, l.vert.co.z)
        return f
    for a, b in zip(rings[:-1], rings[1:]):
        for i in range(N):
            j = (i + 1) % N
            put((a[i], a[j], b[j], b[i]), rubber)
    put(rings[0][::-1], rubber, False)
    put([bm.verts.new(c + Vector((.1405 * math.cos(math.tau * i / N), .1405 * math.sin(math.tau * i / N), .088))) for i in range(N)], water, False)
    # the wire handle, from the two ears up to the hook on the wall
    w = Vector((wall[0], wall[1], 0)).normalized()
    side = Vector((-w.y, w.x, 0))
    top = c + w * .185 + Vector((0, 0, .29))
    pts = []
    for k in range(13):
        t = -1 + 2 * k / 12
        drop = abs(t) ** 2.6
        pts.append(top + side * (.157 * math.copysign(1 - (1 - abs(t)) ** 1.7, t)) + (c + Vector((0, 0, .105)) - top) * drop)
    tube(bm, put, pts, .0035, wire)
    # a screw hook: a plate on the boards and a bent pin that holds the handle
    back = c + w * .24
    tube(bm, put, [back + Vector((0, 0, .315)), top + Vector((0, 0, .03)), top + Vector((0, 0, -.008)), top - w * .028 + Vector((0, 0, -.012)), top - w * .04 + Vector((0, 0, .016))], .0055, wire)


def tube(bm, put, pts, r, m, sides=6):
    from mathutils import Vector
    rings = []
    for k, p in enumerate(pts):
        d = (pts[min(k + 1, len(pts) - 1)] - pts[max(k - 1, 0)]).normalized()
        a = d.cross(Vector((.3, .2, .93)) if abs(d.z) < .9 else Vector((1, .1, 0))).normalized()
        b = d.cross(a)
        rings.append([bm.verts.new(p + (a * math.cos(math.tau * i / sides) + b * math.sin(math.tau * i / sides)) * r) for i in range(sides)])
    for a, b in zip(rings[:-1], rings[1:]):
        for i in range(sides):
            j = (i + 1) % sides
            put((a[i], a[j], b[j], b[i]), m)
    put(rings[0][::-1], m, False)
    put(rings[-1], m, False)


def dress(ob):
    """Gives a barn model its boards, cap rails and buckets. Nothing else in it changes."""
    import bpy, bmesh
    me = ob.data
    names = [m.name.split(".")[0] for m in me.materials]
    if "porch_wood" not in names:                    # has its boards already
        return None

    def slot(name):
        if name not in names:
            me.materials.append(bpy.data.materials.get(name) or bpy.data.materials.new(name))
            names.append(name)
        return names.index(name)
    boards = slot("stall_boards")
    bm = bmesh.new()
    bm.from_mesh(me)
    uv = bm.loops.layers.uv.active
    rnd = random.Random(1984)
    caps, tubs, gone, count = [], [], [], 0
    for part in list(islands(bm)):
        kind = names[part[0].material_index]
        vs = {v for f in part for v in f.verts}
        lo, hi = [min(v.co[i] for v in vs) for i in range(3)], [max(v.co[i] for v in vs) for i in range(3)]
        size = [b - a for a, b in zip(lo, hi)]
        if kind == "porch_wood":
            for f in part:
                f.material_index = boards
                wood_uv(f, uv, rnd)
            count += 1
            if abs(min(size[:2]) - .08) < .005 and max(size[:2]) > 1 and 1.35 < size[2] < 1.55 and abs(lo[2] - FLOOR) < .02:
                caps.append((lo, hi))
        elif kind in ("trough_rim", "trough_water") and max(size[:2]) < .33 and .9 < lo[2] < 1.4:
            gone += part
            if kind == "trough_rim":
                tubs.append([(a + b) / 2 for a, b in zip(lo, hi)])
        elif kind == "metal_dark" and max(size) < .08 and 1.2 < lo[2] < 1.4:
            gone += part                            # the little block that was the hook
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    for lo, hi in caps:
        t = 0 if hi[0] - lo[0] < .2 else 1          # across the wall
        a, b = list(lo), list(hi)
        a[t] -= .028
        b[t] += .028
        box(bm, uv, boards, (a[0], a[1], hi[2] - .004), (b[0], b[1], hi[2] + .04), rnd)
    wing = "Wing" in ob.name or abs(me.vertices[0].co.x) > 7
    if tubs:
        rubber, water, wire = slot("stall_bucket"), slot("trough_water"), slot("metal_dark")
    for at in tubs:
        wall = (0, 1) if wing else (math.copysign(1, at[0]), 0)
        bucket(bm, uv, (rubber, water, wire), at, wall)
    bm.to_mesh(me)
    bm.free()
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.material_slot_remove_unused()
    return count, len(caps), len(tubs)


BARNS = ("Barn", "BarnOpen", "BarnRundown", "BarnRundownOpen", "BarnWingA", "BarnWingB")


def relay(art, work=dress, words="wood parts %d, cap rails %d, buckets %d", models=BARNS + ("StallGate", "StallGateBroken")):
    """Opens each model, lets `work` change it, and saves it again."""
    import bpy
    here = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, here)
    src = open(os.path.join(here, "build_env.py"), encoding="utf-8").read()
    sys.argv = [sys.argv[0], "--", art]
    g = {"__file__": os.path.join(here, "build_env.py")}
    exec(compile(src.split("# ------------------------------------------------------------------ barn\n")[0], "build_env.py", "exec"), g)
    for name in models:
        g["clear"]()
        for mt in list(bpy.data.materials):
            bpy.data.materials.remove(mt)
        bpy.ops.import_scene.fbx(filepath=os.path.join(g["MODELS"], name + ".fbx"))
        ob = [o for o in bpy.context.selected_objects if o.type == 'MESH'][0]
        ob.name = name
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        if ob.data.has_custom_normals:
            bpy.ops.mesh.customdata_custom_splitnormals_clear()
        done = work(ob)
        print("RESULT", name, "has it already" if done is None else words % done)
        if done is not None:
            g["export"]([ob], name)


def texture(art):
    """Ten boards cut from the five of boards_grey (Poly Haven, CC0), laid flat, each its own tone, warm like old pine."""
    import numpy as np
    from PIL import Image, ImageFilter
    tex = os.path.join(art, "Textures")
    S, h = 1024, 1024 // ROWS
    src = np.asarray(Image.open(os.path.join(tex, "boards_grey_diff.jpg")).convert("RGB").rotate(90, expand=True), float) / 255
    n = src.shape[0]
    rnd = random.Random(7)
    lum = src.mean(2)
    edges = [round(k * n / 5) for k in range(6)]
    out, gap = np.zeros((S, S, 3)), np.zeros((S, S))
    base = np.array([122, 99, 73]) / 255
    for r in range(ROWS):
        y0, y1 = round(r * S / ROWS), round((r + 1) * S / ROWS)
        k = (r * 2 + r // 5) % 5
        strip = lum[edges[k] + 7:edges[k + 1] - 7]
        pieces = []
        for j in range(2):
            p = Image.fromarray((strip * 255).astype("uint8")).resize((S // 2, y1 - y0), Image.LANCZOS)
            a = np.asarray(p, float) / 255
            if (r + j) % 2:
                a = a[::-1, ::-1]
            a = np.roll(a, rnd.randrange(S // 2), 1)
            pieces.append(np.hstack([a, a]))
        # one long board: the two lengths run into each other softly, so nothing ends in the middle of a wall
        x = np.arange(S)
        mix = np.clip((np.abs((x / S * 2) % 2 - 1) - .5) * 9 + .5, 0, 1)
        joint = rnd.randrange(S)
        row = np.roll(pieces[0] * mix + pieces[1] * (1 - mix), joint, 1)
        fine = row - np.asarray(Image.fromarray((row * 255).astype("uint8")).filter(ImageFilter.GaussianBlur(24)), float) / 255
        slow = (row - fine) / max(1e-3, (row - fine).mean()) - 1
        tone = rnd.uniform(.86, 1.12)
        warm = np.array([1 + rnd.uniform(-.03, .03), 1, 1 + rnd.uniform(-.06, .05)])
        fine = np.clip(fine, -1, .09)                               # no pale scrapes: they repeat too plainly
        light = tone * (1 + .35 * slow) * (1 + 2.1 * fine)
        out[y0:y1] = light[..., None] * base * warm
        # the gap under each board, and its worn edges
        q = np.minimum(np.arange(y1 - y0) + .5, (y1 - y0) - np.arange(y1 - y0) - .5)
        g = np.clip(1 - q / 1.6, 0, 1)
        gap[y0:y1] = np.maximum(gap[y0:y1], g[:, None])
        for c in ((joint,) if r in JOINTS else ()):           # where two boards meet end to end, with a pair of nails
            gap[y0:y1, c] = 1
            for side in (-9, 9):
                for yy in (y0 + 24, y1 - 25):
                    x = (c + side) % S
                    gap[yy - 1:yy + 2, [(x - 1) % S, x, (x + 1) % S]] = .75
    out *= (1 - .8 * gap)[..., None]
    img = Image.fromarray((np.clip(out, 0, 1) * 255).astype("uint8"))
    img.save(os.path.join(tex, "stall_boards_diff.jpg"), quality=90)
    hgt = .25 * np.clip(out.mean(2), 0, 1) - .5 * gap
    dx, dy = (np.roll(hgt, -1, 1) - np.roll(hgt, 1, 1)) * 1.6, (np.roll(hgt, -1, 0) - np.roll(hgt, 1, 0)) * 1.6
    nrm = np.dstack([-dx, dy, np.ones_like(hgt)])
    nrm /= np.linalg.norm(nrm, axis=2, keepdims=True)
    Image.fromarray(((nrm * .5 + .5) * 255).astype("uint8")).save(os.path.join(tex, "stall_boards_nor.jpg"), quality=92)
    print("RESULT boards mean", (out.reshape(-1, 3).mean(0) * 255).round())


if __name__ == "__main__":
    (texture if sys.argv[2:] == ["texture"] else relay)(os.path.abspath(sys.argv[1]))
