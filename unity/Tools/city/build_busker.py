"""The city's street musician (B2536): an acoustic guitar, its strap, and its open case with coins and a few notes in it, and the tune they play.

    python unity/Tools/city/build_busker.py [folder]                       (Python with Blender's bpy module; about 20 seconds)

Writes unity/Assets/CityLife/Art/Busker.fbx, Busker_col.jpg and Busker_Guitar.ogg (with ffmpeg; else a .wav). Busker_Guitar: the middle of its sound hole at the origin, +x
along the neck, +y down across the strings (a right-handed player has the neck at the left), +z out of its face. Busker_Case: on y = 0, its open side toward +z. Busker_Strap: where the
body of Delivery_Male_01 is as it stands in its model. The tune is our own, every string worked out here (Karplus and Strong's method).
"""
import math
import os
import random
import sys
import wave
import bpy
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
UNITY = HERE + '/../..'
OUT = sys.argv[1] if len(sys.argv) > 1 else UNITY + '/Assets/CityLife/Art'
sys.path.insert(0, HERE)
WHO = 'Delivery_Male_01'
S = 1024
U = lambda x, y, z: Vector((-x, -z, y))                          # Unity's point in Blender
rng = np.random.default_rng(2536); rnd = random.Random(2536)
DEEP, JOIN, NUT, TAIL = 0.108, 0.145, 0.500, -0.360              # the guitar's depth, where the neck meets the body, the nut, the end pin
SIDE = [(TAIL, 0.0), (-0.352, 0.070), (-0.325, 0.140), (-0.27, 0.190), (-0.21, 0.200), (-0.15, 0.180), (-0.09, 0.146), (-0.03, 0.128), (0.03, 0.137), (0.08, 0.143), (0.12, 0.120), (0.14, 0.075), (JOIN, 0.0)]


def half(t):
    """The body's outline from the end pin (0) to the neck (1): x and half width, smoothed between the points above."""
    q = t * (len(SIDE) - 1); i = min(int(q), len(SIDE) - 2); k = q - i; g = lambda n: np.array(SIDE[max(0, min(len(SIDE) - 1, n))])
    a, b, c, d = g(i - 1), g(i), g(i + 1), g(i + 2); return 0.5 * ((2 * b) + (c - a) * k + (2 * a - 5 * b + 4 * c - d) * k * k + (3 * b - a - 3 * c + d) * k ** 3)


OUTLINE = [half(t) for t in np.linspace(0, 1, 25)]; OUTLINE = [(x, max(0.0, w)) for x, w in OUTLINE]
RING = OUTLINE + [(x, -w) for x, w in OUTLINE[-2:0:-1]]         # all around, counter-clockwise or not: the faces below sort it out

# ---------------------------------------------------------------- the picture
def noise(w, h, cx, cy):
    a = rng.random((max(2, h // cy + 2), max(2, w // cx + 2))) * 255
    return np.asarray(Image.fromarray(a.astype('uint8')).resize((w, h), Image.BICUBIC), float) / 255


def wood(w, h, c, grain=0.22, fine=5):                           # the grain runs across the picture
    a = 1 + grain * (noise(w, h, 240, fine) - 0.5) + grain * 0.7 * (noise(w, h, 90, 3) - 0.5) + 0.10 * (noise(w, h, 60, 60) - 0.5)
    return Image.fromarray(np.clip(np.array(c) * a[..., None], 0, 255).astype('uint8'))


im = Image.new('RGB', (S, S), (60, 60, 60)); PX = 960            # the face: 0.55 m by 0.42 m
im.paste(wood(540, 420, (206, 152, 84), 0.16), (0, 0)); d = ImageDraw.Draw(im); at = lambda x, y: ((x + 0.38) * PX, 210 - y * PX)
cx, cy = at(0, 0)
pts = [at(x, y) for x, y in RING]; d.line(pts + pts[:2], fill=(44, 26, 16), width=7); d.line([((x - 250) * 0.985 + 250, (y - 210) * 0.98 + 210) for x, y in pts + pts[:2]], fill=(226, 206, 168), width=2)
for r, c, w in ((62, (40, 24, 16), 3), (57, (196, 150, 96), 2), (54, (40, 24, 16), 4)): d.ellipse((cx - r, cy - r, cx + r, cy + r), outline=c, width=w)
d.ellipse((cx - 48, cy - 48, cx + 48, cy + 48), fill=(16, 11, 8))
d.polygon([(cx - 20, cy - 52), (cx + 52, cy - 30), (cx + 48, cy - 62), (cx - 10, cy - 112), (cx - 78, cy - 96), (cx - 60, cy - 40)], fill=(46, 22, 12))
x, y = at(-0.145, 0); d.rounded_rectangle((x - 16, y - 72, x + 12, y + 72), 9, fill=(44, 26, 18)); d.rectangle((x + 2, y - 38, x + 4, y + 38), fill=(232, 226, 206))
for k in range(6): q = y + (k - 2.5) * 10.4; d.ellipse((x - 10, q - 3, x - 4, q + 3), fill=(226, 220, 200))
im.paste(wood(540, 110, (104, 52, 28), 0.3), (0, 424))           # sides and back
im.paste(wood(540, 44, (52, 32, 22), 0.3), (0, 540)); d = ImageDraw.Draw(im)                          # the fingerboard, nut to the sound hole
scale = 0.645
for k in range(1, 20):
    f = scale * (1 - 2 ** (-k / 12)); q = 540 * f / 0.45
    if q < 540: d.rectangle((q - 1, 540, q + 1, 583), fill=(186, 180, 160))
    if k in (3, 5, 7, 9, 12, 15): g = scale * (1 - 2 ** (-(k - 0.5) / 12)) * 1200; d.ellipse((g - 4, 558, g + 4, 566), fill=(224, 218, 198))
CELL = {}
def cell(name, x, y, pic): im.paste(pic, (x, y)); CELL[name] = (x + 4, y + 4, pic.width - 8)
cell('neck', 548, 0, wood(120, 120, (122, 70, 38), 0.25)); cell('head', 548, 124, wood(120, 120, (40, 24, 17), 0.2))
plain = lambda c, n=120, amp=0.1, g=3: Image.fromarray(np.clip(np.array(c) * (1 - amp / 2 + amp * noise(n, n, g, g))[..., None], 0, 255).astype('uint8'))
cell('steel', 548, 248, plain((176, 176, 172))); cell('string', 548, 372, plain((196, 186, 160)))
cell('shell', 672, 0, plain((28, 27, 27), amp=0.35, g=2)); cell('strap', 672, 124, plain((92, 50, 26), amp=0.3, g=5)); cell('coin', 672, 248, plain((184, 176, 158)))
cell('copper', 672, 372, plain((150, 86, 50)))
plush = np.array((112, 20, 28)) * (0.72 + 0.34 * noise(440, 520, 46, 46) + 0.14 * noise(440, 520, 3, 3))[..., None]; p = Image.fromarray(np.clip(plush, 0, 255).astype('uint8')); q = ImageDraw.Draw(p)
im.paste(p, (580, 500)); FELT = (580, 500, 440, 520)
n = Image.new('RGB', (118, 52), (150, 166, 132)); e = ImageDraw.Draw(n); e.rectangle((4, 4, 113, 47), outline=(84, 110, 78), width=2); e.ellipse((44, 9, 74, 43), fill=(104, 128, 96))      # paper money, as plain as can be
im.paste(n, (796, 0)); NOTE = (796, 0, 118, 52)
im.save(OUT + '/Busker_col.jpg', quality=93)


class Part:
    def __init__(s): s.v, s.f, s.uv = [], [], []

    def face(s, pts, uv, out):
        """A flat face, turned so that it looks along out."""
        n = (pts[1] - pts[0]).cross(pts[2] - pts[0])
        for i in range(3, len(pts)): n += (pts[i - 1] - pts[0]).cross(pts[i] - pts[0])
        if n.dot(out) < 0: pts, uv = pts[::-1], uv[::-1]
        a = len(s.v); s.v += pts; s.f.append(list(range(a, a + len(pts)))); s.uv += [(x / S, 1 - y / S) for x, y in uv]

    def box(s, lo, hi, name, taper=1.0):
        """Unity's corners; the far x end may be narrower."""
        x0, y0, m = CELL[name]; c = [(lo[i] + hi[i]) / 2 for i in range(3)]; mid = U(*c)
        def q(i, j, k): w = taper if i else 1; return U((lo[0], hi[0])[i], c[1] + ((lo[1], hi[1])[j] - c[1]) * w, c[2] + ((lo[2], hi[2])[k] - c[2]))
        for idx in (((0, 0, 0), (0, 1, 0), (0, 1, 1), (0, 0, 1)), ((1, 0, 0), (1, 1, 0), (1, 1, 1), (1, 0, 1)), ((0, 0, 0), (1, 0, 0), (1, 0, 1), (0, 0, 1)), ((0, 1, 0), (1, 1, 0), (1, 1, 1), (0, 1, 1)), ((0, 0, 0), (1, 0, 0), (1, 1, 0), (0, 1, 0)), ((0, 0, 1), (1, 0, 1), (1, 1, 1), (0, 1, 1))):
            p = [q(*i) for i in idx]; s.face(p, [(x0, y0), (x0 + m, y0), (x0 + m, y0 + m * 0.4), (x0, y0 + m * 0.4)], sum(p, Vector()) / 4 - mid)

    def make(s, name, smooth=0.0):
        me = bpy.data.meshes.new(name); me.from_pydata(s.v, [], s.f); me.uv_layers.new(name='UVMap').data.foreach_set('uv', [c for q in s.uv for c in q])
        ob = bpy.data.objects.new(name, me); bpy.context.collection.objects.link(ob); print('RESULT', name, sum(len(q.vertices) - 2 for q in me.polygons), 'triangles'); return ob


def guitar():
    p = Part(); face = lambda x, y: at(x, y); n = len(RING)
    for (x0, w0), (x1, w1) in zip(OUTLINE, OUTLINE[1:]):         # front and back in strips, so that they stay flat and simple
        for z, out in ((0.0, U(0, 0, 1)), (-DEEP, U(0, 0, -1))):
            c = [(x0, -w0), (x1, -w1), (x1, w1), (x0, w0)]; c = [c[i] for i in range(4) if i == 0 or (Vector(c[i]) - Vector(c[i - 1])).length > 1e-6]
            if (Vector(c[0]) - Vector(c[-1])).length < 1e-6: c = c[:-1]
            uv = [face(x, y) for x, y in c] if z == 0 else [(8 + (x + 0.38) * 900, 434 + (y + 0.21) * 220) for x, y in c]
            p.face([U(x, y, z) for x, y in c], uv, out)
    for i in range(n):
        (x0, y0), (x1, y1) = RING[i], RING[(i + 1) % n]
        p.face([U(x0, y0, 0), U(x1, y1, 0), U(x1, y1, -DEEP), U(x0, y0, -DEEP)], [(8 + 500 * i / n, 430), (8 + 500 * (i + 1) / n, 430), (8 + 500 * (i + 1) / n, 528), (8 + 500 * i / n, 528)], U((x0 + x1) / 2 + 0.1, (y0 + y1) / 2, 0) + Vector((0, 0, 0)))
    b = lambda z0, z1, x0, x1, h0, h1, name: p.box((x0, -h0, z0), (x1, h0, z1), name, h1 / h0)
    b(-0.020, 0.0065, JOIN - 0.01, NUT, 0.0275, 0.0215, 'neck'); b(-0.066, -0.002, JOIN - 0.005, JOIN + 0.05, 0.026, 0.022, 'neck')
    c = [(0.052, -0.028), (NUT, -0.0215), (NUT, 0.0215), (0.052, 0.028)]                                    # the fingerboard's own picture
    p.face([U(x, y, 0.0086) for x, y in c], [((NUT - x) / 0.45 * 540, 562 - y * 760) for x, y in c], U(0, 0, 1)); p.box((0.052, -0.028, 0.0002), (NUT, 0.028, 0.0072), 'head', 0.77)
    p.box((NUT, -0.0215, 0.0), (NUT + 0.005, 0.0215, 0.0098), 'string')
    lean = [(NUT + 0.004, 0.026, 0.004), (NUT + 0.19, 0.036, -0.038)]                                      # the head leans back
    for z, out in ((0.0, 1), (-0.016, -1)): x0, y0, m = CELL['head']; p.face([U(lean[0][0], -lean[0][1], lean[0][2] + z), U(lean[1][0], -lean[1][1], lean[1][2] + z), U(lean[1][0], lean[1][1], lean[1][2] + z), U(lean[0][0], lean[0][1], lean[0][2] + z)], [(x0, y0), (x0 + m, y0), (x0 + m, y0 + m), (x0, y0 + m)], U(0, 0, out))
    for s in (-1, 1):
        x0, y0, m = CELL['head']; a = [U(lean[i][0], s * lean[i][1], lean[i][2] + z) for i, z in ((0, 0), (1, 0), (1, -0.016), (0, -0.016))]; p.face(a, [(x0, y0), (x0 + m, y0), (x0 + m, y0 + 10), (x0, y0 + 10)], U(0, s, 0))
        for k in range(3): x = NUT + 0.045 + k * 0.05; z = 0.004 - 0.042 * (x - NUT) / 0.19; w = 0.027 + 0.01 * (x - NUT) / 0.19; a, b2 = sorted((s * w, s * (w + 0.022))); p.box((x - 0.004, a, z - 0.012), (x + 0.004, b2, z - 0.005), 'steel'); p.box((x - 0.004, s * 0.017 - 0.003, z), (x + 0.003, s * 0.017 + 0.003, z + 0.014), 'steel')
    x0, y0, m = CELL['head']; p.face([U(lean[1][0], y, lean[1][2] + z) for y, z in ((-lean[1][1], 0), (lean[1][1], 0), (lean[1][1], -0.016), (-lean[1][1], -0.016))], [(x0, y0), (x0 + m, y0), (x0 + m, y0 + 10), (x0, y0 + 10)], U(1, 0, 0))
    p.box((-0.160, -0.075, 0.0), (-0.134, 0.075, 0.009), 'head')
    x0, y0, m = CELL['string']
    for k in range(6):
        y0_, y1_ = (k - 2.5) * 0.0108, (k - 2.5) * 0.0074; r = 0.0007
        for a, c, out in ((-r, r, U(0, 0, 1)), ): p.face([U(-0.142, y0_ + a, 0.0125), U(NUT, y1_ + a, 0.0108), U(NUT, y1_ + c, 0.0108), U(-0.142, y0_ + c, 0.0125)], [(x0, y0), (x0 + m, y0), (x0 + m, y0 + 4), (x0, y0 + 4)], out)
    return p.make('Busker_Guitar')


def case():
    """The case lies open on the ground: the tray with the plush and what people gave, and the lid standing up behind it."""
    p = Part(); grow = 1.17; n = len(RING)
    full = [(TAIL - 0.04, 0.0)] + [(x * 1.03 - 0.012, w * grow + 0.012) for x, w in OUTLINE[2:-5]] + [(0.16, 0.095), (0.30, 0.066), (0.66, 0.066), (0.735, 0.060), (0.75, 0.0)]
    ring = full + [(x, -w) for x, w in full[-2:0:-1]]; n = len(ring); x0, y0, m = CELL['shell']; fx, fy, fw, fh = FELT
    felt = lambda x, y: (fx + 8 + (y + 0.26) / 0.52 * (fw - 16), fy + 8 + (x + 0.42) / 1.2 * (fh - 16)); sh = lambda k, v: (x0 + (k * 7) % (m - 8), y0 + v * m * 0.5)

    def tray(place, deep, inner):
        for i in range(n):
            a, b = ring[i], ring[(i + 1) % n]; mid = (place(0, 0, deep / 2) + place(0.35, 0, deep / 2)) / 2
            e = [place(*a, 0), place(*b, 0), place(*b, deep), place(*a, deep)]; c = sum(e, Vector()) / 4; near = place((a[0] + b[0]) / 2 * 0.98 + 0.004, 0, deep / 2)
            p.face(e, [sh(i, 0), sh(i + 1 if (i + 1) * 7 % (m - 8) else i, 0), sh(i, 1), sh(i, 1)], c - near)
            e = [place(a[0] * 0.975 + .004, a[1] * 0.94, inner), place(b[0] * 0.975 + .004, b[1] * 0.94, inner), place(b[0] * 0.975 + .004, b[1] * 0.94, deep), place(a[0] * 0.975 + .004, a[1] * 0.94, deep)]
            p.face(e, [felt(*a), felt(*b), felt(b[0], b[1] * .9), felt(a[0], a[1] * .9)], near - c)
            e = [place(*a, deep), place(*b, deep), place(b[0] * 0.975 + .004, b[1] * 0.94, deep), place(a[0] * 0.975 + .004, a[1] * 0.94, deep)]; p.face(e, [sh(3, .5)] * 4, place(0, 0, deep + 1) - place(0, 0, deep))
        for (xa, wa), (xb, wb) in zip(full, full[1:]):
            for z, k, out, name in ((0.0, 1.0, -1, 0), (inner, 0.94, 1, 1)):
                f = (lambda x: x * 0.975 + .004) if name else (lambda x: x)
                c = [(xa, -wa), (xb, -wb), (xb, wb), (xa, wa)]; c = [q for i, q in enumerate(c) if all((Vector(q) - Vector(o)).length > 1e-6 for o in c[:i])]
                p.face([place(f(x), y * k, z) for x, y in c], [felt(x, y) for x, y in c] if name else [(x0 + 4 + (x + .4) * 80, y0 + 20 + (y + .2) * 80) for x, y in c], (place(0, 0, 1) - place(0, 0, 0)) * out)
    tray(lambda x, y, z: U(x - 0.16, z, -y), 0.105, 0.030)                                                # the long way along x, the player's side at -z
    c, s = math.cos(math.radians(106)), math.sin(math.radians(106)); back = -0.246
    tray(lambda x, y, z: U(x - 0.16, 0.105 + (y + 0.246) * s + (0.045 - z) * -c * 1.0, back + (y + 0.246) * c - (0.045 - z) * s + 0.02), 0.045, 0.012)
    for k in range(26):                                          # coins on the plush
        x, z = rnd.gauss(-0.33, 0.09), rnd.gauss(0.02, 0.07); r = rnd.choice((0.0125, 0.011, 0.0135)); x1, y1, _ = CELL[rnd.choice(('coin', 'coin', 'copper'))]
        if abs(z) > 0.16 or not -0.5 < x < -0.1: continue
        g = [U(x + r * math.cos(6.2832 * i / 8), 0.0325 + 0.0004 * k, z + r * math.sin(6.2832 * i / 8)) for i in range(8)]; p.face(g, [(x1 + 30 + 20 * math.cos(6.2832 * i / 8), y1 + 30 + 20 * math.sin(6.2832 * i / 8)) for i in range(8)], Vector((0, 0, 1)))
    for x, z, turn, lift in ((-0.30, -0.05, 0.4, 0.008), (-0.40, 0.06, 2.0, 0.004), (-0.18, 0.03, 1.2, 0.006), (0.20, 0.01, 0.2, 0.005), (-0.33, 0.10, 2.9, 0.007)):
        c, s = math.cos(turn), math.sin(turn); a, b = 0.075, 0.032; q = [(-a, -b, 0), (a, -b, lift), (a, b, 0), (-a, b, lift)]; x1, y1, w1, h1 = NOTE
        p.face([U(x + u * c - v * s, 0.0335 + h, z + u * s + v * c) for u, v, h in q], [(x1 + 1, y1 + 1), (x1 + w1 - 1, y1 + 1), (x1 + w1 - 1, y1 + h1 - 1), (x1 + 1, y1 + h1 - 1)], Vector((0, 0, 1)))
    return p.make('Busker_Case')


def strap():
    """A leather band around the body in a slanted plane, over the left shoulder and past the right hip, a little outside the shirt."""
    import bus_riders
    had = set(bpy.data.objects); body = bus_riders.Body(UNITY + '/Assets', WHO); dep = bpy.context.evaluated_depsgraph_get(); pts = []
    for o in body.parts:
        if o.type == 'MESH': e = o.evaluated_get(dep); m = e.to_mesh(); pts += [o.matrix_world @ v.co for v in m.vertices]
    pts = np.array(pts); arm = body.pos('L UpperArm'); hip = body.pos('Pelvis')
    for o in list(bpy.data.objects):
        if o not in had: bpy.data.objects.remove(o)
    top = np.array((arm.x * 0.58, 0, arm.z + 0.02)); low = np.array((-0.19, 0, hip.z + 0.14)); along = (top - low) / np.linalg.norm(top - low); nrm = np.cross(along, (0, 1, 0))
    print('RESULT strap from', top.round(2), 'to', low.round(2))
    edges = []
    for off in (-0.024, 0.024):
        q = pts[(abs((pts - top) @ nrm - off) < 0.022) & (pts[:, 2] > low[2] - 0.02) & (abs(pts[:, 0]) < abs(arm.x) - 0.015) & (pts[:, 2] < arm.z + 0.09)]; a, b = (q - top) @ along, q[:, 1]
        c = (a.mean(), b.mean()); ring = []
        for k in range(44):                                      # the outline seen along the band: the farthest point each way
            w = 6.28318 * k / 44; r = (a - c[0]) * math.cos(w) + (b - c[1]) * math.sin(w); ring.append(r.max())
        line = []
        for k in range(44):                                      # a hull from its supports
            w = 6.28318 * k / 44; w2 = 6.28318 * (k + 1) / 44; h1, h2 = ring[k] + 0.006, ring[(k + 1) % 44] + 0.006; det = math.sin(w2 - w)
            x, y = (h1 * math.sin(w2) - h2 * math.sin(w)) / det, (h2 * math.cos(w) - h1 * math.cos(w2)) / det; line.append(top + along * (c[0] + x) + np.array((0, 1, 0)) * (c[1] + y) + nrm * off)
        edges.append(line)
    p = Part(); x0, y0, m = CELL['strap']; mid = Vector((top + low) / 2); mid.y = float(np.mean([e[1] for e in edges[0]]))
    for k in range(44):
        q = [Vector(edges[0][k]), Vector(edges[0][(k + 1) % 44]), Vector(edges[1][(k + 1) % 44]), Vector(edges[1][k])]; c = sum(q, Vector()) / 4
        p.face(q, [(x0 + (k % 6) * 16, y0), (x0 + (k % 6) * 16 + 16, y0), (x0 + (k % 6) * 16 + 16, y0 + m), (x0 + (k % 6) * 16, y0 + m)], c - mid)
    return p.make('Busker_Strap')


def tune():
    """Sixteen bars in G, picked with the thumb going between two bass strings: each note a plucked string's own fading loop."""
    rate = 32000; beat = 0.56; bars = 16; n = int(rate * beat * 4 * bars); out = np.zeros(n + rate * 4)
    chords = {'G': (43, 47, 50, 55, 59, 67), 'Em': (40, 47, 52, 55, 59, 64), 'C': (48, 52, 55, 60, 64, 67), 'D': (50, 57, 62, 66, 69, 74), 'Am': (45, 52, 57, 60, 64, 69), 'Bm': (47, 54, 59, 62, 66, 71)}
    plan = ['G', 'G', 'Em', 'Em', 'C', 'C', 'D', 'D', 'G', 'Bm', 'C', 'G', 'Am', 'C', 'D', 'G']
    sing = [67, None, 71, 69, 67, None, 64, 67, 64, 67, 69, None, 66, None, 69, 66, 67, 71, 74, None, 76, 74, 71, 67, 69, None, 72, 71, 69, 66, 67, None]           # two to a bar

    def pluck(note, at, loud, bright=0.5):
        f = 440 * 2 ** ((note - 69) / 12) * (1 + rnd.uniform(-4e-4, 4e-4)); L = rate / f - 0.5; N = int(L); frac = L - N; m = int(rate * 2.6)
        x = rng.uniform(-1, 1, N + 2)
        for _ in range(2 if bright > 0.45 else 4): x = 0.5 * (x + np.roll(x, 1))
        x -= np.roll(x, max(1, int(N * 0.18))) * 0.7; x -= x.mean()
        y = np.zeros(m); y[:N + 2] = x; loss = 0.9985 - 0.0016 * (note - 40) / 36
        for s in range(N + 2, m, N): e = min(m, s + N); k = np.arange(s, e); a = (1 - frac) * y[k - N] + frac * y[k - N - 1]; b = (1 - frac) * y[k - N - 1] + frac * y[np.maximum(k - N - 2, 0)]; y[s:e] = loss * 0.5 * (a + b)
        y *= np.minimum(1, np.arange(m) / (rate * 0.0015)) * np.minimum(1, (m - np.arange(m)) / (rate * 0.4)); s = int(rate * at) + rnd.randrange(0, rate // 160)
        out[s:s + m] += y[:max(0, len(out) - s)] * loud / (np.abs(y).max() + 1e-9)
    for bar, name in enumerate(plan):
        c = chords[name]; t = bar * beat * 4
        for k in range(4): pluck(c[0] if k % 2 == 0 else c[1 if k == 1 else 2], t + k * beat, 0.62 if k == 0 else 0.5, 0.4)
        for k, s in ((0.5, 3), (1.5, 4), (2.5, 3), (3.5, 4)): pluck(c[s], t + k * beat + rnd.uniform(-.006, .006), 0.34)
        for k in range(2):
            q = sing[bar * 2 + k]
            if q: pluck(q, t + (k * 2) * beat + 0.004, 0.66)
        if bar % 4 == 3: pluck(c[5], t + 3 * beat, 0.4)
    out[:rate * 4] += out[n:n + rate * 4]; y = out[:n]            # what still rings at the end rings on at the start, so it goes round without a seam
    F = np.fft.rfft(y); f = np.fft.rfftfreq(n, 1 / rate); box = 1 + 1.3 * np.exp(-((f - 105) / 22) ** 2) + 1.0 * np.exp(-((f - 205) / 32) ** 2) + 0.5 * np.exp(-((f - 420) / 70) ** 2); y = np.fft.irfft(F * box / (1 + (f / 5200) ** 4), n)     # the body's own voices
    y *= 0.8 / np.abs(y).max()
    with wave.open(OUT + '/Busker_Guitar.wav', 'wb') as w: w.setnchannels(1); w.setsampwidth(2); w.setframerate(rate); w.writeframes((y * 32767).astype('<i2').tobytes())
    import shutil, subprocess
    if shutil.which('ffmpeg') and subprocess.run(['ffmpeg', '-loglevel', 'error', '-y', '-i', OUT + '/Busker_Guitar.wav', '-c:a', 'libvorbis', '-q:a', '4', OUT + '/Busker_Guitar.ogg']).returncode == 0: os.remove(OUT + '/Busker_Guitar.wav')
    print('RESULT tune', round(n / rate, 1), 's, loudness', round(float(np.sqrt((y ** 2).mean())), 3))


bpy.ops.wm.read_factory_settings(use_empty=True)
made = [guitar(), case(), strap()]
if not os.environ.get('NO_TUNE'): tune()
if not os.environ.get('NO_EXPORT'):
    for o in bpy.data.objects: o.select_set(o in made)
    bpy.ops.export_scene.fbx(filepath=OUT + '/Busker.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_triangles=True, add_leaf_bones=False, bake_anim=False)
