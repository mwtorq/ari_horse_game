"""Dun-factor markings on a coat texture (Dec 23, 2026): a dark dorsal stripe along the spine from mane to tail
and darker lower legs, as real duns and grullas have (Fjord, Mustang, Connemara). The stripe and legs are found
from the Paint horse's own mesh: each coat triangle's height and distance from the spine, drawn into UV space.

    python -I Tools/blender/dun_marks.py <Assets/Ranch/Art> <coat.jpg> <out.jpg> [stripe_dark] [leg_dark]

stripe_dark and leg_dark are how dark the marks go (0.45 and 0.6 by default; 1 = unchanged). Needs bpy, numpy
and Pillow.
"""
import sys, os
import bpy, numpy as np
from PIL import Image, ImageDraw, ImageFilter

art, src, out = sys.argv[1], sys.argv[2], sys.argv[3]
sd = float(sys.argv[4]) if len(sys.argv) > 4 else 0.45
ld = float(sys.argv[5]) if len(sys.argv) > 5 else 0.6
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(art, "Models", "PaintHorse.fbx"))
coat = None
for o in bpy.data.objects:
    if o.type == 'MESH' and any(s.material and "coat" in s.material.name.lower() for s in o.material_slots):
        if coat is None or len(o.data.polygons) > len(coat.data.polygons): coat = o
me = coat.data
uv = me.uv_layers.active.data
mw = coat.matrix_world
co = np.array([tuple(mw @ v.co) for v in me.vertices])
# The horse's long axis is the wider of x and y; its side axis the other. z is up.
span = co.max(0) - co.min(0)
side = 0 if span[0] < span[1] else 1
mid = np.median(co[:, side])
lo, hi = np.percentile(co[:, 2], 2), np.percentile(co[:, 2], 98)
width = span[side]
S = 1024
stripe = Image.new("L", (S, S), 0)
legs = Image.new("L", (S, S), 0)
ds, dl = ImageDraw.Draw(stripe), ImageDraw.Draw(legs)
for p in me.polygons:
    c = co[list(p.vertices)].mean(0)
    h = (c[2] - lo) / (hi - lo)
    off = abs(c[side] - mid) / width
    pts = [(uv[li].uv[0] * S, (1 - uv[li].uv[1]) * S) for li in p.loop_indices]
    # Spine: on the top line of the back and croup, within a narrow band of the middle.
    s = np.clip((0.045 - off) / 0.025, 0, 1) * np.clip((h - 0.62) / 0.08, 0, 1)
    if s > 0: ds.polygon(pts, fill=int(255 * s))
    l = np.clip((0.30 - h) / 0.12, 0, 1)
    if l > 0: dl.polygon(pts, fill=int(255 * l))
img = Image.open(src).convert("RGB")
W, H = img.size
ms = np.asarray(stripe.filter(ImageFilter.GaussianBlur(6)).resize((W, H), Image.BILINEAR)).astype(np.float32) / 255
ml = np.asarray(legs.filter(ImageFilter.GaussianBlur(4)).resize((W, H), Image.BILINEAR)).astype(np.float32) / 255
a = np.asarray(img).astype(np.float32)
hsv = np.asarray(img.convert("HSV")).astype(np.int16)
white = (hsv[..., 1] < 40) & (hsv[..., 2] > 170)          # white socks and blazes stay white
k = (1 - ms * (1 - sd)) * (1 - ml * (1 - ld))
k = np.where(white, 1.0, k)
res = np.clip(a * k[..., None], 0, 255).astype(np.uint8)
Image.fromarray(res, "RGB").save(out, quality=92)
print("RESULT dun marks", out, (W, H), "stripe px", int((ms > 0.5).sum()), "leg px", int((ml > 0.5).sum()))
