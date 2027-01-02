"""Eyelashes, and the long feeler hairs on a horse's lips, chin and nostrils (B1984). The model has neither, and up close a face without
them looks molded. Finds the edge of each upper lid by looking out from the middle of the eye, and picks places on the muzzle. Writes
Assets/Ranch/Data/horse_face_hairs.json, which Breeds/Editor/BreedSetup.cs (FaceHairs) adds to the coat's mesh. Each point is told by the
three corners of the coat triangle it grows from (their places in the coat picture) and how far it lies along and off that triangle, so it
holds whatever way the importer turns the model. Run from unity/:
    python3 Tools/blender/make_face_hairs.py"""
import glob, json, math, os
import bpy, numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.join(HERE, "..", "..", "Assets")
STEPS = 4
rng = np.random.default_rng(11)
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(ROOT, "Ranch", "Art", "Models", "PaintHorse.fbx"))
M = [o for o in bpy.data.objects if o.type == 'MESH']
coat = next(o for o in M if o.data.materials[0].name.startswith("horse_coat")); glass = next(o for o in M if o.data.materials[0].name.startswith("horse_eye"))
me = coat.data; me.calc_loop_triangles(); uv = me.uv_layers[0].data
R = [coat.matrix_world @ v.co for v in me.vertices]              # as the model is made, head low and eyes shut
# ... and as the horse stands, with its eyes open. The hairs are laid out on this one and taken back to the other through the bones.
arm = next(o for o in bpy.data.objects if o.type == 'ARMATURE'); act = next(a for a in bpy.data.actions if a.name.endswith("|Idle"))
arm.animation_data_create(); arm.animation_data.action = act
if act.slots: arm.animation_data.action_slot = act.slots[0]
bpy.context.scene.frame_set(1); dg = bpy.context.evaluated_depsgraph_get(); aw = arm.matrix_world
posed = coat.evaluated_get(dg).data; P = [coat.matrix_world @ v.co for v in posed.vertices]
moved = {b.name: np.array(aw @ b.matrix @ b.bone.matrix_local.inverted() @ aw.inverted()) for b in arm.pose.bones}
names = {g.index: g.name for g in coat.vertex_groups}
bone = [names[max(v.groups, key=lambda g: g.weight).group] for v in me.vertices]
has = lambda i, k: sum(g.weight for g in me.vertices[i].groups if k in names[g.group])
tris = [t for t in me.loop_triangles]
turn = coat.matrix_world.to_3x3().inverted().transposed()
facing = lambda t: (turn @ t.normal).normalized()
def open_facing(t):
    a, b, c = (P[i] for i in t.vertices); q, w, e = (R[i] for i in t.vertices)
    return (b - a).cross(c - a).normalized() * (1 if (w - q).cross(e - q).dot(facing(t)) > 0 else -1)
def back(i, p):
    w = {names[g.group]: g.weight for g in me.vertices[i].groups}; S = sum(moved[k] * x for k, x in w.items()) / sum(w.values())
    return Vector(np.linalg.solve(S, [*p, 1])[:3])
hairs = []


def write(t, pts, half):
    """One hair: where its points lie, in the terms of the triangle it grows from."""
    root = min(t.vertices, key=lambda i: (P[i] - pts[0]).length); pts = [back(root, p) for p in pts]
    a, b, c = (R[i] for i in t.vertices); e1, e2 = b - a, c - a; n = e1.cross(e2); size = math.sqrt(n.length); n.normalize()
    if n.dot(facing(t)) < 0: n = -n
    G = np.array([[e1.dot(e1), e1.dot(e2)], [e1.dot(e2), e2.dot(e2)]]); out = []
    for p in pts:
        d = p - a; s = np.linalg.solve(G, [d.dot(e1), d.dot(e2)]); out += [round(float(s[0]), 4), round(float(s[1]), 4), round(d.dot(n) / size, 4)]
    hairs.append({"corners": [round(c, 5) for l in t.loops for c in uv[l].uv], "root": list(t.vertices).index(root), "points": out, "half": round(half / size, 5)})


# Lashes: from the middle of each eye, every way round the line of sight, the first look past the lid is the lid's edge.
lid = [t for t in tris if not all("Eye_" in bone[i] for i in t.vertices)]
near = BVHTree.FromPolygons(P, [tuple(t.vertices) for t in lid])
E = [glass.matrix_world @ v.co for v in glass.evaluated_get(dg).data.vertices]; split = float(np.median([p.x for p in E]))
head_mid = Vector((split, 0, 0))
nose = Vector(np.mean([P[i] for i in range(len(P)) if "UP_Lip" in bone[i]], axis=0))
for sgn in (1, -1):
    ball = [p for p in E if (p.x - split) * sgn > 0]; c = sum(ball, Vector()) / len(ball); r = sum((p - c).length for p in ball) / len(ball)
    brow = Vector(np.mean([P[i] for i in range(len(P)) if "UP_Eyelid" in bone[i] and (P[i].x - split) * sgn > 0], axis=0))
    under = Vector(np.mean([P[i] for i in range(len(P)) if "BT_Eyelid" in bone[i] and (P[i].x - split) * sgn > 0], axis=0))
    fore = (nose - c); fore.x = 0; fore.normalize(); out = Vector((sgn, 0, 0)); up = fore.cross(out) * sgn
    if up.dot(brow - under) < 0: up = -up
    look = (out + 0.25 * fore).normalized(); fore = (fore - fore.dot(look) * look).normalized(); up = (up - up.dot(look) * look).normalized()
    edge = []
    for k in range(-20, 205, 5):
        a = math.radians(k); side = fore * math.cos(a) + up * math.sin(a)
        for deg in range(5, 100, 1):
            t_ = math.radians(deg); hit = near.ray_cast(c, look * math.cos(t_) + side * math.sin(t_), r * 3)
            if hit[0] is not None: edge.append((k, hit[0], lid[hit[2]], side)); break
    print("edge", [(k, [round(x, 2) for x in ((p - c).dot(fore) / r, (p - c).dot(up) / r, (p - c).dot(look) / r)]) for k, p, t, s in edge][::3]); print("eye", sgn, "r %.4f" % r, [(k, round((p - c).length / r, 2), round(math.degrees(look.angle(p - c))), round(has(t.vertices[0], "UP_Eyelid"), 1)) for k, p, t, s in edge][::4])
    for (k0, p0, t0, s0), (k1, p1, t1, s1) in zip(edge, edge[1:]):
        for m in range(2):
            f = (m + rng.random()) / 2; k = k0 + (k1 - k0) * f
            if k < 8 or k > 168 or (p1 - p0).length > .4 * r: continue
            p = p0.lerp(p1, f); t = t0 if f < .5 else t1; side = s0.lerp(s1, f)
            mid = math.sin(math.radians(k)) ** .6; L = r * (.55 + .55 * mid) * (.8 + .4 * rng.random())
            d = (look * 1.0 - up * .30 + side * .12 + fore * .12 + Vector(rng.normal(0, .10, 3))).normalized(); q = p + look * .07 * r; pts = [q.copy()]
            for s in range(STEPS - 1): q = q + d * L / (STEPS - 1); pts.append(q.copy()); d = (d + up * .20).normalized()   # they curve up
            write(t, pts, .0005)
lashes = len(hairs)

# Feelers: long, thin and few, on the chin, both lips and round the nostrils.
tip = (nose - sum(E, Vector()) / len(E)).normalized()
for t in tris:
    bs = [bone[i] for i in t.vertices]; mid = sum((P[i] for i in t.vertices), Vector()) / 3; n = open_facing(t)
    rate = 9000 if all("BT_Lip" in b for b in bs) else 5200 if all("UP_Lip" in b for b in bs) else 2600 if all("_Nose" in b for b in bs) else 0
    inside = BVH_IN.ray_cast(mid + n * .002, n, .03)[0] is not None if (BVH_IN := globals().get("_all") or globals().setdefault("_all", BVHTree.FromPolygons(P, [tuple(x.vertices) for x in tris]))) else False
    if not rate or inside: continue
    for _ in range(int(rate * t.area * coat.matrix_world.to_scale()[0] ** 2 + rng.random())):
        u, w = rng.random(2)
        if u + w > 1: u, w = 1 - u, 1 - w
        a, b, c = (P[i] for i in t.vertices); p = a + (b - a) * u + (c - a) * w
        L = (.020 + .026 * rng.random()) * (1.15 if "BT_Lip" in bs[0] else .8); d = (n + tip * .25 + Vector(rng.normal(0, .16, 3))).normalized(); bend = Vector(rng.normal(0, .12, 3)); q = p - n * .0006; pts = [q.copy()]
        for s in range(STEPS - 1): q = q + d * L / (STEPS - 1); pts.append(q.copy()); d = (d + bend).normalized()
        write(t, pts, .00034)

# A spot inside a nostril that is dark on every coat: the hairs take their color there.
deep = Image.open(os.path.join(HERE, "data", "paint_coat_nostrils.png")); print("lashes", lashes, "feelers", len(hairs) - lashes, "nostril mask", deep.size)
import importlib.util, re
box = eval(re.search(r"^BOX\s*=\s*(.+?)(#|$)", open(os.path.join(HERE, "coat_nostrils.py")).read(), re.M).group(1))
worst = None; S = 1024; q = [v * S // 4096 for v in box]
for f in sorted(glob.glob(os.path.join(ROOT, "*", "Art", "Textures", "horse_coat*.jpg"))):
    if f.endswith(("_nor.jpg", "_ao.jpg")): continue
    a = np.asarray(Image.open(f).convert("RGB").resize((S, S), Image.BOX), np.float32).max(2)[q[1]:q[3], q[0]:q[2]]; worst = a if worst is None else np.maximum(worst, a)
from scipy import ndimage as nd
soft = nd.maximum_filter(worst, 5); y, x = np.unravel_index(soft.argmin(), soft.shape); print("darkest spot", soft.min(), "of 255 on every coat at", x + q[0], y + q[1])
dark = [round((x + q[0] + .5) / S, 5), round(1 - (y + q[1] + .5) / S, 5)]
json.dump({"note": "Built by Tools/blender/make_face_hairs.py (B1984).", "steps": STEPS, "dark": dark, "hairs": hairs}, open(os.path.join(ROOT, "Ranch", "Data", "horse_face_hairs.json"), "w"), separators=(",", ":"))
