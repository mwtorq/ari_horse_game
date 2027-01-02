"""What the city's walkers carry (B2109): two paper shopping bags, a leather briefcase and a takeaway coffee, with soft shade
baked in. They were plain boxes in flat colors: a bag with a solid lid, a briefcase like a black block.

    python3 -I unity/Tools/city/build_carry_items.py [texture size] [samples]        (Blender's bpy module; about a minute)

Writes unity/Assets/CityLife/Art/Carry_Items.fbx (objects Carry_bag_kraft, Carry_bag_white, Carry_brief, Carry_cup) and
Carry_Items_col.jpg. Each object's origin is where the hand holds it. Unity's axes, in meters: y up, z along the way the
person walks, x across it. CARRY_OUT=dir writes a trial copy elsewhere.
"""
import math
import os
import random
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Vector, noise
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('CARRY_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 1024
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 96

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's; the FBX export turns them back


# ------------------------------------------------------------------ materials (only for the bake)

class Look:
    """A material put together from sums on the object's own coordinates (x, y, z are Unity's)."""

    def __init__(self, name, color):
        self.m = bpy.data.materials.new(name); self.m.use_nodes = True
        self.nt = self.m.node_tree; self.b = self.nt.nodes['Principled BSDF']; self.b.inputs['Roughness'].default_value = 0.8
        self.at = self.nt.nodes.new('ShaderNodeTexCoord').outputs['Object']
        sp = self.nt.nodes.new('ShaderNodeSeparateXYZ'); self.nt.links.new(self.at, sp.inputs[0])
        self.x, self.z, self.y = self.op('MULTIPLY', sp.outputs[0], -1.0), self.op('MULTIPLY', sp.outputs[1], -1.0), sp.outputs[2]
        self.c = (*color, 1)

    def put(self, sock, v):
        if isinstance(v, (int, float, tuple)): sock.default_value = v
        else: self.nt.links.new(v, sock)

    def op(self, op, a, b=0.0):
        q = self.nt.nodes.new('ShaderNodeMath'); q.operation = op; self.put(q.inputs[0], a); self.put(q.inputs[1], b); return q.outputs[0]

    def ramp(self, v, a, b, y0, y1):
        q = self.nt.nodes.new('ShaderNodeMapRange'); self.put(q.inputs['Value'], v)
        for k, w in (('From Min', a), ('From Max', b), ('To Min', y0), ('To Max', y1)): q.inputs[k].default_value = w
        return q.outputs['Result']

    def noise(self, scale, stretch=(1, 1, 1), detail=4):
        mp = self.nt.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value = stretch; self.nt.links.new(self.at, mp.inputs['Vector'])
        n = self.nt.nodes.new('ShaderNodeTexNoise'); n.inputs['Scale'].default_value = scale; n.inputs['Detail'].default_value = detail
        self.nt.links.new(mp.outputs['Vector'], n.inputs['Vector']); return n.outputs['Fac']

    def mix(self, f, color):
        q = self.nt.nodes.new('ShaderNodeMix'); q.data_type = 'RGBA'; self.put(q.inputs['Factor'], f); self.put(q.inputs[6], self.c); self.put(q.inputs[7], (*color, 1)); self.c = q.outputs[2]

    def times(self, f):
        q = self.nt.nodes.new('ShaderNodeMix'); q.data_type = 'RGBA'; q.blend_type = 'MULTIPLY'; q.clamp_result = False
        q.inputs['Factor'].default_value = 1.0; self.put(q.inputs[6], self.c); self.put(q.inputs[7], f); self.c = q.outputs[2]

    def line(self, v, at, half, dark):                                  # a thin crease or seam where v passes at
        self.times(self.ramp(self.op('ABSOLUTE', self.op('SUBTRACT', v, at)), half * 0.3, half, dark, 1.0))

    def done(self):
        self.put(self.b.inputs['Base Color'], self.c); return self.m


def paper(name, color, ink, accent):
    k = Look(name, color)
    k.times(k.ramp(k.noise(260, (1, 1, 0.25), 3), 0.3, 0.7, 0.90, 1.05))      # the fibers
    k.times(k.ramp(k.noise(14), 0.35, 0.65, 0.90, 1.03))
    band = k.op('MULTIPLY', k.op('GREATER_THAN', k.y, -0.392), k.op('LESS_THAN', k.y, -0.325))
    k.mix(band, ink)
    for y in (-0.3165, -0.4005): k.mix(k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', k.y, y)), 0.0018), ink)
    # a horseshoe printed over the band on both broad sides
    dz, dy = k.z, k.op('SUBTRACT', k.op('MULTIPLY', k.op('ADD', k.y, 0.215), 0.86), 0.0)
    r = k.op('SQRT', k.op('ADD', k.op('MULTIPLY', dz, dz), k.op('MULTIPLY', dy, dy)))
    shoe = k.op('MULTIPLY', k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', r, 0.043)), 0.0095),
                k.op('SUBTRACT', 1.0, k.op('MULTIPLY', k.op('GREATER_THAN', dy, 0.018), k.op('LESS_THAN', k.op('ABSOLUTE', dz), 0.027))))
    k.mix(k.op('MULTIPLY', shoe, k.op('GREATER_THAN', k.op('ABSOLUTE', k.x), 0.045)), ink)
    for y in (-0.305,): k.line(k.y, y, 0.0022, 0.80)                    # where it was folded flat
    k.line(k.z, 0.0, 0.0018, 0.90)
    return k.done()


def plain(name, color, grain=0.0, scale=300.0, worn=0.0):
    k = Look(name, color)
    if grain: k.times(k.ramp(k.noise(scale, detail=2), 0.35, 0.65, 1 - grain, 1 + grain * 0.5))
    if worn: k.times(k.ramp(k.noise(16, detail=6), 0.35, 0.68, 1 - worn, 1 + worn))
    return k.done()


def hide(name, color):
    k = Look(name, color)
    k.times(k.ramp(k.noise(420, detail=1), 0.35, 0.65, 0.72, 1.18))     # pebbled leather
    k.times(k.ramp(k.noise(11, detail=6), 0.36, 0.66, 0.78, 1.18))
    k.times(k.ramp(k.y, -0.38, -0.31, 1.45, 1.0))                       # rubbed paler along the bottom
    k.line(k.y, -0.128, 0.0022, 0.35)                                   # the lid's edge
    return k.done()


M = {
    'kraft': paper('kraft', (0.50, 0.335, 0.185), (0.035, 0.115, 0.06), None),
    'white': paper('white', (0.72, 0.70, 0.66), (0.035, 0.05, 0.13), None),
    'cord': plain('cord', (0.42, 0.29, 0.165), 0.25, 500),
    'cordw': plain('cordw', (0.66, 0.65, 0.61), 0.2, 500),
    'tissue': plain('tissue', (0.74, 0.72, 0.67), 0.05, 60),
    'box': plain('box', (0.30, 0.075, 0.06), 0.06, 120),
    'loaf': plain('loaf', (0.46, 0.25, 0.09), 0.30, 90, 0.3),
    'hide': hide('hide', (0.115, 0.058, 0.030)),
    'grip': plain('grip', (0.075, 0.038, 0.020), 0.25, 420, 0.2),
    'brass': plain('brass', (0.52, 0.37, 0.14), 0.12, 200, 0.2),
    'lid': plain('lid', (0.80, 0.80, 0.78)),
    'hole': plain('hole', (0.03, 0.02, 0.015)),
}
BARN = (0.170, 0.024, 0.020)
k = Look('cup', (0.74, 0.73, 0.70))                                       # white card, printed with a wide band and a thin line at each end
k.times(k.ramp(k.noise(200, detail=2), 0.35, 0.65, 0.97, 1.015))
for lo, hi in ((0.0345, 0.0410), (0.0440, 0.0452), (-0.0665, -0.0535), (-0.0503, -0.0491)):
    k.mix(k.op('MULTIPLY', k.op('GREATER_THAN', k.y, lo), k.op('LESS_THAN', k.y, hi)), BARN)
M['cup'] = k.done()
k = Look('sleeve', (0.36, 0.22, 0.115))
k.times(k.ramp(k.op('SINE', k.op('MULTIPLY', k.op('ARCTAN2', k.z, k.x), 46.0)), -0.6, 0.6, 0.80, 1.06))      # corrugated card
k.times(k.ramp(k.noise(200, detail=2), 0.35, 0.65, 0.9, 1.05))
# a horseshoe printed on three sides of the sleeve (B2472); u is how far along the sleeve, in meters
turn = k.op('SUBTRACT', k.op('PINGPONG', k.op('ADD', k.op('ARCTAN2', k.x, k.z), 2 * math.pi), math.pi / 3), 0.0)
u, v = k.op('MULTIPLY', turn, 0.037), k.op('ADD', k.y, 0.005)
w = k.op('MULTIPLY', k.op('SUBTRACT', v, 0.0005), 0.86)
near = k.op('SQRT', k.op('ADD', k.op('MULTIPLY', u, u), k.op('MULTIPLY', w, w)))
k.mix(k.op('MULTIPLY', k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', near, 0.0135)), 0.0034),
           k.op('SUBTRACT', 1.0, k.op('MULTIPLY', k.op('GREATER_THAN', w, 0.0060), k.op('LESS_THAN', u, 0.0084)))), BARN)
M['sleeve'] = k.done()


# ------------------------------------------------------------------ shapes

def add(bm, m, to, angle=40, clean=True):
    if clean: bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new('part'); bm.to_mesh(me); bm.free(); me.materials.append(M[m])
    o = bpy.data.objects.new('part', me); sc.collection.objects.link(o); to.append(o)
    for p in me.polygons: p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(angle))
    return o


def box(to, m, c, s, bevel=0.0, seg=2):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1)
    for v in bm.verts: v.co = Vector((v.co.x * s[0], v.co.y * s[2], v.co.z * s[1]))
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(s) * 0.49), segments=seg, affect='EDGES', profile=0.5)
    bmesh.ops.translate(bm, vec=U(*c), verts=bm.verts)
    return add(bm, m, to, 50)


def tube(to, m, path, r, sides=8, closed=False, squash=1.0):
    pts = [U(*p) for p in path]; n = len(pts)
    bm = bmesh.new(); rings = []; up = None
    for i, p in enumerate(pts):
        a_, b_ = (pts[(i - 1) % n], pts[(i + 1) % n]) if closed else (pts[max(i - 1, 0)], pts[min(i + 1, n - 1)])
        t = (b_ - a_).normalized()
        a = t.orthogonal().normalized() if up is None else (up - t * up.dot(t)).normalized()
        up = a; b = t.cross(a)
        rings.append([bm.verts.new(p + (a * math.cos(q) + b * math.sin(q) * squash) * r) for q in (2 * math.pi * k / sides for k in range(sides))])
    for A, B in zip(rings, rings[1:] + (rings[:1] if closed else [])):
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k]))
    if not closed: bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    return add(bm, m, to, 70)


def lathe(to, m, prof, sides=28):
    """Turned about the upright axis from (radius, y) points."""
    bm = bmesh.new(); rings = []
    for r, y in prof:
        rings.append([bm.verts.new(U(0, y, 0))] if r < 1e-6 else [bm.verts.new(U(r * math.cos(q), y, r * math.sin(q))) for q in (2 * math.pi * k / sides for k in range(sides))])
    for A, B in zip(rings, rings[1:]):
        for k in range(sides):
            vs = list(dict.fromkeys((A[k % len(A)], A[(k + 1) % len(A)], B[(k + 1) % len(B)], B[k % len(B)])))
            if len(vs) >= 3: bm.faces.new(vs)
    return add(bm, m, to, 45)


def rounded(w, h, r, n=5):
    """A rounded rectangle's outline, w by h, round 0, 0."""
    return [(sx * (w / 2 - r) + r * math.cos(q), sy * (h / 2 - r) + r * math.sin(q))
            for sx, sy, q0 in ((1, 1, 0), (-1, 1, 90), (-1, -1, 180), (1, -1, 270)) for q in (math.radians(q0 + 90 * k / (n - 1)) for k in range(n))]


# ------------------------------------------------------------------ the paper bags: 32 by 12 by 38 cm, open at the top

def bag(paper_, cord, seed, inside):
    parts = []
    hz, hx, top, low, rows = 0.16, 0.06, -0.06, -0.44, 16
    side = [(hx, z) for z in np.linspace(-hz, hz, 13)[:-1]] + [(x, hz) for x in np.linspace(hx, -hx, 7)[:-1]]
    ring = side + [(-x, -z) for x, z in side]
    bm = bmesh.new(); rows_ = []
    for j in range(rows + 1):
        t = j / rows; y = low + (top - low) * t
        row = []
        for x, z in ring:
            px, pz = x, z
            if abs(abs(z) - hz) < 1e-6:                                 # the narrow sides fold in, more toward the top
                fold = 1 - abs(x) / hx
                pz -= math.copysign(0.030 * fold * t ** 1.5, z)
            else:                                                       # the broad sides belly out, and close up a little at the top
                px += math.copysign((0.010 * math.sin(math.pi * min(t * 1.25, 1)) - 0.010 * t ** 4) * math.cos(z / hz * math.pi / 2), x)
            q = Vector((px * 9 + seed, y * 9, pz * 9))
            dent = 0.0045 * noise.noise(q) + 0.0022 * abs(noise.noise(q * 2.7)) * 2
            edge = min(1, min(abs(abs(x) - hx) + abs(abs(z) - hz), 0.05) / 0.03)       # the folded corners stay straight
            k = dent * (0.25 + 0.75 * edge)
            row.append(bm.verts.new(U(px + math.copysign(k, x) * (abs(abs(x) - hx) < 1e-6), y + 0.002 * noise.noise(q * 1.7) * (j == rows), pz + math.copysign(k, z) * (abs(abs(z) - hz) < 1e-6))))
        rows_.append(row)
    n = len(ring)
    for A, B in zip(rows_, rows_[1:]):
        for k in range(n): bm.faces.new((A[k], A[(k + 1) % n], B[(k + 1) % n], B[k]))
    bm.faces.new(rows_[0][::-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    shell = add(bm, paper_, parts, 32, clean=False)
    s = shell.modifiers.new('thick', 'SOLIDIFY'); s.thickness = 0.0016; s.offset = -1
    bpy.context.view_layer.objects.active = shell; shell.select_set(True); bpy.ops.object.modifier_apply(modifier='thick'); shell.select_set(False)
    # handles: twisted paper cord, glued inside the broad sides and leaning together in the hand
    for sd in (-1, 1):
        path = [(sd * (hx - 0.004), top - 0.035, -0.058)]
        for i in range(13):
            a = math.pi * i / 12
            path.append((sd * (hx - 0.004 - 0.040 * math.sin(a)), top + 0.066 * math.sin(a) ** 0.8, -0.058 * math.cos(a)))
        tube(parts, cord, path + [(sd * (hx - 0.004), top - 0.035, 0.058)], 0.0032, 7)
    # what was bought: tissue paper standing up out of the top, and a box or a loaf under it
    rnd = random.Random(seed)
    for c, w, h in inside[1]:
        bm = bmesh.new(); N = 11
        g = [[bm.verts.new(U(c[0] + (i / N - 0.5) * w[0], c[1] + h * (1 - ((i / N - 0.5) ** 2 + (j / N - 0.5) ** 2) * 2.4) + rnd.uniform(-0.007, 0.007) + 0.020 * abs(noise.noise(Vector((i * 0.6 + seed, j * 0.6, c[2] * 40)))), c[2] + (j / N - 0.5) * w[1]))
              for j in range(N + 1)] for i in range(N + 1)]
        for i in range(N):
            for j in range(N): bm.faces.new((g[i][j], g[i + 1][j], g[i + 1][j + 1], g[i][j + 1]))
        add(bm, 'tissue', parts, 30)
        for f in parts[-1].data.polygons:
            if f.normal.z < 0: f.flip()
    for m, c, s, b in inside[0]: box(parts, m, c, s, b, 4)
    return parts


def brief():
    parts = []
    c = (0, -0.216, 0)
    box(parts, 'hide', c, (0.088, 0.302, 0.415), 0.011, 3)
    for sd in (-1, 1):                                                  # leather piping round both faces, and a stitched edge inside it
        tube(parts, 'grip', [(sd * 0.0405, c[1] + y, z) for z, y in rounded(0.409, 0.296, 0.016)], 0.0042, 7, True)
    for z in (-0.1925, 0.1925):                                         # capped corners
        for y in (-0.354, -0.078): box(parts, 'grip', (0, y, z), (0.0915, 0.034, 0.0335), 0.011, 3)
    for z in (-0.125, 0.125):                                           # latches: a plate, a hasp and a button
        for sd in (-1, 1):
            box(parts, 'brass', (sd * 0.0445, -0.128, z), (0.003, 0.040, 0.030), 0.0012, 1)
            box(parts, 'brass', (sd * 0.0465, -0.118, z), (0.004, 0.022, 0.017), 0.0015, 1)
    for z in (-0.064, 0.064):                                           # the handle: brass rings, a padded grip
        box(parts, 'brass', (0, -0.0625, z), (0.026, 0.006, 0.022), 0.002, 1)
        tube(parts, 'brass', [(0, -0.058 + 0.013 * math.sin(q), z + 0.009 * math.cos(q)) for q in (2 * math.pi * k / 12 for k in range(12))], 0.0021, 6, True)
    path = [(0, -0.052, -0.066), (0, -0.030, -0.066), (0, -0.010, -0.058), (0, 0.001, -0.040), (0, 0.004, 0), (0, 0.001, 0.040), (0, -0.010, 0.058), (0, -0.030, 0.066), (0, -0.052, 0.066)]
    fine = []
    for i in range(len(path) - 1):
        p0, p1, p2, p3 = (Vector(path[max(0, min(len(path) - 1, i + d))]) for d in (-1, 0, 1, 2))
        for t in (0, 0.5):
            fine.append(tuple(0.5 * (2 * p1 + (p2 - p0) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t + (3 * p1 - p0 - 3 * p2 + p3) * t ** 3)))
    tube(parts, 'grip', fine + [path[-1]], 0.0085, 10)
    return parts


def cup():
    parts = []
    lathe(parts, 'cup', [(0, -0.066), (0.0285, -0.066), (0.0295, -0.0685), (0.0305, -0.066), (0.0400, 0.058)])
    lathe(parts, 'sleeve', [(0.0335, -0.036), (0.0348, -0.036), (0.0392, 0.026), (0.0379, 0.026)])
    lathe(parts, 'lid', [(0.0402, 0.053), (0.0428, 0.0535), (0.0434, 0.0565), (0.0424, 0.060), (0.0410, 0.0615), (0.0400, 0.070), (0.0385, 0.0725), (0.0365, 0.072), (0.0350, 0.0665), (0.0, 0.0655)])
    box(parts, 'hole', (0.0, 0.0662, -0.027), (0.011, 0.0012, 0.005), 0.0004, 1)
    return parts


groups = {
    'Carry_bag_kraft': bag('kraft', 'cord', 3, ([('box', (0.004, -0.19, -0.062), (0.085, 0.25, 0.15), 0.004), ('loaf', (0.0, -0.13, 0.075), (0.072, 0.22, 0.075), 0.034)],
                                                [((0.0, -0.10, -0.02), (0.105, 0.19), 0.035)])),
    'Carry_bag_white': bag('white', 'cordw', 11, ([], [((0.004, -0.105, -0.05), (0.10, 0.16), 0.060), ((-0.004, -0.11, 0.06), (0.10, 0.15), 0.050)])),
    'Carry_brief': brief(),
    'Carry_cup': cup(),
}

# ------------------------------------------------------------------ one object each, one picture for all, and the bake

items = []
for k, (name, parts) in enumerate(groups.items()):
    bpy.ops.object.select_all(action='DESELECT')
    for o in parts: o.select_set(True)
    bpy.context.view_layer.objects.active = parts[0]; bpy.ops.object.join()
    o = parts[0]; o.name = name; items.append(o)
    while o.data.uv_layers: o.data.uv_layers.remove(o.data.uv_layers[0])
    o.data.uv_layers.new(name='UVMap')
bpy.ops.object.select_all(action='DESELECT')
for o in items: o.select_set(True)
bpy.context.view_layer.objects.active = items[0]
CUP = 2.4                                                               # the small cup takes a bigger share of the picture, for its print
for v in (v for o in items if o.name == 'Carry_cup' for v in o.data.vertices): v.co *= CUP
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=3.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
for v in (v for o in items if o.name == 'Carry_cup' for v in o.data.vertices): v.co /= CUP
for o in items: print('RESULT', o.name, sum(len(p.vertices) - 2 for p in o.data.polygons), 'triangles')
for o in items: o.location.x = 0                                        # the coordinates in the materials are each object's own
w = bpy.data.worlds.new('sky'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs[0].default_value = (1, 1, 1, 1)
sc.render.engine = 'CYCLES'; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 3
sc.view_settings.view_transform = 'Standard'


def bake(size, samples, what):
    """All the items into one picture, each alone so that none shades another."""
    im = bpy.data.images.new('bake', size, size, float_buffer=True)
    sc.cycles.samples = samples; sc.render.bake.margin = 0; sc.render.bake.use_clear = False
    for o in items:
        for other in items: other.hide_render = other is not o
        for s in o.material_slots:
            nt = s.material.node_tree; n = nt.nodes.get('Bake') or nt.nodes.new('ShaderNodeTexImage'); n.name = 'Bake'; n.image = im; nt.nodes.active = n
        bpy.ops.object.select_all(action='DESELECT'); o.select_set(True); bpy.context.view_layer.objects.active = o
        bpy.ops.object.bake(type='DIFFUSE', pass_filter=what, use_clear=False)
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


lum = bake(SIZE, SAMPLES, {'DIRECT', 'INDIRECT'})
col = bake(SIZE, 32, {'COLOR'})
on = col[..., 3] > 0.5 if col[..., 3].min() < 0.5 else col[..., :3].sum(-1) > 1e-5
light = spread(spread(lum[..., :3], on, 2, soft=True), on, 6).mean(-1)
light = np.clip(light / max(np.percentile(light[on], 88), 1e-6), 0, 1.1)
a = spread(col[..., :3], on, 6) * (0.30 + 0.70 * light)[..., None]      # Unity lights it too, so the shade is kept soft
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
os.makedirs(OUT, exist_ok=True)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Carry_Items_col.jpg', quality=92, subsampling=0)

final = bpy.data.materials.new('Carry_Items')
for o in items:
    o.data.materials.clear(); o.data.materials.append(final); o.hide_render = False
    for p in o.data.polygons: p.material_index = 0
bpy.ops.object.select_all(action='DESELECT')
for o in items: o.select_set(True)
bpy.ops.export_scene.fbx(filepath=f'{OUT}/Carry_Items.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
