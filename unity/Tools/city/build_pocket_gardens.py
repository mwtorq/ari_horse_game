"""Two small city gardens for the building lots that stand empty (B2155), and a planted strip for the paving round a landmark (B2207).

    python3 -I unity/Tools/city/build_pocket_gardens.py        (Blender's bpy module; a few seconds)

A lot is 24 m square. Garden_A: four lawn beds with stone edges and clipped hedges round a small round place with a flower bowl.
Garden_B: two long stone beds of shrubs and flowers with a walk between them. Both leave the lot's two middle lines open, where the
doors of the buildings beside it are. Garden_C: two short stone beds, each with a tree, a low hedge at the back and flowers in front, and a
bench between them; 9.2 m along the street and 2.1 m deep, its front toward +z. Writes Pocket_Gardens.fbx, Garden_Leaf.png (boxwood from Curb_Leaf.png, three flowers and a grass
tuft) and Garden_Hedge.jpg into Assets/CityLife/Art, the sheet's fall and winter copies into Assets/Rider/Resources/Seasons (B2157), and the tree, bench and solid places to Assets/CityLife/Data/pocket_gardens.json.
Each part is an object of its own (Garden_A_Stone, _Lawn, _Hedge, _Soil, _Leaves, and _Far ones): the models import without materials.
"""
import json
import math
import os
import random
import bpy
import bmesh
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
ART = os.environ.get('GARDEN_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife/Art')
DATA = os.environ.get('GARDEN_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife/Data')
SEASON = os.environ.get('GARDEN_OUT') or os.path.normpath(HERE + '/../../Assets/Rider/Resources/Seasons')
SRC = os.path.normpath(HERE + '/../../Assets/CityLife/Art')
U = lambda p: Vector((-p[0], -p[2], p[1]))                              # Unity's axes to Blender's


# ------------------------------------------------------------------ pictures
def flower(pr, N, petals, dark, leaf):
    """A bedding plant on a clear ground: leaves low down, flower heads over them."""
    im = Image.new('RGBA', (N, N), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    for k in range(95):                                                  # the leaves
        a = pr.uniform(-1.25, 1.25); L = N * pr.uniform(0.12, 0.56); x, y = N / 2 + math.sin(a) * L * 0.85, N - 6 - math.cos(a) * L * 0.95
        w = N * pr.uniform(0.03, 0.055); q = a + pr.uniform(-0.8, 0.8); s = pr.uniform(0.5, 1.1) * (0.6 + 0.6 * (N - y) / N)
        pts = [(x + math.cos(t) * w * 0.55 * math.cos(q) - math.sin(t) * w * 1.25 * -math.sin(q), y + math.cos(t) * w * 0.55 * math.sin(q) + math.sin(t) * w * 1.25 * math.cos(q)) for t in np.linspace(0, 6.28, 12)]
        d.line([(N / 2 + math.sin(a) * 6, N - 2), (x, y)], fill=(58, 74, 34, 255), width=3)
        d.polygon(pts, fill=tuple(int(c * s) for c in leaf) + (255,))
    heads = []
    for k in range(17):
        a = pr.uniform(-1.0, 1.0); L = N * pr.uniform(0.42, 0.80) * (1 - 0.16 * abs(a)); heads.append((L, N / 2 + math.sin(a) * L * 0.8, N - 6 - math.cos(a) * L))
    for L, x, y in sorted(heads):
        d.line([(N / 2 + (x - N / 2) * 0.35, N - 20 - L * 0.3), (x, y)], fill=(74, 92, 42, 255), width=3)
        R = N * pr.uniform(0.042, 0.062)
        for j in range(26):                                              # a head is a cluster of small blooms
            q, r = pr.uniform(0, 6.28), R * math.sqrt(pr.random()); cx, cy = x + math.cos(q) * r, y + math.sin(q) * r * 0.8
            k = pr.uniform(0.72, 1.08) * (0.80 + 0.28 * (1 - (cy - y + R) / (2 * R))); c = tuple(min(255, int(v * k)) for v in petals); z = R * pr.uniform(0.20, 0.30)
            for m in range(5):
                e = m * 1.2566 + q; d.ellipse([cx + math.cos(e) * z * .7 - z * .6, cy + math.sin(e) * z * .7 - z * .6, cx + math.cos(e) * z * .7 + z * .6, cy + math.sin(e) * z * .7 + z * .6], fill=c + (255,))
            d.ellipse([cx - z * .28, cy - z * .28, cx + z * .28, cy + z * .28], fill=dark + (255,))
    return im


def tuft(pr, N, color=(96, 118, 44)):
    im = Image.new('RGBA', (N, N), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    for k in range(120):
        a = pr.gauss(0, 0.42); L = N * pr.uniform(0.35, 0.92); x0 = N / 2 + pr.uniform(-0.28, 0.28) * N; bend = a * 1.1; s = pr.uniform(0.62, 1.12)
        mid = (x0 + math.sin(a * 0.5) * L * 0.5, N - math.cos(a * 0.5) * L * 0.5); tip = (mid[0] + math.sin(bend) * L * 0.5, mid[1] - math.cos(bend) * L * 0.5); w = N * 0.010
        d.polygon([(x0 - w, N), (x0 + w, N), (mid[0] + w * .8, mid[1]), tip, (mid[0] - w * .8, mid[1])], fill=tuple(int(c * s) for c in color) + (255,))
    return im


def solid_edges(im):
    """Color carried out under the clear parts, so no pale rim shows round a leaf."""
    a = np.asarray(im, np.float32).copy(); blur = im
    base = np.asarray(Image.fromarray(a[..., :3].astype(np.uint8)), np.float32); on = a[..., 3:] / 255
    acc, wgt = base * on, on
    for r in (2, 6, 18, 60):
        b = np.asarray(Image.merge('RGB', [Image.fromarray(np.clip(acc[..., k], 0, 255).astype(np.uint8)) for k in range(3)]).filter(ImageFilter.GaussianBlur(r)), np.float32)
        w = np.asarray(Image.fromarray((np.clip(wgt[..., 0], 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(r)), np.float32)[..., None] / 255
        fill = b / np.maximum(w, 1e-3); use = (wgt < 0.5) & (w > 0.02); acc = np.where(use, fill, acc); wgt = np.where(use, 1.0, wgt)
    out = np.where(on > 0.5, base, acc); return Image.fromarray(np.dstack([np.clip(out, 0, 255), a[..., 3]]).astype(np.uint8), 'RGBA')


pr = random.Random(2155)
box_leaf = Image.open(SRC + '/Curb_Leaf.png').convert('RGBA').resize((1024, 1024), Image.LANCZOS)


def sheet(box_, cells):
    a = Image.new('RGBA', (2048, 1024), (0, 0, 0, 0)); a.paste(box_, (0, 0))
    for k, c in enumerate(cells): a.paste(solid_edges(c).resize((512, 512), Image.LANCZOS), (1024 + 512 * (k % 2), 512 * (k // 2)))
    return a


def snowy(im, seed, share):
    """Snow caught on the leaves: on their upper sides, in clumps. share: how much of them, one number or one for each picture row."""
    a = np.asarray(im, np.float32).copy(); h, w = a.shape[:2]; r_ = np.random.default_rng(seed); n = np.zeros((h, w), np.float32)
    for cells_, k in ((10, 0.5), (28, 0.3), (80, 0.2)): n += k * np.asarray(Image.fromarray(np.tile((r_.random((cells_, cells_)) * 255).astype(np.uint8), (3, 3))).resize((3 * w, 3 * h), Image.BICUBIC).crop((w, h, 2 * w, 2 * h)), np.float32) / 255      # repeats
    lum = a[..., :3].mean(-1); top = np.clip((lum - np.roll(lum, -9, 0)) / 40 + 0.5, 0, 1); m = np.clip((n * 0.75 + top * 0.25 - (1 - np.asarray(share, np.float32))) * 9, 0, 1)[..., None]
    a[..., :3] = a[..., :3] * (1 - m) + np.array([226, 231, 239], np.float32) * (0.90 + 0.10 * np.clip(lum / 90, 0, 1))[..., None] * m
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), 'RGBA')


sheet(box_leaf, [flower(pr, 1024, (196, 44, 52), (120, 24, 22), (84, 116, 48)), flower(pr, 1024, (232, 226, 214), (206, 170, 60), (78, 108, 50)),
                 flower(pr, 1024, (128, 88, 172), (226, 196, 96), (82, 104, 62)), tuft(pr, 1024)]).save(ART + '/Garden_Leaf.png')
# the seasons' copies, read by Rider.Seasons: fall's mums over yellowing leaves, and winter's dry stalks with snow on the hedges
fw = random.Random(2157)
sheet(box_leaf, [flower(fw, 1024, (190, 88, 34), (110, 50, 22), (104, 108, 46)), flower(fw, 1024, (216, 164, 56), (140, 92, 30), (100, 106, 48)),
                 flower(fw, 1024, (126, 40, 54), (190, 140, 70), (98, 98, 50)), tuft(fw, 1024, (140, 120, 66))]).resize((1024, 512), Image.LANCZOS).save(SEASON + '/garden_leaf_fall_atlas.png')
stalks = []
for k in range(3):
    f = flower(fw, 1024, (112, 84, 54), (70, 52, 36), (124, 102, 66)); n = np.random.default_rng(k).random((40, 40)); keep = np.asarray(Image.fromarray((n * 255).astype(np.uint8)).resize((1024, 1024), Image.BICUBIC)) > 118
    a = np.asarray(f).copy(); a[..., 3] = np.where(keep, a[..., 3], 0); stalks.append(snowy(Image.fromarray(a, 'RGBA'), 30 + k, 0.46))
# the sheet's lower two sprigs stand on top of the hedges, its upper two on their sides
row = np.where(np.arange(1024) < 512, 0.34, 0.66)[:, None]
sheet(snowy(box_leaf, 7, row), stalks + [snowy(tuft(fw, 1024, (148, 128, 84)), 40, 0.5)]).resize((1024, 512), Image.LANCZOS).save(SEASON + '/garden_leaf_winter_atlas.png')
# cell rectangles in picture coordinates (u, v from the foot): boxwood 0-3, red 4, white 5, violet 6, grass 7
CELL = [(0.25 * (k % 2), 0.5 * (k // 2)) for k in range(4)] + [(0.5, 0.5), (0.75, 0.5), (0.5, 0.0), (0.75, 0.0)]

# a clipped hedge's face: sprigs over sprigs, darker underneath, the same at opposite edges. One meter a side.
H = 1024; hedge = Image.new('RGB', (H, H), (20, 28, 12))
sprigs = [box_leaf.crop((512 * (k % 2), 512 * (k // 2), 512 * (k % 2) + 512, 512 * (k // 2) + 512)) for k in range(4)]
for layer, (count, dim) in enumerate(((150, 0.46), (180, 0.78), (210, 1.12))):
    for k in range(count):
        s = sprigs[pr.randrange(4)]; n = pr.randrange(150, 230); s = s.resize((n, n), Image.BILINEAR).rotate(pr.uniform(0, 360), Image.BILINEAR, expand=True)
        g = dim * pr.uniform(0.85, 1.12); rgb = s.convert('RGB').point(lambda v: int(min(255, v * g))); x, y = pr.randrange(H), pr.randrange(H)
        for ox in (0, -H):
            for oy in (0, -H): hedge.paste(rgb, (x + ox, y + oy), s.getchannel('A'))
hedge.save(ART + '/Garden_Hedge.jpg', quality=90)
# its relief, from the light and dark of the leaves (wrapped round, so it repeats as the picture does)
e_ = np.fft.fft2(np.asarray(hedge.convert('L'), np.float32)); w_ = np.fft.fftfreq(H)[:, None] ** 2 + np.fft.fftfreq(H)[None] ** 2
lift = sum(k * np.real(np.fft.ifft2(e_ * np.exp(-2 * (math.pi * r) ** 2 * w_))) for r, k in ((1.5, 0.5), (5, 1.0), (14, 1.6)))
gx, gy = (np.roll(lift, -1, 1) - np.roll(lift, 1, 1)) * 0.16, (np.roll(lift, -1, 0) - np.roll(lift, 1, 0)) * 0.16; gl = np.sqrt(gx * gx + gy * gy + 1)
Image.fromarray(((np.dstack([-gx / gl, gy / gl, 1 / gl]) * 0.5 + 0.5) * 255).astype(np.uint8)).save(ART + '/Garden_Hedge_nor.jpg', quality=92)
# most snow where the picture crosses a hedge's top (0.6 m and more from its foot), little on the sides
v_ = 1 - (np.arange(H) + 0.5) / H; v_ = np.where(v_ < 0.06, v_ + 1, v_); up_ = np.clip((v_ - 0.56) / 0.10, 0, 1)
snowy(hedge.convert('RGBA'), 9, (0.34 + 0.40 * up_)[:, None]).convert('RGB').save(SEASON + '/garden_hedge_winter.jpg', quality=90)

# ------------------------------------------------------------------ shapes
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
rnd = random.Random(55)
objs, places = [], {}


class Part:
    """One object: faces with picture coordinates in meters / size."""
    def __init__(s, name, size=1.0):
        s.name, s.size, s.v, s.f, s.uv, s.n = name, size, [], [], [], []

    def quad(s, pts, uv=None, normals=None):
        i = len(s.v); s.v += [tuple(p) for p in pts]; s.f.append(tuple(range(i, i + len(pts)))); a, b, c = Vector(pts[0]), Vector(pts[1]), Vector(pts[-1]); nn = (b - a).cross(c - a).normalized()
        if uv is None:
            k = max(range(3), key=lambda q: abs(nn[q])); ax = {0: (2, 1), 1: (0, 2), 2: (0, 1)}[k]; uv = [(p[ax[0]] / s.size, p[ax[1]] / s.size) for p in pts]
        s.uv += uv; s.n += normals or [nn] * len(pts)

    def box(s, c, d, b=0.0):
        """A block with worn (beveled) top edges."""
        x, y, z = d[0] / 2, d[1] / 2, d[2] / 2; lo = lambda i, h, t: [(c[0] + sx * (x - t), c[1] + h, c[2] + sz * (z - t)) for sx, sz in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
        rings = [lo(0, -y, 0), lo(0, y - b, 0), lo(0, y, b)] if b else [lo(0, -y, 0), lo(0, y, 0)]
        for A, B in zip(rings, rings[1:]):
            for k in range(4): s.quad([A[k], B[k], B[(k + 1) % 4], A[(k + 1) % 4]])
        s.quad([rings[-1][0], rings[-1][3], rings[-1][2], rings[-1][1]])

    def done(s):
        me = bpy.data.meshes.new(s.name); me.from_pydata([U(p) for p in s.v], [], [f[::-1] for f in s.f])                 # the axes change turns every face over
        lay = me.uv_layers.new(name='UVMap')
        for p in me.polygons:
            for li in p.loop_indices: lay.data[li].uv = s.uv[me.loops[li].vertex_index]
        me.normals_split_custom_set([U(s.n[l.vertex_index]).normalized() for l in me.loops])
        o = bpy.data.objects.new(s.name, me); sc.collection.objects.link(o); objs.append(o)
        print('RESULT', s.name, sum(len(p.vertices) - 2 for p in me.polygons), 'triangles', [round(v, 1) for v in o.dimensions])


def card(part, foot, up, w, h, cell, turn, soft):
    """One upright sheet with a sprig, flower or tuft. soft: the direction its light comes off."""
    a = Vector((math.cos(turn), 0, math.sin(turn))); a = (a - up * a.dot(up)).normalized(); foot = Vector(foot); cu, cv = CELL[cell]; cu += 0.003; cv += 0.006; fl = rnd.random() < 0.5
    pts = [foot - a * w / 2, foot + a * w / 2, foot + a * w / 2 + up * h, foot - a * w / 2 + up * h]; uv = [(cu, cv), (cu + .244, cv), (cu + .244, cv + .488), (cu, cv + .488)]
    if fl: uv = [uv[1], uv[0], uv[3], uv[2]]
    part.quad(pts, uv, [soft] * 4)


def lumps(p):
    """How far a clipped hedge bulges at a point (-1 to 1): soft waves of a hand's width and more, never twice the same."""
    return (math.sin(p.x * 5.1 + 1.3 * math.sin(p.z * 3.7)) * math.sin(p.z * 4.7 + p.y * 3.1 + 1.1) + 0.7 * math.sin(p.x * 11.3 + p.y * 9.7 + 0.4) * math.sin(p.z * 12.1 - p.y * 6.3)) / 1.7


def hedge_run(H_, L_, a, b, y0, w, h, near):
    """A clipped hedge from a to b (x, z), its foot at y0: round-shouldered and a little lumpy, in a coat of sprigs (B2215)."""
    a, b = Vector((a[0], 0, a[1])), Vector((b[0], 0, b[1])); d = b - a; n = d.length; d.normalize(); r = Vector((d.z, 0, -d.x)); k = max(2, int(n / 0.36)) if near else 1
    R = 0.15                                                                                       # the shoulders' radius
    half = [(-w / 2 + 0.03, 0.0, -1.0, -0.1), (-w / 2, h * 0.34, -1.0, 0.05), (-w / 2 + 0.005, h - R, -0.97, 0.25), (-w / 2 + R * 0.30, h - R * 0.30, -0.7, 0.7), (-w / 2 + R, h, -0.2, 0.98), (0.0, h + 0.012, 0.0, 1.0)]
    prof = half + [(-x, y, -nx, ny) for x, y, nx, ny in half[-2::-1]] if near else [(-w / 2, 0, -1, 0.1), (-w / 2, h - 0.04, -0.8, 0.5), (0, h, 0, 1), (w / 2, h - 0.04, 0.8, 0.5), (w / 2, 0, 1, 0.1)]
    run = [0.0]
    for p, q in zip(prof, prof[1:]): run.append(run[-1] + math.dist(p[:2], q[:2]))
    run = [min(v, run[-1] - v) for v in run]                             # both sides read up from the foot, so winter's snow lies on top
    rows = []
    for i in range(k + 1):
        end = 0.05 if near and i in (0, k) else 0.0                                                # drawn in a little at its two ends
        row = []
        for x, y, nx, ny in prof:
            o = (r * nx + Vector((0, ny, 0))).normalized(); p = a + d * (n * i / k) + r * x * (1 - end * 2) + Vector((0, y0 + y * (1 - end * 0.6), 0))
            if near and y > 0: p = p + o * (0.028 * lumps(p))
            row.append((p, o))
        rows.append(row)
    for i in range(k):
        for j in range(len(prof) - 1):
            q = [rows[i][j], rows[i + 1][j], rows[i + 1][j + 1], rows[i][j + 1]]
            H_.quad([c[0] for c in q], [(n * i / k, run[j]), (n * (i + 1) / k, run[j]), (n * (i + 1) / k, run[j + 1]), (n * i / k, run[j + 1])], [c[1] for c in q])
    for end in (0, -1):
        row = [c[0] for c in rows[end]]; row = row[::-1] if end else row; out = d if end else -d
        H_.quad(row, [((p - a).dot(r), p.y - y0) for p in row], [(out + (r * (p - a).dot(r) / w + Vector((0, max(0, (p.y - y0) / h - 0.6), 0))) * 0.8).normalized() for p in row])
    if not near: return
    for i in range(int(n * 38)):
        t, q = rnd.uniform(0.0, n), rnd.random() * (2 * h + w)
        if q < h: y = max(0.03, q); p, out = a + d * t - r * (w / 2 - (0.05 if y > h - 0.1 else 0)) + Vector((0, y0 + min(y, h - 0.04), 0)), -r
        elif q < h + w: p, out = a + d * t + r * (q - h - w / 2) * 0.86 + Vector((0, y0 + h, 0)), Vector((0, 1, 0))
        else: y = max(0.03, q - h - w); p, out = a + d * t + r * (w / 2 - (0.05 if y > h - 0.1 else 0)) + Vector((0, y0 + min(y, h - 0.04), 0)), r
        if rnd.random() < 0.07: t = rnd.random() < 0.5; p = (a if t else b) + r * rnd.uniform(-w / 2, w / 2) * 0.85 + Vector((0, y0 + rnd.uniform(0.05, h - 0.05), 0)); out = -d if t else d
        sprig(L_, p + out * (0.028 * lumps(p) - 0.012), out, rnd.uniform(0.17, 0.27))


def sprig(part, p, out, s):
    """A spray of leaves lying on the hedge, its tip lifted off it a little."""
    t = Vector((rnd.uniform(-1, 1), rnd.uniform(-0.2, 1.2), rnd.uniform(-1, 1))); t = (t - out * t.dot(out)).normalized(); side = out.cross(t)
    up = (t + out * rnd.uniform(0.12, 0.5)).normalized(); cu, cv = CELL[rnd.randrange(2) + (0 if out.y > 0.5 else 2)]; cu += 0.003; cv += 0.006; soft = (out + Vector((0, 0.35, 0)) + t * 0.25).normalized()
    foot = p - t * s * 0.5; uv = [(cu, cv), (cu + .244, cv), (cu + .244, cv + .488), (cu, cv + .488)]
    if rnd.random() < 0.5: uv = [uv[1], uv[0], uv[3], uv[2]]
    part.quad([foot + side * s / 2, foot - side * s / 2, foot - side * s / 2 + up * s, foot + side * s / 2 + up * s], uv, [soft] * 4)


def flowers(L_, spots, near, y0):
    """Bedding plants in drifts of one color: spots are (x, z, color cell)."""
    for x, z, c in spots:
        for k in range(2 if near else 1):
            s = rnd.uniform(0.30, 0.42); up = Vector((rnd.uniform(-.14, .14), 1, rnd.uniform(-.14, .14))).normalized()
            card(L_, (x, y0 - 0.02, z), up, s, s, c, rnd.uniform(0, 3.14) + k * 1.57, Vector((rnd.uniform(-.2, .2), 1, rnd.uniform(-.2, .2))).normalized())


def bump(x, z): return 0.02 * math.sin(x * 1.1 + 0.6) * math.cos(z * 0.9) + 0.012 * math.sin(x * 2.7 + z * 1.9)


def garden_a(tag, near):
    S, G, H_, E, L_ = Part('Garden_A' + tag + '_Stone', 2.0), Part('Garden_A' + tag + '_Lawn', 4.0), Part('Garden_A' + tag + '_Hedge', 1.0), Part('Garden_A' + tag + '_Soil', 1.5), Part('Garden_A' + tag + '_Leaves')
    I, O, R, W, T = 1.7, 11.0, 4.3, 0.20, 0.17                            # path's half width, lot's edge, the round place, edge stones' width and height
    arc = 8 if near else 3; t0 = math.asin(I / R); hedges = []
    for sx, sz in ((1, 1), (-1, 1), (-1, -1), (1, -1)):
        q = lambda x, z: (sx * x, sz * z)
        rim = [(R * math.cos(t0 + (math.pi / 2 - 2 * t0) * i / arc), R * math.sin(t0 + (math.pi / 2 - 2 * t0) * i / arc)) for i in range(arc + 1)]
        loop = [*rim, (I, O), (O, O), (O, I)]                 # around the bed, from the path side
        # the edge stones follow the loop, an outer and an inner line
        m = len(loop); inner = []
        for i in range(m):
            p0, p, p1 = Vector(loop[i - 1]), Vector(loop[i]), Vector(loop[(i + 1) % m]); e0, e1 = (p - p0).normalized(), (p1 - p).normalized(); n0, n1 = Vector((e0.y, -e0.x)), Vector((e1.y, -e1.x)); b = (n0 + n1); b = b / max(b.length_squared / 2, 0.3)
            inner.append(tuple(p + b * W))
        cx = sum(p[0] for p in loop) / m
        if math.dist(inner[-2], (cx, cx)) > math.dist(loop[-2], (cx, cx)): inner = [tuple(2 * Vector(p) - Vector(i)) for p, i in zip(loop, inner)]
        def stone(pts, want):
            pts = [Vector((sx * p[0], p[1], sz * p[2])) for p in pts]; want = Vector((sx * want[0], want[1], sz * want[2]))
            if (pts[1] - pts[0]).cross(pts[-1] - pts[0]).dot(want) < 0: pts.reverse()
            S.quad(pts)
        b = 0.025 if near else 0.0
        for i in range(m):
            j = (i + 1) % m; A, B, C, D = loop[i], loop[j], inner[j], inner[i]; mid = Vector(((A[0] + B[0] - C[0] - D[0]) / 2, 0, (A[1] + B[1] - C[1] - D[1]) / 2)).normalized(); o = (mid.x, 0, mid.z)
            k = b / W; A2, B2 = [a_ + (c_ - a_) * k for a_, c_ in zip(A, D)], [a_ + (c_ - a_) * k for a_, c_ in zip(B, C)]
            stone([(A[0], -0.03, A[1]), (B[0], -0.03, B[1]), (B[0], T - b, B[1]), (A[0], T - b, A[1])], o)
            if b: stone([(A[0], T - b, A[1]), (B[0], T - b, B[1]), (B2[0], T, B2[1]), (A2[0], T, A2[1])], (o[0], 1, o[2]))
            stone([(A2[0], T, A2[1]), (B2[0], T, B2[1]), (C[0], T, C[1]), (D[0], T, D[1])], (0, 1, 0))
            stone([(D[0], T, D[1]), (C[0], T, C[1]), (C[0], 0.05, C[1]), (D[0], 0.05, D[1])], (-o[0], 0, -o[2]))
        # lawn: rows from the rounded side out, a little uneven
        step = 9 if near else 2
        def into(x, z):                                                  # keeps a grid point outside the round place
            r0 = math.hypot(x, z); need = R + W * 0.6
            return (x * need / r0, z * need / r0) if r0 < need else (x, z)
        lo, hi = I + W * 0.6, O - W * 0.6; g = [lo + (hi - lo) * i / step for i in range(step + 1)]
        P = [[into(x, z) for z in g] for x in g]; y = lambda p: 0.125 + (bump(sx * p[0], sz * p[1]) if near else 0)
        for i in range(step):
            for j in range(step):
                c = [P[i][j], P[i + 1][j], P[i + 1][j + 1], P[i][j + 1]]; pts = [Vector((sx * p[0], y(p), sz * p[1])) for p in c]
                n_ = (pts[2] - pts[0]).cross(pts[3] - pts[1])
                if n_.length < 1e-5: continue
                if n_.y < 0: pts.reverse()
                G.quad(pts, None, [Vector((0, 1, 0))] * 4)
        # a hedge along the two outer sides, and flowers in a soil strip round the inside
        hw, hh = 0.62, 0.72; h0 = O - W - 0.12 - hw / 2
        for u_, v_ in (((h0, I + 0.5), (h0, O - W - 0.12)), ((I + 0.5, h0), (h0 - hw / 2 - 0.02, h0))):
            hedge_run(H_, L_, q(*u_), q(*v_), 0.10, hw, hh, near); pa, pb = q(*u_), q(*v_)
            hedges.append([round((pa[0] + pb[0]) / 2, 2), round((pa[1] + pb[1]) / 2, 2), round(max(hw, abs(pa[0] - pb[0])), 2), round(max(hw, abs(pa[1] - pb[1])), 2), 0.82])
        ring = [(R + W + 0.02, R + W + 0.85)]; seg = 10 if near else 3; a0, a1 = math.asin((I + W + .15) / (R + W + .4)), math.pi / 2 - math.asin((I + W + .15) / (R + W + .4))
        for i in range(seg):
            e0, e1 = a0 + (a1 - a0) * i / seg, a0 + (a1 - a0) * (i + 1) / seg; r0, r1 = ring[0]
            pts = [Vector((sx * r * math.cos(e), 0.155, sz * r * math.sin(e))) for r, e in ((r0, e0), (r1, e0), (r1, e1), (r0, e1))]
            if (pts[1] - pts[0]).cross(pts[-1] - pts[0]).y < 0: pts.reverse()
            E.quad(pts)
        color = 4 if sx * sz > 0 else 6; n = 78 if near else 16; sp = []
        for i in range(n):
            e = a0 + 0.02 + (a1 - a0 - 0.04) * (i + rnd.random()) / n; r = rnd.uniform(ring[0][0] + 0.12, ring[0][1] - 0.08); sp.append((sx * r * math.cos(e), sz * r * math.sin(e), 5 if r > ring[0][1] - 0.3 else color))
        flowers(L_, sp, near, 0.155)
        if near:                                                         # longer grass where a mower can't reach
            for i in range(150):
                t = rnd.uniform(I + 0.4, O - 1.2); x, z = (I + W + rnd.uniform(0.0, 0.07), t) if i % 2 else (t, I + W + rnd.uniform(0.0, 0.07))
                if math.hypot(x, z) < R + 0.9: continue
                s = rnd.uniform(0.09, 0.16); card(L_, (sx * x, 0.115, sz * z), Vector((rnd.uniform(-.2, .2), 1, rnd.uniform(-.2, .2))).normalized(), s * 1.3, s, 7, rnd.uniform(0, 3.14), Vector((0, 1, 0)))
    # the flower bowl in the middle: a turned stone bowl on a foot
    prof = [(0.62, 0.0), (0.62, 0.10), (0.42, 0.16), (0.36, 0.26), (0.55, 0.36), (0.86, 0.55), (0.95, 0.66), (0.98, 0.72), (0.96, 0.76), (0.88, 0.76), (0.85, 0.70)] if near else [(0.62, 0.0), (0.38, 0.22), (0.96, 0.70), (0.96, 0.76), (0.85, 0.72)]
    sides = 28 if near else 8
    for (r0, y0), (r1, y1) in zip(prof, prof[1:]):
        for k in range(sides):
            e0, e1 = 2 * math.pi * k / sides, 2 * math.pi * (k + 1) / sides; P = lambda r, e, y: Vector((r * math.cos(e), y, r * math.sin(e))); sl = Vector((y1 - y0, r0 - r1)).normalized()
            pts = [P(r0, e0, y0), P(r1, e0, y1), P(r1, e1, y1), P(r0, e1, y0)]; nn = [Vector((sl.x * math.cos(e), sl.y, sl.x * math.sin(e))) for e in (e0, e0, e1, e1)]
            S.quad(pts, [(e0 * 0.45, y0 / 2 + r0 / 2), (e0 * 0.45, y1 / 2 + r1 / 2), (e1 * 0.45, y1 / 2 + r1 / 2), (e1 * 0.45, y0 / 2 + r0 / 2)], nn)
    E.quad([(0.86 * math.cos(-2 * math.pi * k / 12), 0.70, 0.86 * math.sin(-2 * math.pi * k / 12)) for k in range(12)])
    sp = []
    for i in range(64 if near else 12):
        r, e = 0.80 * math.sqrt(rnd.random()), rnd.uniform(0, 6.28); sp.append((r * math.cos(e), r * math.sin(e), 4 if r < 0.45 else 5))
    flowers(L_, sp, near, 0.70)
    for p in (S, G, H_, E, L_): p.done()
    if near:
        b = 3.15 * math.sqrt(0.5)
        places['A'] = {'trees': [7.3, 7.3, -7.3, -7.3, 7.3, -7.0], 'benches': [b, b, 45.0, -b, -b, 225.0], 'hedges': [v for h in hedges for v in h], 'bowl': 0.95}


def garden_b(tag, near):
    S, H_, E, L_ = Part('Garden_B' + tag + '_Stone', 2.0), Part('Garden_B' + tag + '_Hedge', 1.0), Part('Garden_B' + tag + '_Soil', 1.5), Part('Garden_B' + tag + '_Leaves')
    X, HX, T, W = 5.3, 1.7, 0.42, 0.24; runs = [(-10.6, -1.9), (1.9, 10.6)]; beds = []; b = 0.03 if near else 0
    for sx in (-1, 1):
        for z0, z1 in runs:
            L = z1 - z0; zc = (z0 + z1) / 2; cx = sx * X
            for k in (-1, 1): S.box((cx + k * (HX - W / 2), T / 2 - 0.02, zc), (W, T + 0.04, L), b); S.box((cx, T / 2 - 0.02, zc + k * (L / 2 - W / 2)), (2 * (HX - W), T + 0.04, W), b)
            E.quad([(cx - HX + W, T - 0.07, z0 + W), (cx - HX + W, T - 0.07, z1 - W), (cx + HX - W, T - 0.07, z1 - W), (cx + HX - W, T - 0.07, z0 + W)])
            out = cx + sx * (HX - W - 0.38); hedge_run(H_, L_, (out, z0 + W + 0.12), (out, z1 - W - 0.12), T - 0.09, 0.6, 0.62, near)
            sp = []; n = 120 if near else 24; drift = [4, 5, 6] if sx * zc > 0 else [6, 5, 4]
            for i in range(n):
                z = z0 + W + 0.18 + (L - 2 * W - 0.36) * (i + rnd.random()) / n; x = cx - sx * rnd.uniform(-0.45, HX - W - 0.16); sp.append((x, z, drift[int(3 * (i + rnd.uniform(-4, 4)) / n) % 3]))
            flowers(L_, sp, near, T - 0.07); beds.append([cx, round(zc, 2), 2 * HX, round(L, 2), T])
            beds.append([round(out, 2), round(zc, 2), 0.6, round(L - 0.7, 2), 0.95])
    for p in (S, H_, E, L_): p.done()
    if near:
        places['B'] = {'trees': [-5.3, -6.2, 5.3, 6.2, -5.3, 6.2, 5.3, -6.2], 'benches': [-3.15, -6.2, 270.0, 3.15, 6.2, 90.0, -3.15, 6.2, 270.0, 3.15, -6.2, 90.0], 'hedges': [v for h in beds for v in h], 'bowl': 0.0}


def garden_c(tag, near):
    S, H_, E, L_ = Part('Garden_C' + tag + '_Stone', 2.0), Part('Garden_C' + tag + '_Hedge', 1.0), Part('Garden_C' + tag + '_Soil', 1.5), Part('Garden_C' + tag + '_Leaves')
    X, L, D, T, W = 2.8, 3.6, 2.1, 0.45, 0.2; solids = []; b = 0.03 if near else 0
    for sx in (-1, 1):
        cx = sx * X; x0, x1 = cx - L / 2, cx + L / 2
        for k in (-1, 1): S.box((cx, T / 2 - 0.02, k * (D / 2 - W / 2)), (L, T + 0.04, W), b); S.box((cx + k * (L / 2 - W / 2), T / 2 - 0.02, 0), (W, T + 0.04, D - 2 * W), b)
        E.quad([(x0 + W, T - 0.07, -D / 2 + W), (x0 + W, T - 0.07, D / 2 - W), (x1 - W, T - 0.07, D / 2 - W), (x1 - W, T - 0.07, -D / 2 + W)])
        back = -D / 2 + W + 0.28; hedge_run(H_, L_, (x0 + W + 0.1, back), (x1 - W - 0.1, back), T - 0.09, 0.46, 0.46, near)
        n = 58 if near else 12; sp = []; drift = [4, 5, 6] if sx > 0 else [6, 5, 4]
        for i in range(n):
            x = x0 + W + 0.16 + (L - 2 * W - 0.32) * (i + rnd.random()) / n; z = rnd.uniform(back + 0.42, D / 2 - W - 0.14)
            if (x - cx) ** 2 + (z - 0.25) ** 2 < 0.05: continue                                       # the tree's foot
            sp.append((x, z, drift[int(3 * (i + rnd.uniform(-4, 4)) / n) % 3]))
        flowers(L_, sp, near, T - 0.07); solids.append([cx, 0.0, L, D, T]); solids.append([cx, round(back, 2), L - 0.6, 0.46, 0.82])
    for p in (S, H_, E, L_): p.done()
    if near: places['C'] = {'trees': [-X, 0.25, X, 0.25], 'benches': [0.0, -0.15, 0.0], 'hedges': [v for h in solids for v in h], 'bowl': 0.0}


garden_a('', True); garden_a('_Far', False); garden_b('', True); garden_b('_Far', False); garden_c('', True); garden_c('_Far', False)
json.dump(places, open(DATA + '/pocket_gardens.json', 'w'), indent=1)
bpy.ops.object.select_all(action='SELECT')
bpy.ops.wm.save_as_mainfile(filepath=os.environ.get('GARDEN_BLEND', '/tmp/pocket_gardens.blend'))
bpy.ops.export_scene.fbx(filepath=ART + '/Pocket_Gardens.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='OFF', add_leaf_bones=False, bake_anim=False)
