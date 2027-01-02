"""The inside of the city bus (B1672): seats, poles, straps, driver's area, doors and framed windows, with the light baked in.

    python3 -I unity/Tools/city/build_bus_inside.py [texture size] [samples]        (Blender's bpy module; about 10 minutes)

Writes unity/Assets/CityLife/Art/Bus_Inside.fbx, Bus_Inside_col.jpg (color with the light in it, for an unlit material) and
CityLife/Data/bus_seats.json (where people sit and stand). All sizes are in the bus's own space as Unity has it (CityLifeBuild.BuildBuses):
x to the curb, y up from the road, z to the nose, in meters. The numbers below follow that shell: windows from 1.775 to 2.825 m,
posts every 1.4 m, doors at z 4.9 and -0.4. Run bus_signs.py first.
B2108: rounder poles and seat edges, a molded panel on each seat's back, scuffs and dirt, and a seat cloth whose pattern is laid flat on the cloth;
the seats and poles get twice the texture detail of the ceiling and walls.
B2202: all seats share one seat's part of the picture, which gives their cloth five times the detail, and the light on poles and handles
is taken at their corners, so it runs smoothly round them. Each side of a pole had its own patch of light, so a round pole looked square.
B2149: round grab handles and smoother seat corners, which are right in front of you in the window seat.
B2266: the seats' rounded rims take their light at the mesh corners too, and the shell's rim has one more step: each patch of a rim had light of its own.
"""
import json
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bus_signs import CARDS                                             # noqa: E402

OUT = os.environ.get('BUS_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 2048
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 96
GAIN = 1.6                                                              # the camera's exposure indoors
FLOOR, CEIL, WALL, NOSE, TAIL = 0.88, 2.98, 1.2, 5.92, -5.92
SILL, HEAD = 1.775, 2.8
POSTS = [4.8, 3.4, 2.0, 0.6, -0.8, -2.2, -3.6, -5.0]
DOORS = [(4.25, 5.55), (-1.05, 0.25)]
ROWS = {-1: [3.35 - 0.78 * i for i in range(10)], 1: [3.25, 2.47, 1.69, 0.91, -1.95, -2.73, -3.51]}
BENCH = -5.4                                                            # the five seats across the back

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's; the FBX import turns them back
made = []
tubes = []
seats = []                                                              # (kind, first and last of its shapes in made)


# ------------------------------------------------------------------ materials (only for the bake)

def mat(name, color, rough=0.6, metal=0.0, speck=None, glow=0.0, cloth=False, ribs=False, worn=0.0, low=False):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1)
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    if glow:
        b.inputs['Emission Color'].default_value = (1.0, 0.95, 0.86, 1)
        b.inputs['Emission Strength'].default_value = glow
    at = nt.nodes.new('ShaderNodeTexCoord')
    if speck:                                                           # fine flecks, as in rubber flooring and laminate
        v = nt.nodes.new('ShaderNodeTexVoronoi'); v.inputs['Scale'].default_value = speck[0]
        r = nt.nodes.new('ShaderNodeValToRGB'); r.color_ramp.elements[0].position = 0.10; r.color_ramp.elements[1].position = 0.22
        r.color_ramp.elements[0].color = (*speck[1], 1); r.color_ramp.elements[1].color = (*color, 1)
        nt.links.new(at.outputs['Object'], v.inputs['Vector']); nt.links.new(v.outputs['Distance'], r.inputs['Fac'])
        nt.links.new(r.outputs['Color'], b.inputs['Base Color'])
    if ribs:                                                            # ribbed rubber down the aisle, worn paler in the middle
        wv = nt.nodes.new('ShaderNodeTexWave'); wv.inputs['Scale'].default_value = 1.0; wv.bands_direction = 'Y'
        mp = nt.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value = (1, 16, 1)             # ribs about 4 cm apart
        r = nt.nodes.new('ShaderNodeValToRGB'); r.color_ramp.elements[0].position = 0.45; r.color_ramp.elements[1].position = 0.6
        r.color_ramp.elements[0].color = (*color, 1); r.color_ramp.elements[1].color = (*(c * 1.9 for c in color), 1)
        nt.links.new(at.outputs['Object'], mp.inputs['Vector']); nt.links.new(mp.outputs['Vector'], wv.inputs['Vector'])
        nt.links.new(wv.outputs['Fac'], r.inputs['Fac']); nt.links.new(r.outputs['Color'], b.inputs['Base Color'])
    if cloth:                                                           # blue seat plush: small woven diamonds, gold and pale blue by turns
        # The pattern lies flat on the cloth: along the seat's width, and up the back or along the cushion (height plus depth).
        # Cut through the cloth in three dimensions it came out as rows of yellow smears (B2108).
        sp = nt.nodes.new('ShaderNodeSeparateXYZ'); nt.links.new(at.outputs['Object'], sp.inputs[0])
        def mth(op, x, y=0.0):
            q = nt.nodes.new('ShaderNodeMath'); q.operation = op
            for k, val in enumerate((x, y)):
                if isinstance(val, (int, float)): q.inputs[k].default_value = val
                else: nt.links.new(val, q.inputs[k])
            return q.outputs[0]
        cell = 0.055
        # On the sides of the cushions and backs it runs along their depth: the width stands still there and drew long smears (B2362).
        ge, sn = nt.nodes.new('ShaderNodeNewGeometry'), nt.nodes.new('ShaderNodeSeparateXYZ'); nt.links.new(ge.outputs['Normal'], sn.inputs[0])
        flank = mth('GREATER_THAN', mth('ABSOLUTE', sn.outputs[0]), 0.62)
        pick = lambda side, flat: mth('ADD', mth('MULTIPLY', flank, side), mth('MULTIPLY', mth('SUBTRACT', 1.0, flank), flat))
        u = mth('DIVIDE', pick(sp.outputs[1], sp.outputs[0]), cell)
        v = mth('DIVIDE', pick(sp.outputs[2], mth('ADD', sp.outputs[1], sp.outputs[2])), cell)
        row = mth('FLOOR', v)
        u = mth('ADD', u, mth('MULTIPLY', row, 0.5))                    # each row half a step along
        d = mth('ADD', mth('ABSOLUTE', mth('SUBTRACT', mth('FRACT', u), 0.5)), mth('ABSOLUTE', mth('SUBTRACT', mth('FRACT', v), 0.5)))
        gold = mth('GREATER_THAN', mth('FLOORED_MODULO', row, 3.0), 1.5)
        def mix(f, A, B, how='MIX'):
            q = nt.nodes.new('ShaderNodeMix'); q.data_type = 'RGBA'; q.blend_type = how
            for key, val in (('Factor', f), ('A', A), ('B', B)):
                sock = q.inputs[key] if key == 'Factor' else q.inputs[6 if key == 'A' else 7]
                if isinstance(val, (int, float, tuple)): sock.default_value = val
                else: nt.links.new(val, sock)
            return q.outputs[2]
        mark = mix(gold, (0.13, 0.23, 0.42, 1), (0.42, 0.27, 0.09, 1))
        c = mix(mth('LESS_THAN', d, 0.2), (0.045, 0.088, 0.21, 1), mark)
        n = nt.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = 190; nt.links.new(at.outputs['Object'], n.inputs['Vector'])
        c = mix(0.45, c, n.outputs['Fac'], 'MULTIPLY')
        n = nt.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = 5; n.inputs['Detail'].default_value = 5; nt.links.new(at.outputs['Object'], n.inputs['Vector'])
        rb = nt.nodes.new('ShaderNodeValToRGB'); rb.color_ramp.elements[0].position = 0.36; rb.color_ramp.elements[1].position = 0.62     # sat on for years
        rb.color_ramp.elements[0].color = (0.74, 0.73, 0.71, 1); nt.links.new(n.outputs['Fac'], rb.inputs['Fac'])
        nt.links.new(mix(1.0, c, rb.outputs['Color'], 'MULTIPLY'), b.inputs['Base Color'])
    if worn:                                                            # uneven grime, long pale scuffs, and dirt kicked up from the floor
        src = b.inputs['Base Color'].links[0].from_socket if b.inputs['Base Color'].is_linked else None
        def noise(scale, detail, stretch, lo, hi, c0, c1):
            mp = nt.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value = stretch; nt.links.new(at.outputs['Object'], mp.inputs['Vector'])
            n = nt.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = scale; n.inputs['Detail'].default_value = detail
            nt.links.new(mp.outputs['Vector'], n.inputs['Vector'])
            q = nt.nodes.new('ShaderNodeValToRGB'); q.color_ramp.elements[0].position, q.color_ramp.elements[1].position = lo, hi
            q.color_ramp.elements[0].color, q.color_ramp.elements[1].color = (c0, c0 * 0.99, c0 * 0.97, 1), (c1, c1, c1, 1)
            nt.links.new(n.outputs['Fac'], q.inputs['Fac']); return q.outputs['Color']
        layers = [noise(4.5, 7, (1, 1, 1), 0.36, 0.62, 1 - worn, 1.0), noise(60, 3, (1, 1, 1), 0.3, 0.7, 1 - worn * 0.5, 1.0),
                  noise(3.0, 2, (4, 4, 46), 0.66, 0.74, 1.0, 1 + worn * 2.5)]
        if low:
            sp = nt.nodes.new('ShaderNodeSeparateXYZ'); nt.links.new(at.outputs['Object'], sp.inputs[0])
            mr = nt.nodes.new('ShaderNodeMapRange'); nt.links.new(sp.outputs[2], mr.inputs['Value'])
            for key, val in (('From Min', FLOOR), ('From Max', FLOOR + 0.42), ('To Min', 0.74), ('To Max', 1.0)): mr.inputs[key].default_value = val
            layers.append(mr.outputs['Result'])
        for q in layers:
            x = nt.nodes.new('ShaderNodeMix'); x.data_type = 'RGBA'; x.blend_type = 'MULTIPLY'; x.inputs['Factor'].default_value = 1.0; x.clamp_result = False
            if src is None: x.inputs[6].default_value = (*color, 1)
            else: nt.links.new(src, x.inputs[6])
            nt.links.new(q, x.inputs[7]); src = x.outputs[2]
        nt.links.new(src, b.inputs['Base Color'])
    return m


M = {
    'floor': mat('floor', (0.078, 0.085, 0.10), 0.75, speck=(85, (0.21, 0.22, 0.24)), worn=0.1),
    'ribs': mat('ribs', (0.07, 0.075, 0.085), 0.8, ribs=True, worn=0.1),
    'step': mat('step', (0.72, 0.47, 0.03), 0.7),
    'wall': mat('wall', (0.42, 0.42, 0.40), 0.6, speck=(110, (0.36, 0.37, 0.37)), worn=0.06, low=True),
    'trim': mat('trim', (0.60, 0.59, 0.55), 0.55),
    'dark': mat('dark', (0.022, 0.023, 0.026), 0.6),
    'dash': mat('dash', (0.045, 0.046, 0.05), 0.7),
    'steel': mat('steel', (0.50, 0.51, 0.52), 0.38),
    'pole': mat('pole', (0.74, 0.46, 0.035), 0.42, worn=0.08),
    'shell': mat('shell', (0.17, 0.18, 0.20), 0.5, worn=0.09),
    'panel': mat('panel', (0.135, 0.142, 0.157), 0.6, worn=0.10),
    'bolt': mat('bolt', (0.42, 0.42, 0.42), 0.4),
    'cloth': mat('cloth', (0.05, 0.1, 0.24), 0.95, cloth=True),
    'light': mat('light', (1, 1, 1), 0.5, glow=7.0),
    'red': mat('red', (0.5, 0.03, 0.02), 0.5),
    'screen': mat('screen', (0.05, 0.16, 0.12), 0.3),
}


# ------------------------------------------------------------------ shapes

def add(bm, m, name):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free()
    me.materials.append(M[m])
    o = bpy.data.objects.new(name, me); sc.collection.objects.link(o); made.append(o)
    return o


def box(m, c, s, bevel=0.0, turn=None, seg=2):
    """A box, c its middle and s its size (x, y, z); turn is a rotation about the bus's x axis in degrees (forward tips the top ahead)."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1)
    bmesh.ops.transform(bm, matrix=Matrix.Diagonal((s[0], s[2], s[1], 1)), verts=bm.verts)
    if bevel:
        bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    if turn: bmesh.ops.rotate(bm, matrix=Matrix.Rotation(math.radians(turn), 3, 'X'), verts=bm.verts)
    bmesh.ops.translate(bm, vec=U(*c), verts=bm.verts)
    o = add(bm, m, 'box')
    if bevel:
        for p in o.data.polygons: p.use_smooth = True
        o.data.set_sharp_from_angle(angle=math.radians(50))
    return o


def tube(m, path, r=0.017, sides=14):
    """A pipe along points in the bus's space."""
    pts = [U(*path[0])]
    for p, q in zip(path, path[1:]):                                    # a ring every 40 cm or less, and one just inside each end, for the light
        p, q = U(*p), U(*q); far = (q - p).length; n = max(1, math.ceil(far / 0.4))
        at = [k / n for k in range(1, n + 1)]
        if far > 0.2: at = sorted(set(at + [0.035 / far, 1 - 0.035 / far]))
        pts += [p.lerp(q, k) for k in at]
    bm = bmesh.new(); rings = []
    up = None
    for i, p in enumerate(pts):
        t = ((pts[min(i + 1, len(pts) - 1)] - p).normalized() + (p - pts[max(i - 1, 0)]).normalized()).normalized()
        a = t.orthogonal().normalized() if up is None else (up - t * up.dot(t)).normalized()
        up = a; b = t.cross(a)
        rings.append([bm.verts.new(p + (a * math.cos(q) + b * math.sin(q)) * r) for q in (2 * math.pi * k / sides for k in range(sides))])
    for A, B in zip(rings, rings[1:]):
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k]))
    bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    o = add(bm, m, 'tube'); tubes.append(o)
    for p in o.data.polygons: p.use_smooth = len(p.vertices) == 4
    return o


def bend(points, r=0.05, n=5):
    """The path with its corners rounded."""
    out = [Vector(points[0])]
    for a, b, c in zip(points, points[1:], points[2:]):
        a, b, c = Vector(a), Vector(b), Vector(c)
        s, e = b + (a - b).normalized() * r, b + (c - b).normalized() * r
        for k in range(n + 1):
            t = k / n
            out.append(s.lerp(b, t).lerp(b.lerp(e, t), t))
    return out + [Vector(points[-1])]


def frame(m, x, y0, y1, z0, z1, w=0.03, deep=0.03):
    """A window seal in a side wall."""
    ym, zm = (y0 + y1) / 2, (z0 + z1) / 2
    for y in (y0 + w / 2, y1 - w / 2): box(m, (x, y, zm), (deep, w, z1 - z0))
    for z in (z0 + w / 2, z1 - w / 2): box(m, (x, ym, z), (deep, y1 - y0 - 2 * w, w))


def slab(m, c, s, r=0.06, round_=0.012, turn=None, step=15, front=(90, 50, 22, 0), back=True):
    """A thin upright board, its corners rounded in outline by r and its edges by round_. front: the steps of its rounded
    edge, in degrees; back: False leaves out the side nobody sees."""
    w, h, d = s[0] / 2, s[1] / 2, s[2] / 2
    out = []
    for cx, cy, q0 in ((w - r, h - r, 0), (-w + r, h - r, 90), (-w + r, -h + r, 180), (w - r, -h + r, 270)):
        out += [(cx + r * math.cos(math.radians(q0 + step * k)), cy + r * math.sin(math.radians(q0 + step * k))) for k in range(90 // step + 1)]
    bm = bmesh.new()
    rings = []
    for z, k in [(sg * (d - round_ * (1 - math.sin(q))), round_ * (1 - math.cos(q))) for sg, qs in ((-1, front), (1, front[::-1] if back else front[-1:])) for q in map(math.radians, qs)]:
        rings.append([bm.verts.new(U(x * (1 - k / w), y * (1 - k / h), z)) for x, y in out])
    for A, B in zip(rings, rings[1:]):
        for k in range(len(A)): bm.faces.new((A[k], A[(k + 1) % len(A)], B[(k + 1) % len(A)], B[k]))
    bm.faces.new(rings[0])
    if back: bm.faces.new(rings[-1])
    if turn: bmesh.ops.rotate(bm, matrix=Matrix.Rotation(math.radians(turn), 3, 'X'), verts=bm.verts)
    bmesh.ops.translate(bm, vec=U(*c), verts=bm.verts)
    o = add(bm, m, 'slab')
    for p in o.data.polygons: p.use_smooth = len(p.vertices) == 4
    return o


signs = []


def sign(card, c, w, h, normal, tip=0.0):
    """A flat card facing along normal (Unity axes), its own material and texture."""
    n = U(*normal).normalized()
    right = Vector((0, 0, 1)).cross(n).normalized()
    up = n.cross(right)
    p = U(*c)
    bm = bmesh.new()
    vs = [bm.verts.new(p + right * (sx * w / 2) + up * (sy * h / 2)) for sx, sy in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    f = bm.faces.new(vs)
    uv = bm.loops.layers.uv.new('UVMap')
    X, Y, W, H = CARDS[card]
    for loop, (u, v) in zip(f.loops, ((0, 1), (1, 1), (1, 0), (0, 0))): loop[uv].uv = ((X + u * W) / 1024, 1 - (Y + v * H) / 1024)
    me = bpy.data.meshes.new('sign'); bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new('sign', me); sc.collection.objects.link(o); signs.append(o)


# ------------------------------------------------------------------ the room

def spans(side):
    """The wall's stretches between doors."""
    if side < 0: return [(TAIL, NOSE)]
    a, b = DOORS
    return [(TAIL, b[0]), (b[1], a[0]), (a[1], NOSE)]


box('floor', (0, FLOOR - 0.02, (TAIL + NOSE) / 2), (1.3, 0.04, NOSE - TAIL))
box('floor', (-0.925, FLOOR - 0.02, (TAIL + NOSE) / 2), (0.55, 0.04, NOSE - TAIL))
for z0, z1 in spans(1): box('floor', (0.925, FLOOR - 0.02, (z0 + z1) / 2), (0.55, 0.04, z1 - z0))
# A ribbed rubber runner down the aisle (B2044: the floor read as one flat gray in build 3738's ride stills).
box('ribs', (0, FLOOR + 0.002, (TAIL + NOSE) / 2 - 0.2), (0.5, 0.004, NOSE - TAIL - 1.0))
for z0, z1 in DOORS:                                                   # one step down at each door
    zm, L = (z0 + z1) / 2, z1 - z0
    box('floor', (0.94, 0.62, zm), (0.58, 0.04, L))
    box('wall', (0.645, 0.745, zm), (0.01, 0.23, L))
    box('step', (0.675, FLOOR - 0.012, zm), (0.05, 0.03, L), 0.006)
    box('step', (1.2, 0.645, zm), (0.05, 0.02, L), 0.006)
    for z in (z0, z1): box('wall', (0.94, 0.75, z), (0.58, 0.26, 0.012))
box('trim', (0, CEIL + 0.02, 0), (1.5, 0.04, NOSE - TAIL))
for x in (-0.31, 0.31): box('dark', (x, CEIL - 0.001, -0.4), (0.012, 0.004, 9.6))
for z in (2.4, -3.0):                                                  # roof hatches
    box('trim', (0, CEIL - 0.012, z), (0.56, 0.03, 0.62), 0.012)
    box('dark', (0, CEIL - 0.03, z), (0.2, 0.012, 0.03), 0.004)
for sd in (-1, 1):
    box('light', (sd * 0.72, CEIL - 0.012, -0.35), (0.13, 0.03, 9.9), 0.012)
    for z in range(-4, 5): box('trim', (sd * 0.72, CEIL - 0.022, z * 1.1 - 0.35), (0.15, 0.03, 0.02))
    # The cove over the windows, where the cards are.
    a, b = Vector((sd * 0.80, CEIL)), Vector((sd * WALL, HEAD - 0.02))
    mid, d = (a + b) / 2, b - a
    bm = bmesh.new()
    vs = [bm.verts.new(U(p.x, p.y, z)) for p, z in ((a, TAIL), (b, TAIL), (b, NOSE), (a, NOSE))]
    bm.faces.new(vs if sd > 0 else vs[::-1]); add(bm, 'trim', 'cove')
    box('steel', (sd * (WALL - 0.012), HEAD - 0.02, 0), (0.03, 0.022, NOSE - TAIL), 0.008)
    n = Vector((-d.y, d.x)) if sd < 0 else Vector((d.y, -d.x))
    if n.y > 0: n = -n
    n.normalize()
    names = ['market', 'feed', 'theater', 'vet']
    for k, z in enumerate([3.9 - 0.95 * i for i in range(10)]):
        if k in (4, 8) and sd > 0: continue
        sign(names[(k + (2 if sd > 0 else 0)) % 4], (mid.x + n.x * 0.006, mid.y + n.y * 0.006, z), 0.82, 0.30, (n.x, n.y, 0))
    # Walls: panels under the windows, a ledge, a heater along the floor, posts and seals.
    for z0, z1 in spans(sd):
        zm, L = (z0 + z1) / 2, z1 - z0
        box('wall', (sd * (WALL + 0.02), (FLOOR + SILL) / 2, zm), (0.04, SILL - FLOOR, L))
        box('steel', (sd * (WALL - 0.006), SILL - 0.01, zm), (0.047, 0.028, L), 0.01)              # clear of the window seats' shells, which end 1.163 from the middle
        box('steel', (sd * (WALL - 0.035), FLOOR + 0.07, zm), (0.07, 0.12, L), 0.012)
        box('dark', (sd * (WALL - 0.005), 1.36, zm), (0.014, 0.018, L))
        edges = sorted([p for p in POSTS if z0 + 0.1 < p < z1 - 0.1] + [z0, z1])
        for p, q in zip(edges, edges[1:]):
            lo = p + (0.07 if p in POSTS else 0.04); hi = q - (0.07 if q in POSTS else 0.04)
            if hi - lo < 0.2: box('trim', (sd * (WALL + 0.02), (SILL + HEAD) / 2, (p + q) / 2), (0.05, HEAD - SILL, q - p)); continue
            frame('dark', sd * (WALL + 0.012), SILL, HEAD - 0.02, lo, hi)
            box('dark', (sd * (WALL + 0.012), 2.5, (lo + hi) / 2), (0.022, 0.03, hi - lo - 0.05))    # the top part slides open
            box('steel', (sd * (WALL - 0.004), 2.5, hi - 0.12), (0.014, 0.03, 0.07), 0.005)
        for p in edges:
            w = 0.14 if p in POSTS else 0.09
            box('trim', (sd * (WALL + 0.012), (SILL + HEAD) / 2, p), (0.055, HEAD - SILL, w), 0.012)
for z0, z1 in DOORS:                                                   # two glazed leaves each
    zm = (z0 + z1) / 2
    box('trim', (WALL + 0.0, 2.74, zm), (0.1, 0.13, z1 - z0), 0.012)
    sign('exit', (WALL - 0.058, 2.74, zm), 0.22, 0.10, (-1, 0, 0))
    for a, b in ((z0 + 0.02, zm - 0.008), (zm + 0.008, z1 - 0.02)):
        frame('dark', WALL + 0.02, 0.64, 2.68, a, b, 0.055, 0.045)
        box('dark', (WALL + 0.02, 1.46, (a + b) / 2), (0.04, 0.05, b - a - 0.08))
        tube('pole', bend([(WALL + 0.0, 1.0, (a + b) / 2 - 0.2), (WALL - 0.06, 1.0, (a + b) / 2 - 0.2), (WALL - 0.06, 1.0 + 0.36, (a + b) / 2 + 0.2), (WALL + 0.0, 1.36, (a + b) / 2 + 0.2)], 0.04), 0.012, 8)
    box('red', (WALL - 0.05, 2.62, z0 - 0.05), (0.03, 0.09, 0.07), 0.008)
# Front and back walls.
box('dash', (0, 1.2, NOSE), (2.4, 0.66, 0.04))
box('trim', (0, 2.89, NOSE), (2.4, 0.2, 0.05))
for sd in (-1, 1): box('trim', (sd * 1.16, 2.15, NOSE), (0.12, 1.3, 0.06), 0.012)
box('dark', (0, 1.55, NOSE - 0.01), (2.24, 0.04, 0.05)); box('dark', (0, 2.79, NOSE - 0.01), (2.24, 0.04, 0.05))
box('wall', (0, (FLOOR + 1.95) / 2, TAIL), (2.4, 1.95 - FLOOR, 0.04))
box('trim', (0, 2.88, TAIL), (2.4, 0.22, 0.05))
for sd in (-1, 1): box('trim', (sd * 1.1, 2.35, TAIL), (0.24, 0.84, 0.05), 0.012)
box('dark', (0, 1.97, TAIL + 0.01), (2.0, 0.04, 0.04)); box('dark', (0, 2.76, TAIL + 0.01), (2.0, 0.04, 0.04))
# The driver's place, on the left.
box('dash', (-0.42, 1.3, 5.68), (1.5, 0.84, 0.44), 0.05, seg=3)
box('dash', (-0.66, 1.72, 5.56), (0.72, 0.14, 0.3), 0.045, turn=-14, seg=3)
box('screen', (-0.66, 1.735, 5.405), (0.36, 0.075, 0.012), 0.004, turn=-14)
box('dash', (0.75, 1.1, 5.78), (0.9, 0.46, 0.24), 0.04)
tube('dark', [(-0.66, 1.2, 5.45), (-0.66, 1.6, 5.17)], 0.035)
ring = [(-0.66 + 0.225 * math.cos(q), 1.62 + 0.225 * math.sin(q) * 0.5, 5.16 + 0.225 * math.sin(q) * 0.866) for q in (2 * math.pi * k / 28 for k in range(29))]
tube('dark', ring, 0.016, 8)
for q in (0.2, math.pi - 0.2, -math.pi / 2):
    tube('dark', [(-0.66, 1.6, 5.17), (-0.66 + 0.22 * math.cos(q), 1.62 + 0.11 * math.sin(q), 5.16 + 0.19 * math.sin(q))], 0.012, 8)
box('shell', (-0.66, 1.08, 4.72), (0.3, 0.4, 0.3), 0.04)
box('cloth', (-0.66, 1.33, 4.74), (0.48, 0.11, 0.46), 0.045, seg=3)
box('cloth', (-0.66, 1.72, 4.5), (0.48, 0.72, 0.1), 0.045, turn=-8, seg=3)
box('cloth', (-0.66, 2.13, 4.44), (0.28, 0.16, 0.08), 0.035, turn=-8, seg=3)
box('wall', (-0.7, 1.42, 4.28), (1.0, 1.08, 0.035), 0.01)              # the screen behind the driver
tube('pole', [(-0.19, FLOOR, 4.28), (-0.19, CEIL, 4.28)])
tube('steel', bend([(-1.18, 1.98, 4.28), (-1.18, 2.55, 4.28), (-0.22, 2.55, 4.28), (-0.22, 1.98, 4.28)], 0.08), 0.012, 8)
box('steel', (0.18, 1.35, 5.1), (0.26, 0.95, 0.24), 0.03, seg=3)       # the fare box (rides are free, but every bus has one)
box('screen', (0.18, 1.79, 4.979), (0.17, 0.1, 0.012), 0.004)
sign('sign', (0, 2.88, NOSE - 0.03), 1.1, 0.17, (0, 0, -1))
sign('map', (-0.7, 1.72, 4.254), 0.92, 0.2, (0, 0, -1))
sign('hold', (-0.7, 1.4, 4.254), 0.26, 0.26, (0, 0, -1))


# ------------------------------------------------------------------ seats

people = []


def seat(x, z, aisle):
    """One seat facing the nose: a gray shell, a plush cushion and back."""
    first = len(made)
    box('shell', (x, FLOOR + 0.375, z), (0.43, 0.05, 0.43), 0.02)
    box('cloth', (x, FLOOR + 0.425, z + 0.01), (0.405, 0.075, 0.41), 0.032, seg=4)
    for o in (slab('shell', (x, FLOOR + 0.70, z - 0.262), (0.435, 0.66, 0.035), 0.075, 0.0165, turn=-9, step=10, front=(90, 66, 44, 21, 0)),
              slab('cloth', (x, FLOOR + 0.70, z - 0.225), (0.40, 0.59, 0.065), 0.07, 0.026, turn=-9, step=10),
              slab('panel', (x, FLOOR + 0.69, z - 0.2815), (0.33, 0.50, 0.007), 0.05, 0.003, turn=-9, front=(90, 0), back=False),          # the molded panel on its back (B2108)
              *(slab('bolt', (x + bx, FLOOR + 0.69 + by * 0.988, z - 0.2855 - by * 0.156), (0.016, 0.016, 0.004), 0.0079, 0.0015, turn=-9, step=18, front=(0,), back=False) for bx in (-0.14, 0.14) for by in (-0.225, 0.225))):
        for v in o.data.vertices:                                       # molded: the sides wrap forward a little (B2044)
            k = (v.co.x + x) / 0.22
            v.co.y -= 0.035 * k * k
    seats.append((0, first, len(made)))
    if aisle:
        s = aisle
        tube('pole', bend([(x + s * 0.19, FLOOR + 0.96, z - 0.29), (x + s * 0.19, FLOOR + 1.12, z - 0.315), (x - s * 0.02, FLOOR + 1.12, z - 0.315), (x - s * 0.02, FLOOR + 1.0, z - 0.29)], 0.055, 8), 0.0145, 14)


for sd in (-1, 1):
    for i, z in enumerate(ROWS[sd]):
        outer, inner = sd * 0.945, sd * 0.505
        seat(outer, z, 0); seat(inner, z, -sd)
        tube('steel', bend([(sd * 1.17, FLOOR + 0.33, z), (sd * 0.42, FLOOR + 0.33, z), (sd * 0.42, FLOOR, z - 0.03)], 0.06), 0.02)
        tube('steel', [(sd * 0.42, FLOOR + 0.008, z - 0.17), (sd * 0.42, FLOOR + 0.008, z + 0.13)], 0.018, 8)
        people += [dict(x=outer, z=round(z, 3), side=sd, row=i, window=True), dict(x=inner, z=round(z, 3), side=sd, row=i, window=False)]
        if i % 2 == 0: tube('pole', [(sd * 0.30, FLOOR + 1.12, z - 0.315), (sd * 0.30, CEIL, z - 0.315)])
        if i % 2 == 0: tube('pole', [(sd * 0.30, FLOOR + 1.12, z - 0.315), (sd * 0.33, FLOOR + 1.12, z - 0.315)], 0.012, 8)
box('shell', (0, FLOOR + 0.18, BENCH), (2.38, 0.36, 0.5), 0.02)
for k in range(5):
    seat(-0.92 + 0.46 * k, BENCH, 0)
    people.append(dict(x=round(-0.92 + 0.46 * k, 3), z=BENCH, side=0, row=99, window=k in (0, 4)))
for z in (3.6, -3.9):                                                  # wheel boxes
    for sd in (-1, 1): box('wall', (sd * 1.02, FLOOR + 0.14, z), (0.36, 0.3, 1.0), 0.04)
# Screens by the doors, floor-to-ceiling poles, ceiling rails and straps.
for z in (0.42, -1.2, 4.12):
    box('wall', (0.82, 1.3, z), (0.74, 0.62, 0.03), 0.01)
    tube('pole', bend([(0.43, FLOOR, z), (0.43, 1.75, z), (1.17, 1.75, z)], 0.08))
    tube('pole', [(0.43, 1.7, z), (0.43, CEIL, z)])
sign('seats', (0.82, 1.42, -1.228), 0.5, 0.125, (0, 0, -1))
sign('seats', (0.82, 1.42, 0.392), 0.5, 0.125, (0, 0, -1))
stand = []
for sd in (-1, 1):
    tube('pole', bend([(sd * 0.44, CEIL, 4.0), (sd * 0.44, 2.78, 4.0), (sd * 0.44, 2.78, -4.9), (sd * 0.44, CEIL, -4.9)], 0.07), 0.016)
    for z in (2.0, -0.4, -2.8): tube('pole', [(sd * 0.44, CEIL, z), (sd * 0.44, 2.78, z)], 0.012, 8)
    for i in range(13):
        z = 3.5 - i * 0.62
        box('dark', (sd * 0.44, 2.66, z), (0.004, 0.26, 0.026))
        tri = [(sd * 0.44, 2.535, z), (sd * 0.44, 2.43, z + 0.062), (sd * 0.44, 2.43, z - 0.062), (sd * 0.44, 2.535, z)]
        tube('trim', bend(tri, 0.018, 3), 0.0085, 8)
        stand.append(dict(x=sd * 0.44, y=2.43, z=round(z, 3)))


# ------------------------------------------------------------------ one mesh, one texture

# Every seat is the same shapes, so each face knows its seat and its number in it, to share the first one's place in the picture.
for o in made:
    for name, v in (('seat', 0), ('face', 0), ('round', 1 if o in tubes else 0)):
        at = o.data.attributes.new(name, 'INT', 'FACE'); at.data.foreach_set('value', np.full(len(o.data.polygons), v, np.int32))
for k, (_, a, b) in enumerate(seats):
    n = 0
    for o in made[a:b]:
        c = len(o.data.polygons)
        o.data.attributes['seat'].data.foreach_set('value', np.full(c, k + 1, np.int32))
        o.data.attributes['face'].data.foreach_set('value', np.arange(n, n + c, dtype=np.int32)); n += c
        if o.name.startswith('slab'): o.data.attributes['round'].data.foreach_set('value', np.array([len(p.vertices) == 4 for p in o.data.polygons], np.int32))
    assert n == (EACH if k else n), 'the seats differ'
    EACH = n
for o in bpy.data.objects: o.select_set(o in made)
bpy.context.view_layer.objects.active = made[0]
bpy.ops.object.join()
bus = bpy.context.view_layer.objects.active
bus.name = 'Bus_Inside'
bm = bmesh.new(); bm.from_mesh(bus.data)
gone = []
for f in bm.faces:                                                     # what nobody inside can see
    c, n = f.calc_center_median(), f.normal
    if (abs(c.x) > WALL + 0.03 and c.x * n.x > 0 and abs(n.x) > 0.9) or (c.z < FLOOR - 0.03 and n.z < -0.9) or (c.z > CEIL + 0.03 and n.z > 0.9) \
            or (abs(c.y) > NOSE + 0.01 and c.y * n.y > 0 and abs(n.y) > 0.9): gone.append(f)
bmesh.ops.delete(bm, geom=gone, context='FACES'); bm.to_mesh(bus.data); bm.free()
while bus.data.uv_layers: bus.data.uv_layers.remove(bus.data.uv_layers[0])
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=2.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
# More of the picture for what sits near the eye, less for the ceiling, the walls and what is under the seats (B2108).
share = dict(cloth=2.6, panel=2.2, shell=1.35, pole=1.5, trim=0.75, wall=0.9, floor=1.0, dark=0.7, steel=0.8, light=0.35)
want = np.array([share.get(m.name.split('.')[0], 1.0) for m in bus.data.materials])
co = np.empty(len(bus.data.loops) * 2, np.float32); bus.data.uv_layers[0].data.foreach_get('uv', co); co = co.reshape(-1, 2)
which = np.empty(len(bus.data.polygons), np.int32); bus.data.polygons.foreach_get('material_index', which)
count = np.empty(len(bus.data.polygons), np.int32); bus.data.polygons.foreach_get('loop_total', count)
seat, face = np.empty(len(which), np.int32), np.empty(len(which), np.int32)
bus.data.attributes['seat'].data.foreach_get('value', seat); bus.data.attributes['face'].data.foreach_get('value', face)
co *= (want[which] * np.where(seat > 0, 1.9, 1.0))[np.repeat(np.arange(len(which)), count)][:, None]
bus.data.uv_layers[0].data.foreach_set('uv', co.ravel())
bus.data.polygons.foreach_set('hide', seat > 1)                         # the first seat stands for all of them
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.pack_islands(rotate=True, margin_method='FRACTION', margin=5.0 / SIZE, shape_method='AABB')
bpy.ops.mesh.reveal(); bpy.ops.object.mode_set(mode='OBJECT')
co = np.empty(len(bus.data.loops) * 2, np.float32); bus.data.uv_layers[0].data.foreach_get('uv', co); co = co.reshape(-1, 2)
start = np.empty(len(which), np.int32); bus.data.polygons.foreach_get('loop_start', start)
loops = lambda f: np.concatenate([np.arange(start[q], start[q] + count[q]) for q in f])
member = {k: np.flatnonzero(seat == k)[np.argsort(face[seat == k])] for k in range(1, len(seats) + 1)}
SPOT = co[loops(member[1])].copy()


def stand_in(k):
    """Seat k alone has the seats' place in the picture (the others' faces lie outside it); 0: all of them share it."""
    for q, f in member.items(): co[loops(f)] = SPOT if k in (0, q) else SPOT - 3
    bus.data.uv_layers[0].data.foreach_set('uv', co.ravel())


stand_in(1); print('UV', co[loops(np.flatnonzero(seat <= 1))].min(0), co[loops(np.flatnonzero(seat <= 1))].max(0))
tally = {}
for q in bus.data.polygons: tally[q.material_index] = tally.get(q.material_index, 0) + len(q.vertices) - 2
print('BY', {bus.data.materials[k].name: n for k, n in tally.items()})
print('RESULT', len(bus.data.vertices), 'vertices', sum(len(p.vertices) - 2 for p in bus.data.polygons), 'triangles', len(people), 'seats')

# What each face is made of, in its vertex color, for the fine grain that the picture is too coarse for (CityLife/BusRoom, B2580): red cloth,
# green rubber floor, blue painted panels and plastic. Metal, lamps and screens have none.
KIND = {'cloth': (1, 0, 0, 1), 'floor': (0, 1, 0, 1), 'ribs': (0, 1, 0, 1), 'shell': (0, 0, 1, 1), 'panel': (0, 0, 1, 1), 'wall': (0, 0, 1, 1), 'trim': (0, 0, 1, 1), 'dark': (0, 0, 1, 1), 'dash': (0, 0, 1, 1)}
grain = bus.data.color_attributes.new('Grain', 'FLOAT_COLOR', 'CORNER')
grain.data.foreach_set('color', np.repeat(np.array([KIND.get(m.name.split('.')[0], (0, 0, 0, 1)) for m in bus.data.materials], np.float32)[which], count, axis=0).ravel())

w = bpy.data.worlds.new('sky'); sc.world = w; w.use_nodes = True      # daylight through the windows: bright above, street gray below
nt = w.node_tree
tc, sep, ramp = nt.nodes.new('ShaderNodeTexCoord'), nt.nodes.new('ShaderNodeSeparateXYZ'), nt.nodes.new('ShaderNodeValToRGB')
nt.links.new(tc.outputs['Generated'], sep.inputs[0]); nt.links.new(sep.outputs[2], ramp.inputs[0])
e = ramp.color_ramp.elements
e[0].position, e[0].color = 0.0, (0.20, 0.20, 0.20, 1)
e[1].position, e[1].color = 0.12, (0.95, 1.0, 1.08, 1)
nt.links.new(ramp.outputs[0], nt.nodes['Background'].inputs[0]); nt.nodes['Background'].inputs[1].default_value = 1.35
sc.render.engine = 'CYCLES'; sc.cycles.samples = SAMPLES; sc.cycles.use_denoising = False
sc.cycles.max_bounces = 6; sc.cycles.sample_clamp_indirect = 4
sc.view_settings.view_transform = 'Standard'
from PIL import Image, ImageFilter                                     # noqa: E402
bpy.ops.object.select_all(action='DESELECT'); bus.select_set(True); bpy.context.view_layer.objects.active = bus
nodes = [m.node_tree.nodes.new('ShaderNodeTexImage') for m in bus.data.materials]


def bake(size, samples, what):
    im = bpy.data.images.new('bake', size, size, float_buffer=True)
    for m, n in zip(bus.data.materials, nodes): n.image = im; m.node_tree.nodes.active = n
    sc.cycles.samples = samples
    sc.render.bake.margin = 0
    bpy.ops.object.bake(type='EMIT' if what == {'EMIT'} else 'DIFFUSE', pass_filter=what)
    a = np.empty(size * size * 4, np.float32); im.pixels.foreach_get(a)
    return a.reshape(size, size, 4)[::-1].copy()


def spread(a, on, times, soft=False):
    """Colors spread past the edges of their patch (or, soft, averaged with their neighbors inside it)."""
    a = a * on[..., None]; on = on.astype(np.float32)
    for _ in range(times):
        A, O = np.zeros_like(a), np.zeros_like(on)
        for dy, dx, k in ((0, 0, 4), (0, 1, 2), (0, -1, 2), (1, 0, 2), (-1, 0, 2), (1, 1, 1), (1, -1, 1), (-1, 1, 1), (-1, -1, 1)):
            A += k * np.roll(a * on[..., None], (dy, dx), (0, 1)); O += k * np.roll(on, (dy, dx), (0, 1))
        new = A / np.maximum(O, 1e-6)[..., None]
        a = new * (on > 0)[..., None] if soft else np.where((on > 0)[..., None], a, new)
        if not soft: on = ((on > 0) | (O > 0)).astype(np.float32)
    return a


# The light on its own, smoothed, then the colors at full size on top. The seats get the mean of six of them, on both sides
# of the bus, by the window and the aisle.
picked = [q for q in (5, 6, 11, 12, 25, 26)]
lum = 0
for q in picked:
    stand_in(q); lum = lum + bake(SIZE // 2, max(8, SAMPLES // 3), {'DIRECT', 'INDIRECT'}) / len(picked)
light = spread(spread(lum[..., :3], lum[..., 3] > 0.5, 10, soft=True), lum[..., 3] > 0.5, 6)
light = np.stack([np.asarray(Image.fromarray(light[..., k]).resize((SIZE, SIZE), Image.BILINEAR)) for k in range(3)], -1)
stand_in(5)
col = bake(SIZE, 8, {'COLOR'})
emit = bake(SIZE, 1, {'EMIT'})
# Poles, handles and straps: the light at each corner of the mesh, blended between them, so it has no seams.
ring = bus.data.color_attributes.new('ring', 'FLOAT_COLOR', 'POINT'); bus.data.color_attributes.active_color = ring
sc.cycles.samples = SAMPLES * 2
bpy.ops.object.bake(type='DIFFUSE', pass_filter={'DIRECT', 'INDIRECT'}, target='VERTEX_COLORS')
at = np.empty(len(bus.data.vertices) * 4, np.float32); ring.data.foreach_get('color', at); at = at.reshape(-1, 4)
corner = np.empty(len(bus.data.loops), np.int32); bus.data.loops.foreach_get('vertex_index', corner)
at[corner[loops(member[5])]] = np.mean([at[corner[loops(member[q])]] for q in picked], axis=0)       # the seats: the same mean as their flat parts
ring.data.foreach_set('color', at.ravel())
mask = bus.data.color_attributes.new('mask', 'FLOAT_COLOR', 'CORNER')
is_round = np.empty(len(which), np.int32); bus.data.attributes['round'].data.foreach_get('value', is_round)
mask.data.foreach_set('color', np.repeat(np.repeat(is_round, count).astype(np.float32), 4))
def show(name):
    for m in bus.data.materials:
        t = m.node_tree; em, vc = t.nodes.new('ShaderNodeEmission'), t.nodes.new('ShaderNodeVertexColor'); vc.layer_name = name
        t.links.new(vc.outputs['Color'], em.inputs['Color']); t.links.new(em.outputs[0], next(n for n in t.nodes if n.type == 'OUTPUT_MATERIAL').inputs['Surface'])
show('ring'); rings = spread(*(lambda q: (q[..., :3], q[..., 3] > 0.5))(bake(SIZE, 1, {'EMIT'})), 6)
show('mask'); on = bake(SIZE, 1, {'EMIT'}); on = spread(on[..., :3], on[..., 3] > 0.5, 6)[..., :1]
light = light * (1 - on) + rings * on
stand_in(0)
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * light * GAIN + spread(emit[..., :3], emit[..., 3] > 0.5, 6)
a = a / (1 + a * 0.18)
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
os.makedirs(OUT + '/Art', exist_ok=True)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Art/Bus_Inside_col.jpg', quality=93, subsampling=0)

# ------------------------------------------------------------------ files

inside, cards = bpy.data.materials.new('Bus_Inside'), bpy.data.materials.new('Bus_Signs')
for name in ('ring', 'mask', 'seat', 'face', 'round'): bus.data.attributes.remove(bus.data.attributes[name])
bus.data.materials.clear(); bus.data.materials.append(inside)
for p in bus.data.polygons: p.material_index = 0
bpy.ops.object.select_all(action='DESELECT')
for o in signs: o.data.materials.append(cards); o.select_set(True)
bpy.context.view_layer.objects.active = signs[0]; bpy.ops.object.join()
signs[0].name = 'Bus_Signs'
bus.select_set(True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/bi/bus.blend')
bpy.ops.export_scene.fbx(filepath=f'{OUT}/Art/Bus_Inside.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
os.makedirs(OUT + '/Data', exist_ok=True)
json.dump(dict(floor=FLOOR, seatTop=round(FLOOR + 0.455, 3), seats=people, straps=stand), open(OUT + '/Data/bus_seats.json', 'w'), indent=0)
