"""Pinto (paint) patterns on a solid coat texture (Dec 24, 2026, B771): white patches laid out on the Paint
horse's own body, so each pinto coat can have its own pattern instead of every pinto breed sharing the
same patches. The patches are smooth blobs in body space (along the body, height, side), drawn into UV.

    python -I Tools/blender/pinto_marks.py <Assets/Ranch/Art> <solid_coat.jpg> <out.jpg> <seed> [tobiano|overo|sabino|splash]

tobiano: white crosses the back between withers and tail, white legs, a colored head and chest.
overo: white comes up from the belly and sides and does not cross the back; legs mostly colored.
sabino: high white legs with ragged tops, a white belly, a blaze, and speckled (roaned) edges.
splash: white from below, as if dipped: legs, belly and lower sides, with a wide blaze.
White keeps the coat's own shading, so hair and muscle detail still show. Needs bpy, numpy and Pillow.
"""
import sys, os
import bpy, numpy as np
from PIL import Image, ImageDraw, ImageFilter

art, src, out, seed = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
style = sys.argv[5] if len(sys.argv) > 5 else "tobiano"
rng = np.random.default_rng(seed)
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
span = co.max(0) - co.min(0)
side = 0 if span[0] < span[1] else 1
along = 1 - side
mid = np.median(co[:, side])
lo, hi = np.percentile(co[:, 2], 2), np.percentile(co[:, 2], 98)
a0, a1 = np.percentile(co[:, along], 1), np.percentile(co[:, along], 99)
# Which end is the head: the eyes' end. (The rest pose grazes, head low, so height can't tell.)
eyes = [o for o in bpy.data.objects if o.type == 'MESH' and any(s.material and "eye" in s.material.name.lower() for s in o.material_slots)]
ey = np.mean([(o.matrix_world @ o.data.vertices[0].co)[along] for o in eyes]) if eyes else a1
head_hi = ey > (a0 + a1) / 2

# Blobs: (along 0 tail..1 head, height 0..1, side -1..1 or 0 for both, radius).
blobs = []
if style in ("sabino", "splash"):
    pass                                     # no blobs: white comes from below (see the loop)
elif style == "overo":
    for _ in range(rng.integers(3, 6)):
        blobs.append((rng.uniform(0.26, 0.46), rng.uniform(0.6, 0.72), rng.choice([-1, 1]), rng.uniform(0.12, 0.19)))
else:
    for _ in range(rng.integers(2, 4)):      # saddles of white over the back
        blobs.append((rng.uniform(0.15, 0.7), rng.uniform(0.6, 0.85), 0, rng.uniform(0.13, 0.21)))
    for _ in range(rng.integers(3, 6)):      # patches down each side
        blobs.append((rng.uniform(0.1, 0.75), rng.uniform(0.4, 0.7), rng.choice([-1, 1]), rng.uniform(0.09, 0.16)))
leg_white = style != "overo"
leg_top = rng.uniform(0.26, 0.4) if style == "tobiano" else rng.uniform(0.48, 0.56) if style == "sabino" else rng.uniform(0.4, 0.5)
belly = rng.uniform(0.7, 0.76)                # sabino: how high the belly white climbs
splash = rng.uniform(0.63, 0.69)               # splashed white: the level the white reaches up the body

S = 1024
mask = Image.new("L", (S, S), 0)
dm = ImageDraw.Draw(mask)
for p in me.polygons:
    c = co[list(p.vertices)].mean(0)
    h = (c[2] - lo) / (hi - lo)
    t = (c[along] - a0) / (a1 - a0)
    if not head_hi: t = 1 - t
    sd = np.clip((c[side] - mid) / (span[side] * 0.5), -1, 1)
    w = 0.0
    for (bt, bh, bs, br) in blobs:
        ds = 0.0 if bs == 0 else max(0.0, -sd * bs) * 0.9      # a side blob fades out on the far side
        d = np.sqrt(((t - bt) / 1.0) ** 2 + ((h - bh) / 1.3) ** 2 + ds ** 2)
        w = max(w, np.clip((br - d) / 0.025, 0, 1))
    if leg_white and h < leg_top: w = max(w, np.clip((leg_top - h) / 0.04, 0, 1))
    if not leg_white and h < 0.5: w = 0.0                          # overo legs stay colored
    if style == "overo" and not (0.18 < t < 0.52): w = 0.0          # overo white stays on the barrel
    if style == "sabino":
        # high white legs with a ragged top, and a white belly between the legs
        w = max(w, np.clip((leg_top + 0.04 * np.sin(t * 40) - h) / 0.05, 0, 1))
        # white belly that climbs into the flanks and girth in ragged tongues
        if 0.15 < t < 0.68:
            edge = belly + 0.05 * np.sin(t * 31 + seed) + 0.03 * np.sin(t * 73)
            w = max(w, np.clip((edge - h) / 0.04, 0, 1))
    if style == "splash":
        w = max(w, np.clip((splash + 0.02 * np.sin(t * 25) - h) / 0.03, 0, 1))
    face = t > 0.9 and abs(sd) < (0.22 if style in ("splash", "sabino") else 0.12)
    if style in ("sabino", "splash") and face:
        pts = [(uv[li].uv[0] * S, (1 - uv[li].uv[1]) * S) for li in p.loop_indices]
        dm.polygon(pts, fill=255)
        continue
    if t > 0.8: w = 0.0                                            # head and upper neck stay colored
    if w > 0:
        pts = [(uv[li].uv[0] * S, (1 - uv[li].uv[1]) * S) for li in p.loop_indices]
        dm.polygon(pts, fill=int(255 * w))
img = Image.open(src).convert("RGB")
W, H = img.size
blur = 8 if style == "sabino" else 3
m = np.asarray(mask.filter(ImageFilter.GaussianBlur(blur)).resize((W, H), Image.BILINEAR)).astype(np.float32) / 255
if style == "sabino":                        # roaned, speckled edges where white meets color
    speck = rng.random(m.shape).astype(np.float32)
    m = np.where((m > 0.08) & (m < 0.92), (speck < m).astype(np.float32), m)
a = np.asarray(img).astype(np.float32)
lum = a.mean(-1)
shade = np.clip((lum / max(1.0, np.percentile(lum, 70))) ** 0.45, 0.55, 1.08)
white = np.stack([238 * shade, 235 * shade, 228 * shade], -1)
res = np.clip(a * (1 - m[..., None]) + white * m[..., None], 0, 255).astype(np.uint8)
Image.fromarray(res, "RGB").save(out, quality=92)
print("RESULT pinto", style, seed, out, (W, H), "white share", round(float((m > 0.5).mean()), 3), "head end high", head_hi, "eye", round(float(ey), 2))
