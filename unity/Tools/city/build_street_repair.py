"""The street repairs at some of the city's curbs (B2395): an open manhole behind a yellow guard, a heap of dug earth, a road plate, a
wheelbarrow and pipes, between two striped barricades with a ROAD WORK sign, and a row of cones along the lane. CityCrew's two workers stand in the
middle of it; the shovel one of them leans on is a part of its own.

    python3 -I unity/Tools/city/build_street_repair.py [texture size] [samples]        (Blender's bpy module; about a minute)

Writes unity/Assets/CityLife/Art/Street_Repair.fbx (Repair, Repair_Far, and Repair_Shovel: its blade's tip at the origin, upright) and
Street_Repair_col.jpg. +z is the way the traffic beside it goes, +x the curb; 2 m wide and 11.2 m long, on y = 0. CARRY_OUT=dir writes a trial copy.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['2048', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Street_Repair')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))
FONT = HERE + '/../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf'

ORANGE, WHITE = (0.72, 0.125, 0.012), (0.66, 0.65, 0.62)


def used(name, color, dirt=(0.16, 0.13, 0.10), low=0.25):
    """Paint or plastic that has been in the road a while: scuffed, and gray with dust near the ground."""
    k = Look(name, color)
    k.times(k.ramp(k.noise(7, detail=6), 0.35, 0.68, 0.80, 1.06))
    k.mix(k.op('MULTIPLY', k.ramp(k.y, 0.0, low, 0.55, 0.0), k.ramp(k.noise(16), 0.35, 0.65, 0.5, 1.0)), dirt)
    k.mix(k.ramp(k.noise(38, detail=3), 0.66, 0.72, 0.0, 0.5), dirt)
    return k


M['orange'] = used('orange', ORANGE).done()
M['white'] = used('white', WHITE).done()
M['yellow'] = used('yellow', (0.62, 0.34, 0.015)).done()
k = used('stripes', WHITE, low=0.05)                                    # slanted down toward the lane, 15 cm wide
k.mix(k.op('GREATER_THAN', k.op('FRACT', k.op('MULTIPLY', k.op('ADD', k.x, k.y), 3.3 / 1.0)), 0.5), ORANGE)
M['stripes'] = k.done()
M['rubber'] = plain('rubber', (0.028, 0.027, 0.026), 0.15, 200)
k = Look('steel', (0.23, 0.225, 0.22)); k.times(k.ramp(k.noise(12, detail=6), 0.3, 0.7, 0.75, 1.15)); k.mix(k.ramp(k.noise(5, detail=7), 0.50, 0.68, 0.0, 0.85), (0.17, 0.070, 0.030)); M['steel'] = k.done()
k = Look('iron', (0.060, 0.056, 0.052)); k.mix(k.ramp(k.noise(18, detail=5), 0.52, 0.7, 0.0, 0.6), (0.11, 0.06, 0.035)); M['iron'] = k.done()
M['hole'] = plain('hole', (0.004, 0.004, 0.004))
k = Look('earth', (0.155, 0.105, 0.066)); k.times(k.ramp(k.noise(28, detail=8), 0.3, 0.7, 0.55, 1.35)); k.mix(k.ramp(k.noise(60, detail=2), 0.62, 0.68, 0.0, 0.8), (0.28, 0.25, 0.21)); M['earth'] = k.done()
M['wood'] = plain('wood', (0.36, 0.22, 0.105), 0.12, 60, 0.2)
M['green'] = used('green', (0.035, 0.115, 0.060)).done()
M['clay'] = plain('clay', (0.30, 0.31, 0.32), 0.10, 50, 0.3)
M['ink'] = plain('ink', (0.012, 0.012, 0.012))


def move(parts, at, turn=0.0):
    """Turned about y (degrees, +z toward +x) and moved."""
    q = math.radians(turn)
    for o in parts:
        for v in o.data.vertices:
            x, y, z = -v.co.x, v.co.z, -v.co.y
            v.co = U(at[0] + x * math.cos(q) + z * math.sin(q), at[1] + y, at[2] - x * math.sin(q) + z * math.cos(q))
    return parts


def cone(sides=24):
    p = []; c = 0.029
    box(p, 'rubber', (0, 0.018, 0), (0.36, 0.036, 0.36), 0.010 if sides > 10 else 0, 1)
    at = lambda y: 0.128 - (0.128 - c) * (y - 0.036) / 0.674              # the cone's radius at a height
    rings = [(0.036, 0.37, 'orange'), (0.37, 0.47, 'white'), (0.47, 0.52, 'orange'), (0.52, 0.62, 'white'), (0.62, 0.71, 'orange')]
    for a, b, m in rings:
        out = 0.0015 if m == 'white' else 0
        lathe(p, m, [(at(a) + out, a), (at(b) + out, b)] + ([(c - 0.006, 0.716), (c - 0.010, 0.69)] if b > 0.7 else []), sides)
    return p


def barricade(far=False):
    """An A-frame with two striped boards on each face, 1.5 m wide, seen from both ends of the street."""
    p = []
    for s in (-1, 1):
        for y in (0.88, 0.50):
            z = s * (0.03 + (0.98 - y) * 0.25)
            box(p, 'stripes', (0, y, z), (1.52, 0.20, 0.024), 0.004 if not far else 0, 1)
        for x in (-0.66, 0.66):
            a, b = (x, 1.0, s * 0.012), (x, 0.015, s * 0.262)
            if far: tube(p, 'white', [a, b], 0.02, 4); continue
            tube(p, 'white', [a, b], 0.019, 8)
            box(p, 'rubber', (x, 0.012, s * 0.264), (0.06, 0.024, 0.07), 0.004, 1)
    if far:
        for x in (-0.5, 0.5): box(p, 'iron', (x, 1.025, 0), (0.08, 0.07, 0.08)); box(p, 'yellow', (x, 1.10, 0), (0.085, 0.08, 0.085))
    else:
        for x in (-0.66, 0.66): tube(p, 'steel', [(x, 0.42, -0.155), (x, 0.42, 0.155)], 0.006, 6)
        for x in (-0.5, 0.5):                                              # amber flashers on top
            lathe_at(p, 'iron', (x, 0.99, 0), [(0, 0), (0.045, 0), (0.045, 0.07), (0, 0.07)], 12)
            lathe_at(p, 'yellow', (x, 1.06, 0), [(0, 0), (0.05, 0), (0.052, 0.05), (0.035, 0.085), (0, 0.095)], 14)
    return p


def lathe_at(to, m, at, prof, sides):
    new = []; lathe(new, m, prof, sides); to += move(new, at)


def words(to, text, size, at, m):
    """Painted letters read by who drives up from behind (-z), 1.5 mm proud of the sign."""
    c = bpy.data.curves.new('words', 'FONT'); c.body = text; c.size = size; c.align_x = 'CENTER'; c.align_y = 'CENTER'; c.resolution_u = 2; c.space_line = 0.82
    c.font = bpy.data.fonts.load(FONT)
    o = bpy.data.objects.new('words', c); sc.collection.objects.link(o)
    me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); bpy.data.objects.remove(o)
    for v in me.vertices: v.co = U(at[0] + v.co.x, at[1] + v.co.y, at[2])        # from behind, +x is on the reader's right
    bm = bmesh.new(); bm.from_mesh(me)
    for f in bm.faces:
        f.normal_update()
        if f.normal.y < 0: f.normal_flip()                               # toward -z
    add(bm, m, to, 40, clean=False)


def plate(to, m, half, mid, z, thick, r):
    """A square stood on its corner, with round corners."""
    n = 5; out = []
    for c in range(4):
        for i in range(n):
            a = math.radians(c * 90 - 45 + 90 * i / (n - 1)); q = math.radians(c * 90)
            out.append(((half - r * 1.414) * math.cos(q) + r * math.cos(a), (half - r * 1.414) * math.sin(q) + r * math.sin(a)))
    bm = bmesh.new(); A, B = ([bm.verts.new(U(x, mid + y, z + s * thick / 2)) for x, y in out] for s in (-1, 1))
    bm.faces.new(A); bm.faces.new(B)
    for i in range(len(out)): bm.faces.new((A[i], A[(i + 1) % len(out)], B[(i + 1) % len(out)], B[i]))
    add(bm, m, to, 30)


def sign(far=False):
    p = []; y = 1.14
    plate(p, 'orange', 0.54, y, 0, 0.006, 0.04)
    if not far: plate(p, 'ink', 0.505, y, -0.0040, 0.0022, 0.035); plate(p, 'orange', 0.485, y, -0.0058, 0.0022, 0.03)
    if far: plate(p, 'ink', 0.505, y, -0.0040, 0.0022, 0.035); plate(p, 'orange', 0.485, y, -0.0058, 0.0022, 0.03)
    words(p, 'ROAD\nWORK', 0.27, (0, y, -0.0080), 'ink')
    box(p, 'steel', (0, 0.86, 0.018), (0.035, 1.40, 0.024), 0.003, 1)
    for a in (35, 145, 215, 325):
        q = math.radians(a); tube(p, 'steel', [(0, 0.20, 0.018), (0.58 * math.cos(q), 0.015, 0.018 + 0.62 * math.sin(q))], 0.013, 6)
    tube(p, 'steel', [(0, 0.15, 0.018), (0, 0.26, 0.018)], 0.028, 10)
    return p


def guard(far=False):
    """A yellow folding rail around the open manhole, its rim, its dark shaft with the ladder's top, and the cover laid beside it."""
    p = []; h = 0.52
    for x in (-h, h):
        for z in (-h, h): tube(p, 'yellow', [(x, 0.01, z), (x, 1.02, z)], 0.019, 8 if not far else 4)
    for y in (1.0, 0.56, 0.12):
        for a, b in (((-h, -h), (h, -h)), ((h, -h), (h, h)), ((h, h), (-h, h)), ((-h, h), (-h, -h))):
            tube(p, 'yellow', [(a[0], y, a[1]), (b[0], y, b[1])], 0.0155, 8 if not far else 4)
    for s in (-1, 1):
        box(p, 'orange', (0, 0.78, s * (h + 0.018)), (0.62, 0.20, 0.006), 0.002, 1)
        for x in (-0.22, 0.22): box(p, 'steel', (x, 0.935, s * (h + 0.0175)), (0.022, 0.16, 0.004), 0.001, 1)      # the straps it hangs by from the top rail
    if far: lathe(p, 'iron', [(0.30, 0.014), (0.385, 0.022), (0.40, 0.002)], 14); lathe(p, 'hole', [(0, 0.014), (0.30, 0.014)], 14); return p
    lathe(p, 'iron', [(0.30, 0.014), (0.305, 0.022), (0.385, 0.022), (0.40, 0.002)], 32)
    lathe(p, 'hole', [(0, 0.014), (0.30, 0.014)], 32)
    for x in (-0.14, 0.14): tube(p, 'steel', [(x, 0.006, 0.22), (x, 0.50, 0.24)], 0.013, 6)        # the ladder stands out of it
    for y in (0.14, 0.40): tube(p, 'steel', [(-0.14, y, 0.228), (0.14, y, 0.228)], 0.011, 6)
    return p


def cover(far=False):
    p = []
    if far: lathe(p, 'iron', [(0, 0.045), (0.33, 0.046), (0.335, 0.0)], 14); return p
    lathe(p, 'iron', [(0, 0.045), (0.06, 0.045), (0.062, 0.040), (0.285, 0.040), (0.29, 0.046), (0.33, 0.046), (0.335, 0.040), (0.335, 0.0), (0, 0.0)], 32)
    for i in range(8):
        a = math.pi * 2 * i / 8; box(p, 'iron', (0.17 * math.cos(a), 0.042, 0.17 * math.sin(a)), (0.05, 0.010, 0.05), 0.002, 1)
    return p


def heap(sides=26, rings=8, r=0.66, h=0.44, seed=5):
    """Dug earth: a low cone with a ragged foot and lumps."""
    rnd = random.Random(seed); lob = [(rnd.uniform(0.02, 0.07), rnd.uniform(0, 6.28), k) for k in (2, 3, 5, 7)]
    bm = bmesh.new(); R = []
    for j in range(rings + 1):
        t = 0.90 * j / rings; ring = []
        for i in range(sides):
            a = 2 * math.pi * i / sides; q = r * (1 + sum(w * math.sin(k * a + f) for w, f, k in lob)) * (1 - t) ** 0.85
            y = h * (1 - (1 - t) ** 1.25) * (1 + 0.10 * math.sin(3 * a + 1)) + (rnd.uniform(-0.022, 0.030) * (1 - t) if 0 < j < rings else 0)
            ring.append(bm.verts.new(U(q * math.cos(a) + 0.06 * t, y if j else -0.004, q * math.sin(a) * 0.9)))
        R.append(ring)
    for A, B in zip(R, R[1:]):
        for i in range(sides): bm.faces.new((A[i], A[(i + 1) % sides], B[(i + 1) % sides], B[i]))
    bm.faces.new(R[-1]); p = []; add(bm, 'earth', p, 80)
    if sides > 12:
        for _ in range(16):
            a, q, s = rnd.uniform(0, 6.28), rnd.uniform(0.50, 0.80), rnd.uniform(0.02, 0.05)
            box(p, 'earth', (q * math.cos(a), s * 0.35, q * math.sin(a) * 0.9), (s * 1.5, s, s * 1.2), s * 0.3, 1)
    return p


def barrow(far=False):
    """A wheelbarrow with earth in it, its wheel toward +z."""
    p = []; few = lambda a, b: b if far else a
    bm = bmesh.new(); top, bot = [], []
    for x, z in ((-0.33, -0.40), (0.33, -0.40), (0.30, 0.46), (-0.30, 0.46)): top.append((x, 0.66 - (0.02 if z > 0 else 0), z))
    for x, z in ((-0.19, -0.24), (0.19, -0.24), (0.15, 0.16), (-0.15, 0.16)): bot.append((x, 0.36, z))
    for grow, y in ((0.0, 0.0), (-0.012, 0.012)):
        T = [bm.verts.new(U(x + math.copysign(grow, x), yy, z + math.copysign(grow, z))) for x, yy, z in top]
        Bm = [bm.verts.new(U(x + math.copysign(grow, x), yy + y, z + math.copysign(grow, z))) for x, yy, z in bot]
        fs = [(T[i], T[(i + 1) % 4], Bm[(i + 1) % 4], Bm[i]) for i in range(4)] + [tuple(Bm)]
        for f in fs: bm.faces.new(f)
    mid = U(0, 0.60, 0.05)
    for i, f in enumerate(bm.faces):
        f.normal_update(); out = f.normal.dot(f.calc_center_median() - mid) > 0
        if out != (i < 5): f.normal_flip()
    add(bm, 'green', p, 40, clean=False)
    tube(p, 'green', [(x, y + 0.004, z) for x, y, z in top], 0.011, few(6, 3), True)
    e = heap(few(18, 8), few(5, 2), 0.34, 0.13, 9)[0]; e.scale = (1, 1, 1); p += move([e], (0, 0.575, 0.02))
    for s in (-1, 1):
        tube(p, 'wood', [(s * 0.055, 0.215, 0.62), (s * 0.20, 0.345, -0.20), (s * 0.27, 0.56, -0.98)], 0.019, few(8, 4))
        tube(p, 'rubber', [(s * 0.256, 0.515, -0.86), (s * 0.272, 0.565, -1.0)], 0.023, few(8, 4))
        tube(p, 'steel', [(s * 0.20, 0.35, -0.10), (s * 0.235, 0.012, -0.20), (s * 0.235, 0.012, -0.34), (s * 0.225, 0.37, -0.36)], 0.012, few(6, 3))
    R = 0.155; c = (0, R + 0.045, 0.62)
    tube(p, 'rubber', [(0, c[1] + R * math.sin(a), c[2] + R * math.cos(a)) for a in (2 * math.pi * i / few(24, 12) for i in range(few(24, 12)))], 0.045, few(8, 4), True)
    tube(p, 'green', [(-0.02, c[1], c[2]), (0.02, c[1], c[2])], R - 0.03, few(18, 8)); tube(p, 'steel', [(-0.07, c[1], c[2]), (0.07, c[1], c[2])], 0.012, few(8, 4))
    return p


def site():
    p = []
    p += move(sign(), (0.12, 0, -5.25)); p += move(barricade(), (0.0, 0, -4.45)); p += move(barricade(), (0.0, 0, 5.15))
    for z in (-3.75, -2.35, -0.95, 0.45, 1.85, 3.25, 4.45): p += move(cone(), (-0.83, 0, z), (z * 37) % 90)
    p += move(guard(), (0.28, 0, -2.75)); p += move(cover(), (0.62, 0, -1.62))
    p += move(heap(), (0.28, 0, 1.55))
    box(p, 'steel', (0.16, 0.013, 3.05), (1.20, 0.026, 1.50), 0.004, 1)               # a road plate over the trench
    p += move(barrow(), (0.10, 0.026, 3.25), 168)
    for i, (x, y) in enumerate(((0.80, 0.055), (0.915, 0.055), (0.857, 0.152))):       # pipes along the curb
        z0, z1 = 2.45 + 0.05 * i, 4.55 - 0.04 * i
        tube(p, 'clay', [(x, y, z0), (x, y, z1)], 0.054, 14); tube(p, 'hole', [(x, y, z0 - 0.002), (x, y, z1 + 0.002)], 0.044, 12)
    p += move(cone(), (0.55, 0, 4.55), 20)
    return p


def far_site():
    p = []
    p += move(sign(True), (0.12, 0, -5.25)); p += move(barricade(True), (0.0, 0, -4.45)); p += move(barricade(True), (0.0, 0, 5.15))
    for z in (-3.75, -2.35, -0.95, 0.45, 1.85, 3.25, 4.45): p += move(cone(8), (-0.83, 0, z), (z * 37) % 90)
    p += move(guard(True), (0.28, 0, -2.75)); p += move(cover(True), (0.62, 0, -1.62)); p += move(heap(12, 4), (0.28, 0, 1.55))
    box(p, 'steel', (0.16, 0.013, 3.05), (1.20, 0.026, 1.50)); p += move(barrow(True), (0.10, 0.026, 3.25), 168); p += move(cone(8), (0.55, 0, 4.55), 20)
    for i, (x, y) in enumerate(((0.80, 0.055), (0.915, 0.055), (0.857, 0.152))): tube(p, 'clay', [(x, y, 2.45 + 0.05 * i), (x, y, 4.55 - 0.04 * i)], 0.054, 6)
    return p


def shovel():
    """A round-point shovel standing on its tip, its D grip across x at 1.09 m."""
    p = []
    n = 7; bm = bmesh.new(); rows = []
    for j in range(6):
        t = j / 5; w = 0.105 * math.sqrt(max(0.02, 1 - (1 - min(1, t * 1.5)) ** 2)); y = 0.285 * t
        rows.append([bm.verts.new(U(w * (2 * i / (n - 1) - 1), y, 0.030 * (2 * i / (n - 1) - 1) ** 2 * (0.3 + t) - 0.012 * t)) for i in range(n)])
    for A, B in zip(rows, rows[1:]):
        for i in range(n - 1): bm.faces.new((A[i], A[i + 1], B[i + 1], B[i]))
    back = bmesh.ops.duplicate(bm, geom=bm.faces[:] + bm.verts[:] + bm.edges[:]); bmesh.ops.reverse_faces(bm, faces=[g for g in back['geom'] if isinstance(g, bmesh.types.BMFace)])
    add(bm, 'steel', p, 60, clean=False)
    tube(p, 'steel', [(0, 0.20, -0.006), (0, 0.44, 0)], 0.020, 10); tube(p, 'wood', [(0, 0.42, 0), (0, 0.97, 0)], 0.016, 10)
    tube(p, 'iron', [(0, 0.95, 0), (-0.045, 1.02, 0), (-0.055, 1.09, 0)], 0.010, 8); tube(p, 'iron', [(0, 0.95, 0), (0.045, 1.02, 0), (0.055, 1.09, 0)], 0.010, 8)
    tube(p, 'wood', [(-0.062, 1.09, 0), (0.062, 1.09, 0)], 0.0155, 10)
    return p


groups = {'Repair': site(), 'Repair_Far': far_site(), 'Repair_Shovel': shovel()}
exec(compile(BAKE, 'build_carry_items.py', 'exec'))
