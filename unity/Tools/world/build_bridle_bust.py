"""A horse's head and neck wearing a bridle, cut from the game's own horse and made light, for the walls of the tack
shops (B1727: the bridles hung there read as rude, first as bare straps and then on narrow carved heads).

Run from unity/:  python3 -I Tools/world/build_bridle_bust.py            (Blender's bpy module)
Writes Tools/world/bridle_bust.json, which shop_goods.py and build_landmarks.py place: parts of points and triangles in
meters, x across the face, y out of the wall (the wall is y = 0), z up from the middle of the neck where it meets the wall.
"""
import json, math, os
import bpy, bmesh
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree

HERE = os.path.dirname(os.path.abspath(__file__))
WALL, SCALE = -1.10, 0.8                       # where the neck is cut, and the size on the wall
FACES = {"head": 400, "eye": 40, "bridle": 600}

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(HERE, "..", "..", "Assets", "Ranch", "Art", "Models", "PaintHorse.fbx"))
bpy.context.scene.frame_set(1)
by = lambda key: sorted((o for o in bpy.data.objects if o.type == "MESH" and o.data.materials and o.data.materials[0].name.startswith(key)), key=lambda o: -len(o.data.vertices))
dg = bpy.context.evaluated_depsgraph_get()


def standing(o):
    e = o.evaluated_get(dg); me = bpy.data.meshes.new_from_object(e); me.transform(e.matrix_world)
    return me


def light(me, faces, cut):
    bm = bmesh.new(); bm.from_mesh(me)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004)
    if cut:
        bmesh.ops.bisect_plane(bm, geom=list(bm.verts) + list(bm.edges) + list(bm.faces), plane_co=(0, WALL, 0), plane_no=(0, 1, 0), clear_outer=True)
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.z < 0.9], context="VERTS")
        bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary], sides=0)
    bmesh.ops.triangulate(bm, faces=bm.faces)
    d = bpy.data.meshes.new("d"); bm.to_mesh(d); bm.free()
    o = bpy.data.objects.new("d", d); bpy.context.scene.collection.objects.link(o)
    m = o.modifiers.new("d", "DECIMATE"); m.ratio = min(1.0, faces / len(d.polygons))
    bpy.context.view_layer.update()
    e = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); e.calc_loop_triangles()
    return np.array([v.co[:] for v in e.vertices]), [list(t.vertices) for t in e.loop_triangles]


def ring(c, R, r, n=8, k=3):
    vs, ts = [], []
    for i in range(n):
        a = i / n * math.tau; d = Vector((0, math.cos(a), math.sin(a)))
        for j in range(k):
            b = j / k * math.tau; vs.append(Vector(c) + d * (R + r * math.cos(b)) + Vector((r * math.sin(b), 0, 0)))
            p, q, u, w = i * k + j, i * k + (j + 1) % k, (i + 1) % n * k + j, (i + 1) % n * k + (j + 1) % k
            ts += [[p, u, q], [q, u, w]]
    return np.array([v[:] for v in vs]), ts


def rope(pts, r, k=3):
    vs, ts = [], []
    pts = [Vector(p) for p in pts]
    for i, p in enumerate(pts):
        t = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized(); n = t.cross(Vector((0, 0, 1))).normalized(); b = t.cross(n)
        vs += [p + (n * math.cos(j / k * math.tau) + b * math.sin(j / k * math.tau)) * r for j in range(k)]
        if i:
            for j in range(k):
                p0, p1, q0, q1 = (i - 1) * k + j, (i - 1) * k + (j + 1) % k, i * k + j, i * k + (j + 1) % k
                ts += [[p0, p1, q0], [p1, q1, q0]]
    return np.array([v[:] for v in vs]), ts


def join(parts):
    vs, ts, n = [], [], 0
    for v, t in parts: vs.append(v); ts += [[a + n for a in q] for q in t]; n += len(v)
    return np.concatenate(vs), ts


head = light(standing(by("horse_coat")[0]), FACES["head"], True)
straps = light(standing(by("horse_tack")[1]), FACES["bridle"], False)
skin = BVHTree.FromPolygons([Vector(v) for v in head[0]], head[1])
_full = standing(by("horse_coat")[0])
_full = BVHTree.FromPolygons([v.co.copy() for v in _full.vertices], [list(p.vertices) for p in _full.polygons])


def off(tree, p):                               # how far p is outside a skin, and which way is out
    at, n, _, _ = tree.find_nearest(p)
    return (p - at).dot(n), n


for i, p in enumerate(straps[0]):               # the light head bulges and dips: keep every strap as far off it as off the real one
    near, n = off(skin, Vector(p))
    straps[0][i] = Vector(p) + n * max(0.0, max(off(_full, Vector(p))[0], 0.0) + 0.0035 - near)
bit = Vector((0.07, -1.562, 1.288))


def lie(s, y, z, gap=0.012):                    # the point on side s of the neck at y, z, just off the skin
    at, n, _, _ = skin.ray_cast(Vector((s, y, z)), Vector((-s, 0, 0)))
    return at + n * gap


def crest(y):
    return skin.ray_cast(Vector((0.0001, y, 3)), Vector((0, 0, -1)))[0]


reins = []
for s in (-1, 1):                               # from the bit back along the neck and up over the crest
    side = [lie(s, y, 1.47 + (crest(y).z - 0.03 - 1.47) * q) for q in (0, 0.33, 0.67, 1.0) for y in (-1.3 + 0.14 * q,)]
    reins.append(rope([(s * 0.078, -1.55, 1.265), (s * 0.1, -1.47, 1.245), (s * 0.12, -1.4, 1.285), (s * 0.122, -1.345, 1.36)] + side + [crest(-1.16) + Vector((0, 0, 0.012))], 0.0075))
parts = {"head": head, "eye": light(standing(by("horse_eye")[0]), FACES["eye"], False), "bridle": join([straps] + reins),
         "bit": join([ring((s * 0.076, bit.y, bit.z), 0.029, 0.0055) for s in (-1, 1)])}
neck = head[0][head[0][:, 1] > WALL - 0.002]
mid = (neck[:, 2].min() + neck[:, 2].max()) / 2
out = {}
for k, (v, t) in parts.items():
    t = list({frozenset(q): q for q in t}.values())                         # thinning can leave one triangle twice
    p = np.stack([v[:, 0], WALL - v[:, 1], v[:, 2] - mid], 1) * SCALE       # y turns round, so the triangles do too
    out[k] = {"v": [round(float(a), 4) for a in p.reshape(-1)], "t": [i for q in t for i in (q[0], q[2], q[1])]}
    print("RESULT", k, len(v), "points", len(t), "triangles", p.min(0).round(2), p.max(0).round(2))
json.dump({"note": "Built by Tools/world/build_bridle_bust.py from the game's own horse (B1727).", **out}, open(os.path.join(HERE, "bridle_bust.json"), "w"), separators=(",", ":"))
