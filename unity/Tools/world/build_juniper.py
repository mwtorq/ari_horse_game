"""Junipers for the desert and the canyons (B1984, build 3765: the small trees there were spruces at a quarter of their size,
so the red rock looked planted with Christmas trees). A low, wide tree with a twisted trunk that forks near the ground and a
lumpy crown of dense dusty green sprays. Writes Assets/World/Art/Textures/world_juniper_atlas.png, Models/Juniper.fbx and
Models/Juniper_Far.fbx, 4.2 m tall (WorldBuilder.cs puts them in place of small pines on sand and red rock).
Run from unity/ with Blender's Python: python -I Tools/world/build_juniper.py
"""
import math, os, random
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

ART = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art")
T, K = 512, 3
MEAN = np.array([94.0, 104.0, 58.0])
deep, mid, tip_ = np.array([38, 50, 30.0]), np.array([80, 97, 56.0]), np.array([132, 146, 92.0])
atlas = np.zeros((2 * T, 2 * T, 4), np.float32)
for tile in range(4):
    r = random.Random(160 + tile)
    t = T * K
    im = Image.new("RGBA", (t, t), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    twigs = []

    def grow(p, a, L, w, level):
        pts = [p]
        for i in range(10):
            a += r.uniform(-0.14, 0.14)
            pts.append((pts[-1][0] + math.sin(a) * L / 10, pts[-1][1] - math.cos(a) * L / 10))
        twigs.append((pts, w, level))
        if level < 2:
            for i in range(1 if level else 2, 10):
                for side in (-1, 1):
                    if r.random() < (1.0, 0.8)[level]:
                        grow(pts[i], a + side * r.uniform(0.35, 0.8), L * r.uniform(0.3, 0.46) * (1.25 - 0.07 * i), w * 0.6, level + 1)
    for k in range(5):
        u = (k - 2) / 2
        grow((t * (0.5 + 0.05 * u), t * 0.97), 0.78 * u + r.uniform(-0.12, 0.12), t * (0.62 - 0.19 * abs(u)) * r.uniform(0.8, 1.08), 11, 0)
    for pts, w, _ in twigs[:]:
        d.line(pts, fill=(96, 78, 58, 255), width=max(2, int(w)))
    order = sorted(twigs, key=lambda q: (q[2], r.random()))
    for pts, w, level in order:                                         # thin cords of tiny scale leaves, tapering to a point
        if level == 0 and r.random() < 0.5:
            continue
        own = r.uniform(-0.16, 0.16)                                    # one cord is older, the next one fresher
        for i in range(4 if level == 0 else 1, 11):
            f = i / 10
            lit = 0.08 + 0.10 * level + 0.34 * f + 0.28 * (1 - pts[i][1] / t) + own + r.uniform(-0.1, 0.1)
            lit = min(1, max(0, lit))
            col = deep + (mid - deep) * min(1, lit * 2) + (tip_ - mid) * max(0, lit * 2 - 1)
            a_, b_ = pts[i - 1], pts[i]
            rad = t * 0.0046 * (1.25 - 0.95 * f) * r.uniform(0.85, 1.2)
            for q in range(6):
                c = (a_[0] + (b_[0] - a_[0]) * q / 6 + r.uniform(-1, 1) * rad * 0.5, a_[1] + (b_[1] - a_[1]) * q / 6 + r.uniform(-1, 1) * rad * 0.5)
                d.ellipse((c[0] - rad, c[1] - rad, c[0] + rad, c[1] + rad), fill=(*[int(v) for v in col * r.uniform(0.9, 1.1)], 255))
    a = np.asarray(im).astype(np.float32)
    al = a[..., 3:] / 255
    atlas[(tile // 2) * T:(tile // 2 + 1) * T, (tile % 2) * T:(tile % 2 + 1) * T] = np.concatenate([a[..., :3] * al, al], -1).reshape(T, K, T, K, 4).mean((1, 3))
al = atlas[..., 3:]
rgb = np.where(al > 0.02, atlas[..., :3] / np.maximum(al, 1e-4), 0)
on = al[..., 0] > 0.5
rgb *= MEAN / rgb[on].mean(0)
far = np.stack([ndimage.gaussian_filter(rgb[..., k] * al[..., 0], 6) for k in range(3)], -1) / np.maximum(ndimage.gaussian_filter(al[..., 0], 6), 1e-3)[..., None]
rgb = np.where(al > 0.3, rgb, np.where(far > 0, far, MEAN))
Image.fromarray(np.concatenate([rgb, al * 255], -1).clip(0, 255).round().astype(np.uint8), "RGBA").save(os.path.join(ART, "Textures", "world_juniper_atlas.png"), optimize=True)
print("juniper sprays: cover %.2f" % on.mean())

import bpy
from mathutils import Vector

# the crown's lumps: center and half sizes, in meters
LUMPS = [((0.15, 0.05, 2.7), (0.85, 0.8, 0.8)), ((-0.85, 0.3, 2.3), (0.8, 0.75, 0.7)), ((0.95, -0.3, 2.05), (0.8, 0.75, 0.7)), ((0.25, 0.95, 1.9), (0.8, 0.7, 0.65)),
         ((-0.25, -0.95, 1.85), (0.8, 0.7, 0.65)), ((-1.55, 0.5, 1.5), (0.7, 0.65, 0.6)), ((1.6, -0.75, 1.25), (0.72, 0.66, 0.6)), ((1.4, 0.75, 1.3), (0.7, 0.66, 0.6)),
         ((-0.6, 1.4, 1.15), (0.68, 0.6, 0.55)), ((0.5, -1.5, 1.0), (0.7, 0.6, 0.55)), ((-1.3, -0.85, 1.05), (0.7, 0.66, 0.55)), ((-1.95, -0.1, 0.8), (0.5, 0.55, 0.42)),
         ((2.0, 0.1, 0.7), (0.5, 0.52, 0.4)), ((0.0, 0.1, 1.5), (0.95, 0.95, 0.7)), ((-0.3, 0.1, 3.35), (0.42, 0.42, 0.5)), ((0.55, 0.9, 0.85), (0.6, 0.55, 0.45))]


def build(name, per, size, sides, seed):
    r = random.Random(seed)
    v, f, uv, mi, nr = [], [], [], [], []

    def quad(pts, n, uvs, m):
        b = len(v)
        v.extend(pts); nr.extend(n if isinstance(n, list) else [n] * 4); f.append((b, b + 1, b + 2, b + 3)); uv.append(uvs); mi.append(m)

    def limb(p, q, r0, r1, bend, steps):
        """Twisted wood from p to q."""
        p, q = Vector(p), Vector(q)
        mid_ = (p + q) / 2 + Vector(bend)
        rows, x = [], None
        for i in range(steps + 1):
            t = i / steps
            c = p * (1 - t) ** 2 + mid_ * 2 * t * (1 - t) + q * t * t
            d = ((mid_ - p) * (1 - t) + (q - mid_) * t).normalized()
            x = (d.orthogonal() if x is None else x - d * x.dot(d)).normalized()
            y = d.cross(x)
            rad = r0 + (r1 - r0) * t
            rows.append([(c + (x * math.cos(u) + y * math.sin(u)) * rad * (1 + 0.22 * math.sin(2 * u + 3 * t)), (x * math.cos(u) + y * math.sin(u))) for u in (math.tau * k / sides + 0.9 * t for k in range(sides))])
        for i in range(steps):
            for k in range(sides):
                e = (k + 1) % sides
                A, B, C, D = rows[i][k], rows[i][e], rows[i + 1][e], rows[i + 1][k]
                w = math.tau * r0 / 0.9
                quad([A[0], B[0], C[0], D[0]], [A[1], B[1], C[1], D[1]], [(w * k / sides, i * 0.35), (w * (k + 1) / sides, i * 0.35), (w * (k + 1) / sides, i * 0.35 + 0.35), (w * k / sides, i * 0.35 + 0.35)], 1)

    if sides:
        limb((0.05, 0, -0.25), (-0.05, 0.05, 0.75), 0.24, 0.16, (0.10, 0.05, 0), 3)
        for k, (c, s) in enumerate(LUMPS):
            limb((-0.03 + 0.05 * math.cos(k * 2.4), 0.05 * math.sin(k * 2.4), 0.45 + 0.05 * (k % 3)), (c[0] * 0.85, c[1] * 0.85, c[2] - 0.1), 0.10 if k < 5 else 0.055, 0.02, (-c[1] * 0.18, c[0] * 0.18, -0.25), 3)
        limb((0.05, -0.1, 0.5), (0.9, -1.25, 1.35), 0.05, 0.012, (0.1, -0.25, -0.15), 3)      # a dead gray branch
    for c, s in LUMPS:
        c, s = Vector(c), Vector(s)
        n = max(2, int(per * s.x * s.z))
        for k in range(n):
            z = 1 - 2 * (k + 0.5) / n
            z = z * 0.85 + 0.15
            a = k * 2.39996 + r.uniform(-0.35, 0.35)
            w = math.sqrt(max(0, 1 - z * z))
            out = Vector((math.cos(a) * w, math.sin(a) * w, z))
            up = (out + Vector((0, 0, 0.55)) + Vector((r.uniform(-0.3, 0.3), r.uniform(-0.3, 0.3), r.uniform(-0.2, 0.2)))).normalized()
            side = up.cross(Vector((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(-1, 1)))).normalized()
            ln = size * r.choice((0.7, 0.9, 1.0, 1.35)) * r.uniform(0.9, 1.1)
            foot = c + Vector((out.x * s.x, out.y * s.y, out.z * s.z)) * 0.92 - up * ln * 0.62
            q = r.randrange(4)
            u0, v0, e = (q % 2) * 0.5, 0.5 * (1 - q // 2), 0.004
            uvs = [(u0 + e, v0 + e), (u0 + 0.5 - e, v0 + e), (u0 + 0.5 - e, v0 + 0.5 - e), (u0 + e, v0 + 0.5 - e)]
            if r.random() < 0.5:
                uvs = [uvs[1], uvs[0], uvs[3], uvs[2]]
            whole = (c + Vector((out.x * s.x, out.y * s.y, out.z * s.z)) - Vector((0, 0, 1.5))).normalized()
            nrm = (out * 0.35 + whole * 0.75 + Vector((0, 0, 0.25))).normalized()
            quad([foot - side * ln * 0.5, foot + side * ln * 0.5, foot + side * ln * 0.5 + up * ln, foot - side * ln * 0.5 + up * ln], nrm, uvs, 0)
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(p) for p in v], [], f)
    layer, loops = me.uv_layers.new(name="UVMap"), []
    for poly, uvs, m in zip(me.polygons, uv, mi):
        poly.material_index, poly.use_smooth = m, True
        for li, c, vi in zip(poly.loop_indices, uvs, poly.vertices):
            layer.data[li].uv = c
            loops.append(tuple(nr[vi]))
    me.normals_split_custom_set(loops)
    for m in ("needle_cards_juniper", "bark"):
        me.materials.append(bpy.data.materials.get(m) or bpy.data.materials.new(m))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(ART, "Models", name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_mesh_modifiers=False, path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    bpy.data.objects.remove(ob, do_unlink=True)
    print("RESULT", name, "tris", 2 * len(f), "top %.2f, half width %.2f" % (max(p[2] for p in v), max(abs(p[0]) for p in v)))


bpy.ops.wm.read_factory_settings(use_empty=True)
build("Juniper", 92, 0.74, 6, 181)
build("Juniper_Far", 20, 1.15, 0, 182)
