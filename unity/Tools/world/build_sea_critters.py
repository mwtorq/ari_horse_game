"""The sea city's turtles, crabs, starfish and seahorses (B1569): Models/Town/SeaCritters.fbx and their painted skins,
Textures/Town/town_seacritters_diff.jpg. Our own models and paint, nothing downloaded.

Run (pip bpy and Pillow work):  python3 -I build_sea_critters.py -- <world_art_dir> [--preview out.png]

Each animal is at the origin with its head toward Unity +Z (Blender -y), as in Swimmers.fbx. The turtle's front flippers
are objects of their own (Sea_turtle_FlipL, Sea_turtle_FlipR, children of Sea_turtle, origins at the shoulders) so that
World.SeaCritters can beat them. Assets/World/Editor/WorldTown.cs (AddSeaCityLife) places the copies.
"""
import bpy
import bmesh
import math
import os
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:]
PREVIEW = argv.pop(argv.index("--preview") + 1) if "--preview" in argv else None
MODELS = os.path.join(argv[0], "Models", "Town")
TEXFILE = os.path.join(argv[0], "Textures", "Town", "town_seacritters_diff.jpg")
NORFILE = TEXFILE.replace("_diff", "_nor")          # relief: seams between plates, knobs, rings
MAT = "t_seacritter"
# cells of the 1024 x 1024 sheet, as (u0, v0, u1, v1) with v up
SHELL, SKIN = (0.0, 0.5, 0.5, 1.0), (0.5, 0.5, 1.0, 1.0)
BELLY, CRAB, STAR, HORSE = (0.0, 0.0, 0.25, 0.25), (0.25, 0.0, 0.5, 0.25), (0.5, 0.0, 0.75, 0.25), (0.75, 0.0, 1.0, 0.25)
DARK = (0.02, 0.27, 0.06, 0.31)                       # a near-black patch, for eyes


def cell(c, u, v, pad=0.012):
    u, v = min(1, max(0, u)), min(1, max(0, v))
    return (c[0] + pad + (c[2] - c[0] - 2 * pad) * u, c[1] + pad + (c[3] - c[1] - 2 * pad) * v)


# ------------------------------------------------------------------------------------------------ the painted sheet
def _cells(n, size, seed, jitter=1.0, grid=None):
    """Distance to the nearest and second nearest of n scattered points (or of a jittered grid): flat plates with seams."""
    rng = np.random.default_rng(seed)
    if grid:
        gx, gy = grid
        pts = np.array([((i + 0.5 + (0.5 if j % 2 else 0) + rng.uniform(-0.3, 0.3) * jitter) / gx, (j + 0.5 + rng.uniform(-0.3, 0.3) * jitter) / gy)
                        for j in range(gy) for i in range(gx)])
    else:
        pts = rng.uniform(0, 1, (n, 2))
    y, x = np.mgrid[0:size, 0:size] / size
    d1 = np.full((size, size), 9.0)
    d2 = np.full((size, size), 9.0)
    idx = np.zeros((size, size), int)
    for k, (px, py) in enumerate(pts):
        d = np.hypot(x - px, y - py)
        closer = d < d1
        d2 = np.where(closer, d1, np.minimum(d2, d))
        idx = np.where(closer, k, idx)
        d1 = np.where(closer, d, d1)
    return d1, d2, idx, rng


def _noise(size, seed, scale):
    rng = np.random.default_rng(seed)
    a = rng.uniform(0, 1, (max(2, size // scale), max(2, size // scale)))
    im = Image.fromarray((a * 255).astype(np.uint8)).resize((size, size), Image.BICUBIC)
    return np.asarray(im, float) / 255


def _rgb(a, b, t):
    return np.asarray(a, float)[None, None, :] * (1 - t[..., None]) + np.asarray(b, float)[None, None, :] * t[..., None]


def paint():
    S = 1024
    sheet = np.zeros((S, S, 3))
    high = np.full((S, S), 0.5)                                        # height, for the normal map
    # shell: a green turtle's scutes laid out as they grow: five down the middle, four down each side, a ring of small
    # ones round the rim; each has fine rays from its middle and growth rings, over olive-brown with amber seams
    n = 512
    seeds = [(0.5, v) for v in (0.1, 0.3, 0.5, 0.7, 0.9)] + [(0.5 + sx * 0.22, v) for sx in (-1, 1) for v in (0.2, 0.4, 0.6, 0.8)]
    seeds += [(0.5 + 0.44 * math.cos(2 * math.pi * (k + 0.5) / 24), 0.5 + 0.5 * math.sin(2 * math.pi * (k + 0.5) / 24)) for k in range(24)]
    y, x = np.mgrid[0:n, 0:n] / n
    y = 1 - y                                                          # v runs up the sheet
    d1 = np.full((n, n), 9.0)
    d2 = np.full((n, n), 9.0)
    idx = np.zeros((n, n), int)
    for k, (px, py) in enumerate(seeds):
        d = np.hypot((x - px) * 0.8, (y - py) * 0.9)
        closer = d < d1
        d2 = np.where(closer, d1, np.minimum(d2, d))
        idx = np.where(closer, k, idx)
        d1 = np.where(closer, d, d1)
    sx_, sy_ = np.array([p_[0] for p_ in seeds])[idx], np.array([p_[1] for p_ in seeds])[idx]
    seam = np.clip((d2 - d1) / 0.014, 0, 1)
    ang = np.arctan2(y - sy_, x - sx_)
    rays = 0.5 + 0.5 * np.sin(ang * 22 + idx * 1.7 + 3 * _noise(n, 3, 24))
    rings = 0.5 + 0.5 * np.sin(d1 * 260 + 4 * _noise(n, 4, 30))
    rng = np.random.default_rng(5)
    tone = rng.uniform(0.0, 1.0, 64)[idx % 64]
    dark = np.clip(0.2 + 0.45 * rays * np.clip(d1 / 0.05, 0, 1) + 0.15 * rings + 0.25 * tone, 0, 1)
    col = _rgb((0.46, 0.34, 0.15), (0.16, 0.13, 0.07), dark)
    col = col * (0.8 + 0.4 * _noise(n, 7, 5))[..., None]
    col = col * seam[..., None] + np.asarray((0.66, 0.56, 0.32))[None, None, :] * (1 - seam[..., None])
    sheet[0:n, 0:n] = col
    high[0:n, 0:n] = 0.5 * seam + 0.06 * rings * seam + 0.05 * rays * seam + 0.25 * np.clip(1 - d1 / 0.07, 0, 1) * seam
    # skin: dark brown plates with cream seams (a green turtle's head and flippers); plates get finer toward one side
    d1, d2, idx, rng = _cells(260, n, 11)
    seam = np.clip((d2 - d1) / 0.012, 0, 1)
    tone = rng.uniform(0.0, 1.0, 260)[idx]
    col = _rgb((0.30, 0.23, 0.13), (0.17, 0.14, 0.09), tone) * (0.85 + 0.3 * _noise(n, 13, 5))[..., None]
    col = col * seam[..., None] + np.asarray((0.80, 0.74, 0.55))[None, None, :] * (1 - seam[..., None])
    sheet[0:n, n:S] = col
    high[0:n, n:S] = 0.75 * seam + 0.15 * np.clip(1 - d1 / 0.04, 0, 1)
    q = 256
    # belly: cream plastron with faint plates
    d1, d2, idx, rng = _cells(0, q, 17, 0.4, grid=(2, 4))
    seam = np.clip((d2 - d1) / 0.03, 0, 1)
    col = np.asarray((0.84, 0.78, 0.58))[None, None, :] * (0.9 + 0.2 * _noise(q, 19, 8))[..., None] * (0.82 + 0.18 * seam[..., None])
    sheet[S - q:S, 0:q] = col
    high[S - q:S, 0:q] = 0.5 * seam
    # crab: brick red, mottled, with small pale bumps; lighter toward the edge of the cell (legs take that part)
    d1, d2, idx, rng = _cells(170, q, 23)
    bump = np.clip(1 - d1 / 0.02, 0, 1)
    col = _rgb((0.62, 0.20, 0.10), (0.80, 0.42, 0.20), _noise(q, 29, 10)) * (0.85 + 0.3 * _noise(q, 31, 3))[..., None]
    col = col + bump[..., None] * 0.16
    blot = np.clip((_noise(q, 33, 22) - 0.55) * 5, 0, 1)                                          # darker blotches
    col = col * (1 - 0.45 * blot[..., None])
    yy = (1 - np.mgrid[0:q, 0:q][0] / q)                                                          # v, up the cell
    tipb = np.clip((yy - 0.84) / 0.06, 0, 1)                                                      # top band: the dark claw fingers
    col = col * (1 - tipb[..., None]) + np.asarray((0.16, 0.08, 0.06))[None, None, :] * tipb[..., None]
    pale = np.clip((0.1 - yy) / 0.06, 0, 1)                                                       # bottom band: pale leg tips
    col = col * (1 - pale[..., None]) + np.asarray((0.93, 0.74, 0.52))[None, None, :] * pale[..., None]
    sheet[S - q:S, q:2 * q] = col
    high[S - q:S, q:2 * q] = 0.5 * bump + 0.35 * _noise(q, 31, 3) + 0.25 * _noise(q, 29, 10)
    # starfish: orange with rows of pale knobs
    d1, d2, idx, rng = _cells(0, q, 37, 0.9, grid=(14, 14))
    bump = np.clip(1 - d1 / 0.022, 0, 1) ** 2
    col = _rgb((0.86, 0.36, 0.12), (0.93, 0.52, 0.18), _noise(q, 41, 12)) * (0.9 + 0.2 * _noise(q, 43, 3))[..., None]
    col = col * (1 - bump[..., None]) + np.asarray((0.98, 0.84, 0.62))[None, None, :] * bump[..., None]
    sheet[S - q:S, 2 * q:3 * q] = col
    high[S - q:S, 2 * q:3 * q] = 0.8 * bump + 0.2 * _noise(q, 43, 3)
    # seahorse: ocher with darker rings (v runs along the body) and fine speckles
    y, x = np.mgrid[0:q, 0:q] / q
    ring = 0.5 + 0.5 * np.sin(y * math.pi * 2 * 31)
    col = _rgb((0.78, 0.60, 0.20), (0.52, 0.36, 0.12), np.clip(ring ** 3 * 0.8 + 0.25 * _noise(q, 47, 4), 0, 1))
    spk = (_noise(q, 53, 1) > 0.93).astype(float)
    col = col * (1 - 0.35 * spk[..., None])
    sheet[S - q:S, 3 * q:S] = col
    high[S - q:S, 3 * q:S] = 0.6 * (1 - ring) + 0.25 * _noise(q, 53, 2)
    img = Image.fromarray((np.clip(sheet, 0, 1) * 255).astype(np.uint8))
    d = ImageDraw.Draw(img)
    d.rectangle([int(DARK[0] * S) - 6, int((1 - DARK[3]) * S) - 6, int(DARK[2] * S) + 6, int((1 - DARK[1]) * S) + 6], fill=(10, 9, 8))
    img = img.filter(ImageFilter.GaussianBlur(0.6))
    os.makedirs(os.path.dirname(TEXFILE), exist_ok=True)
    img.save(TEXFILE, quality=90)
    print("RESULT texture", TEXFILE, os.path.getsize(TEXFILE))
    hi_ = np.asarray(Image.fromarray((np.clip(high, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.1)), float) / 255
    dx = (np.roll(hi_, -1, 1) - np.roll(hi_, 1, 1)) * 2.6
    dy = (np.roll(hi_, 1, 0) - np.roll(hi_, -1, 0)) * 2.6              # v runs up the sheet
    nz = 1 / np.sqrt(dx * dx + dy * dy + 1)
    nor = np.stack([0.5 - 0.5 * dx * nz, 0.5 - 0.5 * dy * nz, 0.5 + 0.5 * nz], -1)
    Image.fromarray((np.clip(nor, 0, 1) * 255).astype(np.uint8)).save(NORFILE, quality=92)
    print("RESULT texture", NORFILE, os.path.getsize(NORFILE))


# ------------------------------------------------------------------------------------------------------- mesh help
class Part:
    def __init__(self, name):
        self.name, self.bm = name, bmesh.new()
        self.uv = self.bm.loops.layers.uv.new("UVMap")

    def quad(self, pts, uvs, flip=False):
        vs = [self.bm.verts.new(p) for p in pts]
        if flip:
            vs, uvs = vs[::-1], uvs[::-1]
        f = self.bm.faces.new(vs)
        f.smooth = True
        for l, c in zip(f.loops, uvs):
            l[self.uv].uv = c

    def grid(self, rows, flip=False, wrap=False):
        """rows[i][j] = (point, uv); quads between neighbors, sharing nothing (welded at the end)."""
        for a, b in zip(rows, rows[1:]):
            m = len(a)
            for j in range(m if wrap else m - 1):
                k = (j + 1) % m
                q = (a[j], a[k], b[k], b[j])
                self.quad([p for p, _ in q], [c for _, c in q], flip)

    def tube(self, path, c, n=8, v0=0.0, v1=1.0, u_rep=1.0, squash=1.0, fixed=None):
        """A round tube through path = [(center, radius)], closed to a point at both ends; skin wrapped round it."""
        rows = []
        for i, (p, r) in enumerate(path):
            p = Vector(p)
            a_ = Vector(path[max(i - 1, 0)][0])
            b_ = Vector(path[min(i + 1, len(path) - 1)][0])
            t = (b_ - a_).normalized()
            side = Vector(fixed) if fixed else t.cross(Vector((0, 0, 1)))
            side = side.normalized() if side.length > 1e-4 else Vector((1, 0, 0))
            up = side.cross(t).normalized()
            v = v0 + (v1 - v0) * i / (len(path) - 1)
            rows.append([(p + side * (r * squash * math.cos(2 * math.pi * j / n)) + up * (r * math.sin(2 * math.pi * j / n)),
                          cell(c, u_rep * j / n % 1.0001, v)) for j in range(n + 1)])
        for end in (0, -1):                                             # close both ends to a point
            rows.insert(0 if end == 0 else len(rows), [(Vector(path[end][0]), rows[end][0][1])] * (n + 1))
        self.grid(rows, flip=True)                                     # outward: the game draws only the front of a face

    def ball(self, at, r, c, n=6, scale=(1, 1, 1)):
        rows = []
        for i in range(n + 1):
            th = math.pi * i / n
            rows.append([(Vector(at) + Vector((r * scale[0] * math.sin(th) * math.cos(2 * math.pi * j / n), r * scale[1] * math.sin(th) * math.sin(2 * math.pi * j / n),
                                               r * scale[2] * math.cos(th))), cell(c, j / n, i / n)) for j in range(n + 1)])
        self.grid(rows, flip=True)

    def finish(self, origin=(0, 0, 0), level=1):
        bm = self.bm
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004)
        bmesh.ops.dissolve_degenerate(bm, edges=bm.edges, dist=0.0003)
        for v in bm.verts:
            v.co -= Vector(origin)
        bm.normal_update()
        me = bpy.data.meshes.new(self.name)
        bm.to_mesh(me)
        bm.free()
        me.materials.append(bpy.data.materials.get(MAT) or bpy.data.materials.new(MAT))
        ob = bpy.data.objects.new(self.name, me)
        ob.location = origin
        if level:
            ob.modifiers.new("round", 'SUBSURF').levels = level         # rounds every form once; the export applies it
        bpy.context.scene.collection.objects.link(ob)
        return ob


def paddle(p, root, span, chord, sweep, c, droop=0.0, thick=0.022, n=7, side=1):
    """A flipper: a flat blade from `root` out along x (side = 1 or -1), swept back (+y), thickest at the root's front."""
    for face in (1, -1):
        rows = []
        for i in range(n + 1):
            s = i / n
            ch = chord * (0.55 + 0.75 * math.sin(math.pi * min(1, s * 0.9 + 0.12)) - 0.55 * s * s)      # widest a third out, a rounded tip
            x = side * span * s
            y0 = sweep * s ** 1.5
            row = []
            for k in range(4):
                f = k / 3
                z = face * thick * (1 - s * 0.8) * math.sin(math.pi * (0.12 + 0.88 * f) ** 0.7) - droop * s * s
                row.append((Vector(root) + Vector((x, y0 + ch * (f - 0.3), z)), cell(c, 0.08 + 0.84 * s, 0.1 + 0.8 * f)))
            rows.append(row)
        p.grid(rows, flip=(face > 0) == (side > 0))


# ------------------------------------------------------------------------------------------------------ the animals
def turtle():
    """A green sea turtle, shell 0.9 m long: a low teardrop shell, cream plastron, scaled head and flippers."""
    p = Part("Sea_turtle")
    L, n = 14, 18
    rows_top, rows_bot = [], []
    for i in range(L + 1):
        t = i / L
        w = 0.37 * math.sin(math.pi * (0.04 + 0.92 * t)) ** 0.62 * (1.06 - 0.3 * t)
        h = math.sin(math.pi * (0.03 + 0.94 * t)) ** 0.55
        y = -0.45 + 0.9 * t
        top, bot = [], []
        for j in range(n // 2 + 1):
            a = math.pi * j / (n // 2)
            x = w * math.cos(a)
            lip = 0.012 * (1 - abs(math.sin(a)))                                               # the rim flares a little
            top.append((Vector((x * (1 + lip), y, 0.17 * h * math.sin(a) ** 0.8)), cell(SHELL, 0.5 + x / 0.8, t)))
            bot.append((Vector((x * 0.94, y, -0.075 * h * math.sin(a) ** 0.6)), cell(BELLY, 0.5 + x / 0.8, t)))
        rows_top.append(top)
        rows_bot.append(bot)
    p.grid(rows_top, flip=True)
    p.grid(rows_bot)
    p.tube([((0, -0.38, 0.0), 0.02), ((0, -0.44, 0.005), 0.062), ((0, -0.52, 0.02), 0.058), ((0, -0.585, 0.035), 0.072), ((0, -0.645, 0.036), 0.066),
            ((0, -0.69, 0.026), 0.045), ((0, -0.715, 0.012), 0.022), ((0, -0.722, 0.006), 0.003)], SKIN, n=10, v0=0.05, v1=0.6, u_rep=0.5)
    for sx in (-1, 1):
        p.ball((sx * 0.052, -0.655, 0.052), 0.014, DARK, n=5)
        paddle(p, (sx * 0.17, 0.36, -0.03), 0.2, 0.11, 0.1, SKIN, droop=0.02, thick=0.014, n=5, side=sx)      # hind flippers
    p.tube([((0, 0.42, -0.02), 0.03), ((0, 0.5, -0.03), 0.018), ((0, 0.56, -0.035), 0.003)], SKIN, n=6, v0=0.7, v1=0.9, u_rep=0.3)
    body = p.finish()
    out = [body]
    for sx, tag in ((1, "FlipR"), (-1, "FlipL")):                    # Blender +x is Unity -x: the names follow Unity's sides
        f = Part("Sea_turtle_" + tag)
        root = (sx * 0.2, -0.27, -0.02)
        paddle(f, root, 0.56, 0.17, 0.3, SKIN, droop=0.04, side=sx)
        ob = f.finish(origin=root)
        ob.parent = body
        out.append(ob)
    return out


def crab():
    """A red reef crab, shell 15 cm wide, standing on its eight legs with both claws held in front."""
    p = Part("Sea_crab")
    legs = []
    n, m = 12, 6
    for face in (1, -1):
        rows = []
        for i in range(m + 1):
            th = (math.pi / 2) * i / m
            rows.append([(Vector((0.075 * math.sin(th) * math.cos(2 * math.pi * j / n) * (1.0 if math.sin(2 * math.pi * j / n) < 0 else 0.92),
                                  0.052 * math.sin(th) * math.sin(2 * math.pi * j / n) - 0.004,
                                  0.045 + face * (0.024 if face > 0 else 0.014) * math.cos(th))),
                          cell(CRAB, 0.5 + 0.34 * math.sin(th) * math.cos(2 * math.pi * j / n), 0.5 + 0.34 * math.sin(th) * math.sin(2 * math.pi * j / n)))
                         for j in range(n + 1)])
        p.grid(rows, flip=face > 0)
    for sx in (-1, 1):
        for k in range(4):                                             # walking legs: up from the shell's edge, out, and down to a point
            a = math.radians(-18 + 34 * k)
            dx, dy = sx * math.cos(a), math.sin(a) + 0.12
            root = Vector((sx * 0.058 * math.cos(a), 0.03 * math.sin(a) + 0.008, 0.043))
            reach = 0.075 + 0.012 * (1.5 - abs(k - 1.5))
            knee = root + Vector((dx * reach * 0.55, dy * reach * 0.55, 0.03))
            shin = root + Vector((dx * reach * 0.95, dy * reach * 0.95, 0.012))
            tip = Vector((root.x + dx * reach * 1.12, root.y + dy * reach * 1.12, 0.0))
            leg = Part("Sea_crab_Leg%d" % (k + (4 if sx > 0 else 0)))  # an object of its own, hinged at the shell, so that it can step
            leg.tube([(root, 0.009), (root.lerp(knee, 0.5) + Vector((0, 0, 0.004)), 0.0085), (knee, 0.008), (knee.lerp(shin, 0.5), 0.0065), (shin, 0.0052),
                      (shin.lerp(tip, 0.5), 0.0034), (tip, 0.0012)], CRAB, n=6, v0=0.62, v1=0.03, u_rep=0.3, squash=0.7)
            legs.append((leg, tuple(root)))
        arm = [(Vector((sx * 0.05, -0.036, 0.042)), 0.01), (Vector((sx * 0.085, -0.066, 0.04)), 0.011), (Vector((sx * 0.075, -0.094, 0.036)), 0.012)]
        p.tube(arm, CRAB, n=6, v0=0.3, v1=0.6, u_rep=0.3)
        p.ball((sx * 0.058, -0.112, 0.036), 0.021, CRAB, n=6, scale=(0.85, 1.25, 0.7))                 # the claw's palm
        p.tube([(Vector((sx * 0.05, -0.128, 0.04)), 0.008), (Vector((sx * 0.036, -0.15, 0.04)), 0.005), (Vector((sx * 0.026, -0.162, 0.039)), 0.001)], CRAB, n=6, v0=0.7, v1=0.99, u_rep=0.2)
        p.tube([(Vector((sx * 0.056, -0.13, 0.03)), 0.006), (Vector((sx * 0.042, -0.15, 0.03)), 0.004), (Vector((sx * 0.03, -0.161, 0.032)), 0.001)], CRAB, n=6, v0=0.7, v1=0.99, u_rep=0.2)
        p.tube([(Vector((sx * 0.022, -0.05, 0.056)), 0.003), (Vector((sx * 0.024, -0.056, 0.07)), 0.003)], CRAB, n=4, v0=0.3, v1=0.4, u_rep=0.1)
        p.ball((sx * 0.024, -0.057, 0.073), 0.0048, DARK, n=4)
    shell = p.finish()
    out = [shell]
    for leg, root in legs:
        ob = leg.finish(origin=root)
        ob.parent = shell
        out.append(ob)
    return out


def star():
    """A knobby orange sea star, 26 cm across, lying on the floor (underside at z = 0)."""
    p = Part("Sea_star")
    rng = np.random.default_rng(3)
    for k in range(5):
        a = 2 * math.pi * k / 5 + 0.2
        bend = float(rng.uniform(-0.25, 0.25))
        length = 0.13 * float(rng.uniform(0.92, 1.06))
        rows, n = [], 7
        for i in range(n + 1):
            s = i / n
            aa = a + bend * s * s
            c = Vector((math.cos(aa), math.sin(aa), 0)) * (length * s) if i else Vector((0, 0, 0))
            w = 0.036 * (1 - 0.86 * s ** 1.3) if i < n else 0.002
            h = 0.03 * (1 - 0.75 * s) if i < n else 0.004
            side = Vector((-math.sin(aa), math.cos(aa), 0))
            row = []
            for j in range(7):
                th = math.pi * j / 6
                pt = c + side * (w * math.cos(th)) + Vector((0, 0, h * math.sin(th) ** 0.8))
                row.append((pt, cell(STAR, 0.5 + pt.x / 0.3, 0.5 + pt.y / 0.3)))
            rows.append(row)
        rows.append([(c + Vector((0, 0, 0.001)), rows[-1][3][1])] * 7)      # closed tip
        p.grid(rows)
    return [p.finish()]


def seahorse():
    """A seahorse, 20 cm tall, upright: curled tail, ringed belly, arched neck, a long snout toward -y and a back fin."""
    p = Part("Sea_horse")
    path = []
    for i in range(9):                                                 # the tail curls forward into a loose spiral
        a = math.radians(250 - 62 * i)
        r = 0.006 + 0.0043 * i
        path.append(((0, -0.012 + r * math.cos(a) * 1.0, 0.03 + r * math.sin(a)), 0.0028 + 0.0011 * i))
    x0, z0 = path[-1][0][1], path[-1][0][2]
    body = [((0, x0 + 0.004, z0 + 0.018), 0.0135), ((0, x0 - 0.002, z0 + 0.04), 0.018), ((0, x0 - 0.012, z0 + 0.062), 0.022), ((0, x0 - 0.016, z0 + 0.084), 0.021),
            ((0, x0 - 0.01, z0 + 0.104), 0.016), ((0, x0 - 0.002, z0 + 0.12), 0.012), ((0, x0 - 0.004, z0 + 0.134), 0.0115),
            ((0, x0 - 0.016, z0 + 0.143), 0.0135), ((0, x0 - 0.03, z0 + 0.139), 0.0115), ((0, x0 - 0.042, z0 + 0.131), 0.0062),
            ((0, x0 - 0.06, z0 + 0.121), 0.0046), ((0, x0 - 0.071, z0 + 0.115), 0.0052), ((0, x0 - 0.074, z0 + 0.1135), 0.001)]
    pts = path + body
    fine = []
    for i in range(len(pts) - 1):                                      # Catmull-Rom through the points, three steps a span
        p0, p1, p2, p3 = (pts[max(0, min(len(pts) - 1, i + d))] for d in (-1, 0, 1, 2))
        for q in range(2):
            f = q / 2
            c = [0.5 * (2 * p1[0][k] + (p2[0][k] - p0[0][k]) * f + (2 * p0[0][k] - 5 * p1[0][k] + 4 * p2[0][k] - p3[0][k]) * f * f
                        + (3 * p1[0][k] - p0[0][k] - 3 * p2[0][k] + p3[0][k]) * f ** 3) for k in range(3)]
            fine.append((tuple(c), p1[1] + (p2[1] - p1[1]) * f))
    fine.append(pts[-1])
    head_from = int(len(fine) * 0.8)
    fine = [(c, r * (1.13 if k % 2 == 0 and 2 < k < head_from else 0.95)) for k, (c, r) in enumerate(fine)]      # the bony rings of trunk and tail
    p.tube(fine, HORSE, n=8, v0=0.03, v1=0.97, u_rep=0.9, squash=0.76, fixed=(1, 0, 0))
    for sx in (-1, 1):
        p.ball((sx * 0.0085, x0 - 0.024, z0 + 0.1435), 0.0028, DARK, n=4)
    p.tube([((0, x0 - 0.008, z0 + 0.145), 0.005), ((0, x0 - 0.004, z0 + 0.156), 0.003), ((0, x0 - 0.003, z0 + 0.161), 0.0008)], HORSE, n=5, v0=0.1, v1=0.2, u_rep=0.3, fixed=(1, 0, 0))   # coronet
    fy, fz = x0 + 0.006, z0 + 0.072                                    # the back fin: a ribbed fan, both faces
    for face in (False, True):
        rows = []
        for i in range(7):
            f = i / 6
            base = Vector((0, fy + 0.004 * math.sin(math.pi * f), fz - 0.016 + 0.04 * f))
            edge = base + Vector((0.0012 * (-1) ** i, 0.02 + 0.008 * math.sin(math.pi * f), -0.004 + 0.008 * f))
            rows.append([(base, cell(HORSE, 0.2 + 0.1 * f, 0.44)), (edge, cell(HORSE, 0.2 + 0.1 * f, 0.455))])
        p.grid(rows, flip=face)
    for sx in (-1, 1):                                                 # a small fin behind each cheek
        for face in (False, True):
            c0 = Vector((sx * 0.0095, x0 - 0.006, z0 + 0.128))
            pts = [c0, c0 + Vector((sx * 0.004, 0.012, 0.006)), c0 + Vector((sx * 0.006, 0.014, -0.004)), c0 + Vector((sx * 0.003, 0.006, -0.008))]
            p.quad(pts, [cell(HORSE, 0.3, 0.44), cell(HORSE, 0.4, 0.44), cell(HORSE, 0.4, 0.455), cell(HORSE, 0.3, 0.455)], flip=face == (sx > 0))
    return [p.finish()]


def export(obs):
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    os.makedirs(MODELS, exist_ok=True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, "SeaCritters.fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False)
    for o in obs:
        lo, hi = ([f(v.co[k] for v in o.data.vertices) for k in range(3)] for f in (min, max))
        print("RESULT model", o.name, "tris", 4 * sum(len(q.vertices) - 2 for q in o.data.polygons), [round(v, 3) for v in lo], [round(v, 3) for v in hi])


def preview(groups):
    m = bpy.data.materials[MAT]
    m.use_nodes = True
    t, b = m.node_tree, m.node_tree.nodes["Principled BSDF"]
    i = t.nodes.new("ShaderNodeTexImage")
    i.image = bpy.data.images.load(os.path.abspath(TEXFILE))
    t.links.new(i.outputs[0], b.inputs["Base Color"])
    b.inputs["Roughness"].default_value = 0.6
    ni, nm = t.nodes.new("ShaderNodeTexImage"), t.nodes.new("ShaderNodeNormalMap")
    ni.image = bpy.data.images.load(os.path.abspath(NORFILE))
    ni.image.colorspace_settings.name = 'Non-Color'
    t.links.new(ni.outputs[0], nm.inputs["Color"])
    t.links.new(nm.outputs[0], b.inputs["Normal"])
    sc = bpy.context.scene
    bpy.ops.mesh.primitive_plane_add(size=40)
    sand = bpy.data.materials.new("sand")
    sand.diffuse_color = (0.62, 0.58, 0.47, 1)
    sand.use_nodes = True
    sand.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.62, 0.58, 0.47, 1)
    bpy.context.object.data.materials.append(sand)
    sc.render.engine, sc.cycles.samples, sc.cycles.use_denoising = 'CYCLES', 24, False
    sc.view_settings.view_transform = 'Standard'
    sc.render.resolution_x, sc.render.resolution_y = 1000, 700
    sc.world = bpy.data.worlds.new("w")
    sc.world.use_nodes = True
    sc.world.node_tree.nodes["Background"].inputs[0].default_value = (0.45, 0.68, 0.78, 1)
    su = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
    su.data.energy, su.rotation_euler = 2.6, (0.6, 0.2, 0.6)
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    for o in (su, cam):
        sc.collection.objects.link(o)
    sc.camera = cam
    groups["turtle"][0].location = (0, 0, 0.9)
    groups["turtle"][0].rotation_euler = (0.1, 0.12, 0.5)
    groups["crab"][0].location = (-0.4, -0.75, 0)
    groups["crab"][0].rotation_euler = (0, 0, 0.5)
    groups["star"][0].location = (0.25, -0.8, 0)
    groups["horse"][0].location = (0.62, -0.6, 0.25)
    groups["horse"][0].rotation_euler = (0, 0, -1.2)
    for tag, eye, to, lens in (("", (1.3, -2.3, 1.5), (0.0, 0, 0.75), 50), ("-crab", (-0.3, -1.2, 0.22), (-0.4, -0.75, 0.04), 60),
                               ("-star", (0.25, -1.3, 0.3), (0.25, -0.8, 0.0), 60), ("-horse", (0.3, -1.0, 0.4), (0.62, -0.6, 0.36), 70)):
        cam.location, cam.data.lens = eye, lens
        cam.rotation_euler = (Vector(to) - Vector(eye)).to_track_quat('-Z', 'Y').to_euler()
        sc.render.filepath = PREVIEW[:-4] + tag + ".png"
        bpy.ops.render.render(write_still=True)


bpy.ops.wm.read_factory_settings(use_empty=True)
paint()
G = {"turtle": turtle(), "crab": crab(), "star": star(), "horse": seahorse()}
export([o for g in G.values() for o in g])
if PREVIEW:
    preview(G)
