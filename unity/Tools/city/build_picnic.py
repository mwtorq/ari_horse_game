"""Picnics on the lawns of the city's parks (B2377): a plaid blanket lying a little rumpled on the grass, with a wicker basket,
plates with sandwiches, apples and a flask, in two colorways. The people on it are the cafe's guests (CityCafe.Picnic).

    python3 -I unity/Tools/city/build_picnic.py [texture size] [samples]        (Blender's bpy module; about a minute)

Writes unity/Assets/CityLife/Art/Picnic.fbx (objects Picnic_red and Picnic_blue, origin on the lawn at the blanket's middle, the
people facing +z) and Picnic_col.jpg. CARRY_OUT=dir writes a trial copy elsewhere. The shapes, the materials and the bake are those
of build_carry_items.py beside this file.
"""
import os
import sys
if len(sys.argv) == 1: sys.argv += ['2048', '64']
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = open(HERE + '/build_carry_items.py', encoding='utf-8').read()
TOOLS = SRC[:SRC.index('M = {')] + SRC[SRC.index('# ------------------------------------------------------------------ shapes'):SRC.index('# ------------------------------------------------------------------ the paper bags')]
BAKE = SRC[SRC.index('# ------------------------------------------------------------------ one object each'):].replace('Carry_Items', 'Picnic').replace('area_weight=0.0', 'area_weight=0.0, scale_to_bounds=False')
M = {}
exec(compile(TOOLS, 'build_carry_items.py', 'exec'))

WIDE, DEEP = 2.1, 1.7


def plaid(name, ground, dark, pale):
    k = Look(name, ground)
    for v, lim in ((k.x, 1.0), (k.z, 1.0)):
        t = k.op('ABSOLUTE', k.op('SUBTRACT', k.op('FRACT', k.op('ADD', k.op('DIVIDE', v, 0.21), 50.25)), 0.5))      # 0 in the middle of a repeat of 21 cm
        k.mix(k.op('MULTIPLY', k.op('LESS_THAN', t, 0.16), 0.55), dark)
        k.mix(k.op('MULTIPLY', k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', t, 0.40)), 0.022), 0.62), pale)
        k.mix(k.op('MULTIPLY', k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', t, 0.24)), 0.014), 0.5), dark)
    k.times(k.ramp(k.noise(420, detail=1), 0.35, 0.65, 0.86, 1.08))                                            # wool
    k.times(k.ramp(k.noise(5), 0.35, 0.65, 0.90, 1.05))
    return k.done()


M['red'] = plaid('red', (0.33, 0.035, 0.030), (0.030, 0.028, 0.040), (0.62, 0.55, 0.42))
M['blue'] = plaid('blue', (0.56, 0.53, 0.45), (0.035, 0.075, 0.19), (0.30, 0.055, 0.045))
k = Look('wicker', (0.36, 0.215, 0.095))
band = k.op('SINE', k.op('MULTIPLY', k.y, 2 * math.pi / 0.016))                                                # rows of willow over and under the stakes
post = k.op('SINE', k.op('MULTIPLY', k.op('ADD', k.x, k.z), math.pi / 0.022))
k.times(k.ramp(k.op('MULTIPLY', band, post), -0.8, 0.8, 0.50, 1.16))
k.times(k.ramp(k.noise(60), 0.3, 0.7, 0.80, 1.14))
M['wicker'] = k.done()
k = Look('lid', (0.38, 0.23, 0.105))
k.times(k.ramp(k.op('MULTIPLY', k.op('SINE', k.op('MULTIPLY', k.x, 2 * math.pi / 0.016)), k.op('SINE', k.op('MULTIPLY', k.z, math.pi / 0.022))), -0.8, 0.8, 0.54, 1.15))
k.times(k.ramp(k.noise(60), 0.3, 0.7, 0.80, 1.14))
M['lid'] = k.done()
M['cane'] = plain('cane', (0.30, 0.17, 0.07), 0.2, 300)
M['strap'] = plain('strap', (0.12, 0.05, 0.022), 0.2, 400)
M['plate'] = plain('plate', (0.72, 0.71, 0.67), 0.02, 40)
M['bread'] = plain('bread', (0.56, 0.37, 0.18), 0.16, 260, 0.14)
M['crust'] = plain('crust', (0.30, 0.15, 0.055), 0.15, 200, 0.2)
M['salad'] = plain('salad', (0.13, 0.26, 0.05), 0.35, 150)
M['apple'] = plain('apple', (0.38, 0.035, 0.025), 0.10, 50, 0.35)
M['stem'] = plain('stem', (0.06, 0.035, 0.015))
M['flask'] = plain('flask', (0.035, 0.10, 0.075), 0.05, 200)
M['steel'] = plain('steel', (0.45, 0.45, 0.44), 0.05, 200)
M['napkin'] = plain('napkin', (0.70, 0.66, 0.58), 0.05, 300)


def blanket(to, m, seed):
    """Lies on short grass: soft humps, a few long ripples, and an edge that waves and drops to the lawn."""
    bm = bmesh.new(); nx, nz = 44, 36; g = []
    for i in range(nx + 1):
        row = []
        for j in range(nz + 1):
            u, v = i / nx * 2 - 1, j / nz * 2 - 1
            x, z = u * WIDE / 2, v * DEEP / 2
            n = lambda q, s: noise.noise(Vector((x * q + seed, z * q, s)))
            edge = max(abs(u), abs(v)); rim = max(0.0, (edge - 0.86) / 0.14)
            h = 0.014 + 0.008 * n(1.6, 0) + 0.014 * max(0.0, abs(n(2.3, 4)) * 2 - 0.55) + 0.016 * rim * max(0.0, n(3.2, 9))
            x += 0.030 * n(1.9, 20) * abs(v) + 0.012 * n(5, 30) * rim; z += 0.030 * n(1.9, 40) * abs(u) + 0.012 * n(5, 50) * rim
            if edge > 0.999: h = max(0.002, h - 0.011)
            row.append(bm.verts.new(U(x, h, z)))
        g.append(row)
    for i in range(nx):
        for j in range(nz): bm.faces.new((g[i][j], g[i][j + 1], g[i + 1][j + 1], g[i + 1][j]))
    o = add(bm, m, to, 60, clean=False)
    if sum(p.normal.z for p in o.data.polygons) < 0:
        for p in o.data.polygons: p.flip()


def moved(to, at, yaw, build):
    """Parts built round zero, turned and set down at a place on the blanket."""
    new = []; build(new); q = math.radians(yaw)
    for o in new:
        for v in o.data.vertices:
            x, z, y = -v.co.x, -v.co.y, v.co.z
            v.co = U(at[0] + x * math.cos(q) + z * math.sin(q), at[1] + y, at[2] - x * math.sin(q) + z * math.cos(q))
    to += new


def basket(p):
    w, d, h = 0.40, 0.27, 0.20
    bm = bmesh.new(); rows = []
    for j in range(7):
        t = j / 6; s = 0.90 + 0.10 * t
        rows.append([bm.verts.new(U(x, 0.004 + h * t, z)) for x, z in rounded(w * s, d * s, 0.05, 6)])
    n = len(rows[0])
    for A, B in zip(rows, rows[1:]):
        for k_ in range(n): bm.faces.new((A[k_], A[(k_ + 1) % n], B[(k_ + 1) % n], B[k_]))
    add(bm, 'wicker', p, 50)
    tube(p, 'cane', [(x, h + 0.006, z) for x, z in rounded(w + 0.006, d + 0.006, 0.053, 5)], 0.0095, 7, True)
    tube(p, 'cane', [(x, 0.010, z) for x, z in rounded(w * 0.91, d * 0.91, 0.048, 5)], 0.008, 6, True)
    bm = bmesh.new()                                                     # the lid, a little domed
    rim = [bm.verts.new(U(x, h + 0.014, z)) for x, z in rounded(w - 0.006, d - 0.006, 0.050, 6)]
    mid = [bm.verts.new(U(x, h + 0.030, z)) for x, z in rounded(w * 0.62, d * 0.55, 0.045, 6)]
    for k_ in range(n): bm.faces.new((rim[k_], rim[(k_ + 1) % n], mid[(k_ + 1) % n], mid[k_]))
    bm.faces.new(mid); add(bm, 'lid', p, 60)
    for x in (-0.11, 0.11): box(p, 'strap', (x, h * 0.80, d / 2 + 0.001), (0.022, 0.085, 0.006), 0.002, 1)
    tube(p, 'cane', [(0.0, h * 0.55 + 0.27 * math.sin(a), -(d / 2 + 0.010) * math.cos(a)) for a in (math.pi * k_ / 16 for k_ in range(17))], 0.0085, 7)


def plate(p, sandwich):
    lathe(p, 'plate', [(0, 0.001), (0.060, 0.001), (0.066, 0.004), (0.100, 0.013), (0.102, 0.016), (0.098, 0.016), (0.066, 0.008), (0, 0.007)], 26)
    if not sandwich: return
    for dx, lean in ((-0.030, 0), (0.036, 0)):                          # cut in two triangles
        for m_, y0, y1, grow in (('bread', 0.008, 0.021, 0), ('salad', 0.021, 0.027, 0.004), ('bread', 0.027, 0.041, 0)):
            bm = bmesh.new(); s = 0.046 + grow; sg = -1 if dx < 0 else 1
            tri = [(dx + sg * s * 0.55, -s), (dx + sg * s * 0.55, s), (dx - sg * s * 0.55, 0)]
            lo = [bm.verts.new(U(x, y0, z)) for x, z in tri]; hi = [bm.verts.new(U(x, y1, z)) for x, z in tri]
            bm.faces.new(lo); bm.faces.new(hi)
            for k_ in range(3): bm.faces.new((lo[k_], lo[(k_ + 1) % 3], hi[(k_ + 1) % 3], hi[k_]))
            bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
            bmesh.ops.bevel(bm, geom=bm.edges[:], offset=0.003, segments=2, affect='EDGES', profile=0.5)
            add(bm, m_, p, 40)


def apple(p):
    lathe(p, 'apple', [(0, 0.004), (0.014, 0.001), (0.027, 0.010), (0.036, 0.030), (0.037, 0.045), (0.030, 0.061), (0.016, 0.068), (0.006, 0.064), (0, 0.058)], 16)
    tube(p, 'stem', [(0, 0.056, 0), (0.002, 0.070, 0.001), (0.006, 0.080, 0.002)], 0.0016, 5)


def flask(p):
    lathe(p, 'flask', [(0, 0), (0.037, 0), (0.040, 0.004), (0.040, 0.190), (0.034, 0.205), (0.032, 0.208)], 22)
    lathe(p, 'steel', [(0.0405, 0.176), (0.0412, 0.178), (0.0412, 0.186), (0.0405, 0.188)], 22)
    lathe(p, 'steel', [(0.0345, 0.206), (0.0350, 0.208), (0.0330, 0.262), (0.0300, 0.268), (0, 0.269)], 22)


def picnic(cloth, seed, flip):
    p = []; s = -1 if flip else 1
    blanket(p, cloth, seed)
    y = 0.024
    moved(p, (0.03 * s, y, -0.60), 8 * s, basket)
    moved(p, (-0.02 * s, y, -0.08), 20, lambda q: plate(q, True))
    moved(p, (0.06 * s, y, 0.28), -35, lambda q: plate(q, seed < 5))
    moved(p, (0.19 * s, y, -0.34), 0, apple)
    moved(p, (0.12 * s, y, -0.30), 70, apple)
    moved(p, (-0.16 * s, y, -0.33), 0, flask)
    moved(p, (-0.10 * s, y + 0.001, 0.13), 31, lambda q: box(q, 'napkin', (0, 0.003, 0), (0.13, 0.006, 0.11), 0.002, 1))
    return p


groups = {'Picnic_red': picnic('red', 3, False), 'Picnic_blue': picnic('blue', 7, True)}
exec(compile(BAKE, 'build_carry_items.py', 'exec'))
