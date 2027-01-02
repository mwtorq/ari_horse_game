"""The outside of the city bus (B1984): a rounded body with flush glazing, doors, lamps, mirrors, bumpers and real wheels.

    python3 -I unity/Tools/city/build_bus_outside.py [texture size] [samples]        (Blender's bpy module; about 3 minutes)

Writes unity/Assets/CityLife/Art/Bus_Outside.fbx (objects Bus_Paint, Bus_Trim, Bus_Glass, Bus_Sign, Bus_Wheel),
Bus_Outside_col.jpg (color with soft shade in it; the paint is near white, so each bus tints it).
Same space as build_bus_inside.py: x to the curb, y up from the road, z to the nose, in meters; the windows, posts and doors
sit where they do inside. Run build_bus_inside.py first.
B2108: nothing lies behind the glass any more. The black band was 4 mm behind the panes and covered most of them in the game
(build 3748: side windows black, with slivers of glass). The body, the band and the panes now meet edge to edge. The paint has
road dirt along the bottom and behind the wheels, and seams between its panels.
B2184: the riders behind the glass are the game's own people in the poses they ride in (bus_riders.py; they were drawn outlines),
the wheels stand in wells cut into the body (they were in front of a black disc), and the sides carry the bus line's name, the
bus's number and a theater and a coast poster from the city's poster sheet (town_posters_diff.jpg).
The two window pictures are made by build_bus_windows.py.
"""
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('BUS_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife')
ASSETS = os.path.normpath(HERE + '/../../Assets')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 2048
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 64
SILL, HEAD = 1.775, 2.825
POSTS = [4.8, 3.4, 2.0, 0.6, -0.8, -2.2, -3.6, -5.0]
DOORS = [(4.25, 5.55), (-1.05, 0.25)]
WHEELS, WR = (3.6, -3.9), 0.52
SIDE = 1.25                                                             # half the width
ARCH, WELL = 0.645, 0.80                                                # a wheel well's radius, and how near the middle it reaches
# Bus_Windows.jpg: two rows for the sides (seen from the curb side, then from the street side), then the windshield, the
# back window and the route sign. Each side row shows y 0.4 to 3.0 over the whole length.
ATW, ATH, ROW, LOW = 2048, 1024, 384, 256
SIGN = (1024, 768, 1024, 128)

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's; the FBX export turns them back
made, glass, signs = [], [], []


def mat(name, color, rough=0.5, metal=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1)
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    return m


M = {
    'paint': mat('paint', (0.86, 0.86, 0.86), 0.35),
    'white': mat('white', (0.80, 0.80, 0.78), 0.4),
    'black': mat('black', (0.012, 0.012, 0.014), 0.4),
    'dark': mat('dark', (0.05, 0.052, 0.056), 0.6),
    'steel': mat('steel', (0.42, 0.43, 0.44), 0.4),
    'chrome': mat('chrome', (0.62, 0.63, 0.64), 0.25),
    'lamp': mat('lamp', (0.92, 0.90, 0.80), 0.3),
    'amber': mat('amber', (0.85, 0.36, 0.03), 0.35),
    'red': mat('red', (0.55, 0.025, 0.02), 0.35),
    'tire': mat('tire', (0.022, 0.022, 0.024), 0.85),
    'glass': mat('glass', (0.02, 0.02, 0.02), 0.1),
}


def soil(m, seams):
    """Road dirt low on the body and behind the wheels, streaks under the roof edge, and (seams) the joints between panels."""
    nt = m.node_tree; b = nt.nodes['Principled BSDF']; col = b.inputs['Base Color']
    at = nt.nodes.new('ShaderNodeTexCoord'); sp = nt.nodes.new('ShaderNodeSeparateXYZ'); nt.links.new(at.outputs['Object'], sp.inputs[0])
    def mth(op, x, y=0.0):
        q = nt.nodes.new('ShaderNodeMath'); q.operation = op
        for k, v in enumerate((x, y)):
            if isinstance(v, (int, float)): q.inputs[k].default_value = v
            else: nt.links.new(v, q.inputs[k])
        return q.outputs[0]
    def ramp(x, a, b_, y0, y1):
        q = nt.nodes.new('ShaderNodeMapRange'); nt.links.new(x, q.inputs['Value'])
        for key, v in (('From Min', a), ('From Max', b_), ('To Min', y0), ('To Max', y1)): q.inputs[key].default_value = v
        return q.outputs['Result']
    def noise(scale, stretch, detail=6):
        mp = nt.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value = stretch; nt.links.new(at.outputs['Object'], mp.inputs['Vector'])
        n = nt.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = scale; n.inputs['Detail'].default_value = detail
        nt.links.new(mp.outputs['Vector'], n.inputs['Vector']); return n.outputs['Fac']
    up, z = sp.outputs[2], mth('MULTIPLY', sp.outputs[1], -1.0)          # height, and the bus's own z (to the nose)
    low = mth('POWER', ramp(up, 0.5, 1.5, 1.0, 0.0), 1.6)
    dirt = mth('MULTIPLY', low, ramp(noise(3.0, (1, 1, 1)), 0.3, 0.7, 0.35, 1.0))
    for w in WHEELS:                                                    # thrown back from each wheel, highest right behind it
        behind = mth('MULTIPLY', mth('GREATER_THAN', mth('SUBTRACT', w, z), 0.55), ramp(mth('SUBTRACT', w, z), 0.55, 2.3, 1.0, 0.0))
        dirt = mth('MAXIMUM', dirt, mth('MULTIPLY', mth('MULTIPLY', behind, ramp(up, 0.5, 1.35, 1.0, 0.0)), ramp(noise(7.0, (1, 1, 1)), 0.3, 0.65, 0.3, 1.0)))
    runs = mth('MULTIPLY', ramp(noise(5.0, (3, 3, 0.12), 3), 0.55, 0.75, 0.0, 0.12), ramp(up, 1.0, 1.7, 0.4, 1.0))
    film = ramp(noise(2.2, (1, 1, 1)), 0.35, 0.65, 0.93, 1.0)
    keep = mth('MULTIPLY', mth('SUBTRACT', 1.0, runs), film)
    if seams:
        for w in SEAMS: keep = mth('MULTIPLY', keep, ramp(mth('ABSOLUTE', mth('SUBTRACT', z, w)), 0.005, 0.014, 0.45, 1.0))
        keep = mth('MULTIPLY', keep, ramp(mth('ABSOLUTE', mth('SUBTRACT', up, 0.96)), 0.004, 0.012, 0.6, 1.0))
    base = nt.nodes.new('ShaderNodeMix'); base.data_type = 'RGBA'; base.inputs[6].default_value = col.default_value; base.inputs[7].default_value = (0.20, 0.17, 0.135, 1)
    nt.links.new(mth('MULTIPLY', dirt, 0.8), base.inputs['Factor'])
    out = nt.nodes.new('ShaderNodeMix'); out.data_type = 'RGBA'; out.blend_type = 'MULTIPLY'; out.inputs['Factor'].default_value = 1.0
    nt.links.new(base.outputs[2], out.inputs[6]); nt.links.new(keep, out.inputs[7]); nt.links.new(out.outputs[2], col)


SEAMS = [5.62, 2.7, 1.3, -1.5, -2.95, -4.85]
soil(M['paint'], True); soil(M['white'], False); soil(M['dark'], False)


def add(bm, m, name, to=None, smooth=False):
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free()
    me.materials.append(M[m])
    o = bpy.data.objects.new(name, me); sc.collection.objects.link(o); (made if to is None else to).append(o)
    if smooth:
        for p in o.data.polygons: p.use_smooth = True
        o.data.set_sharp_from_angle(angle=math.radians(50))
    return o


def box(m, c, s, bevel=0.0, seg=2):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1)
    bmesh.ops.transform(bm, matrix=Matrix.Diagonal((s[0], s[2], s[1], 1)), verts=bm.verts)
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    bmesh.ops.translate(bm, vec=U(*c), verts=bm.verts)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return add(bm, m, 'box', smooth=bool(bevel))


def tube(m, path, r=0.017, sides=8):
    pts = [U(*p) for p in path]
    bm = bmesh.new(); rings = []; up = None
    for i, p in enumerate(pts):
        t = ((pts[min(i + 1, len(pts) - 1)] - p).normalized() + (p - pts[max(i - 1, 0)]).normalized()).normalized()
        a = t.orthogonal().normalized() if up is None else (up - t * up.dot(t)).normalized()
        up = a; b = t.cross(a)
        rings.append([bm.verts.new(p + (a * math.cos(q) + b * math.sin(q)) * r) for q in (2 * math.pi * k / sides for k in range(sides))])
    for A, B in zip(rings, rings[1:]):
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k]))
    bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return add(bm, m, 'tube', smooth=True)


def bend(points, r=0.05, n=4):
    out = [Vector(points[0])]
    for a, b, c in zip(points, points[1:], points[2:]):
        a, b, c = Vector(a), Vector(b), Vector(c)
        s, e = b + (a - b).normalized() * r, b + (c - b).normalized() * r
        for k in range(n + 1):
            t = k / n
            out.append(s.lerp(b, t).lerp(b.lerp(e, t), t))
    return out + [Vector(points[-1])]


def flat(m, pts, n, uv=None, to=None):
    """A flat face through points (Unity axes) that looks along n; uv gives each corner its place in Bus_Windows.jpg."""
    bm = bmesh.new()
    vs = [bm.verts.new(U(*p)) for p in pts]
    f = bm.faces.new(vs); f.normal_update()
    if f.normal.dot(U(*n)) < 0: bmesh.ops.reverse_faces(bm, faces=[f])
    if uv:
        layer = bm.loops.layers.uv.new('UVMap')
        where = {v: uv(Vector(p)) for v, p in zip(vs, pts)}
        for loop in f.loops: loop[layer].uv = where[loop.vert]
    return add(bm, m, 'flat', to)


def quad(m, c, n, up, w, h, uv=None, to=None):
    c, n, up = Vector(c), Vector(n), Vector(up)
    r = n.cross(up).normalized()                                        # to the right of someone looking at it (Unity's axes are left-handed)
    return flat(m, [c - r * w / 2 - up * h / 2, c + r * w / 2 - up * h / 2, c + r * w / 2 + up * h / 2, c - r * w / 2 + up * h / 2], n, uv, to)


def framed(at, region, holes):
    """The black surround, in the plane at(a, b) gives: all of the region's rectangles (a0, a1, b0, b1) except the holes, where the glass goes."""
    A = sorted({round(q, 5) for h in region + holes for q in h[:2]}); B = sorted({round(q, 5) for h in region + holes for q in h[2:]})
    inside = lambda a, b, hs: any(h[0] < a < h[1] and h[2] < b < h[3] for h in hs)
    n = at(None, None)
    for b0, b1 in zip(B, B[1:]):
        run = None
        for a0, a1 in list(zip(A, A[1:])) + [(None, None)]:
            on = a0 is not None and inside((a0 + a1) / 2, (b0 + b1) / 2, region) and not inside((a0 + a1) / 2, (b0 + b1) / 2, holes)
            if on: run = (run[0], a1) if run else (a0, a1)
            elif run: flat('black', [at(run[0], b0), at(run[1], b0), at(run[1], b1), at(run[0], b1)], n); run = None


def side_uv(row):
    return lambda p: ((p.z + 6) / 12, 1 - (row * ROW + (3.0 - p.y) / 2.6 * ROW) / ATH)


def end_uv(name, flip):
    """The windshield and the back window: each pane has its own picture, to its edges (ENDS in build_bus_windows.py, B2345)."""
    (x, y, px, py), (mid, wide, high) = {'front': ((0, 2 * ROW, 460, 250), (2.08, 2.1, 1.14)), 'back': ((468, 2 * ROW, 548, 231), (2.3, 1.9, 0.8))}[name]
    return lambda p: ((x + 4 + ((wide / 2 - p.x) if flip else (p.x + wide / 2)) / wide * (px - 8)) / ATW, 1 - (y + 4 + (mid + high / 2 - p.y) / high * (py - 8)) / ATH)


def pane(c, n, w, h, uv, edge=0.035):
    """A window bonded flush: the glass with its black border."""
    c = Vector(c); n = Vector(n)
    quad('black', c - n * 0.003, n, (0, 1, 0), w + 2 * edge, h + 2 * edge)
    quad('glass', c, n, (0, 1, 0), w, h, uv, glass)


# ------------------------------------------------------------------ body

bm = bmesh.new()
bmesh.ops.create_cube(bm, size=1)
bmesh.ops.transform(bm, matrix=Matrix.Diagonal((2 * SIDE, 12.0, 2.82, 1)), verts=bm.verts)
bmesh.ops.bevel(bm, geom=bm.edges[:], offset=0.16, segments=4, affect='EDGES', profile=0.5)
bmesh.ops.translate(bm, vec=(0, 0, 1.76), verts=bm.verts)
for h in (0.62, 1.60, 1.74, 2.9):
    bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=(0, 0, h), plane_no=(0, 0, 1))
bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
solid = add(bm, 'paint', 'solid'); made.remove(solid)
for z in WHEELS:                                                        # the wheel wells, cut from both sides
    for sd in (-1, 1):
        bm = bmesh.new()
        bmesh.ops.create_cone(bm, cap_ends=True, segments=40, radius1=ARCH, radius2=ARCH, depth=0.6)
        bmesh.ops.rotate(bm, cent=(0, 0, 0), matrix=Matrix.Rotation(math.pi / 2, 3, 'Y'), verts=bm.verts)
        bmesh.ops.translate(bm, vec=U(sd * (WELL + 0.3), WR, z), verts=bm.verts)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        cut = add(bm, 'dark', 'cut'); made.remove(cut)
        mod = solid.modifiers.new('well', 'BOOLEAN'); mod.object = cut; mod.operation = 'DIFFERENCE'; mod.solver = 'EXACT'
        bpy.context.view_layer.objects.active = solid; bpy.ops.object.modifier_apply(modifier='well'); bpy.data.objects.remove(cut)
bm = bmesh.new(); bm.from_mesh(solid.data); bpy.data.objects.remove(solid)
SIDE_REGION = {-1: [(-5.75, 5.75, 1.72, 2.88)], 1: [(-5.75, 5.75, 1.72, 2.88)] + [(z0 - 0.05, z1 + 0.05, 0.52, 2.86) for z0, z1 in DOORS]}
NOSE_REGION, TAIL_REGION = (-1.09, 1.09, 1.45, 2.99), (-0.99, 0.99, 1.85, 2.75)
for co, no in [((0, -z, 0), (0, 1, 0)) for z in sorted({q for a in SIDE_REGION[1] for q in a[:2]})] + [((0, 0, y), (0, 0, 1)) for y in (0.52, 1.45, 1.72, 1.85, 2.75, 2.86, 2.88, 2.99)] \
        + [((x, 0, 0), (1, 0, 0)) for x in (-1.09, -0.99, 0.99, 1.09)]:
    bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=co, plane_no=no)
gone = []
for f in bm.faces:                                                      # open where the glass and its surround go
    c = f.calc_center_median(); x, y, z = -c.x, c.z, -c.y
    if abs(x) > SIDE - 1e-3: gone += [f] * any(a0 < z < a1 and b0 < y < b1 for a0, a1, b0, b1 in SIDE_REGION[1 if x > 0 else -1])
    elif abs(z) > 6 - 1e-3:
        a0, a1, b0, b1 = NOSE_REGION if z > 0 else TAIL_REGION
        gone += [f] * (a0 < x < a1 and b0 < y < b1)
bmesh.ops.delete(bm, geom=gone, context='FACES')
shell = add(bm, 'paint', 'shell', smooth=True)
shell.data.materials.append(M['white']); shell.data.materials.append(M['dark'])
for p in shell.data.polygons:
    y = p.center.z
    x, z = -p.center.x, -p.center.y
    well = WELL - 0.01 < abs(x) < SIDE - 0.001 and any(math.hypot(y - WR, z - w) < ARCH + 0.004 for w in WHEELS)
    p.material_index = 2 if y < 0.62 or well else 1 if (1.60 < y < 1.74 or y > 2.9) else 0
    if well: p.use_smooth = True

for sd in (-1, 1):
    X = sd * SIDE
    n = (sd, 0, 0)
    holes = []
    bays = [(POSTS[i + 1] + 0.05, POSTS[i] - 0.05) for i in range(len(POSTS) - 1)]
    if sd < 0: bays.append((4.86, 5.68))                                           # the driver's window
    for lo, hi in bays:
        parts = [(lo, hi)]
        if sd > 0:
            for a, b in DOORS:
                parts = [q for p0, p1 in parts for q in ((p0, min(p1, a - 0.09)), (max(p0, b + 0.09), p1))]
        for p0, p1 in parts:
            if p1 - p0 > 0.45: holes.append((p0, p1, SILL, HEAD)); quad('glass', (X, (SILL + HEAD) / 2, (p0 + p1) / 2), n, (0, 1, 0), p1 - p0, HEAD - SILL, side_uv(0 if sd > 0 else 1), glass)
    if sd > 0: holes += [(a + 0.035, b - 0.035, 0.62, 2.74) for z0, z1 in DOORS for a, b in ((z0 + 0.03, (z0 + z1) / 2 - 0.012), ((z0 + z1) / 2 + 0.012, z1 - 0.03))]
    framed(lambda a, b: (sd, 0, 0) if a is None else (X, b, a), SIDE_REGION[sd], holes)          # the dark band the windows sit in
    rails = [(-5.7, -4.62), (-3.18, 2.88), (4.32, 5.7)]
    if sd > 0: rails = [(-5.7, -4.62), (-3.18, -1.14), (0.34, 2.88)]
    for a, b in rails: box('dark', (X + sd * 0.008, 0.70, (a + b) / 2), (0.022, 0.06, b - a), 0.008)
    for z in WHEELS:                                                               # wheel arches
        tube('dark', [(X, WR + ARCH * math.sin(math.radians(q)), z + ARCH * math.cos(math.radians(q))) for q in range(-14, 195, 8)], 0.028)
    box('amber', (X + sd * 0.004, 1.47, 5.74), (0.02, 0.05, 0.12), 0.006)
    box('red', (X + sd * 0.004, 1.47, -5.72), (0.02, 0.05, 0.12), 0.006)
    # Mirrors on arms at the front corners.
    tube('black', bend([(sd * 1.2, 2.93, 5.72), (sd * 1.47, 2.93, 5.97), (sd * 1.47, 2.6, 6.0)], 0.08), 0.018)
    box('black', (sd * 1.49, 2.38, 6.0), (0.2, 0.44, 0.07), 0.03)
for z0, z1 in DOORS:                                                               # two glazed leaves each, on the curb side
    zm = (z0 + z1) / 2
    for a, b in ((z0 + 0.03, zm - 0.012), (zm + 0.012, z1 - 0.03)):
        quad('glass', (SIDE, 1.68, (a + b) / 2), (1, 0, 0), (0, 1, 0), b - a - 0.07, 2.12, side_uv(0), glass)
        box('black', (SIDE + 0.01, 1.46, (a + b) / 2), (0.03, 0.05, b - a - 0.07))
# Front: windshield, route sign, lamps, grille, bumper, wipers.
framed(lambda a, b: (0, 0, 1) if a is None else (a, b, 6.0), [NOSE_REGION], [(-1.05, 1.05, 1.51, 2.65), (-0.85, 0.85, 2.72375, 2.93625)])
quad('glass', (0, 2.08, 6.0), (0, 0, 1), (0, 1, 0), 2.1, 1.14, end_uv('front', True), glass)
box('black', (0, 2.08, 6.008), (0.03, 1.14, 0.024))
sx, sy, sw, sh = SIGN
quad('glass', (0, 2.83, 6.0), (0, 0, 1), (0, 1, 0), 1.7, 0.2125, lambda p: ((sx + (0.85 - p.x) / 1.7 * sw) / ATW, 1 - (sy + (2.83 + 0.10625 - p.y) / 0.2125 * sh) / ATH), signs)
box('dark', (0, 1.1, 6.004), (1.02, 0.32, 0.02), 0.01)
quad('black', (0, 1.1, 6.016), (0, 0, 1), (0, 1, 0), 0.96, 0.27)
for k in range(5): box('dark', (0, 0.99 + 0.055 * k, 6.02), (0.96, 0.016, 0.026), 0.005)


def turned(m, x, y, prof, sides=20):
    """A round part on the nose, from (radius, z) points."""
    bm = bmesh.new()
    rings = [[bm.verts.new(U(x + r * math.cos(q), y + r * math.sin(q), z)) for q in (2 * math.pi * k / sides for k in range(sides))] if r else [bm.verts.new(U(x, y, z))] for r, z in prof]
    for A, B in zip(rings, rings[1:]):
        for k in range(sides):
            vs = [A[k % len(A)], A[(k + 1) % len(A)], B[(k + 1) % len(B)], B[k % len(B)]]
            bm.faces.new([v for i, v in enumerate(vs) if v not in vs[:i]])
    bm.normal_update()
    for f in bm.faces:
        if f.normal.dot(U(0, 0, 1)) < 0: f.normal_flip()
    return add(bm, m, 'round', smooth=True)


for sd in (-1, 1):
    # Two round sealed beams in a dark housing (B2275): a chrome rim, a bowl that mirrors, the bulb's cap in the middle. They were one
    # flat cream plate. Further out the turn signal, where CityLifeBuild lights it.
    box('chrome', (sd * 0.785, 0.99, 5.996), (0.50, 0.25, 0.03), 0.04, 3); box('black', (sd * 0.785, 0.99, 6.0), (0.47, 0.22, 0.032), 0.035, 3)
    for x in (0.635, 0.805):
        turned('chrome', sd * x, 0.99, [(0.084, 6.014), (0.084, 6.028), (0.073, 6.030), (0.071, 6.022)])
        turned('chrome', sd * x, 0.99, [(0.071, 6.022), (0.056, 6.0185), (0.034, 6.0175)])
        turned('steel', sd * x, 0.99, [(0.034, 6.0175), (0.026, 6.021)]); turned('lamp', sd * x, 0.99, [(0.026, 6.021), (0.016, 6.026), (0, 6.028)])
    box('amber', (sd * 0.955, 0.99, 6.0), (0.10, 0.17, 0.04), 0.02)
    tube('black', [(sd * 0.56, 1.475, 6.012), (sd * 0.56, 1.49, 6.03), (sd * 0.30, 1.80, 6.026)], 0.010, 6)               # the wiper's arm
    tube('black', [(sd * 0.56, 1.475, 6.0), (sd * 0.56, 1.475, 6.034)], 0.022, 8); tube('black', [(sd * 0.47, 1.545, 6.012), (sd * 0.13, 2.055, 6.012)], 0.012, 6)      # its pivot and the blade
    # Back: tail lamps and brake lights.
    box('red', (sd * 0.99, 1.27, -5.995), (0.15, 0.3, 0.04), 0.02)
    box('amber', (sd * 0.99, 1.6, -5.995), (0.15, 0.2, 0.04), 0.02)
    box('lamp', (sd * 0.99, 1.0, -5.995), (0.15, 0.13, 0.04), 0.02)
    box('red', (sd * 0.85, 2.96, -5.99), (0.22, 0.06, 0.03), 0.01)
# The amber marker lamps over the route sign, three together and one near each corner (B2477: four were sunk in the roof's curve, out of
# sight). CityLifeBuild.MarkerLamps lights them after dark: same places there.
for x in (-0.92, -0.165, 0.0, 0.165, 0.92):
    box('black', (x, 3.055, 5.997), (0.122, 0.052, 0.034), 0.008); box('amber', (x, 3.055, 6.002), (0.096, 0.034, 0.036), 0.008)
# The bumper in three parts with gaps between them, a rubber strip along it, towing eyes and a plate with its number.
box('dark', (0, 0.5, 6.03), (1.56, 0.27, 0.2), 0.03, 3)
for sd in (-1, 1):
    box('dark', (sd * 1.0125, 0.5, 6.03), (0.435, 0.27, 0.2), 0.05, 3); box('black', (sd * 1.0125, 0.575, 6.128), (0.37, 0.05, 0.03), 0.012)
    box('black', (sd * 0.55, 0.455, 6.126), (0.10, 0.07, 0.014), 0.006); tube('steel', bend([(sd * 0.525, 0.44, 6.12), (sd * 0.525, 0.44, 6.16), (sd * 0.575, 0.44, 6.16), (sd * 0.575, 0.44, 6.12)], 0.018, 3), 0.009, 6)
box('black', (0, 0.575, 6.128), (1.5, 0.05, 0.03), 0.012)
box('steel', (0, 0.462, 6.130), (0.335, 0.175, 0.008), 0.003); box('white', (0, 0.462, 6.134), (0.315, 0.155, 0.006), 0.002)
# The bike rack every city bus carries on its nose, folded up against it: two wheel trays in a frame, two arms to the bumper.
Z0 = 6.175
tube('steel', bend([(-0.5, 0.70, Z0), (-0.5, 1.27, Z0 + 0.02), (0.5, 1.27, Z0 + 0.02), (0.5, 0.70, Z0), (-0.5, 0.70, Z0), (-0.5, 0.75, Z0)], 0.07), 0.016, 8)
for y in (0.84, 1.10):
    for dy in (-0.032, 0.032): tube('steel', [(-0.5, y + dy, Z0 + 0.01), (0.5, y + dy, Z0 + 0.01)], 0.009, 6)
    for k in range(7): tube('steel', [(-0.42 + 0.14 * k, y - 0.032, Z0 + 0.006), (-0.42 + 0.14 * k, y, Z0 - 0.018), (-0.42 + 0.14 * k, y + 0.032, Z0 + 0.006)], 0.006, 5)
    hook = 1 if y > 1 else -1                                          # the sprung arm that holds a front wheel
    tube('dark', bend([(hook * 0.46, y, Z0 + 0.03), (hook * 0.02, y, Z0 + 0.036), (hook * 0.02, y + 0.07, Z0 + 0.036)], 0.03), 0.011, 6)
for sd in (-1, 1):
    tube('dark', bend([(sd * 0.3, 0.60, 6.10), (sd * 0.3, 0.64, Z0), (sd * 0.3, 1.27, Z0 + 0.02)], 0.03), 0.015, 8)
framed(lambda a, b: (0, 0, -1) if a is None else (a, b, -6.0), [TAIL_REGION], [(-0.95, 0.95, 1.9, 2.7)])
quad('glass', (0, 2.3, -6.0), (0, 0, -1), (0, 1, 0), 1.9, 0.8, end_uv('back', False), glass)
quad('black', (0, 1.2, -6.014), (0, 0, -1), (0, 1, 0), 1.7, 0.72)
for k in range(8): box('dark', (0, 0.9 + 0.085 * k, -6.02), (1.6, 0.03, 0.026))
box('dark', (0, 0.5, -6.03), (2.46, 0.27, 0.2), 0.05, 3)
box('white', (0, 0.72, -6.006), (0.5, 0.13, 0.008))
# The bus line's name, the bus's number, and a poster on each side (B2184).
FONT = bpy.data.fonts.load(f'{ASSETS}/Fonts/Resources/GameFont/Signika-Bold.ttf')


def letters(text, c, n, high, m='white'):
    """Painted words, their middle at c on a wall that looks along n (Unity axes); high is the height of a capital."""
    cu = bpy.data.curves.new('words', 'FONT'); cu.body = text; cu.font = FONT; cu.size = high / 0.66; cu.align_x = 'CENTER'; cu.resolution_u = 1
    o = bpy.data.objects.new('words', cu); me = bpy.data.meshes.new_from_object(o); bpy.data.objects.remove(o)
    N = U(*n); right = (-N).cross(Vector((0, 0, 1)))
    M_ = Matrix((right, (0, 0, 1), N)).transposed().to_4x4(); M_.translation = U(*c) + N * 0.009 - Vector((0, 0, high / 2))   # clear of the paint, which ate them in the stills at 4 mm (B2316)
    me.transform(M_); bm = bmesh.new(); bm.from_mesh(me); bmesh.ops.triangulate(bm, faces=bm.faces)
    return add(bm, m, 'words')


def poster(name, im, c, n, w, h):
    """A poster in a steel frame on the bus's side."""
    path = f'/tmp/bo/{name}.png'; os.makedirs('/tmp/bo', exist_ok=True); im.save(path)
    M[name] = mat(name, (1, 1, 1), 0.5); nt = M[name].node_tree
    t = nt.nodes.new('ShaderNodeTexImage'); t.image = bpy.data.images.load(path); t.extension = 'EXTEND'
    at, mp = nt.nodes.new('ShaderNodeTexCoord'), nt.nodes.new('ShaderNodeVectorMath'); mp.operation = 'MULTIPLY_ADD'
    sw = nt.nodes.new('ShaderNodeVectorMath'); sw.operation = 'DOT_PRODUCT'     # along the side, left to right as it is seen
    N = U(*n); right = (-N).cross(Vector((0, 0, 1))); mid = U(*c)
    sep, com = nt.nodes.new('ShaderNodeSeparateXYZ'), nt.nodes.new('ShaderNodeCombineXYZ')
    nt.links.new(at.outputs['Object'], sw.inputs[0]); sw.inputs[1].default_value = right
    nt.links.new(at.outputs['Object'], sep.inputs[0]); nt.links.new(sw.outputs['Value'], com.inputs[0]); nt.links.new(sep.outputs[2], com.inputs[1])
    nt.links.new(com.outputs[0], mp.inputs[0]); mp.inputs[1].default_value = (1 / w, 1 / h, 0); mp.inputs[2].default_value = (0.5 - mid.dot(right) / w, 0.5 - mid.z / h, 0)
    nt.links.new(mp.outputs[0], t.inputs[0]); nt.links.new(t.outputs[0], nt.nodes['Principled BSDF'].inputs['Base Color'])
    c, n = Vector(c), Vector(n)
    quad('steel', c + n * 0.008, n, (0, 1, 0), w + 0.07, h + 0.07); quad(name, c + n * 0.016, n, (0, 1, 0), w, h)


def art(wide, high, ground, pictures, lines):
    """A wide poster: pictures as (box on the city's poster sheet, left edge, width), lines as (words, font size, x, y, color)."""
    sheet = Image.open(f'{ASSETS}/World/Art/Textures/Town/town_posters_diff.jpg').convert('RGB'); k = sheet.width / 700
    im = Image.new('RGB', (wide, high), ground)
    for (x0, y0, x1, y1), left, w in pictures:
        q = sheet.crop([int(v * k) for v in (x0, y0, x1, y1)]); z = max(w / q.width, high / q.height)
        q = q.resize((int(q.width * z) + 1, int(q.height * z) + 1), Image.LANCZOS); dx, dy = (q.width - w) // 2, (q.height - high) // 12
        im.paste(q.crop((dx, dy, dx + w, dy + high)), (left, 0))
    d = ImageDraw.Draw(im)
    for words, size, x, y, color in lines: d.text((x, y), words, font=ImageFont.truetype(f'{ASSETS}/Fonts/Resources/GameFont/Signika-Bold.ttf', size), fill=color, anchor='mm')
    return im


poster('theater', art(1600, 310, (104, 20, 26), [((443, 468, 535, 596), 0, 380), ((303, 468, 396, 596), 1220, 380)],
                      [('Moonlight Riders', 104, 800, 118, (242, 206, 110)), ('Horses on stage at the Grand Theater', 46, 800, 218, (246, 236, 214))]), (-SIDE, 1.15, -0.95), (-1, 0, 0), 3.4, 0.66)
poster('coast', art(800, 320, (30, 66, 92), [((145, 222, 274, 372), 0, 400)],
                    [('The Coast', 84, 600, 120, (246, 236, 214)), ('by morning bus', 46, 600, 205, (150, 208, 220))]), (SIDE, 1.15, -2.14), (1, 0, 0), 1.55, 0.62)
letters('City Transit', (-SIDE, 1.27, 1.88), (-1, 0, 0), 0.24); letters('City Transit', (SIDE, 1.27, 1.55), (1, 0, 0), 0.24)
for sd in (-1, 1): letters('214', (sd * SIDE, 1.40, 5.28 if sd < 0 else 2.62), (sd, 0, 0), 0.13)
letters('214', (0.86, 1.28, 6.0), (0, 0, 1), 0.12); letters('BUS 214', (0, 0.462, 6.136), (0, 0, 1), 0.068, 'black'); letters('214', (-0.55, 1.68, -6.0), (0, 0, -1), 0.12)
# Roof: the cooler and two hatches.
box('white', (0, 3.25, -1.2), (1.7, 0.2, 2.8), 0.07, 3)
box('dark', (0, 3.352, -1.2), (1.2, 0.008, 1.7))
for z in (2.7, -4.3): box('white', (0, 3.185, z), (0.8, 0.05, 0.8), 0.02)

# ------------------------------------------------------------------ wheel (made beside the bus, moved to its own middle below)

WX = 5.0


def lathe(prof, sides=28):
    """A wheel turned from (across, radius) points, its axle along x; rim inside 0.3 m, tire outside."""
    out = []
    for m, lo, hi in (('steel', 0.0, 0.3), ('tire', 0.3, 9.0)):
        bm = bmesh.new(); rings = []
        for x, r in prof:
            if r < 1e-6: rings.append([bm.verts.new(U(WX + x, WR, 0))])
            else: rings.append([bm.verts.new(U(WX + x, WR + r * math.cos(q), r * math.sin(q))) for q in (2 * math.pi * k / sides for k in range(sides))])
        for (A, B), ((_, ra), (_, rb)) in zip(zip(rings, rings[1:]), zip(prof, prof[1:])):
            if not (lo - 1e-6 <= min(ra, rb) and max(ra, rb) <= hi + 1e-6): continue
            for k in range(sides):
                a0, a1 = A[k % len(A)], A[(k + 1) % len(A)]
                b0, b1 = B[k % len(B)], B[(k + 1) % len(B)]
                vs = [v for i, v in enumerate((a0, a1, b1, b0)) if v not in (a0, a1, b1, b0)[:i]]
                if len(vs) >= 3: bm.faces.new(vs)
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        out.append(add(bm, m, 'wheel', smooth=True))
    return out


half = [(0.10, 0.0), (0.10, 0.07), (0.075, 0.09), (0.07, 0.235), (0.125, 0.265), (0.13, 0.30), (0.15, 0.335), (0.17, 0.40), (0.17, 0.465), (0.152, 0.505), (0.12, 0.52)]
lathe(half + [(-x, r) for x, r in reversed(half)])
for sd in (-1, 1):
    for k in range(8):
        q = 2 * math.pi * k / 8
        box('chrome', (WX + sd * 0.08, WR + 0.16 * math.cos(q), 0.16 * math.sin(q)), (0.03, 0.035, 0.035), 0.008)

# ------------------------------------------------------------------ one mesh, its texture coordinates, and the bake

bpy.ops.object.select_all(action='DESELECT')
for o in made: o.select_set(True)
bpy.context.view_layer.objects.active = shell
bpy.ops.object.join()
bus = shell
while bus.data.uv_layers: bus.data.uv_layers.remove(bus.data.uv_layers[0])
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=3.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
print('RESULT', len(bus.data.vertices), 'vertices', sum(len(p.vertices) - 2 for p in bus.data.polygons), 'triangles')

ground = bpy.data.meshes.new('ground'); gb = bmesh.new()
gb.faces.new([gb.verts.new(p) for p in ((-40, -40, 0), (40, -40, 0), (40, 40, 0), (-40, 40, 0))]); gb.to_mesh(ground); gb.free()
ground.materials.append(mat('road', (0.16, 0.16, 0.16), 0.9))
street = bpy.data.objects.new('ground', ground); sc.collection.objects.link(street)
blockers = []
for o in glass + signs: o.hide_render = False                         # the glass shades the frames behind it a little, as it should
w = bpy.data.worlds.new('sky'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs[0].default_value = (0.9, 0.95, 1.0, 1); w.node_tree.nodes['Background'].inputs[1].default_value = 1.0
sc.render.engine = 'CYCLES'; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 4
sc.view_settings.view_transform = 'Standard'
bpy.ops.object.select_all(action='DESELECT'); bus.select_set(True); bpy.context.view_layer.objects.active = bus
nodes = [m.node_tree.nodes.new('ShaderNodeTexImage') for m in bus.data.materials]


def bake(size, samples, what):
    im = bpy.data.images.new('bake', size, size, float_buffer=True)
    for m, n in zip(bus.data.materials, nodes): n.image = im; m.node_tree.nodes.active = n
    sc.cycles.samples = samples
    sc.render.bake.margin = 0
    bpy.ops.object.bake(type='DIFFUSE', pass_filter=what)
    a = np.empty(size * size * 4, np.float32); im.pixels.foreach_get(a)
    return a.reshape(size, size, 4)[::-1].copy()


def spread(a, on, times, soft=False):
    a = a * on[..., None]; on = on.astype(np.float32)
    for _ in range(times):
        A, O = np.zeros_like(a), np.zeros_like(on)
        for dy, dx, k in ((0, 0, 4), (0, 1, 2), (0, -1, 2), (1, 0, 2), (-1, 0, 2), (1, 1, 1), (1, -1, 1), (-1, 1, 1), (-1, -1, 1)):
            A += k * np.roll(a * on[..., None], (dy, dx), (0, 1)); O += k * np.roll(on, (dy, dx), (0, 1))
        new = A / np.maximum(O, 1e-6)[..., None]
        a = new * (on > 0)[..., None] if soft else np.where((on > 0)[..., None], a, new)
        if not soft: on = ((on > 0) | (O > 0)).astype(np.float32)
    return a


lum = bake(SIZE // 2, SAMPLES, {'DIRECT', 'INDIRECT'})
on = lum[..., 3] > 0.5
light = spread(spread(lum[..., :3], on, 2, soft=True), on, 6).mean(-1)
light = np.clip(light / max(np.percentile(light[on], 85), 1e-6), 0, 1.1)
light = np.asarray(Image.fromarray(light.astype(np.float32)).resize((SIZE, SIZE), Image.BILINEAR))
col = bake(SIZE, 4, {'COLOR'})
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * (0.42 + 0.58 * light)[..., None]      # Unity lights it too, so the shade is kept soft
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
os.makedirs(OUT + '/Art', exist_ok=True)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Art/Bus_Outside_col.jpg', quality=92, subsampling=0)

# ------------------------------------------------------------------ split by material, and the file

final = {k: bpy.data.materials.new(k) for k in ('Bus_Paint', 'Bus_Trim', 'Bus_Glass', 'Bus_Sign')}
names = [m.name for m in bus.data.materials]
bm = bmesh.new(); bm.from_mesh(bus.data)
paint = bm.copy()
bmesh.ops.delete(bm, geom=[f for f in bm.faces if names[f.material_index] == 'paint'], context='FACES')
bmesh.ops.delete(paint, geom=[f for f in paint.faces if names[f.material_index] != 'paint'], context='FACES')
wheel = bm.copy()
edge = U(WX - 1, 0, 0).x
bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.calc_center_median().x < edge], context='FACES')
bmesh.ops.delete(wheel, geom=[f for f in wheel.faces if f.calc_center_median().x >= edge], context='FACES')
bmesh.ops.translate(wheel, vec=-U(WX, WR, 0), verts=wheel.verts)
objs = []
for name, b, m in (('Bus_Paint', paint, 'Bus_Paint'), ('Bus_Trim', bm, 'Bus_Trim'), ('Bus_Wheel', wheel, 'Bus_Trim')):
    me = bpy.data.meshes.new(name); b.to_mesh(me); b.free()
    me.materials.append(final[m])
    for p in me.polygons: p.material_index = 0; p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(50))
    o = bpy.data.objects.new(name, me); sc.collection.objects.link(o); objs.append(o)
for name, group, m in (('Bus_Glass', glass, 'Bus_Glass'), ('Bus_Sign', signs, 'Bus_Sign')):
    bpy.ops.object.select_all(action='DESELECT')
    for o in group: o.data.materials.clear(); o.data.materials.append(final[m]); o.select_set(True)
    bpy.context.view_layer.objects.active = group[0]
    if len(group) > 1: bpy.ops.object.join()
    group[0].name = name; objs.append(group[0])
bpy.data.objects.remove(bus); bpy.data.objects.remove(street)
bpy.ops.object.select_all(action='DESELECT')
for o in objs: o.select_set(True)
os.makedirs('/tmp/bo', exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/bo/bus_out.blend')
bpy.ops.export_scene.fbx(filepath=f'{OUT}/Art/Bus_Outside.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
for o in objs: print('RESULT', o.name, len(o.data.polygons), 'faces')
