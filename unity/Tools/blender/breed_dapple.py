"""Paints dapples into a gray horse coat: lighter rounds in a darker net over the body, and darker legs.
usage: python breed_dapple.py <model.fbx> <coat_in.jpg> <coat_out.jpg> [spacing_m] [strength]
The pattern is made in 3D on the horse (Worley noise on the body's surface), so it doesn't stretch or break at
UV seams. Not part of the build: run it by hand and commit the texture (B481).
A strength below 1 paints softer dapples for a golden coat and leaves the legs their own color (Paso Fino palomino)."""
import bpy, sys, os
import numpy as np
from PIL import Image, ImageFilter
FBX, SRC, DST = sys.argv[1:4]
SPACING = float(sys.argv[4]) if len(sys.argv) > 4 else 0.12
STRENGTH = float(sys.argv[5]) if len(sys.argv) > 5 else None
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=FBX)
coat = max((o for o in bpy.data.objects if o.type == 'MESH' and o.data.materials and "coat" in o.data.materials[0].name), key=lambda o: len(o.data.vertices))
me = coat.data; me.calc_loop_triangles()
co = np.array([list(coat.matrix_world @ v.co) for v in me.vertices])
gname = {g.index: g.name for g in coat.vertex_groups}
body = np.zeros(len(co))
for v in me.vertices:
    for g in v.groups:
        if any(k in gname[g.group] for k in ("Spine", "Pelvis", "Stomach", "Clavicle", "Neck", "UpperArm", "Thing", "Calf")): body[v.index] += g.weight
body = np.clip(body, 0, 1)
uvl = me.uv_layers.active.data
S = 1024
pos = np.zeros((S, S, 3)); bw = np.zeros((S, S)); have = np.zeros((S, S), bool)
for tri in me.loop_triangles:
    uv = np.array([uvl[l].uv for l in tri.loops]) * [S, S]; uv[:, 1] = S - uv[:, 1]
    P = co[list(tri.vertices)]; B = body[list(tri.vertices)]
    x0, y0 = np.floor(uv.min(0)).astype(int); x1, y1 = np.ceil(uv.max(0)).astype(int)
    x0, y0 = max(x0, 0), max(y0, 0); x1, y1 = min(x1, S - 1), min(y1, S - 1)
    if x1 < x0 or y1 < y0: continue
    xs, ys = np.meshgrid(np.arange(x0, x1 + 1) + 0.5, np.arange(y0, y1 + 1) + 0.5)
    a, b, c = uv
    den = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(den) < 1e-9: continue
    l0 = ((b[1] - c[1]) * (xs - c[0]) + (c[0] - b[0]) * (ys - c[1])) / den
    l1 = ((c[1] - a[1]) * (xs - c[0]) + (a[0] - c[0]) * (ys - c[1])) / den
    l2 = 1 - l0 - l1
    m = (l0 >= -0.02) & (l1 >= -0.02) & (l2 >= -0.02)
    if not m.any(): continue
    yy, xx = ys[m].astype(int), xs[m].astype(int)
    L = np.stack([l0[m], l1[m], l2[m]], 1)
    pos[yy, xx] = L @ P; bw[yy, xx] = L @ B; have[yy, xx] = True
# Worley noise: jittered centers on a 3D grid, F1 and F2 distances.
rng = np.random.default_rng(3)
p = pos[have]
cell = np.floor(p / SPACING).astype(int)
best1 = np.full(len(p), 9.0); best2 = np.full(len(p), 9.0); rad = np.full(len(p), 0.45)
for dx in (-1, 0, 1):
    for dy in (-1, 0, 1):
        for dz in (-1, 0, 1):
            cc = cell + [dx, dy, dz]
            h = (cc[:, 0] * 73856093 ^ cc[:, 1] * 19349663 ^ cc[:, 2] * 83492791) & 0xffffff
            jit = np.stack([(h % 1000) / 1000, ((h // 1000) % 1000) / 1000, ((h // 7) % 1000) / 1000], 1)
            d = np.linalg.norm(p - (cc + 0.15 + 0.7 * jit) * SPACING, axis=1)
            best2 = np.where(d < best1, best1, np.minimum(best2, d))
            rad = np.where(d < best1, 0.44 + 0.16 * (((h // 13) % 1000) / 1000), rad)
            best1 = np.minimum(best1, d)
# Light rounds of varied size (F1 distance against a per-cell radius) inside a soft darker ring, on a
# darker gray net between them; finer and fainter toward the shoulders' front and the hindquarters' top.
r = best1 / SPACING
spot = np.clip((rad - r) / 0.22, 0, 1)
spot = spot * spot * (3 - 2 * spot)
ring = np.exp(-((r - rad - 0.06) / 0.07) ** 2)
shade = np.ones((S, S))
k = bw[have]
low = np.clip((p[:, 2] - 0.15) / 0.45, 0, 1)            # legs below the knee darken
shade_v = ((0.66 + 0.36 * spot - 0.06 * ring) * k + 0.82 * (1 - k)) * (0.62 + 0.38 * np.maximum(low, k))
shade[have] = np.minimum(shade_v * 1.2, 1.15)   # Unity lights the coat darker than Blender
if STRENGTH is not None:
    # Rounds a little lighter, the net darker, in soft uneven patches that fade out down the legs and up the neck.
    patch = 0.88 + 0.12 * np.sin(p[:, 0] * 7 + 1) * np.sin(p[:, 1] * 5) * np.sin(p[:, 2] * 6 + 2)
    fade = np.clip((p[:, 2] - 0.62) / 0.3, 0, 1) * np.clip((1.62 - p[:, 2]) / 0.25, 0, 1)
    shade[have] = 1 + STRENGTH * k * patch * fade * (0.36 * spot - 0.06 * ring - 0.20)
sh = Image.fromarray((np.clip(shade, 0, 1.2) / 1.2 * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(4 if STRENGTH is None else 6))
im = Image.open(SRC).convert("RGB")
if im.size != (S, S): im = im.resize((S, S), Image.LANCZOS)
sh = np.asarray(sh, float)[..., None] / 255 * 1.2
if STRENGTH is not None: sh = sh ** np.array([0.8, 1.0, 1.3])   # the darker net stays warm gold, not gray
out = np.asarray(im, float) * sh
Image.fromarray(np.clip(out, 0, 255).astype(np.uint8)).save(DST, quality=90)
print("RESULT dapple", DST, int(have.sum()), "texels")
