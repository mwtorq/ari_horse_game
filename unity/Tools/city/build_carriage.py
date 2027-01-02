"""The horse-drawn carriages that wait at the curb of Central Park (B2430): an open carriage in cream paint with two tufted leather
seats facing each other, a folded hood, a driver's box, lamps, leaf springs, fenders and spoked wheels. Our own design.

    python3 -I unity/Tools/city/build_carriage.py [texture size] [samples]        (Blender's bpy module; about two minutes)

Writes unity/Assets/CityLife/Art/Carriage.fbx (Carriage, its light copy Carriage_Far, the shafts Carriage_Shafts apart, so that
they can rise and fall to the horse's harness, and the driver's Carriage_Hat) and Carriage_col.jpg. Unity's axes, meters: x across, y up, z forward; on the
ground under the middle of the carriage. The shafts' origin is their hinge, HINGE; the harness's loops take them at TUG from it.
CityCarriageBuild.cs holds the same numbers. CARRY_OUT=dir writes a trial copy. Shapes, materials and bake: build_carry_items.py.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['2048', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Carriage')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))

REAR, FRONT, TRACK = (0.50, -0.85), (0.40, 0.90), 0.72                # axle height (the wheel's radius too) and place along z
HINGE, TUG = (0.50, 1.14), (0.445, 2.21)                               # height and z; up and forward of the hinge


def paint(name, color, worn=0.10):
    k = Look(name, color)
    k.times(k.ramp(k.noise(5, detail=6), 0.35, 0.68, 1 - worn, 1.04))
    k.times(k.ramp(k.y, 0.35, 0.75, 0.80, 1.0))                        # road dust low down
    return k.done()


def leather(name, color):
    k = Look(name, color)
    k.times(k.ramp(k.noise(380, detail=1), 0.35, 0.65, 0.82, 1.12))
    k.times(k.ramp(k.noise(8, detail=6), 0.36, 0.66, 0.80, 1.16))
    return k.done()


M['cream'] = paint('cream', (0.66, 0.60, 0.48)); M['black'] = paint('black', (0.022, 0.021, 0.021), 0.2)
M['gilt'] = plain('gilt', (0.50, 0.34, 0.11), 0.10, 200, 0.2); M['seat'] = leather('seat', (0.165, 0.022, 0.024))
M['hood'] = leather('hood', (0.030, 0.027, 0.026)); M['lining'] = leather('lining', (0.150, 0.026, 0.026))
M['tire'] = plain('tire', (0.085, 0.080, 0.075), 0.2, 200, 0.25); M['iron'] = plain('iron', (0.030, 0.030, 0.032), 0.2, 200, 0.2)
M['spoke'] = paint('spoke', (0.60, 0.53, 0.40)); M['glass'] = plain('glass', (0.60, 0.55, 0.42), 0.05, 60)
M['ash'] = plain('ash', (0.022, 0.020, 0.020), 0.1, 200, 0.2); M['mat'] = plain('mat', (0.060, 0.050, 0.045), 0.3, 500)
M['rug'] = plain('rug', (0.13, 0.016, 0.02), 0.25, 300, 0.1); M['zinc'] = plain('zinc', (0.33, 0.34, 0.35), 0.1, 90, 0.2)
M['hay'] = plain('hay', (0.42, 0.33, 0.13), 0.4, 160, 0.2)


def skin(to, m, rows, closed=False, angle=50, flip=False):
    bm = bmesh.new(); R = [[bm.verts.new(U(*p)) for p in r] for r in rows]; n = len(rows[0])
    for A, B in zip(R, R[1:]):
        for i in range(n if closed else n - 1):
            vs = [A[i], A[(i + 1) % n], B[(i + 1) % n], B[i]]
            if flip: vs.reverse()
            bm.faces.new(vs)
    return add(bm, m, to, angle, clean=False)


def both(to, m, rows, angle=50):                                       # a thin sheet seen from either side
    skin(to, m, rows, angle=angle); skin(to, m, rows, angle=angle, flip=True)


def curve(pts, n):
    """n points along a smooth line through pts."""
    out = []; P = [Vector(p) for p in pts]; L = len(P) - 1
    for k in range(n):
        u = k / (n - 1) * L; i = min(int(u), L - 1); t = u - i
        a, b, c, d = P[max(i - 1, 0)], P[i], P[i + 1], P[min(i + 2, L)]
        out.append(tuple(0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t ** 3)))
    return out


RIM = [(0, 1.40, -1.30), (0, 1.22, -1.16), (0, 1.13, -0.92), (0, 1.09, -0.62), (0, 1.02, -0.36), (0, 0.78, -0.20), (0, 0.70, 0), (0, 0.78, 0.18), (0, 0.98, 0.32), (0, 1.05, 0.52), (0, 1.16, 0.70), (0, 1.24, 0.78)]
KEEL = [(0, 1.02, -1.27), (0, 0.84, -1.16), (0, 0.69, -0.95), (0, 0.60, -0.65), (0, 0.55, -0.35), (0, 0.53, -0.15), (0, 0.53, 0), (0, 0.53, 0.15), (0, 0.55, 0.32), (0, 0.64, 0.50), (0, 0.80, 0.66), (0, 0.98, 0.76)]


def tub(p, lo):
    n, t_ = (14, 3) if lo else (40, 9)
    rim, keel = curve(RIM, n), curve(KEEL, n)
    def sheet(inset):
        out = []
        for a, b in zip(rim, keel):
            side = []
            for k in range(t_ + 1):
                t = k / t_; x = 0.47 + 0.065 * math.sin(math.pi * min(t * 0.85 + 0.12, 1)) - inset
                side.append((x, a[1] * (1 - t) + b[1] * t + inset * (t > 0.9), a[2] * (1 - t) + b[2] * t))
            out.append(side + [(-x, y, z) for x, y, z in reversed(side)])
        return out
    S = sheet(0)
    skin(p, 'cream', S); skin(p, 'lining', sheet(0.028), flip=True)
    for e, fl in ((0, True), (-1, False)):                             # the two ends, a little round
        row = S[e][:t_ + 1]; zz = -1 if e == 0 else 1; m = 3 if lo else 12
        end = [[(x * (1 - 2 * k / m), y, z + zz * 0.05 * math.sin(math.pi * k / m)) for x, y, z in row] for k in range(m + 1)]
        skin(p, 'cream', end, flip=fl); skin(p, 'lining', [[(x, y, z - zz * 0.02) for x, y, z in r] for r in end], flip=not fl)
    for s in (-1, 1):
        tube(p, 'black', [(s * (S[i][0][0] - 0.012), S[i][0][1] + 0.004, S[i][0][2]) for i in range(n)], 0.017, 6 if lo else 9)
        if lo: continue
        # a door between the seats: its seam, a gilt line round the panels, a handle
        def at(i, t): a, b = rim[i], keel[i]; x = 0.47 + 0.065 * math.sin(math.pi * min(t * 0.85 + 0.12, 1)); return (s * (x + 0.002), a[1] * (1 - t) + b[1] * t, a[2] * (1 - t) + b[2] * t)
        for i0, i1 in ((3, 14), (17, 23), (26, 36)):
            loop = [at(i, 0.16) for i in range(i0, i1 + 1)] + [at(i1, t) for t in (0.35, 0.55, 0.75)] + [at(i, 0.88) for i in range(i1, i0 - 1, -1)] + [at(i0, t) for t in (0.75, 0.55, 0.35)]
            tube(p, 'gilt', loop, 0.0035, 5, True)
        for i in (16, 24): tube(p, 'black', [at(i, k / 8) for k in range(9)], 0.003, 4)
        box(p, 'gilt', (s * 0.545, 0.645, 0.10), (0.016, 0.016, 0.075), 0.006, 2)


def pad(p, m, c, w, h, lean, face, lo):
    """A tufted seat back: w across, h high about c, its front toward z = face, leaning back by lean at the top."""
    nx, ny = (4, 2) if lo else (54, 24); cols, rows_ = 7, 3
    g = []
    for j in range(ny + 1):
        row = []
        for i in range(nx + 1):
            u, v = i / nx, j / ny
            e = min(1, min(u, 1 - u) * 14) * min(1, min(v, 1 - v) * 7); e = math.sin(e * math.pi / 2)
            a, b = u * cols + v * rows_, u * cols - v * rows_             # a diamond net, buttoned at its crossings
            puff = (abs(math.sin(math.pi * a)) * abs(math.sin(math.pi * b))) ** 0.45 if not lo else 0.7
            d = e * (0.030 + 0.034 * puff)
            row.append((c[0] + (u - 0.5) * w, c[1] + (v - 0.5) * h, c[2] - face * lean * (v - 0.5) + face * d))
        g.append(row)
    skin(p, m, g, angle=80, flip=face > 0)
    if lo: return
    for j in range(rows_ * 2 + 1):
        for i in range(cols * 2 + 1):
            u, v = i / (2 * cols), j / (2 * rows_)
            if (i + j) % 2 != rows_ % 2 or not 0.03 < u < 0.97 or not 0.1 < v < 0.9: continue
            box(p, 'rug', (c[0] + (u - 0.5) * w, c[1] + (v - 0.5) * h, c[2] - face * lean * (v - 0.5) + face * 0.033), (0.016, 0.016, 0.010), 0.004, 1)


def wheel(p, x, at, lo):
    r, z = at; n = 28 if lo else 48; s = math.copysign(1, x)
    ring = lambda q, d: [(x + d, r + q * math.cos(a), z + q * math.sin(a)) for a in (2 * math.pi * i / n for i in range(n))]
    prof = [(r - 0.012, -0.020, 'tire'), (r, -0.018, 'tire'), (r, 0.018, 'tire'), (r - 0.012, 0.020, 'tire'), (r - 0.055, 0.017, 'spoke'), (r - 0.055, -0.017, 'spoke'), (r - 0.012, -0.020, 'spoke')]
    for a, b in zip(prof, prof[1:]): skin(p, b[2], [ring(a[0], a[1]), ring(b[0], b[1])], True, 30, True)
    for i in range(14):                                                # as many from afar: six spokes instead of fourteen showed (B2570)
        a = 2 * math.pi * (i + 0.5) / 14; c, q = math.cos(a), math.sin(a)
        if lo: tube(p, 'spoke', [(x + s * 0.012, r + 0.045 * c, z + 0.045 * q), (x, r + (r - 0.05) * c, z + (r - 0.05) * q)], 0.012, 3); continue
        tube(p, 'spoke', [(x + s * 0.012, r + 0.045 * c, z + 0.045 * q), (x + s * 0.006, r + 0.20 * c, z + 0.20 * q), (x, r + (r - 0.05) * c, z + (r - 0.05) * q)], 0.011, 4 if lo else 7)
    tube(p, 'spoke', [(x - s * 0.06, r, z), (x - s * 0.03, r, z), (x + s * 0.05, r, z)], 0.050, 8 if lo else 18)
    tube(p, 'gilt', [(x + s * 0.045, r, z), (x + s * 0.085, r, z)], 0.030, 8 if lo else 16)


def carriage(lo=False):
    p = []; few = lambda a, b: b if lo else a
    tub(p, lo)
    # seats: cushions with a piped front, tufted backs; the back one looks forward, the front one back
    for z, y, d, face, top in ((-0.80, 0.90, 0.50, 1, 1.38), (0.44, 0.88, 0.38, -1, 1.20)):
        box(p, 'lining', (0, y - 0.17, z + face * (d / 2 - 0.05)), (0.90, 0.24, 0.04), 0.008, 1)
        box(p, 'seat', (0, y, z), (0.93, 0.13, d), few(0.045, 0.02), few(4, 1))
        if not lo: tube(p, 'rug', [(x, y + 0.045, z + face * (d / 2 - 0.012)) for x in (-0.43, -0.2, 0, 0.2, 0.43)], 0.007, 6)
        pad(p, 'seat', (0, (y + 0.05 + top) / 2, z - face * (d / 2 + 0.05)), 0.93, top - y - 0.05, 0.14, face, lo)
    box(p, 'mat', (0, 0.555, -0.16), (0.88, 0.016, 0.62), 0.004, 1)
    # a folded lap rug on the back seat's arm
    if not lo:
        for i in range(3): box(p, 'rug', (0.27, 0.980 + i * 0.026, -0.76), (0.32, 0.026, 0.30), 0.012, 3)
    else: box(p, 'rug', (0.27, 1.006, -0.76), (0.32, 0.078, 0.30))
    # the hood folded down behind the back seat: leather pleats over their bows
    for k in range(2 if lo else 5):
        f = k * (2.2 if lo else 1)
        q = [((0.545 + 0.006 * f) * math.cos(u), 1.17 + 0.052 * f + 0.20 * math.sin(u), -1.02 - (0.37 - 0.030 * f) * math.sin(u) ** 0.8) for u in (math.pi * i / few(24, 8) for i in range(few(25, 9)))]
        tube(p, 'hood', q, 0.040 if not lo else 0.07, few(9, 5), squash=1.0)
    for s in (-1, 1): box(p, 'gilt', (s * 0.545, 1.19, -1.00), (0.022, 0.06, 0.06), 0.01, 2)
    # the driver's box
    box(p, 'cream', (0, 1.14, 0.98), (0.84, 0.36, 0.34), 0.03, few(3, 1))
    box(p, 'seat', (0, 1.375, 0.97), (0.88, 0.12, 0.38), few(0.045, 0.02), few(4, 1))
    rail = [(-0.43, 1.38, 1.02), (-0.43, 1.56, 0.86), (-0.38, 1.60, 0.79), (0.38, 1.60, 0.79), (0.43, 1.56, 0.86), (0.43, 1.38, 1.02)]
    tube(p, 'iron', rail, 0.010, few(8, 4))
    box(p, 'seat', (0, 1.55, 0.795), (0.74, 0.11, 0.035), few(0.016, 0.004), few(3, 1))
    board = [(0, 0.965, 1.10), (0, 0.935, 1.30), (0, 0.95, 1.50), (0, 1.06, 1.63), (0, 1.25, 1.70), (0, 1.36, 1.72)]
    both(p, 'black', [[(x, y, z) for x in (-0.42, -0.14, 0.14, 0.42)] for _, y, z in curve(board, few(18, 6))], 60)
    for s in (-1, 1):
        tube(p, 'iron', [(s * 0.42, y, z) for _, y, z in curve(board, few(18, 6))], 0.011, few(7, 4))
        tube(p, 'iron', [(s * 0.34, 0.62, 0.98), (s * 0.36, 0.80, 1.20), (s * 0.36, 0.935, 1.36)], 0.014, few(8, 4))
        box(p, 'cream', (s * 0.30, 0.80, 0.90), (0.06, 0.38, 0.16), 0.01, 1)
        # a lamp on each side of the box: brass, a pane each way, a vented top
        x, y, z = s * 0.505, 1.30, 1.00
        box(p, 'glass', (x, y, z), (0.095, 0.145, 0.095), 0.004, 1)
        box(p, 'gilt', (x, y - 0.085, z), (0.115, 0.030, 0.115), 0.008, 1); box(p, 'gilt', (x, y + 0.085, z), (0.125, 0.030, 0.125), 0.010, 1)
        if not lo:
            for a in (-1, 1):
                for b in (-1, 1): box(p, 'gilt', (x + a * 0.050, y, z + b * 0.050), (0.012, 0.15, 0.012), 0.002, 1)
            tube(p, 'gilt', [(x, y + 0.10, z), (x, y + 0.135, z)], 0.032, 14); tube(p, 'black', [(x, y + 0.135, z), (x, y + 0.155, z)], 0.040, 14)
            tube(p, 'gilt', [(x, y - 0.10, z), (x, y - 0.16, z)], 0.012, 8)
    # under it: axles, a perch between them, leaf springs, the turning plate over the front axle
    for (r, z), up in ((REAR, 0.70), (FRONT, 0.68)):
        tube(p, 'iron', [(-TRACK, r, z), (TRACK, r, z)], 0.020, few(10, 5))
        for s in (-1, 1):
            for k in range(1 if lo else 3):                              # each spring: leaves under and over, joined at their eyes
                h = 0.34 - 0.07 * k; a = curve([(s * 0.37, r + 0.11, z - h), (s * 0.37, r + 0.035 - 0.0 * k, z), (s * 0.37, r + 0.11, z + h)], few(11, 4))
                for sg in (1, -1):
                    strip = [(x, (y + 0.009 * k) if sg > 0 else 2 * (r + 0.11) - y - 0.009 * k, zz) for x, y, zz in a]
                    both(p, 'iron', [[(x - 0.022, y, zz), (x + 0.022, y, zz)] for x, y, zz in strip])
            if not lo:
                for e in (-1, 1): tube(p, 'iron', [(s * 0.37 - 0.026, r + 0.11, z + e * 0.34), (s * 0.37 + 0.026, r + 0.11, z + e * 0.34)], 0.016, 10)
            box(p, 'iron', (s * 0.37, (r + 0.185 + up) / 2, z), (0.05, max(0.02, up - r - 0.185), 0.10), 0.004, 1)
    tube(p, 'iron', curve([(0, 0.52, -0.85), (0, 0.44, -0.3), (0, 0.42, 0.3), (0, 0.50, 0.88)], few(10, 4)), 0.022, few(8, 5))
    box(p, 'iron', (0, 0.60, 0.90), (0.80, 0.035, 0.06), 0.006, 1)
    if not lo: tube(p, 'iron', [(0.21 * math.cos(a), 0.64, 0.90 + 0.21 * math.sin(a)) for a in (2 * math.pi * i / 28 for i in range(28))], 0.014, 7, True)
    for s in (-1, 1):
        wheel(p, s * TRACK, REAR, lo); wheel(p, s * TRACK, FRONT, lo)
        # fenders round both wheels, run together at the step
        arc = lambda at, q, a0, a1, n: [(0, at[0] + q * math.sin(math.radians(a0 + (a1 - a0) * i / n)), at[1] + q * math.cos(math.radians(a0 + (a1 - a0) * i / n))) for i in range(n + 1)]
        line = arc(REAR, 0.57, 168, 32, few(20, 9)) + [(0, 0.60, -0.28)] + [(0, 0.40, -0.17), (0, 0.345, -0.08), (0, 0.345, 0.16), (0, 0.42, 0.27)] + arc(FRONT, 0.47, 158, 34, few(18, 8))
        both(p, 'black', [[(s * (TRACK - 0.11), y - 0.008, z), (s * (TRACK - 0.05), y, z), (s * (TRACK + 0.05), y, z), (s * (TRACK + 0.11), y - 0.008, z)] for _, y, z in line], 60)
        if not lo:
            for e in (-0.11, 0.11): tube(p, 'black', [(s * (TRACK + e), y - 0.008, z) for _, y, z in line], 0.007, 5)
            box(p, 'mat', (s * TRACK, 0.352, 0.04), (0.19, 0.008, 0.22), 0.002, 1)
            tube(p, 'iron', [(s * 0.46, 0.56, 0.04), (s * 0.60, 0.44, 0.04), (s * TRACK, 0.34, 0.04)], 0.011, 7)
            for z, y in ((-0.85, 1.06), (0.90, 0.86)): tube(p, 'iron', [(s * 0.50, y - 0.16, z), (s * 0.60, y - 0.02, z), (s * (TRACK + 0.02), y + 0.005, z)], 0.008, 6)
    # the horse's water pail on a hook at the back
    if lo: tube(p, 'zinc', [(0.26, 0.50, -1.38), (0.26, 0.735, -1.38)], 0.12, 8)
    else:
        base = len(p); lathe(p, 'zinc', [(0, 0.0), (0.095, 0.0), (0.100, 0.01), (0.135, 0.23), (0.140, 0.235), (0.131, 0.235), (0.098, 0.03), (0, 0.03)], 24)
        for o in p[base:]: o.data.transform(__import__('mathutils').Matrix.Translation(U(0.26, 0.50, -1.38)))
        tube(p, 'iron', [(0.26 + 0.135 * math.cos(a), 0.73 + 0.16 * math.sin(a), -1.38) for a in (math.pi * i / 12 for i in range(13))], 0.004, 5)
        tube(p, 'iron', [(0.26, 0.90, -1.16), (0.26, 0.885, -1.36), (0.26, 0.905, -1.385)], 0.007, 6)
    return p


def shafts():
    p = []; hy, hz = HINGE
    for s in (-1, 1):
        way = curve([(s * 0.34, 0, 0), (s * 0.43, 0.06, 0.34), (s * 0.46, 0.22, 0.85), (s * 0.455, 0.37, 1.50), (s * 0.425, TUG[0], TUG[1]), (s * 0.395, TUG[0] + 0.02, TUG[1] + 0.42)], 26)
        tube(p, 'ash', way, 0.022, 10)
        tube(p, 'gilt', [way[-2], way[-1], tuple(a + (a - b) * 0.25 for a, b in zip(way[-1], way[-2]))], 0.025, 10)
        tube(p, 'gilt', [way[12], way[13]], 0.0245, 10)
        box(p, 'iron', (s * 0.34, 0.0, 0.0), (0.07, 0.07, 0.07), 0.01, 1)
        tube(p, 'iron', [(s * 0.34, 0.0, 0.0), (s * 0.34, 0.02, -0.24)], 0.018, 8)                 # back to the front axle
    tube(p, 'ash', [(-0.45, 0.10, 0.42), (-0.2, 0.09, 0.40), (0.2, 0.09, 0.40), (0.45, 0.10, 0.42)], 0.020, 10)
    box(p, 'iron', (0, 0.108, 0.435), (0.045, 0.035, 0.11), 0.006, 1)                      # the bolt strap between the two bars
    tube(p, 'ash', [(-0.34, 0.13, 0.50), (-0.1, 0.125, 0.47), (0.1, 0.125, 0.47), (0.34, 0.13, 0.50)], 0.019, 10)      # the bar the traces pull
    return p


def hat():
    """The driver's top hat, its origin at the middle of the brim; an oval 18.4 by 21.6 cm inside, for Business_Male_04's head."""
    p = []; n = 36
    def ring(r, y, curl=0.0): return [((0.092 + r) * math.cos(a), y + curl * abs(math.cos(a)) ** 1.5, (0.108 + r) * math.sin(a)) for a in (2 * math.pi * i / n for i in range(n))]
    under = [ring(0.0, 0.0), ring(0.022, 0.0005, 0.004), ring(0.040, 0.001, 0.016)]
    edge = [ring(0.040, 0.001, 0.016), ring(0.043, 0.004, 0.019), ring(0.040, 0.007, 0.019)]
    top = [ring(0.040, 0.007, 0.019), ring(0.022, 0.005, 0.005), ring(0.004, 0.005), ring(0.002, 0.030), ring(-0.001, 0.070), ring(0.002, 0.110), ring(0.008, 0.136), ring(0.006, 0.141), ring(-0.03, 0.143), ring(-0.088, 0.143), [(0.0, 0.143, 0.0)] * n]
    skin(p, 'felt', under, True, 40); skin(p, 'felt', edge, True, 40); skin(p, 'felt', top, True, 40)
    skin(p, 'band', [ring(0.0052, 0.006), ring(0.0045, 0.030), ring(0.0015, 0.031)], True, 40)
    skin(p, 'ash', [ring(0.0, 0.0), ring(-0.006, 0.05)], True, 40, flip=True)
    return p


M['felt'] = plain('felt', (0.020, 0.019, 0.019), 0.12, 300, 0.2); M['band'] = plain('band', (0.085, 0.012, 0.014), 0.1, 300, 0.2)
groups = {'Carriage': carriage(), 'Carriage_Far': carriage(True), 'Carriage_Shafts': shafts(), 'Carriage_Hat': hat()}
exec(compile(BAKE, 'build_carry_items.py', 'exec'))
