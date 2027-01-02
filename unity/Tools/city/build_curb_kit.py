"""A planter with a real clipped shrub, and a city bicycle for the bike racks (B2120).

    python3 -I unity/Tools/city/build_curb_kit.py [texture size] [samples]        (Blender's bpy module; about half a minute)

Writes unity/Assets/CityLife/Art/Curb_Kit.fbx (Curb_Planter, Curb_Planter_Far, Curb_Bike, Curb_Bike_Far, Curb_Trail, Curb_Trail_Far,
Curb_Rack, Curb_Lock, each standing on y = 0 at its own
middle; the bicycle lies along x with its front toward +x), Curb_Kit_col.jpg (color with soft shade baked in) and Curb_Leaf.png
(boxwood sprigs with a cut-out edge, which build_pocket_gardens.py puts on Garden_Leaf.png; the planter shows that one). Materials by name: Curb_Kit, Curb_Leaf, and Curb_Paint for the bicycle's painted frame.
"""
import math
import os
import random
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image, ImageDraw, ImageFilter

OUT = os.environ.get('CURB_OUT') or os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 1024
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 48
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's
rnd = random.Random(2120)
SPOT = {'Planter': 0.0, 'Planter_Far': 4.0, 'Bike': 8.0, 'Bike_Far': 12.0, 'Rack': 16.0, 'Lock': 20.0, 'Trail': 24.0, 'Trail_Far': 28.0}
made, at = [], 0.0


def mat(name, color, rough=0.5, grain=None):
    m = bpy.data.materials.new(name); m.use_nodes = True
    t = m.node_tree; b = t.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough
    if grain:                                                            # mottled: (second color, size)
        n = t.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = grain[1]; n.inputs['Detail'].default_value = 9; n.inputs['Roughness'].default_value = 0.7
        r = t.nodes.new('ShaderNodeValToRGB'); r.color_ramp.elements[0].position = 0.36; r.color_ramp.elements[1].position = 0.66
        r.color_ramp.elements[0].color = (*color, 1); r.color_ramp.elements[1].color = (*grain[0], 1)
        g = t.nodes.new('ShaderNodeTexCoord'); t.links.new(g.outputs['Object'], n.inputs['Vector']); t.links.new(n.outputs['Fac'], r.inputs['Fac']); t.links.new(r.outputs['Color'], b.inputs['Base Color'])
    return m


M = {
    'concrete': mat('concrete', (0.21, 0.195, 0.17), 0.95, ((0.34, 0.325, 0.295), 5.0)), 'grime': mat('grime', (0.10, 0.095, 0.08), 0.95, ((0.24, 0.225, 0.20), 9.0)),
    'soil': mat('soil', (0.030, 0.020, 0.014), 1.0, ((0.085, 0.058, 0.038), 40.0)), 'core': mat('core', (0.022, 0.046, 0.013), 0.9, ((0.055, 0.105, 0.030), 45.0)),
    'bark': mat('bark', (0.13, 0.10, 0.07), 0.9), 'tire': mat('tire', (0.022, 0.022, 0.023), 0.85, ((0.055, 0.052, 0.048), 22.0)), 'steel': mat('steel', (0.46, 0.47, 0.48), 0.3),
    'chain': mat('chain', (0.10, 0.09, 0.08), 0.5), 'black': mat('black', (0.025, 0.024, 0.024), 0.55), 'saddle': mat('saddle', (0.16, 0.075, 0.035), 0.5, ((0.22, 0.11, 0.05), 25.0)),
    'zinc': mat('zinc', (0.085, 0.088, 0.09), 0.5, ((0.235, 0.24, 0.245), 17.0)),            # galvanized and scuffed by chains (B2234): plain steel read as white plastic
    'red': mat('red', (0.45, 0.02, 0.015), 0.3), 'paint': mat('Curb_Paint', (0.05, 0.16, 0.20), 0.35), 'leaf': mat('Curb_Leaf', (0.08, 0.16, 0.05), 0.8)}


def add(bm, m, smooth=45):
    me = bpy.data.meshes.new('p'); bm.to_mesh(me); bm.free(); me.materials.append(M[m])
    o = bpy.data.objects.new('p', me); sc.collection.objects.link(o); made.append(o)
    for p in me.polygons: p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(smooth))
    return o


def tube(m, pts, r, sides=8, cap=True):
    """A round bar through points, with the radius given once or for each point."""
    P = [Vector(p) for p in pts]; R = [r] * len(P) if not isinstance(r, (list, tuple)) else r
    bm = bmesh.new(); rings = []
    side = None
    for i, p in enumerate(P):
        d = ((P[i + 1] - p) if i == 0 else (p - P[i - 1]) if i == len(P) - 1 else (P[i + 1] - p).normalized() + (p - P[i - 1]).normalized()).normalized()
        if side is None: side = d.cross(Vector((0, 0, 1)) if abs(d.z) < 0.9 else Vector((1, 0, 0))).normalized()
        side = (side - d * side.dot(d)).normalized(); up = d.cross(side)
        rings.append([bm.verts.new(U(*(p + (side * math.cos(2 * math.pi * k / sides) + up * math.sin(2 * math.pi * k / sides)) * R[i] + Vector((at, 0, 0))))) for k in range(sides)])
    for A, B in zip(rings, rings[1:]):
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k]))
    if cap:
        bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return add(bm, m)


def ring(m, c, R, r, n=32, sides=8, flat=1.0, a0=0.0, a1=2 * math.pi):
    """A ring (or part of one) standing in the x-y plane. flat: its thickness across z against its height."""
    whole = a1 - a0 > 6.28; k1 = n if whole else n + 1
    bm = bmesh.new(); rings = []
    for i in range(k1):
        q = a0 + (a1 - a0) * i / n; rings.append([])
        for k in range(sides):
            e = 2 * math.pi * k / sides + math.pi / sides; rr = R + r * math.cos(e)
            rings[-1].append(bm.verts.new(U(at + c[0] + rr * math.cos(q), c[1] + rr * math.sin(q), c[2] + r * flat * math.sin(e))))
    for i in range(n):
        A, B = rings[i], rings[(i + 1) % k1]
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return add(bm, m)


def box(m, c, s, bevel=0.0, seg=2, taper=1.0):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1)
    for v in bm.verts:
        k = 1 if v.co.z > 0 else taper
        v.co.x *= s[0] * k; v.co.y *= s[2] * k; v.co.z *= s[1]
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    bmesh.ops.translate(bm, vec=U(c[0] + at, c[1], c[2]), verts=bm.verts)
    return add(bm, m)


# ------------------------------------------------------------------ the planter
CARD = []                                                                # (object, middle of the shrub) for the soft leaf normals


def shrub(cards, size, seed):
    """A clipped boxwood: a dark lumpy middle, and sprigs standing out all over it, denser toward the top."""
    r = random.Random(seed); mid = (0.0, 0.85, 0.0); R = (0.34, 0.33)
    lump = [(r.uniform(0, 6.28), r.uniform(-0.3, 1.2), r.uniform(0.4, 0.8), r.uniform(-0.055, 0.05)) for _ in range(11)]
    def reach(dx, dy, dz):
        k = 1.0
        for q, e, w, h in lump:
            v = math.cos(e) * math.cos(q) * dx + math.sin(e) * dy + math.cos(e) * math.sin(q) * dz
            k += h * max(0.0, (v - w) / (1 - w)) * 3
        return k
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=2 if cards > 120 else 1, radius=1)
    for v in bm.verts:
        x, y, z = -v.co.x, v.co.z, -v.co.y; k = reach(x, y, z) * 0.84
        v.co = U(at + x * R[0] * k, max(0.525, mid[1] + y * R[1] * k), z * R[0] * k)
    add(bm, 'core', 180)
    bm = bmesh.new(); uv = bm.loops.layers.uv.new('sprig')
    for i in range(cards):
        y = 1 - (i + 0.5) / cards * 1.62; q = i * 2.39996 + r.uniform(-0.2, 0.2); s = math.sqrt(max(0, 1 - y * y))
        n = Vector((s * math.cos(q), y, s * math.sin(q))); k = reach(*n)
        c = Vector((n.x * R[0] * k, mid[1] + n.y * R[1] * k, n.z * R[0] * k))
        # each sprig leans half way between lying on the ball and standing out from it
        up = (n * r.uniform(0.55, 1.1) + Vector((r.uniform(-1, 1), r.uniform(-0.2, 1.0), r.uniform(-1, 1))) * 0.6).normalized()
        a = up.cross(n + Vector((r.uniform(-.5, .5), r.uniform(-.5, .5), r.uniform(-.5, .5)))).normalized()
        w = size * r.uniform(0.85, 1.25); c = c - n * w * 0.42
        cell = (r.randrange(2) * 0.25, r.randrange(2) * 0.5); fl = r.random() < 0.5                 # Garden_Leaf.png: sprigs in its left half
        vs = [bm.verts.new(U(at + p.x, max(0.50, p.y), p.z)) for p in (c - a * w * .5, c + a * w * .5, c + a * w * .5 + up * w, c - a * w * .5 + up * w)]
        spot = [(0, 0), (1, 0), (1, 1), (0, 1)]
        if (vs[1].co - vs[0].co).cross(vs[3].co - vs[0].co).dot(U(*n)) < 0: vs.reverse(); spot.reverse()          # its face looks outward
        f = bm.faces.new(vs)
        for lp, (u, t) in zip(f.loops, spot): lp[uv].uv = (cell[0] + 0.003 + 0.244 * (1 - u if fl else u), cell[1] + 0.006 + 0.488 * t)
    flowers(bm, uv, r, 46 if cards > 120 else 18, 2 if cards > 120 else 1)
    CARD.append((add(bm, 'leaf', 180), U(at + mid[0], mid[1] - 0.12, mid[2])))


def flowers(bm, uv, r, plants, sheets):
    """Bedding plants in the soil round the shrub, in two drifts of color (B2233): it stood alone on bare earth."""
    for i in range(plants):
        side, t = i % 4, r.uniform(-0.40, 0.40); deep = r.uniform(0.31, 0.405) * (1 if side % 2 else -1)
        x, z = (t, deep) if side < 2 else (deep, t); cell = (0.5, 0.5) if x + 0.5 * z + r.uniform(-0.12, 0.12) > 0 else (0.75, 0.5)        # red and white
        for k in range(sheets):
            q, w = r.uniform(0, 3.14) + k * 1.57, r.uniform(0.17, 0.25) * (1 if sheets > 1 else 1.7)
            a = Vector((math.cos(q), 0, math.sin(q))) * w / 2; up = Vector((r.uniform(-.1, .1) + x * 0.35, 1, r.uniform(-.1, .1) + z * 0.35)).normalized() * w; c = Vector((x, 0.512, z))
            f = bm.faces.new([bm.verts.new(U(at + p.x, p.y, p.z)) for p in (c - a, c + a, c + a + up, c - a + up)])
            for lp, (u, v) in zip(f.loops, ((0, 0), (1, 0), (1, 1), (0, 1))): lp[uv].uv = (cell[0] + 0.003 + 0.244 * u, cell[1] + 0.006 + 0.488 * v)


def tub(full):
    b = 0.022 if full else 0
    box('concrete', (0, 0.275, 0), (0.94, 0.45, 0.94), b, 2, 0.90)
    box('grime', (0, 0.055, 0), (0.852, 0.03, 0.852))                     # the splashed foot
    for sx in (-1, 1):
        for sz in (-1, 1): box('grime', (sx * 0.34, 0.025, sz * 0.34), (0.13, 0.05, 0.13))
    for k in (-1, 1):                                                    # the rim, as four sides round the soil
        box('concrete', (0, 0.505, k * 0.47), (1.03, 0.075, 0.09), b and 0.014)
        box('concrete', (k * 0.47, 0.505, 0), (0.09, 0.075, 0.85), b and 0.014)
    if full:
        for k in (-1, 1):                                                # a shallow panel line on each face
            box('grime', (0, 0.30, k * 0.452), (0.66, 0.012, 0.012)); box('grime', (k * 0.452, 0.30, 0), (0.012, 0.012, 0.66))
    bm = bmesh.new(); bmesh.ops.create_grid(bm, x_segments=7 if full else 1, y_segments=7 if full else 1, size=0.43)
    for v in bm.verts: v.co.z += 0.521 + (rnd.uniform(-0.012, 0.012) if full else 0); v.co.x -= at
    add(bm, 'soil', 180)


at = SPOT['Planter']; tub(True); shrub(560, 0.125, 1)
for q in (0.3, 2.2, 4.4): tube('bark', [(0.02 * math.cos(q), 0.49, 0.02 * math.sin(q)), (0.14 * math.cos(q), 0.66, 0.14 * math.sin(q))], 0.012, 5)
at = SPOT['Planter_Far']; tub(False); shrub(70, 0.22, 1)

# ------------------------------------------------------------------ the bicycle
RH, FH, BB = (-0.50, 0.34), (0.56, 0.34), (-0.07, 0.275)
ST, HT, HB = (-0.215, 0.80), (0.405, 0.885), (0.44, 0.755)              # top of the seat tube, top and foot of the head tube


def bike(full):
    s = 8 if full else 4
    P3 = lambda p, z=0.0: (p[0], p[1], z)
    for h, flat in ((RH, 1), (FH, 1)):
        ring('tire', P3(h), 0.322, 0.018, 40 if full else 22, 8 if full else 4)
        if not full:                                                         # from 15 m on the same outline still shows: fender, hub and a haze of spokes (B2570)
            ring('paint', P3(h), 0.358, 0.021, 9, 3, 1.0, *((0.35, 2.95) if h is RH else (0.55, 2.75))); tube('steel', [P3(h, -0.05), P3(h, 0.05)], 0.018, 4)
            for k in range(7):
                q = math.pi * (k + 0.5) / 7; c, d = 0.302 * math.cos(q), 0.302 * math.sin(q); tube('steel', [(h[0] - c, h[1] - d, 0), (h[0] + c, h[1] + d, 0)], 0.002, 3, False)
        if full:
            ring('steel', P3(h), 0.299, 0.008, 40, 6, 1.5)
            tube('steel', [P3(h, -0.05), P3(h, 0.05)], 0.008, 6); tube('steel', [P3(h, -0.022), P3(h, 0.022)], 0.022, 10)
            for k in range(28):
                q = 2 * math.pi * k / 28; z = 0.021 * (1 if k % 2 else -1); q0 = q + (0.9 if k % 4 < 2 else -0.9)
                tube('steel', [(h[0] + 0.02 * math.cos(q0), h[1] + 0.02 * math.sin(q0), z), (h[0] + 0.295 * math.cos(q), h[1] + 0.295 * math.sin(q), 0)], 0.0013, 3, False)
            ring('paint', P3(h), 0.358, 0.021, 18, 6, 0.20 * 5, *( (0.35, 2.95) if h is RH else (0.55, 2.75)))      # the fender
    tube('paint', [P3(ST), P3(BB)], 0.0165, s); tube('paint', [(ST[0] + 0.012, ST[1] - 0.045, 0), (HT[0] + 0.006, HT[1] - 0.03, 0)], 0.0155, s)
    tube('paint', [(HB[0] - 0.005, HB[1] + 0.02, 0), P3(BB)], 0.019, s); tube('paint', [P3(HT), P3(HB)], 0.021, s)
    for z in (-1, 1):
        tube('paint', [P3(BB, z * 0.03), (-0.20, 0.30, z * 0.042), P3(RH, z * 0.052)], 0.0095, 6 if full else 3)
        tube('paint', [(ST[0] - 0.005, ST[1] - 0.05, z * 0.018), P3(RH, z * 0.052)], 0.0078, 6 if full else 3)
        tube('paint', [(HB[0] + 0.004, HB[1] - 0.012, z * 0.034), (HB[0] + 0.05, 0.60, z * 0.046), P3(FH, z * 0.05)], [0.013, 0.012, 0.009], 6 if full else 3)
    if full: tube('paint', [(HB[0] + 0.003, HB[1] - 0.01, -0.045), (HB[0] + 0.003, HB[1] - 0.01, 0.045)], 0.014, 8)
    tube('steel', [P3(ST), (ST[0] - 0.034, 0.936, 0)], 0.0128, s)
    # saddle: a soft wedge, wide behind
    bm = bmesh.new(); rows = []
    for x, w, y, h in ((-0.135, 0.056, 0.950, 0.016), (-0.125, 0.076, 0.957, 0.030), (-0.095, 0.084, 0.961, 0.036), (-0.05, 0.078, 0.961, 0.037), (-0.01, 0.055, 0.958, 0.036), (0.03, 0.034, 0.955, 0.034), (0.08, 0.023, 0.953, 0.031), (0.13, 0.019, 0.951, 0.027), (0.150, 0.014, 0.947, 0.018), (0.157, 0.006, 0.944, 0.008)):
        rows.append([bm.verts.new(U(at + ST[0] - 0.03 + x, y + b * h * 0.5 - (0.010 if b < 0 else 0), a * w)) for a, b in ((-1, -0.6), (-0.9, 0.35), (-0.45, 0.95), (0, 1), (0.45, 0.95), (0.9, 0.35), (1, -0.6), (0, -1))])
    for A, B in zip(rows, rows[1:]):
        for k in range(8): bm.faces.new((A[k], A[(k + 1) % 8], B[(k + 1) % 8], B[k]))
    bm.faces.new(rows[0]); bm.faces.new(rows[-1]); bmesh.ops.recalc_face_normals(bm, faces=bm.faces); add(bm, 'saddle', 60)
    # stem and swept-back bar with grips
    tube('steel', [P3(HT), (0.392, 0.945, 0), (0.395, 0.985, 0), (0.43, 1.0, 0)], 0.0125, s)
    half = [(0.43, 1.0, 0), (0.435, 1.012, 0.09), (0.40, 1.035, 0.19), (0.30, 1.04, 0.255), (0.20, 1.03, 0.275)]
    for z in (-1, 1):
        H = [(x, y, zz * z) for x, y, zz in half]
        tube('steel', H[:4], 0.0108, s); tube('black', [H[3], H[4]], 0.0155, s)
        if full: tube('steel', [(0.34, 1.015, 0.232 * z), (0.27, 1.0, 0.262 * z), (0.215, 1.0, 0.262 * z)], 0.0045, 5)            # brake lever
    # chain side: ring, arms, pedals, chain and sprocket
    Zc = 0.052
    if full:
        ring('steel', P3(BB, Zc), 0.074, 0.012, 24, 6, 0.25)
        for k in range(5):
            q = 2 * math.pi * k / 5; tube('steel', [P3(BB, Zc), (BB[0] + 0.07 * math.cos(q), BB[1] + 0.07 * math.sin(q), Zc)], 0.006, 4)
        ring('chain', P3(RH, Zc), 0.032, 0.012, 14, 6, 0.3)
        for sy in (-1, 1): tube('chain', [(BB[0], BB[1] + sy * 0.086, Zc), (RH[0], RH[1] + sy * 0.043, Zc)], 0.0048, 4)
        tube('steel', [P3(BB, -0.07), P3(BB, 0.07)], 0.02, 10)
        tube('black', [(-0.30, 0.315, -0.055), (-0.345, 0.20, -0.10), (-0.38, 0.016, -0.165)], 0.0075, 6)                   # kickstand
        tube('steel', [(-0.235, 0.83, 0), (-0.27, 0.833, 0)], 0.016, 8); box('red', (-0.29, 0.79, 0), (0.02, 0.04, 0.03), 0.004)     # clamp and rear reflector
        tube('black', [(0.40, 0.99, 0.02), (0.47, 0.93, 0.03), (0.45, 0.84, 0.03), (0.40, 0.83, 0.02)], 0.0028, 4)      # brake cable
        # front rack with a wire basket
        for k in range(4):
            y, e = 0.80 + 0.055 * k, 0.012 * k; w, a, b = 0.125 + e, 0.52 - e * 0.4, 0.74 + e
            tube('black', [(a, y, -w), (b, y, -w), (b, y, w), (a, y, w), (a, y, -w)], 0.0032 if k < 3 else 0.005, 4)
        for k in range(6):
            z = -0.125 + 0.05 * k; tube('black', [(0.506, 0.965, z * 1.28), (0.52, 0.80, z), (0.74, 0.80, z), (0.776, 0.965, z * 1.28)], 0.0028, 4)
        for k in range(1, 5):
            x = 0.52 + 0.044 * k
            for z in (-1, 1): tube('black', [(x, 0.80, 0.125 * z), (x + 0.007, 0.965, 0.161 * z)], 0.0028, 4)
        for z in (-1, 1): tube('black', [(0.66, 0.80, z * 0.09), (FH[0], FH[1], z * 0.058)], 0.0042, 5)
    else:
        ring('steel', P3(BB, Zc), 0.074, 0.012, 10, 3, 0.25); tube('black', [(-0.30, 0.315, -0.055), (-0.38, 0.016, -0.165)], 0.0075, 3)
        for sy in (-1, 1): tube('chain', [(BB[0], BB[1] + sy * 0.086, Zc), (RH[0], RH[1] + sy * 0.043, Zc)], 0.0048, 3)
        for k in range(4):                                               # the basket, a little heavier in the wire so that it does not break up
            y, e = 0.80 + 0.055 * k, 0.012 * k; w, a, b = 0.125 + e, 0.52 - e * 0.4, 0.74 + e; tube('black', [(a, y, -w), (b, y, -w), (b, y, w), (a, y, w), (a, y, -w)], 0.0042 if k < 3 else 0.006, 3)
        for k in range(4): z = -0.125 + 0.0833 * k; tube('black', [(0.506, 0.965, z * 1.28), (0.52, 0.80, z), (0.74, 0.80, z), (0.776, 0.965, z * 1.28)], 0.0036, 3)
        for z in (-1, 1): tube('black', [(0.66, 0.80, z * 0.09), (FH[0], FH[1], z * 0.058)], 0.0045, 3)
    for sgn in (-1, 1):                                                  # arms level, so a pedal goes through the hoop and not into it
        z = 0.075 * sgn; e = (BB[0] + 0.168 * sgn, BB[1] + 0.02 * sgn)
        tube('steel', [P3(BB, z), (e[0], e[1], z)], 0.0095, 6 if full else 3)
        box('black', (e[0], e[1], z + 0.05 * sgn), (0.085, 0.022, 0.085), 0.005 if full else 0)


def trail(full):
    """A trail bicycle (B2467): the city bicycle's wheels and pedals in the same places, so it fits the racks and the lock the same way,
    with knobby tires, a sloping frame, a telescopic fork, a straight bar and a water bottle; no fenders and no basket."""
    s = 8 if full else 4
    P3 = lambda p, z=0.0: (p[0], p[1], z)
    seat, top, low = (-0.190, 0.70), (0.395, 0.815), (0.425, 0.70)           # top of the seat tube, top and foot of the head tube
    for h in (RH, FH):
        ring('tire', P3(h), 0.314 if full else 0.317, 0.025, 40 if full else 22, 8 if full else 4)
        ring('black', P3(h), 0.284, 0.010, 40 if full else 22, 6 if full else 3, 1.4)
        if not full:
            tube('black', [P3(h, -0.055), P3(h, 0.055)], 0.020, 4); ring('steel', P3(h, -0.034), 0.066, 0.011, 9, 3, 0.12)
            for k in range(6):
                q = math.pi * (k + 0.5) / 6; c, d = 0.28 * math.cos(q), 0.28 * math.sin(q); tube('steel', [(h[0] - c, h[1] - d, 0), (h[0] + c, h[1] + d, 0)], 0.002, 3, False)
        if full:
            for k in range(66):                                              # the tread's blocks, left and right by turns
                q = 2 * math.pi * k / 66; z = 0.012 if k % 2 else -0.012; c, d = math.cos(q), math.sin(q)
                tube('tire', [(h[0] + 0.330 * c, h[1] + 0.330 * d, z), (h[0] + 0.3385 * c, h[1] + 0.3385 * d, z)], 0.0115, 4)
            tube('steel', [P3(h, -0.055), P3(h, 0.055)], 0.007, 6); tube('black', [P3(h, -0.026), P3(h, 0.026)], 0.024, 10)
            ring('steel', P3(h, -0.034), 0.066, 0.011, 24, 4, 0.12)           # the brake disc
            for k in range(24):
                q = 2 * math.pi * k / 24; z = 0.024 * (1 if k % 2 else -1); q0 = q + (0.9 if k % 4 < 2 else -0.9)
                tube('steel', [(h[0] + 0.022 * math.cos(q0), h[1] + 0.022 * math.sin(q0), z), (h[0] + 0.28 * math.cos(q), h[1] + 0.28 * math.sin(q), 0)], 0.0013, 3, False)
    tube('paint', [P3(seat), P3(BB)], 0.0175, s); tube('paint', [(seat[0] + 0.010, seat[1] - 0.035, 0), (top[0] + 0.006, top[1] - 0.025, 0)], 0.0185, s)
    tube('paint', [(low[0] - 0.004, low[1] + 0.02, 0), P3(BB)], 0.0235, s); tube('paint', [P3(top), P3(low)], 0.024, s)
    for z in (-1, 1):
        tube('paint', [P3(BB, z * 0.034), (-0.20, 0.30, z * 0.046), P3(RH, z * 0.055)], 0.0105, 6 if full else 3)
        tube('paint', [(seat[0] - 0.005, seat[1] - 0.04, z * 0.020), P3(RH, z * 0.055)], 0.0088, 6 if full else 3)
        f = lambda t, z=z: (low[0] + 0.006 + (FH[0] - low[0] - 0.006) * t, low[1] - 0.012 + (FH[1] - low[1] + 0.012) * t, z * 0.056)
        tube('steel', [f(0), f(0.55)], 0.0135, 6 if full else 3); tube('black', [f(0.42), f(1)], 0.0185, 8 if full else 3)          # the fork slides
    if full:
        tube('black', [(low[0] + 0.004, low[1] - 0.008, -0.062), (low[0] + 0.004, low[1] - 0.008, 0.062)], 0.018, 8)
        q = [low[0] + 0.006 + (FH[0] - low[0] - 0.006) * 0.44, low[1] - 0.012 + (FH[1] - low[1] + 0.012) * 0.44]
        tube('black', [(q[0], q[1], -0.056), (q[0] + 0.030, q[1] + 0.040, -0.03), (q[0] + 0.036, q[1] + 0.052, 0), (q[0] + 0.030, q[1] + 0.040, 0.03), (q[0], q[1], 0.056)], 0.009, 6)     # its arch
    # a long post and a slim black saddle
    tube('black', [P3(seat), (-0.227, 0.927, 0)], 0.0145, s)
    bm = bmesh.new(); rows = []
    for x, w, y, h in ((-0.135, 0.050, 0.936, 0.014), (-0.12, 0.068, 0.942, 0.024), (-0.08, 0.066, 0.944, 0.028), (-0.03, 0.044, 0.942, 0.028), (0.02, 0.026, 0.940, 0.026), (0.08, 0.019, 0.939, 0.023), (0.135, 0.015, 0.936, 0.017), (0.148, 0.006, 0.932, 0.008)):
        rows.append([bm.verts.new(U(at - 0.212 + x, y + b * h * 0.5 - (0.008 if b < 0 else 0), a * w)) for a, b in ((-1, -0.6), (-0.9, 0.35), (-0.45, 0.95), (0, 0.8), (0.45, 0.95), (0.9, 0.35), (1, -0.6), (0, -1))])
    for A, B in zip(rows, rows[1:]):
        for k in range(8): bm.faces.new((A[k], A[(k + 1) % 8], B[(k + 1) % 8], B[k]))
    bm.faces.new(rows[0]); bm.faces.new(rows[-1]); bmesh.ops.recalc_face_normals(bm, faces=bm.faces); add(bm, 'black', 60)
    # stem and straight bar
    tube('black', [P3(top), (0.384, 0.862, 0), (0.44, 0.893, 0)], 0.016, s)
    half = [(0.44, 0.893, 0), (0.438, 0.900, 0.08), (0.425, 0.918, 0.14), (0.405, 0.922, 0.20), (0.385, 0.922, 0.30)]
    for z in (-1, 1):
        H = [(x, y, zz * z) for x, y, zz in half]
        tube('black', H, 0.0112, s); tube('black', [tuple(Vector(H[3]) + (Vector(H[4]) - Vector(H[3])) * 0.25), H[4]], 0.0165, s)
        if full:
            tube('steel', [(0.418, 0.915, 0.185 * z), (0.455, 0.890, 0.20 * z), (0.435, 0.888, 0.275 * z)], 0.0045, 5)          # brake lever
            tube('black', [(0.43, 0.915, 0.13 * z), (0.50, 0.87, 0.07 * z), (0.47, 0.76, 0.045 * z), (0.44, 0.68, 0.06 * z)], 0.0028, 4)        # cable
    Zc = 0.055
    if full:
        ring('black', P3(BB, Zc), 0.068, 0.012, 24, 6, 0.25)
        for k in range(4):
            q = 2 * math.pi * k / 4 + 0.4; tube('black', [P3(BB, Zc), (BB[0] + 0.064 * math.cos(q), BB[1] + 0.064 * math.sin(q), Zc)], 0.008, 4)
        for r_, z_ in ((0.052, 0.046), (0.042, 0.050), (0.032, 0.055)): ring('chain', P3(RH, z_), r_, 0.010, 16, 4, 0.2)
        tube('chain', [(BB[0], BB[1] + 0.078, Zc), (RH[0], RH[1] + 0.042, Zc)], 0.0045, 4)
        tube('chain', [(BB[0], BB[1] - 0.078, Zc), (RH[0] + 0.05, RH[1] - 0.15, Zc)], 0.0045, 4)
        tube('black', [(RH[0], RH[1] - 0.02, 0.068), (RH[0] + 0.03, RH[1] - 0.08, 0.066), (RH[0] + 0.05, RH[1] - 0.15, 0.060)], 0.010, 6)           # the derailleur
        tube('steel', [P3(BB, -0.07), P3(BB, 0.07)], 0.021, 10)
        a_, b_ = Vector((low[0], low[1] + 0.02, 0)), Vector((BB[0], BB[1], 0)); d_ = (b_ - a_).normalized(); n_ = Vector((d_.y, -d_.x, 0))
        n_ = n_ if n_.y > 0 else -n_
        p_ = a_ + d_ * 0.27 + n_ * 0.062
        tube('zinc', [p_, p_ + d_ * 0.155], 0.034, 14); tube('black', [p_ - d_ * 0.035, p_], [0.016, 0.030], 12)                     # the bottle and its cap
        tube('black', [p_ + d_ * 0.05 - n_ * 0.040, p_ + d_ * 0.13 - n_ * 0.040], 0.008, 6)                                       # held by its cage
        box('red', (-0.245, 0.845, 0), (0.022, 0.036, 0.030), 0.005)                                                              # the rear light
    else:
        ring('black', P3(BB, Zc), 0.068, 0.012, 10, 3, 0.25)
        for sy in (-1, 1): tube('chain', [(BB[0], BB[1] + sy * 0.078, Zc), (RH[0], RH[1] + sy * 0.045, Zc)], 0.0048, 3)
        a_, b_ = Vector((low[0], low[1] + 0.02, 0)), Vector((BB[0], BB[1], 0)); d_ = (b_ - a_).normalized(); n_ = Vector((d_.y, -d_.x, 0)); n_ = n_ if n_.y > 0 else -n_
        p_ = a_ + d_ * 0.27 + n_ * 0.062; tube('zinc', [p_, p_ + d_ * 0.155], 0.034, 6)
    for sgn in (-1, 1):
        z = 0.075 * sgn; e = (BB[0] + 0.168 * sgn, BB[1] + 0.02 * sgn)
        tube('black', [P3(BB, z), (e[0], e[1], z)], 0.0095, 6 if full else 3)
        box('black', (e[0], e[1], z + 0.05 * sgn), (0.090, 0.020, 0.088), 0.005 if full else 0)


at = SPOT['Bike']; bike(True)
at = SPOT['Bike_Far']; bike(False)
at = SPOT['Trail']; trail(True)
at = SPOT['Trail_Far']; trail(False)

# ------------------------------------------------------------------ the rack: three bent steel hoops, where Prop_Rack has them
at = SPOT['Rack']
for hx in (-0.8, 0.0, 0.8):
    tube('zinc', [(hx - 0.3, 0.0, 0), (hx - 0.3, 0.3, 0), (hx - 0.3, 0.60, 0)] + [(hx - 0.3 * math.cos(math.pi * k / 14), 0.60 + 0.24 * math.sin(math.pi * k / 14), 0) for k in range(1, 14)]
         + [(hx + 0.3, 0.60, 0), (hx + 0.3, 0.3, 0), (hx + 0.3, 0.0, 0)], 0.024, 12)
    for sx in (-0.3, 0.3):
        tube('chain', [(hx + sx, 0.0, 0), (hx + sx, 0.010, 0)], 0.062, 14)                     # the foot plate and its bolts
        for k in range(4): tube('steel', [(hx + sx + 0.045 * math.cos(0.8 + k * 1.571), 0.008, 0.045 * math.sin(0.8 + k * 1.571)), (hx + sx + 0.045 * math.cos(0.8 + k * 1.571), 0.018, 0.045 * math.sin(0.8 + k * 1.571))], 0.008, 6)

# A cable lock (B2457): one loop, level, round a hoop's post, the rear wheel's rim and the two stays, at its own height. Its middle is
# over (0, 0); the barrel that closes it is on the hoop's side (+z). CityLifeBuild puts it 29 cm behind the bicycle's middle.
at = SPOT['Lock']; loop = []
for k in range(33):
    q = math.pi / 2 + 0.34 + (2 * math.pi - 0.68) * k / 32; c, s_ = math.cos(q), math.sin(q)
    loop.append((math.copysign(abs(c) ** 0.55, c) * 0.1025, 0.580 + 0.006 * math.sin(3 * q + 0.5) - 0.010 * (s_ + 1) * 0.5, math.copysign(abs(s_) ** 0.55, s_) * 0.14))
tube('black', loop, 0.0068, 8)
a_, b_ = Vector(loop[0]), Vector(loop[-1]); d_ = (b_ - a_).normalized()
tube('zinc', [a_ - d_ * 0.014, a_ + d_ * 0.002], 0.0105, 10); tube('zinc', [b_ - d_ * 0.002, b_ + d_ * 0.014], 0.0105, 10)
tube('black', [a_, a_ + (b_ - a_) * 0.5, b_], 0.0145, 12); tube('steel', [a_ + (b_ - a_) * 0.34, a_ + (b_ - a_) * 0.48], 0.0152, 12)

# ------------------------------------------------------------------ boxwood sprigs, four on a sheet
S = 1024
spr = Image.new('RGBA', (S, S), (0, 0, 0, 0))
pr = random.Random(77)
for cx in range(2):
    for cy in range(2):
        cell = Image.new('RGBA', (S // 2, S // 2), (0, 0, 0, 0)); N = S // 2
        d = ImageDraw.Draw(cell)
        stems = []
        for k in range(5):
            a = (k - 2) * 0.33 + pr.uniform(-0.1, 0.1); L = N * pr.uniform(0.70, 0.86) * (1 - 0.06 * abs(k - 2))
            stems.append([(N / 2 + math.sin(a * t) * L * t, N - 4 - math.cos(a * t) * L * t) for t in [i / 14 for i in range(15)]])
            d.line(stems[-1], fill=(74, 70, 40, 255), width=4)
        leaves = []
        for st in stems:
            for i in range(3, 15):
                x, y = st[i]; x0, y0 = st[i - 1]; dr = math.atan2(y - y0, x - x0)
                for sd in (-1, 1): leaves.append((i + pr.random() * 3, x, y, dr + sd * pr.uniform(0.5, 1.15), N * pr.uniform(0.075, 0.105) * (1.0 if i < 12 else 0.8)))
            leaves.append((20, *st[-1], dr, N * 0.07))
        for order, x, y, q, L in sorted(leaves):
            W = L * 0.52; lit = 0.55 + 0.45 * min(1, order / 15) + pr.uniform(-0.1, 0.1)
            im = Image.new('RGBA', (int(L * 2.6),) * 2, (0, 0, 0, 0)); dd = ImageDraw.Draw(im); m = im.size[0] / 2
            out = [(m + L * t, m - W * 0.5 * math.sin(math.pi * t ** 0.8)) for t in [i / 12 for i in range(13)]]; low = [(px, 2 * m - py) for px, py in reversed(out)]
            base = np.array([62, 92, 38]) * lit if pr.random() < 0.8 else np.array([88, 112, 46]) * lit
            dd.polygon(out + low, fill=(*[int(v) for v in base * 0.86], 255)); dd.polygon(out + [(m + L, m), (m, m)], fill=(*[int(min(255, v * 1.16)) for v in base], 255))
            dd.line([(m, m), (m + L * 0.96, m)], fill=(*[int(min(255, v * 1.45)) for v in base], 255), width=2)
            dd.line(out, fill=(*[int(v * 0.62) for v in base], 255), width=1)
            im = im.rotate(-math.degrees(q), resample=Image.BICUBIC)
            cell.alpha_composite(im, (max(0, min(N - im.size[0], int(x - m))), max(0, min(N - im.size[0], int(y - m)))))
        # fade nothing, but keep the sheet's edges clear so no card shows a straight cut
        a = np.asarray(cell).copy(); a[:3] = 0; a[:, :3] = 0; a[:, -3:] = 0
        spr.paste(Image.fromarray(a), (cx * N, cy * N))
a = np.asarray(spr).astype(np.float32); rgb, al = a[..., :3] * (a[..., 3:] > 90), (a[..., 3] > 90).astype(np.float32)
fill, on = rgb.copy(), al.copy()
for _ in range(24):                                                      # the leaf color runs on under the clear part, so edges stay green
    A, O = np.zeros_like(fill), np.zeros_like(on)
    for dy in (-1, 0, 1):
        for dx in (-1, 0, 1): A += np.roll(fill * on[..., None], (dy, dx), (0, 1)); O += np.roll(on, (dy, dx), (0, 1))
    fill = np.where((on > 0)[..., None], fill, A / np.maximum(O, 1e-6)[..., None]); on = np.maximum(on, (O > 0))
fill[on == 0] = (52, 76, 32)
Image.fromarray(np.dstack([fill, a[..., 3]]).clip(0, 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS).save(OUT + '/Curb_Leaf.png', optimize=True)

# ------------------------------------------------------------------ one mesh for all but the sprigs, and its bake
for o, mid in CARD:                                                      # the sprigs take the light of the whole ball, not each its own
    me = o.data; me.normals_split_custom_set([((me.vertices[l.vertex_index].co - mid).normalized() if me.uv_layers[0].data[l.index].uv.x < 0.5 else Vector((0, 0, 1))) for l in me.loops])
cards = [o for o, _ in CARD]
solid = [o for o in made if o not in cards]
bpy.context.view_layer.update(); bpy.ops.object.select_all(action='DESELECT')
for o in solid: o.select_set(True)
bpy.context.view_layer.objects.active = solid[0]; bpy.ops.object.join(); kit = solid[0]
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(66), island_margin=2.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
g = bpy.data.meshes.new('g'); gb = bmesh.new()
gb.faces.new([gb.verts.new(p) for p in ((-40, -40, 0), (40, -40, 0), (40, 40, 0), (-40, 40, 0))]); gb.to_mesh(g); gb.free()
g.materials.append(mat('walk', (0.3, 0.3, 0.3), 0.9)); ground = bpy.data.objects.new('g', g); sc.collection.objects.link(ground)
w = bpy.data.worlds.new('sky'); sc.world = w; w.use_nodes = True; w.node_tree.nodes['Background'].inputs[0].default_value = (0.9, 0.95, 1.0, 1)
sc.render.engine = 'CYCLES'; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 3
bpy.ops.object.select_all(action='DESELECT'); kit.select_set(True); bpy.context.view_layer.objects.active = kit
nodes = [m.node_tree.nodes.new('ShaderNodeTexImage') for m in kit.data.materials]


def bake(samples, what):
    im = bpy.data.images.new('bake', SIZE, SIZE, float_buffer=True)
    for m, n in zip(kit.data.materials, nodes): n.image = im; m.node_tree.nodes.active = n
    sc.cycles.samples = samples; sc.render.bake.margin = 0
    bpy.ops.object.bake(type='DIFFUSE', pass_filter=what)
    a = np.empty(SIZE * SIZE * 4, np.float32); im.pixels.foreach_get(a)
    return a.reshape(SIZE, SIZE, 4)[::-1].copy()


def spread(a, on, times):
    a = a * on[..., None]; on = on.astype(np.float32)
    for _ in range(times):
        A, O = np.zeros_like(a), np.zeros_like(on)
        for dy in (-1, 0, 1):
            for dx in (-1, 0, 1): A += np.roll(a * on[..., None], (dy, dx), (0, 1)); O += np.roll(on, (dy, dx), (0, 1))
        a = np.where((on > 0)[..., None], a, A / np.maximum(O, 1e-6)[..., None]); on = ((on > 0) | (O > 0)).astype(np.float32)
    return a


lum = bake(SAMPLES, {'DIRECT', 'INDIRECT'}); on = lum[..., 3] > 0.5
light = spread(lum[..., :3], on, 6).mean(-1); light = np.clip(light / max(np.percentile(light[on], 85), 1e-6), 0, 1.1)
col = bake(4, {'COLOR'})
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * (0.42 + 0.58 * light)[..., None]
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Curb_Kit_col.jpg', quality=92, subsampling=0)

# ------------------------------------------------------------------ one object each
one = bpy.data.materials.new('Curb_Kit')
paint_slot = [i for i, m in enumerate(kit.data.materials) if m.name == 'Curb_Paint']
objs = []
for name, x in SPOT.items():
    mid = U(x, 0, 0)
    me = kit.data.copy(); me.name = 'Curb_' + name
    bm = bmesh.new(); bm.from_mesh(me)
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if abs(f.calc_center_median().x - mid.x) > 1.9], context='FACES')
    for f in bm.faces: f.material_index = 1 if f.material_index in paint_slot else 0
    bmesh.ops.translate(bm, vec=-mid, verts=bm.verts); bm.to_mesh(me); bm.free()
    slots = [p.material_index for p in me.polygons]
    me.materials.clear(); me.materials.append(one)
    if name.startswith(('Bike', 'Trail')): me.materials.append(M['paint'])
    for p, k in zip(me.polygons, slots): p.material_index = k                # clearing the list set them all to 0: bicycles were paint all over
    o = bpy.data.objects.new('Curb_' + name, me); sc.collection.objects.link(o); objs.append(o)
    if name.startswith('Planter'):
        c = cards[0 if name == 'Planter' else 1]
        for v in c.data.vertices: v.co -= mid
        c.data.update(); c.data.uv_layers[0].name = o.data.uv_layers[0].name; c.name = 'Curb_' + name + '_Leaves'; c.data.name = c.name; objs.append(c)
    print('RESULT', o.name, sum(len(p.vertices) - 2 for p in me.polygons), 'triangles', [round(v, 2) for v in o.dimensions])
bpy.data.objects.remove(kit); bpy.data.objects.remove(ground)
bpy.ops.object.select_all(action='DESELECT')
for o in objs: o.select_set(True)
os.makedirs('/tmp/sp', exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/sp/curb.blend')
bpy.ops.export_scene.fbx(filepath=OUT + '/Curb_Kit.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
