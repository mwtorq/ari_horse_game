"""Castle Ruins (B683, rebuilt for B1551): three lengths of broken curtain wall and a shattered round tower.

User, Dec 26, 2026: "Castle Ruins has floating objects". The old gateway's lintel hung in the air between two walls that
stopped short of it, and the walls were plain boxes. These are one-piece masonry shells instead: uneven faces, worn
ragged tops, broken ends that step down into their own rubble, and a gateway whose arch stands on its jambs.

Called from build_town_art.py (COUNTRY_MODELS, or on its own with --ruins-only). Blender axes: z up, a wall runs along x.
The models are placed 0.3 m into the ground (make_world.py), so the turf is at z = GROUND here and everything that lies
on it reaches below that. All of it is original procedural work on textures the game already has.
"""
import math, random

import bmesh
from mathutils import Matrix, Vector, noise

RUIN_MODELS = ["RuinWall", "RuinWallB", "RuinWallC", "RuinTower", "RuinRubble", "RuinBlocks"]
GROUND = 0.3
STEP = 0.28                                                                        # mesh spacing along and up a wall
UV_M = {"t_stone": 3.0, "t_stone_moss": 3.0, "t_stone_stained": 3.0, "t_menhir": 2.2}


def _n(x, y, z, seed, f=1.0):
    return noise.noise(Vector((x * f + seed * 3.7, y * f + seed * 1.9, z * f + seed * 5.3)))


def _top(points, seed, rough=1.0):
    """A broken wall top through (x, height) points: it drops in uneven courses, never in a clean slope."""
    def f(x):
        for (xa, ha), (xb, hb) in zip(points, points[1:]):
            if x <= xb:
                h = ha + (hb - ha) * max(0.0, (x - xa) / (xb - xa))
                break
        else:
            h = points[-1][1]
        h += rough * (0.5 * _n(x, 0, 0, seed, 0.55) + 0.6 * _n(x, 4, 0, seed, 1.9))
        course = 0.36
        return max(0.35, 0.2 * h + 0.8 * course * round(h / course))
    return f


def _strip(m, x0, x1, bot, top, thick, seed, bend, relief=0.07):
    """One closed piece of wall from x0 to x1 between the heights bot(x) and top(x). Its faces bulge and hollow with the
    stones, the foot is thicker, and the top is a rough rubble core lower at the edges. Neighbors share the same noise,
    so pieces beside an opening meet without a step."""
    nx = max(1, round((x1 - x0) / STEP))
    hmax = max(top(x0 + (x1 - x0) * i / nx) - bot(x0 + (x1 - x0) * i / nx) for i in range(nx + 1))
    nz, nt = max(1, round(hmax / STEP)), 4
    loops = []
    for i in range(nx + 1):
        x = x0 + (x1 - x0) * i / nx
        zb, zt = bot(x), top(x)
        loop = []

        def put(side, z, t):                                                       # side -1 front, 1 back; t across the top
            foot = 0.22 * max(0.0, 1 - z / 1.3) ** 1.5
            P = bend(x, side * thick / 2, z)                                       # so a round wall closes on itself without a seam
            y = side * (thick / 2 + foot) + side * relief * (1.3 * _n(P[0], P[1] + side * 9, z, seed, 1.1) + 0.9 * _n(P[0], P[1] + side * 9, z, seed, 2.9))
            if t is not None:
                y = thick * (t - 0.5) * 0.94
            dx = 0.0 if 0 < i < nx else relief * _n(P[0], P[1], z, seed, 2.3)
            loop.append(m.bm.verts.new(bend(x + dx, y, z)))
        for j in range(nz + 1):
            put(-1, zb + (zt - 0.12 - zb) * j / nz, None)
        for k in range(1, nt):
            z = zt + 0.16 * _n(x, k * 2.0, 1, seed, 2.1) + 0.05
            put(0, z, k / nt)
        for j in range(nz, -1, -1):
            put(1, zb + (zt - 0.12 - zb) * j / nz, None)
        loops.append(loop)
    faces = []
    n = len(loops[0])
    for a, b in zip(loops, loops[1:]):
        for k in range(n):
            q = (k + 1) % n
            faces.append(m.bm.faces.new((a[k], b[k], b[q], a[q])))
    for lp in (loops[0], loops[-1]):                                               # the ends: rows of quads, then the cap
        for j in range(nz):
            faces.append(m.bm.faces.new((lp[j], lp[j + 1], lp[n - 2 - j], lp[n - 1 - j])))
        faces.append(m.bm.faces.new(lp[nz:nz + nt + 1]))
    m._tag(faces, "t_stone")


def _stone(m, c, s, rng, yaw=0.0, tilt=0.12, mat=None, frame=None):
    """A weathered building stone: a block with worn edges and every corner knocked about."""
    r = bmesh.ops.create_cube(m.bm, size=1.0)
    vs = r["verts"]
    for v in vs:
        v.co = Vector([v.co[k] * s[k] * rng.uniform(0.82, 1.06) for k in range(3)])
    e = list({e for v in vs for e in v.link_edges})
    b = bmesh.ops.bevel(m.bm, geom=e, offset=min(s) * 0.16, segments=1, affect='EDGES', profile=0.6)
    vs = list({v for f in b["faces"] for v in f.verts})
    R = Matrix.Rotation(yaw, 3, 'Z') @ Matrix.Rotation(rng.uniform(-tilt, tilt), 3, 'X') @ Matrix.Rotation(rng.uniform(-tilt, tilt), 3, 'Y')
    if frame is not None:
        R = frame
    for v in vs:
        v.co = Vector(c) + R @ (v.co + Vector([rng.uniform(-0.03, 0.03) * min(s) * 2 for _ in range(3)]))
    m._tag({f for v in vs for f in v.link_faces}, mat or "t_menhir")


def _rubble(m, x, y, n, spread, rng, big=1.0):
    """A heap of fallen stones: a bottom layer sunk in the turf, and smaller ones bedded in the middle of it."""
    for k in range(n):
        a, r = rng.uniform(0, 2 * math.pi), spread * math.sqrt(rng.random())
        s = [big * rng.uniform(0.38, 0.85), big * rng.uniform(0.3, 0.6), big * rng.uniform(0.26, 0.46)]
        _stone(m, (x + r * math.cos(a), y + r * math.sin(a), GROUND + s[2] * rng.uniform(0.02, 0.24)), s, rng, yaw=rng.uniform(0, 3.1), tilt=0.3)
    for sz, lift in ((0.75, 0.0), (0.5, 0.18)):                                    # the heart of the heap, stacked from the ground up
        for k in range(max(2, n // 5)):
            a, r = rng.uniform(0, 2 * math.pi), spread * 0.38 * rng.random()
            s = [big * sz * rng.uniform(0.8, 1.2), big * sz * rng.uniform(0.7, 1.0), big * (0.75 if lift == 0.0 else 0.45)]
            _stone(m, (x + r * math.cos(a), y + r * math.sin(a), GROUND + s[2] * 0.2 + big * lift), s, rng, yaw=rng.uniform(0, 3.1), tilt=0.25)


def _crest(m, x0, x1, top, thick, rng, bend, every=0.6):
    """Stones still bedded along the broken top, sunk a third into it."""
    x = x0 + 0.3
    while x < x1 - 0.3:
        if rng.random() < 0.7:
            s = [rng.uniform(0.4, 0.75), rng.uniform(0.4, 0.7), rng.uniform(0.24, 0.36)]
            y = rng.uniform(-0.5, 0.5) * (thick - s[1])
            z = min(top(x - s[0] / 2), top(x), top(x + s[0] / 2))
            p0, p1 = bend(x, y, z + s[2] * 0.12), bend(x + 0.05, y, z)
            _stone(m, p0, s, rng, yaw=math.atan2(p1[1] - p0[1], p1[0] - p0[0]) + rng.uniform(-0.25, 0.25))
        x += rng.uniform(0.6, 1.4) * every


def _arch(xc, half, spring, rise):
    """The underside of a pointed arch over an opening."""
    def f(x):
        u = min(1.0, abs(x - xc) / half)
        return spring + rise * math.sqrt(max(0.0, 1 - u ** 1.7))
    return f


def _dress(m, xc, half, spring, rise, thick, rng, bend, z0=0.0, size=0.42, sill=False):
    """Cut stone round an opening on both faces: jamb blocks long and short in turn, and arch stones that each touch
    the next, standing on the jambs."""
    under = _arch(xc, half, spring, rise)
    for side in (-1, 1):
        y = side * (thick / 2 + 0.0)

        def lay(x, z, w, h, turn):
            c, dx = Vector(bend(x, y, z)), Vector(bend(x + 0.05, y, z))
            out = Vector(bend(x, y + side * 0.05, z)) - c
            u = (dx - c).normalized()
            F = Matrix((u, u.cross(Vector((0, 0, 1))) * -1, Vector((0, 0, 1)))).transposed() @ Matrix.Rotation(turn, 3, 'Y')
            _stone(m, c + out.normalized() * 0.02, (w, 0.34, h), rng, frame=F)
        for sx in (-1, 1):
            z, k = z0, 0
            while z < spring - 0.05:
                h = min(size, spring - z)
                w = size * (1.45 if k % 2 else 0.95)
                lay(xc + sx * (half + w / 2 - 0.05), z + h / 2, w, h * 1.04, 0.0)
                z, k = z + h, k + 1
        pts = []
        N = 40
        for k in range(N + 1):
            a = math.pi * k / N
            x = xc - half * math.cos(a)
            pts.append((x, under(x)))
        run = [0.0]
        for p, q in zip(pts, pts[1:]):
            run.append(run[-1] + math.dist(p, q))
        count = max(5, round(run[-1] / (size * 0.72))) | 1
        for k in range(count):
            d = run[-1] * (k + 0.5) / count
            j = max(i for i in range(N) if run[i] <= d)
            t = (d - run[j]) / (run[j + 1] - run[j])
            x, z = pts[j][0] + (pts[j + 1][0] - pts[j][0]) * t, pts[j][1] + (pts[j + 1][1] - pts[j][1]) * t
            tx, tz = pts[j + 1][0] - pts[j][0], pts[j + 1][1] - pts[j][1]
            L = math.hypot(tx, tz)
            nx_, nz_ = -tz / L, tx / L
            deep = size * (1.25 if k == count // 2 else 1.05)
            lay(x + nx_ * (deep / 2 - 0.04), z + nz_ * (deep / 2 - 0.04), run[-1] / count * 1.12, deep, -math.atan2(tz, tx))
        if sill:
            lay(xc, z0 - 0.06, 2 * half + 0.5, 0.2, 0.0)


def _wall(m, x0, x1, top, thick, seed, openings=(), bend=None):
    """A wall with arched openings [(center, half width, sill, spring, rise)] left in it."""
    bend = bend or (lambda x, y, z: (x, y, z))
    x = x0
    for xc, half, sill, spring, rise in sorted(openings):
        _strip(m, x, xc - half, lambda q: 0.0, top, thick, seed, bend)
        if sill > 0:
            _strip(m, xc - half, xc + half, lambda q: 0.0, lambda q, s=sill: s, thick, seed, bend, relief=0.05)
        _strip(m, xc - half, xc + half, _arch(xc, half, spring, rise), top, thick, seed, bend)
        x = xc + half
    _strip(m, x, x1, lambda q: 0.0, top, thick, seed, bend)


def _ivy(m, cards, rng, spots, thick, bend):
    """Ivy up the wall: leaf sprays on cut-out cards, thick at the foot and thinning upward. spots = [(x, side, height, width)]."""
    li = m.slot("t_vineleaf")
    for xc, side, h, w in spots:
        for _ in range(int(h * w * 9)):
            u = rng.random() ** 1.3
            z = GROUND + 0.1 + u * h
            x = xc + rng.gauss(0, 0.32) * w * (1 - 0.55 * u) + 0.35 * math.sin(z * 1.3 + xc)
            foot = 0.22 * max(0.0, 1 - z / 1.3) ** 1.5
            y = side * (thick / 2 + foot + rng.uniform(0.07, 0.17))
            sz = rng.uniform(0.32, 0.55)
            c = Vector(bend(x, y, z))
            ux = (Vector(bend(x + 0.05, y, z)) - c).normalized()
            out = (Vector(bend(x, y + side * 0.05, z)) - c).normalized()
            spin = rng.uniform(-0.6, 0.6)
            a = (ux * math.cos(spin) + Vector((0, 0, 1)) * math.sin(spin) + out * rng.uniform(-0.25, 0.25)).normalized() * sz / 2
            b = (out * rng.uniform(-0.1, 0.45) + Vector((0, 0, 1)) * math.cos(spin) - ux * math.sin(spin)).normalized() * sz / 2
            f = m.bm.faces.new([m.bm.verts.new(c + p * a + q * b) for p, q in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
            f.material_index = li
            cards.append((rng.randrange(4), rng.random() < 0.5))


def _tufts(m, rng, spots, bend):
    """Grass that took root in the crumbled tops and along the foot: a few thin blades to a tuft. spots = [(x, y, z, height)]."""
    li = m.slot("t_ruingrass")
    for x, y, z, h in spots:
        for _ in range(9):
            a, w = rng.uniform(0, 2 * math.pi), rng.uniform(0.012, 0.022)
            r0, tall = rng.uniform(0, 0.13), h * rng.uniform(0.55, 1.1)
            b = Vector(bend(x + r0 * math.cos(a), y + r0 * math.sin(a), z - 0.06))
            out = Vector((math.cos(a), math.sin(a), 0))
            side = Vector((-math.sin(a), math.cos(a), 0)) * w
            mid = b + Vector((0, 0, 0.06 + tall * 0.6)) + out * tall * 0.14
            tip = b + Vector((0, 0, 0.06 + tall)) + out * tall * rng.uniform(0.3, 0.6)
            v = [m.bm.verts.new(q) for q in (b - side, b + side, mid + side * 0.7, mid - side * 0.7, tip)]
            for f in (m.bm.faces.new((v[0], v[1], v[2], v[3])), m.bm.faces.new((v[3], v[2], v[4]))):
                f.material_index = li


def _green(m, rng, x0, x1, top, thick, bend, crest=1.0, foot=1.0, clear=()):
    """Tufts on the broken top and at the foot of a wall; clear = [(center, half width)] keeps doorways open."""
    spots = []
    for _ in range(int((x1 - x0) * 2.2 * crest)):
        x = rng.uniform(x0 + 0.3, x1 - 0.3)
        spots.append((x, rng.uniform(-0.36, 0.36) * thick, min(top(x - 0.1), top(x), top(x + 0.1)), rng.uniform(0.18, 0.4)))
    for _ in range(int((x1 - x0) * 4.5 * foot)):
        x = rng.uniform(x0, x1)
        if any(abs(x - c) < w for c, w in clear):
            continue
        spots.append((x, rng.choice((-1, 1)) * (thick / 2 + 0.2 + abs(rng.gauss(0, 0.14))), GROUND, rng.uniform(0.2, 0.5)))
    _tufts(m, rng, spots, bend)


def _weather(ob, seed):
    """Give the plain wall faces their weather: moss low down, on ledges and in damp patches; rain stains and lichen in
    others. All three share one set of stones, so the change from one to the next does not show as an edge."""
    me = ob.data
    names = [x.name for x in me.materials]
    if "t_stone" not in names:
        return
    import bpy
    idx = {"t_stone": names.index("t_stone")}
    for n in ("t_stone_moss", "t_stone_stained"):
        me.materials.append(bpy.data.materials.get(n) or bpy.data.materials.new(n))
        idx[n] = len(me.materials) - 1
    for p in me.polygons:
        if p.material_index != idx["t_stone"]:
            continue
        c = p.center
        damp = 0.9 * _n(c.x, c.y, c.z, seed + 40, 0.35) + 0.5 * _n(c.x, c.y, c.z, seed + 50, 1.3)
        low = max(0.0, 1 - (c.z - GROUND) / 1.4)
        if damp + 0.55 * low + (0.45 if p.normal.z > 0.6 else 0.0) > 0.36:
            p.material_index = idx["t_stone_moss"]
        elif 0.9 * _n(c.x, c.y, c.z, seed + 60, 0.3) + 0.4 * _n(c.x, c.y, c.z, seed + 70, 1.1) > 0.02:
            p.material_index = idx["t_stone_stained"]


def _finish(m, cards, seed=1):
    """Stone texture laid from the side each face looks to, so courses stay level and run on from face to face."""
    ob = m.finish()
    _weather(ob, seed)
    me = ob.data
    uvl = me.uv_layers[0].data
    names = [x.name for x in me.materials]
    k = 0
    for p in me.polygons:
        mat = names[p.material_index]
        if mat == "t_vineleaf":                                                    # one spray of the 2 x 2 leaf sheet
            cell, flip = cards[k]
            k += 1
            for j, (a, b) in zip(p.loop_indices, ((0, 0), (1, 0), (1, 1), (0, 1))):
                uvl[j].uv = ((cell % 2) * 0.5 + (1 - a if flip else a) * 0.5, (cell // 2) * 0.5 + b * 0.5)
            continue
        s, n = UV_M.get(mat, 2.0), [abs(q) for q in p.normal]
        ax = 2 if n[2] > 0.72 else (1 if n[1] >= n[0] else 0)
        for j in p.loop_indices:
            c = me.vertices[me.loops[j].vertex_index].co
            uvl[j].uv = {0: (c.y / s, c.z / s), 1: (c.x / s, c.z / s), 2: (c.x / s, c.y / s)}[ax]
    return ob


def _flat(x, y, z):
    return (x, y, z)


def wall_gate(G):
    """The gateway: a pointed arch of cut stone through the thickest length of wall, both shoulders still high."""
    m, rng, T = G["Mesh"]("RuinWall"), random.Random(1551), 1.5
    top = _top([(-9.4, 0.8), (-8.7, 1.3), (-8.3, 3.1), (-6.4, 3.5), (-5.9, 5.0), (-3.9, 5.3), (-3.5, 6.7), (-1.0, 6.9), (0.2, 6.1), (2.7, 6.3), (3.1, 7.3), (4.3, 6.9), (4.7, 4.4), (7.0, 4.1), (7.4, 2.2), (8.7, 1.9), (9.4, 0.8)], 1)
    gate = (0.0, 1.7, 0.0, 2.9, 1.75)
    _wall(m, -9.4, 9.4, top, T, 1, [gate, (5.6, 0.16, 1.5, 2.7, 0.2)])
    _dress(m, 0.0, 1.7, 2.9, 1.75, T, rng, _flat)
    _crest(m, -9.2, 9.2, top, T, rng, _flat)
    for x, y, n, sp in ((-9.6, 0.3, 15, 1.5), (9.6, -0.2, 16, 1.6), (-5.4, -1.7, 7, 1.0), (5.0, 1.8, 9, 1.2)):
        _rubble(m, x, y, n, sp, rng)
    cards = []
    _ivy(m, cards, rng, [(-4.1, -1, 4.6, 1.7), (-6.6, 1, 2.3, 1.6), (3.6, 1, 4.4, 1.5), (7.0, -1, 2.0, 1.6)], T, _flat)
    _green(m, rng, -9.3, 9.3, top, T, _flat, clear=[(0.0, 2.0)])
    return _finish(m, cards, 1)


def wall_tall(G):
    """The best-kept length: two arrow slits low down and a pointed window with its sill, under a jagged top."""
    m, rng, T = G["Mesh"]("RuinWallB"), random.Random(1552), 1.4
    top = _top([(-9.6, 0.7), (-9.0, 1.6), (-7.5, 1.9), (-7.1, 4.0), (-5.2, 4.4), (-4.8, 5.6), (-2.2, 5.8), (-1.8, 7.4), (0.6, 7.7), (2.6, 7.2), (3.1, 5.6), (4.2, 4.6), (6.4, 4.9), (6.9, 3.0), (8.4, 2.6), (8.8, 1.2), (9.6, 0.8)], 2)
    _wall(m, -9.6, 9.6, top, T, 2, [(-4.2, 0.16, 1.4, 2.7, 0.2), (1.1, 0.62, 2.6, 4.2, 0.85), (5.2, 0.16, 1.4, 2.7, 0.2)])
    _dress(m, 1.1, 0.62, 4.2, 0.85, T, rng, _flat, z0=2.6, size=0.3, sill=True)
    _crest(m, -9.4, 9.4, top, T, rng, _flat)
    for x, y, n, sp in ((-9.7, -0.2, 16, 1.6), (9.7, 0.3, 14, 1.4), (3.9, -1.8, 10, 1.2), (-7.0, 1.7, 7, 1.0)):
        _rubble(m, x, y, n, sp, rng)
    cards = []
    _ivy(m, cards, rng, [(-1.6, -1, 5.0, 2.0), (7.0, 1, 2.4, 1.8), (-5.8, 1, 3.2, 1.6), (3.4, 1, 3.4, 1.3)], T, _flat)
    _green(m, rng, -9.5, 9.5, top, T, _flat, clear=())
    return _finish(m, cards, 2)


def wall_fallen(G):
    """The length that came down: a stub at one end, a low worn line of masonry, and its stones spread along the foot."""
    m, rng, T = G["Mesh"]("RuinWallC"), random.Random(1553), 1.4
    top = _top([(-9.2, 0.8), (-8.3, 1.2), (-7.9, 3.4), (-6.2, 4.7), (-5.0, 4.4), (-4.6, 2.5), (-3.0, 2.0), (-2.4, 1.1), (0.4, 0.8), (3.2, 1.0), (4.4, 1.3), (4.8, 2.4), (6.3, 2.2), (6.8, 1.0), (9.2, 0.6)], 3, rough=0.7)
    _wall(m, -9.2, 9.2, top, T, 3)
    _crest(m, -9.0, 9.0, top, T, rng, _flat, every=0.6)
    for x, y, n, sp in ((-3.0, -1.9, 16, 1.7), (0.8, 1.9, 17, 1.8), (3.6, -1.7, 12, 1.5), (9.2, 0.0, 14, 1.5), (-9.3, 0.3, 10, 1.2)):
        _rubble(m, x, y, n, sp, rng, big=1.1)
    cards = []
    _ivy(m, cards, rng, [(-6.0, -1, 3.0, 1.7), (5.2, 1, 1.4, 2.0), (-5.4, 1, 2.2, 1.4)], T, _flat)
    _green(m, rng, -9.1, 9.1, top, T, _flat, clear=())
    return _finish(m, cards, 3)


def tower(G):
    """A round tower split down one side: 12 m where it still stands, broken away to a man's height opposite, with a
    doorway, slits, the bottom of its stair inside, and the fallen side in a heap."""
    m, rng, T, R = G["Mesh"]("RuinTower"), random.Random(1554), 1.25, 3.6
    C = 2 * math.pi * R

    def bend(x, y, z):                                                             # wrap the wall round: front (-y) is outside
        a, r = x / R, R - y
        return (r * math.sin(a), -r * math.cos(a), z)
    q = C / 2
    top = _top([(-q, 11.8), (-q * 0.78, 12.6), (-q * 0.6, 12.2), (-q * 0.56, 10.4), (-q * 0.38, 9.8), (-q * 0.34, 7.8), (-q * 0.14, 7.3), (-q * 0.08, 5.6), (q * 0.14, 5.2),
                (q * 0.2, 3.2), (q * 0.32, 2.6), (q * 0.46, 1.6), (q * 0.6, 2.4), (q * 0.65, 5.6), (q * 0.74, 6.4), (q * 0.78, 9.2), (q * 0.9, 9.8), (q * 0.94, 11.4), (q, 11.8)], 4, rough=0.9)
    door = (0.0, 0.75, 0.0, 1.95, 0.75)
    _wall(m, -q, q, top, T, 4, [door, (-q * 0.45, 0.17, 2.0, 3.3, 0.22), (-q * 0.8, 0.42, 6.2, 7.5, 0.6), (q * 0.8, 0.17, 3.6, 4.9, 0.22)], bend)
    _dress(m, 0.0, 0.75, 1.95, 0.75, T, rng, bend, size=0.32)
    _dress(m, -q * 0.8, 0.42, 7.5, 0.6, T, rng, bend, z0=6.2, size=0.26, sill=True)
    _crest(m, -q + 0.3, q - 0.3, top, T, rng, bend)
    for k in range(9):                                                             # the stair, solid down to the ground
        a = -0.75 - k * 0.21
        h = GROUND + 0.24 * (k + 1)
        r = R - T / 2 - 0.42
        _stone(m, (r * math.sin(a), -r * math.cos(a), h / 2), (0.72, 1.15, h), rng, frame=Matrix.Rotation(a, 3, 'Z'), mat="t_stone")
    a = 0.38 * math.pi
    for r, n, sp in ((R + 1.6, 22, 2.0), (R - 1.9, 9, 1.0)):                       # the side that fell, outside and in
        _rubble(m, r * math.sin(a), -r * math.cos(a), n, sp, rng, big=1.15)
    cards = []
    _ivy(m, cards, rng, [(-q * 0.62, -1, 6.4, 2.2), (-q * 0.22, -1, 3.0, 1.4), (q * 0.86, -1, 4.6, 1.9)], T, bend)
    _green(m, rng, -q, q, top, T, bend, clear=[(0.0, 1.1)])
    return _finish(m, cards, 4)


def rubble(G, name, seed, heaps, loose, reach):
    """Stones out of the walls, sunk in the turf with grass grown up between them: heaps as (x, y, stones, spread), and
    single blocks thrown wider, the farther the smaller."""
    m, rng = G["Mesh"](name), random.Random(seed)
    for x, y, n, sp in heaps:
        _rubble(m, x, y, n, sp, rng)
    tufts = []
    for k in range(loose):
        a, r = rng.uniform(0, 2 * math.pi), reach * rng.uniform(0.3, 1.0)
        big = 1.25 - 0.6 * r / reach
        s = [big * rng.uniform(0.4, 0.95), big * rng.uniform(0.32, 0.6), big * rng.uniform(0.28, 0.46)]
        x, y = r * math.cos(a), r * math.sin(a)
        _stone(m, (x, y, GROUND + s[2] * rng.uniform(-0.05, 0.22)), s, rng, yaw=rng.uniform(0, 3.1), tilt=0.35)
        for _ in range(3):
            q = rng.uniform(0, 2 * math.pi)
            tufts.append((x + 0.5 * s[0] * math.cos(q) * 1.15, y + 0.5 * s[1] * math.sin(q) * 1.3, GROUND, rng.uniform(0.18, 0.42)))
    for x, y, n, sp in heaps:
        for _ in range(n):
            q, r = rng.uniform(0, 2 * math.pi), sp * rng.uniform(0.5, 1.2)
            tufts.append((x + r * math.cos(q), y + r * math.sin(q), GROUND, rng.uniform(0.2, 0.5)))
    _tufts(m, rng, tufts, _flat)
    return _finish(m, [], seed)


def models(G):
    return [("RuinRubble", lambda: rubble(G, "RuinRubble", 1561, [(0.0, 0.0, 15, 1.35), (1.7, 0.7, 7, 0.8)], 7, 3.4)),
            ("RuinBlocks", lambda: rubble(G, "RuinBlocks", 1562, [], 9, 3.2)),
            ("RuinWall", lambda: wall_gate(G)), ("RuinWallB", lambda: wall_tall(G)), ("RuinWallC", lambda: wall_fallen(G)), ("RuinTower", lambda: tower(G))]
