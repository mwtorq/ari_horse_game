"""Pinto (paint) patterns on a solid coat texture (Dec 24, 2026, B771): white patches laid out on the Paint
horse's own body, so each pinto coat can have its own pattern instead of every pinto breed sharing the
same patches. The patches are smooth blobs in body space (along the body, height, side), drawn into UV.

    python -I Tools/blender/pinto_marks.py <Assets/Ranch/Art> <solid_coat.jpg> <out.jpg> <seed> [tobiano|overo|sabino|splash|blanket]

tobiano: white crosses the back between withers and tail, white legs, a colored head and chest.
overo: white comes up from the belly and sides and does not cross the back; legs mostly colored.
sabino: high white legs with ragged tops, a white belly, a blaze, and speckled (roaned) edges.
splash: white from below, as if dipped: legs, belly and lower sides, with a wide blaze.
blanket: the Appaloosa's white blanket over the hips, with round spots of the coat's color and frosted edges.
The pattern is worked out for every pixel of the texture, not every face of the model, so its edges are smooth, wavy
and a little hairy instead of stepped and jagged (B1318).
The coats in the game: Mustang chestnut 11 tobiano, Shetland chestnut 31 tobiano, Falabella bay 41 tobiano, Paint bay
5 overo, Icelandic black 2024 splash, Saddlebred chestnut 365 sabino, Tennessee Walking Horse bay 95 sabino, Appaloosa
chestnut 3 blanket and bay 5 blanket. Rerunning breed_coats.py would put the old blankets back.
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
if style in ("sabino", "splash", "blanket"):
    pass                                     # no blobs: white comes from below, or from the hips (see further down)
elif style == "overo":
    for _ in range(rng.integers(3, 6)):
        blobs.append((rng.uniform(0.26, 0.46), rng.uniform(0.6, 0.72), rng.choice([-1, 1]), rng.uniform(0.12, 0.19)))
else:
    for _ in range(rng.integers(2, 4)):      # saddles of white over the back
        blobs.append((rng.uniform(0.15, 0.7), rng.uniform(0.6, 0.85), 0, rng.uniform(0.13, 0.21)))
    for _ in range(rng.integers(3, 6)):      # patches down each side
        blobs.append((rng.uniform(0.1, 0.75), rng.uniform(0.4, 0.7), rng.choice([-1, 1]), rng.uniform(0.09, 0.16)))
leg_top = rng.uniform(0.26, 0.4) if style == "tobiano" else rng.uniform(0.48, 0.56) if style == "sabino" else rng.uniform(0.4, 0.5)
belly = rng.uniform(0.7, 0.76)                # sabino: how high the belly white climbs
splash = rng.uniform(0.63, 0.69)               # splashed white: the level the white reaches up the body

# ---------------------------------------------------------------- where each pixel of the texture sits on the body
S = 1024
me.calc_loop_triangles()
pos = np.zeros((S, S, 3)); have = np.zeros((S, S), bool)
for tri in me.loop_triangles:
    q = np.array([uv[l].uv[:] for l in tri.loops]) * S; q[:, 1] = S - q[:, 1]
    P = co[list(tri.vertices)]
    x0, y0 = np.maximum(np.floor(q.min(0)).astype(int) - 1, 0); x1, y1 = np.minimum(np.ceil(q.max(0)).astype(int) + 1, S - 1)
    a, b, c = q
    den = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(den) < 1e-9 or x1 < x0 or y1 < y0: continue
    xs, ys = np.meshgrid(np.arange(x0, x1 + 1), np.arange(y0, y1 + 1))
    l0 = ((b[1] - c[1]) * (xs + .5 - c[0]) + (c[0] - b[0]) * (ys + .5 - c[1])) / den
    l1 = ((c[1] - a[1]) * (xs + .5 - c[0]) + (a[0] - c[0]) * (ys + .5 - c[1])) / den
    l2 = 1 - l0 - l1
    tol = 1.5 / max(np.sqrt(abs(den)), 1)
    m = (l0 >= -tol) & (l1 >= -tol) & (l2 >= -tol)
    strict = m & (l0 >= 0) & (l1 >= 0) & (l2 >= 0)
    m &= strict | ~have[ys, xs]
    pos[ys[m], xs[m]] = np.stack([l0[m], l1[m], l2[m]], 1) @ P
    have[ys[m], xs[m]] = True
p3 = pos[have]


def noise(p, f, k=0):
    """Smooth value noise on the body, -1 to 1, f waves to the meter."""
    g = p * f + 40 + 17.3 * k + seed % 97; i = np.floor(g).astype(np.int64); u = g - i; u = u * u * (3 - 2 * u)
    out = np.zeros(len(p))
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                n = (i[:, 0] + dx) * 73856093 ^ (i[:, 1] + dy) * 19349663 ^ (i[:, 2] + dz) * 83492791
                v = ((n * 2654435761) % 4294967296) / 2147483648.0 - 1
                out += v * np.abs(1 - dx - u[:, 0]) * np.abs(1 - dy - u[:, 1]) * np.abs(1 - dz - u[:, 2])
    return out


h = (p3[:, 2] - lo) / (hi - lo)
t = (p3[:, along] - a0) / (a1 - a0)
if not head_hi: t = 1 - t
sd = np.clip((p3[:, side] - mid) / (span[side] * 0.5), -1, 1)
wavy = 0.020 * noise(p3, 7) + 0.010 * noise(p3, 17, 1)
hairy = 0.006 * noise(p3 * np.array([1, 1, .45]), 95, 2) + 0.004 * noise(p3, 48, 3)

# f is how far inside the white a point lies (about in body lengths): over 0 is white.
f = np.full(len(p3), -1.0)
if style != "blanket":
    for (bt, bh, bs, br) in blobs:
        ds = 0.0 if bs == 0 else np.maximum(0.0, -sd * bs) * 0.9      # a side blob fades out on the far side
        f = np.maximum(f, br - 0.012 - np.sqrt((t - bt) ** 2 + ((h - bh) / 1.3) ** 2 + ds ** 2))
    f += wavy
    if style == "overo":                                               # stays on the barrel, and the legs stay colored
        f = np.minimum(f, np.minimum(np.minimum(h - 0.5, t - 0.18), 0.52 - t) + 0.6 * wavy)
    else:
        f = np.maximum(f, leg_top - 0.02 - h + 0.8 * wavy)
    if style == "sabino":
        f = np.maximum(f, leg_top + 0.04 * np.sin(t * 40) - h - 0.02 + wavy)
        edge = belly + 0.05 * np.sin(t * 31 + seed) + 0.03 * np.sin(t * 73)      # climbs into the flanks and girth in tongues
        f = np.maximum(f, np.minimum(np.minimum(edge - h - 0.02, t - 0.15), 0.68 - t) + wavy)
    if style == "splash":
        f = np.maximum(f, splash + 0.02 * np.sin(t * 25) - h - 0.015 + wavy)
    f = np.minimum(f, 0.8 - t + 0.5 * wavy)                             # head and upper neck stay colored
    if style in ("sabino", "splash"):                                  # but for a blaze
        f = np.maximum(f, np.minimum((0.22 - np.abs(sd)) * 0.2, (t - 0.9) * 0.6) + 0.3 * wavy)
else:
    f = np.minimum(0.40 - t + 3.2 * wavy + 0.05 * (h - .7), h - 0.60 + 2.2 * wavy + 0.25 * np.maximum(0, t - .2))
soft = 0.030 if style == "sabino" else 0.007
w = np.clip((f + hairy) / soft + 0.5, 0, 1); w = w * w * (3 - 2 * w)
if style == "sabino": w = (w > 0.5 + 0.5 * noise(p3, 210, 5)).astype(float)      # roaned, speckled edges
spot = np.zeros(len(p3))
if style == "blanket":
    # frost: white hairs thin out into the coat in front of the blanket
    fleck = np.clip(noise(p3, 62, 6) * 3.2 - 1.0 - np.maximum(0, -f) * 26, 0, 1)
    w = np.maximum(w, fleck * 0.75)
    # round and oval spots, none touching: one to a cell of a jittered grid on the body, some cells empty
    CELL = 0.105
    b = np.floor(p3 / CELL).astype(np.int64)
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            for dz in (-1, 0, 1):
                n = b + [dx, dy, dz]
                r = [(((n[:, 0] * 73856093 ^ n[:, 1] * 19349663 ^ n[:, 2] * 83492791 ^ (seed * 7919 + k * 104729)) * 2654435761) % 4294967296) / 4294967296 for k in range(5)]
                ctr = (n + 0.06 + 0.88 * np.stack(r[:3], 1)) * CELL
                rad = 0.012 + 0.024 * r[3] ** 1.6
                d = (p3 - ctr) * np.array([1, 1.0, 0.72])
                dist = np.linalg.norm(d, axis=1) * (1 + 0.16 * noise(p3, 38, 4))
                spot = np.maximum(spot, np.where(r[4] < 0.82, np.clip((rad - dist) / 0.005 + 0.5, 0, 1), 0))
spot *= np.clip(f / 0.02 + 1, 0, 1)          # only on the blanket


def picture(v):
    """The values as a picture, carried a few pixels over the edges of the texture's pieces."""
    a = np.zeros((S, S)); a[have] = v; hv = have.astype(float)
    for _ in range(6):
        pa, ph = np.pad(a * hv, 1), np.pad(hv, 1)
        num = sum(np.roll(np.roll(pa, i, 0), j, 1) for i in (-1, 0, 1) for j in (-1, 0, 1))[1:-1, 1:-1]
        cnt = sum(np.roll(np.roll(ph, i, 0), j, 1) for i in (-1, 0, 1) for j in (-1, 0, 1))[1:-1, 1:-1]
        a = np.where(hv > 0, a, num / np.maximum(cnt, 1)); hv = np.maximum(hv, cnt > 0)
    return np.asarray(Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8)), np.float32) / 255


m, sp = picture(w), picture(spot)
m = m * (1 - sp)
img = Image.open(src).convert("RGB")
if img.size != (S, S): img = img.resize((S, S), Image.LANCZOS)
a = np.asarray(img).astype(np.float32)
# White keeps the fine hair and muscle detail of the coat, but not its dark legs and points.
g = Image.fromarray(a.mean(-1).astype(np.uint8))
lum = np.asarray(g, np.float32) + 4; low = np.asarray(g.filter(ImageFilter.GaussianBlur(14)), np.float32) + 4
shade = np.clip((lum / low) ** 0.45, 0.8, 1.08) * np.clip((low / np.percentile(low[have], 60)) ** 0.12, 0.88, 1.03)
white = np.stack([236 * shade, 232 * shade, 224 * shade], -1)
a = a * (1 - 0.28 * sp[..., None] * (style == "blanket"))              # the spots are a shade deeper than the coat
res = np.clip(a * (1 - m[..., None]) + white * m[..., None], 0, 255).astype(np.uint8)
Image.fromarray(res, "RGB").save(out, quality=91)
print("RESULT pinto", style, seed, out, "white share", round(float((m[have] > 0.5).mean()), 3), "head end high", head_hi)
