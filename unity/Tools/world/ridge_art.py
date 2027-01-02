"""The ridge between Timber Pond and Hilltop Lookout (B1020-B1029): Hillside Chapel, Ridge Vineyard, Standing Stones.

Called from build_town_art.py (export_ridge(globals()) after the country models, and on its own with --ridge-only),
so it shares that script's Mesh helpers, materials and export. All of it is original procedural work.
Models face -Y (Blender front), which lands on Unity +Z. RidgeChapel and RidgeWinery are walk-in rooms: their wall,
floor and furniture boxes go into colliders.json (any model with boxes there is enterable, kind 5).
"""
import json, math, os, random

import bmesh
from mathutils import Matrix, Vector

import vineyard_art

RIDGE_MODELS = ["RidgeChapel", "RidgeWinery", "VineRowA", "VineRowB", "LavenderRow", "RoseRed", "RosePink", "GraveRound", "GraveCross", "GraveSlab",
                "StandingStoneA", "StandingStoneB", "StandingStoneC", "StandingStoneFallen", "AltarStone", "GrapeCart"]


def _blob(m, mat, c, s, rng, jitter=0.18, subdiv=1):
    """A lumpy ellipsoid (leaf masses, stones): an icosphere scaled to s, every vertex pushed in or out a little."""
    soft = mat in ("g_leaf", "t_moss", "t_menhir", "t_white", "g_tan", "g_cream", "t_weave_red")   # leaves, moss, stones, cloth: no facets (B1984)
    if soft and max(s) > 0.05:
        subdiv, jitter = max(subdiv, 2), min(jitter, 0.2)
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


def _window(m, x, y, z0, w, h, along, t):
    """A tall country-chapel window with a pointed top, in a wall at x (along='y') or y (along='x'), seen from
    both sides: dark glass a hair thicker than the wall, white frame and muntins on the outside."""
    ox = 1 if along == "y" else 0
    gx, gy = (t + 0.04, w) if along == "y" else (w, t + 0.04)
    m.box("t_glass", (x, y, z0 + h / 2), (gx, gy, h))
    d = w / math.sqrt(2)
    m.box("t_glass", (x, y, z0 + h), (gx, d, d) if along == "y" else (d, gy, d),
          rot=(math.radians(45), 0, 0) if along == "y" else (0, math.radians(45), 0))
    sgn = 1 if (x if along == "y" else y) > 0 else -1
    off = (t / 2 + 0.03) * sgn
    for dz in (0.0, h / 2, h):                                                    # sill, transom bar, head
        c = (x + off, y, z0 + dz) if along == "y" else (x, y + off, z0 + dz)
        m.box("t_trim", c, (0.06, w + 0.2, 0.08) if along == "y" else (w + 0.2, 0.06, 0.08))
    for k in (-1, 0, 1):                                                          # jambs and the mullion
        dw = k * (w / 2 + 0.04) if k else 0.0
        c = (x + off, y + dw, z0 + h / 2) if along == "y" else (x + dw, y + off, z0 + h / 2)
        m.box("t_trim", c, (0.06, 0.07 if k else 0.04, h) if along == "y" else (0.07 if k else 0.04, 0.06, h))


def _roof(m, mat, cx, cy, w, l, z_eave, rise, over=0.5, t=0.16):
    """Two pitched roof slabs, ridge along y, eaves over the walls by `over`."""
    a = math.atan2(rise, w / 2)
    run = w / 2 + over
    for s in (-1, 1):
        ex, ez = cx + s * run, z_eave - over * math.tan(a)
        rx, rz = cx, z_eave + rise
        L = math.hypot(ex - rx, ez - rz)
        m.box(mat, ((ex + rx) / 2, cy, (ez + rz) / 2 + t / 2), (L + 0.12, l + 2 * over, t), rot=(0, s * a, 0))


def _card(m, cards, c, sz, tilt, yaw, rng):
    """One cut-out spray of vine leaves (t_vineleaf, turns with the seasons): tilt in degrees up from flat, yaw about z."""
    R = Matrix.Rotation(yaw, 3, 'Z') @ Matrix.Rotation(math.radians(tilt), 3, 'X')
    u, v = R @ Vector((sz / 2, 0, 0)), R @ Vector((0, sz / 2, 0))
    f = m.bm.faces.new([m.bm.verts.new(Vector(c) + a * u + b * v) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
    f.material_index = m.slot("t_vineleaf")
    cards.append((rng.randrange(4), rng.random() < 0.5))


def _bush(m, cards, x, y, r, h, rng, cols=None, n=46, z0=0.0):
    """A leafy bush: a small dark core rooted below the ground line, hidden under two shells of leaf sprays whose
    size grows with the bush (build 3737: a big bush near the camera showed its core as a dark faceted egg)."""
    _blob(m, "t_vinecore", (x, y, z0 + h * 0.22), (r * 0.4, r * 0.4, h * 0.38), rng, 0.15, 2)
    big = max(1.0, r / 0.55)
    for k in range(int(n * 1.5 * big)):
        shell = 1.0 if k % 5 else 0.62
        q, f = rng.uniform(0, 2 * math.pi), math.asin(rng.random() ** 0.8)
        d = r * shell * math.cos(f) * rng.uniform(0.8, 1.0)
        _card(m, cards, (x + d * math.cos(q), y + d * math.sin(q), z0 + h * shell * (0.12 + 0.86 * math.sin(f)) * rng.uniform(0.9, 1.05)),
              rng.uniform(0.38, 0.54) * min(1.5, big),
              max(5.0, 90 - math.degrees(f) * 0.85 + rng.uniform(-15, 15)), q - math.pi / 2 + rng.uniform(-0.4, 0.4), rng)
    if cols is not None:
        cols.append((x, y, h / 2, r * 1.3, r * 1.3, h))


def leaf_light(ob, mat="t_vineleaf", middle=1.38):
    """A vine row's leaves take the light of the hedge they make up, not each card its own: lit along the top, in shade
    low on the sides. With flat cards every spray caught the light differently, and from a hill the vineyard was one
    field of green confetti with no rows in it (B1984, build 3756, world-ridge-vineyard-over). Run it after soften()."""
    me = ob.data
    slots = [i for i, mm in enumerate(me.materials) if mm.name == mat]
    own = [(0.0, 0.0, 0.0)] * len(me.loops)                                                # zero: keep the face's own
    for p in me.polygons:
        if p.material_index not in slots:
            continue
        for j in p.loop_indices:
            v = me.vertices[me.loops[j].vertex_index].co
            own[j] = tuple(Vector((max(-1.0, min(1.0, v.x / 0.22)) * 0.8, 0.0, (v.z - middle) * 2.0 + 0.1)).normalized())
    me.normals_split_custom_set(own)


def _cards_uv(ob, cards, mat="t_vineleaf"):
    """Give each leaf card its spray of the 2 x 2 atlas, in the order the cards were made."""
    me = ob.data
    leaf = [i for i, mm in enumerate(me.materials) if mm.name == mat]
    if not leaf:
        return ob
    uvl, k = me.uv_layers[0].data, 0
    for p in me.polygons:
        if p.material_index != leaf[0]:
            continue
        cell, flip = cards[k]
        k += 1
        cu, cv = (cell % 2) * 0.5, (cell // 2) * 0.5
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl[j].uv = (cu + (1 - a if flip else a) * 0.5, cv + b * 0.5)
    return ob


def keg(m, base, rot, L=1.0, r=0.365, R=0.42, wood="t_wood_old", head="t_wood", hoops=(0.005, 0.15, 0.3, 0.655, 0.805, 0.955), sides=20, k=0.0):
    """An oak barrel from its lower head at base along +Z (turned by rot): one closed shell with bulging staves whose
    grain runs along it, the heads set 3.5 cm down inside a raised rim, and hoops that follow the bulge (B2437: the
    barrels had flat ends and a few flat sides). k shifts the wood's picture, so no two barrels are the same."""
    base = Vector(base)
    R3 = rot.to_3x3()
    rad = lambda u: r + (R - r) * (1 - (2 * u - 1) ** 2)
    us = (0.0, 0.14, 0.32, 0.5, 0.68, 0.86, 1.0)
    rings = [(0.035 / L, r - 0.024)] + [(0.0, r - 0.02)] + [(u, rad(u)) for u in us] + [(1.0, r - 0.02), (1 - 0.035 / L, r - 0.024)]
    ang = [2 * math.pi * i / sides for i in range(sides)]
    def ring(u, q):
        return [m.bm.verts.new(base + R3 @ Vector((q * math.cos(a), q * math.sin(a), u * L))) for a in ang]
    loops = [ring(u, q) for u, q in rings]
    shell, rim = [], []
    for n, (a, b) in enumerate(zip(loops, loops[1:])):
        for i in range(sides):
            j = (i + 1) % sides
            f = m.bm.faces.new((a[i], a[j], b[j], b[i]))
            body = 2 <= n < len(loops) - 3
            f.smooth = body
            (shell if body else rim).append(f)
            v0, v1 = (i / sides * 2.4 + k) / 2.0, ((i + 1) / sides * 2.4 + k) / 2.0                 # staves: the boards' long way along the barrel
            u0, u1 = (rings[n][0] * L + k * 3.1) / 2.0, ((rings[n + 1][0] + (0 if body else 0.02)) * L + k * 3.1) / 2.0
            m.own_uv[f] = {a[i]: (u0, v0), a[j]: (u0, v1), b[j]: (u1, v1), b[i]: (u1, v0)}
    m._tag(shell, wood); m._tag(rim, wood)
    heads = []
    for lp in (loops[0][::-1], loops[-1]):
        f = m.bm.faces.new(lp)
        m.own_uv[f] = {v: ((((R3.transposed() @ (v.co - base)).x) + k * 1.7) / 2.0, (((R3.transposed() @ (v.co - base)).y) + k * 2.3) / 2.0) for v in lp}
        heads.append(f)
    m._tag(heads, head)
    bands = []
    for h in hoops:
        a, b = ring(h, rad(h) + 0.006), ring(min(1.0, h + 0.042 / L), rad(min(1.0, h + 0.042 / L)) + 0.006)
        for i in range(sides):
            j = (i + 1) % sides
            f = m.bm.faces.new((a[i], a[j], b[j], b[i]))
            f.smooth = True
            bands.append(f)
    m._tag(bands, "t_hoop")


def sticks(m, mat="t_wood_gray", narrow=0.3):
    """Posts, rails and battens of gray wood: each narrow face takes one single board of the picture (make_gray_planks.py),
    its grain along the stick whichever way that leans (B2442). LongGrain.cs does this for the brown wood at import."""
    boards = (0.810, 0.670, 0.528, 0.386, 0.240, 0.094)                                    # the middles of the picture's boards, from the top down
    for f in m.bm.faces:
        if m.mats[f.material_index] != mat or len(f.verts) != 4:
            continue
        a, b, c, d = [v.co for v in f.verts]
        p, q = b - a, d - a
        if p.length < q.length:
            p, q = q, p
        if q.length > narrow or q.length < 1e-4:
            continue
        mid = (a + b + c + d) / 4
        h = int(abs(mid.x * 731 + mid.y * 397 + mid.z * 211 + q.length * 977))
        p, q = p.normalized(), q.normalized()
        m.own_uv[f] = {v: ((v.co - mid).dot(p) / 2.0 + h % 97 / 97.0, (v.co - mid).dot(q) / 2.0 + boards[h % 6]) for v in f.verts}


def pail(m, x, y, z, r=0.15, h=0.28, mat="t_galv", sides=20, q=0.6):
    """An open bucket: outside, rolled rim, inside and bottom in one piece, its wire handle fallen to one side."""
    prof = [(r * 0.8, 0.0), (r * 0.98, h - 0.02), (r * 1.04, h - 0.01), (r * 1.02, h), (r * 0.96, h - 0.008), (r * 0.78, 0.015)]
    loops = [[m.bm.verts.new((x + a * math.cos(2 * math.pi * i / sides), y + a * math.sin(2 * math.pi * i / sides), z + b)) for i in range(sides)] for a, b in prof]
    fs = [m.bm.faces.new(loops[0][::-1]), m.bm.faces.new(loops[-1])]
    for a, b in zip(loops, loops[1:]):
        for i in range(sides):
            f = m.bm.faces.new((a[i], a[(i + 1) % sides], b[(i + 1) % sides], b[i]))
            f.smooth = True
            fs.append(f)
    m._tag(fs, mat)
    last = None
    for i in range(9):                                                                     # the handle, hinged at the rim and lying against the side
        t = math.pi * i / 8
        c, o = math.cos(t) * r * 1.06, math.sin(t) * r * 1.0
        p = Vector((x + c * math.cos(q) - (r * 0.25 * math.sin(t) + 0.02) * math.sin(q), y + c * math.sin(q) + (r * 0.25 * math.sin(t) + 0.02) * math.cos(q), z + h - 0.03 - o * 0.9))
        p += Vector((-math.sin(q), math.cos(q), 0)) * r * 0.85 * math.sin(t)
        if last is not None:
            m.beam("t_hoop", last, p, 0.007)
        last = p


def coil(m, mat, c, r, w, axis, turns=5, sides=7, step=24, seed=1):
    """A hose hung in loose loops around axis ('x'), each loop a little different, sagging at the bottom."""
    rr = random.Random(seed)
    for t in range(turns):
        R_, dx, dy, dz = r * rr.uniform(0.9, 1.05), (t - turns / 2) * w * 1.5, rr.uniform(-0.02, 0.02), rr.uniform(-0.02, 0.01)
        rings = []
        for i in range(step):
            a = 2 * math.pi * i / step
            n = Vector((0, math.cos(a), math.sin(a) * (1.18 if math.sin(a) < 0 else 1.0)))
            o = Vector(c) + Vector((dx + 0.012 * math.sin(a * 2 + t), dy, dz)) + n * R_
            rings.append([m.bm.verts.new(o + (n.normalized() * math.cos(2 * math.pi * k / sides) + Vector((1, 0, 0)) * math.sin(2 * math.pi * k / sides)) * w) for k in range(sides)])
        fs = []
        for i in range(step):
            a, b = rings[i], rings[(i + 1) % step]
            for k in range(sides):
                f = m.bm.faces.new((a[k], a[(k + 1) % sides], b[(k + 1) % sides], b[k]))
                f.smooth = True
                fs.append(f)
        m._tag(fs, mat)


def sack(m, c, s, yaw, rng):
    """A filled cloth sack lying flat: a pillow with its weight settled, pinched at the corners."""
    tmp = bmesh.new()
    bmesh.ops.create_cube(tmp, size=2.0)
    bmesh.ops.subdivide_edges(tmp, edges=list(tmp.edges), cuts=5, use_grid_fill=True)
    new = {v: m.bm.verts.new(v.co) for v in tmp.verts}
    fs = [m.bm.faces.new([new[v] for v in f.verts]) for f in tmp.faces]
    seen = list(new.values())
    tmp.free()
    cs, sn = math.cos(yaw), math.sin(yaw)
    ph = rng.uniform(0, 6)
    for v in seen:
        x, y, z = v.co
        puff = (1 - abs(x) ** 3.5 * 0.62) * (1 - abs(y) ** 3.5 * 0.62)
        z = z * puff * (1 + 0.07 * math.sin(3.1 * x + ph) * math.cos(2.7 * y + ph))
        pin = 1 - 0.07 * (1 - abs(x * y)) * max(abs(x), abs(y)) ** 4
        x, y = x * pin * s[0] / 2, y * pin * s[1] / 2
        v.co = Vector((c[0] + x * cs - y * sn, c[1] + x * sn + y * cs, c[2] + z * s[2] / 2))
    for f in fs:
        f.smooth = True
    m._tag(fs, "t_sack")


def hymnal(m, mat, c, yaw=0.0, lean=0.0, flat=False):
    """A hymn book: two cloth boards and a back around a block of cream pages. Standing, its back is down in the rack."""
    M = Matrix.Translation(Vector(c)) @ Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Rotation(lean, 4, 'X')
    if flat:
        M = M @ Matrix.Rotation(math.radians(90), 4, 'X')
    def part(mt, o, s):
        r = bmesh.ops.create_cube(m.bm, size=1.0)
        bmesh.ops.transform(m.bm, matrix=M @ Matrix.Translation(o) @ Matrix.Diagonal((s[0], s[1], s[2], 1)), verts=r["verts"])
        m._tag({f for v in r["verts"] for f in v.link_faces}, mt)
    for e in (-1, 1):
        part(mat, (0, e * 0.0145, 0), (0.13, 0.003, 0.19))
    part(mat, (-0.0635, 0, 0), (0.003, 0.03, 0.19))
    part("g_cream", (0.0, 0, 0), (0.122, 0.026, 0.182))


def patch(m, tree, o, d, size, rng, mat, lift=0.004, dome=0.0, n=11):
    """A patch of lichen or moss that grows ON the stone (B2436; before, they stood off it as shelves and discs): the
    ray o + d finds the surface, and an uneven outline around that spot is dropped on it point by point."""
    hit = tree.ray_cast(Vector(o), Vector(d).normalized())
    if hit[0] is None:
        return False
    p, nn = hit[0], hit[1]
    if nn.dot(Vector(d)) > 0:
        nn = -nn
    a = nn.orthogonal().normalized()
    b = nn.cross(a)
    ph = [rng.uniform(0, 6.28) for _ in range(3)]
    st = rng.uniform(0.7, 1.35)
    def on(q, up):
        h2 = tree.ray_cast(q + nn * 0.25, -nn, 0.6)
        return None if h2[0] is None else h2[0] + nn * up
    rings = []
    for f_, up in ((0.55, lift + dome * 0.8), (1.0, lift)):
        lp = []
        for i in range(n):
            t = 2 * math.pi * i / n
            k = size * f_ * (1 + 0.22 * math.sin(2 * t + ph[0]) + 0.16 * math.sin(3 * t + ph[1]) + (0.1 * math.sin(5 * t + ph[2]) if n > 14 else 0.0))
            q = on(p + a * (k * math.cos(t) * st) + b * (k * math.sin(t) / st), up)
            if q is None:
                return False
            lp.append(q)
        rings.append(lp)
    vin, vout = [[m.bm.verts.new(q) for q in lp] for lp in rings]
    mid = m.bm.verts.new(p + nn * (lift + dome))
    fs = []
    for i in range(n):
        j = (i + 1) % n
        fs += [m.bm.faces.new((mid, vin[i], vin[j])), m.bm.faces.new((vin[i], vout[i], vout[j], vin[j]))]
    for f in fs:
        f.normal_update()
        if f.normal.dot(nn) < 0:
            f.normal_flip()
        f.smooth = True
    m._tag(fs, mat)
    return True


def chapel(G):
    """Hillside Chapel: a white clapboard country chapel on a fieldstone footing, a square bell tower over the
    entrance with an open belfry and a slate spire, pointed windows, and inside two banks of pews, a raised chancel,
    an altar, a pulpit and hanging lamps."""
    Mesh, _prism = G["Mesh"], G["_prism"]
    m = Mesh("RidgeChapel")
    rng = random.Random(1021)
    W, L, T, F, EH, RISE = 8.0, 14.0, 0.25, 0.30, 5.6, 4.0      # width, length, wall, floor top, eave height, roof rise
    cols = []

    def solid(mat, c, s, col=True, rot=(0, 0, 0)):
        m.box(mat, c, s, rot=rot)
        if col:
            cols.append((c[0], c[1], c[2], s[0], s[1], s[2]))

    y0, y1 = -L / 2, L / 2
    # footing and floor
    m.box("t_stone", (0, 0, F / 2 - 0.05), (W + 0.3, L + 0.3, F + 0.1))
    # the boards lie 3 cm over the stone: level with it they flickered (user, Dec 26: "red flickering on ground"; B1684)
    solid("t_wood", (0, 0, F), (W - 2 * T, L - 2 * T, 0.06))
    cols.append((0, 0, F / 2, W, L, F))
    # side walls (white lap siding) with four pointed windows each
    zw = (F + EH) / 2
    for sx in (-1, 1):
        solid("t_siding", (sx * (W / 2 - T / 2), 0, zw), (T, L, EH - F))
        for wy in (-4.4, -1.5, 1.5, 4.4):
            _window(m, sx * (W / 2 - T / 2), wy, 1.7, 1.0, 2.5, "y", T)
            xi = sx * (W / 2 - T - 0.03)                                               # leaded glass, seen from inside
            pane = [(wy - 0.5, 1.7), (wy + 0.5, 1.7), (wy + 0.5, 4.2), (wy, 4.7), (wy - 0.5, 4.2)]      # one picture fills the whole window (B2435)
            vs = [m.bm.verts.new((xi, a_, b_)) for a_, b_ in (pane if sx < 0 else pane[::-1])]
            f_ = m.bm.faces.new(vs)
            m.own_uv[f_] = {v: (0.5 - sx * (v.co.y - wy), (v.co.z - 1.7) / 3.0) for v in vs}
            m._tag([f_], "t_stained")
            xc = xi - sx * 0.02                                                        # an oak casing around it, a sill board and a transom bar (B2435)
            for e in (-1, 1):
                m.box("t_wood_old", (xc, wy + e * 0.54, 1.7 + 1.25), (0.11, 0.1, 2.56))
                m.beam("t_wood_old", (xc - sx * 0.002, wy + e * 0.545, 4.19), (xc - sx * 0.002, wy - e * 0.035, 4.77), 0.11, 0.1)
            m.box("t_wood_old", (xc - sx * 0.03, wy, 1.66), (0.17, 1.28, 0.07))
            m.box("t_wood_old", (xc + sx * 0.01, wy, 4.2), (0.05, 1.0, 0.035))
            m.box("t_wood_old", (xc + sx * 0.01, wy, 2.9), (0.05, 1.0, 0.035))
        xw = sx * (W / 2 - T - 0.015)                                                 # wood wainscot round the nave
        m.box("t_wood", (xw, 0, F + 0.55), (0.03, L - 2 * T - 0.02, 1.1))
        m.box("t_wood_old", (sx * (W / 2 - T - 0.035), 0, F + 1.12), (0.07, L - 2 * T - 0.02, 0.06))
        m.box("t_wood_old", (sx * (W / 2 - T - 0.03), 0, F + 0.06), (0.06, L - 2 * T - 0.02, 0.12))
        m.box("t_trim", (sx * (W / 2 + 0.02), 0, EH - 0.12), (0.08, L + 0.1, 0.24))         # eave board
        for cy in (y0, y1):
            m.box("t_trim", (sx * (W / 2 + 0.02), cy, zw), (0.12, 0.16, EH - F))             # corner boards
    # back wall (the chancel end) with a round window high in the gable
    solid("t_siding", (0, y1 - T / 2, zw), (W - 2 * T, T, EH - F))
    # gable ends: siding prisms under the roof slabs
    for cy in (y0 + T / 2, y1 - T / 2):
        _prism(m, "t_siding", (0, cy, EH), W - 0.02, T, RISE * 0.98, along="y")
    m.cyl("t_glass", (0, y1 - T / 2 - 0.02, EH + 1.3), 0.6, T + 0.04, sides=20, rot=Matrix.Rotation(math.radians(90), 4, 'X'))
    m.cyl("t_trim", (0, y1 + 0.03, EH + 1.3), 0.72, 0.04, sides=20, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    # front wall with the doorway into the tower porch
    DW, DH = 1.7, 2.9
    for sx in (-1, 1):
        a, b = DW / 2, W / 2 - T
        solid("t_siding", (sx * (a + b) / 2, y0 + T / 2, zw), (b - a, T, EH - F))
    solid("t_siding", (0, y0 + T / 2, (F + DH + EH) / 2), (DW, T, EH - F - DH))
    _roof(m, "t_roof_slate", 0, 0, W, L, EH, RISE)
    m.box("t_ceiling", (0, 0, EH + 0.05), (W - 2 * T, L - 2 * T, 0.1))                    # flat ceiling inside
    for ty in (-3.5, 0.0, 3.5):                                                           # tie beams under it
        m.box("t_wood_old", (0, ty, EH - 0.12), (W - 2 * T, 0.22, 0.22))
    # the bell tower over the entrance, a porch at its foot
    TW, TD, TH = 3.4, 3.0, 9.8
    ty0 = y0 - TD                                                                         # tower front face
    tcy = y0 - TD / 2
    m.box("t_stone", (0, tcy, F / 2 - 0.05), (TW + 0.3, TD + 0.3, F + 0.1))
    solid("t_wood", (0, tcy + T / 2, F), (TW - 2 * T, TD - T, 0.06))
    for cy in (ty0 + T / 2, y0 + T / 2):                              # a sill in each doorway
        solid("t_wood_old", (0, cy, F), (DW, T, 0.064))
    cols.append((0, tcy, F / 2, TW, TD, F))
    for sx in (-1, 1):
        solid("t_siding", (sx * (TW / 2 - T / 2), tcy, (F + TH) / 2), (T, TD, TH - F))
        a, b = DW / 2, TW / 2 - T
        solid("t_siding", (sx * (a + b) / 2, ty0 + T / 2, (F + TH) / 2), (b - a, T, TH - F))
        _window(m, sx * (TW / 2 - T / 2), tcy, 4.6, 0.6, 1.4, "y", T)
    solid("t_siding", (0, ty0 + T / 2, (F + DH + TH) / 2), (DW, T, TH - F - DH))
    m.box("t_ceiling", (0, tcy, 3.6), (TW - 2 * T, TD - 0.05, 0.1))                       # porch ceiling
    _window(m, 0, ty0 + T / 2, 5.4, 0.7, 1.5, "x", T)
    for sx in (-1, 1):                                                                    # door frame and open doors
        m.box("t_trim", (sx * (DW / 2 + 0.06), ty0 - 0.03, F + DH / 2), (0.12, 0.1, DH))
        m.box("t_paint_oldred", (sx * (DW / 2 + 0.05), ty0 - 0.45, F + DH / 2 - 0.05), (0.06, 0.85, DH - 0.1))
        for zz, hh in ((0.55, 0.72), (1.45, 0.72), (2.35, 0.72)):                         # raised panels both sides, strap hinges, a latch
            for e in (-1, 1):
                for yy in (-0.63, -0.27):
                    m.box("t_paint_oldred", (sx * (DW / 2 + 0.05) + e * 0.034, ty0 + yy, F + zz - 0.05), (0.014, 0.28, hh))
        for zz in (0.3, 2.5):
            m.box("t_hoop", (sx * (DW / 2 + 0.05) - sx * 0.046, ty0 - 0.3, F + zz), (0.012, 0.5, 0.045))
        m.cyl("t_hoop", (sx * (DW / 2 + 0.05) - sx * 0.06, ty0 - 0.8, F + 1.08), 0.03, 0.05, sides=10)
        m.box("t_trim", (sx * (DW / 2 + 0.06), y0 - 0.03, F + DH / 2), (0.12, 0.1, DH))
    m.box("t_trim", (0, ty0 - 0.05, F + DH + 0.12), (DW + 0.4, 0.14, 0.24))
    _prism(m, "t_trim", (0, ty0 - 0.08, F + DH + 0.24), DW + 0.6, 0.1, 0.45, along="y")                  # a little pediment
    m.box("t_trim", (0, y0 - 0.03, F + DH + 0.08), (DW + 0.24, 0.1, 0.16))
    # front steps, each running back under the next: they stood apart with bare ground between them, and from there
    # the porch was 2 cm too high to step up to (B1684)
    for out, dz in ((1.3, 0.12), (0.75, 0.22)):
        solid("t_stone", (0, ty0 - out / 2 + 0.05, dz / 2), (DW + 1.2, out + 0.1, dz))
    for cy in (ty0, y0):
        for sx in (-1, 1):
            m.box("t_trim", (sx * (TW / 2 + 0.02), cy + (0.0 if cy == y0 else 0.02), (F + TH) / 2), (0.14, 0.14, TH - F))
    m.box("t_trim", (0, tcy, TH - 0.1), (TW + 0.25, TD + 0.25, 0.25))                     # cornice
    # open belfry: corner posts, a rail, louvered half walls, the bell
    BZ = TH + 0.15
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_trim", (sx * (TW / 2 - 0.2), tcy + sy * (TD / 2 - 0.2), BZ + 1.3), (0.32, 0.32, 2.6))
    for (cx, cy, sx_, sy_) in ((0, ty0 + 0.2, TW - 0.4, 0.1), (0, y0 - 0.2, TW - 0.4, 0.1),
                               (-(TW / 2 - 0.2), tcy, 0.1, TD - 0.4), (TW / 2 - 0.2, tcy, 0.1, TD - 0.4)):
        m.box("t_trim", (cx, cy, BZ + 0.55), (sx_, sy_, 1.1))
        if cy == tcy:                                                                     # the sides are louvered: boards that overlap, sloping out and down
            for k in range(10):
                m.box("t_trim", (cx, cy, BZ + 1.17 + 0.15 * k), (0.2, sy_ * 0.98, 0.022), rot=(0, math.radians(48 if cx > 0 else -48), 0))
        else:                                                                             # front and back stand open on the bell, with an arched head
            for e in (-1, 1):
                m.beam("t_trim", (cx + e * (TW / 2 - 0.36), cy, BZ + 2.05), (cx + e * (TW / 2 - 0.95), cy, BZ + 2.62), 0.12)
            m.box("t_trim", (cx, cy, BZ + 1.13), (sx_, 0.18, 0.07))
    m.box("t_trim", (0, tcy, BZ + 2.7), (TW + 0.1, TD + 0.1, 0.22))
    m.box("t_wood_old", (0, tcy, BZ + 0.02), (TW - 0.5, TD - 0.5, 0.05))                  # belfry floor
    bell = [((0, tcy, BZ + 2.1), 0.12), ((0, tcy, BZ + 2.0), 0.36), ((0, tcy, BZ + 1.6), 0.42), ((0, tcy, BZ + 1.25), 0.6),
            ((0, tcy, BZ + 1.15), 0.66)]
    m.lathe("g_gold", bell[::-1], sides=16, tip=False)
    m.box("t_wood_old", (0, tcy, BZ + 2.25), (TW - 0.6, 0.2, 0.2))                        # headstock
    # spire: an eight-sided slate cone on a short octagonal drum, a cross on top
    SZ = BZ + 2.8
    m.cyl("t_trim", (0, tcy, SZ), 1.55, 0.6, sides=8)
    # (build 3738: one smooth plain cone) a flared skirt at the foot, then lapped bands of slate with a shadow line at each
    # (B2435: each band was an open tube wider than the one below, and the sky showed through the rings as blue-white
    # lines) one closed shell: every course of slate steps out 2.5 cm over the one under it
    crs, n_ = [((0, tcy, SZ + 0.5), 1.5), ((0, tcy, SZ + 0.5), 1.98)], 20
    sp = lambda u: 1.6 * (1 - u) + 0.05 * u + 0.36 * max(0.0, 1 - u / 0.085) ** 1.6
    for k_ in range(n_):
        z0_, z1_ = SZ + 0.53 + 6.67 * k_ / n_, SZ + 0.53 + 6.67 * (k_ + 1) / n_
        out = 0.028 * (1 - 0.6 * k_ / n_)
        crs += [((0, tcy, z0_), sp(k_ / n_) + out), ((0, tcy, z1_), sp((k_ + 1) / n_) + 0.004)]
    m.lathe("t_roof_slate", crs, sides=8, tip=False)
    for a_ in range(8):                                                                   # lead rolls down the eight hips
        q_ = a_ * math.pi / 4
        for u_, v_ in ((0.0, 0.09), (0.09, 0.995)):
            m.beam("t_lead", (math.cos(q_) * (sp(u_) + 0.02), tcy + math.sin(q_) * (sp(u_) + 0.02), SZ + 0.53 + 6.67 * u_),
                   (math.cos(q_) * (sp(v_) + 0.02), tcy + math.sin(q_) * (sp(v_) + 0.02), SZ + 0.53 + 6.67 * v_), 0.05)
    m.cyl("g_gold", (0, tcy, SZ + 7.15), 0.11, 0.2, sides=8, r1=0.04)                   # ball under the cross
    CZ = SZ + 7.1
    m.box("g_gold", (0, tcy, CZ + 0.5), (0.09, 0.09, 1.1))
    m.box("g_gold", (0, tcy, CZ + 0.7), (0.6, 0.09, 0.09))
    # inside: pews, aisle runner, chancel, altar, pulpit, lamps
    for row in range(7):
        py = -4.8 + row * 1.15
        for sx in (-1, 1):
            px = sx * 2.0
            # Pews face the altar at chair height, and you can sit in them (B1984, B1444): they faced the door, 25 cm high.
            solid("t_wood", (px, py, F + 0.43), (2.5, 0.42, 0.04), col=False)            # seat
            m.box("t_wood", (px, py + 0.17, F + 0.36), (2.44, 0.03, 0.1))               # its front apron
            solid("t_wood", (px, py - 0.25, F + 0.62), (2.5, 0.05, 0.72), col=False, rot=(math.radians(-6), 0, 0))    # back
            m.box("t_wood_old", (px, py - 0.3, F + 0.99), (2.56, 0.09, 0.04))            # cap rail
            m.box("t_wood_old", (px, py - 0.34, F + 0.6), (2.3, 0.07, 0.03))             # hymnal rack for the row behind
            m.box("t_wood_old", (px, py - 0.375, F + 0.65), (2.3, 0.015, 0.1))
            for k in range(4):
                hx, n2 = px - 0.9 + k * 0.6 + rng.uniform(-0.08, 0.08), 1 + ((row * 5 + k * 3) % 3 == 0)
                for j in range(n2):
                    hymnal(m, "t_paint_oldred" if (row + k + j) % 4 else "t_leather", (hx + j * 0.15, py - 0.345, F + 0.71 + rng.uniform(-0.004, 0.004)), 0.0, rng.uniform(-0.05, 0.05))
            for ex in (-1.22, 1.22):
                # pew ends cut from one upright board, sweeping up from the seat to a rounded head, on a plinth (B2435)
                prof = [(0.24, 0.0), (0.24, 0.56), (0.225, 0.62), (0.18, 0.66), (0.1, 0.69), (0.03, 0.74), (-0.02, 0.82), (-0.05, 0.92), (-0.075, 1.0),
                        (-0.12, 1.055), (-0.18, 1.08), (-0.25, 1.07), (-0.305, 1.025), (-0.335, 0.96), (-0.34, 0.88), (-0.34, 0.0)]
                pts = [(py + a_, F + 0.03 + b_) for a_, b_ in prof]
                for sd, xe in ((-1, px + ex - 0.04), (1, px + ex + 0.04)):
                    vs = [m.bm.verts.new((xe, a_, b_)) for a_, b_ in (pts if sd > 0 else pts[::-1])]
                    f_ = m.bm.faces.new(vs)
                    m.own_uv[f_] = {v: ((v.co.z + row * 0.37 + ex) / 2.0, (v.co.y * 0.7 + row * 0.9) / 2.0) for v in vs}
                    m._tag([f_], "t_wood")
                for (a_, b_), (c_, d_) in zip(pts, pts[1:] + pts[:1]):
                    f_ = m.poly("t_wood_old", [(px + ex - 0.04, a_, b_), (px + ex + 0.04, a_, b_), (px + ex + 0.04, c_, d_), (px + ex - 0.04, c_, d_)])
                    f_.normal_update()
                    if f_.normal.dot(Vector((0, (a_ + c_) / 2 - py + 0.05, (b_ + d_) / 2 - F - 0.5))) < 0:
                        f_.normal_flip()
                m.box("t_wood_old", (px + ex, py - 0.05, F + 0.08), (0.105, 0.62, 0.12))
            cols.append((px, py + 0.0, F + 0.21, 2.56, 0.5, 0.42))                        # the seat box stays under the sitter (B1444)
            cols.append((px, py - 0.29, F + 0.5, 2.56, 0.08, 1.0))                        # the back, behind the sitter
            G["seats_along"](px - 1.19, py + 0.1, px + 1.19, py + 0.1, F + 0.45, 0, 1, 0.42, 0.45)
    m.box("t_rug_rust", (0, -1.05, F + 0.045), (1.1, 10.3, 0.04))                              # aisle runner, clear of the boards
    CH = 0.30                                                                              # low enough to step up to from the boards
    solid("t_wood", (0, 5.45, F + CH / 2), (W - 2 * T, 2.6, CH))                           # chancel step
    m.box("t_trim", (0, 4.15, F + CH / 2), (W - 2 * T, 0.04, CH))
    solid("t_wood_old", (0, 5.95, F + CH + 0.48), (2.0, 0.8, 0.96))                        # altar
    m.box("t_white", (0, 5.95, F + CH + 0.97), (2.15, 0.9, 0.03))
    m.box("t_white", (0, 5.53, F + CH + 0.72), (1.4, 0.02, 0.5))                           # altar cloth front
    for ax in (-0.6, 0.6):
        m.cyl("g_gold", (ax, 5.95, F + CH + 0.98), 0.04, 0.32, sides=8)                    # candlesticks
        m.cyl("t_white", (ax, 5.95, F + CH + 1.3), 0.022, 0.16, sides=6)
    m.box("t_wood_old", (0, y1 - T - 0.04, 3.6), (0.12, 0.05, 1.6))                        # the cross on the back wall
    m.box("t_wood_old", (0, y1 - T - 0.04, 3.95), (0.8, 0.05, 0.12))
    solid("t_wood_old", (-2.6, 4.7, F + CH + 0.55), (0.9, 0.7, 1.1))                       # pulpit
    m.box("t_wood", (-2.6, 4.55, F + CH + 1.15), (1.0, 0.6, 0.06), rot=(math.radians(-14), 0, 0))
    # The chancel, furnished (B1984): a paneled reredos behind the altar, a rail with turned balusters and a gap at
    # the aisle, paneling on the altar and pulpit, flowers, an open Bible, tall candle stands, a rug, wall sconces.
    zc = F + CH
    yb = y1 - T
    m.box("t_wood", (0, yb - 0.05, zc + 1.1), (3.6, 0.06, 2.2))
    m.box("t_wood_old", (0, yb - 0.09, zc + 2.24), (3.8, 0.14, 0.12))
    m.box("t_wood_old", (0, yb - 0.09, zc + 0.08), (3.7, 0.1, 0.16))
    for k in range(4):
        m.box("t_wood_old", (-1.8 + k * 1.2, yb - 0.09, zc + 1.15), (0.1, 0.05, 2.1))
    for k in range(3):
        cx_ = -1.2 + k * 1.2
        m.box("t_wood_old", (cx_, yb - 0.085, zc + 1.2), (0.86, 0.02, 1.5))
        m.cyl("t_wood_old", (cx_, yb - 0.075, zc + 1.95), 0.43, 0.02, sides=16, rot=Matrix.Translation((0, 0.01, 0)) @ Matrix.Rotation(math.radians(90), 4, 'X') @ Matrix.Translation((0, 0, -0.01)))
    m.box("t_rug_rust", (0, 5.2, zc + 0.012), (3.4, 1.3, 0.02))
    for k in range(3):                                                                     # altar front panels
        m.box("t_wood", (-0.64 + k * 0.64, 5.545, zc + 0.3), (0.5, 0.02, 0.36))
    m.box("t_white", (0, 5.85, zc + 1.0), (0.42, 0.3, 0.025), rot=(math.radians(12), 0, 0))    # the open Bible
    m.box("t_red", (0, 5.85, zc + 1.016), (0.012, 0.3, 0.004), rot=(math.radians(12), 0, 0))
    for ax in (-0.92, 0.92):                                                               # flowers on the altar
        m.cyl("g_gold", (ax, 6.05, zc + 0.985), 0.05, 0.2, sides=10, r1=0.075)
        for k in range(7):
            _blob(m, "g_leaf" if k < 3 else ("t_white", "t_petal")[k % 2], (ax + rng.uniform(-0.09, 0.09), 6.05 + rng.uniform(-0.06, 0.06), zc + 1.24 + rng.uniform(0, 0.12)),
                  (0.06, 0.06, 0.06), rng, jitter=0.25, subdiv=0)
    for ax in (-1.55, 1.55):                                                               # tall candle stands
        m.cyl("g_gold", (ax, 6.1, zc), 0.14, 0.04, sides=10)
        m.cyl("g_gold", (ax, 6.1, zc + 0.04), 0.025, 1.2, sides=8)
        m.cyl("g_gold", (ax, 6.1, zc + 1.24), 0.07, 0.03, sides=10)
        m.cyl("t_white", (ax, 6.1, zc + 1.27), 0.028, 0.3, sides=6)
        cols.append((ax, 6.1, zc + 0.75, 0.2, 0.2, 1.5))
    for sx in (-1, 1):                                                                     # the rail
        x0_, x1_ = sx * 0.75, sx * (W / 2 - T - 0.05)
        m.box("t_wood", ((x0_ + x1_) / 2, 4.3, zc + 0.8), (abs(x1_ - x0_), 0.1, 0.06))
        m.box("t_wood", ((x0_ + x1_) / 2, 4.3, zc + 0.08), (abs(x1_ - x0_), 0.07, 0.05))
        for k in range(11):
            bx_ = x0_ + (x1_ - x0_) * k / 10
            if k in (0, 10):
                m.box("t_wood", (bx_, 4.3, zc + 0.44), (0.11, 0.11, 0.88))
            else:
                m.cyl("t_wood", (bx_, 4.3, zc + 0.1), 0.022, 0.68, sides=8)
                m.cyl("t_wood", (bx_, 4.3, zc + 0.3), 0.04, 0.2, sides=8, r1=0.022)
        cols.append(((x0_ + x1_) / 2, 4.3, zc + 0.42, abs(x1_ - x0_), 0.1, 0.84))
        m.box("t_iron", (sx * 2.6, yb - 0.06, zc + 2.0), (0.04, 0.12, 0.04))               # sconces on the back wall
        m.cyl("g_gold", (sx * 2.6, yb - 0.14, zc + 1.92), 0.06, 0.05, sides=8)
        m.cyl("lamp_bulb", (sx * 2.6, yb - 0.14, zc + 1.97), 0.045, 0.14, sides=8, r1=0.02)
    for k in range(3):                                                                     # pulpit panels and a step
        m.box("t_wood", (-2.6 + (k - 1) * 0.28, 4.7 - 0.356, zc + 0.6), (0.22, 0.012, 0.7))
    m.box("t_wood_old", (-2.6, 4.7, zc + 1.11), (1.0, 0.8, 0.05))
    for ly in (-3.0, 1.8):                                                                 # hanging lamps
        m.box("t_iron", (0, ly, EH - 0.75), (0.02, 0.02, 1.5))
        m.cyl("t_iron", (0, ly, EH - 1.75), 0.3, 0.26, sides=12, r1=0.12)
        m.cyl("lamp_bulb", (0, ly, EH - 1.78), 0.26, 0.03, sides=12)
    # a hymn-book table against the front wall, out of the way: it stood across the doorway (B1684)
    solid("t_wood_old", (2.3, -6.55, F + 0.45), (1.2, 0.36, 0.9))
    for k in range(5):
        for j in range(1 + (k * 2) % 4):
            hymnal(m, "t_paint_oldred" if (k + j) % 3 else "t_leather", (1.9 + 0.19 * k, -6.55, F + 0.916 + j * 0.032), rng.uniform(-0.12, 0.12), 0.0, flat=True)
    # a lamp over the door outside
    m.cyl("t_iron", (0, ty0 - 0.25, F + DH + 0.75), 0.12, 0.3, sides=8, r1=0.08)
    m.cyl("lamp_bulb", (0, ty0 - 0.25, F + DH + 0.72), 0.08, 0.04, sides=8)
    # (toward 88%) leafy bushes along the side walls between the windows, and a creeper up the back corner
    cards = []
    for sx in (-1, 1):
        for by_ in (-5.8, -2.95, 0.0, 2.95, 5.8):
            _bush(m, cards, sx * (W / 2 + 0.7), by_ + rng.uniform(-0.2, 0.2), rng.uniform(0.5, 0.65), rng.uniform(0.8, 1.1), rng, cols)
    for dX, dZ, r_, h_ in ((10.9, 9.0, 0.8, 1.7), (11.0, 12.6, 0.7, 1.4), (10.8, 16.2, 0.85, 1.8), (10.9, 19.4, 0.7, 1.5),
                           (-10.6, 8.0, 0.75, 1.5), (-10.9, 13.0, 0.8, 1.9), (3.0, 7.7, 0.6, 1.1), (-3.5, 7.7, 0.6, 1.0)):
        _bush(m, cards, -dZ, dX, r_, h_, rng, cols, n=int(75 * r_ * h_))                   # (B1984) clipped bushes by the churchyard fence
    # (build 3738, churchyard 80) worn flagstones sunk in the grass from the lych gate to the door steps
    prng = random.Random(3738)
    px_ = -16.0
    while px_ < 1.2:
        u_ = min(1.0, max(0.0, (px_ + 8.0) / 8.5)); py_ = -13.8 + 1.9 * u_ * u_ * (3 - 2 * u_) + prng.uniform(-0.15, 0.15)   # outside the fence line (y -12), in to the steps
        w_, d_ = prng.uniform(0.38, 0.85), prng.uniform(0.55, 1.1)
        _worn(m, "t_flagstone", (px_, py_, 0.012), (w_, d_, 0.05), prng, 0.012, 0.01)
        cols.append((px_, py_, 0.012, w_, d_, 0.05))
        if prng.random() < 0.45:
            _tuft(m, px_ + w_ * 0.5 + 0.05, py_ + prng.uniform(-0.3, 0.3), prng, 0.16)
        px_ += w_ + prng.uniform(0.1, 0.22)
    for sx in (-1, 1):                                                                    # (build 3738) a tall clipped yew each side of the tower door
        _bush(m, cards, sx * 3.7, ty0 - 0.4, 0.85, 3.3, rng, cols, n=150)
        m.cyl("t_bark", (sx * 3.7, ty0 - 0.4, -0.1), 0.09, 0.7, sides=7)
    # (Dec 31 evening) a lych gate in the churchyard fence's gap toward the lane: four oak posts on stone footings
    # under a shingled roof, high enough to ride through, with a low stone wall each side closing the rest of the gap
    gx_, gy_ = -18.0, -12.0                                                                # world offset (-12, +18) from the chapel
    for sx in (-1, 1):
        for sy in (-1, 1):
            px_, py_ = gx_ + sx * 1.5, gy_ + sy * 0.8
            m.box("t_stone", (px_, py_, 0.1), (0.42, 0.42, 0.8))
            m.box("t_timber", (px_, py_, 1.75), (0.2, 0.2, 2.9))
            cols.append((px_, py_, 1.4, 0.3, 0.3, 3.2))
            m.beam("t_timber", (px_, py_, 2.5), (px_ - sx * 0.6, py_, 3.15), 0.1)
        m.box("t_timber", (gx_ + sx * 1.5, gy_, 3.2), (0.18, 2.3, 0.2))
        m.box("t_stone", (gx_ + sx * 2.15, gy_, 0.25), (0.9, 0.4, 1.1))
        m.box("t_menhir", (gx_ + sx * 2.15, gy_, 0.83), (0.98, 0.5, 0.08))
        cols.append((gx_ + sx * 2.15, gy_, 0.4, 0.9, 0.4, 1.0))
    for sy in (-1, 1):
        m.box("t_timber", (gx_, gy_ + sy * 0.8, 3.2), (3.4, 0.16, 0.2))
        m.box("t_roof_slate", (gx_, gy_ + sy * 0.68, 3.84), (3.9, 1.85, 0.07), rot=(-sy * 0.705, 0, 0))
        for k in range(5):
            m.beam("t_wood_old", (gx_ - 1.6 + k * 0.8, gy_ + sy * 1.2, 3.28), (gx_ - 1.6 + k * 0.8, gy_, 4.3), 0.08)
    m.box("t_wood_old", (gx_, gy_, 4.3), (3.6, 0.1, 0.14))
    m.box("t_wood_old", (gx_, gy_, 4.36), (3.94, 0.16, 0.05))
    for sx in (-1, 1):
        m.box("t_wood_old", (gx_ + sx * 1.72, gy_, 3.57), (0.05, 1.0, 0.54))               # boarded gable ends
    m.box("t_timber", (gx_, gy_, 4.62), (0.07, 0.07, 0.5)); m.box("t_timber", (gx_, gy_, 4.7), (0.07, 0.3, 0.07))
    for k in range(14):
        weed(m, gx_ + rng.choice((-1, 1)) * rng.uniform(1.4, 2.6), gy_ + rng.uniform(-0.5, 0.5), rng, rng.uniform(0.2, 0.36))
    cx_ = W / 2 + 0.03
    m.beam("t_timber", (cx_ + 0.04, 6.4, -0.3), (cx_ + 0.03, 6.3, 2.2), 0.05)
    for k in range(150):
        z_ = 5.2 * math.sqrt(rng.random())
        y_ = 6.35 + rng.uniform(-1, 1) * (0.25 + 0.16 * z_)
        if z_ < 0.2 or y_ > 6.95 or (3.75 < y_ < 5.05 and 1.5 < z_ < 5.0):
            continue
        _card(m, cards, (cx_ + rng.uniform(0.05, 0.11), y_, z_), rng.uniform(0.36, 0.52), rng.uniform(72, 92), math.pi / 2 + rng.uniform(-0.45, 0.45), rng)
    return _cards_uv(m.finish(), cards), cols


def winery(G):
    """Ridge Vineyard's winery: a fieldstone barn with a board-and-batten upper story under a steep roof, its big
    door slid open; inside, oak barrels on racks along both walls, a tasting counter with bottles at the back."""
    Mesh, _prism = G["Mesh"], G["_prism"]
    m = Mesh("RidgeWinery")
    W, L, T, F, SH, EH, RISE = 11.0, 17.0, 0.45, 0.12, 3.2, 6.0, 4.6
    cols = []

    def solid(mat, c, s, col=True, rot=(0, 0, 0)):
        m.box(mat, c, s, rot=rot)
        if col:
            cols.append((c[0], c[1], c[2], s[0], s[1], s[2]))

    y0, y1 = -L / 2, L / 2
    m.box("t_cobble", (0, 0, F / 2 - 0.02), (W - 0.1, L - 0.1, F + 0.04))
    cols.append((0, 0, F / 2, W, L, F))
    DW, DH = 3.4, 3.1
    # stone lower story, timber upper story (inset a little), front and back gables in boards
    for sx in (-1, 1):
        solid("t_stone", (sx * (W / 2 - T / 2), 0, SH / 2), (T, L, SH))
        m.box("t_wood_gray", (sx * (W / 2 - 0.18), 0, (SH + EH) / 2), (0.16, L - 0.1, EH - SH))
        cols.append((sx * (W / 2 - 0.18), 0, (SH + EH) / 2, 0.16, L, EH - SH))
        for k in range(18):                                                               # battens
            m.box("t_wood_gray", (sx * (W / 2 - 0.08), y0 + 0.5 + k * (L - 1.0) / 17, (SH + EH) / 2), (0.05, 0.08, EH - SH))
        for wy in (-5.0, 0.0, 5.0):                                                       # small deep windows
            m.box("t_glass", (sx * (W / 2 - T / 2), wy, 1.9), (T + 0.04, 0.9, 1.0))
            m.box("t_timber", (sx * (W / 2 + 0.01), wy, 2.45), (0.06, 1.2, 0.12))         # lintel
            xw2 = sx * (W / 2 - T - 0.03)                                                 # inside: a timber frame and a four-pane sash (B2437: bare gray squares)
            for e in (-1, 1):
                m.box("t_timber", (xw2, wy + e * 0.5, 1.9), (0.09, 0.1, 1.2)); m.box("t_timber", (xw2, wy, 1.9 + e * 0.55), (0.08, 0.9, 0.1))
            m.box("t_wood_old", (xw2, wy, 1.9), (0.05, 0.035, 1.0)); m.box("t_wood_old", (xw2, wy, 1.9), (0.05, 0.9, 0.035))
            m.box("t_timber", (sx * (W / 2 + 0.01), wy, 1.36), (0.08, 1.1, 0.08))         # sill
    solid("t_stone", (0, y1 - T / 2, SH / 2), (W - 2 * T, T, SH))
    m.box("t_wood_gray", (0, y1 - 0.18, (SH + EH) / 2), (W - 0.5, 0.16, EH - SH + 0.04))
    for sx in (-1, 1):
        a, b = DW / 2, W / 2 - T
        solid("t_stone", (sx * (a + b) / 2, y0 + T / 2, SH / 2), (b - a, T, SH))
    m.box("t_timber", (0, y0 + T / 2, DH + 0.12), (DW + 0.6, T + 0.06, 0.24))               # door header beam
    m.box("t_wood_gray", (0, y0 + 0.18, (SH + EH) / 2), (W - 0.5, 0.16, EH - SH + 0.04))   # down to the stone: a 10 cm slot of daylight ran over it (B2437)
    for cy in (y0 + 0.18, y1 - 0.18):
        _prism(m, "t_wood_gray", (0, cy, EH), W - 0.4, 0.16, RISE * 0.97, along="y")
    for f in m.bm.faces:                                                                  # its boards stand upright under the battens, grain and all (B2442)
        if m.mats[f.material_index] == "t_wood_gray":
            f.normal_update()
            side = 1 if abs(f.normal.x) > 0.7 else 0
            m.own_uv[f] = {v: (v.co.z / 2.0, v.co[side] / 2.0) for v in f.verts}
    # (build 3743, world-ridge-yard: the upper story was still one dark flat brown from across the yard) the boards are
    # a lighter, sun-grayed wood (t_wood_gray) and the darker battens stand every half meter, on the gable too
    for k in range(-11, 12):                                                              # battens on the front
        bx_ = k * 0.5
        if abs(bx_) > W / 2 - 0.5:
            continue
        m.box("t_wood_gray", (bx_, y0 + 0.08, (SH + EH) / 2), (0.07, 0.05, EH - SH))
        top = EH + RISE * 0.97 * (1 - abs(bx_) / (W / 2 - 0.2)) - 0.12
        if top > EH + 0.3 and not (abs(bx_) < 0.75 and top > EH + 0.6):                   # clear of the loft window
            m.box("t_wood_gray", (bx_, y0 + 0.08, (EH + 0.1 + top) / 2), (0.07, 0.05, top - EH - 0.1))
    m.box("t_glass", (0, y0 + 0.058, EH + 1.4), (1.1, 0.1, 1.1))                             # hay-loft window
    # (build 3738: the upper story read as one flat dark brown) pale bargeboards up the rakes, a belt board at the eave
    # line, corner boards, and a framed four-pane loft window
    for sx in (-1, 1):
        m.beam("t_trim", (sx * (W / 2 - 0.1), y0 + 0.02, EH - 0.02), (0, y0 + 0.02, EH + RISE * 0.97 - 0.06), 0.17)
        m.box("t_trim", (sx * (W / 2 - 0.36), y0 + 0.06, (SH + EH) / 2), (0.16, 0.07, EH - SH))
        m.box("t_trim", (sx * 0.64, y0 + 0.03, EH + 1.4), (0.12, 0.08, 1.4))
    m.box("t_trim", (0, y0 + 0.05, EH + 0.02), (W - 0.6, 0.07, 0.18))
    for dz in (-0.64, 0.64):
        m.box("t_trim", (0, y0 + 0.03, EH + 1.4 + dz), (1.41, 0.088, 0.12))
    m.box("t_trim", (0, y0 + 0.02, EH + 1.4), (0.05, 0.06, 1.16)); m.box("t_trim", (0, y0 + 0.02, EH + 1.4), (1.16, 0.06, 0.05))
    m.box("t_trim", (0, y0 + 0.0, EH + 0.72), (1.6, 0.16, 0.06))
    m.box("t_timber", (0, y0 + 0.05, EH + 1.4), (1.3, 0.06, 1.3))
    _roof(m, "t_roof_brown", 0, 0, W, L, EH, RISE, over=0.6)
    m.box("t_ceiling", (0, 0, EH + 0.04), (W - 0.5, L - 0.5, 0.08))
    for ty in (-5.6, -2.8, 0.0, 2.8, 5.6):                                                # exposed beams
        m.box("t_timber", (0, ty, EH - 0.16), (W - 0.5, 0.26, 0.3))
    m.box("t_timber", (0, 0, EH - 0.45), (0.3, L - 0.5, 0.3))
    jy = -L / 2 + 0.75
    while jy < L / 2 - 0.5:                                                               # (build 3738: a flat plain ceiling) loft joists between the beams
        if min(abs(jy - ty) for ty in (-5.6, -2.8, 0.0, 2.8, 5.6)) > 0.3:
            m.box("t_wood_old", (0, jy, EH - 0.06), (W - 0.5, 0.07, 0.17))
        jy += 0.56
    for py in (-2.8, 2.8):                                                                # two posts down the middle
        solid("t_timber", (0, py, EH / 2), (0.3, 0.3, EH))
    # the barn door, slid open along its rail to the right
    m.box("t_iron", (DW * 0.55, y0 - 0.12, DH + 0.35), (DW * 2.3, 0.06, 0.08))
    solid("t_wood_old", (DW * 0.98, y0 - 0.16, DH / 2 + 0.05), (DW + 0.1, 0.1, DH), col=False)
    for zz in (0.4, DH / 2, DH - 0.3):
        m.box("t_timber", (DW * 0.98, y0 - 0.22, zz + 0.05), (DW + 0.1, 0.05, 0.16))
    m.beam("t_timber", (DW * 0.98 - DW / 2, y0 - 0.22, 0.45), (DW * 0.98 + DW / 2, y0 - 0.22, DH - 0.25), 0.14, 0.05)
    # barrels on racks along both walls, two high, heads toward the aisle
    rx = Matrix.Rotation(math.radians(90), 4, 'Y')
    for sx in (-1, 1):
        x_in = sx * (W / 2 - T - 0.62)
        solid("t_timber", (x_in, 0.4, 0.18), (1.1, 12.2, 0.12), col=False)
        cols.append((x_in, 0.4, 1.0, 1.3, 12.4, 2.0))
        for k in range(10):
            by = -5.4 + k * 1.2
            for tier, bz in enumerate((0.72, 1.74)):
                if tier == 1 and k in (3, 8):
                    continue
                L_ = 1.0
                keg(m, (x_in - sx * L_ / 2, by + 0.4, bz), Matrix.Rotation(math.radians(90 * sx), 4, 'Y') @ Matrix.Rotation((k * 5 + tier * 3) % 7 * 0.4, 4, 'Z'), L_,
                    wood="t_wood_old" if (k + tier) % 4 else "t_wood", k=(k * 0.37 + tier * 0.71 + sx * 0.13) % 2)
            m.box("t_timber", (x_in, by + 0.4, 1.2), (1.1, 0.12, 0.1))
    # (B1984, sixth pass) the cellar hands' working clutter: bungs, taps and chalk tallies on the barrel heads, a
    # racking table, buckets, a coiled hose on the post, a ladder on the racks, floor drains, lamps over the aisle
    wr = random.Random(1023)
    for sx in (-1, 1):
        hx_ = sx * (W / 2 - T - 0.62) - sx * 0.469                                            # on the heads, down inside the rims
        for k in range(10):
            by = -5.4 + k * 1.2 + 0.4
            for tier, bz in enumerate((0.72, 1.74)):
                if tier == 1 and k in (3, 8):
                    continue
                m.cyl("t_timber", (hx_ + sx * 0.02, by, bz + 0.2), 0.035, 0.05, sides=8, rot=Matrix.Rotation(math.radians(-90 * sx), 4, 'Y'))
                if tier == 0 and k % 3 == 1:
                    m.cyl("t_iron", (hx_ + sx * 0.02, by, bz - 0.24), 0.02, 0.12, sides=8, rot=Matrix.Rotation(math.radians(-90 * sx), 4, 'Y'))
                    m.box("t_iron", (hx_ - sx * 0.09, by, bz - 0.2), (0.02, 0.02, 0.07))
                for q in range(wr.randint(2, 5)):                                          # chalk tally strokes
                    m.box("g_cream", (hx_, by - 0.12 + q * 0.045, bz - 0.02), (0.008, 0.012, 0.11), rot=(wr.uniform(-0.15, 0.15), 0, 0))
                m.box("g_cream", (hx_, by, bz - 0.13), (0.008, wr.uniform(0.12, 0.24), 0.012))
    for py_ in (-2.8, 2.8):                                                                # (eighth pass) a lantern on each post, sacks at its foot
        m.box("t_iron", (0, py_ - 0.2, 2.25), (0.05, 0.12, 0.03)); m.box("t_iron", (0, py_ - 0.27, 2.2), (0.12, 0.12, 0.02))
        m.box("lamp_bulb", (0, py_ - 0.27, 2.08), (0.09, 0.09, 0.2)); m.box("t_iron", (0, py_ - 0.27, 1.97), (0.12, 0.12, 0.02))
    for k in range(4):
        sack(m, (-0.55 - (k % 2) * 0.05, 3.3 + (k % 2) * 0.05, F + 0.1 + k * 0.165), (0.58, 0.88, 0.215), 0.08 * (k % 3 - 1), wr)
    cols.append((-0.57, 3.32, F + 0.35, 0.65, 0.95, 0.7))
    bx_, by_ = -1.7, -1.2                                                                  # (ninth pass) a barrel on a low cart, cases of bottles by the counter
    m.box("t_wood_old", (bx_, by_, F + 0.3), (0.8, 1.3, 0.06))
    for ex in (-0.4, 0.4):
        for ey in (-0.45, 0.45):
            m.cyl("t_hoop", (bx_ + ex - 0.03 * (ex > 0) * 2 + 0.03, by_ + ey, F + 0.16), 0.16, 0.05, sides=22, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    keg(m, (bx_, by_ + 0.5, F + 0.78), Matrix.Rotation(math.radians(90), 4, 'X') @ Matrix.Rotation(0.5, 4, 'Z'), 1.0, k=0.9)
    m.cyl("t_timber", (bx_, by_, F + 1.19), 0.035, 0.04, sides=10)
    for ey in (-0.45, 0.45):                                                               # the cart's axles, and hubs on the wheels
        m.cyl("t_hoop", (bx_ - 0.44, by_ + ey, F + 0.16), 0.02, 0.88, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        m.box("t_wood_old", (bx_, by_ + ey, F + 0.225), (0.66, 0.09, 0.1))
    for e in (-1, 1):
        m.box("t_timber", (bx_ + e * 0.25, by_, F + 0.37), (0.1, 1.0, 0.1))
    m.beam("t_iron", (bx_, by_ - 0.65, F + 0.3), (bx_, by_ - 1.5, F + 0.75), 0.03)
    cols.append((bx_, by_, F + 0.6, 0.9, 1.3, 1.2))
    for k in range(5):
        cx2, cz2 = 2.95, F + 0.02 + (k % 3) * 0.3
        cy2 = 5.7 + (k // 3) * 0.6
        m.box("t_wood", (cx2, cy2, cz2 + 0.14), (0.5, 0.36, 0.28))
        if k % 3 == 2 or k == 4:
            for q in range(6):
                m.cyl("t_green", (cx2 - 0.15 + (q % 3) * 0.15, cy2 - 0.08 + (q // 3) * 0.16, cz2 + 0.2), 0.035, 0.2, sides=6)
    cols.append((2.95, 6.0, F + 0.45, 0.52, 1.0, 0.9))
    for sx in (-1, 1):                                                                     # (tenth pass) iron lanterns on the stone walls
        for ly in (-2.5, 2.5):
            wx_ = sx * (W / 2 - T)
            m.box("t_iron", (wx_ - sx * 0.1, ly, 2.85), (0.2, 0.03, 0.03)); m.box("t_iron", (wx_ - sx * 0.2, ly, 2.78), (0.14, 0.14, 0.02))
            m.box("lamp_bulb", (wx_ - sx * 0.2, ly, 2.66), (0.1, 0.1, 0.22)); m.box("t_iron", (wx_ - sx * 0.2, ly, 2.54), (0.14, 0.14, 0.02))
    tx_, ty_ = 2.2, 0.3                                                                    # the racking table
    solid("t_wood_old", (tx_, ty_, F + 0.84), (0.8, 1.9, 0.06), col=False)
    for ex in (-0.33, 0.33):
        for ey in (-0.85, 0.85):
            m.box("t_timber", (tx_ + ex, ty_ + ey, F + 0.41), (0.09, 0.09, 0.82))
    m.box("t_timber", (tx_, ty_, F + 0.25), (0.7, 1.75, 0.05))
    cols.append((tx_, ty_, F + 0.45, 0.8, 1.9, 0.9))
    for k in range(5):
        m.cyl("t_green", (tx_ - 0.2 + (k % 2) * 0.12, ty_ - 0.7 + k * 0.13, F + 0.87), 0.04, 0.24, sides=8)
        m.cyl("t_green", (tx_ - 0.2 + (k % 2) * 0.12, ty_ - 0.7 + k * 0.13, F + 1.11), 0.015, 0.1, sides=6)
    m.cyl("t_galv", (tx_ + 0.1, ty_ + 0.2, F + 0.87), 0.02, 0.12, sides=8, r1=0.11)             # a funnel
    m.box("t_leather", (tx_ - 0.05, ty_ + 0.6, F + 0.885), (0.3, 0.4, 0.03), rot=(0, 0, 0.2))  # the cellar book
    m.box("g_cream", (tx_ - 0.05, ty_ + 0.6, F + 0.902), (0.26, 0.36, 0.006), rot=(0, 0, 0.2))
    m.beam("t_pane", (tx_ + 0.2, ty_ + 0.45, F + 0.89), (tx_ + 0.25, ty_ + 0.85, F + 0.89), 0.025)  # a glass wine thief
    for k, (bx_, by_) in enumerate(((tx_ - 0.1, ty_ - 1.3), (0.45, 2.75), (-0.5, -2.6))):   # buckets
        pail(m, bx_, by_, F, q=0.6 + k * 1.3)
    coil(m, "t_hose", (-0.235, 2.8, 1.5), 0.24, 0.0125, 'x', turns=5, seed=4)                 # hose hung on a peg on the far post
    m.box("t_timber", (-0.2, 2.8, 1.76), (0.14, 0.05, 0.05))
    for (a0_, b0_) in zip(((-0.24, 2.84, 1.24), (-0.25, 2.8, 0.8), (-0.3, 2.66, 0.35), (-0.42, 2.42, F + 0.05)), ((-0.25, 2.8, 0.8), (-0.3, 2.66, 0.35), (-0.42, 2.42, F + 0.05), (-0.75, 2.2, F + 0.014))):
        m.cyl("t_hose", a0_, 0.0125, (Vector(b0_) - Vector(a0_)).length, sides=10, cap=False, rot=(Vector(b0_) - Vector(a0_)).to_track_quat('Z', 'Y').to_matrix().to_4x4())
    lx_ = -(W / 2 - T - 1.2)                                                               # a ladder against the racks
    for e in (-0.2, 0.2):
        m.beam("t_wood", (lx_ + 0.75, 3.4 + e, F), (lx_ + 0.05, 3.4 + e, 2.5), 0.045)
    for q in range(8):
        t_ = 0.1 + q * 0.11
        m.box("t_wood", (lx_ + 0.75 - 0.7 * t_, 3.4, F + (2.5 - F) * t_), (0.03, 0.4, 0.03))
    for dy in (-5.0, 5.0):                                                                 # floor drains
        m.box("t_iron", (0, dy, F + 0.022), (0.45, 0.45, 0.012))
        for q in range(5):
            m.box("g_black", (-0.16 + q * 0.08, dy, F + 0.03), (0.03, 0.36, 0.004))
    for ly in (-5.6, 0.0, 5.6):                                                            # lamps hung over the aisle
        m.cyl("t_iron", (1.4, ly, 3.75), 0.008, EH - 0.3 - 3.75, sides=6)
        m.cyl("t_iron", (1.4, ly, 3.6), 0.22, 0.16, sides=16, r1=0.05)
        m.cyl("lamp_bulb", (1.4, ly, 3.52), 0.06, 0.1, sides=10)
    # the tasting counter at the back, shelves of bottles behind it
    solid("t_wood", (0, 6.0, 0.55), (4.6, 0.7, 1.1))
    m.box("t_wood_old", (0, 6.0, 1.12), (4.8, 0.85, 0.06))
    rng = random.Random(1022)
    for k in range(7):
        bx = -1.8 + k * 0.6
        m.cyl("t_green", (bx, 5.95, 1.15), 0.04, 0.24, sides=8)
        m.cyl("t_green", (bx, 5.95, 1.39), 0.015, 0.1, sides=6)
    for gx in (-1.2, -0.3, 0.9):                                                          # glasses
        m.cyl("t_pane", (gx, 5.75, 1.15), 0.03, 0.14, sides=8, r1=0.04)
    # (B2437: the bottle shelves were one solid block with the bottles sunk inside it) an open case: back, sides, a top
    cols.append((0, y1 - T - 0.25, 1.4, 5.2, 0.45, 2.8))
    m.box("t_wood_old", (0, y1 - T - 0.04, 1.4), (5.2, 0.04, 2.8))
    for bx2 in (-2.58, -0.87, 0.87, 2.58):
        m.box("t_wood_old", (bx2, y1 - T - 0.25, 1.4), (0.05, 0.45, 2.8))
    m.box("t_wood_old", (0, y1 - T - 0.26, 2.79), (5.34, 0.52, 0.06)); m.box("t_wood_old", (0, y1 - T - 0.25, F + 0.05), (5.2, 0.45, 0.1))
    for sz in (0.5, 1.1, 1.7, 2.3):
        m.box("t_wood", (0, y1 - T - 0.25, sz), (5.12, 0.42, 0.035))
        for k in range(24):
            if rng.random() < 0.15:
                continue
            bt, bx2 = "t_green" if rng.random() < 0.6 else "g_clay", -2.42 + k * 0.21
            m.cyl(bt, (bx2, y1 - T - 0.33, sz + 0.0175), 0.038, 0.2, sides=8)
            m.cyl(bt, (bx2, y1 - T - 0.33, sz + 0.2175), 0.038, 0.05, sides=8, r1=0.014, cap=False)
            m.cyl(bt, (bx2, y1 - T - 0.33, sz + 0.2675), 0.014, 0.065, sides=6)
            m.cyl("g_cream", (bx2, y1 - T - 0.33, sz + 0.07), 0.0388, 0.085, sides=8, cap=False)
    for sx_ in (-1.5, 0.0, 1.5):                                                           # stools at the tasting counter
        m.cyl("t_wood", (sx_, 5.3, F + 0.68), 0.2, 0.06, sides=12)
        for a_ in range(3):
            q_ = math.radians(90 + a_ * 120)
            m.beam("t_wood_old", (sx_ + 0.2 * math.cos(q_), 5.3 + 0.2 * math.sin(q_), F), (sx_ + 0.1 * math.cos(q_), 5.3 + 0.1 * math.sin(q_), F + 0.68), 0.035)
    # an old basket press by the door: a slatted oak tub in iron hoops on a stone bed, a screw and a cross bar
    px_, py_ = -2.7, -4.6
    solid("t_stone", (px_, py_, F + 0.2), (1.5, 1.5, 0.4))
    m.cyl("t_wood_old", (px_, py_, F + 0.4), 0.72, 0.04, sides=20)
    for k in range(16):
        q_ = 2 * math.pi * k / 16
        m.box("t_wood", (px_ + 0.55 * math.cos(q_), py_ + 0.55 * math.sin(q_), F + 0.85), (0.12, 0.05, 0.9), rot=(0, 0, q_ + math.pi / 2))
    for hz in (0.55, 1.15):
        m.cyl("t_iron", (px_, py_, F + hz), 0.6, 0.06, sides=20, cap=False)
    m.cyl("t_iron", (px_, py_, F + 0.4), 0.06, 1.9, sides=8)
    m.box("t_wood", (px_, py_, F + 1.65), (1.5, 0.12, 0.12))
    m.cyl("t_wood", (px_, py_, F + 1.15), 0.5, 0.08, sides=16)
    for k in range(9):                                                                    # pressed grapes heaped in it
        _blob(m, "t_grape", (px_ + rng.uniform(-0.3, 0.3), py_ + rng.uniform(-0.3, 0.3), F + 1.0 + rng.uniform(0, 0.08)), (0.12, 0.12, 0.08), rng, jitter=0.2, subdiv=0)
    # crates of picked grapes stacked by the door on the other side
    for k, (cx_, cy_, cz_) in enumerate(((2.6, -5.4, 0), (3.3, -5.4, 0), (2.95, -5.4, 1), (2.6, -4.6, 0))):
        z_ = F + cz_ * 0.36
        solid("t_wood_old", (cx_, cy_, z_ + 0.03), (0.62, 0.72, 0.06), col=False)
        for sx2 in (-1, 1):
            m.box("t_wood_old", (cx_ + sx2 * 0.29, cy_, z_ + 0.18), (0.04, 0.72, 0.3))
            m.box("t_wood_old", (cx_, cy_ + sx2 * 0.34, z_ + 0.18), (0.62, 0.04, 0.3))
        if cz_ == 1 or k == 3:
            for j in range(4):
                _blob(m, "t_grape", (cx_ + rng.uniform(-0.18, 0.18), cy_ + rng.uniform(-0.22, 0.22), z_ + 0.3), (0.09, 0.09, 0.07), rng, jitter=0.2, subdiv=0)
        if cz_ == 0:
            cols.append((cx_, cy_, z_ + 0.18, 0.62, 0.72, 0.36))
    for ly in (-4.0, 0.0, 4.0):                                                            # lamps
        m.box("t_iron", (0, ly, EH - 0.95), (0.02, 0.02, 1.0))
        m.cyl("t_iron", (0, ly, EH - 1.7), 0.32, 0.26, sides=12, r1=0.1)
        m.cyl("lamp_bulb", (0, ly, EH - 1.73), 0.28, 0.03, sides=12)
    m.cyl("t_iron", (0, y0 - 0.3, DH + 0.7), 0.12, 0.3, sides=8, r1=0.08)
    m.cyl("lamp_bulb", (0, y0 - 0.3, DH + 0.67), 0.08, 0.04, sides=8)
    # Outside detail (B1984, the 85% pass): rafter tails under both eaves, a ridge board, a hoist beam with its rope
    # over the loft window, barrels and a planted stone trough at the side wall, weeds at the wall foot, and an old
    # grapevine trained up the sunny side wall (the vine rows' leaf cards, so it turns with the seasons).
    a_ = math.atan2(RISE, W / 2)
    for sx in (-1, 1):
        for k in range(21):
            ty = y0 - 0.3 + k * (L + 0.6) / 20
            m.box("t_timber", (sx * (W / 2 + 0.22), ty, EH - 0.22 * math.tan(a_) - 0.1), (0.62, 0.08, 0.13), rot=(0, sx * a_, 0))
    m.box("t_wood_old", (0, 0, EH + RISE + 0.2), (0.34, L + 1.04, 0.07))
    m.box("t_timber", (0, y0 - 0.55, EH + 2.55), (0.16, 1.9, 0.18))
    m.beam("t_timber", (0, y0 + 0.1, EH + 2.0), (0, y0 - 0.9, EH + 2.5), 0.1)
    m.box("t_rope", (0, y0 - 1.3, EH + 1.55), (0.03, 0.03, 1.9))
    m.cyl("t_iron", (0, y0 - 1.3, EH + 0.5), 0.07, 0.14, sides=8)
    sx_ = -(W / 2 + 0.5)                                                                   # by the side wall, clear of the yard's own props
    for by_, bh_ in ((-7.6, 0.95), (-6.85, 0.95)):                                         # two standing barrels
        m.cyl("t_wood", (sx_, by_, -0.3), 0.3, bh_ + 0.3, sides=14)
        m.cyl("t_wood", (sx_, by_, 0.16), 0.36, 0.5, sides=14)
        for hz_ in (0.08, 0.34, 0.6, 0.86):
            m.cyl("t_iron", (sx_, by_, hz_), 0.335 + 0.03 * (0.2 < hz_ < 0.7), 0.035, sides=14, cap=False)
        cols.append((sx_, by_, 0.47, 0.6, 0.6, 0.95))
    solid("t_stone", (sx_, -5.2, 0.05), (0.55, 1.3, 0.7))                                  # stone trough, planted
    m.box("g_soil", (sx_, -5.2, 0.405), (0.37, 1.1, 0.02))
    for k in range(9):
        fy_ = -5.7 + k * 0.125 + rng.uniform(-0.03, 0.03)
        _blob(m, "g_leaf", (sx_ + rng.uniform(-0.08, 0.08), fy_, 0.47), (0.1, 0.1, 0.08), rng, jitter=0.3, subdiv=0)
        _blob(m, rng.choice(("t_petal", "t_red", "t_white")), (sx_ + rng.uniform(-0.1, 0.1), fy_, 0.56), (0.035, 0.035, 0.03), rng, jitter=0.2, subdiv=0)
    for sx in (-1, 1):                                                                     # weeds along the side walls
        for k in range(16):
            weed(m, sx * (W / 2 + rng.uniform(0.08, 0.3)), rng.uniform(y0 + 0.4, y1 - 0.4), rng, rng.uniform(0.2, 0.42))
    # (third pass) a lean-to store on the back wall, a weathervane, a downspout into a rain barrel
    lz0, lz1, ld, lw = 3.05, 2.25, 2.7, 6.4
    la = math.atan2(lz1 - lz0, ld)
    m.box("t_roof_slate", (0, y1 + ld / 2, (lz0 + lz1) / 2 + 0.05), (lw + 0.5, math.hypot(ld, lz0 - lz1) + 0.25, 0.08), rot=(la, 0, 0))
    for px_ in (-lw / 2, 0, lw / 2):
        m.box("t_timber", (px_, y1 + ld - 0.15, 0.95), (0.15, 0.15, 2.5))
        cols.append((px_, y1 + ld - 0.15, 1.1, 0.18, 0.18, 2.2))
        m.box("t_timber", (px_, y1 + ld / 2, (lz0 + lz1) / 2 - 0.06), (0.1, math.hypot(ld, lz0 - lz1), 0.14), rot=(la, 0, 0))
    m.box("t_timber", (0, y1 + ld - 0.15, 2.22), (lw + 0.3, 0.14, 0.16))
    for k, (cx_, cz_) in enumerate(((-2.6, 0), (-1.85, 0), (-1.1, 0), (-2.22, 1), (-1.48, 1), (-1.85, 2))):   # barrels stacked on their sides
        m.cyl("t_wood", (cx_, y1 + 0.25, 0.38 + cz_ * 0.62), 0.3, 0.92, sides=14, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
        m.cyl("t_wood", (cx_, y1 + 0.5, 0.38 + cz_ * 0.62), 0.355, 0.42, sides=14, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
        for hy_ in (0.3, 0.52, 0.86, 1.08):
            m.cyl("t_iron", (cx_, y1 + hy_, 0.38 + cz_ * 0.62), 0.335 + 0.025 * (0.4 < hy_ < 1.0), 0.03, sides=14, cap=False, rot=Matrix.Rotation(math.radians(-90), 4, 'X'))
    cols.append((-1.85, y1 + 0.72, 1.0, 2.3, 0.95, 2.0))
    for k in range(3):                                                                     # empty picking bins beside them
        z_ = 0.02 + k * 0.6
        for s2 in (-1, 1):
            m.box("t_wood", (1.6 + s2 * 0.55, y1 + 0.8, z_ + 0.3), (0.04, 1.1, 0.5))
            m.box("t_wood", (1.6, y1 + 0.8 + s2 * 0.53, z_ + 0.3), (1.14, 0.04, 0.5))
        m.box("t_wood_old", (1.6, y1 + 0.8, z_ + 0.07), (1.1, 1.06, 0.04))
    cols.append((1.6, y1 + 0.8, 0.9, 1.16, 1.12, 1.8))
    vz_ = EH + RISE + 0.24                                                                 # weathervane on the ridge
    m.cyl("t_iron", (0, y0 + 1.2, vz_), 0.018, 1.1, sides=6)
    m.box("t_iron", (0, y0 + 1.2, vz_ + 0.55), (0.5, 0.014, 0.014)); m.box("t_iron", (0, y0 + 1.2, vz_ + 0.55), (0.014, 0.5, 0.014))
    m.box("t_iron", (0.06, y0 + 1.2, vz_ + 0.95), (0.62, 0.012, 0.03), rot=(0, 0, 0.5))
    m.box("t_iron", (-0.16, y0 + 1.06, vz_ + 0.95), (0.2, 0.012, 0.16), rot=(0, 0, 0.5))
    m.cyl("g_gold", (0, y0 + 1.2, vz_ + 1.1), 0.045, 0.09, sides=8)
    dx_ = -(W / 2 + 0.08)                                                                  # eave gutter end, downspout, rain barrel
    m.box("t_iron", (dx_ - 0.42, y1 - 0.3, EH - 0.62), (0.1, 0.1, 0.1))
    m.beam("t_iron", (dx_ - 0.42, y1 - 0.3, EH - 0.62), (dx_, y1 - 0.3, EH - 1.2), 0.07)
    m.box("t_iron", (dx_, y1 - 0.3, (EH - 1.2 + 1.0) / 2), (0.07, 0.07, EH - 2.2))
    m.cyl("t_wood", (dx_ - 0.3, y1 - 0.3, -0.3), 0.3, 1.2, sides=14)
    m.cyl("t_wood", (dx_ - 0.3, y1 - 0.3, 0.14), 0.36, 0.5, sides=14)
    for hz_ in (0.08, 0.34, 0.6, 0.84):
        m.cyl("t_iron", (dx_ - 0.3, y1 - 0.3, hz_), 0.335 + 0.03 * (0.2 < hz_ < 0.7), 0.035, sides=14, cap=False)
    cols.append((dx_ - 0.3, y1 - 0.3, 0.45, 0.62, 0.62, 0.9))
    vx_ = W / 2 + 0.05                                                                     # the wall vine: trunk, arms, leaves
    m.beam("t_timber", (vx_ + 0.05, 2.6, -0.3), (vx_, 2.5, 1.2), 0.09)
    m.beam("t_timber", (vx_, 2.5, 1.2), (vx_, 2.55, 2.75), 0.07)
    for s_ in (-1, 1):
        m.beam("t_timber", (vx_, 2.55, 2.75), (vx_, 2.55 + s_ * 4.6, 2.95), 0.045)
    li_ = m.slot("t_vineleaf")
    cards_ = []
    for k in range(120):
        on_trunk = k < 22
        c_ = Vector((vx_ + rng.uniform(0.03, 0.16), 2.5 + rng.uniform(-0.3, 0.3), rng.uniform(1.3, 2.7))) if on_trunk else \
            Vector((vx_ + rng.uniform(0.03, 0.2), rng.uniform(-2.2, 7.2), rng.uniform(2.6, 3.25) - 0.3 * (rng.random() < 0.25)))
        sz_ = rng.uniform(0.42, 0.62)
        R_ = Matrix.Rotation(rng.uniform(-0.5, 0.5), 3, 'X') @ Matrix.Rotation(rng.uniform(-0.5, 0.5), 3, 'Z')
        u_, v_ = R_ @ Vector((0, sz_ / 2, 0)), R_ @ Vector((0, 0, sz_ / 2))
        f_ = m.bm.faces.new([m.bm.verts.new(c_ + p_ * u_ + q_ * v_) for p_, q_ in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
        f_.material_index = li_
        cards_.append((rng.randrange(4), rng.random() < 0.5))
    # (Dec 31 evening, the bare yard) the farm's old basket press set up as the yard's centerpiece: a round stone
    # plinth sunk well into the ground, the oak-slat basket in iron hoops on its tray, the screw and its cross bar
    # under a timber frame, and three planted half barrels round it
    ox_, oy_ = -5.0, -19.0                                                                 # world (3405, 335), 10 m from the door
    m.cyl("t_stone", (ox_, oy_, -0.45), 1.75, 0.8, sides=24)
    m.cyl("t_menhir", (ox_, oy_, 0.35), 1.82, 0.07, sides=24)
    cols.append((ox_, oy_, 0.0, 3.3, 3.3, 0.84))
    m.cyl("t_wood_old", (ox_, oy_, 0.42), 0.95, 0.16, sides=20)
    m.cyl("t_wood", (ox_, oy_, 0.58), 0.98, 0.05, sides=20, cap=False)
    m.box("t_wood_old", (ox_, oy_ - 1.05, 0.5), (0.22, 0.3, 0.1))
    for k in range(26):
        q = 2 * math.pi * k / 26
        m.box("t_wood" if k % 3 else "t_wood_old", (ox_ + 0.66 * math.cos(q), oy_ + 0.66 * math.sin(q), 1.08), (0.03, 0.135, 1.0), rot=(0, 0, q))
    for hz in (0.72, 1.08, 1.44):
        m.cyl("t_iron", (ox_, oy_, hz), 0.685, 0.06, sides=26, cap=False)
    m.cyl("t_wood_old", (ox_, oy_, 1.5), 0.62, 0.1, sides=20)
    m.cyl("t_iron", (ox_, oy_, 0.58), 0.045, 2.2, sides=10)
    m.cyl("t_iron", (ox_, oy_, 1.75), 0.12, 0.16, sides=8)
    m.cyl("t_iron", (ox_ - 0.95, oy_, 1.83), 0.028, 1.9, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    for sx in (-1, 1):
        m.box("t_timber", (ox_ + sx * 1.2, oy_, 1.5), (0.2, 0.24, 2.3))
        m.beam("t_timber", (ox_ + sx * 1.2, oy_, 2.1), (ox_ + sx * 0.7, oy_, 2.62), 0.1)
    m.box("t_timber", (ox_, oy_, 2.72), (2.9, 0.26, 0.24))
    cols.append((ox_, oy_, 1.5, 2.7, 1.5, 2.4))
    for k in range(3):
        q = 0.6 + 2 * math.pi * k / 3
        px_, py_ = ox_ + 2.5 * math.cos(q), oy_ + 2.5 * math.sin(q)
        m.cyl("t_wood", (px_, py_, -0.3), 0.36, 0.78, sides=14, r1=0.42)
        for hz in (0.06, 0.36):
            m.cyl("t_iron", (px_, py_, hz), 0.415, 0.035, sides=14, cap=False)
        m.cyl("g_soil", (px_, py_, 0.44), 0.38, 0.02, sides=14)
        _bush(m, cards_, px_, py_, 0.42, 0.42, rng, n=30, z0=0.42)
        cols.append((px_, py_, 0.25, 0.8, 0.8, 0.5))
    for bx_, by_ in ((W / 2 + 0.7, -6.6), (W / 2 + 0.7, -4.4), (W / 2 + 0.75, -2.9), (-(W / 2 + 0.7), -3.2), (-(W / 2 + 0.7), -0.6),
                     (-(W / 2 + 0.75), 2.2), (-(W / 2 + 0.7), 4.6)):                       # (toward 88%) leafy bushes at the side walls
        _bush(m, cards_, bx_, by_, rng.uniform(0.5, 0.68), rng.uniform(0.8, 1.15), rng, cols)
    sticks(m)
    ob = m.finish()
    me_ = ob.data
    leaf_ = [i for i, mm in enumerate(me_.materials) if mm.name == "t_vineleaf"][0]
    uvl_ = me_.uv_layers[0].data
    k = 0
    for p in me_.polygons:
        if p.material_index != leaf_:
            continue
        cell, flip = cards_[k]
        k += 1
        cu, cv = (cell % 2) * 0.5, (cell // 2) * 0.5
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl_[j].uv = (cu + (1 - a if flip else a) * 0.5, cv + b * 0.5)
    return ob, cols


def _limb(m, mat, pts, rng, sides=6):
    """A gnarled stem through pts (x, y, z, radius), its rings knobby and each turned a little (B2452: trunks were square beams)."""
    P, rings, turn = [Vector(p[:3]) for p in pts], [], rng.uniform(0, 6.283)
    for i, p in enumerate(P):
        d = (P[min(i + 1, len(P) - 1)] - P[max(i - 1, 0)]).normalized()
        u = d.cross(Vector((1, 0, 0)) if abs(d.x) < 0.9 else Vector((0, 1, 0))).normalized()
        v = d.cross(u)
        turn += rng.uniform(-0.15, 0.35)
        r = pts[i][3]
        rings.append([m.bm.verts.new(p + (u * math.cos(turn + 6.2832 * k / sides) + v * math.sin(turn + 6.2832 * k / sides)) * r * rng.uniform(0.78, 1.25)) for k in range(sides)])
    fs = [m.bm.faces.new((a[k], a[(k + 1) % sides], b[(k + 1) % sides], b[k])) for a, b in zip(rings, rings[1:]) for k in range(sides)]
    fs.append(m.bm.faces.new(rings[-1]))
    for f in fs:
        f.smooth = True
    m._tag(fs, mat)


def vine_row(G, name, seed):
    """20 m of trellised grapevine: posts every 5 m (sunk half a meter so slopes don't show daylight under them),
    three wires, a gnarled trunk every 1.25 m with its arms along the low wire, a leafy hedge over the wires and
    bunches of dark grapes under the leaves. Runs along y."""
    Mesh = G["Mesh"]
    rng = random.Random(seed)
    m = Mesh(name)
    Lh = 10.0
    for k in range(-2, 2):
        py = k * 5.0 + 2.5
        m.box("t_wood_gray", (rng.uniform(-0.03, 0.03), py, 0.72), (0.085, 0.085, 2.45), rot=(rng.uniform(-0.04, 0.04), rng.uniform(-0.04, 0.04), 0))
    for e in (-1, 1):                                                                      # (build 3738) a stout post at each end: the wires ended in the air
        m.box("t_wood_gray", (0, e * (Lh - 0.06), 0.78), (0.12, 0.12, 2.6))
        m.beam("t_iron", (0, e * (Lh - 0.06), 1.7), (0, e * (Lh - 0.9), 0.02), 0.014)      # its stay wire, inside the row
    for zw in (0.8, 1.25, 1.65):
        m.box("t_iron", (0, 0, zw), (0.012, 2 * Lh, 0.012))
    m.box("t_iron", (0.03, 0, 0.45), (0.022, 2 * Lh, 0.022))                               # the black drip line under the vines
    k = 0
    y = -Lh + 0.6
    while y < Lh:
        top = Vector((rng.uniform(-0.04, 0.04), y, 0.78))
        mid = Vector((rng.uniform(-0.07, 0.07), y + rng.uniform(-0.08, 0.08), 0.4))
        foot, lean = (top.x * 0.3, y + rng.uniform(-0.05, 0.05)), rng.uniform(-0.05, 0.05)
        _limb(m, "t_bark", [(foot[0], foot[1], -0.6, 0.05), (foot[0], foot[1], -0.02, 0.055), (foot[0] + 0.02, foot[1] + lean, 0.1, 0.038), (mid.x - 0.02, mid.y - lean, 0.27, 0.04),
                            (mid.x, mid.y, 0.44, 0.032), (top.x + 0.01, top.y + lean * 0.5, 0.62, 0.036), (top.x, top.y, 0.79, 0.046), (top.x, top.y, 0.86, 0.02)], rng)
        for s in (-1, 1):                                                                  # cordon arms
            _limb(m, "t_bark", [(top.x, top.y, 0.79, 0.028), (top.x + rng.uniform(-0.02, 0.02), y + s * 0.22, 0.825, 0.021), (top.x, y + s * 0.42, 0.80, 0.019), (rng.uniform(-0.02, 0.02), y + s * 0.64, 0.805, 0.012)], rng, 5)
        if k % 2 == 0:                                                                     # weeds the hoe missed at the trunk
            _tuft(m, rng.uniform(-0.12, 0.12), y + rng.uniform(-0.3, 0.3), rng, rng.uniform(0.14, 0.28))
        y += 1.25
        k += 1
    cards = []                                                                             # leaf sprays on cut-out cards over the hedge
    li = m.slot("t_vineleaf_grape")
    y = -Lh + 0.2
    while y < Lh - 0.1:                                                                    # the row's middle: more leaves. It was solid green lumps, and up close they read as eggs (build 3757)
        for zc in (1.08, 1.42, 1.7):
            sz, q = rng.uniform(0.5, 0.66), rng.uniform(-0.45, 0.45)
            u, v = Vector((-math.sin(q), math.cos(q), 0)) * sz / 2, Vector((rng.uniform(-0.25, 0.25), 0, 1)).normalized() * sz / 2
            c = Vector((rng.uniform(-0.06, 0.06), y + rng.uniform(-0.1, 0.1), zc + rng.uniform(-0.08, 0.08)))
            m.bm.faces.new([m.bm.verts.new(c + a * u + b * v) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))]).material_index = li
            cards.append((rng.randrange(4), rng.random() < 0.5))
        y += 0.36
    y = -Lh + 0.15
    while y < Lh - 0.1:
        for zc in (0.82, 1.0, 1.3, 1.6, 1.85):                                             # 0.82: sprays hanging below the wire
            for side in (-1, 1):
                if (zc > 1.8 or zc < 0.9) and rng.random() < 0.5:
                    continue
                c = Vector((side * rng.uniform(0.1, 0.27), y + rng.uniform(-0.12, 0.12), zc + rng.uniform(-0.08, 0.08)))
                sz = rng.uniform(0.42, 0.62)
                R = Matrix.Rotation(rng.uniform(-0.7, 0.7), 3, 'Z') @ Matrix.Rotation(side * rng.uniform(-0.2, 0.6), 3, 'Y')
                u, v = R @ Vector((0, sz / 2, 0)), R @ Vector((0, 0, sz / 2))
                f = m.bm.faces.new([m.bm.verts.new(c + a * u + b * v) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
                f.material_index = li
                cards.append((rng.randrange(4), rng.random() < 0.5))
        y += 0.3
    bunches, bi = [], m.slot("t_vinebunch")                                                # full bunches under the leaves, on two crossed pictures (B2452: six lumps each)
    for k in range(34):
        gy, side = -Lh + 0.5 + (2 * Lh - 1.0) * (k + rng.uniform(0.1, 0.9)) / 34, 1 if k % 2 else -1
        gx, top, hb, q = side * rng.uniform(0.20, 0.33), rng.uniform(0.74, 0.92), rng.uniform(0.19, 0.25), rng.uniform(-0.5, 0.5)
        for t in (q, q + math.pi / 2):
            u = Vector((math.sin(t), math.cos(t), 0)) * hb / 4
            m.bm.faces.new([m.bm.verts.new(Vector((gx, gy, z_)) + a * u) for a, z_ in ((-1, top - hb), (1, top - hb), (1, top), (-1, top))]).material_index = bi
            bunches.append(rng.randrange(2) * 0.5)
    sticks(m)
    ob = m.finish()
    me = ob.data                                                                           # each card shows one spray of the 2 x 2 atlas
    leaf = [i for i, mm in enumerate(me.materials) if mm.name == "t_vineleaf_grape"][0]
    uvl = me.uv_layers[0].data
    hung = [i for i, mm in enumerate(me.materials) if mm.name == "t_vinebunch"][0]
    for p, u0 in zip([p for p in me.polygons if p.material_index == hung], bunches):
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl[j].uv = (u0 + a * 0.5, b)
    k = 0
    for p in me.polygons:
        if p.material_index != leaf:
            continue
        cell, flip = cards[k]
        k += 1
        cu, cv = (cell % 2) * 0.5, (cell // 2) * 0.5
        for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
            uvl[j].uv = (cu + (1 - a if flip else a) * 0.5, cv + b * 0.5)
    return [ob, _vine_row_far(G, name + "_Far", seed), _vine_row_alley(G, name + "_Alley", seed)]


def _vine_row_alley(G, name, seed):
    """The ground of the alleys beside the row (Dec 31, 2026: the soil between the rows was bare, and the ground paint
    is too coarse to draw a 90 cm strip): half of a mowed grass strip down the middle of the alley on each side of the
    row, a tractor's wheel rut between it and the vines, short tufts, and fallen vine leaves that show only in fall
    (t_vinefall, World.VineSeasons). Everything lies within 6 cm of z = 0 and is cut every meter, because the ground
    dips up to 45 cm along a 20 m row: WorldTown lays every point of this object onto the ground where the row
    stands (`_Alley`), keeping its height above z = 0. Rows stand 3 m apart and are turned either way, so both sides
    are the same and two rows' halves meet in the middle of the alley."""
    rng = random.Random(seed + 13)
    m = G["Mesh"](name)
    Lh = 10.0
    cards, strips = [], []
    fi = m.slot("t_vinefall")
    for sx in (-1, 1):
        ai = m.slot("t_vinealley")                                                          # rut and mowed strip, cut out with ragged edges (Tools/world/vine_alley.py)
        for k in range(20):
            xa, xb, z = sx * 0.50, sx * 1.62, 0.030 + 0.006 * (sx > 0)                       # the two rows' halves overlap in the middle
            quad = [(xa, -Lh + k, z), (xb, -Lh + k, z), (xb, -Lh + k + 1, z), (xa, -Lh + k + 1, z)]
            order = (0, 1, 2, 3) if sx > 0 else (3, 2, 1, 0)                                # facing up on both sides
            m.bm.faces.new([m.bm.verts.new(Vector(quad[q])) for q in order]).material_index = ai
            v0 = ((k + (2 if sx > 0 else 0)) % 4) * 0.25
            strips.append([((0.0, v0), (1.0, v0), (1.0, v0 + 0.25), (0.0, v0 + 0.25))[q] for q in order])
        for k in range(36):                                                                # tufts the mower missed along both edges of the strip
            tx, ty, gi = sx * (rng.uniform(0.9, 1.14) if k % 2 else rng.uniform(1.34, 1.6)), rng.uniform(-Lh + 0.3, Lh - 0.3), m.slot("g_leaf")
            for b_ in range(4):                                                            # four blades, one triangle each, seen from both sides
                q, hh = rng.uniform(0, 6.283), rng.uniform(0.04, 0.06)
                tri = [Vector((tx + 0.012 * math.cos(q + 1.57), ty + 0.012 * math.sin(q + 1.57), 0.0)),
                       Vector((tx - 0.012 * math.cos(q + 1.57), ty - 0.012 * math.sin(q + 1.57), 0.0)),
                       Vector((tx + 0.03 * math.cos(q), ty + 0.03 * math.sin(q), hh))]
                for order in (tri, tri[::-1]):
                    m.bm.faces.new([m.bm.verts.new(v_) for v_ in order]).material_index = gi
        for k in range(22):                                                                # fallen leaves, thickest under the vines
            c = Vector((sx * abs(rng.gauss(0.3, 0.35)), rng.uniform(-Lh + 0.2, Lh - 0.2), 0.045 + rng.uniform(0, 0.01)))
            sz, yaw = rng.uniform(0.24, 0.4), rng.uniform(0, 6.283)
            u, v = Vector((math.cos(yaw), math.sin(yaw), 0)) * sz / 2, Vector((-math.sin(yaw), math.cos(yaw), 0)) * sz / 2
            f = m.bm.faces.new([m.bm.verts.new(c + a_ * u + b_ * v) for a_, b_ in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
            f.material_index = fi
            cards.append((rng.randrange(4), rng.random() < 0.5))
    ob = _cards_uv(m.finish_raw(), cards, "t_vinefall")
    alley = [i for i, mm in enumerate(ob.data.materials) if mm.name == "t_vinealley"][0]
    uvl, k = ob.data.uv_layers[0].data, 0
    for p in ob.data.polygons:
        if p.material_index == alley:
            for j, uv in zip(p.loop_indices, strips[k]):
                uvl[j].uv = uv
            k += 1
    return ob


def _vine_row_far(G, name, seed):
    """The row from far off (Android frame rate, Dec 31, 2026): 70 rows of 5,400 triangles and 7 materials were drawn
    out to 870 m. This stand-in is the posts, a dark middle and big leaf sprays on both faces and the top, in the same
    three materials, so World.VineSeasons dresses it with the near row. WorldTown swaps it in by an LODGroup."""
    rng = random.Random(seed + 7)
    m = G["Mesh"](name)
    # The posts end inside the leaves and the middle fills the row: from the air each post top was a dark dot, and the
    # whole block read as black specks (B2308, build 3769, world-ridge-air).
    for k in range(-2, 2):
        m.box("t_wood_gray", (0, k * 5.0 + 2.5, 0.5), (0.085, 0.085, 2.0))
    for e in (-1, 1):
        m.box("t_wood_gray", (0, e * 9.94, 0.6), (0.12, 0.12, 2.24))
    m.box("t_vinecore_far", (0, 0, 1.28), (0.22, 19.7, 0.94))                  # from afar the middle stands for most of the leaves, so it has their color
    li = m.slot("t_vineleaf_grape")
    cards = []
    y = -10.1
    while y < 9.6:                                                                          # shaggy: sprays lean out, overlap and vary in height
        for side in (-1, 1):
            x0, x1 = side * rng.uniform(0.16, 0.3), side * rng.uniform(0.05, 0.24)
            z0, z1, w = rng.uniform(0.62, 0.8), rng.uniform(1.85, 2.15), rng.uniform(1.0, 1.35)
            ya = y + rng.uniform(-0.2, 0.2)
            f = m.bm.faces.new([m.bm.verts.new(Vector(q)) for q in ((x0, ya, z0), (x0, ya + w, z0), (x1, ya + w, z1), (x1, ya, z1))])
            f.material_index = li
            cards.append((rng.randrange(4), rng.random() < 0.5))
        zt, w = rng.uniform(1.78, 1.98), rng.uniform(1.0, 1.3)
        f = m.bm.faces.new([m.bm.verts.new(Vector(q)) for q in ((-0.42, y, zt - 0.06), (0.42, y, zt + 0.05), (0.42, y + w, zt), (-0.42, y + w, zt - 0.03))])
        f.material_index = li
        cards.append((rng.randrange(4), rng.random() < 0.5))
        y += 0.7
    sticks(m)
    ob = m.finish()
    _cards_uv(ob, cards, "t_vineleaf_grape")
    return ob


def _worn(m, mat, c, s, rng, bev=0.025, rough=0.006):
    """A stone block with its edges worn round and its faces a little uneven (B1984: sharp boxes read as cut-outs)."""
    before = set(m.bm.faces)
    r = bmesh.ops.create_cube(m.bm, size=1.0)
    vs = r["verts"]
    for v in vs:
        v.co = Vector((c[0] + v.co.x * s[0], c[1] + v.co.y * s[1], c[2] + v.co.z * s[2]))
    es = list({e for v in vs for e in v.link_edges})
    bmesh.ops.bevel(m.bm, geom=vs + es, offset=bev, segments=2, affect='EDGES', profile=0.5)
    fs = [f for f in m.bm.faces if f not in before]
    vv = list({v for f in fs for v in f.verts})
    for v in vv:
        v.co += Vector((rng.uniform(-rough, rough), rng.uniform(-rough, rough), rng.uniform(-rough, rough) * 0.5))
    fs = list({f for v in vv for f in v.link_faces})
    for f in fs:
        f.smooth = True
    m._tag(fs, mat)


def _headstone(m, top, hw, t, rng):
    """An upright headstone cut from one slab, t thick and hw half wide: its top follows the points `top` from right to left, every
    edge is worn off a little, and the sides waver by a few millimeters (B2445: the rounded top was a disc set into a box, with
    its rim showing across the face)."""
    sides = [(hw, 0.84 * k / 6 - 0.15 * (k == 0)) for k in range(6)]
    out = [(a + rng.uniform(-0.003, 0.003), b + rng.uniform(-0.002, 0.002)) for a, b in sides + list(top) + [(-a, b) for a, b in reversed(sides)]]
    cz = 0.5
    def ring(y, inset):
        r = []
        for a, b in out:
            d = math.hypot(a, b - cz) or 1.0
            r.append(m.bm.verts.new((a - a / d * inset, y, b - (b - cz) / d * inset)))
        return r
    rings = [ring(-t / 2, 0.014), ring(-t / 2 + 0.004, 0.005), ring(-t / 2 + 0.014, 0.0), ring(t / 2 - 0.014, 0.0), ring(t / 2 - 0.004, 0.005), ring(t / 2, 0.014)]
    fs, n = [], len(out)
    for a, b in zip(rings, rings[1:]):
        for i in range(n):
            f = m.bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
            f.smooth = True
            fs.append(f)
    m._tag(fs + [m.bm.faces.new(rings[0][::-1]), m.bm.faces.new(rings[-1])], "t_menhir")


def grave(G, kind):
    Mesh = G["Mesh"]
    m = Mesh("Grave" + kind)
    wrng = random.Random({"Round": 41, "Cross": 42, "Slab": 43}[kind])
    if kind == "Round":                                                                     # rounded-top headstone, worn edges
        _headstone(m, [(0.31 * math.cos(math.pi * i / 22), 0.84 + 0.31 * math.sin(math.pi * i / 22)) for i in range(23)], 0.31, 0.12, wrng)
        _worn(m, "t_menhir", (0, 0, 0.04), (0.78, 0.26, 0.1), wrng, 0.02)
    elif kind == "Cross":
        _worn(m, "t_menhir", (0, 0, 0.06), (0.74, 0.56, 0.14), wrng, 0.02)               # two worn steps under the plinth
        _worn(m, "t_menhir", (0, 0, 0.17), (0.56, 0.42, 0.12), wrng, 0.02)
        _worn(m, "t_menhir", (0, 0, 0.3), (0.38, 0.3, 0.18), wrng, 0.02)
        m.box("t_menhir", (0, 0, 0.9), (0.13, 0.12, 1.1))
        m.box("t_menhir", (0, 0, 1.15), (0.56, 0.105, 0.13))                           # a hair thinner than the post: no z-fight
        m.cyl("t_menhir", (0, 0.05, 1.15), 0.2, 0.1, sides=16, cap=False, rot=Matrix.Rotation(math.radians(90), 4, "X"))   # the ring of an old wheel cross
    else:                                                                                    # a slab with a low curb
        _headstone(m, [(0.275, 0.98), (0.25, 1.0), (0.225, 1.005)] + [(0.21 * math.cos(math.pi * i / 14), 1.005 + 0.15 * math.sin(math.pi * i / 14)) for i in range(15)] + [(-0.225, 1.005), (-0.25, 1.0), (-0.275, 0.98)], 0.275, 0.1, wrng)
        m.box("t_menhir", (0, 0.95, 0.06), (0.7, 1.9, 0.12))
        m.box("g_soil", (0, 1.0, 0.125), (0.56, 1.66, 0.02))                                # a planted grave bed in the curb
        frng = random.Random(1029)
        for k in range(9):
            fx, fy = frng.uniform(-0.2, 0.2), frng.uniform(0.25, 1.75)
            _blob(m, "g_leaf", (fx, fy, 0.17), (0.09, 0.09, 0.06), frng, jitter=0.3, subdiv=0)
            for j in range(3):
                _blob(m, frng.choice(("t_red", "t_petal", "t_red")), (fx + frng.uniform(-0.06, 0.06), fy + frng.uniform(-0.06, 0.06), 0.23),
                      (0.025, 0.025, 0.018), frng, jitter=0.2, subdiv=0)
    rng = random.Random({"Round": 31, "Cross": 32, "Slab": 33}[kind])                     # weathering: moss at the foot,
    wide = 0.5 if kind == "Cross" else 0.7                                                  # lichen spots on both faces
    for k in range(6):
        _blob(m, "t_moss", (rng.uniform(-wide / 2, wide / 2), rng.choice((-1, 1)) * rng.uniform(0.06, 0.16), 0.02),
              (rng.uniform(0.08, 0.16), rng.uniform(0.05, 0.09), rng.uniform(0.04, 0.07)), rng, jitter=0.3, subdiv=0)
    for k in range(14):                                                                     # grass the mower can't reach
        gx, gy = rng.uniform(-wide / 2 - 0.08, wide / 2 + 0.08), rng.choice((-1, 1)) * rng.uniform(0.1, 0.24)
        _tuft(m, gx, gy, rng, rng.uniform(0.12, 0.24))
    if kind == "Round":                                                                     # a jar of flowers left at the foot
        m.cyl("t_glass", (0.2, -0.24, 0.0), 0.045, 0.14, sides=8)
        for k in range(6):
            m.beam("g_leaf", (0.2, -0.24, 0.1), (0.2 + rng.uniform(-0.07, 0.07), -0.24 + rng.uniform(-0.07, 0.07), 0.3 + rng.uniform(0, 0.06)), 0.008)
            _blob(m, ("t_white", "t_petal", "t_red")[k % 3], (0.2 + rng.uniform(-0.07, 0.07), -0.24 + rng.uniform(-0.07, 0.07), 0.33 + rng.uniform(0, 0.05)), (0.027, 0.027, 0.021), rng, jitter=0.22, subdiv=2)
    if kind != "Cross":
        fy = 0.06 if kind == "Round" else 0.05
        # (B2445: rows of short dashes read as dotted lines) a few words cut in the stone, as on a country grave, and lichen on its skin
        words = (("AT REST", 0.80, 0.085), ("IN GOD'S", 0.655, 0.058), ("KEEPING", 0.58, 0.058)) if kind == "Round" else (("IN LOVING", 0.86, 0.066), ("MEMORY", 0.775, 0.066), ("BELOVED OF ALL", 0.60, 0.04))
        for w_, z_, h_ in words:
            m.text("t_rune_worn", w_, (0, -fy - 0.0025, z_), h_)
        zb = 0.725 if kind == "Round" else 0.69
        for e in (-1, 1):                                                                   # a cut rule with a small leaf in the middle
            m.box("t_rune_worn", (e * 0.1, -fy - 0.0015, zb), (0.12, 0.002, 0.005))
            m.box("t_rune_worn", (e * 0.016, -fy - 0.0015, zb), (0.022, 0.002, 0.009), rot=(0, e * 0.6, 0))
        from mathutils.bvhtree import BVHTree
        bvh = BVHTree.FromBMesh(m.bm)
        for k in range(9):
            sy, lx, lz = rng.choice((-1, 1)), rng.uniform(-0.27, 0.27), rng.choice((rng.uniform(0.15, 0.5), rng.uniform(0.9, 1.08)))
            for j in range(rng.randint(2, 6)):
                patch(m, bvh, (lx + rng.uniform(-0.05, 0.05), sy * 2, lz + rng.uniform(-0.05, 0.05)), (0, -sy, 0), rng.uniform(0.006, 0.022), rng, "t_lichen" if k % 4 else "t_lichen_rust", 0.002, n=12)
    if kind == "Round":                                                                     # settled over the years: leans back and a little aside
        R = Matrix.Rotation(math.radians(-4.5), 3, 'X') @ Matrix.Rotation(math.radians(2.0), 3, 'Y')
        for v in m.bm.verts:
            v.co = R @ v.co + Vector((0, 0, -0.03))
    return m.finish()


def _tuft(m, x, y, rng, h):
    """A tuft of thin grass blades fanning out from one root."""
    for k in range(7):
        q = rng.uniform(0, 2 * math.pi)
        r_ = rng.uniform(0.02, 0.5) * h
        hh = h * rng.uniform(0.6, 1.0)
        mid = (x + math.cos(q) * r_ * 0.45, y + math.sin(q) * r_ * 0.45, hh * 0.6)
        m.beam("g_leaf", (x + rng.uniform(-0.02, 0.02), y + rng.uniform(-0.02, 0.02), -0.03), mid, 0.014)
        m.beam("g_leaf", mid, (x + math.cos(q) * r_, y + math.sin(q) * r_, hh), 0.008)


def standing_stone(G, name, h, w, d, seed, lean=0.04, fallen=False):
    """A rough weathered monolith: a slab, cut twice each way and every corner knocked about, narrowing a little
    toward a broken, uneven top. Sunk 0.4 m so a slope never shows its foot."""
    Mesh = G["Mesh"]
    rng = random.Random(seed)
    m = Mesh(name)
    r = bmesh.ops.create_cube(m.bm, size=1.0)
    bmesh.ops.subdivide_edges(m.bm, edges=list({e for v in r["verts"] for e in v.link_edges}), cuts=9, use_grid_fill=True)
    zs = h + 0.4
    slant = rng.uniform(0.04, 0.14) * rng.choice((-1, 1))                                  # one broken, sloping top
    for v in m.bm.verts:
        u = v.co.z + 0.5                                                                    # 0 at the foot, 1 at the top
        taper = 1.0 - 0.3 * u ** 1.4
        top = -(slant * (v.co.x + 0.5) + 0.04 * (v.co.y + 0.5) + rng.uniform(0.0, 0.004) + 0.05 * (max(abs(v.co.x), abs(v.co.y)) * 2) ** 3) * zs if u > 0.99 else 0.0
        cx_, cy_ = v.co.x * 2, v.co.y * 2                                                   # round the slab's four arrises off
        rr = (abs(cx_) ** 4 + abs(cy_) ** 4) ** 0.25 or 1.0
        k_ = 0.5 + 0.5 / max(rr, 0.6) if max(abs(cx_), abs(cy_)) > 0.99 else 1.0
        belly = 1.0 + 0.1 * math.sin(u * 3.1 + seed)                                        # no two stones the same outline
        if fallen and u < 0.2:                                                              # the end that stood in the ground was never cut square
            e_ = 1 - u / 0.2
            taper *= 1 - 0.2 * e_ * e_
            k_ *= 1 - 0.07 * e_ * (abs(cx_) * abs(cy_))
        v.co = Vector((v.co.x * k_ * w * taper * belly * rng.uniform(0.95, 1.05) + lean * u * zs,
                       v.co.y * k_ * d * taper * rng.uniform(0.93, 1.07),
                       -0.4 + u * zs + top * (1.0 if u > 0.99 else 0.0) - (slant * (v.co.x + 0.5) * zs * u ** 6 if u <= 0.99 else 0.0) + rng.uniform(-0.015, 0.015) * (0 < u < 1)))
    from mathutils import noise                                                             # weathering: worn hollows and bulges
    m.bm.normal_update()
    off = Vector((seed * 7.1, seed * 3.3, seed * 5.7))
    for v in m.bm.verts:
        if v.co.z > -0.3:
            v.co = v.co + v.normal * (0.13 * noise.fractal(v.co * 0.9 + off, 0.8, 2.0, 3) + 0.03 * noise.fractal(v.co * 3.2 + off, 0.9, 2.0, 3))
    for f in m.bm.faces:
        f.smooth = True
    if fallen:                                                                              # tipped over long ago, half sunk
        for v in m.bm.verts:
            v.co = Vector((v.co.x, v.co.z - h / 2, -v.co.y * 0.9 + d * 0.25))
    m._tag(list(m.bm.faces), "t_menhir")
    # the rock's picture runs unbroken over each side (B2436: every small face turned it its own way, which showed as a
    # patchwork of dark and light bars)
    m.bm.normal_update()
    for f in m.bm.faces:
        n = f.normal
        ax = 2 if abs(n.z) > 0.8 else (1 if abs(n.y) >= abs(n.x) else 0)
        m.own_uv[f] = {v: ((v.co.x, v.co.y) if ax == 2 else (v.co.x, v.co.z) if ax == 1 else (v.co.y + 0.7, v.co.z))[:2] for v in f.verts}
        m.own_uv[f] = {v: (q[0] / 2.2 + seed * 0.17, q[1] / 2.2 + seed * 0.31) for v, q in m.own_uv[f].items()}
    from mathutils.bvhtree import BVHTree
    bvh = BVHTree.FromBMesh(m.bm)
    cards = []
    if not fallen:
        _carve(m, CARVINGS[name], 0.045 / 1.4)
        for k in range(15):                                                                 # lichen in crisp patches, thickest high up and on the weather side
            q, zz = rng.uniform(0, 2 * math.pi), h * rng.uniform(0.15, 0.95) ** 0.8
            mt = "t_lichen" if k % 5 else "t_lichen_rust"
            for j in range(rng.randint(4, 9)):
                a_ = q + rng.uniform(-0.28, 0.28)
                z2 = min(h * 0.96, zz + rng.uniform(-0.22, 0.22))
                patch(m, bvh, (math.cos(a_) * 3 + lean * z2, math.sin(a_) * 3, z2), (-math.cos(a_), -math.sin(a_), 0), rng.uniform(0.01, 0.034) * (1.7 if j == 0 else 1.0), rng, mt, 0.003, n=12)
        for k in range(26):                                                                 # moss creeping up from the foot, lying on the rock
            a_, z2 = rng.uniform(0, 2 * math.pi), 0.02 + 0.5 * rng.random() ** 2
            patch(m, bvh, (math.cos(a_) * 3, math.sin(a_) * 3, z2), (-math.cos(a_), -math.sin(a_), 0), rng.uniform(0.05, 0.15) * (1.2 - z2), rng, "t_moss", 0.004, 0.012)
        for k in range(7):                                                                  # packing stones wedged round the foot
            q = rng.uniform(0, 2 * math.pi)
            _blob(m, "t_menhir", (math.cos(q) * (w * 0.5 + 0.22), math.sin(q) * (d * 0.5 + 0.22), rng.uniform(-0.1, 0.02)),
                  (rng.uniform(0.14, 0.3), rng.uniform(0.12, 0.24), rng.uniform(0.1, 0.2)), rng, jitter=0.25, subdiv=1)
        for k in range(16):                                                                 # long grass left uncropped against it
            q = rng.uniform(0, 2 * math.pi)
            r_ = rng.uniform(0.05, 0.3)
            _tuft(m, math.cos(q) * (w * 0.5 + r_), math.sin(q) * (d * 0.5 + r_), rng, rng.uniform(0.22, 0.42))
        for k in range(rng.randint(1, 2)):                                                  # (toward 88%) a bramble grown up against the stone
            q = rng.uniform(0, 2 * math.pi)
            _bush(m, cards, math.cos(q) * (w * 0.5 + 0.3), math.sin(q) * (d * 0.5 + 0.3), rng.uniform(0.35, 0.5), rng.uniform(0.4, 0.65), rng, n=30)
    else:
        for k in range(11):                                                                 # moss in cushions over the fallen stone, small ones around the large
            cx_, cy_, big = rng.uniform(-w * 0.4, w * 0.4), rng.uniform(-h * 0.45, h * 0.45), rng.uniform(0.07, 0.17)
            for j in range(rng.randint(3, 7)):
                d_ = 0 if j == 0 else big * rng.uniform(0.9, 2.1)
                t_ = rng.uniform(0, 6.28)
                patch(m, bvh, (cx_ + d_ * math.cos(t_), cy_ + d_ * math.sin(t_), 4.0), (0, 0, -1), big * (1.0 if j == 0 else rng.uniform(0.2, 0.55)), rng, "t_moss", 0.003, 0.016 if j == 0 else 0.008)
        for k in range(60):
            patch(m, bvh, (rng.uniform(-w * 0.45, w * 0.45), rng.uniform(-h * 0.48, h * 0.48), 4.0), (0, 0, -1), rng.uniform(0.01, 0.036), rng, "t_lichen" if k % 6 else "t_lichen_rust", 0.003, n=12)
        _bush(m, cards, w * 0.5 + 0.3, h * 0.2, 0.45, 0.5, rng, n=30)
    return _cards_uv(m.finish(), cards)


def _ring(cx, cz, r, a0=0.0, a1=360.0, n=28):
    return [(cx + r * math.cos(math.radians(a0 + (a1 - a0) * i / n)), cz + r * math.sin(math.radians(a0 + (a1 - a0) * i / n))) for i in range(n + 1)]


def _spiral(cx, cz, r, turns, a0=0.0, n=60, flip=1):
    return [(cx + flip * r * i / n * math.cos(math.radians(a0) + 2 * math.pi * turns * i / n),
             cz + r * i / n * math.sin(math.radians(a0) + 2 * math.pi * turns * i / n)) for i in range(n + 1)]


def _curve(pts, n=6):
    """A smooth line through the points (Catmull-Rom)."""
    p = [pts[0]] + list(pts) + [pts[-1]]
    out = []
    for i in range(1, len(p) - 2):
        for k in range(n):
            t = k / n
            out.append(tuple(0.5 * (2 * p[i][j] + (p[i + 1][j] - p[i - 1][j]) * t + (2 * p[i - 1][j] - 5 * p[i][j] + 4 * p[i + 1][j] - p[i + 2][j]) * t * t
                                    + (3 * p[i][j] - p[i - 1][j] - 3 * p[i + 1][j] + p[i + 2][j]) * t ** 3) for j in (0, 1)))
    return out + [pts[-1]]


def _horse(cx, cz, s):
    """A running horse in a few flowing lines, like a chalk hill figure."""
    lines = [
        [(-0.62, 0.1), (-0.42, 0.2), (-0.2, 0.17), (0.02, 0.13), (0.22, 0.2), (0.36, 0.38), (0.46, 0.48), (0.62, 0.4), (0.68, 0.32)],      # tail root, back, neck, head
        [(0.68, 0.32), (0.58, 0.3), (0.48, 0.3), (0.4, 0.14), (0.34, -0.02), (0.1, -0.06), (-0.12, 0.0), (-0.3, -0.06)],                # jaw, chest, belly
        [(0.34, 0.0), (0.52, -0.06), (0.68, -0.2)], [(0.28, -0.04), (0.44, -0.2), (0.4, -0.34)],                                            # forelegs, reaching
        [(-0.36, 0.0), (-0.48, -0.18), (-0.7, -0.26)], [(-0.3, -0.06), (-0.3, -0.24), (-0.5, -0.38)],                                       # hind legs, pushing
        [(-0.6, 0.1), (-0.78, 0.18), (-0.98, 0.1)], [(0.3, 0.36), (0.14, 0.36), (0.02, 0.28)],                                              # tail, mane
    ]
    return [[(cx + x * s, cz + z * s) for x, z in _curve(l)] for l in lines]


# The old carvings on the side that faces the ring (B1692), in the stone's own meters before it is scaled up: the sun
# on the two tallest stones, a running horse, and spirals with a moon.
CARVINGS = {
    "StandingStoneA": [_ring(0.1, 2.15, 0.2)] + [_spiral(0.1, 2.15, 0.13, 1.6)]
                      + [[(0.1 + r * math.cos(math.radians(a)), 2.15 + r * math.sin(math.radians(a))) for r in (0.25, 0.3, 0.35)] for a in range(0, 360, 30)]
                      + _horse(0.07, 1.3, 0.46),
    "StandingStoneB": _horse(-0.03, 1.5, 0.44) + [_spiral(-0.2, 0.85, 0.17, 2.4), _spiral(0.16, 0.85, 0.17, 2.4, 180, flip=-1)],
    "StandingStoneC": [_ring(0.06, 2.9, 0.26, 40, 320), _ring(0.15, 2.9, 0.21, 62, 298)]
                      + [_spiral(-0.12, 2.0, 0.2, 2.6), _spiral(0.27, 2.0, 0.2, 2.6, 180, flip=-1), _spiral(0.075, 1.62, 0.2, 2.6, 90)],
}


def _carve(m, lines, width, top=False):
    """Lays carved lines on the front (-Y) of a stone, or on its top: each point is dropped onto the rough surface, and the line is a
    narrow worn groove's worth of face just off it, in the t_rune material that World.StoneMagic lights up."""
    from mathutils.bvhtree import BVHTree
    m.bm.normal_update()
    tree = BVHTree.FromBMesh(m.bm)

    def on(x, z):
        if top:
            hit = tree.ray_cast(Vector((x, z, 6.0)), Vector((0, 0, -1)))
            return None if hit[0] is None else hit[0] + Vector((0, 0, 0.009))
        hit = tree.ray_cast(Vector((x, -6.0, z)), Vector((0, 1, 0)))
        return None if hit[0] is None else hit[0] + Vector((0, -0.009, 0))
    faces = []
    for line in lines:
        pts = []                                                                              # no step longer than 3 cm, to follow the rock
        for (x0, z0), (x1, z1) in zip(line, line[1:]):
            n = max(1, math.ceil(math.hypot(x1 - x0, z1 - z0) / 0.03))
            pts += [(x0 + (x1 - x0) * i / n, z0 + (z1 - z0) * i / n) for i in range(n)]
        pts.append(line[-1])
        pts = [p for i, p in enumerate(pts) if i == 0 or math.hypot(p[0] - pts[i - 1][0], p[1] - pts[i - 1][1]) > 0.004]
        edge = []
        for i, (x, z) in enumerate(pts):
            a, b = pts[max(0, i - 1)], pts[min(len(pts) - 1, i + 1)]
            dx, dz = b[0] - a[0], b[1] - a[1]
            n = math.hypot(dx, dz) or 1.0
            w = width * 0.5 * (0.55 if i in (0, len(pts) - 1) else 1.0)
            l, r = on(x - dz / n * w, z + dx / n * w), on(x + dz / n * w, z - dx / n * w)
            edge.append(None if l is None or r is None else (l, r))
        for a, b in zip(edge, edge[1:]):
            if a is None or b is None:
                continue
            f = m.bm.faces.new([m.bm.verts.new(v) for v in (a[0], a[1], b[1], b[0])])
            f.normal_update()
            if (f.normal.z < 0) if top else (f.normal.y > 0):
                f.normal_flip()
            faces.append(f)
    m._tag(faces, "t_rune")


def altar_stone(G):
    Mesh = G["Mesh"]
    rng = random.Random(1025)
    m = Mesh("AltarStone")
    _blob(m, "t_menhir", (0, 0, 0.25), (1.6, 0.9, 0.42), rng, jitter=0.08, subdiv=2)
    _carve(m, [_ring(0, 0, 0.42), _spiral(0, 0, 0.32, 3.2)] + [[(r * math.cos(math.radians(a)), r * math.sin(math.radians(a))) for r in (0.5, 0.62)]
                                                              for a in range(0, 360, 30)], 0.04, top=True)
    for k in range(5):
        _blob(m, "t_menhir", (rng.uniform(-2.5, 2.5), rng.uniform(-2.2, 2.2), 0.05), (rng.uniform(0.2, 0.4), rng.uniform(0.2, 0.35), 0.15), rng)
    return m.finish()


def vine_fence(G):
    """Six meters of the vineyard's boundary fence, running along y (Dec 31, 2026: the vine block sat in the lawn as a
    bare rectangle): split posts sunk half a meter, three strands of wire and a top rail, weeds at the posts. No
    collider of its own: place it with col=0 so riders still cross the headland, end to end every 6 m."""
    rng = random.Random(1031)
    m = G["Mesh"]("VineFence")
    for k, py in enumerate((-3.0, 0.0, 3.0)):
        if k == 2:
            break                                                                          # the next run's first post closes this one
        m.box("t_wood_gray", (rng.uniform(-0.02, 0.02), py, 0.4), (0.11, 0.1, 1.85), rot=(rng.uniform(-0.03, 0.03), rng.uniform(-0.04, 0.04), rng.uniform(0, 0.5)))
        _tuft(m, rng.uniform(-0.1, 0.1), py + rng.uniform(-0.15, 0.15), rng, rng.uniform(0.18, 0.3))
    m.beam("t_wood_gray", (0, -3.0, 1.2), (0, 3.0, 1.2), 0.08, 0.05)                        # top rail
    wires = G["Mesh"]("VineFence_Inside")                                                  # on their own, drawn only within about 25 m:
    for zw in (0.35, 0.65, 0.95):                                                          # farther off a wire is thinner than a pixel and broke up into rows of black dots
        wires.box("t_iron", (0.03, 0, zw), (0.012, 6.0, 0.012))
    sticks(m)
    return [m.finish(), wires.finish()]


def vine_gate(G):
    """The vineyard's field gate, 3.6 m wide along y and standing open: two stout posts and a five-bar gate with a
    diagonal brace swung back on its hinges, a chain on the latch post."""
    m = G["Mesh"]("VineGate")
    for py in (-1.8, 1.8):
        m.box("t_timber", (0, py, 0.5), (0.18, 0.18, 2.2))
        m.box("t_wood_gray", (0, py, 1.62), (0.22, 0.22, 0.05))
    ang = math.radians(78)                                                                # swung open about the hinge post at y = -1.8
    hx, hy = 0.0, -1.69
    dx, dy = math.sin(ang), math.cos(ang)
    P = lambda t, z: (hx + dx * t, hy + dy * t, z)
    L_ = 3.3
    for z in (0.3, 0.55, 0.8, 1.05, 1.3):
        m.beam("t_wood_gray", P(0.02, z), P(L_, z), 0.09, 0.03)
    for t in (0.05, L_ - 0.05):
        m.beam("t_wood_gray", P(t, 0.22), P(t, 1.4), 0.1, 0.045)
    m.beam("t_wood_gray", P(0.1, 0.3), P(L_ - 0.1, 1.3), 0.08, 0.03)
    for z in (0.45, 1.2):                                                                  # strap hinges
        m.beam("t_iron", P(-0.02, z), P(0.5, z), 0.05, 0.012)
    m.beam("t_iron", (0.03, 1.7, 1.15), (0.1, 1.68, 0.8), 0.015)                           # the latch chain hanging on its post
    sticks(m)
    return m.finish()


def grape_cart(G):
    """An old two-wheeled wooden cart with a load of picked grapes in crates, parked by the winery: a plank bed on two
    spoked wheels with iron tires, slatted sides held by stakes, and two shafts resting on the ground."""
    B = vineyard_art.Build(G, "GrapeCart")
    m, rng = B.m, B.rng
    for k in range(6):                                                                     # bed planks, with gaps
        m.box("t_wood_old", (-0.615 + k * 0.246, 0, 0.75 + rng.uniform(-0.004, 0.004)), (0.236, 2.4, 0.045))
    for y in (-0.95, 0.1, 0.95):
        m.box("t_timber", (0, y, 0.69), (1.44, 0.09, 0.08))
    for sx in (-1, 1):
        m.box("t_timber", (sx * 0.5, 0, 0.625), (0.08, 2.36, 0.08))
        for z in (0.87, 1.04):                                                             # two side boards on three stakes
            m.box("t_wood_old", (sx * 0.73, rng.uniform(-0.01, 0.01), z), (0.03, 2.4, 0.145), rot=(rng.uniform(-0.004, 0.004), 0, 0))
        for y in (-1.1, 0.0, 1.1):
            m.box("t_timber", (sx * 0.765, y, 0.93), (0.045, 0.07, 0.48))
            for z in (0.87, 1.04):
                m.cyl("t_iron", (sx * 0.79 - 0.006, y, z), 0.012, 0.012, sides=6, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        # the wheel: twelve felloes under an iron tire, twelve spokes, a turned hub with its iron ring and linchpin
        cx, cy, R = sx * 0.87, 0.1, 0.55
        for k in range(12):
            q = 2 * math.pi * k / 12
            seg = 2 * (R - 0.04) * math.tan(math.pi / 12) + 0.012
            for w_, at_, mat, t_ in ((0.06, R - 0.045, "t_wood_old", 0.07), (0.066, R - 0.007, "t_iron", 0.012)):
                for half in (-1, 1) if mat == "t_iron" else (0,):                         # the tire in 24 pieces, so it is round
                    q_ = q + half * math.pi / 24
                    len_ = seg if half == 0 else 2 * R * math.tan(math.pi / 24) + 0.01
                    m.box(mat, (cx, cy + at_ * math.cos(q_), R + at_ * math.sin(q_)), (w_, len_, t_), rot=(q_ + math.pi / 2, 0, 0))
        for k in range(6):
            m.box("t_wood", (cx, cy, R), (0.036, 2 * R - 0.12, 0.042), rot=(math.pi * k / 6 + 0.13, 0, 0))
        m.cyl("t_wood_old", (cx - 0.1, cy, R), 0.085, 0.2, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        m.cyl("t_iron", (cx + sx * 0.085 - 0.012, cy, R), 0.09, 0.024, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        m.cyl("t_iron", (cx + sx * 0.115 - 0.02, cy, R), 0.03, 0.04, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        m.beam("t_wood_old", (sx * 0.5, -1.0, 0.66), (sx * 0.34, -2.4, 0.06), 0.075)      # a shaft, its iron-shod end on the ground
        m.beam("t_iron", (sx * 0.348, -2.33, 0.09), (sx * 0.338, -2.42, 0.052), 0.084)
    m.box("t_iron", (0, 0.1, 0.55), (1.72, 0.06, 0.06))
    for y in (-1, 1):
        m.box("t_wood_old", (0, y * 1.185, 0.865), (1.43, 0.03, 0.15))
    for cx, cy, yaw in ((-0.36, -0.82, 0.03), (0.35, -0.8, -0.04), (-0.35, -0.3, 0.0), (0.36, -0.28, 0.05), (-0.02, 0.28, 0.06)):
        B.crate(cx, cy, 0.775, yaw=yaw, fine=True)
    return m.finish()


# The farm buildings' far copies (Android frame rate, Jan 1, 2027, B2069): each shell was 22 to 31 draw calls from any
# distance. <model>_Far is the shell alone without its small parts (build_town_art.far_copy), with the grapes, flowers,
# lamps and rope left out and the small-part materials folded into the nearest big one. The leaf cards and their dark
# middles keep their own two materials, which World.VineSeasons turns with the seasons, so a far bush changes with a
# near one; every other clump of the plain bushes (g_leaf) stays. WorldTown.cs draws it once the building is under 7% of the
# screen high, about 110 m; the creepers, barrels and rooms are drawn only nearer than that.
FAR_RIDGE = ("RidgeChapel", "RidgeWinery", "RidgeTasting", "RidgeCellar", "RidgeBarn", "RidgeBunkhouse", "RidgeHouse")
RIDGE_FOLD = {"t_vinegrape": None, "t_grape": None, "lamp_bulb": None, "lamp_glass": None, "t_petal": None,
              "t_rope": None, "t_leather": None, "t_rug_rust": None, "t_gravel": None,
              "t_pane": "t_glass", "t_stained": "t_glass", "t_water": "t_glass",
              "t_wood_old": "t_wood", "t_timber": "t_wood", "t_bark": "t_wood", "t_floorboards": "t_wood",
              "g_soil": "t_wood", "g_clay": "t_wood",
              "t_iron": "g_black", "t_hoop": "g_black", "t_hose": None, "t_sack": None, "t_lead": "t_roof_slate", "c_dark": "g_black", "t_rust": "g_black",
              "t_white": "t_trim", "g_cream": "t_trim", "g_tan": "t_trim", "t_galv": "t_trim", "t_ceiling": "t_trim",
              "t_cobble": "t_stone", "t_menhir": "t_stone", "t_flagstone": "t_stone"}


def _bloom_cards(m, cards):
    """Cut-out cards of ridge_bloom_atlas.png (B2560, Tools/world/make_bloom_sheet.py), and the solid leaves of its bottom strip.
    cards: (foot, width, height, turn, lean, cell or "x0 x1" of the strip, flip). Every corner takes the light of the whole plant."""
    li, uvl = m.slot("t_ridgebloom"), m.bm.loops.layers.uv.verify()
    for foot, w, h, turn, lean, cell, flip in cards:
        u = Vector((math.cos(turn), math.sin(turn), 0)) * w / 2
        out = Vector((-math.sin(turn), math.cos(turn), 0))
        up = (Vector((0, 0, math.cos(lean))) + out * math.sin(lean)) * h
        f = m.bm.faces.new([m.bm.verts.new(Vector(foot) + p) for p in (-u, u, u + up, up - u)])
        f.material_index = li
        v0, v1 = (0.5, 1.0) if cell < 2 else (0.0625, 0.5)
        for lo, (a, v) in zip(f.loops, ((0, v0), (1, v0), (1, v1), (0, v1))):
            lo[uvl].uv = ((cell % 2) * 0.5 + 0.5 * (1 - a if flip else a), v)


def _bloom_core(m, rings):
    """A closed loaf of solid leaves through (center, half width, height) rings along y: the dark middle the cards stand in."""
    li, uvl = m.slot("t_ridgebloom"), m.bm.loops.layers.uv.verify()
    arc = [(-1.0, -0.35), (-0.86, 0.45), (-0.4, 0.95), (0.4, 0.95), (0.86, 0.45), (1.0, -0.35)]
    rows = [[m.bm.verts.new(Vector(c) + Vector((x * hw, 0, z * hh))) for x, z in arc] for c, hw, hh in rings]
    for k, (r0, r1) in enumerate(zip(rows, rows[1:])):
        for j in range(5):
            f = m.bm.faces.new((r0[j], r1[j], r1[j + 1], r0[j + 1]))
            f.material_index, f.smooth = li, True
            for lo, (a, v) in zip(f.loops, ((k, j), (k + 1, j), (k + 1, j + 1), (k, j + 1))):
                lo[uvl].uv = ((a * 0.06) % 0.9 + 0.01, 0.004 + 0.052 * v / 5)
    for r in (rows[0], rows[-1]):
        f = m.bm.faces.new(r if r is rows[0] else r[::-1])
        f.material_index = li
        for lo in f.loops:
            lo[uvl].uv = (0.3 + lo.vert.co.x * 0.1, 0.03 + lo.vert.co.z * 0.03)


def _bloom_light(ob, middle, wide):
    """Each corner is lit as part of its round plant or row, not as a flat card: from the top on its crown, from its side lower down."""
    me = ob.data
    own = []
    for lo in me.loops:
        v = me.vertices[lo.vertex_index].co
        x, y = middle(v)
        own.append(tuple(Vector((max(-1.0, min(1.0, x / wide)) * 0.75, max(-1.0, min(1.0, y / wide)) * 0.75, 0.35 + v.z * 0.9)).normalized()))
    me.normals_split_custom_set(own)
    return ob


def lavender_row(G):
    """8 m of a lavender field's row (B2560): round clumps 62 cm apart that have grown together, each three crossed pictures
    with two more leaning out over the alley on either side. Runs along y; the light copy has two pictures a clump."""
    obs = []
    for far in (False, True):
        rng, m, cards, rings = random.Random(2560), G["Mesh"]("LavenderRow_Far" if far else "LavenderRow"), [], []
        n = 13
        for k in range(n):
            y = -4.0 + 8.0 * (k + 0.5) / n + rng.uniform(-0.05, 0.05)
            x, big, q, cell = rng.uniform(-0.04, 0.04), rng.uniform(0.86, 1.12), rng.uniform(0, 3.1), rng.randrange(2)
            w, h = 0.98 * big, 0.80 * big
            lean = [rng.uniform(0.35, 0.6) for _ in range(4)]
            flip = [rng.random() < 0.5 for _ in range(7)]
            if far:
                cards += [((x, y, -0.06), w * 1.12, h, 1.571 + 0.35, 0.0, cell, flip[0]), ((x, y, -0.06), w, h, 0.25, 0.0, 1 - cell, flip[1])]
            else:
                cards += [((x, y, -0.06), w, h, q + 1.047 * j, 0.0, (cell + j) % 2, flip[j]) for j in range(3)]
                cards += [((x + s * 0.10, y + d * 0.16, -0.05), w * 0.9, h * 0.86, (-1.571 if s > 0 else 1.571) + d * 0.3, lean[j], (cell + j) % 2, flip[3 + j])
                          for j, (s, d) in enumerate(((1, -1), (1, 1), (-1, -1), (-1, 1)))]
            rings += [((x, y - 0.24, 0), 0.15, 0.16), ((x, y, 0), 0.27, 0.30 * big)] + ([((x, y + 0.24, 0), 0.15, 0.16)] if k == n - 1 else [])
        _bloom_cards(m, cards)
        _bloom_core(m, rings[1::2] if far else rings)
        obs.append(_bloom_light(m.finish(recalc=False), lambda v: (v.x, 0.0), 0.5))
    return obs


def rose_bush(G, name, cell, seed):
    """A bush rose at the end of a vine row, as growers plant them (B2560; it shows mildew before the vines do): about a meter tall."""
    obs = []
    for far in (False, True):
        rng, m, cards = random.Random(seed), G["Mesh"](name + "_Far" if far else name), []
        for j in range(3 if far else 4):
            cards.append(((rng.uniform(-0.03, 0.03), rng.uniform(-0.03, 0.03), -0.05), 1.02, 1.08 * rng.uniform(0.92, 1.05), 0.3 + math.pi * j / (3 if far else 4), 0.0, cell, j % 2 == 1))
        if not far:
            for j in range(5):
                a = math.tau * (j + rng.uniform(-0.2, 0.2)) / 5
                cards.append(((0.10 * -math.sin(a), 0.10 * math.cos(a), -0.04), 0.86, rng.uniform(0.74, 0.92), a, rng.uniform(0.35, 0.55), cell, rng.random() < 0.5))
        _bloom_cards(m, cards)
        obs.append(_bloom_light(m.finish(recalc=False), lambda v: (v.x, v.y), 0.5))
    return obs


def export_ridge(G):
    clear, export, soften, DATA = G["clear"], G["export"], G["soften"], G["DATA"]
    boxes = []
    builders = [("RidgeChapel", lambda: chapel(G)), ("RidgeWinery", lambda: winery(G)),
                ("VineRowA", lambda: vine_row(G, "VineRowA", 1021)), ("VineRowB", lambda: vine_row(G, "VineRowB", 1027)),
                ("GraveRound", lambda: grave(G, "Round")), ("GraveCross", lambda: grave(G, "Cross")), ("GraveSlab", lambda: grave(G, "Slab")),
                ("StandingStoneA", lambda: standing_stone(G, "StandingStoneA", 3.4, 1.3, 0.6, 1)),
                ("StandingStoneB", lambda: standing_stone(G, "StandingStoneB", 2.4, 1.1, 0.7, 2, lean=-0.03)),
                ("StandingStoneC", lambda: standing_stone(G, "StandingStoneC", 4.4, 1.5, 0.8, 3, lean=0.02)),
                ("StandingStoneFallen", lambda: standing_stone(G, "StandingStoneFallen", 3.6, 1.3, 0.7, 4, lean=0.0, fallen=True)),
                ("AltarStone", lambda: altar_stone(G)), ("GrapeCart", lambda: grape_cart(G)),
                ("VineFence", lambda: vine_fence(G)), ("VineGate", lambda: vine_gate(G)),
                ("LavenderRow", lambda: lavender_row(G)), ("RoseRed", lambda: rose_bush(G, "RoseRed", 2, 25)), ("RosePink", lambda: rose_bush(G, "RosePink", 3, 26))]
    builders += vineyard_art.models(G)                                      # the vineyard's farm buildings (B1685)
    only = os.environ.get("RIDGE_MODELS")                                   # a comma list builds just those
    if only:
        builders = [b for b in builders if b[0] in only.split(",")]
    for name, fn in builders:
        clear()
        ob = fn()
        if isinstance(ob, tuple):
            ob, cols = ob
            boxes.append({"m": name, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
        rough = name.startswith(("StandingStone", "AltarStone"))
        if rough:
            soften(ob, angle=55.0)
        elif name.startswith(("VineRow", "GrapeBunch")):
            for o_ in (ob if isinstance(ob, list) else [ob]):
                soften(o_, angle=70.0)
                if name.startswith("VineRow") and not o_.name.endswith("_Alley"):
                    leaf_light(o_, "t_vineleaf_grape")
        for o_ in (ob if isinstance(ob, list) else [ob]):
            if o_.name.startswith("CellarTurf"):                                # grass takes the light from above, as the lawn's own tufts do
                o_.data.normals_split_custom_set([(0.0, 0.0, 1.0)] * len(o_.data.loops))
        if name in FAR_RIDGE:                                               # a light copy of the shell for far views (B2069)
            obs = ob if isinstance(ob, list) else [ob]
            ob = obs + [G["far_copy"](next(o_ for o_ in obs if o_.name == name), keep=0.6, fold=RIDGE_FOLD, thin=0.15, tall=2.0,
                                    always={"g_leaf": 2, "t_vineleaf": 1, "t_vinecore": 1}, settle=True)]
        export(ob if isinstance(ob, list) else [ob], name, smooth=rough or name.startswith(("VineRow", "GrapeBunch")))
    path = os.path.join(DATA, "colliders.json")
    old = json.load(open(path))["models"] if os.path.exists(path) else []
    built = {b["m"] for b in boxes}
    keep = [e for e in old if e["m"] not in built]
    json.dump({"models": keep + boxes}, open(path, "w"))
    path = os.path.join(DATA, "landmarks.json")                             # lamps and the farm shop's counter, read by WorldTown
    lm = json.load(open(path))
    ours = {r["m"] for r in vineyard_art.ROOMS}
    lm["landmarks"] = [e for e in lm["landmarks"] if e["m"] not in ours] + vineyard_art.ROOMS
    json.dump(lm, open(path, "w"), indent=1)
