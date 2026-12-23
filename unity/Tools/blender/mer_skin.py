"""Bakes the mer-horse sea skin (Dec 23, 2026): blue-green, darker along the back and lighter under the belly
(countershading, from each coat triangle's height on the Paint horse), with a fine scale pattern over the grain
of the gray coat. White, so RanchHorse coat tints still color it.

    python -I Tools/blender/mer_skin.py <Assets/Ranch/Art> <gray coat jpg> <out jpg>

Needs bpy, numpy and Pillow.
"""
import sys, os
import bpy, numpy as np
from PIL import Image, ImageDraw

art, src, out = sys.argv[1], sys.argv[2], sys.argv[3]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(art, "Models", "PaintHorse.fbx"))
coat = None
for o in bpy.data.objects:
    if o.type == 'MESH' and any(s.material and "coat" in s.material.name.lower() for s in o.material_slots):
        if coat is None or len(o.data.polygons) > len(coat.data.polygons): coat = o
me = coat.data
uv = me.uv_layers.active.data
mw = coat.matrix_world
zs = [(mw @ v.co).z for v in me.vertices]
lo, hi = np.percentile(zs, 2), np.percentile(zs, 98)
gray = Image.open(src).convert("L")
W, H = gray.size
# Height in UV space: each face painted with its own height (0 = hooves, 1 = top of the back).
S = 512
hm = Image.new("L", (S, S), 128)
d = ImageDraw.Draw(hm)
for p in me.polygons:
    z = sum((mw @ me.vertices[i].co).z for i in p.vertices) / len(p.vertices)
    t = int(255 * min(1, max(0, (z - lo) / (hi - lo))))
    pts = [(uv[li].uv[0] * S, (1 - uv[li].uv[1]) * S) for li in p.loop_indices]
    d.polygon(pts, fill=t)
hgt = np.asarray(hm.resize((W, H), Image.BILINEAR)).astype(np.float32) / 255
g = np.asarray(gray).astype(np.float32) / 255
# Countershading: the belly and inner legs light, the topline darker (the low body sits about 0.5-0.7 up).
body = np.clip((hgt - 0.45) / 0.45, 0, 1)
counter = 1.08 - 0.42 * body
# Fine overlapping scales, about 3 texels in the grain's own scale.
y, x = np.mgrid[0:H, 0:W].astype(np.float32)
c = W / 150.0
row = np.floor(y / c); cx = x / c + (row % 2) * 0.5
fx = cx - np.floor(cx) - 0.5; fy = y / c - row
rim = np.clip((np.sqrt(fx * fx * 4 + fy * fy) - 0.7) * 3.5, 0, 1)
scales = 1.0 - 0.10 * fy - 0.12 * rim
lum = np.clip((0.55 + 0.45 * g) * counter * scales, 0, 1)
# Sea skin color: deep teal on the back to pale aqua below (tints in MerHorses shift it per mer-horse).
deep, pale = np.array([0.50, 0.78, 0.80]), np.array([0.92, 1.0, 0.98])
col = deep[None, None] + (pale - deep)[None, None] * (1 - body)[..., None]
img = np.clip(col * lum[..., None] * 255, 0, 255).astype(np.uint8)
Image.fromarray(img, "RGB").save(out, quality=92)
print("RESULT mer skin", out, (W, H), "height", round(lo, 3), round(hi, 3))
