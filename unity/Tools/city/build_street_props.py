"""Sidewalk furniture for the city streets (B1986): a fire hydrant, a trash can, a mailbox, a newspaper box, a parking meter,
a park bench and a concrete planter with a shrub (B2039), a bike rack, a bistro table and chair (B2041, B2076) and a cafe's chalk menu board (B2085).

    python3 -I unity/Tools/city/build_street_props.py [texture size] [samples]        (Blender's bpy module; under a minute)

Writes unity/Assets/CityLife/Art/Street_Props.fbx (objects Prop_Hydrant, Prop_Bin, Prop_Mailbox, Prop_News, Prop_Meter, Prop_Bench, Prop_Planter, Prop_Rack, Prop_Table, Prop_Chair, Prop_Board, each
standing on y = 0 at its own middle, its front toward -z) and Street_Props_col.jpg (color with soft shade baked in).
"""
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

OUT = os.environ.get('PROPS_OUT') or os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 2048
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 32
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's
made = []
SPOT = {'Hydrant': 0.0, 'Bin': 3.0, 'Mailbox': 6.0, 'News': 9.0, 'Meter': 12.0, 'Bench': 16.0, 'Planter': 20.0, 'Rack': 24.0, 'Table': 28.0, 'Chair': 31.0, 'Board': 34.0}   # where each is made, along x
at = 0.0


def mat(name, color, rough=0.5):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough
    return m


M = {k: mat(k, c, r) for k, (c, r) in {
    'red': ((0.5, 0.045, 0.03), 0.45), 'cap': ((0.62, 0.6, 0.55), 0.4), 'green': ((0.035, 0.11, 0.065), 0.5), 'dark': ((0.02, 0.02, 0.022), 0.6),
    'blue': ((0.03, 0.08, 0.26), 0.4), 'white': ((0.8, 0.8, 0.78), 0.5), 'steel': ((0.36, 0.37, 0.38), 0.4), 'yellow': ((0.72, 0.5, 0.04), 0.45),
    'paper': ((0.7, 0.68, 0.62), 0.8), 'glass': ((0.05, 0.06, 0.07), 0.1),
    'wood': ((0.2, 0.11, 0.055), 0.7), 'iron': ((0.025, 0.028, 0.026), 0.55), 'concrete': ((0.19, 0.18, 0.165), 0.95),
    'marble': ((0.62, 0.61, 0.57), 0.35), 'bistro': ((0.03, 0.12, 0.075), 0.45), 'wood2': ((0.33, 0.175, 0.078), 0.6),
    'pot': ((0.42, 0.16, 0.08), 0.8), 'china': ((0.82, 0.81, 0.78), 0.25), 'coffee': ((0.09, 0.045, 0.02), 0.3),
    'slate': ((0.035, 0.04, 0.04), 0.85), 'chalk': ((0.8, 0.8, 0.76), 0.9), 'chalk2': ((0.85, 0.62, 0.25), 0.9), 'boardwood': ((0.3, 0.17, 0.08), 0.65),
    'soil': ((0.05, 0.035, 0.025), 1.0), 'leaf': ((0.03, 0.075, 0.025), 0.7), 'leaf2': ((0.05, 0.1, 0.03), 0.7)}.items()}


def weather(name, kind):
    """Years on the street, painted into a material's color (B2134): faded and blotched, bare at the edges, chipped down to
    rust, dusty toward the pavement. Wood goes gray along its grain."""
    nt = M[name].node_tree; b = nt.nodes['Principled BSDF']; L = nt.links.new
    base = tuple(b.inputs['Base Color'].default_value)[:3]
    co = nt.nodes.new('ShaderNodeTexCoord').outputs['Object']

    def val(op, x, y=None, clamp=False):
        n = nt.nodes.new('ShaderNodeMath'); n.operation = op; n.use_clamp = clamp
        for i, v in enumerate((x, y)):
            if v is None: continue
            if isinstance(v, (int, float)): n.inputs[i].default_value = v
            else: L(v, n.inputs[i])
        return n.outputs[0]

    def noise(size, detail=6, rough=0.6, stretch=(1, 1, 1), off=0.0):
        mp = nt.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value = stretch; mp.inputs['Location'].default_value = (off, off * 0.7, off * 1.3); L(co, mp.inputs['Vector'])
        n = nt.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = size; n.inputs['Detail'].default_value = detail; n.inputs['Roughness'].default_value = rough; L(mp.outputs[0], n.inputs['Vector'])
        return n.outputs['Fac']

    def ramp(x, lo, hi):
        n = nt.nodes.new('ShaderNodeMapRange'); n.interpolation_type = 'SMOOTHSTEP'; n.inputs['From Min'].default_value = lo; n.inputs['From Max'].default_value = hi; L(x, n.inputs['Value'])
        return n.outputs[0]

    def mix(c, over, f):
        n = nt.nodes.new('ShaderNodeMix'); n.data_type = 'RGBA'; a, d = [i for i in n.inputs if i.type == 'RGBA']
        for s, v in ((a, c), (d, over)):
            if isinstance(v, tuple): s.default_value = (*v, 1)
            else: L(v, s)
        L(f, n.inputs[0]) if not isinstance(f, float) else setattr(n.inputs[0], 'default_value', f)
        return [o for o in n.outputs if o.type == 'RGBA'][0]

    gray = sum(base) / 3
    faded = tuple(0.80 * (c * 1.22 + 0.02) + 0.20 * (gray * 1.2 + 0.05) for c in base); deep = tuple(c * 0.72 for c in base)
    sep = nt.nodes.new('ShaderNodeSeparateXYZ'); L(co, sep.inputs[0]); up = sep.outputs['Z']
    geo = nt.nodes.new('ShaderNodeNewGeometry'); bev = nt.nodes.new('ShaderNodeBevel'); bev.samples = 8; bev.inputs['Radius'].default_value = 0.009
    dot = nt.nodes.new('ShaderNodeVectorMath'); dot.operation = 'DOT_PRODUCT'; L(geo.outputs['Normal'], dot.inputs[0]); L(bev.outputs[0], dot.inputs[1])
    edge = ramp(val('SUBTRACT', 1.0, dot.outputs['Value']), 0.015, 0.14)
    if kind == 'wood':
        grain = noise(1.0, 9, 0.72, (5, 75, 75)); long = noise(1.0, 4, 0.5, (0.9, 9, 9), 3.0)
        c = mix(tuple(v * 0.55 for v in base), tuple(v * 1.45 + 0.02 for v in base), ramp(grain, 0.30, 0.70))
        c = mix(c, (0.24, 0.215, 0.185), val('MULTIPLY', ramp(long, 0.42, 0.72), 0.55))                # silvered by the weather
        c = mix(c, (0.05, 0.032, 0.02), val('MULTIPLY', ramp(noise(1.0, 9, 0.8, (3, 130, 130), 7.0), 0.60, 0.72), 0.75))      # open grain
    elif kind == 'stone':
        c = mix(base, tuple(v * 0.80 for v in base), ramp(noise(6.0, 8, 0.65), 0.42, 0.66))
        c = mix(c, tuple(v * 0.55 for v in base), val('MULTIPLY', ramp(val('ABSOLUTE', val('SUBTRACT', noise(4.0, 5, 0.6, (1, 1, 1), 2.0), 0.5)), 0.022, 0.0), 0.5))      # thin veins
    else:
        chips, rusty, dusty = {'paint': (0.655, 0.9, 0.50), 'light': (0.70, 0.5, 0.40), 'metal': (0.72, 0.35, 0.45)}[kind]
        c = mix(deep, faded, ramp(noise(3.2, 7, 0.62), 0.32, 0.68))
        c = mix(c, faded, val('MULTIPLY', ramp(noise(1.0, 5, 0.6, (30, 30, 1.6), 1.0), 0.50, 0.75), 0.45))               # rain runs
        rag = noise(38.0, 6, 0.7, (1, 1, 1), 5.0); bare = val('MULTIPLY', edge, ramp(rag, 0.40, 0.60), True)
        spot = ramp(noise(17.0, 7, 0.62, (1, 1, 1), 9.0), chips, chips + 0.02)
        primer = (0.30, 0.29, 0.27) if kind != 'metal' else tuple(v * 1.6 + 0.03 for v in base)
        c = mix(c, primer, val('MULTIPLY', val('MAXIMUM', bare, spot), 0.85))
        c = mix(c, (0.145, 0.058, 0.026), val('MULTIPLY', val('MAXIMUM', ramp(noise(17.0, 7, 0.62, (1, 1, 1), 9.0), chips + 0.022, chips + 0.05),
                                                              val('MULTIPLY', bare, ramp(noise(9.0, 4, 0.6, (1, 1, 1), 4.0), 0.48, 0.62))), rusty))
        low = val('MULTIPLY', val('SUBTRACT', 1.0, ramp(up, 0.0, 0.42)), val('ADD', 0.35, ramp(noise(7.0, 6, 0.65, (1, 1, 1), 11.0), 0.35, 0.65)), True)
        c = mix(c, (0.21, 0.185, 0.15), val('MULTIPLY', low, dusty))                                    # splashed and dusty near the pavement
    L(c, b.inputs['Base Color'])


FONT = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf')


def words(m, text, c, height, font=FONT, align='CENTER'):
    """Painted words on a front (they face toward -z), 3 mm proud of it, so they never flicker from across the street."""
    cu = bpy.data.curves.new('w', 'FONT'); cu.body = text; cu.font = bpy.data.fonts.load(font, check_existing=True); cu.size = height * 1.42; cu.align_x = align; cu.align_y = 'CENTER'; cu.resolution_u = 2 if height > 0.04 else 1
    o = bpy.data.objects.new('w', cu); sc.collection.objects.link(o); bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); bpy.data.objects.remove(o)
    bm = bmesh.new(); bm.from_mesh(me)
    if height < 0.07:                                                       # small print needs no round curves
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5); bmesh.ops.dissolve_limit(bm, angle_limit=0.5, verts=bm.verts, edges=bm.edges); bmesh.ops.triangulate(bm, faces=bm.faces)
    for v in bm.verts: v.co = U(at + c[0] + v.co.x, c[1] + v.co.y, c[2])
    o = add(bm, m)
    for p in o.data.polygons:
        if p.normal.y < 0: p.flip()                                        # Unity -z is Blender +y
    return o


def turn(parts, deg):
    """Parts made on the front (-z), carried round the middle of the thing to another side."""
    a = math.radians(deg); mid = U(at, 0, 0)
    for o in parts:
        for v in o.data.vertices: v.co = mid + Matrix.Rotation(a, 3, 'Z') @ (v.co - mid)
        o.data.update()


def stroke(m, pts, w, z):
    """One line drawn by hand on a front: a flat ribbon through (x, y) points, thinner at its ends."""
    bm = bmesh.new(); rows = []
    for i, (x, y) in enumerate(pts):
        x0, y0 = pts[max(0, i - 1)]; x1, y1 = pts[min(len(pts) - 1, i + 1)]; d = math.hypot(x1 - x0, y1 - y0) or 1; k = w / 2 * (0.55 if i in (0, len(pts) - 1) else 1)
        nx, ny = -(y1 - y0) / d * k, (x1 - x0) / d * k; rows.append((bm.verts.new(U(at + x + nx, y + ny, z)), bm.verts.new(U(at + x - nx, y - ny, z))))
    for a, b in zip(rows, rows[1:]): bm.faces.new((a[0], a[1], b[1], b[0]))
    o = add(bm, m)
    for p in o.data.polygons:
        if p.normal.y < 0: p.flip()
    return o


def add(bm, m):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new('p'); bm.to_mesh(me); bm.free(); me.materials.append(M[m])
    o = bpy.data.objects.new('p', me); sc.collection.objects.link(o); made.append(o)
    for p in me.polygons: p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(40))
    return o


def box(m, c, s, bevel=0.0, seg=2):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1)
    bmesh.ops.transform(bm, matrix=Matrix.Diagonal((s[0], s[2], s[1], 1)), verts=bm.verts)
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    bmesh.ops.translate(bm, vec=U(c[0] + at, c[1], c[2]), verts=bm.verts)
    return add(bm, m)


def turned(m, prof, c=(0, 0, 0), axis='y', sides=20):
    """A shape turned from (along, radius) points around the y axis (or lying along x or z) through c."""
    bm = bmesh.new(); rings = []
    for h, r in prof:
        ring = []
        for k in range(sides if r > 1e-6 else 1):
            q = 2 * math.pi * k / sides
            a, b = r * math.cos(q), r * math.sin(q)
            p = (a, h, b) if axis == 'y' else (h, a, b) if axis == 'x' else (a, b, h)
            ring.append(bm.verts.new(U(c[0] + at + p[0], c[1] + p[1], c[2] + p[2])))
        rings.append(ring)
    for A, B in zip(rings, rings[1:]):
        for k in range(sides):
            vs = []
            for v in (A[k % len(A)], A[(k + 1) % len(A)], B[(k + 1) % len(B)], B[k % len(B)]):
                if v not in vs: vs.append(v)
            if len(vs) >= 3: bm.faces.new(vs)
    return add(bm, m)


# Fire hydrant: a flanged barrel with a domed bonnet, two hose caps and a pumper cap toward the street.
at = SPOT['Hydrant']
turned('red', [(0, 0), (0, 0.15), (0.03, 0.15), (0.035, 0.105), (0.12, 0.1), (0.42, 0.095), (0.43, 0.125), (0.46, 0.125), (0.47, 0.1), (0.56, 0.095), (0.62, 0.07), (0.65, 0.03), (0.66, 0)], sides=28)
for k in range(8):                                                         # the bolts that hold the bonnet on
    q = math.pi * (k + 0.5) / 4
    for y in (0.424, 0.466): turned('cap', [(y - 0.006, 0), (y - 0.006, 0.0085), (y + 0.006, 0.0085), (y + 0.006, 0)], (0.113 * math.cos(q), 0, 0.113 * math.sin(q)), sides=6)
turned('cap', [(0.65, 0.03), (0.7, 0.03), (0.7, 0)], sides=5)
for sd in (-1, 1):
    turned('red', [(0, 0.05), (sd * 0.14, 0.05), (sd * 0.145, 0.06), (sd * 0.175, 0.06), (sd * 0.18, 0)], (0, 0.36, 0), 'x', 12)
    turned('cap', [(sd * 0.175, 0.025), (sd * 0.2, 0.025), (sd * 0.2, 0)], (0, 0.36, 0), 'x', 5)
turned('red', [(0, 0.065), (0.15, 0.065), (0.155, 0.078), (0.19, 0.078), (0.195, 0)], (0, 0.3, 0), 'z', 14)
turned('cap', [(0.19, 0.03), (0.215, 0.03), (0.215, 0)], (0, 0.3, 0), 'z', 5)
for k in range(6):
    q = math.pi * k / 3
    box('cap', (0.135 * math.cos(q), 0.04, 0.135 * math.sin(q)), (0.022, 0.025, 0.022), 0.004)

# Trash can: vertical steel slats between hoops, a flared rim, a dark liner inside.
at = SPOT['Bin']
turned('dark', [(0, 0), (0, 0.24), (0.84, 0.25), (0.84, 0.23), (0.05, 0.22), (0.05, 0)], sides=20)
for k in range(28):
    q = 2 * math.pi * k / 28
    o = box('green', (0.265 * math.cos(q), 0.47, 0.265 * math.sin(q)), (0.035, 0.84, 0.012), 0.004)
    o.rotation_euler = (0, 0, 0)
    for v in o.data.vertices:
        p = v.co - U(at + 0.265 * math.cos(q), 0.47, 0.265 * math.sin(q))
        v.co = U(at + 0.265 * math.cos(q), 0.47, 0.265 * math.sin(q)) + Matrix.Rotation(q + math.pi / 2, 3, 'Z') @ p
for y, r in ((0.08, 0.275), (0.5, 0.275), (0.87, 0.285)):
    turned('green', [(y - 0.02, r - 0.012), (y - 0.02, r + 0.008), (y + 0.02, r + 0.008), (y + 0.02, r - 0.012)], sides=28)
turned('green', [(0.89, 0.29), (0.93, 0.33), (0.94, 0.33), (0.94, 0.31), (0.9, 0.275)], sides=28)
for k in range(3):
    q = 2 * math.pi * k / 3
    box('dark', (0.2 * math.cos(q), 0.03, 0.2 * math.sin(q)), (0.06, 0.06, 0.06), 0.01)

# Mailbox: a round-topped steel box on four legs, with a pull-down door and a label.
at = SPOT['Mailbox']
box('blue', (0, 0.695, 0), (0.52, 0.81, 0.5), 0.012)
o = turned('blue', [(-0.26, 0), (-0.26, 0.25), (0.26, 0.25), (0.26, 0)], (0, 1.1, 0), 'x', 28)
for v in o.data.vertices: v.co.z = max(v.co.z, 1.088)                       # only its upper half: the lower one lay in the box's own sides
box('blue', (0, 1.19, -0.2), (0.44, 0.2, 0.14), 0.02)
box('steel', (0, 1.25, -0.275), (0.2, 0.025, 0.03), 0.008)
box('white', (0, 0.86, -0.252), (0.34, 0.2, 0.006))
words('blue', 'MAIL', (0, 0.895, -0.2585), 0.075)
for y, wd in ((0.825, 0.26), (0.805, 0.26), (0.785, 0.17)): box('slate', (0, y, -0.2580), (wd, 0.006, 0.001))       # the pickup hours
box('blue', (0, 0.53, -0.252), (0.42, 0.36, 0.014), 0.005)                   # the door the mail is taken out by (B2236), its lock and hinges
turned('steel', [(-0.266, 0), (-0.266, 0.014), (-0.258, 0.017)], (0.16, 0.55, 0), 'z', 10); box('dark', (0.16, 0.55, -0.2665), (0.003, 0.012, 0.001))
for y in (0.42, 0.64): box('blue', (-0.215, y, -0.257), (0.022, 0.07, 0.016), 0.006)
for y in (0.33, 0.56, 0.78, 1.0):                                           # rivets up the corners
    for a in (0, 90, 180, 270): turn([turned('blue', [(-0.2525 - 0.01 * (a % 180 == 90), 0), (-0.2525 - 0.01 * (a % 180 == 90), 0.006), (-0.249 - 0.01 * (a % 180 == 90), 0.008)], (sx * (0.235 if a % 180 == 0 else 0.225), y, 0), 'z', 5) for sx in (-1, 1)], a)
for a in (90, 180, 270): turn([words('white', 'MAIL', (0, 0.83, -0.2535 - 0.01 * (a != 180)), 0.10)], a)
for sx in (-1, 1):
    for sz in (-1, 1):
        box('blue', (sx * 0.22, 0.15, sz * 0.21), (0.05, 0.3, 0.05), 0.008)
        box('dark', (sx * 0.22, 0.01, sz * 0.21), (0.08, 0.02, 0.08), 0.004)

# Newspaper box: a painted cabinet on a post base, a window with the paper behind it, a coin head.
at = SPOT['News']
box('yellow', (0, 0.78, 0), (0.44, 0.74, 0.4), 0.025)
box('dark', (0, 0.9, -0.201), (0.36, 0.4, 0.008))
box('glass', (0, 0.9, -0.206), (0.33, 0.37, 0.004))
box('paper', (0, 0.875, -0.210), (0.27, 0.29, 0.004))                        # today's paper in the window
words('slate', 'THE DAILY TRAIL', (0, 0.995, -0.2150), 0.021)
box('slate', (0, 0.975, -0.2150), (0.245, 0.002, 0.001)); words('slate', 'BIG SHOW TODAY', (0, 0.953, -0.2150), 0.018)
box('dark', (-0.045, 0.885, -0.2150), (0.155, 0.095, 0.001)); box('steel', (-0.045, 0.868, -0.2180), (0.155, 0.03, 0.001)); box('wood', (-0.04, 0.89, -0.2210), (0.05, 0.04, 0.001))      # its picture
for c in range(2):
    for k in range(7): box('steel', (0.083, 0.926 - k * 0.0135, -0.2150), (0.075 - 0.02 * (k == 6), 0.0045, 0.001)) if c == 0 else box('steel', (-0.045, 0.822 - k * 0.0125, -0.2150), (0.155 - 0.05 * (k % 3 == 2), 0.0045, 0.001))
for k in range(5): box('steel', (0.083, 0.822 - k * 0.0125, -0.2150), (0.075, 0.0045, 0.001))
box('steel', (0, 1.02, -0.225), (0.16, 0.02, 0.03), 0.006)
box('yellow', (0, 1.21, 0.04), (0.3, 0.14, 0.2), 0.02)
box('steel', (0.08, 1.21, -0.065), (0.07, 0.08, 0.012), 0.004)
words('slate', 'CITY NEWS', (0, 0.655, -0.2035), 0.055)
for a, w in ((90, 0.055), (270, 0.055), (180, 0.06)):                       # its name on the other three sides, over a white band (B2236)
    zz = -0.2035 - (0.02 if a != 180 else 0); turn([words('slate', 'CITY NEWS', (0, 0.93, zz), w), box('paper', (0, 0.80, zz + 0.0015), (0.33, 0.07, 0.003)), words('slate', 'EVERY MORNING', (0, 0.80, zz - 0.0005), 0.025)], a)
for x in (-0.19, 0.19): box('steel', (x, 0.9, -0.207), (0.016, 0.42, 0.006), 0.002)                     # the door's metal frame
for y in (0.695, 1.105): box('steel', (0, y, -0.207), (0.396, 0.016, 0.006), 0.002)
box('dark', (0.08, 1.222, -0.0718), (0.005, 0.026, 0.001)); turned('steel', [(-0.082, 0), (-0.082, 0.010), (-0.066, 0.012)], (0.08, 1.188, 0), 'z', 10)      # coin slot and return
box('paper', (-0.055, 1.21, -0.0615), (0.14, 0.07, 0.003)); words('slate', 'DAILY 1', (-0.055, 1.222, -0.0635), 0.022); words('slate', 'SUNDAY 2', (-0.055, 1.196, -0.0635), 0.018)
box('dark', (0, 0.225, 0), (0.1, 0.40, 0.1), 0.01)                           # its post stands on the plate, and the plate on the walk (they hung 8 cm up)
box('dark', (0, 0.0175, 0), (0.42, 0.035, 0.38), 0.012)
for sx in (-1, 1):
    for sz in (-1, 1): turned('steel', [(0.034, 0.011), (0.044, 0.011), (0.044, 0)], (sx * 0.17, 0, sz * 0.15), sides=6)
box('dark', (0, 0.4, 0), (0.3, 0.04, 0.28), 0.01)

# Parking meter: a steel post with a domed head; a dial behind glass on both sides, a coin slot, a knob and the hours (B2236).
at = SPOT['Meter']
turned('steel', [(0, 0), (0, 0.065), (0.012, 0.065), (0.02, 0.036), (0.03, 0.03), (1.06, 0.03), (1.065, 0.042), (1.085, 0.046), (1.10, 0.046), (1.105, 0.036), (1.12, 0.036)], sides=16)
for k in range(3): q = k * 2.094 + 0.5; turned('dark', [(0.01, 0.008), (0.02, 0.008), (0.02, 0)], (0.05 * math.cos(q), 0, 0.05 * math.sin(q)), sides=6)
box('dark', (0, 1.20, 0), (0.15, 0.19, 0.105), 0.022, 3)
turned('dark', [(-0.046, 0), (-0.046, 0.062), (-0.040, 0.072), (-0.030, 0.076), (0.030, 0.076), (0.040, 0.072), (0.046, 0.062), (0.046, 0)], (0, 1.29, 0), 'z', 28)
for a in (0, 180):
    dial = [turned('steel', [(-0.0465, 0.050), (-0.055, 0.052), (-0.055, 0.060), (-0.0465, 0.063)], (0, 1.292, 0), 'z', 24), turned('paper', [(-0.047, 0), (-0.047, 0.052)], (0, 1.292, 0), 'z', 20)]
    for k in range(9):                                                      # minutes round the top, and the needle
        q = math.pi * (0.08 + 0.84 * k / 8); dial.append(stroke('slate', [(0.036 * math.cos(q), 1.285 + 0.036 * math.sin(q)), (0.046 * math.cos(q), 1.285 + 0.046 * math.sin(q))], 0.005 if k % 4 == 0 else 0.003, -0.0478))
    dial += [stroke('red', [(0.0, 1.280), (0.022, 1.322)], 0.006, -0.0482), words('slate', 'MINUTES', (0, 1.266, -0.0478), 0.010)]
    turn(dial, a)
box('steel', (0.034, 1.185, -0.0535), (0.05, 0.075, 0.006), 0.003); box('dark', (0.034, 1.203, -0.0570), (0.004, 0.024, 0.001))           # coin plate and slot
turned('steel', [(-0.080, 0), (-0.080, 0.012), (-0.072, 0.015), (-0.056, 0.015)], (0.034, 1.170, 0), 'z', 12)
box('green', (-0.034, 1.185, -0.0530), (0.062, 0.075, 0.003)); words('white', '2 HOUR', (-0.034, 1.200, -0.0552), 0.013); words('white', 'PARKING', (-0.034, 1.183, -0.0552), 0.010); words('white', '8 TO 6', (-0.034, 1.166, -0.0552), 0.011)

# Park bench: cast-iron ends, a seat of five wood slats, a back of four slats leaning back; front toward -z.
at = SPOT['Bench']
def lean(o, k=0.16, y0=0.46):
    for v in o.data.vertices:
        if v.co.z > y0: v.co.y -= (v.co.z - y0) * k                       # Blender -y is Unity +z: lean toward the back
for k in range(5):
    box('wood', (0, 0.445, -0.2 + k * 0.095), (1.7, 0.03, 0.08), 0.008)
for k in range(4):
    lean(box('wood', (0, 0.56 + k * 0.1, 0.24), (1.7, 0.08, 0.025), 0.008))
for sx in (-0.78, 0.0, 0.78):
    box('iron', (sx, 0.415, 0.02), (0.05, 0.03, 0.52), 0.006)              # the rail under the slats
for sx in (-0.8, 0.8):
    box('iron', (sx, 0.21, -0.2), (0.05, 0.42, 0.05), 0.008)               # front leg
    box('iron', (sx, 0.21, 0.24), (0.05, 0.42, 0.05), 0.008)               # back leg
    lean(box('iron', (sx, 0.66, 0.265), (0.05, 0.5, 0.045), 0.008))       # back post
    box('iron', (sx, 0.64, -0.02), (0.055, 0.035, 0.5), 0.01)              # armrest
    box('iron', (sx, 0.53, -0.22), (0.04, 0.2, 0.04), 0.006)               # its support
    box('iron', (sx, 0.01, 0.02), (0.1, 0.02, 0.58), 0.005)                # foot

# Planter: a cast-concrete tub with a chamfered lip, dark soil and a rounded clipped shrub.
at = SPOT['Planter']
box('concrete', (0, 0.25, 0), (0.95, 0.5, 0.95), 0.04)
box('concrete', (0, 0.49, 0), (1.02, 0.06, 1.02), 0.02)
box('soil', (0, 0.5, 0), (0.86, 0.03, 0.86))
bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=2, radius=0.36)
bmesh.ops.scale(bm, vec=(1, 1, 0.8), verts=bm.verts); bmesh.ops.translate(bm, vec=U(at, 0.74, 0), verts=bm.verts)
add(bm, 'leaf')                                                          # the dark inside, so no gaps show through
# (The game draws the clipped shrub of Curb_Kit.fbx, B2120; this plain one only stands in if that file is missing.)

# Bike rack: three bent steel hoops (an upside-down U) set in the paving, along x.
at = SPOT['Rack']
for hx in (-0.8, 0.0, 0.8):
    pts = [(-0.3, 0.0), (-0.3, 0.62)] + [(-0.3 * math.cos(math.pi * k / 8), 0.62 + 0.2 * math.sin(math.pi * k / 8)) for k in range(1, 8)] + [(0.3, 0.62), (0.3, 0.0)]
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        ln = math.hypot(x1 - x0, y1 - y0)
        o = turned('steel', [(0, 0.024), (ln, 0.024)], (0, 0, 0), 'y', 10)
        q = math.atan2(x1 - x0, y1 - y0)
        for v in o.data.vertices:
            p0 = v.co - U(at, 0, 0)
            p0 = Matrix.Rotation(q, 3, 'Y') @ p0 if False else p0
            ux, uy = -p0.x, p0.z                                           # Unity x and y of this corner
            rx, ry = ux * math.cos(q) + uy * math.sin(q), -ux * math.sin(q) + uy * math.cos(q)
            v.co = U(at + hx + x0 + rx, y0 + ry, 0) + Vector((0, p0.y, 0))
    box('dark', (hx - 0.3, 0.005, 0), (0.1, 0.01, 0.1), 0.003)
    box('dark', (hx + 0.3, 0.005, 0), (0.1, 0.01, 0.1), 0.003)

# Bistro table (B2041, reworked B2076): a pale stone top in a painted iron band, on a pedestal with a round cast foot;
# a steel napkin holder and a small potted plant stand on it.
at = SPOT['Table']
turned('marble', [(0.722, 0), (0.722, 0.315), (0.746, 0.33), (0.75, 0.322), (0.75, 0)], sides=28)
turned('bistro', [(0.712, 0.31), (0.712, 0.338), (0.738, 0.338), (0.738, 0.33)], sides=28)                    # the band round the top
turned('bistro', [(0.0, 0.0), (0.0, 0.2), (0.012, 0.2), (0.03, 0.17), (0.045, 0.06), (0.07, 0.034), (0.66, 0.026),
                  (0.69, 0.05), (0.712, 0.11), (0.722, 0.11)], sides=24)                                      # foot, pedestal, collar
box('steel', (0.1, 0.795, -0.06), (0.11, 0.09, 0.035), 0.004)                                                 # napkin holder
box('paper', (0.1, 0.805, -0.06), (0.1, 0.1, 0.018))
turned('pot', [(0.75, 0), (0.75, 0.03), (0.82, 0.042), (0.82, 0.034), (0.815, 0)], (-0.09, 0, 0.05), sides=16)
# a little herb in it: fleshy pointed leaves in three whorls, each a closed shape (B2130; it was three faceted balls)
for ring, (n, tilt, L, y0) in enumerate(((9, 0.32, 0.066, 0.818), (8, 0.72, 0.062, 0.826), (6, 1.14, 0.056, 0.834))):
    for lm in ('leaf', 'leaf2'):
        bm = bmesh.new()
        for k in range(n):
            if (k + ring) % 2 == (lm == 'leaf'): continue
            q = 2 * math.pi * (k + 0.37 * ring) / n + 0.25 * math.sin(k * 5.1 + ring); ti = tilt + 0.14 * math.sin(k * 2.7 + ring * 1.9); LL = L * (1 + 0.16 * math.sin(k * 3.3 + ring))
            ax = Vector((math.cos(ti) * math.cos(q), math.sin(ti), math.cos(ti) * math.sin(q))); sd = Vector((-math.sin(q), 0, math.cos(q))); nm = ax.cross(sd)
            if nm.y < 0: nm = -nm
            b = Vector((-0.09 + 0.006 * math.cos(q), y0, 0.05 + 0.006 * math.sin(q))); rows = []
            for u, w, up in ((0.0, 0.004, 0.0), (0.35, 0.0125, 0.002), (0.68, 0.0115, 0.0), (0.9, 0.005, -0.004)):        # bends out a little toward its tip
                m0 = b + ax * (LL * u) + nm * up
                rows.append([bm.verts.new(U(at + pt.x, pt.y, pt.z)) for pt in (m0 - sd * w, m0 - nm * w * 0.34, m0 + sd * w, m0 + nm * w * 0.16)])
            e = b + ax * LL - nm * 0.006; tip = bm.verts.new(U(at + e.x, e.y, e.z))
            for A, B in zip(rows, rows[1:]):
                for c in range(4): bm.faces.new((A[c], A[(c + 1) % 4], B[(c + 1) % 4], B[c]))
            for c in range(4): bm.faces.new((rows[-1][c], rows[-1][(c + 1) % 4], tip))
            bm.faces.new(rows[0])
        add(bm, lm)
turned('soil', [(0.812, 0), (0.813, 0.034)], (-0.09, 0, 0.05), sides=16)

# two cups on their saucers, one before each chair (B2085)
for (cx, cz) in ((0.2, 0.06), (-0.2, -0.05)):
    turned('china', [(0.75, 0), (0.75, 0.062), (0.757, 0.07), (0.76, 0.066), (0.758, 0)], (cx, 0, cz), sides=20)       # saucer
    turned('china', [(0.757, 0.024), (0.758, 0.03), (0.81, 0.04), (0.81, 0.034), (0.766, 0.026)], (cx, 0, cz), sides=20)
    turned('coffee', [(0.8, 0), (0.8, 0.035)], (cx, 0, cz), sides=20)
    box('china', (cx + (0.05 if cx > 0 else -0.05), 0.785, cz), (0.022, 0.03, 0.008), 0.003)                            # the handle

# Menu board (B2085): an A-frame of two wooden-framed slates, chalk lines and a drawn cup on each face.
at = SPOT['Board']
for sz in (-1, 1):
    parts = []
    parts.append(box('boardwood', (0, 0.5, 0), (0.56, 1.0, 0.03), 0.006))
    parts.append(box('slate', (0, 0.52, -0.016 * 1), (0.47, 0.84, 0.004)))
    HAND = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../world/art/fonts/BerkshireSwash-Regular.ttf')
    parts.append(words('chalk2', 'Today' if sz < 0 else 'Come in!', (0, 0.865, -0.0195), 0.062, HAND))                  # written by hand, not ruled bars (B2236)
    parts.append(stroke('chalk2', [(-0.16 + 0.32 * k / 10, 0.815 + 0.004 * math.sin(k * 1.9)) for k in range(11)], 0.006, -0.0192))
    for k, (what, cost) in enumerate((('Coffee', '2'), ('Hot cocoa', '3'), ('Apple pie', '4'), ('Soup & bread', '5'), ('Lemonade', '2'))):
        parts.append(words('chalk', what, (-0.19 + 0.004 * (k % 2), 0.755 - k * 0.073, -0.0195), 0.034, HAND, 'LEFT'))
        parts.append(words('chalk', cost, (0.185, 0.757 - k * 0.073, -0.0195), 0.036, HAND))
        n = (0.9, 1.2, 1.15, 1.55, 1.2)[k] * 0.155; parts += [stroke('chalk', [(x, 0.742 - k * 0.073), (x + 0.008, 0.742 - k * 0.073)], 0.005, -0.0192) for x in [-0.155 + n + 0.026 * q for q in range(12)] if x < 0.15]
    cup = [(-0.062, 0.335), (-0.060, 0.30), (-0.052, 0.262), (-0.036, 0.236), (-0.012, 0.226), (0.012, 0.226), (0.036, 0.236), (0.052, 0.262), (0.060, 0.30), (0.062, 0.335)]          # a cup in chalk, steam over it
    parts += [stroke('chalk', cup, 0.009, -0.0192), stroke('chalk', [(0.062 * math.cos(q * 0.5236), 0.335 + 0.010 * math.sin(q * 0.5236)) for q in range(13)], 0.006, -0.0192)]
    parts.append(stroke('chalk', [(0.060, 0.318), (0.082, 0.320), (0.095, 0.304), (0.090, 0.282), (0.072, 0.268), (0.056, 0.268)], 0.008, -0.0192))
    parts.append(stroke('chalk', [(-0.10 + 0.02 * k, 0.212 - 0.010 * math.sin(math.pi * k / 10)) for k in range(11)], 0.007, -0.0192))
    for dx in (-0.024, 0.0, 0.024): parts.append(stroke('chalk', [(dx + 0.007 * math.sin(k * 1.25), 0.352 + 0.008 * k) for k in range(7)], 0.005, -0.0192))
    for o in parts:                                                       # lean this leaf back and stand it off the middle
        for v in o.data.vertices:
            p0 = v.co - U(at, 0, 0)
            x, y, z = -p0.x, p0.z, -p0.y                                  # back to Unity's axes
            z = z + y * 0.19 - 0.19                                       # top at the middle, foot 19 cm out in front
            if sz > 0: x, z = -x, -z                                      # the other leaf, turned round
            v.co = U(at + x, y, z)
box('boardwood', (0, 0.99, 0), (0.5, 0.025, 0.06), 0.004)                  # the hinge rail on top

# Bistro chair (B2076, reworked B2242): steel tube bent the way bentwood cafe chairs are. The two back legs run up past the
# seat and over in one hoop, a smaller hoop stands inside it, a ring ties the legs, and the round seat is
# six wooden slats in a steel band. Same seat height, width and back height as before, so its colliders and sit point still fit.
at = SPOT['Chair']


def smooth(pts, n):
    """A flowing line through the points, n steps between each two."""
    P = [Vector(p) for p in pts]; out = []
    for i in range(len(P) - 1):
        p0, p1, p2, p3 = P[max(i - 1, 0)], P[i], P[i + 1], P[min(i + 2, len(P) - 1)]
        for k in range(n):
            t = k / n
            out.append(0.5 * (2 * p1 + (p2 - p0) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t + (3 * p1 - p0 - 3 * p2 + p3) * t ** 3))
    return out + [P[-1]]


def tube(m, pts, r, sides=8, ring=False):
    """A round tube along the points (this prop's own x, y, z); r is one size or one for each point. ring joins its ends."""
    n = len(pts); bm = bmesh.new(); rows = []; side = None
    for i, p in enumerate(pts):
        d = (pts[(i + 1) % n] - pts[i - 1]) if ring else (pts[min(i + 1, n - 1)] - pts[max(i - 1, 0)])
        d.normalize()
        if side is None: side = d.cross(Vector((0.31, 0.17, 0.93)) if abs(d.z) < 0.8 else Vector((0.95, 0.1, 0.2)))
        side = (side - d * side.dot(d)).normalized(); up = d.cross(side); q = r[i] if isinstance(r, (list, tuple)) else r
        rows.append([bm.verts.new(U(at + v.x, v.y, v.z)) for v in (p + (side * math.cos(2 * math.pi * k / sides) + up * math.sin(2 * math.pi * k / sides)) * q for k in range(sides))])
    for i in range(n if ring else n - 1):
        A, B = rows[i], rows[(i + 1) % n]
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k])).smooth = True
    if not ring: bm.faces.new(rows[0]); bm.faces.new(rows[-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    add(bm, m)


for k in range(6):                                                                                            # six wooden slats, their ends cut to the round
    z0 = -0.198 + k * 0.0664; z1 = z0 + 0.0590; R = 0.199
    edge = [(math.sqrt(max(R * R - z * z, 0.0016)), z) for z in (z0 + (z1 - z0) * j / 3 for j in range(4))]
    line = edge + [(-x, z) for x, z in reversed(edge)]; dip = [0.0025 * (1 - min(1, abs(z0 + 0.03) / 0.17))] * len(line)
    mid = (z0 + z1) / 2; bm = bmesh.new()
    low = [bm.verts.new(U(at + x, 0.440, z)) for x, z in line]; rim = [bm.verts.new(U(at + x, 0.4565 - d, z)) for (x, z), d in zip(line, dip)]
    top = [bm.verts.new(U(at + x * 0.985, 0.4605 - d, mid + (z - mid) * 0.86)) for (x, z), d in zip(line, dip)]; n = len(line)
    for A, B in ((low, rim), (rim, top)):
        for i in range(n): bm.faces.new((A[i], A[(i + 1) % n], B[(i + 1) % n], B[i]))
    bm.faces.new(top); bm.faces.new(low[::-1]); bmesh.ops.recalc_face_normals(bm, faces=bm.faces); add(bm, 'wood2')
turned('bistro', [(0.410, 0.196), (0.408, 0.203), (0.412, 0.210), (0.452, 0.211), (0.458, 0.207), (0.457, 0.201), (0.436, 0.199), (0.410, 0.196)], sides=28)      # the steel band they sit in
for sx in (-1, 1): box('bistro', (sx * 0.085, 0.434, 0), (0.024, 0.012, 0.372))                                # the two bars under them
back = [(0.178, 0.0, 0.205), (0.166, 0.20, 0.172), (0.160, 0.42, 0.150), (0.172, 0.58, 0.172), (0.168, 0.72, 0.194), (0.108, 0.815, 0.208), (0.0, 0.838, 0.213)]
tube('bistro', smooth(back + [(-x, y, z) for x, y, z in back[-2::-1]], 3), 0.0115)
inner = [(0.098, 0.445, 0.172), (0.108, 0.56, 0.178), (0.098, 0.68, 0.192), (0.0, 0.752, 0.203)]
tube('bistro', smooth(inner + [(-x, y, z) for x, y, z in inner[-2::-1]], 3), 0.008, 6)
for sx in (-1, 1):
    leg = smooth([(sx * 0.172, 0.0, -0.178), (sx * 0.150, 0.20, -0.152), (sx * 0.136, 0.415, -0.136)], 3)
    tube('bistro', leg, [0.009 + 0.004 * i / (len(leg) - 1) for i in range(len(leg))])
    for lx, lz in ((0.172, -0.178), (0.178, 0.205)):                                                          # rubber feet
        turned('rubber' if 'rubber' in M else 'bistro', [(0.0, 0), (0.0, 0.016), (0.02, 0.0145), (0.022, 0)], (sx * lx, 0, lz), sides=8)
tube('bistro', [Vector((0.207 * math.cos(2 * math.pi * k / 24), 0.235, 0.017 + 0.207 * math.sin(2 * math.pi * k / 24))) for k in range(24)], 0.0075, 6, True)

# ------------------------------------------------------------------ one mesh, the bake, then one object each
bpy.context.view_layer.update()
bpy.ops.object.select_all(action='DESELECT')
for o in made: o.select_set(True)
bpy.context.view_layer.objects.active = made[0]
bpy.ops.object.join()
kit = made[0]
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
nodes = [m.node_tree.nodes.new('ShaderNodeTexImage') for m in kit.data.materials]


def bake(size, samples, what):
    im = bpy.data.images.new('bake', size, size, float_buffer=True)
    for m, n in zip(kit.data.materials, nodes): n.image = im; m.node_tree.nodes.active = n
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


lum = bake(SIZE, SAMPLES, {'DIRECT', 'INDIRECT'})
on = lum[..., 3] > 0.5
light = spread(lum[..., :3], on, 6).mean(-1)
light = np.clip(light / max(np.percentile(light[on], 85), 1e-6), 0, 1.1)
# the light is baked over the plain colors first: with the weathering in it, every bounce would work it out again
for k in ('red', 'green', 'blue', 'yellow'): weather(k, 'paint')
for k in ('bistro', 'iron'): weather(k, 'light')
for k in ('steel', 'cap', 'dark'): weather(k, 'metal')
for k in ('wood', 'wood2', 'boardwood'): weather(k, 'wood')
weather('marble', 'stone')
col = bake(SIZE, 4, {'COLOR'})
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * (0.42 + 0.58 * light)[..., None]
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Street_Props_col.jpg', quality=92, subsampling=0)

one = bpy.data.materials.new('Street_Props')
objs = []
for name, x in SPOT.items():
    bm = bmesh.new(); bm.from_mesh(kit.data)
    mid = U(x, 0, 0)
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if abs(f.calc_center_median().x - mid.x) > 1.4], context='FACES')
    bmesh.ops.translate(bm, vec=-mid, verts=bm.verts)
    me = bpy.data.meshes.new('Prop_' + name); bm.to_mesh(me); bm.free(); me.materials.append(one)
    for p in me.polygons: p.material_index = 0; p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(40))
    o = bpy.data.objects.new('Prop_' + name, me); sc.collection.objects.link(o); objs.append(o)
    print('RESULT', o.name, len(me.polygons), 'faces', [round(v, 2) for v in o.dimensions])
bpy.data.objects.remove(kit); bpy.data.objects.remove(ground)
bpy.ops.object.select_all(action='DESELECT')
for o in objs: o.select_set(True)
os.makedirs('/tmp/sp', exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/sp/props.blend')
bpy.ops.export_scene.fbx(filepath=OUT + '/Street_Props.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
