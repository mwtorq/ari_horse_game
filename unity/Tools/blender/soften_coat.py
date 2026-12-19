"""Takes the starved look out of the Akhal-Teke coat texture.

The download's color texture has every rib and muscle painted in as dark streaks, so the horse reads as
gaunt whatever the lighting. The texture is a mosaic atlas (thousands of tiny islands), so it cannot be
blurred in image space. This works on the mesh instead: it measures the coat's brightness per face, smooths
that over the surface, and scales each texel toward the smoothed value. Fine hair detail inside a face and
the large markings (dark legs, muzzle, mane line) stay; the rib-sized streaks fade.

    python3 Tools/blender/soften_coat.py Assets/Ranch/Art/Models/AkhalTekeHorse.fbx \
        <download>/textures/Akhal_Teke_Baked_Mat_baseColor.jpeg Assets/Ranch/Art/Textures/akhal_coat_diff.jpg

Always starts from the download's texture, so running it twice gives the same file.
"""
import sys

import bpy
import numpy as np
from PIL import Image

FBX, SRC, DST = sys.argv[-3:]
STRENGTH = 0.8        # 0 leaves the texture alone, 1 flattens face-sized shading completely
ROUNDS = 40           # surface smoothing passes; more reaches farther across the body
TEXEL = 0.5           # how far each texel is then pulled to the smoothed brightness (fades the thin rib lines)
SIZE = 2048

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=FBX)
coat = max((o for o in bpy.data.objects if o.type == 'MESH' and any(m and m.name.startswith("akhal_coat") for m in o.data.materials)),
           key=lambda o: len(o.data.vertices))
me = coat.data
me.calc_loop_triangles()
uv = np.array([d.uv[:] for d in me.uv_layers.active.data])
tris = np.array([t.loops[:] for t in me.loop_triangles])
tri_verts = np.array([t.vertices[:] for t in me.loop_triangles])
nv = len(me.vertices)

im = Image.open(SRC).convert("RGB")
if im.size[0] != SIZE:
    im = im.resize((SIZE, SIZE), Image.LANCZOS)
tex = np.asarray(im, dtype=np.float32) / 255.0
lum = tex @ np.array([0.299, 0.587, 0.114], dtype=np.float32)
H = W = SIZE


def raster(t, margin):
    """Texel rows, columns and barycentric weights of one triangle (grown by margin, in barycentric units)."""
    p = uv[tris[t]] * [W, H]
    p[:, 1] = H - p[:, 1]                       # image rows run down, v runs up
    x0, x1 = int(np.floor(p[:, 0].min() - 2)), int(np.ceil(p[:, 0].max() + 2))
    y0, y1 = int(np.floor(p[:, 1].min() - 2)), int(np.ceil(p[:, 1].max() + 2))
    xs, ys = np.meshgrid(np.arange(x0, x1 + 1), np.arange(y0, y1 + 1))
    d = (p[1, 1] - p[2, 1]) * (p[0, 0] - p[2, 0]) + (p[2, 0] - p[1, 0]) * (p[0, 1] - p[2, 1])
    if abs(d) < 1e-9:
        return None
    px, py = xs + 0.5, ys + 0.5
    a = ((p[1, 1] - p[2, 1]) * (px - p[2, 0]) + (p[2, 0] - p[1, 0]) * (py - p[2, 1])) / d
    b = ((p[2, 1] - p[0, 1]) * (px - p[2, 0]) + (p[0, 0] - p[2, 0]) * (py - p[2, 1])) / d
    c = 1 - a - b
    inside = (a >= -margin) & (b >= -margin) & (c >= -margin)
    return ys[inside] % H, xs[inside] % W, a[inside], b[inside], c[inside]


# Brightness of each face, then of each vertex (mean of its faces).
face_l = np.zeros(len(tris), dtype=np.float32)
for t in range(len(tris)):
    r = raster(t, 0.0)
    if r is None or len(r[0]) == 0:
        p = uv[tris[t]].mean(axis=0)
        face_l[t] = lum[int((1 - p[1]) * H) % H, int(p[0] * W) % W]
    else:
        face_l[t] = lum[r[0], r[1]].mean()
vsum = np.zeros(nv); vcnt = np.zeros(nv)
for k in range(3):
    np.add.at(vsum, tri_verts[:, k], face_l)
    np.add.at(vcnt, tri_verts[:, k], 1)
fine = vsum / np.maximum(vcnt, 1)

# Smooth over the surface. Vertices at the same place (split along seams) are tied together first.
co = np.array([v.co[:] for v in me.vertices])
_, weld = np.unique(np.round(co, 5), axis=0, return_inverse=True)
weld = weld.ravel()
nw = weld.max() + 1
edges = np.array([e.vertices[:] for e in me.edges])
ea, eb = weld[edges[:, 0]], weld[edges[:, 1]]
wl = np.zeros(nw); wc = np.zeros(nw)
np.add.at(wl, weld, fine); np.add.at(wc, weld, 1)
base = wl / np.maximum(wc, 1)
smooth = base.copy()
deg = np.zeros(nw)
np.add.at(deg, ea, 1); np.add.at(deg, eb, 1)
for _ in range(ROUNDS):
    acc = np.zeros(nw)
    np.add.at(acc, ea, smooth[eb]); np.add.at(acc, eb, smooth[ea])
    smooth = 0.5 * smooth + 0.5 * acc / np.maximum(deg, 1)
ratio_v = (np.maximum(smooth, 0.02) / np.maximum(base, 0.02)) ** STRENGTH
ratio_v = np.clip(ratio_v, 0.6, 2.2)[weld]
target_v = (base * np.clip((np.maximum(smooth, 0.02) / np.maximum(base, 0.02)) ** STRENGTH, 0.6, 2.2))[weld]

# Paint the per-vertex ratio into the texture: triangle interiors first, then a margin around each island.
ratio = np.ones((H, W), dtype=np.float32)
target = np.zeros((H, W), dtype=np.float32)
done = np.zeros((H, W), dtype=bool)
for margin in (0.0, 0.6):
    for t in range(len(tris)):
        r = raster(t, margin)
        if r is None:
            continue
        ys, xs, a, b, c = r
        val = a * ratio_v[tri_verts[t, 0]] + b * ratio_v[tri_verts[t, 1]] + c * ratio_v[tri_verts[t, 2]]
        free = ~done[ys, xs]
        ratio[ys[free], xs[free]] = np.clip(val[free], 0.6, 2.2)
        tv = a * target_v[tri_verts[t, 0]] + b * target_v[tri_verts[t, 1]] + c * target_v[tri_verts[t, 2]]
        target[ys[free], xs[free]] = np.clip(tv[free], 0.0, 1.0)
        done[ys[free], xs[free]] = True

out = tex * ratio[..., None]
# Second step, per texel: the rib lines are thinner than a face, so pull each texel part of the way to the
# brightness its place on the body should have. Black points (legs, muzzle) are dark in the target too, so
# they stay dark.
now = np.maximum(out @ np.array([0.299, 0.587, 0.114], dtype=np.float32), 0.02)
pull = np.where(done, np.clip((np.maximum(target, 0.02) / now) ** TEXEL, 0.7, 1.6), 1.0)
out = np.clip(out * pull[..., None], 0, 1)
Image.fromarray((out * 255 + 0.5).astype(np.uint8)).save(DST, quality=90)
print(f"RESULT coat softened: {len(tris)} faces, ratio {ratio_v.min():.2f}..{ratio_v.max():.2f}, "
      f"brightness spread {np.std(base):.3f} -> smoothed {np.std(smooth):.3f}")
