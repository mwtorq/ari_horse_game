"""Sagebrush for the desert (B1984, build 3765: the brush there was the world's round green trees at a tenth of their size,
so the sand lay dotted with toy trees). A low gray-green bush: twisted woody stems from one foot and upright sprays of small
silver leaves, ragged at the top, open below. Writes Assets/World/Art/Textures/world_sage_atlas.png, Models/Sagebrush.fbx
and Models/Sagebrush_Far.fbx (WorldBuilder.cs puts them in place of every leafy tree under a fifth of its size).
Run from unity/ with Blender's Python: python -I Tools/world/build_sagebrush.py
"""
import math, os, random
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

ART = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art")
T, K = 512, 3
MEAN = np.array([136.0, 143.0, 112.0])
deep, mid, tip_ = np.array([70, 80, 58.0]), np.array([116, 126, 96.0]), np.array([168, 174, 142.0])
atlas = np.zeros((2 * T, 2 * T, 4), np.float32)
for tile in range(4):
    r = random.Random(60 + tile)
    t = T * K
    im = Image.new("RGBA", (t, t), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    lines = []

    def grow(p, a, L, w, level):
        pts = [p]
        for i in range(10):
            a += r.uniform(-0.09, 0.09) - 0.05 * a * (level == 0)
            pts.append((pts[-1][0] + math.sin(a) * L / 10, pts[-1][1] - math.cos(a) * L / 10))
        lines.append((pts, w, level))
        if level < 2:
            for i in range(3, 10, 2 if level == 0 else 3):
                grow(pts[i], a + r.choice((-1, 1)) * r.uniform(0.3, 0.62), L * r.uniform(0.30, 0.46) * (1.15 - 0.05 * i), w * 0.55, level + 1)
    for k in range(6):
        u = (k - 2.5) / 2.5
        grow((t * (0.5 + 0.05 * u), t * 0.985), 0.62 * u + r.uniform(-0.08, 0.08), t * (0.74 - 0.20 * abs(u)) * r.uniform(0.88, 1.06), 13, 0)
    for pts, w, _ in lines:
        d.line(pts, fill=(112, 96, 76, 255), width=max(4, int(w)))
    for pts, w, level in sorted(lines, key=lambda q: q[2]):
        for i in range(2 if level else 4, 11):
            for q in range(5 if level else 4):
                f = min(9.999, i - r.random())
                j = max(0, int(f)); g = f - j
                c = (pts[j][0] + (pts[j + 1][0] - pts[j][0]) * g, pts[j][1] + (pts[j + 1][1] - pts[j][1]) * g)
                base = math.atan2(pts[j + 1][0] - pts[j][0], -(pts[j + 1][1] - pts[j][1]))
                a = base + r.choice((-1, 1)) * r.uniform(0.25, 0.95)
                L, W = t * r.uniform(0.026, 0.042), t * r.uniform(0.0058, 0.0092)
                lit = min(1.0, max(0.0, 0.15 + 0.06 * i + 0.35 * (1 - c[1] / t) + r.uniform(-0.25, 0.25)))
                col = deep + (mid - deep) * min(1, lit * 2) + (tip_ - mid) * max(0, lit * 2 - 1)
                e = (c[0] + math.sin(a) * L, c[1] - math.cos(a) * L)
                m = (c[0] + math.sin(a) * L * 0.65, c[1] - math.cos(a) * L * 0.65)
                n = (math.cos(a) * W, math.sin(a) * W)
                d.polygon([c, (m[0] - n[0], m[1] - n[1]), e, (m[0] + n[0], m[1] + n[1])], fill=(*[int(v) for v in col], 255))
    a = np.asarray(im).astype(np.float32)
    al = a[..., 3:] / 255
    atlas[(tile // 2) * T:(tile // 2 + 1) * T, (tile % 2) * T:(tile % 2 + 1) * T] = np.concatenate([a[..., :3] * al, al], -1).reshape(T, K, T, K, 4).mean((1, 3))
al = atlas[..., 3:]
rgb = np.where(al > 0.02, atlas[..., :3] / np.maximum(al, 1e-4), 0)
on = al[..., 0] > 0.5
rgb *= MEAN / rgb[on].mean(0)
far = np.stack([ndimage.gaussian_filter(rgb[..., k] * al[..., 0], 6) for k in range(3)], -1) / np.maximum(ndimage.gaussian_filter(al[..., 0], 6), 1e-3)[..., None]
rgb = np.where(al > 0.3, rgb, np.where(far > 0, far, MEAN))
Image.fromarray(np.concatenate([rgb, al * 255], -1).clip(0, 255).round().astype(np.uint8), "RGBA").save(os.path.join(ART, "Textures", "world_sage_atlas.png"), optimize=True)
print("sage leaves: cover %.2f" % on.mean())

import bpy
from mathutils import Vector


def build(name, cards, size, stems, seed):
    r = random.Random(seed)
    v, f, uv, mi, nr = [], [], [], [], []

    def quad(pts, n, uvs, m):
        b = len(v)
        v.extend(pts); nr.extend(n if isinstance(n, list) else [n] * 4); f.append((b, b + 1, b + 2, b + 3)); uv.append(uvs); mi.append(m)

    for k in range(stems):                                              # the wood: three-sided, twisting up and out from the foot
        a = k * 2.4 + r.uniform(-0.4, 0.4)
        p, rad = Vector((0.05 * math.cos(a), 0.05 * math.sin(a), -0.12)), r.uniform(0.022, 0.036)
        d = Vector((math.cos(a) * 0.75, math.sin(a) * 0.75, 1)).normalized()
        for i in range(4):
            q = p + d * r.uniform(0.15, 0.2)
            x = d.cross(Vector((0, 0, 1))).normalized()
            y = d.cross(x)
            ring = lambda c, s: [c + (x * math.cos(u) + y * math.sin(u)) * s for u in (0, math.tau / 3, 2 * math.tau / 3)]
            A, B = ring(p, rad), ring(q, rad * 0.72)
            for s in range(3):
                e = (s + 1) % 3
                n = ((A[s] + A[e]) / 2 - p).normalized()
                quad([A[s], A[e], B[e], B[s]], n, [(s / 3, i * 0.3), (s / 3 + 0.33, i * 0.3), (s / 3 + 0.33, i * 0.3 + 0.3), (s / 3, i * 0.3 + 0.3)], 1)
            p, rad = q, rad * 0.72
            d = (d + Vector((r.uniform(-0.35, 0.35), r.uniform(-0.35, 0.35), 0.15))).normalized()
    for k in range(cards):                                              # the leaves: sprays standing out of a low dome
        h = (k + 0.5) / cards
        a = k * 2.39996 + r.uniform(-0.3, 0.3)
        out = Vector((math.cos(a), math.sin(a), 0))
        lean = 1.15 * math.sqrt(1 - h) + r.uniform(-0.12, 0.12)          # from straight up in the middle to well over at the rim
        up = (out * math.sin(lean) + Vector((0, 0, 1)) * math.cos(lean)).normalized()
        side = Vector((-math.sin(a + r.uniform(-0.9, 0.9)), math.cos(a + r.uniform(-0.9, 0.9)), 0))
        side = (side - up * side.dot(up)).normalized()
        s = size * r.uniform(0.8, 1.2)
        foot = out * r.uniform(0.02, 0.24) * math.sin(lean) + Vector((0, 0, 0.02 + 0.30 * h + r.uniform(-0.03, 0.06)))
        q = r.randrange(4)
        u0, v0, e = (q % 2) * 0.5, 0.5 * (1 - q // 2), 0.004
        uvs = [(u0 + e, v0 + e), (u0 + 0.5 - e, v0 + e), (u0 + 0.5 - e, v0 + 0.5 - e), (u0 + e, v0 + 0.5 - e)]
        if r.random() < 0.5:
            uvs = [uvs[1], uvs[0], uvs[3], uvs[2]]
        low, high = (out * 0.9 + Vector((0, 0, 0.35))).normalized(), (out * 0.5 + Vector((r.uniform(-0.3, 0.3), r.uniform(-0.3, 0.3), 1))).normalized()
        quad([foot - side * s * 0.5, foot + side * s * 0.5, foot + side * s * 0.5 + up * s, foot - side * s * 0.5 + up * s], [low, low, high, high], uvs, 0)
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(p) for p in v], [], f)
    layer, loops = me.uv_layers.new(name="UVMap"), []
    for poly, uvs, m in zip(me.polygons, uv, mi):
        poly.material_index, poly.use_smooth = m, True
        for li, c, vi in zip(poly.loop_indices, uvs, poly.vertices):
            layer.data[li].uv = c
            loops.append(tuple(nr[vi]))
    me.normals_split_custom_set(loops)
    for m in ("needle_cards_sage", "bark"):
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
build("Sagebrush", 46, 0.62, 7, 81)
build("Sagebrush_Far", 10, 0.86, 0, 82)
