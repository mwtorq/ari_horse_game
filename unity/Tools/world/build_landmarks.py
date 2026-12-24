"""City landmark buildings (user: "city needs substantially more landmarks", "it is a CITY").

Run from unity/ (Blender's bpy module, Python 3.11):
  python -I Tools/world/build_landmarks.py -- <polyhaven dir or /tmp/none> Assets/World/Data Assets/World/Art [names...]
Writes Assets/World/Art/Models/Town/LM_<Name>.fbx and Assets/World/Data/landmarks.json (footprint, height, door, title
for each model) for the world thread, which places them in make_world.py. Reuses the town and city materials and the
mesh tools of build_town_art.py (loaded without running its main), so no new textures or materials are needed.
Blender front = -y (the main door), which is Unity +Z, as for the shops.
"""
import json, math, os, sys
import bpy  # noqa: F401  (provides mathutils)
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_town_art.py")).read()
_src = _src[:_src.rindex("\nmain()")]
_ns = {"__file__": os.path.join(HERE, "build_town_art.py"), "__name__": "build_town_art"}
exec(compile(_src, "build_town_art.py", "exec"), _ns)
Mesh, export, clear, soften, DATA, MODELS = _ns["Mesh"], _ns["export"], _ns["clear"], _ns["soften"], _ns["DATA"], _ns["MODELS"]
_ns["UVS"].update({"t_stone": 3.0})
WANT = [a for a in sys.argv[sys.argv.index("--") + 1:] if not a.startswith("--")][3:]

RX = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'X')
RY = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'Y')
RZ = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'Z')
CLOCKS = []          # (model, centre, normal axis, radius) for the dial UVs


# ------------------------------------------------------------------ parts
def windows(m, face, at, a0, a1, z0, z1, na, nz, ww, wh, frame="t_trim", pane="t_glass", sill=True, arch=False):
    """A grid of inset windows on a flat wall. face: 'x' or 'y' (wall normal axis), at: wall plane coordinate
    (its sign says which way it faces)."""
    s = 1 if at > 0 else -1
    for i in range(na):
        a = a0 + (a1 - a0) * (i + 0.5) / na
        for j in range(nz):
            z = z0 + (z1 - z0) * (j + 0.5) / nz
            def B(mat, da, dz, sa, sz, out, depth):
                c = (at + s * out, a + da, z + dz) if face == 'x' else (a + da, at + s * out, z + dz)
                size = (depth, sa, sz) if face == 'x' else (sa, depth, sz)
                m.box(mat, c, size)
            B(pane, 0, 0, ww, wh, -0.02, 0.06)                         # glass set back into the wall
            B(frame, 0, wh / 2 + 0.07, ww + 0.2, 0.14, 0.05, 0.12)       # lintel
            if sill:
                B(frame, 0, -wh / 2 - 0.06, ww + 0.26, 0.1, 0.08, 0.2)
            for sx in (-1, 1):
                B(frame, sx * (ww / 2 + 0.05), 0, 0.1, wh, 0.03, 0.1)
            B(frame, 0, 0, 0.06, wh, 0.0, 0.05)                         # mullion
            if arch:
                m_ = m
                c = (at + s * 0.03, a, z + wh / 2) if face == 'x' else (a, at + s * 0.03, z + wh / 2)
                rot = (RZ(90) if face == 'x' else Matrix()) @ RX(90)
                m_.cyl(pane, c, ww / 2, 0.06, sides=12, rot=rot @ Matrix.Translation((0, 0, -0.03)))


def column(m, x, y, z0, h, r, mat="t_plaster"):
    m.box(mat, (x, y, z0 + 0.15), (r * 2.6, r * 2.6, 0.3))           # plinth
    m.cyl(mat, (x, y, z0 + 0.3), r * 1.08, h - 0.75, sides=14, r1=r * 0.94)
    m.cyl(mat, (x, y, z0 + h - 0.45), r * 0.98, 0.2, sides=14, r1=r * 1.25)
    m.box(mat, (x, y, z0 + h - 0.12), (r * 2.8, r * 2.8, 0.25))       # capital abacus


def portico(m, w, y, z0, h, n, r=0.45, depth=4.0, mat="t_plaster", ped=True):
    """A row of n columns across w at y (front), a deep entablature and a triangular pediment."""
    for i in range(n):
        column(m, -w / 2 + r * 1.4 + (w - r * 2.8) * i / (n - 1), y, z0, h, r, mat)
    m.box(mat, (0, y + depth / 2 - r, z0 + h + 0.45), (w + 0.6, depth + 0.6, 0.9))    # entablature
    m.box("t_trim", (0, y - r - 0.3, z0 + h + 0.15), (w + 0.7, 0.12, 0.18))
    if ped:
        ph = w * 0.16
        zt = z0 + h + 0.9
        m.prism(mat, [(-w / 2 - 0.3, zt), (w / 2 + 0.3, zt), (0, zt + ph)], 'y', y - r - 0.3, y + depth - r)
        for sgn in (-1, 1):                                              # raking cornice
            a, b = Vector((sgn * (w / 2 + 0.45), y - r - 0.42, z0 + h + 0.9)), Vector((0, y - r - 0.42, z0 + h + 0.9 + ph + 0.12))
            m.beam("t_trim", a, b, 0.22, 0.3)
    return z0 + h + 0.9


def pediment_at(m, w, y0, y1, z, mat="t_plaster", ratio=0.16):
    ph = w * ratio
    m.prism(mat, [(-w / 2, z), (w / 2, z), (0, z + ph)], 'y', y0, y1)
    for sgn in (-1, 1):
        m.beam("t_trim", (sgn * (w / 2 + 0.15), y0 - 0.12, z), (0, y0 - 0.12, z + ph + 0.1), 0.22, 0.3)
    return z + ph


def steps(m, w, y_front, n, rise=0.18, run=0.38, mat="c_concrete"):
    for k in range(n):
        m.box(mat, (0, y_front + k * run + (n - k) * run / 2 - run * n / 2, rise * (k + 0.5)), (w - k * 0.2, (n - k) * run, rise))


def dome(m, c, r, h=None, mat="t_roof_green", sides=24, drum=0.0, lantern=True):
    cx, cy, cz = c
    if drum:
        m.cyl("t_stone", (cx, cy, cz), r * 1.02, drum, sides=sides)
        m.cyl("t_trim", (cx, cy, cz + drum - 0.2), r * 1.08, 0.35, sides=sides)
        for k in range(sides // 2):                                      # drum windows
            a = 2 * math.pi * (k + 0.5) / (sides // 2)
            m.box("t_glass", (cx + math.cos(a) * r * 1.03, cy + math.sin(a) * r * 1.03, cz + drum * 0.5), (0.9, 0.9, drum * 0.5), rot=(0, 0, a))
        cz += drum
    h = h or r
    rings = [(Vector((cx, cy, cz + h * math.sin(t))), r * math.cos(t)) for t in [math.pi / 2 * k / 7 for k in range(8)]]
    m.lathe(mat, rings, sides=sides, tip=True)
    for k in range(8):                                                   # ribs
        a = 2 * math.pi * k / 8
        pts = [Vector((cx + math.cos(a) * r * math.cos(t) * 1.01, cy + math.sin(a) * r * math.cos(t) * 1.01, cz + h * math.sin(t))) for t in [math.pi / 2 * q / 6 for q in range(6)]]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_trim", p, q, 0.18)
    top = cz + h
    if lantern:
        m.cyl("t_stone", (cx, cy, top - 0.2), r * 0.16, r * 0.3, sides=10)
        m.cyl(mat, (cx, cy, top - 0.2 + r * 0.3), r * 0.19, r * 0.18, sides=10, r1=0.05)
        m.cyl("t_iron", (cx, cy, top + r * 0.28), 0.06, 1.4, sides=6)
    return top


def spire(m, c, w, h, mat="t_roof_slate", sides=8):
    m.cyl(mat, c, w / 2 / math.cos(math.pi / sides), h, sides=sides, r1=0.04, rot=RZ(180 / sides))
    m.cyl("t_iron", (c[0], c[1], c[2] + h - 0.1), 0.05, 1.8, sides=6)
    m.box("t_iron", (c[0], c[1], c[2] + h + 1.2), (0.7, 0.07, 0.07))


def clock(m, name, c, axis, r):
    """A round dial facing along axis ('-y', 'y', '-x', 'x')."""
    rot = {'-y': RX(90), 'y': RX(-90), '-x': RY(-90), 'x': RY(90)}[axis]
    m.cyl("t_trim", c, r * 1.12, 0.12, sides=32, rot=rot @ Matrix.Translation((0, 0, -0.06)))
    off = {'-y': (0, -0.09, 0), 'y': (0, 0.09, 0), '-x': (-0.09, 0, 0), 'x': (0.09, 0, 0)}[axis]
    cc = (c[0] + off[0], c[1] + off[1], c[2] + off[2])
    m.cyl("t_clock", cc, r, 0.04, sides=32, rot=rot @ Matrix.Translation((0, 0, -0.02)))
    CLOCKS.append((name, Vector(cc), axis, r))


def fix_clocks(ob):
    me = ob.data
    ids = [i for i, mm in enumerate(me.materials) if mm.name == "t_clock"]
    if not ids:
        return
    uvl = me.uv_layers.active.data
    mine = [c for c in CLOCKS if c[0] == ob.name]
    for p in me.polygons:
        if p.material_index != ids[0]:
            continue
        pc = p.center
        best = min(mine, key=lambda c: (c[1] - pc).length)
        _, c, axis, r = best
        n = p.normal
        flat = abs(n.y) > 0.9 if 'y' in axis else abs(n.x) > 0.9
        for li in p.loop_indices:
            co = me.vertices[me.loops[li].vertex_index].co
            if not flat:
                uvl[li].uv = (0.02, 0.02)
                continue
            d = co - c
            a = {'-y': d.x, 'y': -d.x, '-x': -d.y, 'x': d.y}[axis]
            uvl[li].uv = (0.5 + a / (2 * r) * 0.92, 0.5 + d.z / (2 * r) * 0.92)


def shell(m, w, d, h, wall="t_plaster", base="t_stone", cornice=True, roof="c_roof"):
    m.box(base, (0, 0, 0.45), (w + 0.6, d + 0.6, 0.9))
    m.box(wall, (0, 0, h / 2 + 0.4), (w, d, h - 0.8))
    if cornice:
        m.box("t_trim", (0, 0, h - 0.25), (w + 0.7, d + 0.7, 0.5))
        m.box(wall, (0, 0, h + 0.35), (w + 0.2, d + 0.2, 0.7))          # parapet
    m.box(roof, (0, 0, h + 0.5), (w - 0.6, d - 0.6, 0.5))


def door(m, x, y, w=2.4, h=3.6, mat="t_wood", frame="t_trim"):
    m.box(mat, (x, y - 0.03, h / 2 + 0.9), (w, 0.08, h))
    m.box(frame, (x, y - 0.1, h + 1.05), (w + 0.6, 0.2, 0.35))
    for sx in (-1, 1):
        m.box(frame, (x + sx * (w / 2 + 0.15), y - 0.08, h / 2 + 0.9), (0.3, 0.16, h))


def sign(m, x, y, z, w, h, mat="t_sign"):
    m.box("t_trim", (x, y - 0.05, z), (w + 0.2, 0.1, h + 0.2))
    m.box(mat, (x, y - 0.12, z), (w, 0.04, h))


# ------------------------------------------------------------------ walk-in interiors
# Rooms you can walk into (MeshCollider in the world, so an open doorway and a hollow hall are all it takes). Each
# landmark with a room lists its lamps here; main() writes them into landmarks.json as "lamps" in Unity local
# coordinates (x, y, z, intensity, range) for the world builder to light the hall.
LAMPS = {}


def hollow(m, w, d, z0, z1, t=0.4, wall="t_plaster", gaps=()):
    """Four walls of a hall (thickness t) from z0 to z1 on a w x d plan; gaps: (x, width, height) openings in the
    front wall (at -y), each from the floor up."""
    for sx in (-1, 1):
        m.box(wall, (sx * (w / 2 - t / 2), 0, (z0 + z1) / 2), (t, d, z1 - z0))
    m.box(wall, (0, d / 2 - t / 2, (z0 + z1) / 2), (w - 2 * t, t, z1 - z0))
    front_band(m, wall, w - 2 * t, -d / 2 + t / 2, z0, z1, t, gaps)


def front_band(m, mat, w, y, z0, z1, t, gaps, x0=None):
    """A slab across the front (centred on x = 0, w wide, t deep at y) with doorway gaps cut out of it."""
    xs = sorted(gaps)
    left = -w / 2
    for gx, gw, gh in xs:
        if gx - gw / 2 > left:
            m.box(mat, ((left + gx - gw / 2) / 2, y, (z0 + z1) / 2), (gx - gw / 2 - left, t, z1 - z0))
        if z0 + gh < z1:
            m.box(mat, (gx, y, (z0 + gh + z1) / 2), (gw, t, z1 - z0 - gh))
        left = gx + gw / 2
    if left < w / 2:
        m.box(mat, ((left + w / 2) / 2, y, (z0 + z1) / 2), (w / 2 - left, t, z1 - z0))


def pendant(m, x, y, z_ceil, drop=2.2, shade="t_iron"):
    m.box("t_iron", (x, y, z_ceil - drop / 2), (0.03, 0.03, drop))
    m.cyl(shade, (x, y, z_ceil - drop - 0.25), 0.42, 0.28, sides=14, r1=0.1)
    m.cyl("lamp_glass", (x, y, z_ceil - drop - 0.33), 0.16, 0.12, sides=10)


FONT5 = {  # 5 x 7 sign letters, rows top to bottom
    "A": "01110 10001 10001 11111 10001 10001 10001", "B": "11110 10001 10001 11110 10001 10001 11110",
    "C": "01111 10000 10000 10000 10000 10000 01111", "D": "11110 10001 10001 10001 10001 10001 11110",
    "E": "11111 10000 10000 11110 10000 10000 11111", "F": "11111 10000 10000 11110 10000 10000 10000",
    "G": "01111 10000 10000 10011 10001 10001 01111", "H": "10001 10001 10001 11111 10001 10001 10001",
    "I": "11111 00100 00100 00100 00100 00100 11111", "J": "00111 00001 00001 00001 00001 10001 01110",
    "K": "10001 10010 10100 11000 10100 10010 10001", "L": "10000 10000 10000 10000 10000 10000 11111",
    "M": "10001 11011 10101 10101 10001 10001 10001", "N": "10001 11001 10101 10101 10011 10001 10001",
    "O": "01110 10001 10001 10001 10001 10001 01110", "P": "11110 10001 10001 11110 10000 10000 10000",
    "Q": "01110 10001 10001 10001 10101 10010 01101", "R": "11110 10001 10001 11110 10100 10010 10001",
    "S": "01111 10000 10000 01110 00001 00001 11110", "T": "11111 00100 00100 00100 00100 00100 00100",
    "U": "10001 10001 10001 10001 10001 10001 01110", "V": "10001 10001 10001 10001 10001 01010 00100",
    "W": "10001 10001 10001 10101 10101 11011 10001", "X": "10001 10001 01010 00100 01010 10001 10001",
    "Y": "10001 10001 01010 00100 00100 00100 00100", "Z": "11111 00001 00010 00100 01000 10000 11111",
}


def text(m, string, x, y, z, hgt, mat="t_white", vertical=False, depth=0.08):
    """Raised block lettering on a wall facing -y, centred at (x, z): each letter is built from bars (runs of a
    5 x 7 grid), like cut-out sign letters. vertical=True stacks the letters downward (a blade sign)."""
    cell = hgt / 7.0
    lw = cell * 5
    gap = cell * 1.4
    n = len(string)
    tot = n * lw + (n - 1) * gap if not vertical else n * hgt + (n - 1) * gap
    for i, ch in enumerate(string.upper()):
        rows = FONT5.get(ch)
        if not rows:
            continue
        if vertical:
            ox, oz = x - lw / 2, z + tot / 2 - i * (hgt + gap)
        else:
            ox, oz = x - tot / 2 + i * (lw + gap), z + hgt / 2
        for r, row in enumerate(rows.split()):
            c = 0
            while c < 5:
                if row[c] == "1":
                    c1 = c
                    while c1 < 5 and row[c1] == "1":
                        c1 += 1
                    m.box(mat, (ox + (c + c1) / 2 * cell, y - depth / 2, oz - (r + 0.5) * cell), ((c1 - c) * cell, depth, cell * 1.02))
                    c = c1
                else:
                    c += 1


def bush(m, x, y, z, r, mat="g_leaf"):
    rings = [(Vector((x, y, z + r * 1.3 * math.sin(t))), r * (0.55 + 0.45 * math.cos(t)) * (1.0 if t < 1.5 else 0.2))
             for t in [math.pi / 2 * k / 4 for k in range(5)]]
    m.lathe(mat, rings, sides=9, jitter=0.08, tip=False)


def rooftop(m, w, d, z, seed=0):
    """Plant on a flat roof: a stair house, air handlers with fan grilles, vent stacks and a low railing."""
    import random
    r = random.Random(seed)
    m.box("c_concrete", (w * 0.28, d * 0.22, z + 1.4), (min(5.0, w * 0.2), min(4.0, d * 0.2), 2.8))
    for k in range(3 + (w > 30)):
        x, y = -w * 0.32 + k * min(4.5, w * 0.16), -d * 0.2 + r.uniform(-1, 1)
        m.box("t_corr", (x, y, z + 0.75), (2.2, 1.4, 1.2))
        m.cyl("g_black", (x, y, z + 1.36), 0.5, 0.04, sides=14)
    for k in range(4):
        m.cyl("t_iron", (r.uniform(-w * 0.4, w * 0.4), r.uniform(-d * 0.4, d * 0.4), z), 0.18, 1.6, sides=8)
    for s_ in (-1, 1):
        m.box("t_iron", (0, s_ * (d / 2 - 0.4), z + 1.0), (w - 1.0, 0.05, 0.05))
        m.box("t_iron", (s_ * (w / 2 - 0.4), 0, z + 1.0), (0.05, d - 1.0, 0.05))


def forecourt(m, w, y, lamps=True, benches=2, planters=4, mat="c_pave"):
    """Street life in front of a public building: paving, lamp standards, planters with shrubs and benches."""
    m.box(mat, (0, y - 4.0, 0.04), (w, 8.0, 0.08))
    for k in range(planters):
        x = -w / 2 + 2 + k * (w - 4) / max(1, planters - 1)
        if abs(x) < 4.0:
            continue
        m.box("t_stone", (x, y - 6.5, 0.4), (1.6, 1.6, 0.8))
        bush(m, x, y - 6.5, 0.75, 0.85)
    if lamps:
        for x in (-w / 2 + 1.0, w / 2 - 1.0):
            m.cyl("t_iron", (x, y - 7.6, 0), 0.1, 4.2, sides=8)
            m.box("t_iron", (x, y - 7.6, 4.2), (0.3, 0.3, 0.15))
            m.cyl("lamp_glass", (x, y - 7.6, 4.35), 0.22, 0.55, sides=8, r1=0.28)
            m.cyl("t_iron", (x, y - 7.6, 4.9), 0.3, 0.2, sides=8, r1=0.05)
    for k in range(benches):
        x = (-1 if k % 2 else 1) * (w / 4)
        m.box("t_wood", (x, y - 7.0, 0.45), (1.8, 0.45, 0.06))
        m.box("t_wood", (x, y - 7.2, 0.75), (1.8, 0.05, 0.4))
        for sx in (-0.8, 0.8):
            m.box("t_iron", (x + sx, y - 7.05, 0.22), (0.06, 0.45, 0.44))


LANDMARKS = {}


def landmark(name, title):
    def deco(f):
        LANDMARKS[name] = (title, f)
        return f
    return deco


# ------------------------------------------------------------------ the landmarks (each within 56 x 56 m, or 126 x 126 m)
@landmark("LM_PostOffice", "Post Office")
def post_office(m):
    w, d, h = 34.0, 22.0, 13.0
    F, HALL, T = 0.9, 7.0, 0.4                     # hall floor top, hall height, wall thickness
    doors = [(-1.4, 2.2, 3.8), (1.4, 2.2, 3.8)]
    # the building: a stone podium that is also the hall floor, brick walls with the two front doors open, a ceiling
    # over the hall and the roof above
    m.box("t_stone", (0, 0, F / 2), (w + 0.6, d + 0.6, F))
    hollow(m, w, d, F, h, T, wall="t_brick", gaps=doors)
    m.box("t_trim", (0, 0, h - 0.25), (w + 0.7, d + 0.7, 0.5))
    m.box("t_brick", (0, 0, h + 0.35), (w + 0.2, d + 0.2, 0.7))          # parapet
    m.box("c_roof", (0, 0, h + 0.5), (w - 0.6, d - 0.6, 0.5))
    for sx in (-1, 1):                                                    # stone ground course, outside
        m.box("t_stone", (sx * (w / 2 + 0.03), 0, 1.6), (0.1, d + 0.1, 1.4))
    m.box("t_stone", (0, d / 2 + 0.03, 1.6), (w + 0.1, 0.1, 1.4))
    front_band(m, "t_stone", w + 0.1, -d / 2 - 0.03, F, 2.3, 0.1, [(x, dw + 0.6, 2.0) for x, dw, _ in doors])
    for sgn in (-1, 1):                                                   # stone quoins
        for k in range(8):
            for sy in (-1, 1):
                m.box("t_plaster", (sgn * (w / 2 + 0.02), sy * (d / 2 - 0.5), 2.6 + k * 1.3), (0.1, 1.0 if k % 2 else 0.6, 0.6))
    windows(m, 'y', -d / 2, -w / 2 + 2, -4.5, 2.5, 11.5, 3, 2, 2.0, 3.0, arch=True)
    windows(m, 'y', -d / 2, 4.5, w / 2 - 2, 2.5, 11.5, 3, 2, 2.0, 3.0, arch=True)
    windows(m, 'x', w / 2, -d / 2 + 2, d / 2 - 2, 2.5, 11.5, 4, 2, 1.8, 3.0)
    windows(m, 'x', -w / 2, -d / 2 + 2, d / 2 - 2, 2.5, 11.5, 4, 2, 1.8, 3.0)
    windows(m, 'y', d / 2, -w / 2 + 2, w / 2 - 2, 2.5, 11.5, 7, 2, 1.8, 3.0)
    # the central bay (plaster, with a pediment and the clock) stands proud of the wall around the doors
    front_band(m, "t_plaster", 8.6, -d / 2 - 0.3, 0.0, 13.0, 0.8, [(x, dw, dh + F) for x, dw, dh in doors])
    pediment_at(m, 9.2, -d / 2 - 0.75, -d / 2 + 0.3, h + 0.7, ratio=0.22)
    clock(m, "LM_PostOffice", (0, -d / 2 - 0.78, 10.6), '-y', 1.3)
    for x, dw, dh in doors:                                               # door frames, and the doors standing open inward
        m.box("t_trim", (x, -d / 2 - 0.72, F + dh + 0.15), (dw + 0.6, 0.2, 0.35))
        for sx in (-1, 1):
            m.box("t_trim", (x + sx * (dw / 2 + 0.15), -d / 2 - 0.72, F + dh / 2), (0.3, 0.16, dh))
            lx, ly = x + sx * (dw / 2 - 0.04), -d / 2 + T + 0.55                 # a leaf: wood below, glass above
            m.box("t_wood", (lx, ly, F + 0.75), (0.06, 1.05, 1.5))
            m.box("t_pane", (lx, ly, F + 2.45), (0.03, 0.8, 1.7))
            for dz in (1.55, dh - 0.05):
                m.box("t_wood", (lx, ly, F + dz), (0.07, 1.05, 0.12))
            for dy in (-0.47, 0.47):
                m.box("t_wood", (lx, ly + dy, F + 2.45), (0.07, 0.12, 1.8))
    steps(m, 10.0, -d / 2 - 2.6, 5)
    m.box("t_blue", (0, -d / 2 - 0.82, 7.0), (7.6, 0.06, 1.0))           # blue fascia band with the name
    text(m, "POST OFFICE", 0, -d / 2 - 0.85, 7.0, 0.56, "t_white")
    for x in (-8, 8):                                                     # flagpoles and mailboxes out front
        m.cyl("t_iron", (x, -d / 2 - 4.5, 0), 0.08, 11.0, sides=8)
        m.box("t_red", (x + 0.12, -d / 2 - 4.5, 9.6), (0.04, 2.2, 1.3))
        m.box("t_blue", (x * 0.55, -d / 2 - 4.2, 0.6), (0.6, 0.55, 1.2))
        m.cyl("t_blue", (x * 0.55, -d / 2 - 4.2, 1.2), 0.3, 0.55, sides=12, rot=RY(90) @ Matrix.Translation((0, 0, -0.275)))
    # ---- the public hall inside (B674 landmark interiors)
    iw, id_ = w - 2 * T, d - 2 * T
    top = F + HALL
    m.box("t_floor_check", (0, 0, F + 0.01), (iw, id_, 0.02))
    m.box("t_ceiling", (0, 0, top + 0.1), (iw, id_, 0.2))
    for sx in (-1, 1):                                                    # plastered hall over a wood wainscot
        m.box("t_wall_butter", (sx * (iw / 2 - 0.02), 0, F + HALL / 2), (0.03, id_, HALL))
        m.box("t_wood", (sx * (iw / 2 - 0.05), 0, F + 0.6), (0.06, id_, 1.2))
        m.box("t_trim", (sx * (iw / 2 - 0.08), 0, F + 1.22), (0.08, id_, 0.08))
    for sy in (-1, 1):
        front_band(m, "t_wall_butter", iw, sy * (id_ / 2 - 0.02), F, top, 0.03, [(x, dw, dh) for x, dw, dh in doors] if sy < 0 else [])
        front_band(m, "t_wood", iw, sy * (id_ / 2 - 0.05), F, F + 1.2, 0.06, [(x, dw, dh) for x, dw, dh in doors] if sy < 0 else [])
    # window glass seen from inside: the lower row of every window (the upper row is above the hall ceiling)
    def inner_panes(face, at, a0, a1, na, ww, wh, zc):
        for i in range(na):
            a = a0 + (a1 - a0) * (i + 0.5) / na
            if face == 'y':
                m.box("t_pane", (a, at, zc), (ww, 0.06, wh))
                m.box("t_trim", (a, at, zc - wh / 2 - 0.08), (ww + 0.3, 0.24, 0.08))
                for sx in (-1, 1):
                    m.box("t_trim", (a + sx * (ww / 2 + 0.06), at, zc), (0.12, 0.1, wh))
            else:
                m.box("t_pane", (at, a, zc), (0.06, ww, wh))
                m.box("t_trim", (at, a, zc - wh / 2 - 0.08), (0.24, ww + 0.3, 0.08))
                for sx in (-1, 1):
                    m.box("t_trim", (at, a + sx * (ww / 2 + 0.06), zc), (0.1, 0.12, wh))
    zc = 2.5 + (11.5 - 2.5) * 0.25
    inner_panes('y', -id_ / 2 - 0.02, -w / 2 + 2, -4.5, 3, 2.0, 3.0, zc)
    inner_panes('y', -id_ / 2 - 0.02, 4.5, w / 2 - 2, 3, 2.0, 3.0, zc)
    inner_panes('y', id_ / 2 - 0.02, -w / 2 + 2, w / 2 - 2, 7, 1.8, 3.0, zc)
    inner_panes('x', iw / 2 - 0.02, -d / 2 + 2, d / 2 - 2, 4, 1.8, 3.0, zc)
    # the counter across the back with five clerk windows behind glass and brass grilles
    cy = id_ / 2 - 4.0
    m.box("t_wood", (0, cy, F + 0.55), (22.0, 0.8, 1.1))
    m.box("t_wood_old", (0, cy, F + 1.13), (22.4, 0.95, 0.06))
    for k in range(6):
        x = -11.0 + k * 4.4
        m.box("t_wood", (x, cy, F + 2.0), (0.2, 0.2, 1.8))                    # posts between the windows
    m.box("t_wood", (0, cy, F + 3.0), (22.4, 0.3, 0.3))
    for k in range(5):
        x = -8.8 + k * 4.4
        m.box("t_glass", (x, cy, F + 2.0), (2.6, 0.03, 1.5))
        for sx in (-1, 1):
            m.box("t_wood", (x + sx * 1.6, cy, F + 2.0), (1.0, 0.06, 1.6))       # panelled screen beside each window
        for j in range(9):                                                 # the brass grille in the middle
            m.box("g_gold", (x - 0.8 + j * 0.2, cy - 0.04, F + 2.05), (0.02, 0.02, 1.0))
        m.box("t_white", (x, cy - 0.06, F + 2.75), (1.4, 0.02, 0.3))      # window number card
        m.box("g_tan", (x + 0.9, cy - 0.15, F + 1.22), (0.35, 0.25, 0.15))   # a parcel waiting on the counter
    for sx in (-1, 1):                                                    # counter ends back to the walls
        m.box("t_wood", (sx * 11.6, cy + (id_ / 2 - cy) / 2, F + 0.55), (0.8, id_ / 2 - cy, 1.1))
    # behind the counter: sorting cubbies on the back wall and parcels stacked on the floor
    for i in range(14):
        for j in range(6):
            m.box("t_wood", (-9.1 + i * 1.4, id_ / 2 - 0.25, F + 1.4 + j * 0.42), (1.36, 0.45, 0.04))
        m.box("t_wood", (-9.8 + i * 1.4, id_ / 2 - 0.25, F + 2.45), (0.04, 0.45, 2.1))
    import random as _r
    rr = _r.Random(7)
    for k in range(10):
        x, y = rr.uniform(-10, 10), rr.uniform(cy + 0.9, id_ / 2 - 0.8)
        sz = (rr.uniform(0.4, 0.8), rr.uniform(0.3, 0.6), rr.uniform(0.25, 0.5))
        m.box("g_tan", (x, y, F + sz[2] / 2), sz, rot=(0, 0, rr.uniform(-0.3, 0.3)))
    # the left wall: rows of brass-doored post boxes
    bx = -iw / 2 + 0.12
    m.box("t_wood", (bx, -1.0, F + 1.9), (0.24, 9.0, 2.6))
    for i in range(20):
        for j in range(7):
            m.box("g_gold", (bx + 0.13, -5.2 + i * 0.44, F + 0.85 + j * 0.34), (0.02, 0.36, 0.26))
    # the right wall: a notice board and a bench; in the middle, two writing desks with ink stands
    nx = iw / 2 - 0.05
    m.box("t_wood", (nx, -2.0, F + 2.2), (0.06, 3.2, 1.8))
    m.box("t_canvas", (nx - 0.04, -2.0, F + 2.2), (0.02, 2.9, 1.5))
    for k in range(9):
        m.box("t_white", (nx - 0.06, -3.1 + (k % 3) * 1.1 + rr.uniform(-0.15, 0.15), F + 1.7 + (k // 3) * 0.48),
              (0.01, rr.uniform(0.3, 0.45), rr.uniform(0.3, 0.4)))
    m.box("t_wood", (iw / 2 - 0.5, 3.0, F + 0.45), (0.5, 3.0, 0.08))
    for sy in (-1.3, 1.3):
        m.box("t_wood", (iw / 2 - 0.5, 3.0 + sy, F + 0.22), (0.45, 0.08, 0.44))
    for x in (-5.0, 5.0):
        m.box("t_wood", (x, -1.5, F + 1.08), (2.4, 0.9, 0.06))
        for sx in (-1, 1):
            for sy in (-1, 1):
                m.box("t_wood", (x + sx * 1.1, -1.5 + sy * 0.38, F + 0.53), (0.08, 0.08, 1.06))
        m.box("t_wood", (x, -1.5, F + 0.2), (2.2, 0.06, 0.06))
        for k in (-0.6, 0.6):
            m.cyl("g_black", (x + k, -1.5, F + 1.11), 0.05, 0.07, sides=8)
            m.box("t_white", (x + k + 0.25, -1.4, F + 1.115), (0.22, 0.3, 0.01))
    m.box("t_red", (0, -3.5, F + 0.025), (2.0, 5.0, 0.01))                # runner from the doors
    # two rows of cast-iron columns hold up the hall ceiling
    for x in (-8.0, 0.0, 8.0):
        for y in (-4.0, 2.2):
            if x == 0.0 and y < 0:
                continue
            m.cyl("t_iron", (x, y, F), 0.32, 0.5, sides=12)
            m.cyl("t_iron", (x, y, F), 0.18, HALL, sides=12)
            m.cyl("t_iron", (x, y, top - 0.6), 0.18, 0.6, sides=12, r1=0.42)
    # a queue of brass posts and red rope before the windows, a stamp machine and a scale for parcels
    for k in range(7):
        x = -6.0 + k * 2.0
        m.cyl("g_gold", (x, cy - 1.6, F), 0.16, 0.06, sides=10)
        m.cyl("g_gold", (x, cy - 1.6, F), 0.035, 0.95, sides=8)
        if k < 6:
            m.beam("t_red", (x, cy - 1.6, F + 0.85), (x + 2.0, cy - 1.6, F + 0.85), 0.05, 0.05)
    m.box("t_red", (-12.5, -6.5, F + 0.8), (0.7, 0.5, 1.6))
    m.box("t_white", (-12.5, -6.76, F + 1.25), (0.5, 0.02, 0.35))
    m.box("t_iron", (12.0, cy - 1.0, F + 0.45), (0.7, 0.6, 0.9))
    m.box("t_iron", (12.0, cy - 1.0, F + 0.93), (0.6, 0.5, 0.05))
    # the big clock over the counter and framed posters along the side walls
    m.cyl("t_wood", (0, id_ / 2 - 0.1, F + 4.6), 0.85, 0.12, sides=20, rot=RX(90))
    m.cyl("t_clock", (0, id_ / 2 - 0.24, F + 4.6), 0.72, 0.02, sides=20, rot=RX(90))
    for y in (-7.0, 6.5):
        m.box("t_wood", (iw / 2 - 0.06, y, F + 3.0), (0.05, 1.5, 1.9))
        m.box("t_sign", (iw / 2 - 0.09, y, F + 3.0), (0.02, 1.3, 1.7))
    # hanging lamps; their light comes from the world builder (LAMPS -> landmarks.json)
    spots = [(-8.0, -2.0), (8.0, -2.0), (-8.0, 3.5), (8.0, 3.5), (0.0, 0.5)]
    for x, y in spots:
        pendant(m, x, y, top, drop=2.4)
    LAMPS["LM_PostOffice"] = [(-6.0, -2.0, 2.6), (6.0, -2.0, 2.6), (0.0, 4.0, 2.4)]
    rooftop(m, w, d, h + 0.75, 1)
    forecourt(m, w, -d / 2 - 2.6)
    for k in range(14):                                                   # cornice brackets
        m.box("t_trim", (-w / 2 + 1.2 + k * (w - 2.4) / 13, -d / 2 - 0.3, h - 0.7), (0.25, 0.5, 0.5))
    for k in range(3):                                                    # loading dock and mail vans' bays at the back
        x = -8 + k * 8
        m.box("c_concrete", (x, d / 2 + 1.5, 0.6), (6.5, 3.0, 1.2))
        m.box("t_corr", (x, d / 2 + 0.05, 3.2), (4.0, 0.1, 3.8))
    return w, d, h + 6


@landmark("LM_Bank", "City Bank")
def bank(m):
    w, d, h = 30.0, 26.0, 16.0
    F, HALL, T = 1.8, 9.0, 0.5                     # banking hall floor (level with the podium), its height, walls
    DW, DH = 3.2, 5.2
    m.box("t_stone", (0, 0, F / 2), (w + 0.6, d + 0.6, F))
    hollow(m, w, d, F, h, T, wall="t_plaster", gaps=[(0.0, DW, DH)])
    m.box("t_trim", (0, 0, h - 0.25), (w + 0.7, d + 0.7, 0.5))
    m.box("t_plaster", (0, 0, h + 0.35), (w + 0.2, d + 0.2, 0.7))
    m.box("c_roof", (0, 0, h + 0.5), (w - 0.6, d - 0.6, 0.5))
    for k in range(int(h / 0.9)):                                         # rusticated stone courses
        z = 1.2 + k * 0.9
        for sx in (-1, 1):
            m.box("t_trim", (sx * (w / 2 + 0.03), 0, z), (0.06, d + 0.06, 0.06))
        m.box("t_trim", (0, d / 2 + 0.03, z), (w + 0.06, 0.06, 0.06))
        front_band(m, "t_trim", w + 0.06, -d / 2 - 0.03, z - 0.03, z + 0.03, 0.06, [(0.0, DW + 0.8, 9.0)] if F < z < F + DH + 0.3 else [])
    zt = portico(m, w - 4, -d / 2 - 3.2, 1.8, h - 3.0, 6, r=0.65, depth=3.6)
    m.box("t_plaster", (0, -d / 2 - 1.4, 0.9), (w - 2, 4.2, 1.8))           # podium
    steps(m, w - 6, -d / 2 - 5.2, 6, rise=0.3, run=0.45)
    # the bronze door frame, with the doors folded back against the reveal
    m.box("t_iron", (0, -d / 2 - 0.1, F + DH + 0.25), (DW + 0.7, 0.24, 0.5))
    for sx in (-1, 1):
        m.box("t_iron", (sx * (DW / 2 + 0.18), -d / 2 - 0.08, F + DH / 2), (0.36, 0.2, DH))
        m.box("t_iron", (sx * (DW / 2 - 0.05), -d / 2 + T + 0.8, F + DH / 2 - 0.1), (0.08, 1.6, DH - 0.3))
    windows(m, 'y', -d / 2, -w / 2 + 3, -3, 3, 13, 2, 2, 1.8, 3.4, frame="t_iron")
    windows(m, 'y', -d / 2, 3, w / 2 - 3, 3, 13, 2, 2, 1.8, 3.4, frame="t_iron")
    for s in (-1, 1):
        windows(m, 'x', s * w / 2, -d / 2 + 3, d / 2 - 3, 3, 13, 4, 2, 1.8, 3.4, frame="t_iron")
    m.box("t_roof_green", (0, 2, h + 1.8), (w * 0.55, d * 0.5, 3.0))       # attic storey with a copper roof
    m.box("t_trim", (0, 2, h + 0.4), (w * 0.6, d * 0.55, 0.3))
    # gilded letters on a dark bronze panel in the frieze (gold on plain stone read as nothing from the street)
    m.box("t_iron", (0, -d / 2 - 4.14, zt - 0.45), (9.6, 0.06, 1.25))
    text(m, "CITY BANK", 0, -d / 2 - 4.2, zt - 0.45, 0.85, "g_gold")
    forecourt(m, w, -d / 2 - 5.2, lamps=False, benches=2, planters=4)
    for k in range(16):                                                   # dentils under the cornice
        m.box("t_trim", (-w / 2 + 1 + k * (w - 2) / 15, -d / 2 - 0.1, h - 0.65), (0.3, 0.3, 0.3))
    # ---- the banking hall inside (B674 landmark interiors)
    iw, id_ = w - 2 * T, d - 2 * T
    top = F + HALL
    m.box("t_floor_check", (0, 0, F + 0.01), (iw, id_, 0.02))
    m.box("t_ceiling", (0, 0, top + 0.1), (iw, id_, 0.2))
    for sx in (-1, 1):
        m.box("t_wall_sage", (sx * (iw / 2 - 0.02), 0, F + HALL / 2), (0.03, id_, HALL))
        m.box("t_wood_old", (sx * (iw / 2 - 0.05), 0, F + 0.7), (0.06, id_, 1.4))
    for sy in (-1, 1):
        g_ = [(0.0, DW, DH)] if sy < 0 else []
        front_band(m, "t_wall_sage", iw, sy * (id_ / 2 - 0.02), F, top, 0.03, g_)
        front_band(m, "t_wood_old", iw, sy * (id_ / 2 - 0.05), F, F + 1.4, 0.06, g_)
    for sx in (-1, 1):                                                    # a coffered cornice round the ceiling
        m.box("t_trim", (sx * (iw / 2 - 0.25), 0, top - 0.25), (0.5, id_, 0.5))
    for sy in (-1, 1):
        m.box("t_trim", (0, sy * (id_ / 2 - 0.25), top - 0.25), (iw, 0.5, 0.5))
    for k in range(1, 4):
        m.box("t_trim", (-iw / 2 + k * iw / 4, 0, top - 0.15), (0.35, id_, 0.3))
    # two rows of fluted stone columns along the hall
    for x in (-8.5, 8.5):
        for y in (-6.0, -1.0, 4.0):
            column(m, x, y, F, HALL - 0.6, 0.5, "t_plaster")
    # the tellers' counter across the back: marble top, six windows with bronze grilles, a gate at one end
    cy = id_ / 2 - 5.0
    m.box("t_wood_old", (0, cy, F + 0.58), (19.0, 0.9, 1.15))
    m.box("t_plaster", (0, cy, F + 1.18), (19.4, 1.05, 0.07))
    for k in range(7):
        m.box("t_iron", (-9.0 + k * 3.0, cy, F + 2.25), (0.14, 0.14, 2.1))
    m.box("t_iron", (0, cy, F + 3.35), (19.2, 0.2, 0.16))
    for k in range(6):
        x = -7.5 + k * 3.0
        m.box("t_glass", (x, cy, F + 2.2), (1.6, 0.03, 1.4))
        for j in range(7):
            m.box("t_iron", (x - 0.6 + j * 0.2, cy - 0.04, F + 2.1), (0.02, 0.02, 0.8))
        for sx in (-1, 1):
            m.box("t_wood_old", (x + sx * 1.15, cy, F + 2.2), (0.6, 0.06, 1.9))
        m.box("g_gold", (x, cy - 0.06, F + 3.1), (0.9, 0.02, 0.22))
        m.box("t_white", (x + 0.5, cy - 0.3, F + 1.22), (0.3, 0.22, 0.01))       # a deposit slip
    m.box("t_wood_old", (-10.5, cy, F + 0.58), (2.0, 0.9, 1.15))
    m.box("t_wood_old", (10.6, cy + 2.5, F + 0.58), (0.9, 4.1, 1.15))
    # the vault door in the back wall: a round steel door with its bars, hinges and wheel, standing ajar
    vy = id_ / 2 - 0.08
    m.cyl("t_iron", (0, vy, F + 2.6), 2.1, 0.12, sides=28, rot=RX(90))
    m.cyl("g_gold", (0, vy - 0.12, F + 2.6), 1.7, 0.22, sides=28, rot=RX(90))
    m.cyl("t_iron", (0, vy - 0.34, F + 2.6), 1.55, 0.05, sides=28, rot=RX(90))
    for k in range(6):
        a_ = math.pi * k / 3
        m.beam("g_gold", (0, vy - 0.42, F + 2.6), (math.cos(a_) * 0.6, vy - 0.42, F + 2.6 + math.sin(a_) * 0.6), 0.06, 0.06)
    m.cyl("g_gold", (0, vy - 0.42, F + 2.6), 0.16, 0.1, sides=12, rot=RX(90))
    # standing desks for writing out slips, benches, potted palms, a rope line and chandeliers
    for x in (-4.0, 4.0):
        m.box("t_plaster", (x, -2.0, F + 1.1), (2.6, 1.0, 0.08))
        m.box("t_wood_old", (x, -2.0, F + 0.55), (2.2, 0.6, 1.05))
        m.cyl("g_black", (x - 0.6, -2.0, F + 1.14), 0.05, 0.07, sides=8)
        m.box("t_white", (x + 0.3, -1.9, F + 1.145), (0.22, 0.3, 0.01))
    for sx in (-1, 1):
        m.box("t_wood_old", (sx * (iw / 2 - 0.6), -5.0, F + 0.45), (0.5, 3.4, 0.08))
        for dy in (-1.5, 1.5):
            m.box("t_wood_old", (sx * (iw / 2 - 0.6), -5.0 + dy, F + 0.22), (0.45, 0.08, 0.44))
        for y in (-8.5, 7.5):
            m.cyl("c_concrete", (sx * (iw / 2 - 1.0), y, F), 0.35, 0.6, sides=12, r1=0.42)
            bush(m, sx * (iw / 2 - 1.0), y, F + 0.6, 0.6)
    for k in range(6):
        x = -5.0 + k * 2.0
        m.cyl("g_gold", (x, cy - 1.8, F), 0.16, 0.06, sides=10)
        m.cyl("g_gold", (x, cy - 1.8, F), 0.035, 0.95, sides=8)
        if k < 5:
            m.beam("t_red", (x, cy - 1.8, F + 0.85), (x + 2.0, cy - 1.8, F + 0.85), 0.05, 0.05)
    m.box("t_red", (0, -id_ / 2 + 3.5, F + 0.025), (2.6, 6.5, 0.01))
    for x, y in ((-4.0, -4.0), (4.0, -4.0), (-4.0, 2.5), (4.0, 2.5)):
        m.box("g_gold", (x, y, top - 1.2), (0.03, 0.03, 2.4))
        for k in range(8):                                                # a ring of glass globes
            a_ = 2 * math.pi * k / 8
            m.cyl("lamp_glass", (x + math.cos(a_) * 0.55, y + math.sin(a_) * 0.55, top - 2.55), 0.11, 0.24, sides=8)
        m.cyl("g_gold", (x, y, top - 2.45), 0.62, 0.06, sides=16)
    for a0, a1, n_ in ((-w / 2 + 3, -3, 2), (3, w / 2 - 3, 2)):          # the lower front windows, seen from inside
        for i in range(n_):
            x = a0 + (a1 - a0) * (i + 0.5) / n_
            m.box("t_pane", (x, -id_ / 2 + 0.02, 5.5), (1.8, 0.06, 3.4))
            m.box("t_trim", (x, -id_ / 2 + 0.1, 5.5 - 1.78), (2.1, 0.24, 0.1))
    for sx in (-1, 1):
        for i in range(4):
            y = -d / 2 + 3 + (d - 6) * (i + 0.5) / 4
            m.box("t_pane", (sx * (iw / 2 - 0.02), y, 5.5), (0.06, 1.8, 3.4))
            m.box("t_trim", (sx * (iw / 2 - 0.1), y, 5.5 - 1.78), (0.24, 2.1, 0.1))
    LAMPS["LM_Bank"] = [(-4.0, -3.0, 6.3), (4.0, -3.0, 6.3), (0.0, 4.0, 6.3)]
    LAMPS["LM_Bank:floor"] = F
    for x in (-w / 2 + 2, w / 2 - 2):                                     # bronze lamp standards
        m.cyl("t_iron", (x, -d / 2 - 5.8, 0), 0.12, 4.0, sides=8)
        m.cyl("lamp_glass", (x, -d / 2 - 5.8, 4.0), 0.3, 0.7, sides=8)
    return w, d + 6, h + 3.5


@landmark("LM_DeptStore", "Department Store")
def dept_store(m):
    w, d, h = 50.0, 40.0, 24.0
    m.box("c_fac_tile", (0, 0, h / 2), (w, d, h))
    m.box("c_concrete", (0, 0, 2.6), (w + 0.4, d + 0.4, 5.2))
    for s in (-1, 1):                                                     # big display windows on the two streets
        for k in range(7):
            x = -w / 2 + 3.6 + k * (w - 7.2) / 6
            m.box("t_glass", (x, -d / 2 - 0.22, 2.4), (5.4, 0.06, 3.6))
            m.box("t_iron", (x, -d / 2 - 0.26, 0.5), (5.6, 0.1, 0.6))
            m.box(("t_red", "t_green")[k % 2], (x, -d / 2 - 1.2, 4.6), (5.6, 2.2, 0.08), rot=(math.radians(16), 0, 0))
        for k in range(5):
            y = -d / 2 + 4 + k * (d - 8) / 4
            m.box("t_glass", (s * (w / 2 + 0.22), y, 2.4), (0.06, 5.0, 3.6))
    for k in range(4):                                                    # stone string courses between floors
        m.box("c_concrete", (0, 0, 8.5 + k * 4.2), (w + 0.25, d + 0.25, 0.3))
    for s in (-1, 1):                                                     # corner pilasters
        for t in (-1, 1):
            m.box("c_concrete", (s * (w / 2 - 0.4), t * (d / 2 - 0.4), h / 2), (1.2, 1.2, h))
    m.box("c_concrete", (0, 0, h + 0.5), (w + 1.0, d + 1.0, 1.0))         # deep cornice
    m.box("c_roof", (0, 0, h + 1.1), (w - 1, d - 1, 0.4))
    m.box("c_fac_glass", (0, -d / 2 - 0.4, h / 2 + 2), (10.0, 1.2, h - 2))  # glass stair tower over the corner door
    m.box("t_glass", (0, -d / 2 - 1.2, 2.6), (6.0, 0.06, 4.4))
    m.box("c_concrete", (0, -d / 2 - 2.2, 5.3), (11.0, 4.0, 0.4))         # canopy
    for x in (-4.5, 4.5):
        m.cyl("t_iron", (x, -d / 2 - 3.9, 0), 0.12, 5.1, sides=8)
    m.box("t_red", (0, -d / 2 - 1.05, h - 1.5), (9.0, 0.1, 2.0))          # red name panel high on the tower
    text(m, "HARTWELL", 0, -d / 2 - 1.1, h - 1.5, 1.1, "t_white")
    clock(m, "LM_DeptStore", (0, -d / 2 - 1.05, h - 5.0), '-y', 1.4)
    rooftop(m, w, d, h + 1.3, 3)
    forecourt(m, w, -d / 2 - 2.2, benches=2, planters=6)
    m.box("t_iron", (12, 6, h + 3.0), (8, 6, 4.0))                        # rooftop plant and a flag
    m.cyl("t_iron", (-18, -14, h + 1), 0.08, 9.0, sides=6)
    m.box("t_blue", (-17.1, -14, h + 8.6), (1.8, 0.04, 1.1))
    return w, d + 4, h + 10


@landmark("LM_Aquarium", "City Aquarium")
def aquarium(m):
    w, d = 52.0, 42.0
    m.box("c_concrete", (0, 0, 0.4), (w, d, 0.8))
    rings = []                                                            # a long curved shell roof like a wave
    for k in range(14):
        t = k / 13
        rings.append(t)
    for k in range(13):
        y0, y1 = -d / 2 + 2 + (d - 4) * k / 13, -d / 2 + 2 + (d - 4) * (k + 1) / 13
        h0 = 9 + 6 * math.sin(math.pi * k / 13)
        h1 = 9 + 6 * math.sin(math.pi * (k + 1) / 13)
        pts = [(-w / 2 + 3, 0.8), (w / 2 - 3, 0.8), (w / 2 - 3, 0.8 + (h0 + h1) / 2 * 0.55)]
        pts += [(w / 2 - 3 - (w - 6) * q / 10, 0.8 + (h0 + h1) / 2 * (0.55 + 0.45 * math.sin(math.pi * q / 10))) for q in range(1, 10)]
        pts += [(-w / 2 + 3, 0.8 + (h0 + h1) / 2 * 0.55)]
        m.prism("c_fac_glass" if k % 3 else "t_white", pts, 'y', y0, y1)
    m.box("c_concrete", (0, -d / 2 + 1.4, 6.5), (w - 4, 1.0, 11.4))         # concrete front frame
    for k in range(13):                                                   # vertical fins over the upper wall
        m.box("t_white", (-w / 2 + 3 + k * (w - 6) / 12, -d / 2 + 0.75, 9.6), (0.35, 0.5, 5.0))
    forecourt(m, w, -d / 2 - 0.5, benches=3, planters=6)
    m.box("t_glass", (0, -d / 2 + 0.85, 4.0), (w - 14, 0.1, 6.0))
    for k in range(9):
        x = -w / 2 + 7 + k * (w - 14) / 8
        m.box("t_white", (x, -d / 2 + 0.8, 4.0), (0.25, 0.2, 6.0))
    m.box("t_white", (0, -d / 2 - 2.5, 5.0), (16.0, 6.0, 0.35))           # entrance canopy
    for x in (-7, 7):
        m.cyl("t_white", (x, -d / 2 - 5.0, 0.8), 0.18, 4.2, sides=10)
    m.box("t_blue", (0, -d / 2 + 0.55, 8.4), (16.0, 0.3, 1.8))            # blue name band
    text(m, "AQUARIUM", 0, -d / 2 + 0.4, 8.4, 1.1, "t_white")
    # outdoor seal pool and a whale tail sculpture by the door
    m.cyl("c_concrete", (-15, -d / 2 - 8, 0), 6.0, 1.0, sides=28)
    m.cyl("t_water", (-15, -d / 2 - 8, 0.85), 5.6, 0.1, sides=28)
    for k in range(6):
        a = k * 1.05
        m.box("t_beachrock", (-15 + math.cos(a) * 3.2, -d / 2 - 8 + math.sin(a) * 2.5, 1.0), (1.4, 1.0, 0.9), rot=(0, 0, a))
    m.cyl("c_concrete", (15, -d / 2 - 8, 0), 1.6, 0.8, sides=14)
    m.beam("t_iron", (15, -d / 2 - 8, 0.8), (15, -d / 2 - 7.6, 4.0), 0.5, 0.35)
    for sgn in (-1, 1):
        m.prism("t_iron", [(15, 3.8), (15 + sgn * 2.4, 4.8), (15 + sgn * 2.6, 4.0)][::sgn], 'y', -d / 2 - 7.8, -d / 2 - 7.4)
    return w, d + 14, 16.0


@landmark("LM_TVTower", "TV Tower")
def tv_tower(m):
    H = 150.0
    m.cyl("c_concrete", (0, 0, 0), 12.0, 1.0, sides=24)                  # podium
    m.cyl("c_fac_glass", (0, 0, 1.0), 10.5, 6.0, sides=24)                # ticket hall
    m.cyl("c_concrete", (0, 0, 7.0), 11.0, 0.6, sides=24)
    m.cyl("c_concrete", (0, 0, 7.6), 4.2, H * 0.62, sides=20, r1=2.6)     # tapering shaft
    for k in range(3):                                                    # three slim buttress legs
        a = 2 * math.pi * k / 3
        m.beam("c_concrete", (math.cos(a) * 9, math.sin(a) * 9, 7.6), (math.cos(a) * 3.2, math.sin(a) * 3.2, 40), 1.4, 0.9)
    z = 7.6 + H * 0.62
    rings = [(Vector((0, 0, z - 6)), 2.7), (Vector((0, 0, z - 2)), 8.0), (Vector((0, 0, z + 2)), 11.0),
             (Vector((0, 0, z + 6)), 11.0), (Vector((0, 0, z + 9)), 8.5), (Vector((0, 0, z + 11)), 2.5)]
    m.lathe("c_concrete", rings, sides=28, tip=False)                     # the pod
    m.cyl("c_fac_glass", (0, 0, z + 2.2), 11.05, 3.6, sides=28)           # observation deck glazing
    m.cyl("t_red", (0, 0, z + 6.6), 9.6, 0.5, sides=28)                   # revolving restaurant band
    m.cyl("c_concrete", (0, 0, z + 11), 2.0, 14.0, sides=12, r1=1.2)
    m.cyl("t_white", (0, 0, z + 25), 0.8, 18.0, sides=8, r1=0.12)         # antenna mast, banded red and white
    for k in range(4):
        m.cyl("t_red", (0, 0, z + 26 + k * 4.2), 0.72 - k * 0.14, 1.6, sides=8, r1=0.64 - k * 0.14)
    m.cyl("t_red", (0, 0, z + 43), 0.25, 0.5, sides=8)
    return 24.0, 24.0, z + 44


@landmark("LM_Skyscraper", "Liberty Tower")
def skyscraper(m):
    w, H = 30.0, 160.0
    m.box("c_concrete", (0, 0, 4.0), (w + 6, w + 6, 8.0))                 # base with a lobby
    m.box("t_glass", (0, -(w + 6) / 2 - 0.05, 3.6), (w - 2, 0.1, 6.2))
    for k in range(9):
        m.box("c_concrete", (-w / 2 + 1 + k * (w - 2) / 8, -(w + 6) / 2 - 0.12, 3.6), (0.5, 0.25, 6.2))
    tiers = [(w, 70.0), (w - 6, 40.0), (w - 12, 25.0), (w - 18, 15.0)]   # stepped-back art deco tiers
    z = 8.0
    for k, (tw, th) in enumerate(tiers):
        m.box("c_fac_concrete" if k % 2 == 0 else "c_fac_tile", (0, 0, z + th / 2), (tw, tw, th))
        for s in (-1, 1):                                                 # vertical piers up each face
            for q in range(int(tw // 3) + 1):
                a = -tw / 2 + q * tw / int(tw // 3)
                m.box("t_stone", (a, s * (tw / 2 + 0.15), z + th / 2), (0.45, 0.3, th))
                m.box("t_stone", (s * (tw / 2 + 0.15), a, z + th / 2), (0.3, 0.45, th))
        m.box("t_stone", (0, 0, z + th - 0.3), (tw + 0.9, tw + 0.9, 0.6))
        z += th
    m.cyl("t_stone", (0, 0, z), 5.0, 6.0, sides=8, r1=3.8)               # crown
    for k in range(8):
        a = 2 * math.pi * k / 8
        m.box("g_gold", (math.cos(a) * 4.6, math.sin(a) * 4.6, z + 3.0), (0.25, 1.6, 4.0), rot=(0, 0, a))
    m.cyl("t_iron", (0, 0, z + 6.0), 3.6, 14.0, sides=8, r1=0.6)          # steel spire
    m.cyl("t_iron", (0, 0, z + 20.0), 0.4, 14.0, sides=6, r1=0.05)
    m.cyl("t_red", (0, 0, z + 33.6), 0.2, 0.4, sides=6)
    return w + 6, w + 6, z + 34


@landmark("LM_ConcertHall", "Concert Hall")
def concert_hall(m):
    w, d = 50.0, 46.0
    m.box("c_pave", (0, 0, 0.3), (w + 2, d + 2, 0.6))
    # a stack of curved, leaning shells clad in steel, with a glass foyer between
    shells = [(-12, -4, 18, 16, 0.25), (8, 2, 22, 20, -0.2), (-2, 12, 16, 14, 0.12)]
    for cx, cy, rw, hh, lean in shells:
        rings = []
        for k in range(9):
            t = k / 8
            rr = rw / 2 * math.sqrt(max(0.0, 1 - (t * 0.92) ** 2))
            rings.append((Vector((cx + lean * hh * t, cy, 0.6 + hh * t)), rr))
        m.lathe("c_concrete", rings, sides=22, tip=False)
        m.cyl("t_trim", (cx, cy, 0.6), rw / 2 + 0.3, 0.5, sides=22)
    for cx, cy, rw, hh, lean in shells:                                   # standing-seam ribs on each shell
        for k in range(10):
            a = 2 * math.pi * k / 10
            pts = []
            for q in range(8):
                t = q / 8
                rr = rw / 2 * math.sqrt(max(0.0, 1 - (t * 0.92) ** 2)) * 1.01
                pts.append(Vector((cx + lean * hh * t + math.cos(a) * rr, cy + math.sin(a) * rr, 0.6 + hh * t)))
            for p_, q_ in zip(pts, pts[1:]):
                m.beam("t_trim", p_, q_, 0.16)
    m.box("c_fac_glass", (0, -d / 2 + 8, 5.0), (40.0, 10.0, 9.0))         # glass foyer
    m.box("t_white", (0, -d / 2 + 8, 9.7), (42.0, 11.0, 0.5))
    m.box("t_white", (0, -d / 2 + 1.5, 5.6), (30.0, 3.0, 0.3))            # entrance canopy
    steps(m, 28.0, -d / 2 + 0.2, 3, rise=0.2, run=0.5)
    for k in range(5):
        door(m, -8 + k * 4, -d / 2 + 3.0, 2.2, 3.0, mat="t_glass", frame="t_iron")
    for k in range(6):                                                    # banner poles with long banners
        x = -20 + k * 8
        m.cyl("t_iron", (x, -d / 2 - 2.0, 0.6), 0.1, 9.0, sides=8)
        m.box(("t_red", "t_blue", "g_gold")[k % 3], (x + 0.7, -d / 2 - 2.0, 6.8), (1.2, 0.04, 4.2))
    return w, d + 4, 24.0


@landmark("LM_Observatory", "Observatory")
def observatory(m):
    w, d, h = 30.0, 22.0, 9.0
    shell(m, w, d, h, wall="t_plaster")
    windows(m, 'y', -d / 2, -w / 2 + 2, w / 2 - 2, 1.8, 8.0, 7, 1, 1.6, 2.8, arch=True)
    for s in (-1, 1):
        windows(m, 'x', s * w / 2, -d / 2 + 2, d / 2 - 2, 1.8, 8.0, 4, 1, 1.6, 2.8, arch=True)
    door(m, 0, -d / 2 - 0.3, 2.4, 3.4)
    portico(m, 10.0, -d / 2 - 3.0, 0.9, 6.0, 4, r=0.4, depth=3.0)
    steps(m, 9.0, -d / 2 - 4.4, 4)
    # the main telescope dome on a drum, with its shutter slit open
    top = dome(m, (0, 2.0, h + 0.7), 7.2, h=6.8, mat="t_white", sides=28, drum=3.2, lantern=False)
    m.box("g_black", (0, 2.0 - 3.0, h + 0.7 + 3.2 + 4.0), (1.8, 6.5, 6.0), rot=(math.radians(-35), 0, 0))
    m.beam("t_iron", (0, 2.0, h + 6), (0, -3.5, h + 12.0), 0.9)          # the telescope tube peeking out
    for s in (-1, 1):                                                     # two small side domes
        dome(m, (s * 11.5, 4.0, h + 0.7), 2.6, h=2.4, mat="t_roof_green", sides=18, drum=1.2, lantern=False)
    forecourt(m, w, -d / 2 - 4.4, benches=2, planters=4)
    m.cyl("t_iron", (-12, -d / 2 - 6, 0), 0.08, 6.0, sides=6)             # a sundial and weather mast out front
    m.cyl("t_stone", (8, -d / 2 - 6, 0), 1.2, 1.0, sides=16)
    m.prism("g_gold", [(8, 1.0), (8.9, 1.0), (8, 1.8)], 'y', -d / 2 - 6.04, -d / 2 - 5.96)
    return w, d + 8, top


@landmark("LM_ParkingGarage", "City Parking Garage")
def parking_garage(m):
    w, d, lv = 50.0, 40.0, 6
    for k in range(lv + 1):                                               # open decks with parapets
        z = k * 3.2
        m.box("c_concrete", (0, 0, z + 0.15), (w, d, 0.3))
        if k:
            for s in (-1, 1):
                m.box("c_concrete", (0, s * (d / 2 - 0.15), z + 0.75), (w, 0.3, 0.9))
                m.box("c_concrete", (s * (w / 2 - 0.15), 0, z + 0.75), (0.3, d, 0.9))
                m.box("t_green" if k % 2 else "t_white", (0, s * (d / 2 + 0.02), z + 1.05), (w, 0.04, 0.12))
    for i in range(6):
        for j in range(5):
            m.box("c_concrete", (-w / 2 + 1 + i * (w - 2) / 5, -d / 2 + 1 + j * (d - 2) / 4, lv * 1.6), (0.7, 0.7, lv * 3.2))
    m.box("c_concrete", (w / 2 - 5, d / 2 - 5, (lv * 3.2 + 4) / 2), (7.0, 7.0, lv * 3.2 + 4))      # stair and lift core
    m.box("t_glass", (w / 2 - 5, d / 2 - 8.55, (lv * 3.2 + 4) / 2), (4.0, 0.1, lv * 3.2 + 2))
    for k in range(lv):                                                   # the ramp
        z = k * 3.2
        m.box("c_patch", (-w / 2 + 6, 0, z + 1.75), (8.0, 20.0, 0.3), rot=(math.radians(9), 0, 0))
    m.box("t_blue", (0, -d / 2 - 0.3, 2.3), (10.0, 0.2, 1.7))             # blue sign over the entrance
    text(m, "PARKING", 0, -d / 2 - 0.44, 2.3, 1.0, "t_white")
    m.box("t_blue", (w / 2 - 5, -d / 2 - 0.2, 19.0), (5.0, 0.2, 6.0))       # tall P panel on the corner
    text(m, "P", w / 2 - 5, -d / 2 - 0.34, 19.0, 4.2, "t_white")
    m.box("t_red", (-10, -d / 2 - 2, 1.0), (4.0, 0.12, 0.12))              # barrier arm and booth
    m.box("c_fac_glass", (-14, -d / 2 - 2, 1.3), (2.0, 2.0, 2.6))
    for k in range(7):                                                    # parked cars on the top deck, as low boxes
        x = -w / 2 + 6 + k * 6
        m.box(("t_red", "t_blue", "t_white", "t_green", "t_iron")[k % 5], (x, -8, lv * 3.2 + 0.95), (2.0, 4.4, 1.0))
        m.box("t_glass", (x, -8.3, lv * 3.2 + 1.7), (1.8, 2.2, 0.6))
    return w, d + 4, lv * 3.2 + 4


@landmark("LM_FerrisWheel", "City Wheel")
def ferris_wheel(m):
    R, hub = 22.0, 25.0
    m.box("c_pave", (0, 0, 0.2), (40.0, 30.0, 0.4))
    for s in (-1, 1):                                                     # A-frame legs
        for t in (-1, 1):
            m.beam("t_white", (t * 11, s * 4.0, 0.4), (0, s * 1.6, hub), 0.9)
    m.cyl("t_white", (0, -2.2, hub), 1.4, 4.4, sides=16, rot=RX(90) @ Matrix.Translation((0, 0, -2.2)) @ Matrix.Translation((0, 0, 0)))
    n = 24
    for s in (-1.1, 1.1):
        pts = [Vector((math.cos(2 * math.pi * k / 48) * R, s, hub + math.sin(2 * math.pi * k / 48) * R)) for k in range(49)]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_white", p, q, 0.35)
        for k in range(n):
            a = 2 * math.pi * k / n
            m.beam("t_white", (0, s, hub), (math.cos(a) * R, s, hub + math.sin(a) * R), 0.14)
    for k in range(n // 2):                                               # gondolas hang under the rim
        a = 2 * math.pi * k / (n // 2)
        x, z = math.cos(a) * R, hub + math.sin(a) * R
        m.beam("t_iron", (x, 0, z), (x, 0, z - 1.6), 0.08)
        col = ("t_red", "t_blue", "g_gold", "t_green")[k % 4]
        m.cyl(col, (x, 0, z - 3.6), 1.15, 2.2, sides=10, rot=Matrix())
        m.cyl("t_glass", (x, 0, z - 3.1), 1.18, 1.0, sides=10)
        m.cyl(col, (x, 0, z - 1.4), 1.25, 0.5, sides=10, r1=0.3)
    m.box("c_fac_glass", (0, -10, 1.8), (10.0, 4.0, 3.2))                 # ticket booth and queue rails
    m.box("t_red", (0, -10, 3.6), (10.6, 4.6, 0.4))
    for k in range(5):
        m.box("t_iron", (-4 + k * 2, -13.5, 1.2), (0.06, 4.0, 0.06))
    return 40.0, 30.0, hub + R + 1.5


@landmark("LM_SportsCenter", "Sports Center")
def sports_center(m):
    """2 x 2 blocks: an indoor arena, an outdoor running track around a football pitch, and tennis courts."""
    m.box("c_pave", (0, 0, 0.15), (126.0, 126.0, 0.3))
    # arena: oval drum with a shallow domed roof, on the north half
    ax, ay = -22.0, 30.0
    rings = [(Vector((ax, ay, 0.3)), 1.0)]
    m.cyl("c_fac_concrete", (ax, ay, 0.3), 30.0, 14.0, sides=36)
    for k in range(18):                                                   # vertical fins round the drum
        a = 2 * math.pi * k / 18
        m.box("t_white", (ax + math.cos(a) * 30.3, ay + math.sin(a) * 30.3, 7.3), (0.6, 1.2, 14.0), rot=(0, 0, a))
    for k in range(18):
        a = 2 * math.pi * (k + 0.5) / 18
        m.box("t_glass", (ax + math.cos(a) * 30.05, ay + math.sin(a) * 30.05, 3.0), (0.1, 6.0, 4.0), rot=(0, 0, a))
    dome(m, (ax, ay, 14.3), 30.0, h=7.0, mat="t_white", sides=36, lantern=False)
    m.box("t_white", (ax, ay - 32.0, 5.0), (16.0, 6.0, 0.4))              # entrance canopy
    m.box("t_blue", (ax, ay - 35.05, 6.2), (16.0, 0.12, 1.8))
    text(m, "SPORTS CENTER", ax, ay - 35.12, 6.2, 0.9, "t_white")
    for x in (-7.5, 7.5):
        m.cyl("t_white", (ax + x, ay - 34.6, 0.3), 0.2, 4.7, sides=10)
    # outdoor track and pitch on the south-east
    tx, ty = 22.0, -26.0
    def oval(mat, a, b, z, th):
        for k in range(40):
            t0, t1 = 2 * math.pi * k / 40, 2 * math.pi * (k + 1) / 40
            p = [(tx + math.cos(t) * a, ty + math.sin(t) * b) for t in (t0, t1)]
            m.poly(mat, [(tx, ty, z), (p[0][0], p[0][1], z), (p[1][0], p[1][1], z)])
    oval("t_red", 40.0, 30.0, 0.32, 0.0)
    m.box("t_green", (tx, ty, 0.34), (60.0, 38.0, 0.02))                   # pitch (green paint over the track)
    for k in range(6):                                                    # pitch stripes and lines
        m.box("g_leaf", (tx - 25 + k * 10, ty, 0.36), (5.0, 38.0, 0.01))
    m.box("t_white", (tx, ty, 0.37), (0.15, 38.0, 0.01))
    for s in (-1, 1):
        m.box("t_white", (tx + s * 28, ty, 1.5), (0.12, 7.0, 0.12))       # goals
        for q in (-1, 1):
            m.box("t_white", (tx + s * 28, ty + q * 3.5, 0.9), (0.12, 0.12, 2.4))
    for s in (-1, 1):                                                     # stands along both sides
        for k in range(8):
            m.box("c_concrete", (tx, ty + s * (32.5 + k * 0.8), 0.6 + k * 0.45), (56.0, 0.8, 0.45))
        m.box("t_white", (tx, ty + s * 36.5, 6.0), (56.0, 3.0, 0.3), rot=(s * math.radians(-8), 0, 0))
    for (x, y) in ((tx - 40, ty - 32), (tx + 40, ty - 32), (tx - 40, ty + 32), (tx + 40, ty + 32)):
        m.cyl("t_iron", (x, y, 0.3), 0.4, 26.0, sides=8, r1=0.25)         # floodlight masts
        m.box("t_white", (x, y, 26.5), (3.6, 0.8, 2.0))
    # tennis courts on the south-west
    for k in range(3):
        cx, cy = -46.0 + k * 0.0, -14.0 - k * 20.0
        m.box("t_blue", (cx, cy, 0.33), (24.0, 11.0, 0.02))
        m.box("t_green", (cx, cy, 0.32), (32.0, 18.0, 0.02))
        m.box("t_white", (cx, cy, 1.0), (0.05, 11.0, 0.9))               # net
        for s in (-1, 1):
            m.box("t_white", (cx + s * 11.9, cy, 0.35), (0.08, 11.0, 0.01))
            m.box("t_iron", (cx, cy + s * 9.0, 2.0), (32.0, 0.05, 3.6))    # fence
    return 126.0, 126.0, 21.5


@landmark("LM_Zoo", "City Zoo")
def zoo(m):
    """2 x 2 blocks: an arched gate, paths and five enclosures (savanna, elephants, a big-cat moat, a bird house, a
    penguin pool), with keeper sheds."""
    m.box("g_soil", (0, 0, 0.15), (126.0, 126.0, 0.3))
    m.box("c_pave", (0, -40.0, 0.32), (8.0, 46.0, 0.06))                  # main walk from the gate
    m.box("c_pave", (0, -10.0, 0.32), (110.0, 8.0, 0.06))                 # cross walk
    m.cyl("c_pave", (0, -10.0, 0.3), 10.0, 0.1, sides=24)                 # plaza with a fountain
    m.cyl("t_stone", (0, -10.0, 0.4), 4.0, 0.8, sides=20)
    m.cyl("t_water", (0, -10.0, 1.1), 3.6, 0.1, sides=20)
    # the gate: two stone piers, an iron arch with a sign board, ticket booths
    for s in (-1, 1):
        m.box("t_stone", (s * 6.0, -62.0, 4.0), (2.6, 2.6, 8.0))
        m.cyl("t_stone", (s * 6.0, -62.0, 8.0), 1.6, 1.0, sides=12, r1=0.3)
        m.box("t_brick", (s * 16.0, -62.0, 2.0), (12.0, 2.0, 4.0))     # perimeter wall
        m.box("t_brick", (s * 42.0, -62.0, 2.0), (36.0, 1.0, 4.0))
        m.box("t_wood", (s * 11.0, -61.0, 1.8), (3.4, 3.0, 3.0))           # ticket booths
        m.box("t_roof_green", (s * 11.0, -61.0, 3.6), (4.0, 3.6, 0.5))
    pts = [Vector((math.cos(math.pi * k / 16) * 6.0, -62.0, 8.0 + math.sin(math.pi * k / 16) * 3.5)) for k in range(17)]
    for p, q in zip(pts, pts[1:]):
        m.beam("t_iron", p, q, 0.3)
    m.box("t_green", (0, -62.3, 10.2), (8.4, 0.12, 2.0))
    text(m, "CITY ZOO", 0, -62.38, 10.2, 1.2, "g_gold")
    for k in range(15):                                                   # wall piers with stone caps and posters
        for sgn in (-1, 1):
            x = sgn * (10.5 + k * 3.6)
            if abs(x) > 61:
                continue
            m.box("t_brick", (x, -62.25, 2.2), (0.7, 0.5, 4.4))
            m.box("t_trim", (x, -62.25, 4.5), (0.9, 0.7, 0.2))
        if k % 3 == 1:
            for sgn in (-1, 1):
                m.box(("g_orange", "t_blue", "t_green")[k % 3], (sgn * (12.3 + k * 3.6), -62.56, 2.2), (2.0, 0.05, 2.6))
                m.box("t_trim", (sgn * (12.3 + k * 3.6), -62.54, 2.2), (2.2, 0.04, 2.8))
    m.box("t_trim", (0, -62.0, 4.1), (126.0, 1.2, 0.2))
    for s in (-1, 1):                                                      # side walls of the zoo
        m.box("t_brick", (s * 62.0, 0, 1.5), (1.0, 126.0, 3.0))
    m.box("t_brick", (0, 62.0, 1.5), (126.0, 1.0, 3.0))
    def fence(cx, cy, w, d, mat="t_wood"):
        for s in (-1, 1):
            m.box(mat, (cx, cy + s * d / 2, 1.2), (w, 0.15, 0.12))
            m.box(mat, (cx + s * w / 2, cy, 1.2), (0.15, d, 0.12))
            m.box(mat, (cx, cy + s * d / 2, 0.7), (w, 0.15, 0.12))
            m.box(mat, (cx + s * w / 2, cy, 0.7), (0.15, d, 0.12))
        for k in range(int(w / 3) + 1):
            for s in (-1, 1):
                m.box(mat, (cx - w / 2 + k * w / int(w / 3), cy + s * d / 2, 0.8), (0.2, 0.2, 1.6))
        for k in range(int(d / 3) + 1):
            for s in (-1, 1):
                m.box(mat, (cx + s * w / 2, cy - d / 2 + k * d / int(d / 3), 0.8), (0.2, 0.2, 1.6))
    # savanna (north-west): dry grass, a waterhole, rocks and acacia-like trees
    fence(-32, 30, 48, 40)
    m.box("t_dunegrass", (-32, 30, 0.34), (47.0, 39.0, 0.04))
    m.cyl("t_water", (-38, 36, 0.36), 5.0, 0.06, sides=20)
    for k, (x, y) in enumerate(((-46, 18), (-20, 40), (-28, 22))):
        m.cyl("t_wood_old", (x, y, 0.3), 0.3, 4.0, sides=8, r1=0.2)
        m.cyl("g_leaf", (x, y, 4.0), 3.2, 1.2, sides=12, r1=2.6)
    for k in range(5):
        m.box("t_beachrock", (-18 + k * 1.6, 18 + (k % 2), 0.8), (2.0, 1.6, 1.4), rot=(0, 0, k))
    # elephants (north-east): big sand yard, a pool and a barn
    fence(32, 30, 48, 40, mat="t_iron")
    m.box("g_tan", (32, 30, 0.34), (47.0, 39.0, 0.04))
    m.cyl("t_water", (24, 24, 0.36), 6.0, 0.06, sides=20)
    m.box("t_wood_old", (46, 42, 3.5), (14.0, 10.0, 7.0))
    m.prism("t_roof_brown", [(39, 7.0), (53, 7.0), (46, 10.0)], 'y', 37, 47)
    # big cats (south-west): a rocky island behind a moat and glass
    m.cyl("t_water", (-34, -36, 0.33), 14.0, 0.05, sides=28)
    m.cyl("t_beachrock", (-34, -36, 0.3), 10.0, 3.5, sides=14, r1=6.0)
    m.cyl("g_leaf", (-34, -36, 3.8), 5.0, 0.8, sides=12, r1=3.0)
    m.box("t_glass", (-34, -51, 1.4), (20.0, 0.1, 2.2))
    # bird house (south-east): a big domed aviary of iron mesh
    m.cyl("c_concrete", (34, -36, 0.3), 13.0, 0.6, sides=28)
    for k in range(12):
        a = 2 * math.pi * k / 12
        pts = [Vector((34 + math.cos(a) * 13 * math.cos(t), -36 + math.sin(a) * 13 * math.cos(t), 0.9 + 12 * math.sin(t))) for t in [math.pi / 2 * q / 8 for q in range(9)]]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_iron", p, q, 0.16)
    for k in range(4):
        z = 0.9 + 12 * math.sin(math.pi / 2 * (k + 1) / 5)
        rr = 13 * math.cos(math.pi / 2 * (k + 1) / 5)
        pts = [Vector((34 + math.cos(2 * math.pi * q / 24) * rr, -36 + math.sin(2 * math.pi * q / 24) * rr, z)) for q in range(25)]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_iron", p, q, 0.12)
    for k in range(5):
        m.cyl("g_leaf", (34 + math.cos(k * 1.3) * 6, -36 + math.sin(k * 1.3) * 6, 0.9), 2.0, 5.0, sides=10, r1=0.6)
    # penguin pool by the plaza
    m.cyl("t_white", (16, -24, 0.3), 6.5, 1.2, sides=24)
    m.cyl("t_water", (16, -24, 1.35), 6.0, 0.08, sides=24)
    m.cyl("t_snow", (19, -26, 1.4), 2.0, 1.2, sides=10, r1=0.8)
    # keeper sheds and benches
    for x in (-8, 8):
        m.box("t_wood", (x, 48, 2.0), (6.0, 5.0, 4.0))
        m.prism("t_roof_red", [(x - 3.3, 4.0), (x + 3.3, 4.0), (x, 5.8)], 'y', 45.4, 50.6)
    for k in range(8):
        x = -40 + k * 11.4
        m.box("t_wood", (x, -15.0, 0.75), (2.0, 0.5, 0.1))
        m.box("t_iron", (x, -15.0, 0.4), (1.8, 0.4, 0.7))
    return 126.0, 126.0, 13.0


# ------------------------------------------------------------------ second set
@landmark("LM_GlassTower", "Harbor Point Tower")
def glass_tower(m):
    w, H = 28.0, 118.0
    m.box("c_concrete", (0, 0, 3.5), (w + 4, w + 4, 7.0))
    m.box("t_glass", (0, -(w + 4) / 2 - 0.05, 3.3), (w, 0.1, 5.6))
    for k in range(10):
        m.box("t_iron", (-w / 2 + k * w / 9, -(w + 4) / 2 - 0.12, 3.3), (0.3, 0.2, 5.6))
    # a glass shaft with chamfered corners and a slanted crown
    cut = 4.0
    pts = [(-w / 2 + cut, -w / 2), (w / 2 - cut, -w / 2), (w / 2, -w / 2 + cut), (w / 2, w / 2 - cut),
           (w / 2 - cut, w / 2), (-w / 2 + cut, w / 2), (-w / 2, w / 2 - cut), (-w / 2, -w / 2 + cut)]
    def ring(z):
        return [m.bm.verts.new((x, y, z)) for x, y in pts]
    lo, hi = ring(7.0), ring(H)
    faces = []
    for i in range(8):
        j = (i + 1) % 8
        faces.append(m.bm.faces.new([lo[i], lo[j], hi[j], hi[i]]))
    m._tag(faces, "c_fac_glass")
    for k in range(int((H - 7) / 3.4)):                                   # floor lines
        z = 7.0 + (k + 1) * 3.4
        for i in range(8):
            a_, b_ = pts[i], pts[(i + 1) % 8]
            m.beam("t_iron", (a_[0], a_[1], z), (b_[0], b_[1], z), 0.12)
    for x, y in pts:                                                      # corner mullions
        m.beam("t_white", (x, y, 7.0), (x, y, H + 8.0 * (0.5 + y / w)), 0.35)
    # slanted glass crown rising toward the back
    top = [m.bm.verts.new((x, y, H + 8.0 * (0.5 + y / w))) for x, y in pts]
    hi2 = ring(H)
    faces = []
    for i in range(8):
        j = (i + 1) % 8
        faces.append(m.bm.faces.new([hi2[i], hi2[j], top[j], top[i]]))
    faces.append(m.bm.faces.new(top[::-1]))
    m._tag(faces, "t_glass")
    m.cyl("t_iron", (0, 6, H + 8.0), 0.3, 12.0, sides=6, r1=0.05)
    return w + 4, w + 4, H + 20


@landmark("LM_ApartmentTowers", "Riverside Apartments")
def apartment_towers(m):
    for k, (x, H) in enumerate(((-12.0, 64.0), (12.0, 76.0))):
        w, d = 18.0, 22.0
        m.box("c_fac_brick" if k == 0 else "c_fac_tile", (x, 0, H / 2), (w, d, H))
        m.box("c_concrete", (x, 0, 2.2), (w + 0.4, d + 0.4, 4.4))
        for f in range(2, int(H / 3.4)):                                  # balconies on the front, every floor
            z = f * 3.4 - 0.1
            for b in (-1, 1):
                m.box("c_concrete", (x + b * 4.5, -d / 2 - 0.8, z), (4.0, 1.6, 0.2))
                m.box("t_iron", (x + b * 4.5, -d / 2 - 1.58, z + 0.55), (4.0, 0.04, 0.9))
                m.box("t_iron", (x + b * 4.5 - 2.0, -d / 2 - 0.8, z + 0.55), (0.04, 1.6, 0.9))
                m.box("t_iron", (x + b * 4.5 + 2.0, -d / 2 - 0.8, z + 0.55), (0.04, 1.6, 0.9))
        m.box("c_concrete", (x, 0, H + 0.4), (w + 0.4, d + 0.4, 0.8))
        rooftop(m, w, d, H + 0.8, 5 + k)
        m.cyl("t_wood_old", (x - 4, 5, H + 4.0), 1.8, 3.0, sides=14)       # water tank on legs
        m.cyl("t_roof_slate", (x - 4, 5, H + 7.0), 1.95, 1.2, sides=14, r1=0.05)
        for sx in (-1, 1):
            for sy in (-1, 1):
                m.beam("t_iron", (x - 4 + sx * 1.2, 5 + sy * 1.2, H + 0.8), (x - 4 + sx * 1.2, 5 + sy * 1.2, H + 4.0), 0.14)
        m.box("t_green", (x, -d / 2 - 2.0, 3.6), (5.0, 4.0, 0.12))         # entrance canopy
        door(m, x, -d / 2, 2.2, 2.6, mat="t_glass", frame="t_iron")
    forecourt(m, 46.0, -12.0, benches=2, planters=6)
    return 46.0, 34.0, 84.0


@landmark("LM_HotelTower", "Crown Hotel")
def hotel_tower(m):
    w, d, H = 34.0, 20.0, 72.0
    m.box("c_concrete", (0, 0, 4.0), (w + 10, d + 8, 8.0))                 # podium with the lobby
    m.box("t_glass", (0, -(d + 8) / 2 - 0.05, 3.6), (w + 6, 0.1, 6.4))
    m.box("c_fac_concrete", (0, 0, 8.0 + (H - 8) / 2), (w, d, H - 8))
    for k in range(8):                                                    # vertical stone ribs on the slab
        m.box("t_plaster", (-w / 2 + 1 + k * (w - 2) / 7, -d / 2 - 0.25, 8.0 + (H - 8) / 2), (0.8, 0.5, H - 8))
    m.box("t_plaster", (0, 0, H + 2.0), (w + 1, d + 1, 4.0))               # crown storey
    for k in range(9):
        m.box("t_glass", (-w / 2 + 2 + k * (w - 4) / 8, -d / 2 - 0.52, H + 2.0), (2.2, 0.06, 2.6))
    text(m, "CROWN HOTEL", 0, -d / 2 - 0.3, H + 5.3, 2.2, "t_red", depth=0.3)     # roof-edge letters on a frame
    m.box("t_iron", (0, -d / 2 - 0.1, H + 4.15), (24.0, 0.15, 0.15))
    for k in range(9):
        m.beam("t_iron", (-11.5 + k * 2.9, -d / 2 - 0.1, H + 4.0), (-11.5 + k * 2.9, -d / 2 + 1.6, H + 6.2), 0.08)
    for k in range(11):                                                   # podium pilasters and a revolving door
        m.box("t_plaster", (-(w + 6) / 2 + k * (w + 6) / 10, -(d + 8) / 2 - 0.2, 4.0), (0.8, 0.4, 8.0))
    m.box("t_plaster", (0, 0, 7.7), (w + 10.6, d + 8.6, 0.6))
    m.cyl("t_glass", (0, -(d + 8) / 2 - 0.3, 0), 1.6, 3.0, sides=14)
    m.cyl("g_gold", (0, -(d + 8) / 2 - 0.3, 3.0), 1.75, 0.3, sides=14)
    m.box("g_gold", (0, -(d + 8) / 2 - 5.0, 6.2), (16.0, 10.0, 0.5))       # gilded porte-cochere canopy
    for x in (-7.5, 7.5):
        for y in (-(d + 8) / 2 - 1.0, -(d + 8) / 2 - 9.0):
            m.cyl("g_gold", (x, y, 0), 0.25, 6.0, sides=10)
    for x in (-3, 3):                                                     # doorman's red carpet and planters
        m.box("t_stone", (x * 3.6, -(d + 8) / 2 - 10.5, 0.45), (1.2, 1.2, 0.9))
        bush(m, x * 3.6, -(d + 8) / 2 - 10.5, 0.85, 0.7)
    m.box("t_red", (0, -(d + 8) / 2 - 5.0, 0.05), (2.4, 10.0, 0.04))
    rooftop(m, w, d, H + 4.0, 9)
    m.cyl("t_iron", (0, 0, H + 4.0), 0.12, 10.0, sides=6)
    m.box("t_blue", (0.9, 0, H + 12.6), (1.8, 0.04, 1.2))
    return w + 10, d + 22, H + 14


@landmark("LM_Cinema", "Majestic Cinema")
def cinema(m):
    w, d, h = 26.0, 40.0, 14.0
    LD, LH, T = 12.0, 4.6, 0.4                         # the lobby: depth behind the front, height, wall thickness
    y0 = -d / 2                                        # the front wall line
    doors = [(-4.5 + k * 3, 2.2, 2.9) for k in range(4)]
    m.box("t_brick", (0, (y0 + LD + d / 2) / 2, h / 2), (w, d - LD, h))     # the auditorium block
    for sx in (-1, 1):                                                    # lobby side walls
        m.box("t_brick", (sx * (w / 2 - T / 2), y0 + LD / 2, h / 2), (T, LD, h))
    front_band(m, "t_brick", w - 2 * T, y0 + T / 2, 0.0, h, T, doors)
    m.box("t_brick", (0, y0 + LD / 2, (LH + h) / 2 + 0.2), (w - 2 * T, LD - T, h - LH - 0.4))   # above the lobby
    m.box("c_concrete", (0, 0, h + 0.3), (w + 0.6, d + 0.6, 0.6))
    m.box("t_plaster", (0, -d / 2 - 0.4, 9.0), (w + 0.4, 0.8, 10.0))       # art deco front
    for k in range(5):
        m.box("t_trim", (-8 + k * 4, -d / 2 - 0.85, 10.5), (0.6, 0.3, 7.0))
    # the vertical blade sign and the marquee
    m.box("t_red", (0, -d / 2 - 2.0, 15.0), (1.0, 3.0, 12.0))
    m.box("t_red", (0, -d / 2 - 3.52, 15.0), (2.2, 0.1, 12.0))             # blade sign face with the name down it
    text(m, "MAJESTIC", 0, -d / 2 - 3.57, 15.0, 1.05, "lamp_bulb", vertical=True)
    m.cyl("g_gold", (0, -d / 2 - 2.0, 21.0), 1.0, 1.6, sides=10, r1=0.1)
    m.box("t_white", (0, -d / 2 - 3.0, 5.0), (20.0, 6.0, 1.6))
    for k in range(40):                                                   # bulb rows along the marquee
        m.box("lamp_bulb", (-9.8 + k * 0.5, -d / 2 - 6.03, 5.6), (0.14, 0.05, 0.14))
        m.box("lamp_bulb", (-9.8 + k * 0.5, -d / 2 - 6.03, 4.4), (0.14, 0.05, 0.14))
    m.box("g_black", (0, -d / 2 - 6.05, 5.0), (18.0, 0.04, 0.9))            # letter board
    text(m, "NOW SHOWING", 0, -d / 2 - 6.07, 5.0, 0.56, "t_white", depth=0.04)
    for x, dw, dh in doors:                                               # gold door frames, glass transoms over them
        m.box("g_gold", (x, y0 - 0.06, dh + 0.1), (dw + 0.3, 0.16, 0.2))
        for sx in (-1, 1):
            m.box("g_gold", (x + sx * (dw / 2 + 0.08), y0 - 0.06, dh / 2), (0.16, 0.14, dh))
        m.box("t_glass", (x, y0 - 0.02, dh + 0.55), (dw, 0.05, 0.7))
        for sx in (-1, 1):                                                 # glass leaves standing open inward
            lx = x + sx * (dw / 2 - 0.03)
            m.box("t_glass", (lx, y0 + T + 0.55, dh / 2), (0.04, 1.0, dh - 0.1))
            m.box("g_gold", (lx, y0 + T + 0.55, 0.06), (0.06, 1.05, 0.12))
            m.box("g_gold", (lx, y0 + T + 0.55, dh - 0.06), (0.06, 1.05, 0.12))
            m.box("g_gold", (lx, y0 + T + 1.02, dh / 2), (0.06, 0.08, dh))
    # ---- the lobby inside (B674 landmark interiors): red carpet, a candy counter, posters, the doors to the screen
    iw = w - 2 * T
    ly0, ly1 = y0 + T, y0 + LD
    lc = (ly0 + ly1) / 2
    m.box("t_red", (0, lc, 0.03), (iw, LD - T, 0.04))
    for k in range(5):                                                    # a border pattern in the carpet
        m.box("g_orange", (0, ly0 + 1.0 + k * (LD - T - 2.0) / 4, 0.052), (iw - 2.0, 0.12, 0.005))
    m.box("t_plaster_rose", (0, lc, LH + 0.05), (iw, LD - T, 0.1))       # ceiling
    for sx in (-1, 1):
        m.box("t_plaster_rose", (sx * (iw / 2 - 0.02), lc, LH / 2), (0.03, LD - T, LH))
        m.box("t_wood_old", (sx * (iw / 2 - 0.05), lc, 0.5), (0.06, LD - T, 1.0))
        for k in range(3):                                                # lit poster cases on the side walls
            y = ly0 + 2.0 + k * 3.2
            m.box("g_gold", (sx * (iw / 2 - 0.08), y, 2.0), (0.08, 1.4, 2.0))
            m.box(("t_blue", "t_green", "g_orange", "t_red")[(k + (sx > 0)) % 4], (sx * (iw / 2 - 0.13), y, 2.0), (0.02, 1.15, 1.75))
            m.box("lamp_bulb", (sx * (iw / 2 - 0.15), y, 3.12), (0.06, 0.8, 0.06))
    front_band(m, "t_plaster_rose", iw, ly1 - 0.02, 0.0, LH, 0.03, [])
    for x in (-6.0, 6.0):                                                 # padded doors to the auditorium
        m.box("g_gold", (x, ly1 - 0.06, 1.35), (2.7, 0.08, 2.7))
        for sx in (-1, 1):
            m.box("t_red", (x + sx * 0.62, ly1 - 0.1, 1.3), (1.18, 0.06, 2.5))
            m.cyl("g_gold", (x + sx * 0.12, ly1 - 0.14, 1.2), 0.04, 0.5, sides=6)
        m.box("t_white", (x, ly1 - 0.08, 2.95), (1.4, 0.03, 0.3))
        text(m, "SCREEN " + ("A" if x < 0 else "B"), x, ly1 - 0.12, 2.95, 0.18, "g_black", depth=0.02)
    # the candy counter between the screen doors: a glass case of sweets and the popcorn machine
    cy = ly1 - 2.2
    m.box("t_red", (0, cy, 0.5), (5.0, 0.8, 1.0))
    m.box("g_gold", (0, cy - 0.41, 0.5), (5.0, 0.02, 0.06))
    m.box("t_glass", (0, cy, 1.25), (4.8, 0.7, 0.5))
    for k in range(12):
        m.box(("t_red", "g_orange", "t_blue", "t_green", "t_white")[k % 5], (-2.1 + k * 0.38, cy, 1.07), (0.26, 0.4, 0.12))
    m.box("t_red", (-1.9, cy, 1.85), (0.7, 0.55, 0.15))
    m.box("t_glass", (-1.9, cy, 2.25), (0.66, 0.52, 0.7))
    m.lathe("t_white", [(Vector((-1.9, cy, 1.95)), 0.24), (Vector((-1.9, cy, 2.15)), 0.26), (Vector((-1.9, cy, 2.25)), 0.12)], sides=9, jitter=0.15)
    m.box("t_red", (-1.9, cy, 2.65), (0.72, 0.58, 0.1))
    m.box("t_white", (0, ly1 - 0.08, 3.7), (5.4, 0.04, 0.8))             # the price board over the counter
    text(m, "CANDY  POPCORN", 0, ly1 - 0.12, 3.7, 0.34, "t_red", depth=0.02)
    # velvet ropes, benches, and a chandelier of bulbs in the middle
    for k in range(5):
        x = -4.0 + k * 2.0
        m.cyl("g_gold", (x, cy - 2.4, 0), 0.15, 0.05, sides=10)
        m.cyl("g_gold", (x, cy - 2.4, 0), 0.035, 0.95, sides=8)
        if k < 4:
            m.beam("t_red", (x, cy - 2.4, 0.85), (x + 2.0, cy - 2.4, 0.85), 0.05, 0.05)
    for sx in (-1, 1):
        m.box("t_red", (sx * (iw / 2 - 0.6), ly0 + 1.8, 0.42), (0.6, 2.4, 0.18))
        m.box("t_wood_old", (sx * (iw / 2 - 0.6), ly0 + 1.8, 0.17), (0.5, 2.3, 0.34))
    m.cyl("g_gold", (0, lc - 1.0, LH - 0.5), 1.1, 0.12, sides=16)
    m.box("g_gold", (0, lc - 1.0, LH - 0.2), (0.04, 0.04, 0.6))
    for k in range(12):
        a_ = 2 * math.pi * k / 12
        m.box("lamp_bulb", (math.cos(a_) * 1.05, lc - 1.0 + math.sin(a_) * 1.05, LH - 0.58), (0.1, 0.1, 0.1))
    LAMPS["LM_Cinema"] = [(0.0, lc - 1.0, LH - 0.8), (0.0, cy - 0.6, LH - 0.6)]
    LAMPS["LM_Cinema:floor"] = 0.0
    for x in (-11, -8.5, 8.5, 11):                                         # poster frames outside
        m.box("g_gold", (x, -d / 2 - 0.85, 2.4), (1.6, 0.1, 2.4))
        m.box(("t_blue", "t_red", "t_green", "g_orange")[int(x) % 4], (x, -d / 2 - 0.92, 2.4), (1.3, 0.05, 2.0))
    m.box("c_fac_glass", (-10, -d / 2 - 3.0, 1.4), (2.2, 2.2, 2.8))         # ticket kiosk
    forecourt(m, w, -d / 2 - 6.2, lamps=True, benches=0, planters=4)
    rooftop(m, w, d, h + 0.6, 11)
    return w, d + 14, 21.0


@landmark("LM_IceRink", "City Ice Rink")
def ice_rink(m):
    w, d = 56.0, 44.0
    m.box("c_pave", (0, 0, 0.1), (w, d, 0.2))
    m.box("t_snow", (0, 2.0, 0.24), (34.0, 20.0, 0.06))                    # the ice
    for s in (-1, 1):                                                     # rounded ends of the ice
        m.cyl("t_snow", (s * 17.0, 2.0, 0.2), 10.0, 0.1, sides=24)
    m.box("t_white", (0, 2.0 - 10.2, 0.75), (34.0, 0.25, 1.1))             # dasher boards
    m.box("t_white", (0, 2.0 + 10.2, 0.75), (34.0, 0.25, 1.1))
    for k in range(16):
        a = math.pi / 2 + math.pi * k / 15
        for s in (-1, 1):
            m.box("t_white", (s * (17.0 - math.cos(a) * 10.2 * s * s) if False else s * (17.0 + 10.2 * abs(math.cos(a))), 2.0 + 10.2 * math.sin(a), 0.75), (0.25, 2.1, 1.1), rot=(0, 0, a))
    m.box("t_red", (0, 2.0, 0.28), (0.4, 20.0, 0.01))
    m.cyl("t_blue", (0, 2.0, 0.28), 3.0, 0.01, sides=24)
    # a light steel roof on columns, open sides, and a warm hut
    for i in range(5):
        for s in (-1, 1):
            m.cyl("t_iron", (-24 + i * 12, s * 14.0 + 2.0, 0.2), 0.3, 9.0, sides=8)
    for i in range(5):
        x = -24 + i * 12
        pts = [Vector((x, 2.0 + 14.0 * math.cos(t), 9.2 + 3.0 * math.sin(t))) for t in [math.pi * q / 10 for q in range(11)]]
        for p_, q_ in zip(pts, pts[1:]):
            m.beam("t_iron", p_, q_, 0.35)
    for k in range(10):
        t0, t1 = math.pi * k / 10, math.pi * (k + 1) / 10
        y0, z0 = 2.0 + 14.0 * math.cos(t0), 9.2 + 3.0 * math.sin(t0)
        y1, z1 = 2.0 + 14.0 * math.cos(t1), 9.2 + 3.0 * math.sin(t1)
        m.poly("t_corr", [(-25, y0, z0 + 0.2), (25, y0, z0 + 0.2), (25, y1, z1 + 0.2), (-25, y1, z1 + 0.2)])
        m.poly("t_corr", [(-25, y1, z1 + 0.19), (25, y1, z1 + 0.19), (25, y0, z0 + 0.19), (-25, y0, z0 + 0.19)])
    m.box("t_blue", (0, -22.0, 7.4), (18.0, 0.15, 1.8))                    # name board hung from the roof edge
    text(m, "ICE RINK", 0, -22.1, 7.4, 1.1, "t_white")
    for x in (-8.5, 8.5):
        m.cyl("t_iron", (x, -22.0, 0.2), 0.12, 8.2, sides=8)
    m.box("t_wood", (0, -16.5, 2.0), (16.0, 6.0, 4.0))                     # skate hire hut
    m.prism("t_roof_red", [(-8.5, 4.0), (8.5, 4.0), (0, 6.0)], 'y', -19.8, -13.2)
    for k in range(4):
        m.box("t_glass", (-6 + k * 4, -19.55, 2.2), (2.4, 0.06, 1.6))
    for k in range(6):                                                    # string lights across the front
        m.box("lamp_bulb", (-25 + k * 10, -12.0, 6.0), (0.25, 0.25, 0.25))
    return w, d, 13.0


@landmark("LM_CityPool", "City Pool")
def city_pool(m):
    w, d = 56.0, 50.0
    m.box("c_pave", (0, 0, 0.1), (w, d, 0.2))
    m.box("t_white", (0, 4.0, 0.25), (27.0, 14.0, 0.1))                   # coping round the main pool
    m.box("t_water", (0, 4.0, 0.31), (25.0, 12.5, 0.02))
    for k in range(1, 6):                                                 # lane ropes
        m.box(("t_red", "t_blue")[k % 2], (0, 4.0 - 6.25 + k * 2.08, 0.34), (25.0, 0.08, 0.04))
    m.box("t_white", (-17, 4.0, 0.25), (6.0, 8.0, 0.1))                    # kiddie pool
    m.box("t_water", (-17, 4.0, 0.31), (5.2, 7.2, 0.02))
    m.box("t_iron", (13.0, 9.0, 2.8), (0.2, 2.4, 0.08))                    # diving board tower
    for y in (8.0, 10.0):
        m.cyl("t_iron", (14.0, y, 0.2), 0.1, 3.0, sides=6)
    m.box("t_blue", (12.2, 9.0, 3.0), (3.0, 0.6, 0.1))
    for k in range(12):                                                   # loungers and umbrellas
        x, y = -22 + (k % 6) * 8.6, -10.0 - (k // 6) * 4.0
        m.box("t_white", (x, y, 0.5), (0.7, 1.9, 0.1), rot=(math.radians(8), 0, 0))
        if k % 2 == 0:
            m.cyl("t_iron", (x + 1.2, y, 0.2), 0.04, 2.4, sides=6)
            m.cyl(("t_red", "t_blue", "g_gold")[k % 3], (x + 1.2, y, 2.4), 1.4, 0.5, sides=10, r1=0.05)
    m.box("t_plaster", (0, d / 2 - 4.0, 2.5), (40.0, 7.0, 5.0))            # changing rooms and a snack bar
    m.box("c_roof", (0, d / 2 - 4.0, 5.2), (41.0, 8.0, 0.4))
    for k in range(8):
        m.box("t_blue" if k % 2 else "t_white", (-17.5 + k * 5, d / 2 - 7.55, 2.0), (2.0, 0.06, 2.6))
    for s in (-1, 1):                                                     # chain-link fence round the lot
        m.box("t_iron", (0, s * (d / 2 - 0.2), 1.0), (w, 0.04, 2.0))
        m.box("t_iron", (s * (w / 2 - 0.2), 0, 1.0), (0.04, d, 2.0))
    m.box("t_blue", (0, -d / 2 - 0.3, 3.2), (9.0, 0.12, 1.4))               # gate sign
    text(m, "CITY POOL", 0, -d / 2 - 0.38, 3.2, 0.76, "t_white")
    for x in (-4.6, 4.6):
        m.cyl("t_iron", (x, -d / 2 - 0.3, 0.2), 0.1, 3.0, sides=8)
    return w, d, 6.0


@landmark("LM_Carousel", "Carousel Plaza")
def carousel(m):
    w = 40.0
    m.cyl("c_pave", (0, 0, 0), 19.0, 0.2, sides=36)
    m.cyl("t_wood", (0, 0, 0.2), 8.0, 0.6, sides=24)                       # the turntable
    m.cyl("g_gold", (0, 0, 0.2), 8.1, 0.15, sides=24)
    m.cyl("t_white", (0, 0, 0.8), 1.6, 4.2, sides=16)                      # centre pole housing with mirrors
    m.cyl("t_glass", (0, 0, 1.4), 1.62, 2.2, sides=16)
    m.cyl("t_red", (0, 0, 5.0), 8.6, 1.0, sides=24)                        # the rounding board
    m.cyl("g_gold", (0, 0, 4.9), 8.7, 0.2, sides=24)
    m.cyl("t_white", (0, 0, 6.0), 8.7, 2.4, sides=24, r1=1.0)              # striped tent roof
    for k in range(12):
        a = 2 * math.pi * k / 12
        m.beam("t_red", (math.cos(a) * 8.6, math.sin(a) * 8.6, 6.0), (math.cos(a) * 1.0, math.sin(a) * 1.0, 8.4), 0.5, 0.06)
    m.cyl("g_gold", (0, 0, 8.4), 0.3, 1.4, sides=8, r1=0.05)
    for k in range(24):                                                   # bulbs round the rounding board
        a = 2 * math.pi * k / 24
        m.box("lamp_bulb", (math.cos(a) * 8.65, math.sin(a) * 8.65, 5.5), (0.15, 0.15, 0.15))
    for ring_r, n, off in ((6.6, 12, 0.0), (4.6, 9, 0.3)):                 # carousel horses on brass poles
        for k in range(n):
            a = 2 * math.pi * k / n + off
            x, y = math.cos(a) * ring_r, math.sin(a) * ring_r
            m.cyl("g_gold", (x, y, 0.8), 0.04, 4.2, sides=6)
            z = 1.6 + 0.35 * math.sin(k * 1.7)
            col = ("t_white", "g_tan", "t_white", "g_black")[k % 4]
            body = Vector((x, y, z))
            t = Vector((-math.sin(a), math.cos(a), 0))                    # horses face round the ring
            m.beam(col, body - t * 0.55, body + t * 0.55, 0.42, 0.34)
            m.beam(col, body + t * 0.45 + Vector((0, 0, 0.1)), body + t * 0.75 + Vector((0, 0, 0.55)), 0.2, 0.18)
            m.beam(col, body + t * 0.75 + Vector((0, 0, 0.55)), body + t * 1.0 + Vector((0, 0, 0.45)), 0.18, 0.16)
            for q in (-0.38, 0.38):
                m.beam(col, body + t * q - Vector((0, 0, 0.1)), body + t * (q * 1.4) - Vector((0, 0, 0.7)), 0.08)
            m.box("t_red", (x, y, z + 0.2), (0.3, 0.3, 0.06))
    for k in range(10):                                                   # benches, lamps and planters round the plaza
        a = 2 * math.pi * k / 10
        x, y = math.cos(a) * 15.5, math.sin(a) * 15.5
        if k % 2:
            m.box("t_wood", (x, y, 0.45), (1.8, 0.45, 0.06), rot=(0, 0, a + math.pi / 2))
        else:
            m.cyl("t_iron", (x, y, 0.2), 0.1, 4.0, sides=8)
            m.cyl("lamp_glass", (x, y, 4.2), 0.22, 0.55, sides=8, r1=0.28)
    for k in range(6):
        a = 2 * math.pi * (k + 0.25) / 6
        m.cyl("t_stone", (math.cos(a) * 12.0, math.sin(a) * 12.0, 0.2), 1.4, 0.7, sides=14)
        bush(m, math.cos(a) * 12.0, math.sin(a) * 12.0, 0.85, 1.2)
    text(m, "CAROUSEL", 0, -8.72, 5.5, 0.5, "g_gold", depth=0.1)
    m.box("t_red", (12.0, -14.0, 1.4), (2.6, 2.0, 2.8))                    # ticket booth
    m.prism("t_white", [(10.5, 2.8), (13.5, 2.8), (12.0, 3.8)], 'y', -15.2, -12.8)
    return w, w, 10.0


@landmark("LM_HorsePlaza", "Horse and Rider Plaza")
def horse_plaza(m):
    w = 44.0
    m.box("c_pave", (0, 0, 0.1), (w, w, 0.2))
    m.box("t_cobble", (0, 0, 0.22), (30.0, 30.0, 0.04))
    for k in range(3):                                                    # stepped granite plinth
        s_ = 12.0 - k * 2.6
        m.box("t_stone", (0, 0, 0.25 + k * 0.5 + 0.25), (s_, s_, 0.5))
    m.box("t_plaster", (0, 0, 1.75 + 2.0), (5.0, 7.0, 4.0))                # pedestal
    m.box("t_trim", (0, 0, 5.85), (5.6, 7.6, 0.3))
    m.box("t_trim", (0, 0, 1.9), (5.6, 7.6, 0.3))
    m.box("g_gold", (0, -3.53, 3.6), (3.4, 0.05, 1.0))                     # bronze plaque
    text(m, "FOR EVERY HORSE", 0, -3.57, 3.75, 0.2, "g_black", depth=0.03)
    text(m, "AND RIDER", 0, -3.57, 3.4, 0.2, "g_black", depth=0.03)
    for sx in (-1, 1):                                                    # four lamp standards and benches
        for sy in (-1, 1):
            m.cyl("t_iron", (sx * 9.0, sy * 9.0, 0.24), 0.12, 4.6, sides=8)
            for q in (-0.6, 0.6):
                m.cyl("lamp_glass", (sx * 9.0 + q, sy * 9.0, 4.4), 0.2, 0.5, sides=8, r1=0.26)
            m.box("t_iron", (sx * 9.0, sy * 9.0, 4.35), (1.4, 0.1, 0.1))
            m.box("t_wood", (sx * 13.0, sy * 6.0, 0.7), (0.45, 1.8, 0.06))
    for k in range(4):                                                    # clipped hedges round the plaza
        a = math.pi / 2 * k
        m.box("g_leaf", (math.cos(a) * 17.5, math.sin(a) * 17.5, 0.75), (abs(math.sin(a)) * 24 + 1.2, abs(math.cos(a)) * 24 + 1.2, 1.1))
    def statue():
        import bpy as _b
        src = os.path.join("/tmp/ph_goods", "horse_statue_01", "horse_statue_01.gltf")
        if not os.path.exists(src):
            print("NOTE no horse_statue_01 source, plaza built without the statue")
            return []
        before = set(_b.data.objects)
        _b.ops.import_scene.gltf(filepath=src)
        new = [o for o in _b.data.objects if o not in before and o.type == 'MESH']
        _b.ops.object.select_all(action='DESELECT')
        for o in new:
            o.select_set(True)
        _b.context.view_layer.objects.active = new[0]
        if len(new) > 1:
            _b.ops.object.join()
        o = _b.context.view_layer.objects.active
        _b.ops.object.transform_apply(location=True, rotation=True, scale=True)
        lo = [min(v.co[i] for v in o.data.vertices) for i in range(3)]
        hi = [max(v.co[i] for v in o.data.vertices) for i in range(3)]
        sc = 5.2 / (hi[2] - lo[2])
        for v in o.data.vertices:                                         # 5.2 m tall, standing on the pedestal
            v.co.x = (v.co.x - (lo[0] + hi[0]) / 2) * sc
            v.co.y = (v.co.y - (lo[1] + hi[1]) / 2) * sc
            v.co.z = (v.co.z - lo[2]) * sc + 6.0
        o.data.materials.clear()
        o.data.materials.append(_b.data.materials.get("statue") or _b.data.materials.new("statue"))
        if o.data.shape_keys:
            o.shape_key_clear()
        n = len(o.data.polygons)
        if n > 6000:
            mod = o.modifiers.new("dec", 'DECIMATE')
            mod.ratio = 6000 / n
            _b.ops.object.modifier_apply(modifier="dec")
        o.name = "LM_HorsePlaza_Statue"
        return [o]
    return w, w, 11.2, statue


# ------------------------------------------------------------------ main
def main():
    out = {}
    path = os.path.join(DATA, "landmarks.json")
    if os.path.exists(path):
        out = {e["m"]: e for e in json.load(open(path)).get("landmarks", [])}
    for name, (title, f) in LANDMARKS.items():
        if WANT and name not in WANT:
            continue
        clear()
        m = Mesh(name)
        _box = m.box
        def box(mat, c, sz, rot=(0, 0, 0), _box=_box):
            # Unity stills (run 51465766631): big panes of the plain dark t_glass read as flat black slabs, so any
            # pane over 3 m uses the city's glass facade (sky reflections and mullions) instead
            if mat == "t_glass" and max(sz) > 3.0:
                mat = "c_fac_glass"
            _box(mat, c, sz, rot)
        m.box = box
        res = f(m)
        w, d, h = res[:3]
        ob = m.finish()
        fix_clocks(ob)
        export([ob] + list(res[3]() if len(res) > 3 else []), name)
        out[name] = {"m": name, "title": title, "w": round(w, 1), "d": round(d, 1), "h": round(h, 1),
                     "door": [0.0, round(d / 2, 1)], "blocks": 4 if w > 60 else 1}
        if name in LAMPS:
            # Blender (x, y, z above the hall floor) -> Unity local (-x, floor + z, -y), with intensity and range
            fl = LAMPS[name + ":floor"] if name + ":floor" in LAMPS else 0.9
            # flat (x, y, z, intensity, range, x, y, z, ...): Unity's JsonUtility cannot read nested arrays
            out[name].pop("lamps", None)
            out[name]["lampsFlat"] = [v for x, y, z in LAMPS[name] for v in (round(-x, 2), round(fl + z, 2), round(-y, 2), 2.8, 14.0)]
        print("LANDMARK", name, title, "footprint", round(w, 1), "x", round(d, 1), "height", round(h, 1))
    json.dump({"note": "City landmarks from Tools/world/build_landmarks.py. Unity local: x, z footprint w x d centred on the"
                       " origin at the paving top; door at +z (front); blocks 4 = a 2 x 2 group (126 m).",
               "landmarks": sorted(out.values(), key=lambda e: e["m"])}, open(path, "w"), indent=1)


main()
