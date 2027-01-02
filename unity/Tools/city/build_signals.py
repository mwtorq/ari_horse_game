"""Traffic signals for the city crossings (B2056): a galvanized steel pole with a mast arm over the lane, a three-lamp
signal head hanging from the arm with a yellow-bordered backplate, a second head on the pole, two walk/don't-walk heads
facing the two crosswalks at that corner, and push buttons.

    python3 -I unity/Tools/city/build_signals.py [texture size] [samples]        (Blender's bpy module; under a minute)

Writes unity/Assets/CityLife/Art/Traffic_Signal.fbx (Signal_Pole, standing on y = 0 at the pole's foot, the heads
facing -z and the arm reaching toward -x, and Signal_Pole_LOD1, the same pole in about a fifth of the triangles for
farther off, and Signal_Light, the street light that two poles of each crossing carry, B2210), Traffic_Signal_col.jpg (color with soft shade baked in) and
unity/Assets/CityLife/Data/signal_lenses.json: where each lamp's face is, in the model's own space (Unity axes), which
lamp it is (0 red, 1 amber, 2 green, 3 walk head for crossing along x, 4 walk head for crossing along z) and which way
it faces (0 toward -z, 1 toward -x). The lamps themselves are drawn in Unity (CityLife/Signal shader), lit in step
with the crossing's light cycle, so they are not in the model.
"""
import json
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('SIGNAL_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife/Art')     # SIGNAL_OUT=dir writes a trial copy
DATA = os.path.normpath(HERE + '/../../Assets/CityLife/Data')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 and not sys.argv[1].startswith('-') else 2048
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 and not sys.argv[2].startswith('-') else 48
PREVIEW = '--preview' in sys.argv
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's
made = []
lenses = []


def mat(name, color, rough=0.5, metal=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    return m


M = {k: mat(k, *v) for k, v in {
    'galv': ((0.40, 0.41, 0.41), 0.5), 'galv2': ((0.33, 0.34, 0.34), 0.55), 'black': ((0.03, 0.03, 0.033), 0.5),
    'slot': ((0.008, 0.008, 0.009), 0.8),
    'yellow': ((0.78, 0.56, 0.02), 0.4), 'concrete': ((0.2, 0.19, 0.175), 0.95), 'button': ((0.62, 0.48, 0.04), 0.45),
    'steel': ((0.5, 0.5, 0.5), 0.35), 'white': ((0.78, 0.78, 0.76), 0.5)}.items()}


def weather(name, dark, pale, cells=0.0, streaks=0.0, dust=0.0, foot=0.0):
    """Years outdoors on a plain color (B2239): the crystal pattern of galvanized steel, runs of dirt down the sides, dust on
    what faces up, and grime and scuffs on the lowest meter."""
    nt = M[name].node_tree; b = nt.nodes['Principled BSDF']; base = tuple(b.inputs['Base Color'].default_value)[:3]
    N = lambda t, **k: [setattr(n, a, v) for n in [nt.nodes.new('ShaderNode' + t)] for a, v in k.items()] and nt.nodes[-1] or nt.nodes[-1]
    L = nt.links.new; co = N('TexCoord'); sep = N('SeparateXYZ'); L(co.outputs['Object'], sep.inputs[0])

    def noise(scale, detail=4, rough=0.6):
        mp = N('Mapping'); mp.inputs['Scale'].default_value = scale; L(co.outputs['Object'], mp.inputs[0])
        n = N('TexNoise'); n.inputs['Scale'].default_value = 1; n.inputs['Detail'].default_value = detail; n.inputs['Roughness'].default_value = rough
        L(mp.outputs[0], n.inputs[0]); return n.outputs[0]

    def ramp(x, a, b, lo=0.0, hi=1.0):
        m = N('MapRange'); m.inputs['From Min'].default_value = a; m.inputs['From Max'].default_value = b
        m.inputs['To Min'].default_value = lo; m.inputs['To Max'].default_value = hi; L(x, m.inputs[0]); return m.outputs[0]

    def times(x, y):
        m = N('Math', operation='MULTIPLY'); L(x, m.inputs[0]); L(y, m.inputs[1]) if not isinstance(y, float) else setattr(m.inputs[1], 'default_value', y); return m.outputs[0]

    col = N('RGB').outputs[0]; col.default_value = (*base, 1)

    def over(c, f):
        nonlocal col
        m = N('MixRGB'); m.inputs[2].default_value = (*c, 1); L(col, m.inputs[1]); L(f, m.inputs[0]); col = m.outputs[0]
    over(pale, ramp(noise((3, 3, 2.2)), 0.42, 0.68, 0, 0.55))                      # broad pale and dull patches
    if cells:
        v = N('TexVoronoi'); v.inputs['Scale'].default_value = 42; L(co.outputs['Object'], v.inputs['Vector'])
        g = N('SeparateColor'); L(v.outputs['Color'], g.inputs[0])
        over(pale, ramp(g.outputs[0], 0.55, 1.0, 0, cells)); over(dark, ramp(g.outputs[1], 0.55, 1.0, 0, cells * 0.8))
    if streaks: over(dark, times(ramp(noise((46, 46, 0.9), 3), 0.52, 0.72, 0, streaks), ramp(noise((5, 5, 1.1), 2), 0.35, 0.6)))
    if dust:
        ge = N('NewGeometry'); up = N('SeparateXYZ'); L(ge.outputs['Normal'], up.inputs[0])
        over((0.2, 0.19, 0.17), times(ramp(up.outputs[2], 0.1, 0.95, 0.12, dust), ramp(noise((14, 14, 14)), 0.3, 0.65)))
    if foot:
        over((0.11, 0.095, 0.075), times(ramp(sep.outputs[2], 0.95, 0.12, 0, foot), ramp(noise((17, 17, 9), 6, 0.7), 0.40, 0.60)))
        over((0.2, 0.085, 0.03), times(ramp(sep.outputs[2], 0.24, 0.10, 0, 0.75), ramp(noise((30, 30, 12), 5, 0.7), 0.52, 0.62)))     # rust where it meets its plate
    L(col, b.inputs['Base Color'])


weather('galv', (0.22, 0.22, 0.215), (0.52, 0.53, 0.53), cells=0.5, streaks=0.5, foot=0.8)
weather('galv2', (0.17, 0.17, 0.165), (0.45, 0.46, 0.46), cells=0.45, streaks=0.3, dust=0.3, foot=0.8)
weather('black', (0.015, 0.015, 0.016), (0.052, 0.052, 0.054), streaks=0.4, dust=0.75)
weather('button', (0.25, 0.17, 0.02), (0.72, 0.56, 0.08), streaks=0.5)
weather('white', (0.42, 0.40, 0.36), (0.82, 0.82, 0.8), streaks=0.3)


def add(bm, m, smooth=True):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new('p'); bm.to_mesh(me); bm.free(); me.materials.append(M[m])
    o = bpy.data.objects.new('p', me); sc.collection.objects.link(o); made.append(o)
    for p in me.polygons: p.use_smooth = smooth
    me.set_sharp_from_angle(angle=math.radians(40))
    return o


def box(m, c, s, bevel=0.0, seg=1):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1)
    bmesh.ops.transform(bm, matrix=Matrix.Diagonal((s[0], s[2], s[1], 1)), verts=bm.verts)
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    bmesh.ops.translate(bm, vec=U(*c), verts=bm.verts)
    return add(bm, m)


def turned(m, prof, c=(0, 0, 0), axis='y', sides=12, a0=0.0, a1=2 * math.pi, closed=True):
    """A shape turned from (along, radius) points around the y axis (or lying along x or z) through c; a part of a
    full turn (a0 to a1) when not closed."""
    bm = bmesh.new(); rings = []
    n = sides if closed else sides + 1
    for h, r in prof:
        ring = []
        for k in range(n if r > 1e-6 else 1):
            q = a0 + (a1 - a0) * k / sides
            a, b = r * math.cos(q), r * math.sin(q)
            p = (a, h, b) if axis == 'y' else (h, a, b) if axis == 'x' else (a, b, h)
            ring.append(bm.verts.new(U(c[0] + p[0], c[1] + p[1], c[2] + p[2])))
        rings.append(ring)
    for A, B in zip(rings, rings[1:]):
        for k in range(sides):
            vs = []
            for v in (A[k % len(A)], A[(k + 1) % len(A)], B[(k + 1) % len(B)], B[k % len(B)]):
                if v not in vs: vs.append(v)
            if len(vs) >= 3: bm.faces.new(vs)
    return add(bm, m)


VISOR_DEPTH = 0.22


def visor_reach(q_deg, depth=VISOR_DEPTH):
    """How far the hood reaches out at this angle round the lamp (90 = the top): a cutaway visor, full depth over the
    top and cut back toward its lower ends, so the lit lamp shows from the sidewalk as well as from the lane (B2074)."""
    t = abs(q_deg - 90.0) / 125.0
    return depth * (1.0 - 0.8 * t ** 1.2)


def visor(c, facing, r=0.152):
    """The hood over a lamp: the top two thirds of a thin tube reaching out from the lamp, open below, cut back at
    the sides."""
    bm = bmesh.new()
    rings = [[], []]
    for k in range(13):
        qd = -35 + 250 * k / 12
        q = math.radians(qd)
        a, b = r * math.cos(q), r * math.sin(q)
        for ring, d in zip(rings, (0.0, visor_reach(qd))):
            p = (c[0] + a, c[1] + b, c[2] - d) if facing == 0 else (c[0] - d, c[1] + b, c[2] + a)
            ring.append(bm.verts.new(U(*p)))
    lay = bm.faces.layers.int.new('hood')                                   # which strip, for the far version
    for k in range(12):
        bm.faces.new((rings[0][k], rings[0][k + 1], rings[1][k + 1], rings[1][k]))[lay] = k + 1
    bmesh.ops.solidify(bm, geom=bm.faces[:], thickness=0.006)
    for f in bm.faces:
        if f[lay] == 0: f[lay] = -1                                          # its other skin and edge: near only
    return add(bm, 'black')


def head(x, y_top, z, facing, backplate):
    """A three-lamp signal head (red over amber over green) whose top is at y_top, facing -z (0) or -x (1)."""
    for i in range(3):
        yc = y_top - 0.18 - i * 0.36
        s = (0.36, 0.355, 0.26) if facing == 0 else (0.26, 0.355, 0.36)
        box('black', (x, yc, z), s, 0.03)
        if facing == 0:
            ring = turned('black', [(-0.13, 0.162), (-0.146, 0.162), (-0.146, 0.139), (-0.135, 0.139)], (x, yc, z), 'z', 14)
            visor((x, yc, z - 0.146), 0)
            lenses.append({'kind': i, 'x': x, 'y': yc, 'z': z - 0.137, 'face': 0, 'r': 0.138, 'hood': VISOR_DEPTH})
        else:
            ring = turned('black', [(-0.13, 0.162), (-0.146, 0.162), (-0.146, 0.139), (-0.135, 0.139)], (x, yc, z), 'x', 14)
            visor((x - 0.146, yc, z), 1)
            lenses.append({'kind': i, 'x': x - 0.137, 'y': yc, 'z': z, 'face': 1, 'r': 0.138, 'hood': VISOR_DEPTH})
    yc = y_top - 0.54
    box('black', (x, y_top + 0.015, z), (0.3, 0.03, 0.2), 0.01)                 # top cap
    box('black', (x, y_top - 1.095, z), (0.3, 0.03, 0.2), 0.01)                 # bottom cap
    if backplate:
        w, h, t = 0.72, 1.44, 0.018
        bz = z + 0.14
        box('black', (x, yc, bz), (w, h, t), 0.008)
        bw = 0.05
        for (cx, cy, sx, sy) in ((0, h / 2 - bw / 2, w, bw), (0, -h / 2 + bw / 2, w, bw), (w / 2 - bw / 2, 0, bw, h - 2 * bw), (-w / 2 + bw / 2, 0, bw, h - 2 * bw)):
            box('yellow', (x + cx, yc + cy, bz - t / 2 - 0.0015), (sx, sy, 0.003))
        for k in range(10):                                                     # louvers: slots that let the wind through
            box('slot', (x, yc - 0.6 + k * 0.133, bz - 0.0), (w - 0.16, 0.012, t + 0.002))


def walk_head(c, facing, kind):
    """A walk/don't-walk head: a square housing with a hood, its face toward -z (0) or -x (1)."""
    x, y, z = c
    if facing == 0:
        box('black', (x, y, z), (0.44, 0.44, 0.22), 0.02)
        box('black', (x, y + 0.205, z - 0.16), (0.44, 0.015, 0.1))
        for sx in (-1, 1): box('black', (x + sx * 0.212, y + 0.05, z - 0.16), (0.015, 0.31, 0.1))
        lenses.append({'kind': kind, 'x': x, 'y': y, 'z': z - 0.112, 'face': 0, 'r': 0.17})
    else:
        box('black', (x, y, z), (0.22, 0.44, 0.44), 0.02)
        box('black', (x - 0.16, y + 0.205, z), (0.1, 0.015, 0.44))
        for sz in (-1, 1): box('black', (x - 0.16, y + 0.05, z + sz * 0.212), (0.1, 0.31, 0.015))
        lenses.append({'kind': kind, 'x': x - 0.112, 'y': y, 'z': z, 'face': 1, 'r': 0.17})


# ------------------------------------------------------------------ the pole
turned('concrete', [(-0.05, 0), (-0.05, 0.34), (0.045, 0.34), (0.06, 0.32), (0.06, 0)], sides=14)
box('galv2', (0, 0.075, 0), (0.42, 0.03, 0.42), 0.006)
for sx in (-1, 1):
    for sz in (-1, 1):
        turned('steel', [(0.09, 0.018), (0.14, 0.018), (0.14, 0)], (sx * 0.16, 0, sz * 0.16), sides=8)
        turned('galv2', [(0.09, 0.03), (0.115, 0.03), (0.115, 0)], (sx * 0.16, 0, sz * 0.16), sides=6)
turned('galv', [(0.09, 0), (0.09, 0.15), (0.16, 0.15), (0.2, 0.135), (6.5, 0.1), (6.52, 0.112), (6.58, 0.112), (6.62, 0.06), (6.63, 0)], sides=14)
box('galv2', (0, 0.55, -0.137), (0.11, 0.22, 0.012), 0.004)                     # hand hole cover
# the arm: a tapered tube from a bolted clamp on the pole, rising a little toward its end over the lane
box('galv2', (0, 5.75, 0), (0.34, 0.44, 0.34), 0.03)
box('galv2', (-0.2, 5.75, 0), (0.05, 0.4, 0.36), 0.01)                          # the arm's flange plate
RISE = 0.037
arm = turned('galv', [(-0.2, 0), (-0.2, 0.105), (-6.75, 0.062), (-6.75, 0)], (0, 5.75, 0), 'x', 12)
for v in arm.data.vertices:
    v.co.z += v.co.x * RISE                                                      # Blender x = -Unity x, along the arm
turned('galv2', [(-6.75, 0.066), (-6.78, 0.066), (-6.78, 0)], (0, 5.75 + 6.75 * RISE, 0), 'x', 12)

# ------------------------------------------------------------------ the head over the lane
HX = -6.1
arm_y = 5.75 + -HX * RISE
box('galv2', (HX, arm_y, 0), (0.12, 0.16, 0.16), 0.01)                          # the clamp round the arm
turned('galv', [(arm_y - 0.36, 0.024), (arm_y, 0.024)], (HX, 0, 0), sides=10)   # the hanger
head(HX, arm_y - 0.36, 0, 0, True)

# ------------------------------------------------------------------ the head on the pole, toward the lane
PX, PTOP = -0.44, 3.84
for yb in (PTOP - 0.1, PTOP - 0.98):
    turned('galv', [(-0.1, 0.022), (-0.27, 0.022)], (0, yb, 0.0), 'x', 10)
    box('galv2', (0, yb, 0), (0.25, 0.06, 0.25), 0.01)                           # the band round the pole
head(PX, PTOP, 0, 0, False)

# ------------------------------------------------------------------ walk heads for the two crosswalks at this corner
for y in (2.24, 2.46): box('galv2', (-0.145, y, 0), (0.08, 0.04, 0.09), 0.004); box('galv2', (0.05, y, -0.135), (0.09, 0.04, 0.09), 0.004)     # the arms that hold the two walk heads to the pole
walk_head((-0.27, 2.35, 0.0), 1, 3)      # faces -x: for people crossing along x
walk_head((0.09, 2.35, -0.27), 0, 4)     # faces -z: for people crossing along z
box('galv2', (0, 2.35, 0), (0.25, 0.08, 0.25), 0.01)
# Push buttons, one for each crosswalk, under a sign that says what they are for (B2239), made on the front and turned for the side.
FONT = os.path.normpath(HERE + '/../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf')


def words(m, text, y, height, z):
    cu = bpy.data.curves.new('t', 'FONT'); cu.body = text; cu.size = 1; cu.align_x = 'CENTER'; cu.align_y = 'CENTER'; cu.resolution_u = 1
    cu.font = bpy.data.fonts.load(FONT, check_existing=True)
    o = bpy.data.objects.new('t', cu); sc.collection.objects.link(o); bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); k = height / 0.7
    bpy.data.objects.remove(o)
    bm = bmesh.new(); bm.from_mesh(me); bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
    bmesh.ops.dissolve_limit(bm, angle_limit=0.4, verts=bm.verts, edges=bm.edges); bmesh.ops.triangulate(bm, faces=bm.faces)
    for v in bm.verts: v.co = U(-v.co.x * k if FLIP else v.co.x * k, y + v.co.y * k, z)
    return flat(bm, m)


def flat(bm, m):
    o = add(bm, m, False)
    for p in o.data.polygons:
        if p.normal.y < 0: p.flip()                                              # toward the walker
    return o


def patch(m, pts, z):
    bm = bmesh.new(); bm.faces.new([bm.verts.new(U(x, y, z)) for x, y in pts]); return flat(bm, m)


FLIP, SIDE = False, -90
for facing in (0, 1):
    n0 = len(made)
    box('button', (0.0, 1.06, -0.143), (0.105, 0.19, 0.056), 0.014, 2)
    turned('steel', [(-0.168, 0.036), (-0.176, 0.034), (-0.176, 0.026), (-0.184, 0.024), (-0.187, 0)], (0.0, 1.04, 0), 'z', 16)
    patch('black', [(-0.022, 1.108), (0.006, 1.108), (0.006, 1.099), (0.026, 1.114), (0.006, 1.129), (0.006, 1.120), (-0.022, 1.120)], -0.1735)
    for y in (1.005, 1.145): turned('steel', [(-0.168, 0.007), (-0.174, 0.006), (-0.174, 0)], (0.036, y, 0), 'z', 6)
    box('white', (0.0, 1.36, -0.131), (0.228, 0.33, 0.004), 0.0015)
    box('galv2', (0.0, 1.36, -0.127), (0.03, 0.30, 0.006))                       # the strap it is bolted to
    e, z = 0.005, -0.1355
    for x0, x1, y0, y1 in ((-0.106, 0.106, 1.515, 1.515 - e), (-0.106, 0.106, 1.205, 1.205 + e), (-0.106, -0.106 + e, 1.205, 1.515), (0.106 - e, 0.106, 1.205, 1.515)):
        patch('black', [(x0, y0), (x1, y0), (x1, y1), (x0, y1)], z)
    # a person walking, and the arrow to the street
    body = lambda *q: patch('black', [(x - 0.035, y) for x, y in q], z)
    body(*[(0.002 + 0.0125 * math.cos(a), 1.490 + 0.0125 * math.sin(a)) for a in (math.pi * 2 * k / 9 for k in range(9))])
    body((-0.012, 1.474), (0.012, 1.474), (0.010, 1.434), (-0.010, 1.434))
    body((-0.010, 1.436), (0.002, 1.436), (-0.014, 1.404), (-0.030, 1.378), (-0.040, 1.383), (-0.025, 1.408))
    body((0.000, 1.436), (0.010, 1.436), (0.020, 1.408), (0.034, 1.382), (0.024, 1.377), (0.009, 1.404))
    body((0.010, 1.473), (0.012, 1.462), (0.032, 1.447), (0.027, 1.440), (0.006, 1.455))
    body((-0.012, 1.473), (-0.008, 1.458), (-0.022, 1.440), (-0.029, 1.445), (-0.020, 1.462))
    patch('black', [(0.020, 1.432), (0.056, 1.432), (0.056, 1.418), (0.088, 1.440), (0.056, 1.462), (0.056, 1.448), (0.020, 1.448)], z)
    words('black', 'PUSH BUTTON', 1.340, 0.022, z); words('black', 'TO CROSS', 1.305, 0.022, z)
    words('black', 'WAIT FOR', 1.262, 0.016, z); words('black', 'WALK SIGNAL', 1.234, 0.016, z)
    for y in (1.496, 1.222): turned('steel', [(-0.1335, 0.006), (-0.137, 0.005), (-0.137, 0)], (0.0 if y < 1.3 else 0.03, y - (0.008 if y < 1.3 else 0), 0), 'z', 6)
    if facing:                                                                  # the same again toward -x
        for o in made[n0:]:
            for v in o.data.vertices: v.co = Matrix.Rotation(math.radians(SIDE), 3, 'Z') @ v.co
            o.data.update()
    for y in (1.43, 1.27): turned('galv2', [(y - 0.011, 0.1308), (y + 0.011, 0.1308)], sides=14) if not facing else None      # steel bands round the pole

# ------------------------------------------------------------------ the street light some poles carry: a shaft on top, a curved arm and a flat LED head
plain = len(made)
turned('galv', [(6.6, 0.1), (6.66, 0.1), (6.68, 0.078), (7.55, 0.07)], sides=8)
path = [Vector((0, 7.55, 0))] + [Vector((-2.35 * (1 - math.cos(q)), 7.55 + 1.1 * math.sin(q), 0)) for q in (math.pi / 2 * k / 6 for k in range(1, 7))] + [Vector((-2.62, 8.655, 0))]
bm = bmesh.new(); rings = []
for i, q in enumerate(path):
    d = (path[min(i + 1, len(path) - 1)] - path[max(i - 1, 0)]).normalized(); side = Vector((-d.y, d.x, 0)); r = 0.07 - 0.036 * i / (len(path) - 1)
    rings.append([bm.verts.new(U(*(q + side * r * math.cos(a) + Vector((0, 0, 1)) * r * math.sin(a)))) for a in (2 * math.pi * k / 7 for k in range(7))])
for A, B in zip(rings, rings[1:]):
    for k in range(7): bm.faces.new((A[k], A[(k + 1) % 7], B[(k + 1) % 7], B[k]))
add(bm, 'galv')
box('galv2', (-2.68, 8.65, 0), (0.24, 0.1, 0.13), 0.02)
box('galv2', (-2.98, 8.665, 0), (0.56, 0.075, 0.3), 0.03)
box('white', (-3.0, 8.625, 0), (0.42, 0.012, 0.22))                                    # the lamp glass underneath

# ------------------------------------------------------------------ one mesh and the bake
for i, o in enumerate(made):
    a = o.data.attributes.new('light', 'INT', 'FACE'); a.data.foreach_set('value', [1 if i >= plain else 0] * len(o.data.polygons))
bpy.context.view_layer.update()
bpy.ops.object.select_all(action='DESELECT')
for o in made: o.select_set(True)
bpy.context.view_layer.objects.active = made[0]
bpy.ops.object.join()
kit = made[0]
kit.name = 'Signal_Pole'
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=3.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
g = bpy.data.meshes.new('g'); gb = bmesh.new()
gb.faces.new([gb.verts.new(p) for p in ((-40, -40, 0), (40, -40, 0), (40, 40, 0), (-40, 40, 0))]); gb.to_mesh(g); gb.free()
g.materials.append(mat('walk', (0.3, 0.3, 0.3), 0.9))
ground = bpy.data.objects.new('g', g); sc.collection.objects.link(ground)
w = bpy.data.worlds.new('sky'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs[0].default_value = (0.9, 0.95, 1.0, 1)
sc.render.engine = 'CYCLES'; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 4
bpy.ops.object.select_all(action='DESELECT'); kit.select_set(True); bpy.context.view_layer.objects.active = kit
mats = list(kit.data.materials)
nodes = [m.node_tree.nodes.new('ShaderNodeTexImage') for m in mats]


def bake(size, samples, what):
    im = bpy.data.images.new('bake', size, size, float_buffer=True)
    for m, n in zip(mats, nodes): n.image = im; m.node_tree.nodes.active = n
    sc.cycles.samples = samples; sc.render.bake.margin = 0
    bpy.ops.object.bake(type='DIFFUSE', pass_filter=what)
    a = np.empty(size * size * 4, np.float32); im.pixels.foreach_get(a)
    return a.reshape(size, size, 4)[::-1].copy()


def spread(a, on, times):
    a = a * on[..., None]; on = on.astype(np.float32)
    for _ in range(times):
        A, O = np.zeros_like(a), np.zeros_like(on)
        for dy in (-1, 0, 1):
            for dx in (-1, 0, 1):
                A += np.roll(a * on[..., None], (dy, dx), (0, 1)); O += np.roll(on, (dy, dx), (0, 1))
        a = np.where((on > 0)[..., None], a, A / np.maximum(O, 1e-6)[..., None]); on = ((on > 0) | (O > 0)).astype(np.float32)
    return a


# metals bake as black in a diffuse bake: bake with them plain, then set them back for the preview
for m in mats: m.node_tree.nodes['Principled BSDF'].inputs['Metallic'].default_value = 0.0
lum = bake(SIZE, SAMPLES, {'DIRECT', 'INDIRECT'})
on = lum[..., 3] > 0.5
light = spread(lum[..., :3], on, 6).mean(-1)
light = np.clip(light / max(np.percentile(light[on], 85), 1e-6), 0, 1.1)
col = bake(SIZE, 4, {'COLOR'})
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * (0.42 + 0.58 * light)[..., None]
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Traffic_Signal_col.jpg', quality=92, subsampling=0)

one = bpy.data.materials.new('Traffic_Signal')
kit.data.materials.clear(); kit.data.materials.append(one)
for p in kit.data.polygons: p.material_index = 0
print('RESULT', kit.name, len(kit.data.polygons), 'faces', [round(v, 2) for v in kit.dimensions])
bpy.data.objects.remove(ground)
os.makedirs('/tmp/sig', exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/sig/signal.blend')
# the street light is a part of its own, in the same picture
lamp = kit.copy(); lamp.data = kit.data.copy(); lamp.name = 'Signal_Light'; sc.collection.objects.link(lamp)
for o, keep in ((kit, 0), (lamp, 1)):
    bm = bmesh.new(); bm.from_mesh(o.data); lay = bm.faces.layers.int['light']
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if f[lay] != keep], context='FACES'); bm.to_mesh(o.data); bm.free()
# the far version: the same pole collapsed to about a fifth of its triangles, keeping its UVs (so the same baked color)
far = kit.copy(); far.data = kit.data.copy(); far.name = 'Signal_Pole_LOD1'; sc.collection.objects.link(far)
# Joined up first: loose faces collapse into splinters, and the far pole was full of holes (B2559). The thin hoods would
# collapse onto themselves, so they become one skin seen from both sides, with every second strip joined to the next.
hoods = far.copy(); hoods.data = far.data.copy(); sc.collection.objects.link(hoods)
for o, mine in ((far, False), (hoods, True)):
    bm = bmesh.new(); bm.from_mesh(o.data); lay = bm.faces.layers.int['hood']
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if (f[lay] <= 0 if mine else f[lay] != 0)], context='FACES')
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004)
    if mine: bmesh.ops.dissolve_edges(bm, edges=[e for e in bm.edges if len(e.link_faces) == 2 and abs(e.link_faces[0][lay] - e.link_faces[1][lay]) == 1 and max(f[lay] for f in e.link_faces) % 2 == 0], use_verts=True)
    if mine: bmesh.ops.reverse_faces(bm, faces=[f for f in bmesh.ops.duplicate(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:])['geom'] if isinstance(f, bmesh.types.BMFace)])
    bm.to_mesh(o.data); bm.free()
dec = far.modifiers.new('d', 'DECIMATE'); dec.ratio = 640 / sum(len(p.vertices) - 2 for p in kit.data.polygons); dec.use_collapse_triangulate = True
bpy.ops.object.select_all(action='DESELECT'); far.select_set(True); bpy.context.view_layer.objects.active = far
bpy.ops.object.modifier_apply(modifier='d')
hoods.select_set(True); bpy.ops.object.join()
tris = lambda o: sum(len(p.vertices) - 2 for p in o.data.polygons)
print('RESULT triangles', tris(kit), 'near,', tris(far), 'far,', tris(lamp), 'street light')
bpy.ops.object.select_all(action='DESELECT'); kit.select_set(True); far.select_set(True); lamp.select_set(True)
bpy.ops.export_scene.fbx(filepath=OUT + '/Traffic_Signal.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
with open(DATA + '/signal_lenses.json', 'w') as f:
    json.dump({'lenses': [{k: (round(v, 4) if isinstance(v, float) else v) for k, v in l.items()} for l in lenses]}, f, indent=1)
print('RESULT lenses', len(lenses))
