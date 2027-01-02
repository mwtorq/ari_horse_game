"""Ridge Vineyard's farm buildings (B1685): tasting room and farm shop, barrel cellar, equipment barn, pickers'
bunkhouse, vintner's house, and the small things round the yard (oak barrels, a crate of grapes, a hanging bunch).

Called from ridge_art.export_ridge(), so it shares build_town_art.py's Mesh helpers, materials, seats and export. All
of it is original procedural work. Models face -Y (Blender front), which lands on Unity +Z. The five buildings are
walk-in: their wall, floor and furniture boxes go into colliders.json, and every seat logs a sit point (B1444).
"""
import math, random

import bmesh
from mathutils import Matrix, Vector

BUILDINGS = ["RidgeTasting", "RidgeCellar", "RidgeBarn", "RidgeBunkhouse", "RidgeHouse"]
VINEYARD_MODELS = BUILDINGS + ["OakBarrel", "GrapeCrate", "GrapeBunch"]


def RX(deg):
    return Matrix.Rotation(math.radians(deg), 4, 'X')


def RY(deg):
    return Matrix.Rotation(math.radians(deg), 4, 'Y')


def RZ(deg):
    return Matrix.Rotation(math.radians(deg), 4, 'Z')


def skin(m, mat, rings, M, cap0=True, cap1=True):
    """A smooth skin over rings of points (each the same count), placed by the matrix M."""
    loops = [[m.bm.verts.new(M @ Vector(p)) for p in r] for r in rings]
    n, fs = len(loops[0]), []
    for a, b in zip(loops, loops[1:]):
        for i in range(n):
            f = m.bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
            f.smooth = True
            fs.append(f)
    if cap0:
        fs.append(m.bm.faces.new(loops[0][::-1]))
    if cap1:
        fs.append(m.bm.faces.new(loops[-1]))
    m._tag(fs, mat)


def boot(m, x, y, z, yaw, mat="t_leather", tall=0.27, slouch=0.0):
    """A worn work boot, its toe toward -y before the turn (B2444: a pair was four red-brown blocks): the foot and the
    shaft are one skin with an open top, on a welted sole with a heel."""
    M = Matrix.Translation((x, y, z)) @ RZ(yaw)
    N = 14
    # each ring leans from standing upright at the toe to lying level at the ankle: middle (y, z), its slope, half width, half height
    secs = [(-0.172, 0.040, 90, 0.020, 0.018), (-0.160, 0.050, 88, 0.036, 0.032), (-0.125, 0.056, 84, 0.046, 0.040), (-0.080, 0.064, 74, 0.046, 0.048), (-0.040, 0.082, 58, 0.041, 0.058),
            (-0.004, 0.104, 34, 0.038, 0.062), (0.018, 0.135, 12, 0.037, 0.056), (0.026, 0.175, 2, 0.041, 0.054), (0.028 + slouch * 0.3, 0.215, -2, 0.046, 0.056), (0.030 + slouch, tall, -3, 0.049, 0.058)]
    rings = []
    for cy, cz, lean, hw, hh in secs:
        a = math.radians(lean)
        r = []
        for i in range(N):
            t = 2 * math.pi * i / N
            u, v = hw * math.cos(t), hh * math.sin(t)                                     # u across, v along the ring's other way
            px, py, pz = u, cy + v * math.cos(a), cz + v * math.sin(a)
            r.append((px, py, max(0.022, pz)))
        rings.append(r)
    inner = [(px * 0.9, (py - rings[-1][0][1]) * 0.9 + rings[-1][0][1], pz - 0.004) for px, py, pz in rings[-1]]
    deep = [(px * 0.8, (py - rings[-1][0][1]) * 0.8 + rings[-1][0][1], pz - 0.09) for px, py, pz in rings[-1]]
    skin(m, mat, rings + [inner], M, cap1=False)
    skin(m, "g_black", [inner, deep], M, cap0=False)
    out = [(0.0, -0.185), (0.03, -0.178), (0.048, -0.145), (0.051, -0.09), (0.041, -0.02), (0.04, 0.05), (0.03, 0.082), (0.0, 0.092)]
    out = out + [(-a, b) for a, b in out[-2:0:-1]]
    sole = [(0.0, 0.0)]
    skin(m, "g_black", [[(a, b, 0.008 if b < -0.01 else 0.0) for a, b in out], [(a, b, 0.024) for a, b in out]], M)
    for k in range(4):                                                                     # laces
        q = k / 3
        a, b = M @ Vector((-0.02, -0.06 + 0.075 * q, 0.118 + 0.075 * q)), M @ Vector((0.02, -0.06 + 0.075 * q, 0.118 + 0.075 * q))
        m.beam("g_tan", a, b, 0.006)


def sock(m, mat, x, y, z, h, yaw=0.0, band="t_red"):
    """A wool sock pegged by its top edge: flat, its heel bent and its toe hanging."""
    M = Matrix.Translation((x, y, z)) @ RZ(yaw)
    path = [(0.0, 0.0, 0.050), (0.002, -0.14, 0.049), (0.0, -0.40, 0.044), (-0.004, -0.60, 0.043), (0.010, -0.74, 0.050), (0.042, -0.86, 0.050), (0.090, -0.96, 0.045), (0.135, -1.03, 0.038), (0.165, -1.07, 0.020)]
    rings = []
    for k, (px, pz, w) in enumerate(path):
        q0, q1 = path[max(0, k - 1)], path[min(len(path) - 1, k + 1)]
        d = Vector((q1[0] - q0[0], 0, (q1[1] - q0[1]) * h)).normalized()
        s_ = Vector((-d.z, 0, d.x))
        thin = 0.010 + 0.006 * (k > 2)
        rings.append([Vector((px, 0, pz * h)) + s_ * (w * math.cos(2 * math.pi * i / 12)) + Vector((0, thin * math.sin(2 * math.pi * i / 12), 0)) for i in range(12)])
    skin(m, band, rings[:2], M, cap1=False)
    skin(m, mat, rings[1:], M, cap0=False)


def guitar(m, x, y, z, lean, yaw=0.0):
    """A flat-top guitar leaning against a wall behind it (+y): a waisted body with a pale top, dark sides, sound hole, bridge,
    frets and strings. (x, y, z) is the floor under its lower edge."""
    M = Matrix.Translation((x, y, z)) @ RZ(yaw) @ RX(-lean)
    def w(t):                                                                              # half the body's width, t from its foot 0 to its shoulder 1
        b = math.sqrt(max(0.0, 1 - ((t - 0.30) / 0.30) ** 2)) * 0.195 if t < 0.30 else 0.195 - 0.07 * math.sin(min(1.0, (t - 0.30) / 0.28) * math.pi / 2) ** 2
        return b if t < 0.58 else (0.125 + 0.018 * math.sin((t - 0.58) / 0.2 * math.pi / 2) if t < 0.78 else 0.143 * math.sqrt(max(0.0, 1 - ((t - 0.78) / 0.22) ** 2)))
    ts = [0.0, 0.015, 0.05, 0.11, 0.2, 0.3, 0.4, 0.5, 0.58, 0.68, 0.78, 0.87, 0.94, 0.98, 1.0]
    H = 0.49
    right = [(w(t), t * H) for t in ts]
    out = right + [(-a, b) for a, b in right[-2:0:-1]]
    rim = [(a * 1.012, 0, b) for a, b in out]
    skin(m, "t_timber", [[(a, 0.10, b) for a, _, b in rim], [(a, 0.0, b) for a, _, b in rim]], M, cap0=True, cap1=False)
    f = m.bm.faces.new([m.bm.verts.new(M @ Vector((a, -0.001, b))) for a, _, b in rim])
    m._tag([f], "t_veneer")
    def disc(mat, cz, r0, yy, n=24):
        f2 = m.bm.faces.new([m.bm.verts.new(M @ Vector((r0 * math.cos(2 * math.pi * i / n), yy, cz + r0 * math.sin(2 * math.pi * i / n)))) for i in range(n)])
        m._tag([f2], mat)
    disc("t_timber", 0.315, 0.058, -0.0025); disc("g_black", 0.315, 0.047, -0.004)
    def part(mat, c, s_):
        r = bmesh.ops.create_cube(m.bm, size=1.0)
        bmesh.ops.transform(m.bm, matrix=M @ Matrix.Translation(c) @ Matrix.Diagonal((*s_, 1)), verts=r["verts"])
        m._tag({g for v in r["verts"] for g in v.link_faces}, mat)
    part("t_timber", (0, -0.008, 0.15), (0.15, 0.014, 0.028))                                # bridge
    part("t_timber", (0, 0.012, 0.67), (0.052, 0.026, 0.5)); part("g_black", (0, -0.007, 0.64), (0.05, 0.012, 0.56))   # neck and fingerboard
    for k in range(13):
        part("t_galv", (0, -0.0145, 0.92 - 0.5 * (1 - 0.9439 ** (k + 1))), (0.05, 0.003, 0.003))
    part("t_timber", (0, 0.02, 0.985), (0.075, 0.018, 0.14))
    for k in range(3):
        for e in (-1, 1):
            part("g_cream", (e * 0.05, 0.02, 0.945 + k * 0.038), (0.026, 0.01, 0.014))
    for k in range(6):
        part("t_galv", ((k - 2.5) * 0.0075, -0.0185, 0.535), (0.0016, 0.0016, 0.77))


def trunk(B, x, y, F, w=1.0, d=0.46, h=0.47, mat="t_leather", fittings="g_gold"):
    """A flat-topped steamer trunk or footlocker, front toward -y: hide or painted sides in oak slats, metal corners, a latch
    and leather handles."""
    m, box, f, lid = B.m, B.box, y - d / 2, h * 0.78
    box(mat, (x, y, F + lid / 2 + 0.008), (w - 0.02, d - 0.02, lid - 0.012)); box(mat, (x, y, F + (lid + h) / 2), (w, d, h - lid - 0.008))
    for z in (0.03, lid - 0.02, lid + 0.022, h - 0.012):
        box("t_wood", (x, f - 0.002, F + z), (w, 0.014, 0.03))
        for e in (-1, 1):
            box("t_wood", (x + e * (w / 2 - 0.001), y, F + z), (0.016, d + 0.008, 0.03))
    for e in (-0.3, 0.0, 0.3):
        box("t_wood", (x + e * w, y, F + h + 0.003), (0.055, d, 0.014)); box("t_wood", (x + e * w, f + 0.004, F + lid / 2), (0.055, 0.014, lid - 0.06))
    for ex in (-1, 1):
        for z in (0.035, h - 0.02):
            box(fittings, (x + ex * (w / 2 - 0.022), f + 0.012, F + z), (0.066, 0.046, 0.056))
        m.beam("t_leather", (x + ex * (w / 2 + 0.014), y - 0.09, F + lid * 0.7), (x + ex * (w / 2 + 0.014), y + 0.09, F + lid * 0.7), 0.028, 0.014)
    box(fittings, (x, f - 0.012, F + lid), (0.085, 0.012, 0.1)); box("g_black", (x, f - 0.019, F + lid - 0.02), (0.012, 0.004, 0.024))


def blob(m, mat, c, s, rng, jitter=0.18, subdiv=1):
    soft = mat in ("g_leaf", "t_moss", "t_menhir", "t_white", "g_tan", "g_cream", "t_rug_rust", "t_vinegrape", "t_grape")   # leaves, moss, stones, cloth: no facets (B1984)
    if subdiv >= 2:                                                                     # fruit and loaves asked for round
        soft, jitter = True, min(jitter, 0.2)
    elif soft and max(s) > 0.05:                       # 320 triangles only for big shapes; a plant under 25 cm gets 80 (phone frame rate)
        subdiv, jitter = max(subdiv, 2 if max(s) > 0.25 else 1), min(jitter, 0.2)
    r = bmesh.ops.create_icosphere(m.bm, subdivisions=subdiv, radius=1.0)
    for v in r["verts"]:
        k = 1 + rng.uniform(-jitter, jitter)
        v.co = Vector((c[0] + v.co.x * s[0] * k, c[1] + v.co.y * s[1] * k, c[2] + v.co.z * s[2] * k))
    faces = {f for v in r["verts"] for f in v.link_faces}
    if soft:
        for f in faces:
            f.smooth = True
    m._tag(faces, mat)


def weed(m, x, y, rng, h=0.3):
    """Wall-foot weeds: a tuft of grass blades, and now and then the flat leaves of a dock plant."""
    for k in range(8):
        q = rng.uniform(0, 2 * math.pi)
        r_ = rng.uniform(0.05, 0.6) * h
        hh = h * rng.uniform(0.55, 1.0)
        mid = (x + math.cos(q) * r_ * 0.45, y + math.sin(q) * r_ * 0.45, hh * 0.6)
        m.beam("g_leaf", (x + rng.uniform(-0.03, 0.03), y + rng.uniform(-0.03, 0.03), -0.03), mid, 0.016)
        m.beam("g_leaf", mid, (x + math.cos(q) * r_, y + math.sin(q) * r_, hh), 0.009)
    if rng.random() < 0.4:
        for k in range(5):
            q = rng.uniform(0, 2 * math.pi)
            m.box("g_leaf", (x + math.cos(q) * 0.09, y + math.sin(q) * 0.09, 0.07 + rng.uniform(0, 0.05)), (0.2, 0.075, 0.006), rot=(0, -0.5, q))


def shrub(B, spots, x, y, r=0.55, h=0.95):
    """A leafy bush at a wall foot: a small dark core, rooted below the ground line, hidden under two shells of leaf
    sprays; with a box."""
    rng = B.rng
    blob(B.m, "t_vinecore", (x, y, h * 0.22), (r * 0.4, r * 0.4, h * 0.38), rng, 0.15, 2)
    for k in range(70):
        shell = 1.0 if k % 5 else 0.62
        q, f = rng.uniform(0, 2 * math.pi), math.asin(rng.random() ** 0.8)
        d = r * shell * math.cos(f) * rng.uniform(0.8, 1.0)
        spots.append(((x + d * math.cos(q), y + d * math.sin(q), h * shell * (0.12 + 0.86 * math.sin(f)) * rng.uniform(0.9, 1.05)), rng.uniform(0.38, 0.54),
                      max(5.0, 90 - math.degrees(f) * 0.85 + rng.uniform(-15, 15)), q - math.pi / 2 + rng.uniform(-0.4, 0.4)))
    B.col((x, y, h / 2), (r * 1.3, r * 1.3, h))


def creeper(B, spots, axis, pos, out, root, z1, spread=0.35, avoid=(), top=None, dense=20):
    """A creeper up a wall: a woody stem from the ground and a widening fan of leaf sprays lying against the boards.
    axis 'x': the wall is the plane y = pos and root runs along x; axis 'y': the plane x = pos, root along y.
    avoid: (a0, a1, z0, z1) openings to leave clear; top(a): the wall's height there."""
    rng = B.rng
    P = (lambda a, z, off: (a, pos + out * off, z)) if axis == 'x' else (lambda a, z, off: (pos + out * off, a, z))
    yaw = 0.0 if axis == 'x' else math.pi / 2
    B.m.beam("t_timber", P(root, -0.3, 0.05), P(root + rng.uniform(-0.1, 0.1), z1 * 0.45, 0.05), 0.05)
    for e in (-1, 1):
        B.m.beam("t_timber", P(root, z1 * 0.4, 0.05), P(root + e * spread * z1 * 0.5, z1 * 0.8, 0.05), 0.03)
    for _ in range(int(z1 * (0.6 + spread * z1) * dense)):
        z = z1 * math.sqrt(rng.random())
        a = root + rng.uniform(-1, 1) * (0.3 + spread * z)
        if z < 0.2 or (top and z > top(a) - 0.25) or any(a0 - 0.2 < a < a1 + 0.2 and b0 - 0.2 < z < b1 + 0.2 for a0, a1, b0, b1 in avoid):
            continue
        spots.append((P(a, z, rng.uniform(0.05, 0.11)), rng.uniform(0.36, 0.52), rng.uniform(72, 92), yaw + rng.uniform(-0.45, 0.45)))


def bunch(m, c, rng, size=1.0, mat="t_grape", berries=16):
    """A hanging bunch: round berries packed in rings that narrow to one at the tip."""
    n, z = berries, c[2]
    while n > 0:
        k = max(1, round(5 * (n / berries)))
        for j in range(k):
            a = 2 * math.pi * j / k + z * 40
            r = 0.032 * size * (k / 5) * 1.25 if k > 1 else 0.0
            blob(m, mat, (c[0] + r * math.cos(a), c[1] + r * math.sin(a), z + rng.uniform(-0.005, 0.005) * size), (0.021 * size,) * 3, rng, 0.05)
        n -= k
        z -= 0.031 * size


class Build:
    """A building in progress: its mesh, its collider boxes and the pieces every room shares."""

    def __init__(self, G, name):
        self.G, self.m, self.cols = G, G["Mesh"](name), []
        self.kegs = G["Mesh"](name + "_Barrels")         # barrels on their own: open round shells that need no inside
        self.rng = random.Random(name)
        self.prints = 0                                  # pictures hung so far

    def solid(self, mat, c, s, rot=(0, 0, 0)):
        self.m.box(mat, c, s, rot=rot)
        self.cols.append((*c, *s))

    def box(self, mat, c, s, rot=(0, 0, 0)):
        self.m.box(mat, c, s, rot=rot)

    def col(self, c, s):
        self.cols.append((*c, *s))

    # ---- the shell
    def wall(self, axis, pos, a0, a1, z0, z1, t, outer, inner, out, openings=(), base=None, trim="t_trim", shutters=None):
        """A wall along x (axis 'x', at y = pos) or y (axis 'y', at x = pos). out: which way is outdoors (+1, -1).
        openings: (center, width, bottom, top, kind) with kind 'window' (a clear pane in a cased frame) or 'door'.
        base: (material, height) of a stone skirt outside."""
        def at(a, off, z):
            return (a, pos + off, z) if axis == "x" else (pos + off, a, z)

        def size(la, lt, lz):
            return (la, lt, lz) if axis == "x" else (lt, la, lz)

        def piece(b0, b1, y0, y1, collide=True):
            if b1 - b0 < 0.01 or y1 - y0 < 0.01:
                return
            c, s = (b0 + b1) / 2, b1 - b0
            self.box(outer, at(c, 0, (y0 + y1) / 2), size(s, t, y1 - y0))
            self.box(inner, at(c, -out * (t / 2 + 0.006), (y0 + y1) / 2), size(s, 0.012, y1 - y0))
            if collide:
                self.col(at(c, 0, (y0 + y1) / 2), size(s, t, y1 - y0))
            if base and y0 < base[1]:
                top = min(y1, base[1])
                self.box(base[0], at(c, out * (t / 2 + 0.03), (y0 - 0.3 + top) / 2), size(s, 0.08, top - y0 + 0.3))
                if top == base[1]:
                    self.box("t_trim" if trim == "t_trim" else trim, at(c, out * (t / 2 + 0.05), top + 0.02), size(s, 0.12, 0.05))

        cur = a0
        for c, w, zb, zt, kind in sorted(openings):
            piece(cur, c - w / 2, z0, z1)
            piece(c - w / 2, c + w / 2, z0, zb, collide=False)
            piece(c - w / 2, c + w / 2, zt, z1)
            cur = c + w / 2
            h, zc = zt - zb, (zb + zt) / 2
            for side in (out, -out):                                                   # casings outside and in
                o = side * (t / 2 + 0.025)
                for e in (-1, 1):
                    self.box(trim, at(c + e * (w / 2 + 0.05), o, zc), size(0.12, 0.05, h + (0.0 if kind == "door" else 0.02)))
                self.box(trim, at(c, o, zt + 0.07), size(w + 0.3, 0.06, 0.15))
            for e in (-1, 1):                                                          # the reveal through the wall
                self.box(trim, at(c + e * (w / 2 - 0.012), 0, zc), size(0.024, t + 0.02, h))
            self.box(trim, at(c, 0, zt - 0.012), size(w, t + 0.02, 0.024))
            if kind == "window":
                self.col(at(c, 0, (z0 + zt) / 2), size(w, t, zt - z0))
                self.box("t_pane", at(c, 0, zc), size(w - 0.05, 0.016, h - 0.03))
                self.box(trim, at(c, out * 0.02, zb + h * 0.52), size(w, 0.05, 0.05))
                n = max(1, round(w / 0.55) - 1)
                for k in range(n):
                    self.box(trim, at(c - w / 2 + w * (k + 1) / (n + 1), 0, zc), size(0.035, 0.045, h))
                self.box(trim, at(c, out * (t / 2 + 0.07), zb - 0.04), size(w + 0.34, 0.2, 0.07))
                self.box(trim, at(c, -out * (t / 2 + 0.06), zb - 0.03), size(w + 0.26, 0.16, 0.05))
                if shutters:
                    for e in (-1, 1):
                        sc = c + e * (w / 2 + 0.36)
                        self.box(shutters, at(sc, out * (t / 2 + 0.03), zc), size(0.46, 0.04, h + 0.08))
                        for q in (-0.26, 0.26):
                            self.box(shutters, at(sc, out * (t / 2 + 0.055), zc + q * h), size(0.34, 0.03, h * 0.4))
        piece(cur, a1, z0, z1)

    def roof_x(self, mat, wallmat, W, D, eave, rise, over=0.55, gable=0.4, t=0.14, cy=0.0, wall_t=0.2):
        """A pitched roof with its ridge along x, gable walls under it, fascia boards and a ridge cap."""
        hd = D / 2
        a = math.atan2(rise, hd)
        L = (hd + over) / math.cos(a)
        for s in (-1, 1):
            self.box(mat, (0, cy + s * (hd + over) / 2, eave + rise / 2 - over * math.tan(a) / 2 + t / 2 / math.cos(a)), (W + 2 * gable, L, t), rot=(-s * a, 0, 0))
            ez = eave - over * math.tan(a)
            self.box("t_trim", (0, cy + s * (hd + over - 0.02), ez + 0.02), (W + 2 * gable, 0.05, 0.2))
            for g in (-1, 1):                                                          # barge boards up the gable
                self.box("t_trim", (g * (W / 2 + gable - 0.02), cy + s * (hd + over) / 2, eave + rise / 2 - over * math.tan(a) / 2 - 0.03),
                         (0.05, L, 0.2), rot=(-s * a, 0, 0))
        self.box(mat, (0, cy, eave + rise + t + 0.02), (W + 2 * gable + 0.04, 0.3, 0.09))
        # (B1984, fourth pass) gutters under both eaves on iron brackets, downspouts at the back corners with a
        # splash stone; a tin roof gets standing seams, a few rusty sheets and a row of nail heads
        ez = eave - over * math.tan(a)
        for s in (-1, 1):
            gy = cy + s * (hd + over + 0.05)
            self.box("t_iron", (0, gy, ez - 0.03), (W + 2 * gable - 0.1, 0.12, 0.022))
            self.box("t_iron", (0, gy + s * 0.06, ez + 0.02), (W + 2 * gable - 0.1, 0.02, 0.1))
            for k in range(int(W // 1.5) + 1):
                self.box("t_iron", (-W / 2 + 0.3 + k * 1.5, gy - s * 0.03, ez - 0.05), (0.03, 0.16, 0.03))
        for g in (-1, 1):
            dx, wy = g * (W / 2 + 0.07), cy + hd + 0.07
            self.m.beam("t_iron", (dx, cy + hd + over + 0.05, ez - 0.05), (dx, wy, ez - 0.55), 0.075)
            self.box("t_iron", (dx, wy, (ez - 0.55 + 0.3) / 2), (0.075, 0.075, ez - 0.85))
            self.m.beam("t_iron", (dx, wy, 0.32), (dx, wy + 0.22, 0.12), 0.075)
            for bz in (0.9, ez - 1.0):
                self.box("t_iron", (dx, wy - 0.02, bz), (0.12, 0.05, 0.03))
            self.box("t_stone", (dx, wy + 0.42, -0.02), (0.34, 0.5, 0.1))
        if mat.startswith("t_corr"):
            n = int((W + 2 * gable) // 0.62)
            for s in (-1, 1):
                for k in range(n + 1):
                    x = -(W / 2 + gable) + 0.05 + k * (W + 2 * gable - 0.1) / n
                    self.box(mat, (x, cy + s * (hd + over) / 2, eave + rise / 2 - over * math.tan(a) / 2 + t / 2 / math.cos(a) + 0.035 / math.cos(a)), (0.035, L - 0.02, 0.05), rot=(-s * a, 0, 0))
                for k in range(2):
                    u = self.rng.uniform(0.15, 0.85)
                    x = -(W / 2 + gable) + 0.05 + (self.rng.randrange(n) + 0.5) * (W + 2 * gable - 0.1) / n
                    yy = cy + s * (hd + over) * u
                    zz = eave + rise - (hd + over) * u * math.tan(a) + (t + 0.012) / math.cos(a)
                    self.box("t_wood_old", (x, yy, zz), ((W + 2 * gable - 0.1) / n - 0.05, self.rng.uniform(0.4, 0.8), 0.006), rot=(-s * a, 0, 0))
        for g in (-1, 1):
            x = g * (W / 2 - wall_t / 2)
            self.m.prism(wallmat, [(cy - hd + 0.01, eave), (cy + hd - 0.01, eave), (cy, eave + rise * 0.99)], 'x', x - wall_t / 2, x + wall_t / 2)

    def shed_roof(self, mat, x, y0, y1, z0, z1, w, t=0.07):
        """A lean-to slab over x +- w/2 from (y0, z0) to (y1, z1)."""
        a = math.atan2(z1 - z0, y1 - y0)
        self.box(mat, (x, (y0 + y1) / 2, (z0 + z1) / 2), (w, math.hypot(y1 - y0, z1 - z0), t), rot=(a, 0, 0))

    def porch(self, x0, x1, yf, depth, F, zr, roof, posts, rail_gaps=(), rail=True):
        """A boarded porch in front of the wall at y = yf: deck, one step, posts, beam and a lean-to roof."""
        w, cx, y1 = x1 - x0, (x0 + x1) / 2, yf - depth
        self.solid("t_wood_old", (cx, yf - depth / 2, F / 2 - 0.08), (w, depth, F + 0.16 - 0.005))
        for k in range(int(depth / 0.16)):                                             # board joints
            self.box("t_timber", (cx, yf - 0.16 * (k + 0.5), F - 0.001), (w, 0.012, 0.008))
        for x in posts:
            self.solid("t_trim", (x, y1 + 0.12, (F + zr) / 2), (0.14, 0.14, zr - F))
            self.box("t_trim", (x, y1 + 0.12, F + 0.09), (0.2, 0.2, 0.18))
            for e in (-1, 1):
                self.m.beam("t_trim", (x, y1 + 0.12, zr - 0.45), (x + e * 0.36, y1 + 0.12, zr - 0.06), 0.07)
        self.box("t_trim", (cx, y1 + 0.12, zr + 0.08), (w, 0.14, 0.18))
        if roof:
            self.shed_roof(roof, cx, y1 - 0.25, yf + 0.02, zr + 0.14, zr + 0.14 + 0.24 * (depth + 0.27), w + 0.4)
        if rail:
            for a, b in zip(posts, posts[1:]):
                if any(a < g < b for g in rail_gaps):
                    continue
                for z in (F + 0.18, F + 0.88):
                    self.box("t_trim", ((a + b) / 2, y1 + 0.12, z), (b - a, 0.06, 0.07))
                n = int((b - a) / 0.16)
                for k in range(1, n):
                    self.box("t_trim", (a + (b - a) * k / n, y1 + 0.12, F + 0.53), (0.035, 0.035, 0.68))
                self.col(((a + b) / 2, y1 + 0.12, F + 0.46), (b - a, 0.1, 0.92))

    def chimney(self, x, y, z1, mat="t_stone", s=0.85, z0=-0.2):
        self.box(mat, (x, y, (z0 + z1) / 2), (s, s, z1 - z0))
        self.box(mat, (x, y, z1 + 0.07), (s + 0.16, s + 0.16, 0.16))
        self.m.cyl("g_clay", (x, y, z1 + 0.15), 0.16, 0.34, sides=12, r1=0.13)

    # ---- furniture
    def table(self, x, y, F, w, d, h=0.76, top="t_wood", leg="t_wood_old", collide=True):
        self.box(top, (x, y, F + h - 0.025), (w, d, 0.05))
        self.box(leg, (x, y, F + h - 0.1), (w - 0.16, d - 0.16, 0.1))
        for sx in (-1, 1):
            for sy in (-1, 1):
                self.box(leg, (x + sx * (w / 2 - 0.08), y + sy * (d / 2 - 0.08), F + (h - 0.05) / 2), (0.08, 0.08, h - 0.05))
        if collide:
            self.col((x, y, F + h / 2), (w, d, h))

    def chair(self, x, y, F, fx, fy, mat="t_wood_old"):
        a = math.atan2(fy, fx) + math.pi / 2                                           # its front along (fx, fy)
        M = Matrix.Rotation(a, 4, 'Z')
        def p(lx, ly, z):
            v = M @ Vector((lx, ly, 0))
            return (x + v.x, y + v.y, F + z)
        r = (0, 0, a)
        self.box("t_wood", p(0, 0, 0.45), (0.44, 0.43, 0.035), rot=r)
        for sx in (-0.18, 0.18):
            self.box(mat, p(sx, -0.17, 0.22), (0.045, 0.045, 0.44), rot=r)
            self.box(mat, p(sx, 0.19, 0.48), (0.045, 0.045, 0.96), rot=r)
        for z in (0.62, 0.76, 0.9):
            self.box(mat, p(0, 0.19, z), (0.36, 0.022, 0.085), rot=r)
        self.box(mat, p(0, 0, 0.2), (0.36, 0.03, 0.03), rot=r)
        self.G["seat_at"](x, y, F + 0.467, fx, fy, 0.44, 0.42, 0.467)

    def bench(self, x0, y0, x1, y1, F, fx, fy, back=False, mat="t_wood", d=0.38, leg="t_wood_old"):
        """A plank bench between two points (along x or y), sitters facing (fx, fy)."""
        cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
        L = abs(x1 - x0) + abs(y1 - y0)
        al = abs(x1 - x0) > abs(y1 - y0)
        S = lambda a, b, z: (a, b, z) if al else (b, a, z)
        self.box(mat, (cx, cy, F + 0.44), S(L, d, 0.05))
        n = max(2, round(L / 1.1) + 1)
        for k in range(n):
            t = 0.08 + (1 - 0.16) * k / (n - 1)
            self.box(leg, (x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, F + 0.21), S(0.06, d - 0.06, 0.42))
        if back:
            for z in (0.64, 0.8):
                self.box(mat, (cx - fx * (d / 2 + 0.02), cy - fy * (d / 2 + 0.02), F + z), S(L, 0.03, 0.11))
            for t in (0.03, 0.97):
                self.box(leg, (x0 + (x1 - x0) * t - fx * (d / 2 + 0.05), y0 + (y1 - y0) * t - fy * (d / 2 + 0.05), F + 0.44), S(0.05, 0.05, 0.88))
        self.col((cx, cy, F + 0.23), S(L, d, 0.46))
        self.G["seats_along"](x0, y0, x1, y1, F + 0.467, fx, fy, d, 0.467, back=back, each=0.62)

    def stool(self, x, y, F, h=0.68, fx=0, fy=1):
        self.m.cyl("t_wood", (x, y, F + h - 0.05), 0.18, 0.05, sides=14)
        for k in range(3):
            q = math.radians(90 + k * 120)
            self.m.beam("t_wood_old", (x + 0.2 * math.cos(q), y + 0.2 * math.sin(q), F), (x + 0.1 * math.cos(q), y + 0.1 * math.sin(q), F + h - 0.05), 0.035)
        self.G["seat_at"](x, y, F + h, fx, fy, 0.36, 0.36, h, back=False)

    def barrel(self, base, rot=None, L=0.92, r=0.29, R=0.355, wood="t_wood", sides=20):
        """An oak barrel from its lower head at `base` along +Z (turned by rot): bulging staves, six iron hoops."""
        rot = rot or Matrix.Identity(4)
        off = lambda z: rot @ Matrix.Translation((0, 0, z))
        from ridge_art import keg
        q = Vector(base)
        keg(self.kegs, base, rot, L, r, R, wood=wood, head="t_wood_old" if wood == "t_wood" else "t_wood", sides=sides, k=(q.x * 3.7 + q.y * 1.9 + q.z * 5.3) % 2)
        M = off(L * 0.5)
        p = Vector(base) + (M @ Vector((0, 0, 0)))
        return p

    def lying_barrel(self, x, y, z, toward, **k):
        """A barrel on its side, its axis along x, the head at x facing `toward` (+1 or -1); z is its middle height."""
        self.barrel((x, y, z), RY(-90 * toward), **k)
        self.m.cyl("t_wood", (x - toward * 0.46, y, z + 0.345), 0.035, 0.03, sides=8)      # the bung on top

    def crate(self, x, y, z, w=0.6, d=0.42, h=0.3, yaw=0.0, grapes=True, mat="t_wood", fine=False):
        """A slatted crate, full of grapes or empty. fine: whole bunches on top and berries 4 cm across, for the crates a player
        picks into and the cart; the ones that only stand about a room have bigger berries and a third of the triangles."""
        M = Matrix.Rotation(yaw, 4, 'Z')
        def p(lx, ly, lz):
            v = M @ Vector((lx, ly, 0))
            return (x + v.x, y + v.y, z + lz)
        r = (0, 0, yaw)
        self.box("t_wood_old", p(0, 0, 0.012), (w - 0.02, d - 0.02, 0.024), rot=r)
        for k in range(3):
            zc = 0.055 + k * (h - 0.09) / 2
            for s in (-1, 1):
                self.box(mat, p(0, s * (d / 2 - 0.01), zc), (w, 0.018, 0.075), rot=r)
                self.box(mat, p(s * (w / 2 - 0.01), 0, zc), (0.018, d - 0.04, 0.075), rot=r)
        for sx in (-1, 1):
            for sy in (-1, 1):
                self.box("t_wood_old", p(sx * (w / 2 - 0.035), sy * (d / 2 - 0.035), h / 2), (0.035, 0.035, h), rot=r)
        for s in (-1, 1):                                                                  # a grip cleat on each end
            self.box("t_wood_old", p(s * (w / 2 + 0.006), 0, h - 0.075), (0.02, d * 0.5, 0.04), rot=r)
        if grapes:
            rng = random.Random(f"{x:.2f} {y:.2f} {z:.2f}")                                  # its own dice, so a fuller crate moves nothing else
            # Whole bunches lying in a heap (build 3757: big loose beads and smooth green ovals, which read as plums and
            # limes): each is an arched cluster of berries 3 cm across that narrows to its tip, with its stem, and two or
            # three real vine leaves lie on top
            self.box("t_vinegrape", p(0, 0, h - 0.10), (w - 0.06, d - 0.06, 0.05), rot=r)
            def berry(lx, ly, z, s_):
                """One berry; the faces that look down are left out, nobody can see them."""
                before = set(self.m.bm.faces)
                blob(self.m, "t_vinegrape", p(lx, ly, z), (s_, s_, s_), rng, 0.04, 0)
                under = [f for f in self.m.bm.faces if f not in before and f.calc_center_median().z < z_of(z) - s_ * 0.35]
                bmesh.ops.delete(self.m.bm, geom=under, context='FACES')
            z_of = lambda lz: z + lz
            def heap(lx, ly):
                return h - 0.072 + 0.05 * (1 - (2 * lx / w) ** 2) * (1 - (2 * ly / d) ** 2)
            gap = 0.034 if fine else 0.045
            nx, ny = int((w - 0.09) / gap), int((d - 0.09) / gap)                      # the full crate: berries side by side
            for i in range(nx + 1):
                for j in range(ny + 1):
                    lx = -w / 2 + 0.045 + (w - 0.09) * (i + 0.5 * (j % 2)) / (nx + 0.5) + rng.uniform(-0.005, 0.005)
                    ly = -d / 2 + 0.045 + (d - 0.09) * j / ny + rng.uniform(-0.005, 0.005)
                    berry(lx, ly, heap(lx, ly) + rng.uniform(-0.006, 0.008), rng.uniform(0.5, 0.6) * gap)
            for k, (fx, fy) in enumerate(((-0.26, -0.2), (0.12, -0.22), (0.27, 0.14), (-0.12, 0.2)) if fine else ()):     # whole bunches on top
                bx, by = fx * w, fy * d
                lift = heap(bx, by) + 0.012
                a = rng.uniform(-0.6, 0.6) + (math.pi if k % 2 else 0.0)
                for row in range(7):
                    t = row / 6.0                                                          # 0 at the stem, 1 at the tip
                    wide = 0.046 * (1 - t) ** 0.55 * (0.75 + 0.25 * min(1.0, t * 5)) + 0.004
                    n = max(1, round(wide / 0.0125))
                    for j in range(n):
                        q = math.pi * (j + 0.5) / n                                        # the upper half only; the rest is hidden
                        u_, v_ = -0.08 + 0.16 * t + rng.uniform(-0.005, 0.005), wide * math.cos(q)
                        lx, ly = bx + u_ * math.cos(a) - v_ * math.sin(a), by + u_ * math.sin(a) + v_ * math.cos(a)
                        if abs(lx) > w / 2 - 0.035 or abs(ly) > d / 2 - 0.035:
                            continue                                                       # inside the boards
                        s_ = rng.uniform(0.0145, 0.0175)
                        berry(lx, ly, lift + wide * 0.8 * math.sin(q), s_)
                ex, ey = bx - 0.08 * math.cos(a), by - 0.08 * math.sin(a)
                self.m.beam("t_wood_old", p(ex, ey, lift + 0.03), p(ex - 0.022 * math.cos(a), ey - 0.022 * math.sin(a), lift + 0.055), 0.006)
            for k in range(3):
                self.vine_leaf(p(rng.uniform(-w / 3.2, w / 3.2), rng.uniform(-d / 3.6, d / 3.6), h + 0.012), rng.uniform(0.05, 0.062), rng.uniform(0, 6.283))

    def vine_leaf(self, c, size, yaw):
        """One vine leaf lying loose: five pointed lobes, folded a little along its middle, seen from both sides."""
        rim = ((-1.57, 0.3), (-1.15, 0.82), (-0.75, 0.74), (-0.15, 1.0), (0.35, 0.78), (0.85, 1.02), (1.25, 0.8), (1.57, 1.18))
        rim += tuple((math.pi - a, k) for a, k in rim[-2:0:-1])
        tilt = self.rng.uniform(-0.25, 0.25)
        def at(a, k):
            x, y = math.cos(a) * k * size, math.sin(a) * k * size
            z = abs(x) * 0.3 - 0.12 * (x * x + y * y) / size + y * tilt
            return Vector((c[0] + x * math.cos(yaw) - y * math.sin(yaw), c[1] + x * math.sin(yaw) + y * math.cos(yaw), c[2] + z))
        pts, slot = [at(a, k) for a, k in rim], self.m.slot("g_leaf")
        for side in (1, -1):
            for k in range(len(pts)):
                tri = [at(0, 0), pts[k], pts[(k + 1) % len(pts)]][::side]
                if side < 0:
                    tri = [v - Vector((0, 0, 0.0015)) for v in tri]
                self.m.bm.faces.new([self.m.bm.verts.new(v) for v in tri]).material_index = slot

    def pendant(self, x, y, ztop, zlamp, shade="t_green"):
        self.box("t_iron", (x, y, (ztop + zlamp + 0.2) / 2), (0.015, 0.015, ztop - zlamp - 0.2))
        self.m.cyl(shade, (x, y, zlamp + 0.04), 0.27, 0.17, sides=20, r1=0.06)
        self.m.cyl("lamp_bulb", (x, y, zlamp + 0.03), 0.24, 0.008, sides=20)
        self.m.cyl("t_iron", (x, y, zlamp + 0.2), 0.04, 0.05, sides=8)

    def wall_lantern(self, x, y, z, ox, oy):
        """An iron lantern on a bracket, standing off a wall by (ox, oy)."""
        self.m.beam("t_iron", (x, y, z + 0.18), (x + ox, y + oy, z + 0.2), 0.025)
        cx, cy = x + ox, y + oy
        self.m.cyl("t_iron", (cx, cy, z + 0.1), 0.1, 0.09, sides=8, r1=0.02)
        self.m.cyl("lamp_bulb", (cx, cy, z - 0.08), 0.055, 0.18, sides=8)
        self.m.cyl("t_iron", (cx, cy, z - 0.11), 0.08, 0.03, sides=8)
        for k in range(4):
            q = math.radians(45 + 90 * k)
            self.box("t_iron", (cx + 0.07 * math.cos(q), cy + 0.07 * math.sin(q), z), (0.012, 0.012, 0.2))

    def stove(self, x, y, F, ztop):
        self.box("t_brick", (x, y, F + 0.03), (1.0, 1.0, 0.06))
        self.m.cyl("t_iron", (x, y, F + 0.2), 0.27, 0.66, sides=16)
        self.m.cyl("t_iron", (x, y, F + 0.86), 0.3, 0.05, sides=16)
        self.box("g_ember", (x, y - 0.272, F + 0.45), (0.2, 0.01, 0.1))
        self.box("t_iron", (x, y - 0.27, F + 0.47), (0.28, 0.03, 0.22))
        self.m.cyl("t_iron", (x, y, F + 0.9), 0.075, ztop - F - 0.9, sides=10)
        for lx in (-0.17, 0.17):
            for ly in (-0.17, 0.17):
                self.box("t_iron", (x + lx, y + ly, F + 0.13), (0.045, 0.045, 0.16))
        self.m.cyl("t_blue", (x + 0.08, y + 0.05, F + 0.91), 0.1, 0.12, sides=12, r1=0.08)    # a kettle
        self.col((x, y, F + 0.55), (0.62, 0.62, 1.1))

    def hearth(self, x, y, F, ztop, fy=-1, w=1.9, d=0.6, mat="t_stone"):
        """A stone fireplace against a back wall at y, facing fy, its breast up to the ceiling."""
        cy = y + fy * d / 2
        for s in (-1, 1):
            self.solid(mat, (x + s * (w / 2 - 0.25), cy, F + 0.55), (0.5, d, 1.1))
        self.solid(mat, (x, cy, (F + 1.1 + ztop) / 2), (w, d, ztop - F - 1.1))
        self.box("c_dark", (x, y + fy * 0.04, F + 0.55), (w - 1.0, 0.04, 1.1))
        self.box(mat, (x, cy + fy * 0.35, F + 0.02), (w + 0.2, d + 0.7, 0.05))
        self.box("t_timber", (x, cy + fy * (d / 2 + 0.05), F + 1.28), (w + 0.3, 0.3, 0.12))
        for k, (a, o) in enumerate(((0.3, 0.0), (-0.25, 0.08), (0.05, -0.08))):
            self.m.cyl("t_timber", (x - 0.28, cy + o, F + 0.1 + 0.09 * (k == 2)), 0.06, 0.56, sides=8, rot=RY(90) @ RX(a * 20))
        self.box("g_embers", (x, cy, F + 0.06), (0.6, 0.35, 0.04))
        for sx in (-0.6, 0.6):
            self.m.cyl("g_gold", (x + sx, cy + fy * (d / 2 + 0.05), F + 1.34), 0.035, 0.2, sides=10, r1=0.02)
            self.m.cyl("t_white", (x + sx, cy + fy * (d / 2 + 0.05), F + 1.54), 0.015, 0.12, sides=8)

    def rug(self, x, y, F, w, d, mat="t_rug_rust", edge="g_cream"):
        self.box(edge, (x, y, F + 0.008), (w, d, 0.012))
        self.box(mat, (x, y, F + 0.010), (w - 0.06, d - 0.06, 0.012))
        self.box(edge, (x, y, F + 0.0115), (w - 0.22, d - 0.22, 0.012))
        self.box(mat, (x, y, F + 0.013), (w - 0.27, d - 0.27, 0.012))

    def shelf(self, x, y, F, w, h, fy, levels, fill, d=0.32):
        """A wall shelf unit along x against y, open toward fy; fill(x, y, z, level, k) puts one thing on a board."""
        cy = y + fy * d / 2
        for s in (-1, 0, 1):
            self.box("t_wood_old", (x + s * (w / 2 - 0.02), cy, F + h / 2), (0.04, d, h))
        self.box("t_wood_old", (x, y + fy * 0.01, F + h / 2), (w, 0.02, h))
        for i in range(levels):
            z = F + 0.12 + (h - 0.16) * i / (levels - 1)
            self.box("t_wood", (x, cy, z), (w, d, 0.03))
            if i == levels - 1:
                break
            n = int(w / 0.2)
            for k in range(n):
                px = x - w / 2 + (k + 0.5) * w / n
                if abs(px - x) > 0.05:
                    fill(px, cy, z + 0.015, i, k)
        self.col((x, cy, F + h / 2), (w, d, h))

    def bottle(self, x, y, z, mat="t_grape", s=1.0):
        r = lambda q: q * s
        for z0, z1, r0, r1 in ((0.0, 0.17, 0.038, 0.038), (0.17, 0.205, 0.038, 0.027), (0.205, 0.225, 0.027, 0.0145), (0.225, 0.28, 0.0145, 0.0135)):
            self.m.cyl(mat, (x, y, z + r(z0)), r(r0), r(z1 - z0), sides=12, r1=r(r1), cap=False)
        self.m.cyl("t_red" if mat == "t_grape" else "t_iron", (x, y, z + r(0.245)), r(0.0155), r(0.042), sides=12)      # the foil over its cork
        self.m.cyl("g_cream", (x, y, z + r(0.055)), r(0.0387), r(0.085), sides=12, cap=False)
        self.m.cyl("g_gold", (x, y, z + r(0.066)), r(0.0389), r(0.006), sides=12, cap=False)

    def jar(self, x, y, z, mat, lid="t_red"):
        self.m.cyl(mat, (x, y, z), 0.044, 0.085, sides=14, cap=False)
        self.m.cyl(mat, (x, y, z + 0.085), 0.044, 0.015, sides=14, r1=0.036, cap=False)
        self.m.cyl("g_cream", (x, y, z + 0.022), 0.0447, 0.042, sides=14, cap=False)      # its paper label
        self.m.cyl(lid, (x, y, z + 0.098), 0.040, 0.016, sides=14)

    def flowers(self, x0, x1, y, z, depth=0.22, mats=("t_red", "t_petal", "t_white")):
        n = max(3, int(abs(x1 - x0) / 0.14))
        for k in range(n):
            x = x0 + (x1 - x0) * (k + 0.5) / n
            for j in range(9):                                                       # a tuft of leaves, not a green lump (build 3737)
                q, d = self.rng.uniform(0, 6.283), self.rng.uniform(0.02, 0.1)
                self.box("g_leaf", (x + d * math.cos(q), y + self.rng.uniform(-0.45, 0.45) * depth, z + self.rng.uniform(0.03, 0.14)), (0.15, 0.07, 0.005),
                         rot=(self.rng.uniform(-0.5, 0.5), self.rng.uniform(-0.7, -0.2), q))
            for j in range(4):                                                       # flat open flowers on the leaves, not colored balls (build 3729)
                fx, fy, fz = x + self.rng.uniform(-0.07, 0.07), y + self.rng.uniform(-0.45, 0.45) * depth, z + self.rng.uniform(0.13, 0.19)
                self.m.cyl(self.rng.choice(mats), (fx, fy, fz), self.rng.uniform(0.022, 0.034), 0.006, sides=7)
                self.m.cyl("g_gold", (fx, fy, fz + 0.005), 0.007, 0.004, sides=5)

    def window_box(self, x, y, z, w, oy):
        self.box("t_wood", (x, y + oy * 0.13, z), (w, 0.24, 0.2))
        self.box("g_soil", (x, y + oy * 0.13, z + 0.095), (w - 0.05, 0.19, 0.02))
        self.flowers(x - w / 2 + 0.05, x + w / 2 - 0.05, y + oy * 0.13, z + 0.1)

    def curtains(self, axis, pos, c, w, z0, z1, inn, mat="t_rug_blue"):
        """A rod and two drawn-back curtains inside a window. axis 'x': the wall runs along x at y = pos."""
        P = (lambda a, off, z: (a, pos + inn * off, z)) if axis == "x" else (lambda a, off, z: (pos + inn * off, a, z))
        S = (lambda la, lt, lz: (la, lt, lz)) if axis == "x" else (lambda la, lt, lz: (lt, la, lz))
        self.box("t_iron", P(c, 0.07, z1 + 0.14), S(w + 0.5, 0.025, 0.025))
        for e in (-1, 1):
            self.box("t_iron", P(c + e * (w / 2 + 0.25), 0.07, z1 + 0.14), S(0.05, 0.05, 0.05))
            top, drop, tie = z1 + 0.15, z1 - z0 + 0.24, 0.62                             # cloth in folds, gathered at the tie, falling free below it
            def hang(u, v, e=e):
                g = math.exp(-((v - tie) / 0.20) ** 2)
                wide = 0.36 * (1 - 0.42 * g) * (1 + 0.10 * max(0.0, v - tie))
                a = c + e * (w / 2 + 0.17 - wide * u - 0.03 * g)
                fold = math.sin(u * math.tau * 4.2 + 0.8 * math.sin(v * 2.6 + e))
                return P(a, 0.07 + (0.013 + 0.010 * v) * (1 - 0.45 * g) * fold, top - drop * v)
            self.G["_cloth"](self.m, [mat], hang, 22, 8, thick=0.008)
            zt = top - drop * tie
            self.G["_tube"](self.m, "t_rope", [P(c + e * (w / 2 + 0.14) - e * 0.11 * (1 - math.cos(t)), 0.07 + 0.045 * math.sin(t), zt - 0.02 * math.sin(t / 2)) for t in [math.pi * k / 6 for k in range(7)]], 0.011, sides=6)

    def quilt(self, x, y0, y1, half, z, drop, mats, seed=0):
        """A quilt over a bed that runs along y: bands of cloth, hanging down both sides in soft folds."""
        from mathutils import noise
        def at(u, v):
            yy, q = y1 + (y0 - y1) * u, (v - 0.5) * 2 * (half + drop)
            over = max(0.0, abs(q) - half)
            sg = 1 if q > 0 else -1
            n_ = noise.noise(Vector((q * 3.1, yy * 2.7, seed * 3.3 + z)))
            if over <= 0:
                return (x + q, yy, z + 0.016 * n_ - 0.035 * (abs(q) / half) ** 6)
            return (x + sg * (half + 0.014 + 0.018 * math.sin(yy * 15 + seed) * over / drop), yy, z - 0.03 - over + 0.012 * math.sin(yy * 6 + seed) * over / drop)
        self.G["_cloth"](self.m, mats, at, 2, 16, thick=0.014)

    def trimmed(self, x0, x1, y0, y1, F, dado=0.0, door=None, mat="t_trim"):
        """Baseboards round a room (and a paneled dado with a cap rail when dado > 0); door = (x, width) on the y0 wall."""
        runs = [("x", y1, x0, x1, -1), ("y", x0, y0, y1, 1), ("y", x1, y0, y1, -1)]
        if door:
            runs += [("x", y0, x0, door[0] - door[1] / 2 - 0.06, 1), ("x", y0, door[0] + door[1] / 2 + 0.06, x1, 1)]
        else:
            runs.append(("x", y0, x0, x1, 1))
        for axis, pos, a0, a1, inn in runs:
            mid, L = (a0 + a1) / 2, a1 - a0
            P = (lambda a, off, z: (a, pos + inn * off, z)) if axis == "x" else (lambda a, off, z: (pos + inn * off, a, z))
            S = (lambda la, lt, lz: (la, lt, lz)) if axis == "x" else (lambda la, lt, lz: (lt, la, lz))
            self.box(mat, P(mid, 0.02, F + 0.07), S(L, 0.034, 0.14))
            if dado:
                self.box(mat, P(mid, 0.014, F + dado / 2), S(L, 0.02, dado))
                self.box(mat, P(mid, 0.02, F + dado), S(L, 0.04, 0.05))
                n = max(1, int(L / 0.62))
                for k in range(n + 1):
                    self.box(mat, P(a0 + L * k / n, 0.03, F + dado / 2 + 0.05), S(0.07, 0.014, dado - 0.2))

    def picture(self, axis, pos, c, z, inn, w=0.6, h=0.45, art="g_leaf", sky="t_wall_blue"):
        P = (lambda a, off, zz: (a, pos + inn * off, zz)) if axis == "x" else (lambda a, off, zz: (pos + inn * off, a, zz))
        S = (lambda la, lt, lz: (la, lt, lz)) if axis == "x" else (lambda la, lt, lz: (lt, la, lz))
        self.box("t_timber", P(c, 0.015, z), S(w + 0.1, 0.03, h + 0.1))
        tile = (0, 4, 2, 9, 1, 11, 8, 10, 3)[self.prints % 9]                          # a painting of the ranch or its country (make_art_atlas.py)
        self.prints += 1
        k = w / h
        a, b = (1.0, 1.0 / k) if k >= 1 else (k, 1.0)
        row, col = divmod(tile, 4)
        u0, v0 = (col + 0.5 - 0.492 * a) / 4, (3 - row + 0.5 - 0.492 * b) / 4
        self.printed("t_art", P(c, 0.034, z), S(w, 0.012, h), (0, inn) if axis == "x" else (inn, 0), (u0, v0, u0 + 0.246 * a, v0 + 0.246 * b), (0.9, 0.1))

    def printed(self, mat, c, s, out, uv, edge):
        """A box whose face toward `out` shows one part (u0, v0, u1, v1) of a printed sheet; its other faces take one spot of it."""
        m, (hx, hy, hz) = self.m, (s[0] / 2, s[1] / 2, s[2] / 2)
        V = {(x, y, z): m.bm.verts.new((c[0] + x * hx, c[1] + y * hy, c[2] + z * hz)) for x in (-1, 1) for y in (-1, 1) for z in (-1, 1)}
        fs = set()
        for ax in range(3):
            for sg in (-1, 1):
                o1, o2 = (ax + 1) % 3, (ax + 2) % 3
                key = lambda p, q: tuple(sg if k == ax else p if k == o1 else q for k in range(3))
                loop = [key(-1, -1), key(1, -1), key(1, 1), key(-1, 1)]
                f = m.bm.faces.new([V[k] for k in (loop if sg > 0 else loop[::-1])])
                fs.add(f)
                if ax < 2 and sg == out[ax]:
                    right = (lambda k: -out[1] * k[0] + out[0] * k[1])                  # to the viewer's right
                    m.own_uv[f] = {V[k]: (uv[0] if right(k) < 0 else uv[2], uv[1] if k[2] < 0 else uv[3]) for k in loop}
                else:
                    m.own_uv[f] = {V[k]: edge for k in loop}
        m._tag(fs, mat)

    def books(self, x, y, z, fy, k, i, w=0.2, h=0.27):
        """A fifth of a meter of books standing on a shelf, spines toward fy (make_books.py's bindings)."""
        col, row = (k + 2 * i) % 7, (i * 3 + 1) % 4
        self.printed("t_books", (x, y, z + h / 2), (w, 0.21, h), (0, fy), ((col + 0.004) / 8, (row + 0.004) / 4, (col + 0.996) / 8, (row + 0.99) / 4), (0.94, 0.12))

    def armchair(self, x, y, F, a, mat="g_leather", cush="t_rug_rust", w=0.74):
        """A stuffed chair (or, wider, a sofa) turned by a: rolled arms, a raked back, loose seat cushions, turned feet."""
        G, m = self.G, self.m
        R = RZ(math.degrees(a))
        q = lambda lx, ly, z: tuple(Vector((x, y, F + z)) + R @ Vector((lx, ly, 0)))
        soft = lambda c, s, r=None, mt=mat, nu=20: G["_cushion"](m, mt, q(*c), s, rot=(R @ r if r else R), nu=nu)
        n = max(1, round((w - 0.1) / 0.62))
        self.box(mat, q(0, 0.01, 0.21), (w - 0.04, 0.64, 0.16), rot=(0, 0, a))                       # the seat's frame
        for k in range(n):
            cw = (w - 0.12) / n
            cx = (k + 0.5) * cw - (w - 0.12) / 2
            soft((cx, -0.05, 0.37), (cw * 1.02, 0.66, 0.19), mt=cush)
            soft((cx, 0.285, 0.70), (cw * 1.04, 0.74, 0.20), RX(78))
        self.box(mat, q(0, 0.375, 0.52), (w - 0.02, 0.07, 0.66), rot=(0, 0, a))
        for e in (-1, 1):
            ex = e * (w / 2 + 0.01)
            self.box(mat, q(ex, 0.02, 0.33), (0.12, 0.68, 0.40), rot=(0, 0, a))
            G["_tube"](m, mat, [q(ex, t, 0.55 + 0.012 * math.sin((t + 0.34) * 4)) for t in (-0.345, -0.335, -0.30, -0.1, 0.12, 0.34)], (0.045, 0.078, 0.088, 0.088, 0.085, 0.082), sides=14)
            for ly in (-0.27, 0.32):
                m.cyl("t_wood", q(e * (w / 2 - 0.02), ly, 0.0), 0.022, 0.14, sides=10, r1=0.036)

    def sack(self, x, y, z, s, yaw=0.0, mat="g_cream"):
        self.G["_cushion"](self.m, mat, (x, y, z), s, rot=RZ(math.degrees(yaw)), nu=18)

    def till(self, x, y, z, fy):
        """An old cash register: drawer, sloping keyboard with four rows of keys, a hooded window of price flags."""
        m = self.m
        self.box("t_wood", (x, y, z + 0.045), (0.42, 0.40, 0.09)); self.box("g_gold", (x, y - fy * -0.203, z + 0.05), (0.09, 0.012, 0.02))
        Y = lambda d: y + fy * d
        m.prism("t_iron", [(Y(0.19), z + 0.09), (Y(0.17), z + 0.15), (Y(-0.02), z + 0.27), (Y(-0.18), z + 0.27), (Y(-0.18), z + 0.09)], 'x', x - 0.195, x + 0.195)
        for r in range(4):
            for c in range(8):
                t = (r + 0.6) / 4.4
                m.cyl(("g_cream", "g_cream", "t_red")[2 if c == 7 else 0], (x - 0.15 + c * 0.043, Y(0.17 - 0.19 * t), z + 0.15 + 0.12 * t), 0.014, 0.022, sides=8)
        self.box("t_iron", (x, Y(-0.10), z + 0.36), (0.36, 0.14, 0.18)); self.box("g_cream", (x, Y(-0.027), z + 0.36), (0.29, 0.006, 0.09))
        for c in range(4):
            self.box("g_black", (x - 0.10 + c * 0.067, Y(-0.022), z + 0.36), (0.028, 0.004, 0.055))
        m.cyl("g_gold", (x - 0.18, Y(-0.10), z + 0.45), 0.07, 0.36, sides=14, rot=RY(90))
        m.beam("g_gold", (x + 0.2, Y(0.02), z + 0.2), (x + 0.26, Y(0.06), z + 0.33), 0.014); m.cyl("t_wood", (x + 0.26, Y(0.06), z + 0.32), 0.018, 0.05, sides=10)

    def done(self):
        obs = [self.m.finish(recalc="out")]
        if len(self.kegs.bm.faces):
            obs.append(self.kegs.finish())
        if getattr(self, "inside", None):                  # the furniture goes in <name>_Inside, which WorldTown stops drawing from afar
            ins = [o for o in (split_inside(ob, self.inside, k) for k, ob in enumerate(obs)) if o]
            obs = [o for o in obs if len(o.data.polygons)] + ins
        return obs, self.cols


def split_inside(ob, box, k):
    """Moves every face of ob that lies wholly inside the room (x0, x1, y0, y1, z0, z1) to a copy named <model>_Inside
    (phone frame rate, Dec 31, 2026: the farm's rooms were drawn from any distance). Returns the copy, or None."""
    import bpy
    x0, x1, y0, y1, z0, z1 = box
    me = ob.data
    inside = [all(x0 < me.vertices[v].co.x < x1 and y0 < me.vertices[v].co.y < y1 and z0 < me.vertices[v].co.z < z1 for v in p.vertices)
              for p in me.polygons]
    if not any(inside):
        return None
    cp = ob.copy()
    cp.data = me.copy()
    cp.name = cp.data.name = ob.name.split("_")[0] + ("_Inside" if k == 0 else "_Barrels_Inside")
    ob.users_collection[0].objects.link(cp)
    for o, keep_inside in ((ob, False), (cp, True)):
        bm = bmesh.new()
        bm.from_mesh(o.data)
        bm.faces.ensure_lookup_table()
        bmesh.ops.delete(bm, geom=[f for f, i in zip(bm.faces, inside) if i != keep_inside], context='FACES')
        bm.to_mesh(o.data)
        bm.free()
    return cp


def bunch_cards(G, name, spots, rng):
    """Bunches of ripe grapes as two crossed pictures each (t_vinebunch, B2452). spots: (x, y, top z, height)."""
    m = G["Mesh"](name)
    li, cells = m.slot("t_vinebunch"), []
    for x, y, z, h in spots:
        q = rng.uniform(0, math.pi)
        for t in (q, q + math.pi / 2):
            c, s_ = math.cos(t) * h / 4, math.sin(t) * h / 4
            m.bm.faces.new([m.bm.verts.new(v) for v in ((x - c, y - s_, z - h), (x + c, y + s_, z - h), (x + c, y + s_, z), (x - c, y - s_, z))]).material_index = li
            cells.append(rng.randrange(2) * 0.5)
    ob = m.finish(recalc=False)
    uvl = ob.data.uv_layers[0].data
    for p, u0 in zip(ob.data.polygons, cells):
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl[j].uv = (u0 + a * 0.5, b)
    return ob


def leaf_cards(G, name, spots, rng, mat="t_vineleaf"):
    """Vine leaf sprays as cut-out cards (the same material as the vine rows, so they turn with the seasons).
    spots: (point, card size, tilt from flat in degrees)."""
    m = G["Mesh"](name)
    li = m.slot(mat)
    cards = []
    for sp in spots:
        c, sz, tilt = sp[:3]
        R = Matrix.Rotation(sp[3] if len(sp) > 3 else rng.uniform(0, 2 * math.pi), 3, 'Z') @ Matrix.Rotation(math.radians(tilt), 3, 'X')
        u, v = R @ Vector((sz / 2, 0, 0)), R @ Vector((0, sz / 2, 0))
        f = m.bm.faces.new([m.bm.verts.new(Vector(c) + a * u + b * v) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
        f.material_index = li
        cards.append((rng.randrange(4), rng.random() < 0.5))
    ob = m.finish(recalc=False)
    uvl = ob.data.uv_layers[0].data
    for p, (cell, flip) in zip(ob.data.polygons, cards):
        cu, cv = (cell % 2) * 0.5, (cell // 2) * 0.5
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl[j].uv = (cu + (1 - a if flip else a) * 0.5, cv + b * 0.5)
    return ob


def turf_cards(G, name, spots, rng):
    """Lawn tufts on a model: two crossed cards each, from the top row of ground_tuft_atlas.png (the lawn's own
    picture). The material is a weeds_dry one, so Rider.Seasons gives it the season's grass. spots: (x, y, ground z)."""
    m = G["Mesh"](name)
    li, cells = m.slot("weeds_dry_turf"), []
    for x, y, z in spots:
        w, h, a = rng.uniform(0.55, 0.85), rng.uniform(0.15, 0.27), rng.uniform(0, math.pi)
        cell = rng.choice((0, 0, 1, 1, 3))
        for t in (a, a + math.pi / 2):
            c, s_ = math.cos(t) * w / 2, math.sin(t) * w / 2
            f = m.bm.faces.new([m.bm.verts.new(v) for v in ((x - c, y - s_, z - 0.07), (x + c, y + s_, z - 0.07), (x + c, y + s_, z + h), (x - c, y - s_, z + h))])
            f.material_index = li
            cells.append(cell)
    ob = m.finish(recalc=False)
    uvl = ob.data.uv_layers[0].data
    for p, cell in zip(ob.data.polygons, cells):
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl[j].uv = ((cell + 0.01 + a * 0.98) / 4, 0.5 + b * 0.495)
    return ob


# ------------------------------------------------------------------ the buildings

def tasting(G):
    """Tasting room and farm shop: cream boards on a fieldstone skirt under a green roof, a vine-covered arbor across
    the front with benches in its shade; inside, a counter at the back with juice and jam on the shelves behind it,
    upright barrels as tables, a crate display and a stone hearth."""
    B = Build(G, "RidgeTasting")
    W, D, T, F, EH = 11.0, 8.0, 0.24, 0.2, 3.5
    hw, hd = W / 2, D / 2
    B.inside = (-hw + T + 0.01, hw - T - 0.01, -hd + T + 0.01, hd - T - 0.01, F + 0.004, EH - 0.05)
    B.box("t_stone", (0, 0, F / 2 - 0.2), (W - 0.02, D - 0.02, F + 0.38))
    B.box("t_floorboards", (0, 0, F - 0.02), (W - 2 * T + 0.02, D - 2 * T + 0.02, 0.05))
    B.col((0, 0, F / 2), (W, D, F + 0.01))
    F += 0.005
    skirt = ("t_stone", 1.0)
    wall = lambda axis, pos, a0, a1, out, op: B.wall(axis, pos, a0, a1, F, EH, T, "t_siding_cream", "t_plaster", out, op, base=skirt, shutters="t_green")
    wall("x", -hd + T / 2, -hw, hw, -1, [(0, 1.9, F, 2.55, "door"), (-3.3, 1.7, 1.1, 2.5, "window"), (3.3, 1.7, 1.1, 2.5, "window")])
    wall("x", hd - T / 2, -hw, hw, 1, [(-3.9, 1.0, 1.5, 2.5, "window"), (3.9, 1.0, 1.5, 2.5, "window")])
    for s in (-1, 1):
        wall("y", s * (hw - T / 2), -hd + T, hd - T, s, [(-0.9, 1.2, 1.1, 2.5, "window")] + ([(1.9, 1.2, 1.1, 2.5, "window")] if s > 0 else []))
        for y in (-hd, hd):
            B.box("t_trim", (s * (hw + 0.01), y, (1.0 + EH) / 2), (0.14, 0.14, EH - 1.0))
    B.roof_x("t_roof_green", "t_siding_cream", W, D, EH, 2.7, wall_t=T)
    for s in (-1, 1):
        B.m.cyl("t_glass", (s * (hw + 0.005), 0, EH + 1.2), 0.42, 0.05, sides=20, rot=RY(90 * s))
        B.m.cyl("t_trim", (s * (hw - 0.005), 0, EH + 1.2), 0.52, 0.04, sides=20, rot=RY(90 * s))
    ceil = EH - 0.02
    B.box("t_ceiling", (0, 0, ceil + 0.04), (W - 2 * T, D - 2 * T, 0.08))
    for x in (-3.6, -1.2, 1.2, 3.6):
        B.box("t_wood_old", (x, 0, ceil - 0.1), (0.2, D - 2 * T, 0.2))
    for s in (-1, 1):                                                                 # doors folded back inside
        B.box("t_wood", (s * 0.99, -hd + T + 0.48, F + 1.15), (0.06, 0.92, 2.25))
        B.box("t_pane", (s * 0.99, -hd + T + 0.48, F + 1.6), (0.075, 0.6, 1.0))
    # the counter, its till and the shelves behind
    cy = 1.55
    B.solid("t_wood_old", (0, cy, F + 0.47), (5.0, 0.62, 0.94))
    for k in range(9):
        B.box("t_timber", (-2.35 + k * 0.587, cy - 0.317, F + 0.47), (0.05, 0.02, 0.9))
    B.box("t_wood", (0, cy, F + 0.97), (5.3, 0.8, 0.06))
    B.till(1.9, cy, F + 1.0, 1)
    B.box("t_wood", (-0.4, cy - 0.05, F + 1.015), (0.7, 0.32, 0.03))                   # a cheese board
    B.m.cyl("t_petal", (-0.55, cy - 0.05, F + 1.03), 0.1, 0.07, sides=16)
    B.m.cyl("g_cream", (-0.28, cy - 0.02, F + 1.03), 0.075, 0.06, sides=14)
    for k in range(9):
        blob(B.m, "t_grape", (-0.42 + B.rng.uniform(-0.08, 0.2), cy - 0.1 + B.rng.uniform(-0.05, 0.05), F + 1.055), (0.02,) * 3, B.rng, 0.05)
    for k, x in enumerate((-1.9, -1.72, -1.54)):
        B.bottle(x, cy + 0.05, F + 1.0, "t_grape")
    for x in (-1.3, -1.18, -1.06):
        B.m.cyl("t_pane", (x, cy - 0.05, F + 1.0), 0.028, 0.12, sides=12, r1=0.036)
    kinds = ("t_grape", "t_grape", "t_red", "t_grape", "g_gold")
    def stock(x, y, z, i, k):
        if B.rng.random() < 0.07:
            return
        if i in (0,):
            B.crate(x, y, z, 0.19, 0.26, 0.2, grapes=False) if k % 2 == 0 else B.jar(x, y, z, "t_grape")
        elif i in (1, 3):
            B.bottle(x, y, z, "t_grape" if (k // 4) % 2 == 0 else "t_green")
        else:
            B.jar(x - 0.045, y - 0.05, z, kinds[(k // 3) % 5], ("t_red", "t_green", "t_white")[(k // 3) % 3])
            B.jar(x + 0.05, y + 0.04, z, kinds[(k // 3) % 5], ("t_red", "t_green", "t_white")[(k // 3) % 3])
    B.shelf(0, hd - T - 0.02, F, 5.6, 2.5, -1, 6, stock)
    # barrel tables with stools, a crate display by the window, the hearth on the left wall end
    for bx, by in ((3.75, -1.7), (3.6, 0.6)):
        B.barrel((bx, by, F))
        B.m.cyl("t_wood", (bx, by, F + 0.92), 0.46, 0.045, sides=24)
        B.col((bx, by, F + 0.48), (0.7, 0.7, 0.96))
        for a in (200, 330, 80):
            q = math.radians(a)
            sx, sy = bx + 0.78 * math.cos(q), by + 0.78 * math.sin(q)
            B.stool(sx, sy, F, 0.68, -math.cos(q), -math.sin(q))
        B.bottle(bx + 0.12, by + 0.1, F + 0.965, "t_grape")
        B.m.cyl("t_pane", (bx - 0.14, by - 0.05, F + 0.965), 0.028, 0.12, sides=12, r1=0.036)
        B.m.cyl("t_pane", (bx - 0.02, by - 0.2, F + 0.965), 0.028, 0.12, sides=12, r1=0.036)
    B.table(-3.3, -1.9, F, 1.8, 0.9, 0.7)
    B.crate(-3.8, -1.9, F + 0.7); B.crate(-3.1, -1.85, F + 0.7, yaw=0.1)
    B.crate(-3.4, -1.9, F, grapes=False)
    B.m.cyl("t_wood_old", (-2.55, -1.95, F + 0.7), 0.14, 0.16, sides=14, r1=0.19)         # a basket of rolls
    for k in range(6):
        blob(B.m, "g_tan", (-2.55 + 0.09 * math.cos(k), -1.95 + 0.09 * math.sin(k), F + 0.88), (0.07, 0.05, 0.04), B.rng, 0.12)
    hx = -(hw - T)
    for s in (-1, 1):                                                                 # stone hearth on the west wall
        B.solid("t_stone", (hx + 0.3, 1.3 + s * 0.7, F + 0.55), (0.6, 0.5, 1.1))
    B.solid("t_stone", (hx + 0.3, 1.3, (F + 1.1 + EH - 0.02) / 2), (0.6, 1.9, EH - 0.02 - F - 1.1))
    B.box("c_dark", (hx + 0.03, 1.3, F + 0.55), (0.04, 0.95, 1.1))
    B.box("t_stone", (hx + 0.65, 1.3, F + 0.02), (1.3, 2.1, 0.05))
    B.box("t_timber", (hx + 0.66, 1.3, F + 1.28), (0.3, 2.2, 0.12))
    B.box("g_embers", (hx + 0.32, 1.3, F + 0.065), (0.35, 0.6, 0.04))
    for k in range(3):
        B.m.cyl("t_timber", (hx + 0.24 + 0.09 * k, 1.02, F + 0.13 + 0.07 * (k == 1)), 0.055, 0.56, sides=8, rot=RX(-90))
    B.chimney(-(hw + 0.3), 1.3, EH + 3.4)
    B.rug(-2.9, 0.4, F, 2.0, 1.5)
    # (B1984, sixth pass) the shop finished: a wood dado and baseboards, curtains, a price board, a bottle rack,
    # baskets of apples and pears, braids of garlic and bunches of herbs hung from a beam, crocks of flowers, pictures
    ix, iy = hw - T, hd - T
    B.trimmed(-ix, ix, -iy, iy, F, dado=0.95, door=(0, 1.9), mat="t_wood")
    for x in (-3.3, 3.3):
        B.curtains("x", -iy, x, 1.7, 1.1, 2.5, 1, "t_rug_sage")
    B.curtains("y", -ix, -0.9, 1.2, 1.1, 2.5, 1, "t_rug_sage")
    B.curtains("y", ix, -0.9, 1.2, 1.1, 2.5, -1, "t_rug_sage"); B.curtains("y", ix, 1.9, 1.2, 1.1, 2.5, -1, "t_rug_sage")
    B.box("t_timber", (ix - 0.02, 0.5, F + 1.75), (0.04, 1.0, 1.25)); B.box("g_black", (ix - 0.045, 0.5, F + 1.75), (0.012, 0.88, 1.13))   # the price board
    for j in range(7):
        w_ = B.rng.uniform(0.3, 0.6)
        B.box("g_cream", (ix - 0.053, 0.5 + 0.38 - w_ / 2 - (0.0 if j else 0.1), F + 2.2 - j * 0.14), (0.004, w_, 0.03 if j == 0 else 0.018))
        if j:
            B.box("g_cream", (ix - 0.053, 0.5 - 0.34, F + 2.2 - j * 0.14), (0.004, 0.12, 0.018))
    rx_, ry_ = -ix + 0.2, -2.75                                                            # bottle rack on the west wall
    for e in (-0.6, 0.0, 0.6):
        B.box("t_wood", (rx_, ry_ + e, F + 0.75), (0.36, 0.035, 1.5))
    for j in range(5):
        B.box("t_wood", (rx_, ry_, F + 0.06 + j * 0.36), (0.36, 1.2, 0.03))
        for q in range(8):
            if (j * 3 + q) % 7:
                B.m.cyl(("t_grape", "t_green")[(j + q) % 2], (rx_ - 0.15, ry_ - 0.52 + q * 0.15 + (0.045 if q > 3 else 0), F + 0.13 + j * 0.36), 0.04, 0.3, sides=8, rot=RY(90))
    B.col((rx_, ry_, F + 0.75), (0.38, 1.24, 1.5))
    for j, (bx, by, c) in enumerate(((-4.35, -1.75, "t_red"), (-2.1, -2.75, "g_gold"), (-2.75, -2.85, "t_green"))):   # baskets of fruit
        B.m.cyl("t_wood_old", (bx, by, F), 0.2, 0.22, sides=14, r1=0.27)
        for q in range(11):
            blob(B.m, c, (bx + 0.16 * math.cos(q * 1.9) * (q % 3) / 2, by + 0.16 * math.sin(q * 1.9) * (q % 3) / 2, F + 0.24 + 0.03 * (q % 2)), (0.052, 0.052, 0.05), B.rng, 0.03, 2)
    for j in range(7):                                                                     # hung from the beam over the display table
        x, y = -3.6, -3.0 + j * 0.36
        B.m.beam("t_rope", (x - 0.1, y, ceil - 0.2), (x - 0.1, y, ceil - 0.45), 0.008)
        if j % 2:
            for q in range(6):
                blob(B.m, "g_cream", (x - 0.1 + 0.03 * (q % 2), y, ceil - 0.5 - q * 0.07), (0.045, 0.045, 0.04), B.rng, 0.15)
        else:
            blob(B.m, "g_leaf", (x - 0.1, y, ceil - 0.62), (0.07, 0.07, 0.2), B.rng, 0.3)
    for x in (-1.75, 1.75):                                                                # crocks of flowers inside the door
        B.m.cyl("g_clay", (x, -iy + 0.3, F), 0.15, 0.3, sides=14, r1=0.19)
        B.flowers(x - 0.12, x + 0.12, -iy + 0.3, F + 0.27, 0.2)
    mz = F + 1.345                                                                         # (eighth pass) the mantel dressed, a wreath over it
    mx = hx + 0.62
    B.box("t_timber", (mx, 1.3, mz + 0.14), (0.14, 0.26, 0.28)); B.m.cyl("g_cream", (mx + 0.075, 1.3, mz + 0.17), 0.085, 0.01, sides=18, rot=RY(90))
    for e in (-0.75, 0.75):
        B.m.cyl("g_gold", (mx, 1.3 + e, mz), 0.05, 0.03, sides=10); B.m.cyl("g_gold", (mx, 1.3 + e, mz + 0.03), 0.015, 0.16, sides=8); B.m.cyl("g_cream", (mx, 1.3 + e, mz + 0.19), 0.013, 0.14, sides=8)
        B.m.cyl(("t_wall_blue", "t_white")[e > 0], (mx - 0.07, 1.3 + e * 0.45, mz + 0.13), 0.13, 0.012, sides=18, rot=RY(78))
    for q in range(26):
        a_ = q * 2 * math.pi / 26
        for t in range(7):                                                                 # a wreath of leaves laid one over the next
            b_, r_ = a_ + B.rng.uniform(-0.12, 0.12), 0.30 + B.rng.uniform(-0.055, 0.055)
            B.box("g_leaf", (hx + 0.625 + B.rng.uniform(0, 0.05), 1.3 + r_ * math.cos(b_), F + 2.25 + r_ * math.sin(b_)), (0.003, 0.10, 0.036), rot=(b_ + 1.1 + B.rng.uniform(-0.7, 0.9), B.rng.uniform(-0.5, 0.5), B.rng.uniform(-0.5, 0.5)))
        if q % 4 == 0:
            blob(B.m, "t_red", (hx + 0.67, 1.3 + 0.3 * math.cos(a_), F + 2.25 + 0.3 * math.sin(a_)), (0.016, 0.016, 0.016), B.rng, 0.05, 2)
    B.m.cyl("t_wood_old", (-4.85, -0.1, F), 0.26, 0.3, sides=14, r1=0.32)                    # a basket of split logs, fire irons
    for q in range(6):
        B.m.cyl(("t_wood", "t_timber")[q % 2], (-4.95 + (q % 3) * 0.1, -0.32, F + 0.2 + (q // 3) * 0.12), 0.06, 0.44, sides=7, rot=RX(-90))
    B.col((-4.85, -0.1, F + 0.2), (0.6, 0.6, 0.4))
    for q in range(3):
        B.m.beam("t_iron", (hx + 0.2, 2.5 + q * 0.07, F + 0.02), (hx + 0.08, 2.5 + q * 0.07, F + 0.85), 0.016)
    B.box("t_iron", (hx + 0.2, 2.57, F + 0.03), (0.16, 0.26, 0.03))
    for q in range(30):                                                                    # (ninth pass) a vine garland along the top of the shelves
        gx = -2.75 + q * 5.5 / 29
        for t in range(7):
            B.box("g_leaf", (gx + B.rng.uniform(-0.1, 0.1), hd - T - 0.3 + B.rng.uniform(-0.08, 0.08), F + 2.53 + B.rng.uniform(0, 0.06)), (0.095, 0.06, 0.003), rot=(B.rng.uniform(-0.6, 0.6), B.rng.uniform(-0.6, 0.6), B.rng.uniform(0, 3)))
        if q % 4 == 2:
            bunch(B.m, (gx, hd - T - 0.42, F + 2.45), B.rng, 0.8)
    for k in range(5):                                                                     # sacks of flour by the east window, a bench under the west one
        B.sack(4.6 - (k % 2) * 0.06, -3.1 + (k % 2) * 0.05, F + 0.10 + k * 0.165, (0.78, 0.52, 0.21), 0.07 * (k % 3 - 1), ("g_cream", "t_canvas")[k % 2])
    B.col((4.58, -3.08, F + 0.42), (0.8, 0.56, 0.84))
    B.bench(-ix + 0.3, -1.45, -ix + 0.3, -0.35, F, 1, 0, back=False)
    B.barrel((2.6, -2.6, F)); B.m.cyl("t_wood", (2.6, -2.6, F + 0.92), 0.46, 0.045, sides=24)   # (tenth pass) floor displays either side of the way in
    B.crate(2.6, -2.6, F + 0.965, 0.5, 0.36, 0.22, grapes=False)
    for q in range(6):
        B.bottle(2.45 + (q % 3) * 0.15, -2.68 + (q // 3) * 0.16, F + 1.0, ("t_grape", "t_green")[q % 2])
    B.col((2.6, -2.6, F + 0.6), (0.9, 0.9, 1.2))
    for k in range(2):
        B.crate(-2.0 + 0.03 * (k % 2), -2.95, F + k * 0.3, 0.6, 0.42, 0.3, yaw=0.12 * (k % 3 - 1), grapes=(k == 1))
    B.col((-2.0, -2.95, F + 0.3), (0.66, 0.5, 0.6))
    cz = F + 1.0                                                                           # more on the counter: a scale, bread, flowers, a jam pyramid
    B.box("t_iron", (0.95, cy, cz + 0.02), (0.28, 0.2, 0.04)); B.box("t_iron", (0.95, cy, cz + 0.16), (0.03, 0.03, 0.26)); B.box("t_iron", (0.95, cy, cz + 0.29), (0.5, 0.02, 0.02))
    for e in (-0.24, 0.24):
        B.m.cyl("g_gold", (0.95 + e, cy, cz + 0.18), 0.1, 0.015, sides=14, r1=0.11); B.m.beam("t_iron", (0.95 + e, cy, cz + 0.29), (0.95 + e, cy, cz + 0.19), 0.006)
    B.m.cyl("t_wood_old", (0.25, cy - 0.02, cz), 0.16, 0.1, sides=14, r1=0.2)
    for q in range(4):
        blob(B.m, "g_tan", (0.25 + 0.07 * math.cos(q * 1.6), cy - 0.02 + 0.07 * math.sin(q * 1.6), cz + 0.12), (0.09, 0.06, 0.045), B.rng, 0.12)
    B.m.cyl("t_wall_blue", (2.35, cy - 0.05, cz), 0.06, 0.2, sides=12, r1=0.045); B.flowers(2.25, 2.45, cy - 0.05, cz + 0.2, 0.16)
    for q, (jx, jz) in enumerate(((-2.35, 0), (-2.23, 0), (-2.11, 0), (-2.29, 1), (-2.17, 1), (-2.23, 2))):
        B.jar(jx, cy - 0.18, cz + jz * 0.115, ("t_red", "t_grape", "g_gold")[q % 3])
    for e in (-1, 1):                                                                      # produce crates at the counter's ends
        B.crate(e * 2.05, cy - 0.58, F, 0.6, 0.42, 0.3, yaw=0.1 * e); B.crate(e * 2.1, cy - 0.6, F + 0.3, 0.6, 0.42, 0.3, yaw=-0.08 * e)
        B.col((e * 2.07, cy - 0.59, F + 0.3), (0.64, 0.46, 0.6))
    B.picture("x", -iy, -1.75, F + 1.8, 1, 0.55, 0.45)
    B.picture("x", -iy, 1.75, F + 1.8, 1, 0.55, 0.45, art="t_grape", sky="g_cream")
    B.picture("y", -ix, -2.75, F + 2.05, 1, 0.6, 0.4)
    B.pendant(-1.2, cy - 0.1, ceil - 0.2, 2.25); B.pendant(1.2, cy - 0.1, ceil - 0.2, 2.25); B.pendant(0, -1.8, ceil, 2.45)
    # the arbor across the front: a flagged terrace, posts, beams and laths with vines over them
    y0, y1 = -hd - 3.0, -hd
    B.box("t_cobble", (0, (y0 + y1) / 2, F / 2 - 0.2), (W - 0.2, 3.0, F + 0.39 - 0.005))
    B.col((0, (y0 + y1) / 2, F / 2), (W - 0.2, 3.0, F))
    xs = (-5.1, -1.7, 1.7, 5.1)
    for x in xs:
        B.solid("t_timber", (x, y0 + 0.25, 1.45), (0.17, 0.17, 2.7))
        B.box("t_stone", (x, y0 + 0.25, F + 0.12), (0.34, 0.34, 0.26))
        B.box("t_timber", (x, (y0 + y1) / 2 + 0.02, 2.87), (0.13, 3.1, 0.18))
    B.box("t_timber", (0, y0 + 0.25, 2.74), (W + 0.3, 0.15, 0.2))
    for k in range(9):
        B.box("t_timber", (0, y0 + 0.02 + k * 0.36, 2.99), (W + 0.2, 0.05, 0.07))
    for x in xs:                                                                      # vines climbing two of the posts
        for k in range(5):
            a, b = k * 1.3, (k + 1) * 1.3
            B.m.beam("t_wood_old", (x + 0.11 * math.cos(a), y0 + 0.25 + 0.11 * math.sin(a), F + k * 0.55), (x + 0.11 * math.cos(b), y0 + 0.25 + 0.11 * math.sin(b), F + (k + 1) * 0.55), 0.035)
    for x in (-0.9, 0.9):                                                              # two uprights that carry the name board (ShopSign, make_world.py)
        B.box("t_timber", (x, y0 + 0.28, 3.3), (0.1, 0.09, 1.1))
    B.bench(-4.6, -hd - 0.42, -1.9, -hd - 0.42, F, 0, -1, back=False)
    B.bench(1.9, -hd - 0.42, 4.6, -hd - 0.42, F, 0, -1, back=False)
    B.barrel((5.0, -hd - 0.55, F)); B.col((5.0, -hd - 0.55, F + 0.46), (0.7, 0.7, 0.92))
    B.flowers(4.8, 5.2, -hd - 0.55, F + 0.9, 0.4)
    B.wall_lantern(-1.25, -hd, 2.15, 0, -0.24); B.wall_lantern(1.25, -hd, 2.15, 0, -0.24)
    rng = random.Random(1685)
    spots = []
    for k in range(300):
        x, y = rng.uniform(-W / 2 - 0.1, W / 2 + 0.1), rng.uniform(y0 - 0.1, y1 - 0.1)
        spots.append(((x, y, 3.07 + rng.uniform(-0.03, 0.12)), rng.uniform(0.5, 0.75), rng.uniform(-28, 28)))
    for k in range(70):                                                               # sprays hanging over the front beam
        spots.append(((rng.uniform(-W / 2, W / 2), y0 + 0.1 + rng.uniform(-0.12, 0.1), 2.8 + rng.uniform(-0.25, 0.2)), rng.uniform(0.4, 0.6), rng.uniform(60, 90)))
    for x in xs:
        for k in range(9):
            spots.append(((x + rng.uniform(-0.12, 0.12), y0 + 0.25 + rng.uniform(-0.14, 0.12), 1.2 + k * 0.18), rng.uniform(0.3, 0.42), rng.uniform(55, 90)))
    vines, spots = spots, []                                                          # the arbor is a grapevine; the creeper and bushes below are not
    # (Dec 31 evening, the bare yard) out in front of the shop: the farm's stone well under a shingled roof with a
    # windlass, rope and bucket; and a hitching rail with a plank water trough for visitors' horses
    m = B.m
    ex, ey = 9.5, -10.0
    m.cyl("t_stone", (ex, ey, -0.3), 0.8, 1.15, sides=18)
    m.cyl("t_stone", (ex, ey, 0.82), 0.86, 0.08, sides=18)
    m.cyl("g_black", (ex, ey, 0.905), 0.6, 0.004, sides=18)
    B.col((ex, ey, 0.45), (1.6, 1.6, 0.9))
    for s_ in (-1, 1):
        B.box("t_timber", (ex + s_ * 0.98, ey, 1.0), (0.14, 0.14, 2.6))
        B.col((ex + s_ * 0.98, ey, 1.1), (0.16, 0.16, 2.2))
        m.beam("t_timber", (ex + s_ * 0.98, ey, 1.75), (ex + s_ * 0.55, ey, 2.25), 0.07)
        # (build 3738: each slope was one thin flat slab, tilted up at the eave so the roof was a V) four lapped courses of shingles on rafters, a fascia at the eave
        for c_ in range(4):
            d_ = 0.13 + c_ * 0.25                                                          # distance down the slope from the ridge
            B.box("t_roof_brown", (ex, ey + s_ * d_ * math.cos(0.6), 2.81 - d_ * math.sin(0.6) + 0.012 * (3 - c_)), (2.5 - 0.02 * c_, 0.31, 0.045),
                  rot=(-s_ * (0.6 - 0.06), 0, 0))
        for rx_ in (-1.1, -0.37, 0.37, 1.1):
            B.box("t_timber", (ex + rx_, ey + s_ * 0.42, 2.44), (0.07, 1.0, 0.08), rot=(-s_ * 0.6, 0, 0))
        B.box("t_wood_old", (ex, ey + s_ * 0.86, 2.2), (2.5, 0.04, 0.12))
        for g_ in (-1, 1):                                                                 # boarded gable ends
            pts_ = [(ey, 2.76), (ey + s_ * 0.78, 2.24), (ey, 2.24)]
            m.prism("t_wood_old", pts_ if s_ > 0 else pts_[::-1], 'x', ex + g_ * 1.14 - 0.015, ex + g_ * 1.14 + 0.015)
    B.box("t_timber", (ex, ey, 2.28), (2.2, 0.12, 0.12))
    B.box("t_wood_old", (ex, ey, 2.82), (2.54, 0.1, 0.06))
    m.cyl("t_wood", (ex - 0.9, ey, 1.5), 0.09, 1.8, sides=10, rot=RY(90))
    m.cyl("t_iron", (ex + 0.9, ey, 1.5), 0.02, 0.3, sides=6, rot=RY(90))
    B.box("t_iron", (ex + 1.2, ey, 1.38), (0.03, 0.03, 0.26))
    m.cyl("t_wood", (ex + 1.2, ey, 1.26), 0.022, 0.16, sides=6, rot=RY(90))
    for k in range(7):
        m.cyl("t_rope", (ex - 0.14 + k * 0.045, ey, 1.5), 0.105, 0.04, sides=10, cap=False, rot=RY(90))
    B.box("t_rope", (ex + 0.1, ey + 0.1, 1.3), (0.02, 0.02, 0.42))
    m.cyl("t_galv", (ex + 0.1, ey + 0.1, 0.92), 0.13, 0.26, sides=12, r1=0.16)
    m.cyl("t_iron", (ex + 0.1, ey + 0.1, 1.09), 0.165, 0.02, sides=12, cap=False)
    for k in range(14):
        q = rng.uniform(0, 6.283)
        weed(m, ex + 0.95 * math.cos(q), ey + 0.95 * math.sin(q), rng, rng.uniform(0.18, 0.34))
    hx, hy = -9.0, -8.2
    for k in (-1, 0, 1):
        B.box("t_timber", (hx + k * 2.0, hy, 0.4), (0.15, 0.15, 1.6))
        B.col((hx + k * 2.0, hy, 0.6), (0.17, 0.17, 1.2))
    m.cyl("t_wood_old", (hx - 2.3, hy, 1.08), 0.06, 4.6, sides=10, rot=RY(90))
    B.col((hx, hy, 1.08), (4.6, 0.12, 0.12))
    for k in (-1.2, 0.9):
        m.cyl("t_iron", (hx + k, hy - 0.07, 0.98), 0.045, 0.012, sides=10, cap=False, rot=RX(90))
    tx_, ty_ = hx + 0.2, hy + 0.9
    B.box("t_wood_old", (tx_, ty_, 0.2), (2.0, 0.5, 0.05))
    for s_ in (-1, 1):
        B.box("t_wood_old", (tx_, ty_ + s_ * 0.27, 0.36), (2.1, 0.05, 0.42), rot=(-s_ * 0.12, 0, 0))
        B.box("t_wood_old", (tx_ + s_ * 1.02, ty_, 0.36), (0.05, 0.56, 0.42))
        B.box("t_timber", (tx_ + s_ * 0.8, ty_, 0.08), (0.1, 0.7, 0.16))
    B.box("t_water", (tx_, ty_, 0.5), (1.98, 0.44, 0.01))
    for bx_ in (-0.55, 0.55):
        B.box("t_iron", (tx_ + bx_, ty_, 0.37), (0.03, 0.6, 0.44))
    B.col((tx_, ty_, 0.3), (2.1, 0.62, 0.6))
    for k in range(10):
        weed(m, tx_ + rng.uniform(-1.2, 1.2), ty_ + rng.choice((-1, 1)) * rng.uniform(0.35, 0.5), rng, rng.uniform(0.18, 0.32))
    # Half-barrel planters at the arbor's corners and a pyramid of show barrels by the side wall (B1984, second pass)
    for px in (-hw + 0.1, hw - 0.1):
        B.m.cyl("t_wood", (px, y0 - 0.5, -0.3), 0.36, 0.78, sides=14, r1=0.42)
        for hz in (0.06, 0.36):
            B.m.cyl("t_iron", (px, y0 - 0.5, hz), 0.415, 0.035, sides=14, cap=False)
        B.m.cyl("g_soil", (px, y0 - 0.5, 0.44), 0.38, 0.02, sides=14)
        # (build 3729: the flowers read as colored balls) a mound of leaf sprays spilling over the rim, small flat flowers
        blob(B.m, "t_vinecore", (px, y0 - 0.5, 0.5), (0.26, 0.26, 0.12), rng, 0.15, 2)
        for k in range(40):
            q, f = rng.uniform(0, 2 * math.pi), math.asin(rng.random() ** 0.7)
            d = 0.42 * math.cos(f) * rng.uniform(0.8, 1.05)
            spots.append(((px + d * math.cos(q), y0 - 0.5 + d * math.sin(q), 0.46 + 0.32 * math.sin(f) - 0.08 * (d > 0.36)), rng.uniform(0.24, 0.34),
                          max(5.0, 80 - math.degrees(f) * 0.8 + rng.uniform(-15, 15)) + 25 * (d > 0.36), q - math.pi / 2 + rng.uniform(-0.4, 0.4)))
        for k in range(26):
            q, d = rng.uniform(0, 2 * math.pi), rng.uniform(0, 0.36)
            fz = 0.46 + 0.32 * math.sqrt(max(0.0, 1 - (d / 0.42) ** 2)) + 0.02
            B.m.cyl(rng.choice(("t_white", "t_petal", "t_petal", "t_red")), (px + d * math.cos(q), y0 - 0.5 + d * math.sin(q), fz), rng.uniform(0.025, 0.04), 0.008, sides=6)
        B.col((px, y0 - 0.5, 0.25), (0.8, 0.8, 0.5))
    for k, (by, bz) in enumerate(((-1.6, 0.36), (-0.85, 0.36), (-0.1, 0.36), (-1.22, 1.0), (-0.47, 1.0), (-0.85, 1.64))):
        B.barrel((hw + 0.3, by, bz), rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    for by in (-2.02, 0.32):
        B.box("t_wood_old", (hw + 0.76, by, 0.1), (0.9, 0.12, 0.2))
    B.col((hw + 0.76, -0.85, 1.0), (0.95, 2.3, 2.0))
    # (toward 88%) a creeper up the gable end by the show barrels, bushes along the other end and the back wall
    gab = lambda a: EH + 2.7 * (1 - abs(a) / hd)
    creeper(B, spots, 'y', hw, 1, 3.3, 4.7, 0.34, avoid=((-1.5, -0.3, 1.0, 2.6), (1.3, 2.5, 1.0, 2.6)), top=gab)
    for y_ in (-2.7, -0.2, 2.9):
        shrub(B, spots, -hw - 0.65, y_, rng.uniform(0.45, 0.6), rng.uniform(0.75, 1.0))
    for x_ in (-2.6, -1.4, 0.1, 1.5, 2.7):
        shrub(B, spots, x_, hd + 0.65, rng.uniform(0.45, 0.62), rng.uniform(0.75, 1.05))
    ob, cols = B.done()
    hung = [(rng.uniform(-W / 2 + 0.3, W / 2 - 0.3), rng.uniform(y0 + 0.2, y1 - 0.5), rng.uniform(2.84, 2.96), rng.uniform(0.2, 0.28)) for k in range(60)]
    return ob + [leaf_cards(G, "ArborLeaves", vines, rng, "t_vineleaf_grape"), leaf_cards(G, "TastingCreeper", spots, rng), bunch_cards(G, "ArborGrapes", hung, rng)], cols


def cellar(G):
    """The barrel cellar: a stone vault under a grassed mound, its curved fieldstone front with an arched door;
    inside, oak barrels two high down both sides, lanterns on the walls and a tasting table at the far end."""
    B = Build(G, "RidgeCellar")
    m = B.m
    F, R, SP, Y0, Y1, HW, CR = 0.06, 2.75, 1.3, -7.0, 7.0, 9.6, 4.8
    FW = 5.0                                                                          # half the width of the stone front
    fy0, fy1 = Y0 - 0.55, Y0
    def smooth(t):
        t = max(0.0, min(1.0, t))
        return t * t * (3 - 2 * t)
    def crest(x):                                                                     # the front's top: level over the door, sweeping down to the wing walls
        return 4.95 - 3.6 * smooth((abs(x) - 1.9) / (FW - 1.9))
    def hill(x, y=0.0):
        u = min(1.0, abs(x) / HW)
        h = CR * math.cos(u * math.pi / 2) ** 1.1
        if y > 4.0:
            h *= math.cos(min(1.0, (y - 4.0) / 9.0) * math.pi / 2) ** 0.8
        lip = crest(min(abs(x), FW)) - 0.16                                             # turf meets the wall just under its coping
        k = smooth((y - fy1) / 4.0)
        h = min(h, lip) * (1 - k) + h * k
        if y < fy1:                                                                   # outside the wing walls the bank runs down to the yard
            h *= 1 - smooth((fy1 - y) / 3.4)
        return h - 0.4 * u ** 3
    # floor and side walls below the spring of the vault
    B.box("t_cobble", (0, 0, F / 2 - 0.1), (2 * R + 0.4, Y1 - Y0 + 0.4, F + 0.2))
    B.col((0, -0.2, F / 2 - 0.05), (2 * R + 0.4, Y1 - Y0 + 1.2, F + 0.1))
    for s in (-1, 1):
        B.box("t_stone", (s * (R + 0.15), 0, SP / 2 - 0.05), (0.3, Y1 - Y0, SP + 0.1))
        B.col((s * (R + 1.2), 0.3, 0.9), (2.4, Y1 - Y0 + 1.0, 1.9))
        B.col((s * (R + 0.55), 0.3, 2.4), (1.6, Y1 - Y0 + 1.0, 1.4))
    B.col((0, 0.3, SP + R + 0.25), (2 * R + 0.2, Y1 - Y0 + 1.0, 0.5))
    N, S = 18, 7
    vault = G["Mesh"]("RidgeCellar_Vault")
    for k in range(S):                                                                # the vault itself, with a rib at each bay
        ya, yb = Y0 + (Y1 - Y0) * k / S, Y0 + (Y1 - Y0) * (k + 1) / S
        for i in range(N):
            a, b = math.pi * i / N, math.pi * (i + 1) / N
            pa, pb = (R * math.cos(a), SP + R * math.sin(a)), (R * math.cos(b), SP + R * math.sin(b))
            vault.poly("t_stone", [(pa[0], ya, pa[1]), (pa[0], yb, pa[1]), (pb[0], yb, pb[1]), (pb[0], ya, pb[1])])
            if k:
                q0, q1 = R - 0.16, R + 0.05
                m.prism("t_brick", [(q0 * math.cos(a), SP + q0 * math.sin(a)), (q1 * math.cos(a), SP + q1 * math.sin(a)),
                                    (q1 * math.cos(b), SP + q1 * math.sin(b)), (q0 * math.cos(b), SP + q0 * math.sin(b))], 'y', ya - 0.18, ya + 0.18)
        if k:
            for s in (-1, 1):
                B.box("t_brick", (s * (R - 0.08), ya, (F + SP) / 2), (0.18, 0.36, SP - F + 0.02))
    # stone in thin upright strips, so a wall can have an arched opening and a curved top
    def strips(mat, x0, x1, n, bot, top, ya, yb):
        for k in range(n):
            a, b = x0 + (x1 - x0) * k / n, x0 + (x1 - x0) * (k + 1) / n
            za, zb, ta, tb = bot(a, 1), bot(b, -1), top(a), top(b)
            if ta - za < 0.01 and tb - zb < 0.01:
                continue
            m.prism(mat, [(a, za), (b, zb), (b, tb), (a, ta)], 'y', ya, yb)
    DR, DS = 1.05, 1.6
    def arch(x, side=0):
        return DS + math.sqrt(max(0.0, DR * DR - x * x)) if abs(x) < DR + 1e-6 else -0.3
    for s in (-1, 1):
        strips("t_stone", s * DR, s * FW, 12, lambda x, e: -0.35, crest, fy0, fy1)
    strips("t_stone", -DR, DR, 14, lambda x, e: arch(x), crest, fy0, fy1)
    strips("t_trim", -FW - 0.06, FW + 0.06, 30, lambda x, e: crest(x) - 0.02, lambda x: crest(x) + 0.12, fy0 - 0.08, fy1 + 0.05)   # coping
    for i in range(12):                                                                # brick arch round the door
        a, b = math.pi * i / 12, math.pi * (i + 1) / 12
        m.prism("t_brick", [(DR * math.cos(a), DS + DR * math.sin(a)), ((DR + 0.3) * math.cos(a), DS + (DR + 0.3) * math.sin(a)),
                            ((DR + 0.3) * math.cos(b), DS + (DR + 0.3) * math.sin(b)), (DR * math.cos(b), DS + DR * math.sin(b))], 'y', fy0 - 0.05, fy0 + 0.2)
    for s in (-1, 1):
        B.box("t_brick", (s * (DR + 0.15), fy0 + 0.075, DS / 2 - 0.1), (0.3, 0.25, DS + 0.2))
        B.col((s * (DR + FW) / 2, (fy0 + fy1) / 2, 1.3), (FW - DR, 0.55, 2.8))
        for k in range(5):                                                             # a wing wall stepping down toward the yard
            y, hh = fy0 - 0.25 - k * 0.5, 1.45 - k * 0.24
            B.box("t_stone", (s * FW, y, hh / 2 - 0.2), (0.46, 0.5, hh + 0.4)); B.box("t_trim", (s * FW, y, hh + 0.04), (0.56, 0.52, 0.09))
            B.col((s * FW, y, hh / 2), (0.46, 0.5, hh))
        # oak doors standing open against the front
        B.box("t_wood_old", (s * (DR + 0.62), fy0 - 0.12, 1.1), (1.02, 0.08, 2.1))
        for z in (0.45, 1.75):
            B.box("t_iron", (s * (DR + 0.6), fy0 - 0.165, z), (0.95, 0.015, 0.07))
        B.barrel((s * 3.1, fy0 - 0.55, 0.0)); B.col((s * 3.1, fy0 - 0.55, 0.46), (0.7, 0.7, 0.92))
        B.flowers(s * 3.1 - 0.2, s * 3.1 + 0.2, fy0 - 0.55, 0.88, 0.42)
        B.wall_lantern(s * 1.75, fy0, 2.45, 0, -0.26)
    B.col((0, (fy0 + fy1) / 2, 3.3), (2 * DR, 0.55, 1.0))
    # the end wall and the grassed mound over everything
    strips("t_stone", -R - 0.3, R + 0.3, 20, lambda x, e: -0.1, lambda x: SP + math.sqrt(max(0.0, (R + 0.3) ** 2 - x * x)) + 0.05, Y1 - 0.02, Y1 + 0.3)   # past the vault all around: grass showed in both corners (B2437)
    B.col((0, Y1 + 1.4, 1.9), (2 * R + 0.6, 2.8, 3.9))
    gx = sorted([-HW + 2 * HW * i / 24 for i in range(25) if abs(abs(-HW + 2 * HW * i / 24) - FW) > 0.45] + [-FW - 0.15, -FW + 0.15, FW - 0.15, FW + 0.15])
    gy = [fy0 - 3.0, fy0 - 2.0, fy0 - 1.0, fy0 + 0.1, fy0 + 0.42, fy1 + 0.8] + [fy1 + 0.8 + (13.0 - fy1 - 0.8) * j / 15 for j in range(1, 16)]
    lump = random.Random(77)
    grid = [[m.bm.verts.new((x, y, -0.5 if (abs(x) < FW and y < fy0 + 0.3) else
                             hill(x, y) + (lump.uniform(-0.05, 0.05) if 0 < i < len(gx) - 1 and j > 5 else 0.0) - (0.35 if j in (0, len(gy) - 1) else 0)))
             for i, x in enumerate(gx)] for j, y in enumerate(gy)]
    turf = [m.bm.faces.new((grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i])) for j in range(len(gy) - 1) for i in range(len(gx) - 1)
            if not (abs(gx[i]) < FW and abs(gx[i + 1]) < FW and gy[j] < fy0 + 0.4)]
    for f_ in turf:
        f_.smooth = True
    m._tag(turf, "Garden_Lawn_turf")
    B.chimney(0, 2.0, CR + 0.7, s=0.5, z0=SP + R - 0.1)                                  # the cellar's vent
    # barrels on timber cradles down both sides
    for s in (-1, 1):
        xh = s * (R - 1.3)                                                            # the head that faces the aisle
        for zc in (0.13,):
            for off in (0.22, 0.75):
                B.box("t_timber", (xh + s * off, 0.1, F + 0.08), (0.14, 11.4, 0.16))
        for k in range(14):
            y = -5.3 + k * 0.78
            if k == 13:
                continue
            B.lying_barrel(xh, y, F + 0.16 + 0.355, -s)
            if k < 12:
                B.lying_barrel(xh + s * 0.05, y + 0.39, F + 0.16 + 0.355 + 0.62, -s, wood="t_wood" if (k * 7 + (s > 0)) % 5 else "t_wood_old")
        B.col((s * (R - 0.78), -0.35, 0.85), (1.15, 10.6, 1.6))
    # the tasting table at the end, bottles in a brick rack behind it
    B.table(0, 5.4, F, 1.7, 0.75)
    B.bench(-0.75, 4.75, 0.75, 4.75, F, 0, 1)
    for x in (-0.3, 0.25):
        B.bottle(x, 5.45, F + 0.76, "t_grape")
    for x in (-0.55, 0.0, 0.5):
        m.cyl("t_pane", (x, 5.25, F + 0.76), 0.028, 0.12, sides=12, r1=0.036)
    m.cyl("t_white", (0.05, 5.5, F + 0.76), 0.03, 0.16, sides=10)
    B.box("t_wood_old", (0, Y1 - 0.2, F + 1.05), (2.9, 0.36, 2.1))
    for i in range(6):
        for k in range(13):
            m.cyl("c_dark", (-1.3 + k * 0.217, Y1 - 0.386, F + 0.22 + i * 0.33), 0.075, 0.004, sides=10, rot=RX(90))
            if (i * 13 + k) % 6:
                m.cyl("t_grape" if (i + k // 4) % 3 else "t_green", (-1.3 + k * 0.217, Y1 - 0.35, F + 0.2 + i * 0.33), 0.042, 0.09, sides=8, rot=RX(90))
    B.col((0, Y1 - 0.2, F + 1.05), (2.9, 0.36, 2.1))
    for y in (-4.0, 0.0, 4.0):                                                         # lanterns hung down the middle
        m.beam("t_iron", (0, y, SP + R - 0.05), (0, y, 3.05), 0.018)
        B.wall_lantern(0, y, 2.85, 0.001, 0)
    vo = vault.finish(recalc=False)                                                    # seen from inside only; stone runs round the arch unbroken
    me = vo.data
    uvs, sc = me.uv_layers[0].data, G["UVS"].get("t_stone", 2.0)
    for p in me.polygons:
        mid = p.center
        if p.normal.dot(Vector((mid.x, 0, mid.z - SP))) > 0:
            p.flip()
        for li in p.loop_indices:
            c = me.vertices[me.loops[li].vertex_index].co
            uvs[li].uv = (c.y / sc, R * math.atan2(max(0.0, c.z - SP), c.x) / sc)               # a hair under the spring wrapped to -180 degrees and smeared the left wall (B2437)
    spots = []                                                                         # (toward 88%) creeper trailing over the coping
    for _ in range(150):
        x_ = B.rng.choice((-1, 1)) * B.rng.uniform(2.0, 4.7)
        spots.append(((x_, fy0 - B.rng.uniform(0.05, 0.11), crest(x_) - B.rng.uniform(-0.05, 0.75) ** 1.0), B.rng.uniform(0.36, 0.5), B.rng.uniform(72, 92), B.rng.uniform(-0.45, 0.45)))
    for x_ in (-4.4, 4.4):
        shrub(B, spots, x_, fy0 - 0.6, 0.5, 0.7)
    obs, cols = B.done()
    # the hill wears the lawn's own grass (B2165): it stood smooth, dark and bare between the tufts of the yard
    tufts, tr = [], random.Random(2164)
    while len(tufts) < 2800:
        x_, y_ = tr.uniform(-HW + 0.1, HW - 0.1), tr.uniform(fy0 - 2.9, 12.7)
        if (abs(x_) < FW + 0.35 and y_ < fy1 + 0.35) or math.hypot(x_, y_ - 2.0) < 0.45 or hill(x_, y_) < -0.15:      # the stone front and the vent stay clear
            continue
        tufts.append((x_, y_, hill(x_, y_)))
    return obs + [vo, leaf_cards(G, "CellarCreeper", spots, B.rng), turf_cards(G, "CellarTurf_Inside", tufts, tr)], cols


def wheel(m, c, r, w, rim, lugs=0, axis=0):
    """A tractor wheel, its axle along x at c: a rounded tire, a dished painted rim, a hub, and bar treads."""
    x, y, z = c
    Rm = RY(90)
    for a, b, ra, rb in ((-0.5, -0.3, 0.86, 1.0), (-0.3, 0.3, 1.0, 1.0), (0.3, 0.5, 1.0, 0.86)):
        m.cyl("g_black", c, r * ra, w * (b - a), sides=28, r1=r * rb, cap=False, rot=Rm @ Matrix.Translation((0, 0, a * w)))
    for s in (-1, 1):
        m.cyl("g_black", c, r * 0.86, 0.004, sides=28, r1=r * 0.6, cap=True, rot=(Rm if s > 0 else RY(-90)) @ Matrix.Translation((0, 0, w * 0.498)))
        m.cyl(rim, c, r * 0.62, 0.012, sides=24, r1=r * 0.5, rot=(Rm if s > 0 else RY(-90)) @ Matrix.Translation((0, 0, w * 0.5)))
        m.cyl("t_iron", c, r * 0.16, 0.07, sides=10, rot=(Rm if s > 0 else RY(-90)) @ Matrix.Translation((0, 0, w * 0.5)))
    for k in range(lugs):
        a = 2 * math.pi * k / lugs
        for s in (-1, 1):
            aa = a + (0.5 * 2 * math.pi / lugs if s > 0 else 0)
            m.box("g_black", (x + s * w * 0.24, y + (r + 0.012) * math.cos(aa), z + (r + 0.012) * math.sin(aa)), (w * 0.52, 0.05, 0.05), rot=(aa, 0, s * 0.35))


def tractor(B, x, y):
    """A 1940s row tractor, red, nose toward -y: sheet-metal hood with a grille, exposed engine, big rear wheels
    under fenders, a pan seat on a spring, steering wheel, stack."""
    m = B.m
    P = lambda a, b, c: (x + a, y + b, c)
    wheel(m, P(-0.72, 0.75, 0.66), 0.66, 0.3, "t_paint_oldred", 20)
    wheel(m, P(0.72, 0.75, 0.66), 0.66, 0.3, "t_paint_oldred", 20)
    wheel(m, P(-0.55, -1.35, 0.34), 0.34, 0.15, "t_paint_oldred")
    wheel(m, P(0.55, -1.35, 0.34), 0.34, 0.15, "t_paint_oldred")
    m.cyl("t_iron", P(-0.6, 0.75, 0.66), 0.09, 1.2, sides=10, rot=RY(90))
    m.box("t_iron", P(0, -1.35, 0.42), (1.0, 0.09, 0.09))
    m.box("t_iron", P(0, 0.35, 0.72), (0.42, 1.2, 0.46))                               # transmission and rear housing
    m.box("t_iron", P(0, -0.75, 0.66), (0.4, 1.15, 0.36))                              # engine block
    for k in range(4):
        m.cyl("t_galv", P(0.21, -1.1 + k * 0.22, 0.78), 0.035, 0.05, sides=8, rot=RY(90))
    m.beam("t_rust", P(-0.23, -1.15, 0.86), P(-0.23, -0.45, 0.86), 0.07)
    # the hood: a prism with a rounded top, narrowing a little to the grille
    prof = [(-0.25, 0.86), (0.25, 0.86), (0.27, 1.12), (0.2, 1.26), (0.08, 1.31), (-0.08, 1.31), (-0.2, 1.26), (-0.27, 1.12)]
    m.prism("t_paint_oldred", [(x + a, z) for a, z in prof], 'y', y - 1.55, y - 0.1)
    m.prism("t_paint_oldred", [(x + a * 1.06, 0.5 + (z - 0.86) * 1.75) for a, z in prof], 'y', y - 1.66, y - 1.55)
    for k in range(7):
        m.box("t_galv", P(-0.18 + k * 0.06, -1.668, 0.88), (0.022, 0.02, 0.6))
    for s in (-1, 1):
        m.cyl("t_galv", P(s * 0.36, -1.5, 1.02), 0.09, 0.1, sides=14, rot=RX(90))
        m.cyl("lamp_glass", P(s * 0.36, -1.6, 1.02), 0.08, 0.008, sides=14, rot=RX(90))
        m.box("t_iron", P(s * 0.3, -1.52, 0.98), (0.12, 0.03, 0.03))
        for k in range(8):                                                             # fender: a curved strip over the wheel
            a, b = math.radians(15 + k * 17), math.radians(15 + (k + 1) * 17)
            r0 = 0.76
            p, q = (r0 * math.cos(a), r0 * math.sin(a)), (r0 * math.cos(b), r0 * math.sin(b))
            m.box("t_paint_oldred", P(s * 0.68, 0.75 + (p[0] + q[0]) / 2, 0.66 + (p[1] + q[1]) / 2), (0.36, 0.24, 0.025), rot=((a + b) / 2 + math.pi / 2, 0, 0))
        m.box("t_paint_oldred", P(s * 0.51, 0.75, 1.1), (0.025, 1.0, 0.5))
    m.cyl("t_iron", P(0.12, -0.95, 1.28), 0.035, 0.75, sides=10)                       # exhaust stack
    m.cyl("t_iron", P(-0.12, -0.6, 1.28), 0.06, 0.18, sides=12)
    m.beam("t_iron", P(0, -0.1, 1.05), P(0, 0.42, 1.38), 0.035)
    for k in range(16):                                                                # steering wheel
        a, b = 2 * math.pi * k / 16, 2 * math.pi * (k + 1) / 16
        f = lambda t: Vector(P(0, 0.42, 1.38)) + 0.2 * (math.cos(t) * Vector((1, 0, 0)) + math.sin(t) * Vector((0, 0.53, -0.85)))
        m.beam("g_black", f(a), f(b), 0.026)
        if k % 5 == 0:
            m.beam("t_iron", f(a), P(0, 0.42, 1.38), 0.016)
    m.beam("t_iron", P(0, 0.75, 0.9), P(0, 1.02, 1.12), 0.05)
    m.cyl("t_paint_oldred", P(0, 0.98, 1.12), 0.2, 0.05, sides=18, r1=0.24)
    m.cyl("g_black", P(0, 0.98, 1.165), 0.2, 0.02, sides=18)
    m.box("t_iron", P(0, 1.35, 0.5), (0.1, 0.35, 0.05))                                # drawbar
    for s in (-1, 1):
        m.box("t_iron", P(s * 0.34, 0.12, 0.56), (0.26, 0.3, 0.03))                    # foot plates
    B.col(P(0, -0.15, 0.75), (1.75, 3.1, 1.5))


def barn(G):
    """The equipment barn: a red pole barn open across the front, three bays under a corrugated roof; a vintage
    tractor, stacked picking bins, a vineyard sprayer, a workbench under hung tools, and orchard ladders."""
    B = Build(G, "RidgeBarn")
    m = B.m
    W, D, EF, EB = 14.0, 8.0, 4.3, 3.3
    hw, hd = W / 2, D / 2
    B.box("t_gravel", (0, -0.1, -0.05), (W - 0.1, D - 0.1, 0.2))
    B.col((0, -0.1, -0.05), (W - 0.1, D - 0.1, 0.2))
    F = 0.05
    slope = lambda y: EF + (EB - EF) * (y + hd) / D
    B.box("t_siding_red", (0, hd - 0.06, EB / 2), (W, 0.12, EB)); B.col((0, hd - 0.06, EB / 2), (W, 0.12, EB))
    B.box("t_wood_old", (0, hd - 0.13, EB / 2), (W - 0.24, 0.02, EB))
    for s in (-1, 1):
        x = s * (hw - 0.06)
        m.prism("t_siding_red", [(-hd, 0), (hd, 0), (hd, EB), (-hd, EF)], 'x', x - 0.06, x + 0.06)
        x2 = s * (hw - 0.13)
        m.prism("t_wood_old", [(-hd + 0.02, 0.02), (hd - 0.13, 0.02), (hd - 0.13, EB - 0.02), (-hd + 0.02, EF - 0.02)], 'x', x2 - 0.01, x2 + 0.01)
        B.col((x, 0, EB / 2 + 0.3), (0.12, D, EB + 0.6))
        for y in (-hd, hd):
            B.box("t_trim", (s * hw, y, slope(y) / 2), (0.16, 0.16, slope(y)))
    B.box("t_stone", (0, hd + 0.02, 0.05), (W + 0.1, 0.2, 0.5))
    # (build 3729: the inside walls read as one flat tan board) dark nailer girts across the back and ends, studs between,
    # and weathered streaks where rain gets in under the eave
    for gz_ in (0.9, 1.95, 2.85):
        B.box("t_timber", (0, hd - 0.17, gz_), (W - 0.3, 0.08, 0.14))
        for s_ in (-1, 1):
            if gz_ < 2.9:
                B.box("t_timber", (s_ * (hw - 0.17), -0.3 if gz_ > 2.5 else 0, gz_), (0.08, D - 0.4 - (0.8 if gz_ > 2.5 else 0), 0.14))
    for k in range(13):
        x_ = -hw + 0.55 + k * (W - 1.1) / 12
        B.box("t_timber", (x_, hd - 0.16, EB / 2), (0.1, 0.06, EB - 0.1))
    for s_ in (-1, 1):
        for k in range(6):
            y_ = -hd + 0.8 + k * (D - 1.6) / 5
            B.box("t_timber", (s_ * (hw - 0.16), y_, slope(y_) / 2), (0.06, 0.1, slope(y_) - 0.1))
    for x in (-hw / 3, hw / 3):
        for y in (-hd + 0.12, 0.3):
            B.solid("t_timber", (x, y, slope(y) / 2 - 0.1), (0.24, 0.24, slope(y) - 0.1))
            for e in (-1, 1):
                m.beam("t_timber", (x, y, slope(y) - 1.0), (x + e * 0.7, y, slope(y) - 0.3), 0.11)
    for y in (-hd + 0.12, 0.3, hd - 0.25):
        B.box("t_timber", (0, y, slope(y) - 0.2), (W - 0.3, 0.16, 0.24))
    for k in range(15):
        x = -hw + 0.3 + k * (W - 0.6) / 14
        m.beam("t_timber", (x, -hd - 0.3, slope(-hd - 0.3) - 0.03), (x, hd + 0.2, slope(hd + 0.2) - 0.03), 0.07, 0.12)
    a = math.atan2(EB - EF, D)
    B.box("t_corr_old", (0, 0, (EF + EB) / 2 + 0.07), (W + 0.7, (D + 1.1) / math.cos(a), 0.04), rot=(a, 0, 0))
    B.box("t_trim", (0, -hd - 0.54, slope(-hd - 0.54) - 0.02), (W + 0.7, 0.05, 0.24))
    # (seventh pass) what the open front shows: a long shelf of cans, jugs and boxes on the back wall, coiled
    # rope and hose on pegs, feed sacks and oil drums in the corner, spare tires leaning
    by_ = hd - 0.3
    for x0_, x1_ in ((-6.4, -0.6), (0.6, 4.6)):
        B.box("t_wood_old", ((x0_ + x1_) / 2, by_ - 0.02, 2.45), (x1_ - x0_, 0.3, 0.04))
        n_ = int((x1_ - x0_) / 0.9)
        for k in range(n_ + 1):
            m.beam("t_iron", (x0_ + 0.1 + k * (x1_ - x0_ - 0.2) / n_, by_ + 0.13, 2.2), (x0_ + 0.1 + k * (x1_ - x0_ - 0.2) / n_, by_ - 0.12, 2.43), 0.025)
        x = x0_ + 0.25
        while x < x1_ - 0.25:
            t_ = B.rng.randrange(4)
            if t_ == 0:
                m.cyl(B.rng.choice(("t_rust", "t_iron", "t_green", "t_galv")), (x, by_ - 0.02, 2.47), 0.09, 0.2, sides=12)
            elif t_ == 1:
                B.box(B.rng.choice(("g_tan", "t_wood", "t_leather")), (x, by_ - 0.02, 2.57), (0.3, 0.22, 0.2))
            elif t_ == 2:
                m.cyl("t_galv", (x, by_ - 0.02, 2.47), 0.1, 0.26, sides=10, r1=0.05)
            x += B.rng.uniform(0.3, 0.55)
    for k, (x, c) in enumerate(((-5.6, "t_rope"), (-4.9, "t_green"), (-4.2, "t_rope"))):
        for j in range(4):
            m.cyl(c, (x, by_ + 0.1 - j * 0.025, 1.75), 0.24 - (j % 2) * 0.02, 0.025, sides=16, cap=False, rot=RX(90))
        B.box("t_wood", (x, by_ + 0.06, 1.98), (0.04, 0.2, 0.04))
    for k in range(7):                                                                     # feed sacks stacked
        B.box("g_tan", (-6.2 + (k % 2) * 0.08, 2.75 + (k % 3) * 0.04 - 0.0, F + 0.09 + k * 0.17), (0.5, 0.8, 0.17), rot=(0, 0, 0.06 * (k % 3 - 1)))
    B.col((-6.2, 2.78, 0.6), (0.6, 0.9, 1.2))
    for k, x in enumerate((-5.4, -4.75)):
        m.cyl(("t_blue", "t_rust")[k], (x, 3.2, F), 0.29, 0.88, sides=14)
        for hz in (0.25, 0.6):
            m.cyl("t_iron", (x, 3.2, F + hz), 0.3, 0.03, sides=14, cap=False)
        B.col((x, 3.2, 0.5), (0.58, 0.58, 0.9))
    # (B1984, fourth pass) so the back and ends are not blank slabs: battens over the board joints, a white-trimmed
    # sliding hay door with cross braces on its rail, two louvered vents, roof seams with rusty sheets, a back gutter
    zc = (EF + EB) / 2 + 0.07
    for k in range(24):
        x = -(W + 0.6) / 2 + k * (W + 0.6) / 23
        B.box("t_corr_old", (x, 0, zc + 0.045 / math.cos(a)), (0.035, (D + 1.1) / math.cos(a) - 0.02, 0.05), rot=(a, 0, 0))
    for k in range(3):
        x = -(W + 0.6) / 2 + (rng_ := B.rng).randrange(23) * (W + 0.6) / 23 + (W + 0.6) / 46
        y = rng_.uniform(-hd + 0.3, hd - 0.3)
        B.box("t_wood_old", (x, y, slope(y) + 0.07 + 0.035 / math.cos(a)), ((W + 0.6) / 23 - 0.05, rng_.uniform(0.4, 0.9), 0.006), rot=(a, 0, 0))
    for k in range(29):
        x = -hw + 0.25 + k * (W - 0.5) / 28
        if abs(x) > 1.75:
            B.box("t_siding_red", (x, hd + 0.015, EB / 2 + 0.2), (0.06, 0.03, EB - 0.5))
    for s in (-1, 1):
        for k in range(13):
            y = -hd + 0.3 + k * (D - 0.6) / 12
            B.box("t_siding_red", (s * (hw + 0.015), y, slope(y) / 2 + 0.12), (0.03, 0.06, slope(y) - 0.45))
        m.prism("t_trim", [(-hd - 0.1, EF + 0.02), (hd + 0.1, EB + 0.02), (hd + 0.1, EB - 0.14), (-hd - 0.1, EF - 0.14)], 'x', s * (hw + 0.03) - 0.02, s * (hw + 0.03) + 0.02)
        B.box("t_trim", (s * (hw + 0.03), 0.2, 2.75), (0.04, 0.9, 0.7))                     # louvered vent high on each end
        for q in range(6):
            B.box("t_wood_old", (s * (hw + 0.045), 0.2, 2.5 + q * 0.1), (0.04, 0.78, 0.035), rot=(0, s * 0.5, 0))
    B.box("t_trim", (0, hd + 0.02, EB / 2 + 0.25), (3.4, 0.05, EB - 0.6))                   # the hay door
    B.box("t_siding_red", (0, hd + 0.04, EB / 2 + 0.25), (3.1, 0.04, EB - 0.9))
    for e in (-1, 1):
        m.beam("t_trim", (-1.5, hd + 0.07, 0.72), (1.5, hd + 0.07, EB - 0.22), 0.1) if e > 0 else m.beam("t_trim", (-1.5, hd + 0.07, EB - 0.22), (1.5, hd + 0.07, 0.72), 0.1)
    B.box("t_iron", (0.9, hd + 0.08, EB - 0.02), (5.4, 0.05, 0.06))                        # its rail runs on to where the door slides
    for x in (-1.3, 1.3):
        B.box("t_iron", (x, hd + 0.08, EB - 0.1), (0.07, 0.04, 0.2))
    B.box("t_iron", (1.45, hd + 0.09, 1.6), (0.04, 0.05, 0.3))
    gz = EB - 0.16                                                                         # gutter along the low back eave
    B.box("t_iron", (0, hd + 0.62, gz - 0.02), (W + 0.6, 0.12, 0.022)); B.box("t_iron", (0, hd + 0.68, gz + 0.03), (W + 0.6, 0.02, 0.1))
    for g in (-1, 1):
        dx = g * (hw + 0.09)
        m.beam("t_iron", (dx, hd + 0.62, gz - 0.04), (dx, hd + 0.09, gz - 0.5), 0.075)
        B.box("t_iron", (dx, hd + 0.09, (gz - 0.5 + 0.3) / 2), (0.075, 0.075, gz - 0.8))
        m.beam("t_iron", (dx, hd + 0.09, 0.32), (dx, hd + 0.3, 0.12), 0.075)
        B.box("t_stone", (dx, hd + 0.5, -0.02), (0.34, 0.5, 0.1))
    B.col((0, 0, (EF + EB) / 2 + 0.35), (W + 0.6, D + 1.0, 0.3))
    tractor(B, 0.0, -0.9)
    # (after build 3713: the front of the left bay was bare floor) straw bales stacked in steps, twine round each,
    # two loose ones pulled down, and swept straw on the floor
    bw_, bd_, bh_, bale_ = 1.05, 0.5, 0.4, B.G["_bale"]                                    # the town's packed bales: soft corners, sunk twine, loose stalks (B2444)
    for kz, rows in enumerate((((0, 1, 2), (0, 1, 2), (0, 1, 2)), ((0, 1), (0, 1, 2)), ((0,), (0, 1)))):
        for ky, xs in enumerate(rows):
            for kx in xs:
                c = (-6.2 + kx * (bw_ + 0.02) + B.rng.uniform(-0.03, 0.03), -3.0 + ky * (bd_ + 0.02) + (3 - len(rows)) * 0.5, F + bh_ / 2 + kz * bh_)
                yw = B.rng.uniform(-0.04, 0.04)
                bale_(m, (c[0], c[1], c[2] - bh_ / 2), (yw, 0), 7 + kz * 9 + ky * 3 + kx, L=bw_, W=bd_, H=bh_)
    B.col((-5.15, -2.25, F + 0.6), (3.2, 1.6, 1.2))
    for (lx_, ly_, yw) in ((-3.3, -2.9, 0.5), (-2.9, -1.9, -0.3)):
        bale_(m, (lx_, ly_, F), (yw, 0), 51 + int(ly_ * 10), L=bw_, W=bd_, H=bh_)
        B.col((lx_, ly_, F + bh_ / 2), (0.9, 0.9, bh_))
    for q in range(26):
        B.box("t_hay", (B.rng.uniform(-6.4, -2.2), B.rng.uniform(-3.5, -0.9), F + 0.004), (B.rng.uniform(0.15, 0.5), B.rng.uniform(0.02, 0.05), 0.006), rot=(0, 0, B.rng.uniform(0, 3.1)))
    # stacked picking bins in the left bay
    for (bx, by, n) in ((-5.6, 2.6, 3), (-4.1, 2.6, 2), (-5.6, 1.1, 2)):
        for k in range(n):
            z = F + k * 0.72
            for s in (-1, 1):
                B.box("t_wood", (bx + s * 0.58, by, z + 0.38), (0.04, 1.2, 0.56))
                B.box("t_wood", (bx, by + s * 0.58, z + 0.38), (1.2, 0.04, 0.56))
                for q in (0.24, 0.42, 0.6):
                    B.box("t_wood_old", (bx, by + s * 0.602, z + q), (1.2, 0.006, 0.02))
                    B.box("t_wood_old", (bx + s * 0.602, by, z + q), (0.006, 1.2, 0.02))
                for s2 in (-1, 1):
                    B.box("t_wood_old", (bx + s * 0.6, by + s2 * 0.6, z + 0.38), (0.07, 0.07, 0.6))
                B.box("t_wood_old", (bx + s * 0.45, by, z + 0.05), (0.12, 1.2, 0.1))
            B.box("t_wood_old", (bx, by, z + 0.12), (1.16, 1.16, 0.04))
        B.col((bx, by, F + n * 0.36), (1.24, 1.24, n * 0.72))
    for k in range(6):                                                                 # empty lugs nested on the floor
        B.crate(-3.9 + 0.02 * (k % 2), 1.0, F + k * 0.13, 0.62, 0.44, 0.24, yaw=0.05 * (k % 3), grapes=False)
    B.col((-3.9, 1.0, F + 0.42), (0.62, 0.44, 0.84))
    # the sprayer: a tank on two wheels with a brass fan ring
    sx, sy = 4.7, 1.2
    m.cyl("t_galv", (sx, sy - 0.75, 0.95), 0.5, 1.5, sides=20, rot=RX(-90))
    for yy in (-0.6, 0.0, 0.6):
        m.cyl("t_iron", (sx, sy + yy - 0.02, 0.95), 0.507, 0.04, sides=20, cap=False, rot=RX(-90))
    m.cyl("t_iron", (sx, sy, 1.42), 0.14, 0.09, sides=14)
    for s in (-1, 1):
        wheel(m, (sx + s * 0.68, sy + 0.1, 0.4), 0.36, 0.16, "t_petal", 14)
        B.box("t_iron", (sx + s * 0.3, sy - 0.2, 0.46), (0.07, 2.6, 0.08))
        m.beam("t_iron", (sx + s * 0.3, sy - 1.5, 0.46), (sx, sy - 2.2, 0.42), 0.07)
    m.box("t_iron", (sx, sy + 0.1, 0.4), (1.2, 0.07, 0.07))
    m.cyl("t_petal", (sx, sy + 0.85, 0.95), 0.42, 0.18, sides=20, cap=False, rot=RX(-90))
    m.cyl("t_iron", (sx, sy + 0.8, 0.95), 0.1, 0.2, sides=10, rot=RX(-90))
    for k in range(6):
        q = math.pi * k / 3
        m.box("t_iron", (sx + 0.22 * math.cos(q), sy + 0.94, 0.95 + 0.22 * math.sin(q)), (0.32, 0.015, 0.09), rot=(0.4, -q, 0))
    m.box("t_iron", (sx, sy - 2.2, 0.21), (0.06, 0.06, 0.42))
    B.col((sx, sy - 0.4, 0.8), (1.6, 3.4, 1.6))
    # workbench along the back wall of the middle bay, tools on the boards over it
    B.table(0.0, hd - 0.55, F, 3.4, 0.7, 0.9, top="t_wood", leg="t_timber")
    B.box("t_iron", (-1.2, hd - 0.75, F + 1.0), (0.16, 0.3, 0.18)); B.box("t_iron", (-1.2, hd - 0.95, F + 1.03), (0.2, 0.06, 0.12))   # a vise
    B.box("t_red", (1.0, hd - 0.5, F + 1.0), (0.5, 0.24, 0.2))
    m.cyl("t_galv", (0.3, hd - 0.5, F + 0.9), 0.13, 0.24, sides=14, r1=0.16)
    for k in range(3):
        m.cyl(("t_green", "t_rust", "t_blue")[k], (-0.6 + k * 0.2, hd - 0.42, F + 0.9), 0.06, 0.16, sides=12)
    wy = hd - 0.16
    for k, x in enumerate((-1.6, -1.2, -0.8, 0.9, 1.3, 1.7)):
        m.beam("t_wood", (x, wy, 2.55), (x, wy, 1.6), 0.03)
        if k % 3 == 0:
            B.box("t_iron", (x, wy, 1.5), (0.22, 0.03, 0.26))
        elif k % 3 == 1:
            B.box("t_iron", (x, wy - 0.02, 1.58), (0.34, 0.03, 0.05))
            for j in range(6):
                B.box("t_iron", (x - 0.14 + j * 0.056, wy - 0.05, 1.54), (0.012, 0.08, 0.03))
        else:
            for j in (-0.07, 0, 0.07):
                B.box("t_iron", (x + j, wy, 1.46), (0.015, 0.02, 0.28))
        B.box("t_iron", (x, wy + 0.01, 2.45), (0.09, 0.05, 0.02))
    for k in range(18):                                                                # a coil of trellis wire on a peg
        a_, b_ = 2 * math.pi * k / 18, 2 * math.pi * (k + 1) / 18
        for rr in (0.2, 0.23):
            m.beam("t_galv", (0.05 + rr * math.cos(a_), wy, 2.05 + rr * math.sin(a_)), (0.05 + rr * math.cos(b_), wy, 2.05 + rr * math.sin(b_)), 0.014)
    # two ladders leaning on the right-hand back wall, bundled posts beside them
    for x in (3.0, 6.1):
        for s in (-1, 1):
            m.beam("t_wood", (x + s * 0.23, hd - 1.0, F), (x + s * 0.19, hd - 0.2, 2.9), 0.05)
        for j in range(9):
            t = (j + 0.7) / 9.6
            m.beam("t_wood_old", (x - 0.22, hd - 1.0 + 0.8 * t, F + 2.85 * t), (x + 0.22, hd - 1.0 + 0.8 * t, F + 2.85 * t), 0.032)
    for k in range(11):
        m.cyl("t_timber", (4.0 + (k % 4) * 0.14 + 0.07 * (k // 4), hd - 0.35 - 0.1 * (k // 4), F), 0.055, 2.3, sides=8, r1=0.05)
    B.col((4.25, hd - 0.4, 1.1), (0.75, 0.5, 2.2))
    for x in (-hw * 2 / 3, 0.0, hw * 2 / 3):
        B.pendant(x, -0.6, slope(-0.6) - 0.05, 3.0, "t_iron")
    # Outside (B1984, the 85% pass): weeds along the walls, a rusty drum and a stack of pallets at the side
    rng = B.rng
    for k in range(40):
        side = k % 3
        px, py = (rng.uniform(-hw, hw), hd + rng.uniform(0.15, 0.4)) if side == 0 else ((1 if side == 1 else -1) * (hw + rng.uniform(0.12, 0.35)), rng.uniform(-hd + 0.3, hd))
        weed(m, px, py, rng, rng.uniform(0.2, 0.42))
    m.cyl("t_rust", (hw + 0.55, hd - 0.7, -0.3), 0.29, 1.18, sides=14)
    for hz in (0.02, 0.3, 0.58):
        m.cyl("t_iron", (hw + 0.55, hd - 0.7, hz), 0.3, 0.03, sides=14, cap=False)
    B.col((hw + 0.55, hd - 0.7, 0.44), (0.58, 0.58, 0.88))
    for k in range(5):
        z = -0.02 + k * 0.15
        for q in (-0.5, -0.25, 0.0, 0.25, 0.5):
            B.box("t_wood_old", (hw + 0.85, 0.6 + q, z + 0.12), (1.1, 0.14, 0.022), rot=(0, 0, 0.03 * (k % 2)))
        for q in (-0.48, 0.0, 0.48):
            B.box("t_wood_old", (hw + 0.85 + q, 0.6, z + 0.055), (0.09, 1.1, 0.09), rot=(0, 0, 0.03 * (k % 2)))
    B.col((hw + 0.85, 0.6, 0.36), (1.12, 1.14, 0.76))
    # A galvanized water tank on a timber stand beside the barn, and a pile of spare trellis posts (second pass)
    tx, ty = -hw - 2.4, 1.2
    for sx in (-1, 1):
        for sy in (-1, 1):
            B.box("t_timber", (tx + sx * 0.8, ty + sy * 0.8, 1.05), (0.16, 0.16, 3.1))
            B.col((tx + sx * 0.8, ty + sy * 0.8, 1.3), (0.2, 0.2, 2.6))
        m.beam("t_timber", (tx + sx * 0.8, ty - 0.8, 0.5), (tx + sx * 0.8, ty + 0.8, 2.3), 0.08)
        m.beam("t_timber", (tx - 0.8, ty + sx * 0.8, 2.3), (tx + 0.8, ty + sx * 0.8, 0.5), 0.08)
    B.box("t_wood_old", (tx, ty, 2.66), (2.1, 2.1, 0.12))
    m.cyl("t_corr", (tx, ty, 2.72), 0.95, 1.5, sides=20)
    m.cyl("t_corr", (tx, ty, 4.22), 0.98, 0.34, sides=20, r1=0.08)
    for hz in (2.8, 3.45, 4.12):
        m.cyl("t_iron", (tx, ty, hz), 0.965, 0.05, sides=20, cap=False)
    B.box("t_iron", (tx + 0.98, ty, 1.45), (0.05, 0.05, 2.9))
    B.box("t_iron", (tx + 1.08, ty, 0.42), (0.2, 0.05, 0.05))
    for k in range(11):
        r = rng.uniform(0.045, 0.06)
        m.cyl("t_wood_old", (hw + 1.9 + (k % 4) * 0.13 + (k // 4) * 0.06, -3.0, 0.02 + (k // 4) * 0.11 + r), r, 2.5, sides=7, rot=Matrix.Rotation(math.radians(-90 + rng.uniform(-2, 2)), 4, 'X'))
    B.col((hw + 2.1, -1.75, 0.18), (0.6, 2.5, 0.36))
    # (build 3738: bare pale yard before the barn) an old post-and-rail fence running out from the left corner, a plank
    # trough against it, spare rails leaning on it, weeds at the post feet
    fx_ = -hw - 0.6
    for k in range(5):
        fy_ = -hd - 0.3 - k * 2.1
        B.box("t_wood_old", (fx_, fy_, 0.62), (0.13, 0.13, 1.34), rot=(B.rng.uniform(-0.03, 0.03), B.rng.uniform(-0.03, 0.03), 0))
        weed(m, fx_ + 0.12, fy_ + 0.1, B.rng, 0.34); weed(m, fx_ - 0.14, fy_ - 0.12, B.rng, 0.28)
        if k < 4:
            for rz_ in (0.45, 0.82, 1.16):
                m.beam("t_wood_old", (fx_ + 0.07, fy_ + 0.05, rz_ + B.rng.uniform(-0.02, 0.02)), (fx_ + 0.07, fy_ - 2.15, rz_ + B.rng.uniform(-0.02, 0.02)), 0.085)
    B.col((fx_, -hd - 0.3 - 4.2, 0.65), (0.25, 8.7, 1.3))
    ty_ = -hd - 3.4
    for sx_ in (-0.24, 0.24):
        B.box("t_wood_old", (fx_ + 0.55 + sx_, ty_, 0.32), (0.04, 2.0, 0.36))
    for sy_ in (-0.98, 0.98):
        B.box("t_wood_old", (fx_ + 0.55, ty_ + sy_, 0.32), (0.52, 0.05, 0.4))
        B.box("t_wood_old", (fx_ + 0.55, ty_ + sy_ * 0.8, 0.09), (0.6, 0.1, 0.18))
    B.box("t_wood_old", (fx_ + 0.55, ty_, 0.17), (0.5, 1.96, 0.04))
    B.box("t_water", (fx_ + 0.55, ty_, 0.44), (0.44, 1.92, 0.01))
    B.col((fx_ + 0.55, ty_, 0.26), (0.6, 2.05, 0.52))
    for k in range(3):
        m.beam("t_wood_old", (fx_ - 0.5 - k * 0.07, -hd - 6.2 - k * 0.25, 0.04), (fx_ - 0.08, -hd - 6.0 - k * 0.3, 1.2), 0.08)
    # (Dec 31 evening) a hay wagon parked beside the barn: plank bed on iron-tired wheels, stake sides, a draw tongue
    # resting on a block, and a part load of straw bales
    wx, wy, bz = hw + 3.4, 1.0, 0.86
    B.box("t_wood_old", (wx, wy, bz), (1.7, 3.8, 0.07))
    for q in range(8):
        B.box("t_timber", (wx - 0.74 + q * 0.211, wy, bz + 0.037), (0.012, 3.8, 0.006))
    for sx_ in (-0.62, 0.62):
        B.box("t_timber", (wx + sx_, wy, bz - 0.1), (0.1, 3.7, 0.14))
    for ay in (-1.25, 1.25):
        B.box("t_iron", (wx, wy + ay, 0.52), (1.9, 0.07, 0.07))
        B.box("t_timber", (wx, wy + ay, bz - 0.22), (1.5, 0.14, 0.12))
        for sx_ in (-1, 1):
            # (build 3738: the wheels were black rubber tires, a solid dark disc up close) wooden wagon wheels:
            # felloes in twelve pieces under an iron tire, a turned hub, twelve spokes
            cx_, cy2, R_ = wx + sx_ * 0.98, wy + ay, 0.52
            for k in range(12):
                q = 2 * math.pi * k / 12
                seg = 2 * (R_ - 0.04) * math.tan(math.pi / 12) + 0.012
                B.box("t_wood_old", (cx_, cy2 + (R_ - 0.045) * math.cos(q), 0.52 + (R_ - 0.045) * math.sin(q)), (0.075, seg, 0.07), rot=(q + math.pi / 2, 0, 0))
                B.box("t_iron", (cx_, cy2 + (R_ - 0.004) * math.cos(q), 0.52 + (R_ - 0.004) * math.sin(q)), (0.082, seg + 0.02, 0.012), rot=(q + math.pi / 2, 0, 0))
            for k in range(6):
                B.box("t_wood", (cx_, cy2, 0.52), (0.04, 2 * R_ - 0.12, 0.04), rot=(math.pi * k / 6 + 0.13, 0, 0))
            m.cyl("t_wood_old", (cx_ - 0.11, cy2, 0.52), 0.085, 0.22, sides=10, rot=RY(90))
            m.cyl("t_iron", (cx_ + sx_ * 0.1 - 0.02, cy2, 0.52), 0.05, 0.04, sides=8, rot=RY(90))
    for sy_ in (-1.85, 1.85):
        for sx_ in (-0.78, 0.0, 0.78):
            B.box("t_wood_old", (wx + sx_, wy + sy_, bz + 0.55), (0.07, 0.05, 1.1))
        for hz in (0.45, 0.95):
            B.box("t_wood_old", (wx, wy + sy_, bz + hz), (1.7, 0.03, 0.12))
    m.beam("t_timber", (wx, wy - 1.3, 0.55), (wx, wy - 3.6, 0.3), 0.09)
    B.box("t_wood_old", (wx, wy - 3.55, 0.1), (0.3, 0.3, 0.3))
    for k, (ox, oy, oz) in enumerate(((-0.3, 1.2, 0), (0.25, 0.65, 0), (-0.3, 0.1, 0), (-0.05, 0.9, 1), (0.28, -0.45, 0))):
        B.G["_bale"](m, (wx + ox * 1.0, wy + oy, bz + 0.04 + oz * 0.4), (0.06 * (k % 3 - 1) + (1.57 if k == 4 else 0), 0), 71 + k, L=1.05, W=0.5, H=0.4)
    for k in range(14):
        B.box("t_hay", (wx + rng.uniform(-0.8, 0.8), wy + rng.uniform(-1.8, 1.8), bz + 0.04), (rng.uniform(0.15, 0.4), 0.03, 0.006), rot=(0, 0, rng.uniform(0, 3)))
    B.col((wx, wy, 0.75), (2.1, 3.9, 1.5))
    spots = []                                                                         # (toward 88%) a creeper up the end wall by the tank
    creeper(B, spots, 'y', -hw - 0.03, -1, -1.9, 3.5, 0.3, avoid=((-0.3, 0.7, 2.3, 3.2),), top=lambda a: slope(a) - 0.2)
    shrub(B, spots, -hw - 0.7, -3.2, 0.55, 0.9)
    obs, cols = B.done()
    return obs + [leaf_cards(G, "BarnCreeper", spots, rng)], cols


def bunkhouse(G):
    """The pickers' bunkhouse: sage boards, a tin roof and a railed porch with a long bench; inside, four bunk beds
    with quilts, a table and benches, a woodstove, pegs with hats and coats, a washstand."""
    B = Build(G, "RidgeBunkhouse")
    m = B.m
    W, D, T, F, EH = 12.0, 6.6, 0.2, 0.2, 3.1
    hw, hd = W / 2, D / 2
    B.inside = (-hw + T + 0.01, hw - T - 0.01, -hd + T + 0.01, hd - T - 0.01, F + 0.004, EH - 0.05)
    B.box("t_stone", (0, 0, F / 2 - 0.2), (W - 0.02, D - 0.02, F + 0.38))
    B.box("t_floorboards", (0, 0, F - 0.02), (W - 2 * T + 0.02, D - 2 * T + 0.02, 0.05))
    B.col((0, 0, F / 2), (W, D, F + 0.01))
    F += 0.005
    wall = lambda axis, pos, a0, a1, out, op: B.wall(axis, pos, a0, a1, F, EH, T, "t_siding_sage", "t_siding", out, op)
    wall("x", -hd + T / 2, -hw, hw, -1, [(0, 1.3, F, 2.35, "door"), (-3.6, 1.2, 1.05, 2.25, "window"), (3.6, 1.2, 1.05, 2.25, "window")])
    wall("x", hd - T / 2, -hw, hw, 1, [(-4.4, 0.9, 1.75, 2.45, "window"), (0.0, 1.1, 1.1, 2.2, "window"), (4.4, 0.9, 1.75, 2.45, "window")])
    for s in (-1, 1):
        wall("y", s * (hw - T / 2), -hd + T, hd - T, s, [(0, 0.9, 1.1, 2.2, "window")])
        for y in (-hd, hd):
            B.box("t_trim", (s * (hw + 0.01), y, EH / 2 + 0.1), (0.13, 0.13, EH - 0.1))
    B.roof_x("t_corr_old", "t_siding_sage", W, D, EH, 1.9, wall_t=T, t=0.06)
    ceil = EH - 0.02
    B.box("t_siding", (0, 0, ceil + 0.04), (W - 2 * T, D - 2 * T, 0.08))
    for x in (-4, -1.4, 1.4, 4):
        B.box("t_wood_old", (x, 0, ceil - 0.08), (0.16, D - 2 * T, 0.16))
    B.box("t_wood", (0.67, -hd + T + 0.62, F + 1.05), (0.05, 1.2, 2.1))
    B.porch(-hw + 0.1, hw - 0.1, -hd, 2.0, F - 0.005, 2.55, "t_corr_old", [-5.7, -3.4, -1.1, 1.1, 3.4, 5.7], rail_gaps=(0.0,))
    B.bench(-5.2, -hd - 0.3, -1.6, -hd - 0.3, F, 0, -1, back=False)
    B.bench(2.2, -hd - 0.3, 4.6, -hd - 0.3, F, 0, -1, back=False)
    B.barrel((5.3, -hd - 0.45, F)); B.col((5.3, -hd - 0.45, F + 0.46), (0.7, 0.7, 0.92))
    B.wall_lantern(0.95, -hd, 2.1, 0, -0.22)
    B.crate(5.2, -hd - 1.25, F, yaw=0.2); B.crate(5.25, -hd - 1.25, F + 0.3, yaw=0.0)
    # bunks: two along the back wall at each end
    quilts = ("t_rug_rust", "t_rug_blue", "t_rug_sage", "g_tan")
    k = 0
    for s in (-1, 1):
        for bx in (s * (hw - T - 0.55), s * (hw - T - 2.05)):
            by = hd - T - 1.05
            for px in (-0.47, 0.47):
                for py in (-0.98, 0.98):
                    B.box("t_wood", (bx + px, by + py, F + 1.05), (0.08, 0.08, 2.1))
            for z in (0.42, 1.62):
                B.box("t_wood", (bx, by, F + z - 0.06), (0.9, 1.98, 0.1))
                q = (k + (z > 1) * 2) % 4
                G["_cushion"](m, "t_linen", (bx, by, F + z + 0.07), (0.84, 1.88, 0.18), nu=20)            # the mattress
                band, line = quilts[q], ("g_tan", "t_rug_sage", "g_tan", "t_rug_rust")[q]
                B.quilt(bx, by - 0.93, by + 0.40, 0.44, F + z + 0.175, 0.2, ["t_linen", band, line, band, band, line, band, band, line, band], seed=k + z)
                G["_cushion"](m, "t_linen", (bx + 0.03 * (-1) ** k, by + 0.68, F + z + 0.215), (0.64, 0.38, 0.16), rot=RX(7))
                B.box("t_wood", (bx, by + 0.98, F + z + 0.2), (0.94, 0.05, 0.4))
                B.box("t_wood", (bx, by - 0.98, F + z + 0.02), (0.94, 0.05, 0.24))
            B.box("t_wood", (bx - s * 0.47, by - 0.1, F + 1.84), (0.05, 1.5, 0.08))
            for j in range(5):
                B.box("t_wood_old", (bx, by - 1.03, F + 0.62 + j * 0.27), (0.34, 0.04, 0.04))
            for e in (-0.18, 0.18):
                B.box("t_wood_old", (bx + e, by - 1.03, F + 1.07), (0.04, 0.05, 1.55))
            B.col((bx, by, F + 0.26), (1.02, 2.06, 0.52))
            B.col((bx, by, F + 1.8), (0.56, 1.9, 0.5))                                   # the upper bunk, clear of a sitter's head below
            G["seats_along"](bx - s * 0.43, by - 0.7, bx - s * 0.43, by + 0.4, F + 0.56, -s, 0, 0.45, 0.56, back=False)
            trunk(B, bx, by - 0.55, F + 0.004, 0.7, 0.45, 0.28, ("t_green", "t_leather", "g_leather")[int(abs(bx * 7)) % 3], "t_hoop")              # a trunk under the bunk
            k += 1
    # table, benches, stove, washstand, pegs
    B.table(-0.1, 0.55, F, 2.2, 0.85)
    B.bench(-1.1, -0.1, 0.9, -0.1, F, 0, 1); B.bench(-1.1, 1.2, 0.9, 1.2, F, 0, -1)
    for x, y in ((-0.8, 0.35), (-0.1, 0.75), (0.55, 0.4)):
        m.cyl("t_blue", (x, y, F + 0.76), 0.045, 0.09, sides=12)
        m.cyl("t_white", (x + 0.24, y, F + 0.76), 0.12, 0.012, sides=18, r1=0.13)
    m.cyl("g_clay", (-0.1, 0.45, F + 0.76), 0.13, 0.08, sides=16, r1=0.18)
    for j in range(34):
        r_, a_ = 0.115 * math.sqrt((j + 0.5) / 34), j * 2.4
        blob(m, "t_grape", (-0.1 + r_ * math.cos(a_), 0.45 + r_ * math.sin(a_), F + 0.875 - 2.6 * r_ * r_ + 0.006 * (j % 3)), (0.0155,) * 3, B.rng, 0.03, 1)
    B.stove(-hw + T + 0.7, -hd + T + 0.75, F, EH + 0.9)
    m.cyl("t_iron", (-hw + T + 0.7, -hd + T + 0.75, EH), 0.085, 1.6, sides=10)
    m.cyl("t_iron", (-hw + T + 0.7, -hd + T + 0.75, EH + 1.6), 0.15, 0.1, sides=10, r1=0.03)
    wx = hw - T - 0.45
    B.table(wx, -hd + T + 0.75, F, 0.6, 0.9, 0.85)
    m.cyl("t_white", (wx, -hd + T + 0.65, F + 0.85), 0.15, 0.1, sides=18, r1=0.21)
    m.cyl("t_white", (wx, -hd + T + 1.05, F + 0.85), 0.08, 0.26, sides=14, r1=0.06)
    B.box("t_wood", (hw - T - 0.03, -hd + T + 0.75, F + 1.5), (0.04, 0.5, 0.62)); B.box("lamp_glass", (hw - T - 0.053, -hd + T + 0.75, F + 1.5), (0.006, 0.42, 0.54))
    B.box("t_wood_old", (-1.9, -hd + T + 0.03, F + 1.72), (1.5, 0.04, 0.12))
    for j, c in enumerate(("t_blue", "g_tan", "t_red", "t_leather")):
        x = -2.45 + j * 0.37
        B.box("t_wood", (x, -hd + T + 0.09, F + 1.72), (0.03, 0.1, 0.03))
        if j % 2:                                                                      # a straw hat, else a coat
            m.cyl("g_tan", (x, -hd + T + 0.07, F + 1.66), 0.19, 0.012, sides=20, rot=RX(-80))
            m.cyl("g_tan", (x, -hd + T + 0.07, F + 1.66), 0.1, 0.11, sides=16, r1=0.08, rot=RX(-80))
        else:
            G["_hung_coat"](m, ("t_weave_blue", "", "t_weave_dark")[j], (x, -hd + T + 0.115, F + 1.74), math.pi, long=0.96, wide=0.42, seed=j)
    B.rug(0.1, -1.35, F, 1.9, 1.2, "t_rug_blue")
    # (B1984, fifth pass) the inside lived in: baseboards, curtains, rag rugs by the bunks, boots, a shelf of tin
    # cups and tins, a lantern on the table, a broom, a wood box by the stove, a calendar and a mirror
    ix, iy = hw - T, hd - T
    B.trimmed(-ix, ix, -iy, iy, F, dado=1.0, door=(0, 1.3), mat="t_wood")
    dx_, dy_ = -1.9, iy - 0.3                                                              # (eighth pass) a dresser with basin, pitcher and mirror
    B.box("t_wood_old", (dx_, dy_, F + 0.45), (1.1, 0.5, 0.9)); B.box("t_wood", (dx_, dy_ - 0.01, F + 0.92), (1.18, 0.56, 0.04))
    for j in range(3):
        B.box("t_wood", (dx_, dy_ - 0.255, F + 0.2 + j * 0.27), (1.0, 0.012, 0.22))
        for e in (-0.3, 0.3):
            B.box("t_iron", (dx_ + e, dy_ - 0.27, F + 0.2 + j * 0.27), (0.08, 0.02, 0.02))
    m.cyl("t_white", (dx_ - 0.2, dy_, F + 0.94), 0.12, 0.1, sides=18, r1=0.2); m.cyl("t_white", (dx_ + 0.3, dy_ + 0.05, F + 0.94), 0.09, 0.26, sides=14, r1=0.06)
    B.box("t_white", (dx_ + 0.05, dy_ - 0.2, F + 0.95), (0.3, 0.12, 0.02))
    B.box("t_timber", (dx_, iy - 0.02, F + 1.6), (0.56, 0.04, 0.72)); B.box("lamp_glass", (dx_, iy - 0.045, F + 1.6), (0.46, 0.008, 0.62))
    B.col((dx_, dy_, F + 0.47), (1.18, 0.56, 0.94))
    sx_, sy_ = 1.9, iy - 0.2                                                               # open shelves of folded blankets, a lantern on top
    for e in (-0.55, 0.55):
        B.box("t_wood_old", (sx_ + e, sy_, F + 0.8), (0.04, 0.36, 1.6))
    for j in range(5):
        B.box("t_wood_old", (sx_, sy_, F + 0.04 + j * 0.39), (1.1, 0.36, 0.035))
        if j < 4:
            for q in range(3):
                if (j + q) % 4:
                    B.box(("t_rug_rust", "t_rug_blue", "g_cream", "t_rug_sage", "g_tan")[(j * 2 + q) % 5], (sx_ - 0.34 + q * 0.34, sy_ - 0.02, F + 0.06 + j * 0.39 + 0.1), (0.3, 0.3, 0.16 + 0.04 * ((j + q) % 2)))
    m.cyl("t_iron", (sx_ + 0.3, sy_, F + 1.62), 0.07, 0.05, sides=10); m.cyl("lamp_glass", (sx_ + 0.3, sy_, F + 1.67), 0.05, 0.14, sides=10, r1=0.035); m.cyl("t_iron", (sx_ + 0.3, sy_, F + 1.81), 0.055, 0.04, sides=10, r1=0.01)
    for q in range(4):
        B.box(("t_leather", "t_red", "t_green", "g_tan")[q], (sx_ - 0.35 + q * 0.05, sy_, F + 1.72), (0.045, 0.2, 0.26 - q * 0.02))
    B.col((sx_, sy_, F + 0.8), (1.14, 0.38, 1.6))
    for sg in (-1, 1):                                                                     # (tenth pass) curtains on the end windows
        B.curtains("y", sg * ix, 0, 0.9, 1.1, 2.2, -sg, "t_rug_rust")
    B.box("t_rope", (-2.7, 1.2, F + 2.5), (2.4, 0.012, 0.012))                               # a line of washing strung between the beams
    for j, (c, w_, h_) in enumerate((("g_cream", 0.085, 0.34), ("g_cream", 0.085, 0.34), ("t_linen", 0.44, 0.50), ("g_tan", 0.085, 0.30), ("g_tan", 0.085, 0.30), ("t_linen", 0.40, 0.58))):
        wx_ = -3.72 + j * 0.42
        if w_ < 0.2:                                                                       # a sock, pegged by its top
            sock(m, "t_wool_gray" if c == "g_cream" else "t_linen", wx_, 1.2, F + 2.51, h_ * 0.86, yaw=(-9, 6, 0, 12, -7, 0)[j], band="t_rug_rust" if c == "g_cream" else "t_blue")
        else:                                                                              # a towel folded over the line
            st = (0.0, 0.0, 0.06, 0.0, 0.0, -0.05)[j]                                         # its folds gather under the pegs and its hem hangs uneven
            G["_cloth"](m, [c], lambda u, v, x=wx_, w_=w_, h_=h_, j=j, st=st: (x + (u - 0.5) * w_ * (1 - 0.10 * v), 1.2 + (0.008 + 0.034 * v) * math.sin(u * 15 + j * 2 + 1.2 * v) + 0.012 * math.sin(u * 6 + j) * v + 0.006,
                        F + 2.505 - h_ * v * (1 + st * (u - 0.5) * 2) - 0.03 * math.sin(u * math.pi) * (1 - v) ** 2), 24, 9, thick=0.007)
            for hv in (0.86, 0.91):                                                        # woven bands near the hem
                G["_cloth"](m, ["t_rug_blue" if j == 2 else "t_rug_rust"], lambda u, v, x=wx_, w_=w_, h_=h_, j=j, st=st, hv=hv: (x + (u - 0.5) * w_ * (1 - 0.10 * (hv + v * 0.025)) * 1.002, 1.2 + (0.008 + 0.034 * (hv + v * 0.025)) * math.sin(u * 15 + j * 2 + 1.2 * (hv + v * 0.025)) + 0.012 * math.sin(u * 6 + j) * (hv + v * 0.025) + 0.006,
                            F + 2.505 - h_ * (hv + v * 0.025) * (1 + st * (u - 0.5) * 2)), 24, 1, thick=0.0115)
        for e in (-0.38, 0.38):
            B.box("t_wood", (wx_ + e * w_, 1.2, F + 2.50), (0.012, 0.022, 0.06))
    for j, (x, c) in enumerate(((2.65, "t_leather"), (2.95, "t_blue"), (3.2, "g_tan"))):       # coats and a hat on pegs by the shelf
        B.box("t_wood", (x, iy - 0.05, F + 1.75), (0.03, 0.1, 0.03))
        if j < 2:
            G["_hung_coat"](m, ("g_leather", "t_weave_blue")[j], (x, iy - 0.115, F + 1.76), 0.0, long=0.92 + 0.1 * j, wide=0.42, seed=8 + j)
        else:
            m.cyl(c, (x, iy - 0.07, F + 1.7), 0.19, 0.012, sides=20, rot=RX(80)); m.cyl(c, (x, iy - 0.07, F + 1.7), 0.1, 0.11, sides=16, r1=0.08, rot=RX(80))
    B.box("t_wood_old", (2.92, iy - 0.03, F + 1.78), (0.8, 0.03, 0.1))
    trunk(B, 0, iy - 0.27, F)                                                              # a steamer trunk under the window
    blob(m, "t_rug_rust", (0.1, iy - 0.27, F + 0.5), (0.36, 0.2, 0.06), B.rng, 0.15, 2)
    B.col((0, iy - 0.27, F + 0.25), (1.0, 0.48, 0.5))
    m.cyl("t_timber", (0, iy - 0.02, F + 2.55), 0.17, 0.05, sides=20, rot=RX(90)); m.cyl("g_cream", (0, iy - 0.075, F + 2.55), 0.14, 0.008, sides=20, rot=RX(90))   # wall clock
    m.beam("g_black", (0, iy - 0.09, F + 2.55), (0.06, iy - 0.09, F + 2.63), 0.01); m.beam("g_black", (0, iy - 0.09, F + 2.55), (-0.09, iy - 0.09, F + 2.55), 0.01)
    m.cyl("t_blue", (0.9, 0.7, F + 0.76), 0.08, 0.2, sides=12, r1=0.055); m.beam("t_blue", (0.97, 0.7, F + 0.88), (1.07, 0.7, F + 0.94), 0.02); m.cyl("t_blue", (0.9, 0.7, F + 0.96), 0.03, 0.03, sides=8)   # enamel coffeepot
    B.box("g_cream", (-0.95, 0.82, F + 0.765), (0.42, 0.3, 0.008), rot=(0, 0, 0.15))          # a newspaper
    for q in range(5):
        B.box("g_black", (-0.95, 0.72 + q * 0.045, F + 0.77), (0.34, 0.012, 0.002), rot=(0, 0, 0.15))
    B.chair(-3.9, -2.2, F, -1, 0.2); B.col((-3.9, -2.2, F + 0.23), (0.44, 0.44, 0.46))        # a chair pulled up to the stove
    B.picture("x", iy, -2.95, F + 1.85, -1, 0.3, 0.38, art="g_tan", sky="g_cream")
    gx_, gy_ = -3.05, iy - 0.14                                                            # a guitar stood in the corner by the bunks
    guitar(m, gx_, gy_ - 0.16, F + 0.004, 9)
    for x in (-3.6, 3.6):
        B.curtains("x", -iy, x, 1.2, 1.05, 2.25, 1, "t_rug_rust")
    B.curtains("x", iy, 0, 1.1, 1.1, 2.2, -1, "t_rug_rust")
    for sg in (-1, 1):
        G["_rag_rug"](m, (sg * 4.45, 0.45, F + 0.002), 1.15, 0.46, rings=8)
        for j, bx in enumerate((sg * (ix - 0.55), sg * (ix - 2.05))):                       # boots at the foot of each bunk
            for e in (-0.1, 0.1):
                boot(m, bx + 0.3 + e * 0.75, iy - 2.14 + 0.03 * (e > 0), F + 0.004, e * 90 + (j * 2 - 1) * 8, "t_leather" if (j + (sg > 0)) % 2 else "g_leather", slouch=0.012 * (1 if e > 0 else -1) * j)
            G["_cushion"](m, ("t_weave_blue", "g_tan", "t_weave_red", "t_linen")[(j + (sg > 0) * 2)], (bx - 0.1, iy - 1.45, F + 0.625), (0.34, 0.28, 0.06), rot=RZ(12))   # a folded shirt on the quilt
    B.box("t_wood_old", (1.95, -iy + 0.09, F + 1.62), (1.4, 0.18, 0.035))
    for b in (1.45, 2.45):
        m.beam("t_iron", (b, -iy + 0.02, F + 1.42), (b, -iy + 0.16, F + 1.6), 0.02)
    for j in range(6):
        m.cyl("t_galv", (1.4 + j * 0.16, -iy + 0.1, F + 1.64), 0.04, 0.085, sides=10)
    for j, c in enumerate(("t_red", "t_blue", "g_cream")):
        m.cyl(c, (2.42 + j * 0.0, -iy + 0.1, F + 1.64 + j * 0.105), 0.06, 0.1, sides=12)
    m.cyl("t_iron", (0.45, 0.72, F + 0.76), 0.06, 0.05, sides=10); m.cyl("lamp_bulb", (0.45, 0.72, F + 0.81), 0.045, 0.13, sides=10, r1=0.03)
    m.cyl("t_iron", (0.45, 0.72, F + 0.94), 0.05, 0.03, sides=10, r1=0.01); m.beam("t_iron", (0.39, 0.72, F + 0.8), (0.45, 0.72, F + 1.04), 0.008); m.beam("t_iron", (0.51, 0.72, F + 0.8), (0.45, 0.72, F + 1.04), 0.008)
    wbx, wby = -ix + 1.75, -iy + 0.4                                                       # the wood box
    for e in (-1, 1):
        B.box("t_wood_old", (wbx + e * 0.38, wby, F + 0.22), (0.03, 0.5, 0.44)); B.box("t_wood_old", (wbx, wby + e * 0.24, F + 0.22), (0.78, 0.03, 0.44))
    for j in range(8):
        m.cyl(("t_wood", "t_timber")[j % 2], (wbx - 0.3 + (j % 4) * 0.19, wby - 0.21, F + 0.2 + (j // 4) * 0.15), 0.075, 0.42, sides=7, rot=RX(-90))
    B.col((wbx, wby, F + 0.25), (0.8, 0.52, 0.5))
    m.beam("t_wood", (ix - 0.06, -1.5, F + 0.02), (ix - 0.2, -1.5, F + 1.35), 0.03)          # a broom leaning by the washstand
    B.box("g_tan", (ix - 0.065, -1.5, F + 0.13), (0.07, 0.3, 0.26), rot=(0, 0.1, 0))
    B.box("t_white", (-ix + 0.02, 1.05, F + 1.6), (0.012, 0.34, 0.48)); B.box("t_red", (-ix + 0.022, 1.05, F + 1.79), (0.012, 0.34, 0.1))   # a calendar
    B.picture("y", ix, 0.95, F + 1.6, -1, 0.5, 0.4)
    B.pendant(0, 0.5, ceil, 2.2, "t_iron"); B.pendant(-3.6, -0.9, ceil, 2.25, "t_iron"); B.pendant(3.6, -0.9, ceil, 2.25, "t_iron")
    # Outside (B1984, the 85% pass): split firewood stacked on the back wall, a wash line with the pickers' shirts
    # off the end wall, a tin tub, weeds at the wall foot
    rng = B.rng
    for row in range(5):
        for k in range(12):
            r = rng.uniform(0.07, 0.1)
            m.cyl(rng.choice(("t_wood", "t_wood_old", "t_timber")), (1.2 + k * 0.19 + (row % 2) * 0.09, hd + 0.06, 0.02 + row * 0.17 + r), r, 0.42, sides=7,
                  rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    for x in (1.1, 3.55):
        B.box("t_wood_old", (x, hd + 0.27, 0.4), (0.07, 0.07, 1.4))
    B.col((2.33, hd + 0.27, 0.45), (2.6, 0.46, 0.9))
    lx0, lx1, ly = hw + 0.9, hw + 4.3, -0.8
    for x in (lx0, lx1):
        B.box("t_wood_old", (x, ly, 0.6), (0.09, 0.09, 2.8))
        B.box("t_wood_old", (x, ly, 1.95), (0.07, 0.9, 0.07))
        B.col((x, ly, 0.9), (0.12, 0.12, 2.0))
    for dy in (-0.38, 0.38):
        B.box("t_rope", ((lx0 + lx1) / 2, ly + dy, 1.93), (lx1 - lx0, 0.012, 0.012))
    for k, (mat, w, h) in enumerate((("t_white", 0.62, 0.7), ("t_blue", 0.5, 0.62), ("t_rug_rust", 0.56, 0.5), ("t_white", 0.85, 0.95), ("t_siding_sage", 0.5, 0.66), ("t_white", 0.45, 0.5))):
        x = lx0 + 0.45 + k * 0.5 + rng.uniform(-0.05, 0.05)
        dy = -0.38 if k % 2 else 0.38
        B.box(mat, (x, ly + dy + rng.uniform(-0.01, 0.01), 1.92 - h / 2), (w * 0.8, 0.015, h), rot=(rng.uniform(-0.12, 0.12), 0, 0))
    m.cyl("t_corr", (hw + 0.6, 1.6, -0.02), 0.34, 0.3, sides=14, r1=0.4)
    for k in range(34):
        side = k % 3
        px, py = (rng.uniform(-hw, 1.0) if k % 2 else rng.uniform(3.7, hw), hd + rng.uniform(0.12, 0.35)) if side == 0 else ((1 if side == 1 else -1) * (hw + rng.uniform(0.12, 0.3)), rng.uniform(-hd + 0.2, hd))
        weed(m, px, py, rng, rng.uniform(0.2, 0.42))
    # (Dec 31 evening, the bare yard) the pickers' fire ring out front: a ring of field stones round ash and charred
    # logs, an iron grill over half of it, two plank benches to sit on, split wood stacked to hand
    fx_, fy_ = 0.0, -10.0
    m.cyl("g_black", (fx_, fy_, 0.0), 0.62, 0.02, sides=16)
    for k in range(11):
        q = 2 * math.pi * k / 11
        blob(m, "t_menhir", (fx_ + 0.7 * math.cos(q), fy_ + 0.7 * math.sin(q), 0.06), (rng.uniform(0.15, 0.2), rng.uniform(0.13, 0.18), rng.uniform(0.11, 0.15)), rng, 0.2, 2)
    for k in range(4):
        q = rng.uniform(0, 3.1)
        m.beam("g_black" if k % 2 else "t_timber", (fx_ + 0.4 * math.cos(q), fy_ + 0.4 * math.sin(q), 0.07 + k * 0.04), (fx_ - 0.4 * math.cos(q), fy_ - 0.4 * math.sin(q), 0.1 + k * 0.04), 0.09)
    for k in range(6):
        B.box("t_iron", (fx_ - 0.25 + k * 0.1, fy_ + 0.15, 0.3), (0.012, 0.8, 0.012))
    for lx_, ly_ in ((-0.3, -0.25), (0.3, -0.25), (-0.3, 0.55), (0.3, 0.55)):
        B.box("t_iron", (fx_ + lx_, fy_ + ly_, 0.14), (0.02, 0.02, 0.32))
    B.col((fx_, fy_, 0.12), (1.7, 1.7, 0.3))
    B.bench(fx_ - 1.1, fy_ + 1.7, fx_ + 1.1, fy_ + 1.7, -0.02, 0, -1, back=False, mat="t_wood_old")
    B.bench(fx_ - 1.75, fy_ - 0.9, fx_ - 1.75, fy_ + 0.9, -0.02, 1, 0, back=False, mat="t_wood_old")
    for row in range(3):
        for k in range(7 - row):
            r = rng.uniform(0.07, 0.1)
            m.cyl(rng.choice(("t_wood", "t_wood_old", "t_timber")), (fx_ + 1.7, fy_ - 0.6 + k * 0.19 + row * 0.1, 0.0 + row * 0.16 + r), r, 0.42, sides=7, rot=RY(90))
    B.col((fx_ + 1.91, fy_ - 0.05, 0.25), (0.44, 1.4, 0.5))
    spots = []                                                                         # (toward 88%) a creeper up the far end, bushes at the walls
    creeper(B, spots, 'y', -hw, -1, 1.9, 4.1, 0.34, avoid=((-0.45, 0.45, 1.0, 2.3),), top=lambda a: EH + 1.9 * (1 - abs(a) / hd))
    for y_ in (-1.7, -0.3):
        shrub(B, spots, -hw - 0.65, y_, rng.uniform(0.45, 0.6), rng.uniform(0.75, 0.95))
    for x_ in (-4.6, -3.3, -1.7, -0.5):
        shrub(B, spots, x_, hd + 0.65, rng.uniform(0.45, 0.6), rng.uniform(0.75, 1.0))
    obs, cols = B.done()
    return obs + [leaf_cards(G, "BunkCreeper", spots, rng)], cols


def vhouse(G):
    """The vintner's house: a two-story white farmhouse with a wrap of porch, green shutters, a fieldstone chimney
    and flower beds; its ground floor is one lived-in room: kitchen, dining table, hearth and armchairs."""
    B = Build(G, "RidgeHouse")
    m = B.m
    W, D, T, F, C1, EH = 11.0, 8.6, 0.24, 0.3, 3.1, 5.9
    hw, hd = W / 2, D / 2
    B.inside = (-hw + T + 0.01, hw - T - 0.01, -hd + T + 0.01, hd - T - 0.01, F + 0.004, C1 - 0.12)
    B.box("t_stone", (0, 0, F / 2 - 0.25), (W + 0.06, D + 0.06, F + 0.46))
    B.box("t_floorboards", (0, 0, F - 0.02), (W - 2 * T + 0.02, D - 2 * T + 0.02, 0.05))
    B.col((0, 0, F / 2), (W, D, F + 0.01))
    F += 0.005
    wall = lambda axis, pos, a0, a1, out, op: B.wall(axis, pos, a0, a1, F, C1, T, "t_siding", "t_wall_butter", out, op, shutters="t_green")
    wall("x", -hd + T / 2, -hw, hw, -1, [(0, 1.2, F, 2.5, "door"), (-3.3, 1.3, 1.1, 2.5, "window"), (3.3, 1.3, 1.1, 2.5, "window")])
    wall("x", hd - T / 2, -hw, hw, 1, [(-3.1, 1.6, 1.45, 2.45, "window"), (0.6, 1.0, 1.1, 2.5, "window")])
    for s in (-1, 1):
        wall("y", s * (hw - T / 2), -hd + T, hd - T, s, [(-1.7, 1.1, 1.1, 2.5, "window")] + ([(1.7, 1.1, 1.1, 2.5, "window")] if s < 0 else []))
    # upstairs: a solid floor with dark panes, lit warm at night like the town's houses
    B.solid("t_siding", (0, 0, (C1 + 0.02 + EH) / 2), (W, D, EH - C1 - 0.02))
    B.box("t_trim", (0, 0, C1 + 0.02), (W + 0.12, D + 0.12, 0.14))
    B.box("t_trim", (0, 0, EH - 0.1), (W + 0.1, D + 0.1, 0.22))
    for s in (-1, 1):
        for y in (-hd, hd):
            B.box("t_trim", (s * hw, y, (F + EH) / 2), (0.18, 0.18, EH - F))
    def upper(x, y, ax, out, w=1.0, h=1.3, z=4.55):
        S = (lambda a, t, c: (a, t, c)) if ax == "x" else (lambda a, t, c: (t, a, c))
        O = lambda a, o, dz: (x + a, y + out * o, z + dz) if ax == "x" else (x + out * o, y + a, z + dz)
        B.box("t_glass", O(0, 0.02, 0), S(w, 0.05, h))
        for e in (-1, 1):
            B.box("t_trim", O(e * (w / 2 + 0.05), 0.04, 0), S(0.11, 0.07, h + 0.1))
            B.box("t_green", O(e * (w / 2 + 0.34), 0.025, 0), S(0.44, 0.05, h + 0.06))
            for q in (-0.25, 0.25):
                B.box("t_green", O(e * (w / 2 + 0.34), 0.05, q * h), S(0.32, 0.03, h * 0.4))
        for dz in (-h / 2, h / 2):
            B.box("t_trim", O(0, 0.05, dz), S(w + 0.24, 0.1, 0.11))
        B.box("t_trim", O(0, 0.05, 0), S(0.04, 0.04, h)); B.box("t_trim", O(0, 0.05, 0.05), S(w, 0.045, 0.045))
    for x in (-3.3, 0.0, 3.3):
        upper(x, -hd, "x", -1); upper(x, hd, "x", 1)
    for s in (-1, 1):
        for y in ((-1.7, 1.7) if s < 0 else (-1.7,)):
            upper(s * hw, y, "y", s)
    B.roof_x("t_roof_slate", "t_siding", W, D, EH, 3.4, wall_t=T)
    for s in (-1, 1):
        B.box("t_glass", (s * (hw + 0.01), 0, EH + 1.2), (0.06, 0.8, 1.0)); B.box("t_trim", (s * (hw + 0.005), 0, EH + 1.2), (0.05, 1.0, 1.2))
    B.chimney(hw + 0.42, 1.5, EH + 4.3, s=1.05)
    B.porch(-hw + 0.1, hw - 0.1, -hd, 2.3, F - 0.005, 2.7, "t_roof_slate", [-5.3, -2.9, -0.95, 0.95, 2.9, 5.3], rail_gaps=(0.0,))
    B.solid("t_stone", (0, -hd - 2.3 - 0.2, 0.05), (1.8, 0.42, 0.22))
    for x in (-3.3, 3.3):
        B.window_box(x, -hd - 0.02, 0.9, 1.4, -1)
    B.box("t_green", (0.62, -hd + T + 0.58, F + 1.1), (0.036, 1.12, 2.15))
    for y_, w_ in ((0.07, 0.10), (0.58, 0.09), (1.09, 0.10)):                                 # stiles, rails and raised panels, a brass knob
        B.box("t_green", (0.62, -hd + T + y_, F + 1.1), (0.054, w_, 2.15))
    for z_, h_ in ((0.14, 0.22), (1.0, 0.16), (1.68, 0.10), (2.11, 0.12)):
        B.box("t_green", (0.62, -hd + T + 0.58, F + z_), (0.050, 1.08, h_))
    for y_ in (0.325, 0.835):
        for z_, h_ in ((0.585, 0.53), (1.355, 0.41), (1.89, 0.20)):
            B.box("t_green", (0.62, -hd + T + y_, F + z_), (0.046, 0.30, h_))
    for e in (-1, 1):
        m.cyl("g_gold", (0.62 + e * 0.025, -hd + T + 1.07, F + 1.0), 0.016, 0.04, sides=10, rot=RY(90 * e)); m.cyl("g_gold", (0.62 + e * 0.06, -hd + T + 1.07, F + 1.0), 0.024, 0.03, sides=12, r1=0.016, rot=RY(90 * e))
    B.wall_lantern(-0.95, -hd, 2.2, 0, -0.22)
    B.bench(-4.6, -hd - 0.62, -2.3, -hd - 0.62, F, 0, -1, back=True, mat="t_trim", leg="t_trim")
    for a in (2.4, 3.8):                                                               # two porch chairs, a crate between them
        B.chair(a, -hd - 0.75, F, 0, -1, "t_trim"); B.col((a, -hd - 0.75, F + 0.23), (0.44, 0.44, 0.46))
    B.crate(3.1, -hd - 0.7, F, 0.5, 0.42, 0.42, grapes=False); B.box("t_wood", (3.1, -hd - 0.7, F + 0.43), (0.54, 0.46, 0.02))
    for s in (-1, 1):                                                                  # flower beds along the porch
        B.box("t_stone", (s * 3.2, -hd - 2.62, 0.02), (4.4, 0.1, 0.3)); B.box("g_soil", (s * 3.2, -hd - 2.45, 0.04), (4.3, 0.28, 0.2))
        B.flowers(s * 1.1, s * 5.3, -hd - 2.45, 0.12, 0.3)
    # inside: kitchen on the left, the hearth and armchairs on the right
    ceil = C1 + 0.0
    B.box("t_ceiling", (0, 0, ceil - 0.03), (W - 2 * T, D - 2 * T, 0.06))
    for x in (-3.4, -1.1, 1.1, 3.4):
        B.box("t_wood_old", (x, 0, ceil - 0.14), (0.18, D - 2 * T, 0.17))
    by = hd - T - 0.33
    B.solid("t_trim", (-3.1, by, F + 0.43), (3.9, 0.6, 0.86))
    B.box("t_wood", (-3.1, by - 0.01, F + 0.885), (4.0, 0.66, 0.05))
    for k in range(6):
        B.box("t_wall_sage", (-4.73 + k * 0.65, by - 0.305, F + 0.45), (0.56, 0.02, 0.62)); B.box("t_iron", (-4.55 + k * 0.65, by - 0.325, F + 0.62), (0.03, 0.03, 0.1))
    B.box("t_white", (-3.1, by - 0.02, F + 0.91), (0.9, 0.46, 0.03)); B.box("g_black", (-3.1, by - 0.02, F + 0.924), (0.76, 0.34, 0.012))
    m.beam("t_iron", (-3.1, by + 0.24, F + 0.92), (-3.1, by + 0.24, F + 1.2), 0.03); m.beam("t_iron", (-3.1, by + 0.24, F + 1.2), (-3.1, by + 0.05, F + 1.16), 0.025)
    for k, x in enumerate((-4.6, -4.4, -4.2, -1.9, -1.7)):
        B.jar(x, by + 0.12, F + 0.91, ("g_cream", "t_grape", "g_tan", "t_grape", "t_red")[k])
    B.solid("t_iron", (-hw + T + 0.36, 1.2, F + 0.45), (0.68, 0.95, 0.9))                   # a cast range
    B.box("t_galv", (-hw + T + 0.71, 1.2, F + 0.72), (0.03, 0.8, 0.03)); B.box("g_black", (-hw + T + 0.705, 1.2, F + 0.45), (0.01, 0.6, 0.36))
    m.cyl("t_iron", (-hw + T + 0.2, 1.2, F + 0.9), 0.07, ceil - F - 0.9, sides=10)
    m.cyl("t_red", (-hw + T + 0.46, 1.38, F + 0.9), 0.14, 0.18, sides=16); m.cyl("t_iron", (-hw + T + 0.46, 0.98, F + 0.9), 0.13, 0.04, sides=16)
    B.table(-2.6, -0.7, F, 1.9, 1.0)
    for x in (-3.05, -2.15):
        B.chair(x, -1.45, F, 0, 1); B.chair(x, 0.05, F, 0, -1)
        B.col((x, -1.5, F + 0.23), (0.44, 0.4, 0.46)); B.col((x, 0.1, F + 0.23), (0.44, 0.4, 0.46))
    for z0, z1, r0, r1 in ((0.0, 0.07, 0.045, 0.066), (0.07, 0.14, 0.066, 0.046), (0.14, 0.19, 0.046, 0.034), (0.19, 0.215, 0.034, 0.046)):   # a glazed jug of tulips
        m.cyl("t_wall_blue", (-2.6, -0.7, F + 0.76 + z0), r0, z1 - z0, sides=20, r1=r1, cap=z0 == 0.0)
    for k in range(11):
        a, far = k * 2.4, 0.05 + 0.10 * ((k * 7) % 11) / 11
        top = Vector((-2.6 + far * math.cos(a), -0.7 + far * math.sin(a), F + 1.17 - 0.5 * far + 0.012 * (k % 3)))
        G["_tube"](m, "g_leaf", [(-2.6 + 0.02 * math.cos(a), -0.7 + 0.02 * math.sin(a), F + 0.95), (-2.6 + far * 0.45 * math.cos(a), -0.7 + far * 0.45 * math.sin(a), F + 1.06), tuple(top)], 0.0035, sides=5)
        flower = ("t_petal", "t_red", "g_cream")[k % 3]
        for z0, z1, r0, r1 in ((0.0, 0.016, 0.006, 0.021), (0.016, 0.036, 0.021, 0.022), (0.036, 0.056, 0.022, 0.012)):
            m.cyl(flower, (top.x, top.y, top.z + z0), r0, z1 - z0, sides=14, r1=r1, cap=z1 > 0.05)
        b = a + 0.9
        G["_tube"](m, "g_leaf", [(-2.6 + 0.03 * math.cos(b), -0.7 + 0.03 * math.sin(b), F + 0.95), (-2.6 + 0.08 * math.cos(b), -0.7 + 0.08 * math.sin(b), F + 1.05), (-2.6 + 0.14 * math.cos(b), -0.7 + 0.14 * math.sin(b), F + 1.03 + 0.03 * (k % 2))], (0.010, 0.014, 0.003), sides=6, flat=0.2)
    for x, y in ((-3.05, -0.98), (-2.15, -0.98), (-3.05, -0.42), (-2.15, -0.42)):
        m.cyl("t_white", (x, y, F + 0.76), 0.12, 0.012, sides=20, r1=0.13)
    hx = hw - T
    for s in (-1, 1):
        B.solid("t_stone", (hx - 0.3, 1.5 + s * 0.75, F + 0.55), (0.6, 0.5, 1.1))
    B.solid("t_stone", (hx - 0.3, 1.5, (F + 1.1 + ceil) / 2 - 0.03), (0.6, 2.0, ceil - F - 1.1 - 0.06))
    B.box("c_dark", (hx - 0.03, 1.5, F + 0.55), (0.04, 1.05, 1.1)); B.box("t_stone", (hx - 0.65, 1.5, F + 0.02), (1.3, 2.2, 0.05))
    B.box("t_timber", (hx - 0.66, 1.5, F + 1.28), (0.3, 2.3, 0.12)); B.box("g_embers", (hx - 0.32, 1.5, F + 0.065), (0.35, 0.65, 0.04))
    for k in range(3):
        m.cyl("t_timber", (hx - 0.24 - 0.09 * k, 1.2, F + 0.13 + 0.07 * (k == 1)), 0.055, 0.6, sides=8, rot=RX(-90))
    B.box("t_wood", (hx - 0.62, 1.5, F + 1.95), (0.05, 1.1, 0.8)); B.printed("t_art", (hx - 0.648, 1.5, F + 1.95), (0.012, 0.98, 0.68), (-1, 0), (0.252, 0.79, 0.498, 0.961), (0.9, 0.1))
    B.rug(3.1, 0.9, F, 2.6, 2.0, "t_rug_sage")
    for ax, ay, fx, fy in ((2.6, 2.35, 0.55, -0.45), (2.6, 0.2, 0.55, 0.5)):              # wing chairs by the fire
        n = math.hypot(fx, fy); fx, fy = fx / n, fy / n
        a = math.atan2(fy, fx) + math.pi / 2
        B.armchair(ax, ay, F, a)
        B.col((ax, ay, F + 0.23), (0.8, 0.8, 0.46))
        G["seat_at"](ax + fx * 0.05, ay + fy * 0.05, F + 0.465, fx, fy, 0.5, 0.5, 0.465)
    def books(x, y, z, i, k):
        B.books(x, y, z, -1, k, i)
    B.shelf(2.9, hd - T - 0.02, F, 1.8, 2.0, -1, 5, books, d=0.3)
    B.solid("t_wood_old", (hx - 0.3, -2.4, F + 0.45), (0.5, 1.4, 0.9)); m.cyl("g_cream", (hx - 0.3, -2.7, F + 0.9), 0.07, 0.24, sides=12, r1=0.05); B.jar(hx - 0.3, -2.1, F + 0.9, "t_grape")
    B.pendant(-2.6, -0.7, ceil - 0.05, 2.1); B.pendant(2.6, 0.9, ceil - 0.05, 2.25, "g_cream"); B.pendant(-3.1, 2.7, ceil - 0.05, 2.25, "g_cream")
    # (B1984, fifth pass) the room finished and lived in: a paneled dado and baseboards, curtains, a sofa and low
    # table facing the fire, a plate hutch, a tall clock, a braided rug under the table, wall shelves, pictures, a mat
    ix, iy = hw - T, hd - T
    B.trimmed(-ix, ix, -iy, iy, F, dado=0.92, door=(0, 1.2))
    for x in (-3.3, 3.3):
        B.curtains("x", -iy, x, 1.3, 1.1, 2.5, 1, "g_cream")
    B.curtains("x", iy, 0.6, 1.0, 1.1, 2.5, -1, "g_cream")
    B.curtains("y", -ix, -1.7, 1.1, 1.1, 2.5, 1, "g_cream"); B.curtains("y", ix, -1.7, 1.1, 1.1, 2.5, -1, "g_cream")
    B.rug(-2.6, -0.7, F, 3.0, 2.3, "t_rug_sage")
    B.rug(0, -iy + 0.75, F, 1.1, 0.6, "t_rug_rust", edge="t_timber")
    sx, sy = 2.5, -iy + 0.5                                                                # the sofa, its back to the front wall
    B.armchair(sx, sy + 0.05, F, math.pi, "t_rug_sage", "t_rug_sage", w=2.05)
    for e in (-1, 1):
        G["_cushion"](m, "t_rug_rust", (sx + e * 0.72, sy - 0.02, F + 0.62), (0.40, 0.38, 0.14), rot=RX(-68), nu=18)
    B.col((sx, sy + 0.05, F + 0.3), (2.3, 0.86, 0.6))
    G["seats_along"](sx - 0.95, sy + 0.2, sx + 0.95, sy + 0.2, F + 0.5, 0, 1, 0.5, 0.5)
    B.table(sx, sy + 1.25, F, 1.1, 0.55, 0.42); B.col((sx, sy + 1.25, F + 0.21), (1.1, 0.55, 0.42))
    for j, c in enumerate(("t_red", "t_leather", "t_green")):
        B.box(c, (sx - 0.25, sy + 1.25, F + 0.44 + j * 0.035), (0.24 - j * 0.02, 0.17, 0.035), rot=(0, 0, 0.2 * j))
    m.cyl("t_white", (sx + 0.28, sy + 1.2, F + 0.42), 0.045, 0.08, sides=12)
    hx_, hy_ = -1.65, -iy + 0.24                                                            # the plate hutch
    B.box("t_wood", (hx_, hy_, F + 0.45), (1.2, 0.46, 0.9)); B.box("t_wood", (hx_, hy_ - 0.01, F + 0.92), (1.28, 0.5, 0.04))
    for e in (-1, 1):
        B.box("t_wood_old", (hx_ + e * 0.29, hy_ + 0.235, F + 0.45), (0.5, 0.012, 0.7)); B.box("t_iron", (hx_ + e * 0.08, hy_ + 0.25, F + 0.5), (0.02, 0.02, 0.08))
        B.box("t_wood", (hx_ + e * 0.59, hy_ - 0.1, F + 1.5), (0.03, 0.26, 1.14))
    B.box("t_wood", (hx_, hy_ - 0.215, F + 1.5), (1.2, 0.02, 1.14)); B.box("t_wood", (hx_, hy_ - 0.1, F + 2.08), (1.28, 0.3, 0.04))
    for j, z in enumerate((1.3, 1.68)):
        B.box("t_wood", (hx_, hy_ - 0.1, F + z), (1.16, 0.26, 0.025))
        for q in range(5):
            if j == 0:
                m.cyl(("t_white", "t_wall_blue")[q % 2], (hx_ - 0.44 + q * 0.22, hy_ - 0.17, F + z + 0.14), 0.11, 0.012, sides=18, rot=RX(-78))
            else:
                m.cyl(("t_blue", "t_white", "g_cream")[q % 3], (hx_ - 0.44 + q * 0.22, hy_ - 0.1, F + z + 0.012), 0.045, 0.09, sides=12)
    B.col((hx_, hy_, F + 1.05), (1.28, 0.5, 2.1))
    cx_, cy_ = 4.75, -iy + 0.2                                                              # the tall clock
    B.box("t_timber", (cx_, cy_, F + 0.25), (0.46, 0.34, 0.5)); B.box("t_timber", (cx_, cy_, F + 1.05), (0.34, 0.26, 1.1)); B.box("t_timber", (cx_, cy_, F + 1.83), (0.48, 0.34, 0.46))
    B.box("t_timber", (cx_, cy_, F + 2.09), (0.54, 0.38, 0.06))
    m.cyl("g_cream", (cx_, cy_ + 0.16, F + 1.83), 0.17, 0.02, sides=24, rot=RX(-90))
    m.beam("g_black", (cx_, cy_ + 0.195, F + 1.83), (cx_ + 0.07, cy_ + 0.195, F + 1.92), 0.012); m.beam("g_black", (cx_, cy_ + 0.195, F + 1.83), (cx_ - 0.12, cy_ + 0.195, F + 1.85), 0.012)
    B.box("g_black", (cx_, cy_ + 0.132, F + 1.05), (0.2, 0.01, 0.8)); m.beam("g_gold", (cx_, cy_ + 0.14, F + 1.4), (cx_ + 0.03, cy_ + 0.14, F + 0.82), 0.012); m.cyl("g_gold", (cx_ + 0.03, cy_ + 0.13, F + 0.8), 0.06, 0.015, sides=14, rot=RX(-90))
    B.col((cx_, cy_, F + 1.05), (0.5, 0.36, 2.1))
    for j, (x, z) in enumerate(((-1.35, 1.55), (-1.35, 1.95))):                             # kitchen shelves beside the window
        B.box("t_wood", (x, iy - 0.1, F + z), (1.3, 0.2, 0.03))
        for b in (-0.5, 0.5):
            m.beam("t_iron", (x + b, iy - 0.02, F + z - 0.18), (x + b, iy - 0.17, F + z - 0.01), 0.018)
        for q in range(6):
            if j == 0:
                m.cyl(("t_blue", "t_white")[q % 2], (x - 0.5 + q * 0.2, iy - 0.1, F + z + 0.015), 0.045, 0.09, sides=12)
            else:
                B.jar(x - 0.5 + q * 0.2, iy - 0.1, F + z + 0.015, ("t_grape", "g_tan", "t_red")[q % 3])
    for j in range(3):                                                                     # pans hung over the range
        m.cyl("t_iron", (-ix + 0.03, 0.2 - j * 0.34, F + 1.55 - j * 0.03), 0.13 - j * 0.02, 0.035, sides=16, rot=RY(90))
        B.box("t_iron", (-ix + 0.03, 0.2 - j * 0.34, F + 1.78 - j * 0.03), (0.02, 0.03, 0.26))
    B.picture("y", -ix, -3.3, F + 1.75, 1, 0.7, 0.5)
    hz_ = F + 1.34                                                                         # (ninth pass) mantel, floor lamp, log basket, coats, herbs
    B.box("t_timber", (hx - 0.66, 1.5, hz_ + 0.14), (0.14, 0.26, 0.28)); m.cyl("g_cream", (hx - 0.735, 1.5, hz_ + 0.17), 0.085, 0.01, sides=18, rot=RY(-90))
    for e in (-0.8, 0.8):
        m.cyl("g_gold", (hx - 0.66, 1.5 + e, hz_), 0.05, 0.03, sides=10); m.cyl("g_gold", (hx - 0.66, 1.5 + e, hz_ + 0.03), 0.015, 0.16, sides=8); m.cyl("g_cream", (hx - 0.66, 1.5 + e, hz_ + 0.19), 0.013, 0.14, sides=8)
        B.box("t_timber", (hx - 0.6, 1.5 + e * 0.5, hz_ + 0.1), (0.02, 0.16, 0.2)); B.box("g_cream", (hx - 0.612, 1.5 + e * 0.5, hz_ + 0.1), (0.004, 0.12, 0.16))
    lx_, ly_ = 4.35, -0.6
    m.cyl("t_iron", (lx_, ly_, F), 0.15, 0.03, sides=14); m.cyl("t_iron", (lx_, ly_, F), 0.015, 1.45, sides=8)
    m.cyl("g_cream", (lx_, ly_, F + 1.4), 0.2, 0.26, sides=16, r1=0.12); m.cyl("lamp_bulb", (lx_, ly_, F + 1.42), 0.04, 0.1, sides=8)
    B.col((lx_, ly_, F + 0.7), (0.3, 0.3, 1.4))
    m.cyl("t_wood_old", (4.7, 3.25, F), 0.26, 0.3, sides=14, r1=0.32)
    for q in range(6):
        m.cyl(("t_wood", "t_timber")[q % 2], (4.6 + (q % 3) * 0.1, 3.03, F + 0.2 + (q // 3) * 0.12), 0.06, 0.44, sides=7, rot=RX(-90))
    B.col((4.7, 3.25, F + 0.2), (0.6, 0.6, 0.4))
    for j, (x, c) in enumerate(((-0.95, "t_blue"), (-0.68, "g_tan"))):
        B.box("t_wood", (x, -iy + 0.05, F + 1.75), (0.03, 0.1, 0.03))
        if j:                                                                              # an oilskin on one peg, a straw hat on the other
            G["_hung_coat"](m, "t_oilcloth", (x - 0.04, -iy + 0.115, F + 1.74), math.pi, long=0.96, wide=0.38, seed=4)
        else:
            m.cyl("g_tan", (x, -iy + 0.07, F + 1.68), 0.17, 0.010, sides=24, rot=RX(-80)); m.cyl("g_tan", (x, -iy + 0.07, F + 1.68), 0.095, 0.11, sides=18, r1=0.075, rot=RX(-80))
    for e in (-0.1, 0.1):
        boot(m, -0.82 + e * 0.95, -iy + 0.25, F + 0.004, 180 + (5 if e > 0 else -7), "g_leather", tall=0.31)
    for q in range(6):
        y_ = 1.6 + q * 0.25
        m.beam("t_rope", (-3.4, y_, ceil - 0.2), (-3.4, y_, ceil - 0.4), 0.008)
        blob(m, ("g_leaf", "g_tan")[q % 2], (-3.4, y_, ceil - 0.52), (0.035, 0.035, 0.13), B.rng, 0.3, 1)
    for (x, y) in ((-3.05, -1.45), (-2.15, -1.45), (-3.05, 0.05), (-2.15, 0.05)):            # chair cushions
        G["_cushion"](m, "t_rug_sage", (x, y, F + 0.487), (0.39, 0.37, 0.05), nu=18, nv=6)
    ux = -4.65                                                                             # (tenth pass) a wall cupboard left of the sink window, a mat at the sink
    B.box("t_trim", (ux, iy - 0.17, F + 1.95), (1.1, 0.34, 0.8)); B.box("t_wood", (ux, iy - 0.17, F + 2.37), (1.16, 0.38, 0.04))
    for e in (-0.27, 0.27):
        B.box("t_wall_sage", (ux + e, iy - 0.345, F + 1.95), (0.5, 0.012, 0.72)); B.box("t_iron", (ux + e * 0.25, iy - 0.36, F + 1.75), (0.025, 0.02, 0.08))
    for q in range(4):
        m.cyl(("t_white", "t_wall_blue")[q % 2], (ux - 0.36 + q * 0.24, iy - 0.17, F + 2.39), 0.07, 0.11, sides=12, r1=0.05)
    B.rug(-3.1, iy - 1.05, F, 1.3, 0.6, "t_rug_sage")
    kz = F + 0.91                                                                          # (eighth pass) the kitchen in use
    B.box("t_wood", (-2.45, by + 0.05, kz + 0.11), (0.42, 0.28, 0.22)); B.box("t_timber", (-2.45, by - 0.09, kz + 0.11), (0.38, 0.012, 0.16))   # bread box
    B.box("t_wood", (-3.95, by - 0.08, kz + 0.012), (0.42, 0.28, 0.024)); blob(m, "g_tan", (-3.98, by - 0.08, kz + 0.08), (0.15, 0.08, 0.06), B.rng, 0.1)
    B.box("t_galv", (-3.75, by - 0.08, kz + 0.03), (0.2, 0.012, 0.012), rot=(0, 0, 0.5))
    G["_cloth"](m, ["t_rug_rust"], lambda u, v: (-3.24 + 0.28 * u * (1 - 0.05 * v), by - 0.335 - 0.010 * v * math.sin(u * 13), F + 0.845 - 0.42 * v), 12, 5, thick=0.008); B.box("t_iron", (-3.1, by - 0.325, F + 0.84), (0.36, 0.02, 0.02))
    G["_cloth"](m, ["g_cream"], lambda u, v: (-4.06 + 1.92 * u, iy - 0.075 - (0.010 + 0.012 * v) * math.sin(u * 62), F + 2.58 - v * (0.34 + 0.018 * math.sin(u * 31))), 60, 4, thick=0.008)   # a gathered valance over the sink window
    m.cyl("t_galv", (-ix + 0.4, 0.95, F + 0.94), 0.11, 0.13, sides=14, r1=0.08); m.beam("t_galv", (-ix + 0.48, 0.95, F + 1.02), (-ix + 0.62, 0.95, F + 1.1), 0.02)   # kettle
    m.cyl("t_iron", (-ix + 0.4, 0.95, F + 1.07), 0.02, 0.03, sides=8)
    B.box("t_linen", (-2.6, -0.7, F + 0.763), (1.6, 0.34, 0.006))                       # table runner, fruit bowl, bread
    m.cyl("g_clay", (-2.05, -0.7, F + 0.766), 0.13, 0.07, sides=16, r1=0.18)
    for q in range(6):
        blob(m, ("t_red", "g_gold", "t_green")[q % 3], (-2.05 + 0.08 * math.cos(q), -0.7 + 0.08 * math.sin(q), F + 0.86), (0.045, 0.045, 0.043), B.rng, 0.03, 2)
    for x, fx in ((-3.85, 1), (-1.35, -1)):                                                # chairs at the table's ends
        B.chair(x, -0.7, F, fx, 0); B.col((x, -0.7, F + 0.23), (0.4, 0.44, 0.46))
    B.picture("y", ix, -3.4, F + 1.75, -1, 0.5, 0.6, art="t_wood_old", sky="g_cream")
    B.picture("x", -iy, 1.15, F + 1.75, 1, 0.45, 0.55, art="t_green", sky="g_cream")
    # The kitchen garden beside the house (B1984, second pass): a picket fence with a gap for the gate, three raised
    # beds of greens and staked tomatoes, a split-log pile by the back door.
    rng = B.rng
    gx0, gx1, gy0, gy1 = -hw - 6.6, -hw - 1.2, -3.2, 2.6
    for (ax, ay, bx, by) in ((gx0, gy0, gx1, gy0), (gx0, gy1, gx1, gy1), (gx0, gy0, gx0, gy1), (gx1, gy0, gx1, -0.9), (gx1, 0.3, gx1, gy1)):
        n = max(1, int(round(math.hypot(bx - ax, by - ay) / 0.15)))
        along_x = abs(bx - ax) > abs(by - ay)
        for zr in (0.3, 0.72):
            B.box("t_trim", ((ax + bx) / 2, (ay + by) / 2, zr), (abs(bx - ax) + 0.04, 0.04, 0.07) if along_x else (0.04, abs(by - ay) + 0.04, 0.07))
        for k in range(n + 1):
            px, py = ax + (bx - ax) * k / n, ay + (by - ay) * k / n
            post = k % 12 == 0 or k == n
            B.box("t_trim", (px, py, 0.3 if post else 0.47), ((0.1, 0.1, 1.5) if post else ((0.09, 0.02, 0.86) if along_x else (0.02, 0.09, 0.86))))
        B.col(((ax + bx) / 2, (ay + by) / 2, 0.5), (abs(bx - ax) + 0.1, 0.1, 1.0) if along_x else (0.1, abs(by - ay) + 0.1, 1.0))
    for k, bx in enumerate((gx0 + 1.0, gx0 + 2.7, gx0 + 4.4)):
        B.box("t_wood_old", (bx, -0.3, 0.1), (1.1, 4.4, 0.34))
        B.box("g_soil", (bx, -0.3, 0.275), (0.98, 4.28, 0.02))
        for j in range(22):
            py = -2.3 + j * 0.19 + rng.uniform(-0.03, 0.03)
            for q in (-0.25, 0.25):
                if k == 1:                                                                 # tomatoes on stakes
                    if j % 3:
                        continue
                    B.box("t_wood_old", (bx + q, py, 0.75), (0.025, 0.025, 1.0))
                    for t in range(9):                                                     # a bushy plant tied to its stake, not one green egg
                        blob(m, "g_leaf", (bx + q + rng.uniform(-0.13, 0.13), py + rng.uniform(-0.13, 0.13), 0.38 + t * 0.07 + rng.uniform(-0.03, 0.03)),
                             (rng.uniform(0.07, 0.12), rng.uniform(0.07, 0.12), rng.uniform(0.06, 0.1)), rng, jitter=0.2, subdiv=1)
                    for t in range(4):
                        blob(m, "t_red", (bx + q + rng.uniform(-0.16, 0.16), py + rng.uniform(-0.16, 0.16), rng.uniform(0.45, 0.95)), (0.035, 0.035, 0.032), rng, jitter=0.1, subdiv=0)
                else:
                    blob(m, "g_leaf", (bx + q + rng.uniform(-0.04, 0.04), py, 0.34), (0.11, 0.1, rng.uniform(0.07, 0.13)), rng, jitter=0.35, subdiv=0)
    for row in range(4):
        for k in range(9):
            r = rng.uniform(0.07, 0.1)
            m.cyl(rng.choice(("t_wood", "t_wood_old", "t_timber")), (-2.6 + k * 0.19 + (row % 2) * 0.09, hd + 0.06, 0.02 + row * 0.17 + r), r, 0.42, sides=7,
                  rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    B.col((-1.8, hd + 0.27, 0.36), (1.9, 0.46, 0.72))
    # (Dec 31 evening, the bare yard) a hen house beside the house: a small board coop on legs with a tin roof, a
    # ramp and a pop door, and a wire run on posts with a feeder and a water pan
    cx_, cy_ = hw + 4.0, -1.4
    for sx_ in (-1, 1):
        for sy_ in (-1, 1):
            B.box("t_timber", (cx_ + sx_ * 0.8, cy_ + sy_ * 0.6, 0.2), (0.09, 0.09, 1.0))
    B.box("t_wood_old", (cx_, cy_, 0.62), (1.8, 1.4, 0.05))
    for sy_ in (-1, 1):
        B.box("t_wood_old", (cx_, cy_ + sy_ * 0.68, 1.1), (1.8, 0.04, 0.95))
    for sx_ in (-1, 1):
        B.box("t_wood_old", (cx_ + sx_ * 0.88, cy_, 1.1), (0.04, 1.4, 0.95))
        B.box("t_trim", (cx_ + sx_ * 0.9, cy_ - 0.68, 1.1), (0.06, 0.06, 0.97))
        B.box("t_trim", (cx_ + sx_ * 0.9, cy_ + 0.68, 1.1), (0.06, 0.06, 0.97))
    B.box("t_corr", (cx_, cy_ + 0.04, 1.72), (2.1, 1.75, 0.03), rot=(0.2, 0, 0))
    B.box("g_black", (cx_ + 0.3, cy_ + 0.705, 0.86), (0.34, 0.01, 0.4))
    B.box("t_trim", (cx_ + 0.3, cy_ + 0.71, 1.08), (0.42, 0.02, 0.05))
    B.box("t_wood_old", (cx_ + 0.3, cy_ + 1.15, 0.33), (0.36, 1.0, 0.03), rot=(-0.62, 0, 0))
    for k in range(5):
        B.box("t_timber", (cx_ + 0.3, cy_ + 0.82 + k * 0.165, 0.565 - k * 0.118), (0.36, 0.03, 0.02))
    B.box("t_wood_old", (cx_ - 0.45, cy_ - 0.71, 1.15), (0.6, 0.02, 0.5))
    B.box("t_iron", (cx_ - 0.2, cy_ - 0.725, 1.15), (0.03, 0.02, 0.1))
    B.col((cx_, cy_, 0.9), (1.9, 1.5, 1.8))
    rx0, rx1, ry0, ry1 = cx_ - 1.6, cx_ + 1.6, cy_ + 0.72, cy_ + 3.6
    for (px_, py_) in ((rx0, ry0), (rx1, ry0), (rx0, ry1), (rx1, ry1), (rx0, (ry0 + ry1) / 2), (rx1, (ry0 + ry1) / 2), (cx_, ry1)):
        B.box("t_wood_old", (px_, py_, 0.5), (0.08, 0.08, 1.7))
    for (ax_, ay_, bx_, by_) in ((rx0, ry0, rx0, ry1), (rx1, ry0, rx1, ry1), (rx0, ry1, rx1, ry1)):
        L_ = math.hypot(bx_ - ax_, by_ - ay_)
        mid = ((ax_ + bx_) / 2, (ay_ + by_) / 2)
        along_x = abs(bx_ - ax_) > abs(by_ - ay_)
        for hz in (0.1, 1.3):
            B.box("t_wood_old", (mid[0], mid[1], hz), (L_, 0.05, 0.07) if along_x else (0.05, L_, 0.07))
        for k in range(int(L_ / 0.1) + 1):
            t_ = k * 0.1
            B.box("t_galv", (ax_ + (t_ if along_x else 0), ay_ + (0 if along_x else t_), 0.7), (0.006, 0.006, 1.2))
        for hz in (0.3, 0.5, 0.7, 0.9, 1.1):
            B.box("t_galv", (mid[0], mid[1], hz), (L_, 0.006, 0.006) if along_x else (0.006, L_, 0.006))
        B.col((mid[0], mid[1], 0.7), (L_, 0.1, 1.4) if along_x else (0.1, L_, 1.4))
    m.cyl("t_galv", (cx_ - 0.8, cy_ + 2.2, 0.0), 0.16, 0.3, sides=12, r1=0.05)
    m.cyl("t_galv", (cx_ - 0.8, cy_ + 2.2, 0.0), 0.24, 0.05, sides=12)
    m.cyl("t_galv", (cx_ + 0.7, cy_ + 2.7, 0.0), 0.2, 0.06, sides=12)
    for k in range(30):
        B.box("t_hay", (rng.uniform(rx0 + 0.2, rx1 - 0.2), rng.uniform(ry0 + 0.2, ry1 - 0.2), 0.004), (rng.uniform(0.1, 0.3), 0.02, 0.006), rot=(0, 0, rng.uniform(0, 3)))
    for k in range(16):
        weed(m, rng.choice((rx0 - 0.15, rx1 + 0.15)), rng.uniform(ry0, ry1), rng, rng.uniform(0.18, 0.34))
    spots = []                                                                         # (toward 88%) a creeper beside the chimney, bushes at the walls
    creeper(B, spots, 'y', hw, 1, 3.3, 3.7, 0.22, avoid=((0.8, 2.2, 0, 9),))
    for y_ in (-3.3, -0.4, 3.6):
        shrub(B, spots, hw + 0.7, y_, rng.uniform(0.5, 0.65), rng.uniform(0.8, 1.05))
    for x_ in (1.9, 3.1, 4.3):
        shrub(B, spots, x_, hd + 0.7, rng.uniform(0.5, 0.65), rng.uniform(0.8, 1.05))
    obs, cols = B.done()
    return obs + [leaf_cards(G, "HouseCreeper", spots, rng)], cols


def oak_barrel(G):
    B = Build(G, "OakBarrel")
    B.barrel((0, 0, -0.02), sides=20)
    return B.kegs.finish()


def grape_crate(G):
    B = Build(G, "GrapeCrate")
    B.crate(0, 0, 0, fine=True)
    return B.m.finish()


def grape_bunch(G):
    """One ripe bunch on its stem with a leaf, hung from its top at z = 0: what a picker takes from the vine."""
    B = Build(G, "GrapeBunch")
    rng = random.Random(5001)
    B.m.beam("t_wood_old", (0, 0, 0.04), (0, 0, -0.05), 0.006)
    # Rings of round berries, widest near the top and narrowing to the tip, each ring settled between the berries above.
    for ring, (n, r) in enumerate(((3, 0.016), (7, 0.038), (8, 0.045), (8, 0.043), (7, 0.037), (5, 0.028), (4, 0.02), (3, 0.012), (1, 0.0))):
        for j in range(n):
            a = 2 * math.pi * (j + 0.5 * (ring % 2)) / n + rng.uniform(-0.12, 0.12)
            s = 0.0125 * rng.uniform(0.92, 1.08)
            blob(B.m, "t_grape", (r * math.cos(a), r * math.sin(a), -0.05 - 0.0185 * ring + rng.uniform(-0.004, 0.004)), (s, s, s * 1.08), rng, 0.0, 2)
    return B.m.finish()


# Unity-local lamps for landmarks.json (x, y, z, intensity, range), and the farm shop's counter spot.
def _u(x, y, z, i, r):
    return [round(-x, 3), round(z, 3), round(-y, 3), i, r]


ROOMS = [
    {"m": "RidgeTasting", "lampsFlat": _u(-1.2, 0.6, 2.4, 2.2, 9) + _u(2.4, -1.2, 2.5, 1.9, 8),
     "shopNames": ["Ridge Vineyard Farm Shop"], "shopsFlat": [0.0, 0.2, 0.3, 2.6, 1.2]},
    {"m": "RidgeCellar", "lampsFlat": _u(0, -4.0, 2.7, 2.4, 8) + _u(0, 0.0, 2.7, 2.4, 8) + _u(0, 4.0, 2.7, 2.4, 8)},
    {"m": "RidgeBarn", "lampsFlat": _u(0, -0.6, 2.9, 1.6, 10)},
    {"m": "RidgeBunkhouse", "lampsFlat": _u(-3.2, 0, 2.3, 1.9, 8) + _u(3.2, 0, 2.3, 1.9, 8)},
    {"m": "RidgeHouse", "lampsFlat": _u(-2.6, 0.4, 2.3, 2.0, 8) + _u(2.6, 0.4, 2.3, 1.9, 8)},
]


def models(G):
    """(name, builder); a builder gives an object, or (object or objects, collider boxes) for a walk-in building."""
    return [("RidgeTasting", lambda: tasting(G)), ("RidgeCellar", lambda: cellar(G)), ("RidgeBarn", lambda: barn(G)),
            ("RidgeBunkhouse", lambda: bunkhouse(G)), ("RidgeHouse", lambda: vhouse(G)),
            ("OakBarrel", lambda: oak_barrel(G)), ("GrapeCrate", lambda: grape_crate(G)), ("GrapeBunch", lambda: grape_bunch(G))]
