"""Gear for a traveler's evening camp (B2111): a wool blanket laid out on the grass, a speckled enamel coffee pot, a tin mug
and split firewood, with soft shade baked in. The blanket was a flat slab with rounded edges and there was nothing else there.

    python3 -I unity/Tools/travelers/build_camp_gear.py [texture size] [samples]        (Blender's bpy module; about a minute)

Writes unity/Assets/Travelers/Art/Camp_Gear.fbx (objects Camp_Blanket, Camp_Pot, Camp_Mug, Camp_Wood), Camp_Blanket.png (light
gray, so each traveler's blanket color tints it) and Camp_Gear_col.jpg. Each object stands on the ground at its origin.
Unity's axes, in meters: y up; the blanket's length runs along z. CAMP_OUT=dir writes a trial copy elsewhere.
The helpers are those of Tools/city/build_carry_items.py.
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
OUT = os.environ.get('CAMP_OUT') or os.path.normpath(HERE + '/../../Assets/Travelers/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 1024
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 64

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's; the FBX export turns them back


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


def plain(name, color, grain=0.0, scale=300.0, worn=0.0):
    k = Look(name, color)
    if grain: k.times(k.ramp(k.noise(scale, detail=2), 0.35, 0.65, 1 - grain, 1 + grain * 0.5))
    if worn: k.times(k.ramp(k.noise(16, detail=6), 0.35, 0.68, 1 - worn, 1 + worn))
    return k.done()



def wool():
    k = Look('wool', (0.72, 0.72, 0.72))
    k.times(k.ramp(k.noise(520, (1, 1, 0.5), 2), 0.35, 0.65, 0.80, 1.10))                           # the woolly face
    tw = k.op('SINE', k.op('MULTIPLY', k.op('ADD', k.op('MULTIPLY', k.x, 1.0), k.op('MULTIPLY', k.z, 0.7)), 900.0))
    k.times(k.ramp(tw, -0.8, 0.8, 0.90, 1.04))                          # twill
    k.times(k.ramp(k.noise(7, detail=6), 0.35, 0.65, 0.86, 1.06))       # worn and a little dusty
    az = k.op('ABSOLUTE', k.z)
    for at, half in ((0.60, 0.014), (0.655, 0.014)):                    # two dark stripes near each end, a pale one between
        k.times(k.op('SUBTRACT', 1.0, k.op('MULTIPLY', k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', az, at)), half), 0.55)))
    k.times(k.op('ADD', 1.0, k.op('MULTIPLY', k.op('LESS_THAN', k.op('ABSOLUTE', k.op('SUBTRACT', az, 0.6275)), 0.010), 0.15)))
    return k.done()


def enamel(name, color, fleck):
    k = Look(name, color)
    k.mix(k.ramp(k.noise(330, detail=1), 0.66, 0.70, 0.0, 0.9), fleck)  # speckles
    k.mix(k.ramp(k.op('ADD', k.y, k.op('MULTIPLY', k.noise(24, detail=5), 0.09)), 0.055, 0.10, 0.9, 0.0), (0.012, 0.011, 0.010))    # soot from the fire
    return k.done()


def bark():
    k = Look('bark', (0.115, 0.075, 0.048))
    k.times(k.ramp(k.noise(60, (1, 1, 1), 6), 0.35, 0.65, 0.45, 1.35)); return k.done()


def split(name, color):
    k = Look(name, color)
    k.times(k.ramp(k.noise(110, (1, 0.10, 1), 4), 0.35, 0.65, 0.68, 1.18))      # fibers along the log (z)
    k.times(k.ramp(k.noise(12, detail=4), 0.35, 0.65, 0.84, 1.10)); return k.done()


M = {
    'wool': wool(),
    'enamel': enamel('enamel', (0.022, 0.045, 0.095), (0.55, 0.58, 0.60)),
    'rim': plain('rim', (0.10, 0.10, 0.105), 0.1, 200),
    'tin': plain('tin', (0.36, 0.37, 0.38), 0.10, 90, 0.18),
    'coffee': plain('coffee', (0.022, 0.011, 0.006)),
    'bark': bark(),
    'split': split('split', (0.45, 0.285, 0.15)),
    'cutend': plain('cutend', (0.34, 0.215, 0.12), 0.2, 160, 0.2),
}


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



# ------------------------------------------------------------------ the blanket: folded in two, lying in soft waves

def blanket():
    parts = []
    W, L, nx, nz = 0.74, 1.86, 30, 76
    fold = lambda x, z, s: 0.5 + 0.5 * noise.noise(Vector((x * s + 3.1, z * s * 0.55, 1.7 + s)))

    def sheet(w, l, dx, dz, base, seed, sag):
        bm = bmesh.new(); top, low = [], []
        for j in range(nz + 1):
            tr, lr = [], []
            for i in range(nx + 1):
                u, v = i / nx * 2 - 1, j / nz * 2 - 1
                x = u * w / 2 + 0.014 * noise.noise(Vector((v * 3.2, u * 0.6, seed))) * (0.4 + abs(u)) + dx
                z = v * l / 2 + 0.018 * noise.noise(Vector((u * 2.6, v * 0.5, seed + 5))) * (0.4 + abs(v)) + dz
                # creases run slantwise over the cloth; the sitter has pressed the middle flat and pulled folds toward it
                seat = math.exp(-((x - 0.02) ** 2 / 0.05 + (z + 0.15) ** 2 / 0.06))
                r = math.hypot(x, z + 0.15); a = math.atan2(x, z + 0.15)
                h = 0.016 * max(0, fold(x, z, 3.2) - 0.42) + 0.010 * max(0, fold(x + 4, z, 7.5) - 0.5)
                h += 0.011 * max(0, math.sin(a * 7 + 2.5 * fold(x, z, 2.0) + seed)) ** 2 * math.exp(-((r - 0.36) / 0.13) ** 2)
                h *= (1 - 0.9 * seat) * sag
                e = min((1 - abs(u)) * w / 2, (1 - abs(v)) * l / 2)      # the edge lies down on what is under it
                y = base + 0.009 + h * min(1, e / 0.05 + 0.35) - 0.004 * max(0, 1 - e / 0.012)
                tr.append(bm.verts.new(U(x, y, z))); lr.append(y)
            top.append(tr); low.append(lr)
        for j in range(nz):
            for i in range(nx): bm.faces.new((top[j][i], top[j][i + 1], top[j + 1][i + 1], top[j + 1][i]))
        ring = [top[0][i] for i in range(nx)] + [top[j][nx] for j in range(nz)] + [top[nz][i] for i in range(nx, 0, -1)] + [top[j][0] for j in range(nz, 0, -1)]
        out = []
        for t in ring:                                                   # the cloth's thickness, rounded down to the ground
            q = t.co.copy(); q.z = max(base - 0.004, q.z - 0.010); out.append(bm.verts.new(q))
        for k in range(len(ring)): bm.faces.new((ring[k], ring[(k + 1) % len(ring)], out[(k + 1) % len(ring)], out[k]))
        add(bm, 'wool', parts, 75)
        o = parts[-1]
        if sum(p.normal.z for p in o.data.polygons) < 0: o.data.flip_normals()

    sheet(W + 0.035, L + 0.05, -0.008, 0.012, 0.0, 2.0, 0.12)             # the under half shows along two edges
    sheet(W, L, 0.010, -0.006, 0.013, 9.0, 3.0)
    return parts


def pot():
    parts = []
    body = [(0, 0.0), (0.066, 0.0), (0.071, 0.004), (0.0715, 0.010), (0.069, 0.05), (0.062, 0.10), (0.054, 0.142), (0.0535, 0.149), (0.0565, 0.1515), (0.0565, 0.1545), (0.053, 0.156)]
    lathe(parts, 'enamel', body + [(0.046, 0.166), (0.028, 0.175), (0.010, 0.178), (0, 0.178)], 36)
    lathe(parts, 'rim', [(0.0562, 0.1512), (0.0582, 0.1530), (0.0562, 0.1548)], 36)
    lathe(parts, 'rim', [(0, 0.176), (0.006, 0.178), (0.005, 0.184), (0.0105, 0.190), (0.0105, 0.196), (0.006, 0.201), (0, 0.202)], 16)
    bm = bmesh.new(); rows = []                                          # the spout: a wide-footed taper with a flared lip
    for t in np.linspace(0, 1, 9):
        c = (0, 0.088 + 0.066 * t, 0.060 + 0.047 * t ** 1.1); ry = 0.026 * (1 - t) + 0.0105; rx = 0.017 * (1 - t) + 0.0095 + 0.002 * (t > 0.95)
        rows.append([bm.verts.new(U(c[0] + rx * math.cos(q), c[1] + ry * math.sin(q) * 0.85, c[2] - ry * math.sin(q) * 0.55)) for q in (2 * math.pi * k / 14 for k in range(14))])
    for A, B in zip(rows, rows[1:]):
        for k in range(14): bm.faces.new((A[k], A[(k + 1) % 14], B[(k + 1) % 14], B[k]))
    bm.faces.new(rows[-1]); add(bm, 'enamel', parts, 50)
    ear = [(0, 0.139, -0.054), (0, 0.147, -0.078), (0, 0.140, -0.100), (0, 0.112, -0.109), (0, 0.078, -0.102), (0, 0.052, -0.084), (0, 0.045, -0.067)]
    tube(parts, 'enamel', ear, 0.0062, 8, squash=1.5)
    return parts


def mug():
    parts = []
    lathe(parts, 'tin', [(0, 0), (0.037, 0), (0.0395, 0.002), (0.0405, 0.008), (0.0415, 0.080), (0.0435, 0.0815), (0.0435, 0.0835), (0.0415, 0.0845), (0.0398, 0.082), (0.0392, 0.062)], 32)
    lathe(parts, 'coffee', [(0.0394, 0.0630), (0.0, 0.0630)], 32)
    tube(parts, 'tin', [(0, 0.070, -0.040), (0, 0.072, -0.056), (0, 0.062, -0.068), (0, 0.042, -0.068), (0, 0.026, -0.056), (0, 0.022, -0.040)], 0.0032, 7, squash=2.0)
    return parts


def wood():
    """Nine split pieces stacked by hand: a wedge of a round log each, bark on the round side."""
    parts = []; rnd = random.Random(8)
    spots = [(-0.17, 0), (-0.055, 0), (0.06, 0), (0.175, 0), (-0.11, 1), (0.01, 1), (0.125, 1), (-0.045, 2), (0.07, 2)]
    for n_, (px, row) in enumerate(spots):
        R = rnd.uniform(0.078, 0.092); ln = rnd.uniform(0.38, 0.45); half = math.radians(rnd.uniform(38, 50)); roll = rnd.choice((0, math.pi)) + rnd.uniform(-0.25, 0.25) if row else rnd.uniform(-0.15, 0.15)
        arc = [(R * math.sin(q), R * math.cos(q)) for q in np.linspace(-half, half, 8)]
        prof = [(0.0, 0.006)] + arc
        cx, cy = sum(p[0] for p in prof) / len(prof), R * 0.55
        yaw = rnd.uniform(-0.10, 0.10); off = rnd.uniform(-0.03, 0.03); seg = 7
        pts = []
        for s in range(seg + 1):
            z = (s / seg - 0.5) * ln; ring = []
            for i, (x, y) in enumerate(prof):
                w_ = 0.005 * noise.noise(Vector((x * 30 + n_, y * 30, z * 9)))
                x1, y1 = (x - cx) * (1 + w_ * 8), (y - cy) * (1 + w_ * 8)
                x2, y2 = x1 * math.cos(roll) - y1 * math.sin(roll), x1 * math.sin(roll) + y1 * math.cos(roll)
                ring.append((x2 + 0.004 * math.sin(z * 9 + n_), y2, z + (0.006 * noise.noise(Vector((x * 40, y * 40, n_))) if s in (0, seg) else 0)))
            pts.append(ring)
        lo = min(p[1] for r in pts for p in r)
        base = 0.0 if row == 0 else row * 0.066 - 0.004
        put = lambda p: U(px + p[0] * math.cos(yaw) + p[2] * math.sin(yaw), base + p[1] - lo, off + p[2] * math.cos(yaw) - p[0] * math.sin(yaw))
        for mat, idx in (('split', [7 + 1, 0, 1]), ('bark', list(range(1, 9)))):
            bm = bmesh.new(); vs = [[bm.verts.new(put(r[i])) for i in idx] for r in pts]
            for A, B in zip(vs, vs[1:]):
                for k in range(len(idx) - 1): bm.faces.new((A[k], A[k + 1], B[k + 1], B[k]))
            add(bm, mat, parts, 35, clean=False)
            o = parts[-1]; mid = put((0, lo + 0.04, 0)) if False else sum((put(p) for r in pts for p in r), Vector()) / sum(len(r) for r in pts)
            if sum((p.center - mid).dot(p.normal) * p.area for p in o.data.polygons) < 0: o.data.flip_normals()
        for r, sg in ((pts[0], -1), (pts[-1], 1)):
            bm = bmesh.new(); f_ = bm.faces.new([bm.verts.new(put(p)) for p in r]); f_.normal_update()
            if f_.normal.dot(put(r[3]) - put(pts[seg // 2][3])) < 0: f_.normal_flip()
            add(bm, 'cutend', parts, 30, clean=False)
    return parts


groups = {'Camp_Blanket': blanket(), 'Camp_Pot': pot(), 'Camp_Mug': mug(), 'Camp_Wood': wood()}

# ------------------------------------------------------------------ one object each, two pictures, and the bake

everything = []
for name, parts in groups.items():
    bpy.ops.object.select_all(action='DESELECT')
    for o in parts: o.select_set(True)
    bpy.context.view_layer.objects.active = parts[0]; bpy.ops.object.join()
    o = parts[0]; o.name = name; everything.append(o)
    while o.data.uv_layers: o.data.uv_layers.remove(o.data.uv_layers[0])
    o.data.uv_layers.new(name='UVMap')
uv = everything[0].data.uv_layers[0].data                                # the blanket: straight down, its length along v
half = len(everything[0].data.polygons) // 2
for p in everything[0].data.polygons:
    for li in p.loop_indices:
        c = everything[0].data.vertices[everything[0].data.loops[li].vertex_index].co
        uv[li].uv = ((-c.x / 0.84 + 0.5) * 0.5 + (0.0 if p.index < half else 0.5), -c.y / 1.98 + 0.5)
bpy.ops.object.select_all(action='DESELECT')
for o in everything[1:]: o.select_set(True)
bpy.context.view_layer.objects.active = everything[1]
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=3.0 / SIZE, area_weight=0.0, correct_aspect=True)
bpy.ops.object.mode_set(mode='OBJECT')
for o in everything: print('RESULT', o.name, sum(len(p.vertices) - 2 for p in o.data.polygons), 'triangles')
ground = bpy.data.meshes.new('ground'); ground.from_pydata([(-3, -3, -0.001), (3, -3, -0.001), (3, 3, -0.001), (-3, 3, -0.001)], [], [(0, 1, 2, 3)])
gm = bpy.data.materials.new('ground'); gm.use_nodes = True; gm.node_tree.nodes['Principled BSDF'].inputs['Base Color'].default_value = (0.15, 0.15, 0.12, 1); ground.materials.append(gm)
go = bpy.data.objects.new('ground', ground); sc.collection.objects.link(go)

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



def picture(size, samples, name):
    lum = bake(size, samples, {'DIRECT', 'INDIRECT'})
    col = bake(size, 4, {'COLOR'})
    on = col[..., 3] > 0.5 if col[..., 3].min() < 0.5 else col[..., :3].sum(-1) > 1e-5
    light = spread(spread(lum[..., :3], on, 2, soft=True), on, 6).mean(-1)
    light = np.clip(light / max(np.percentile(light[on], 88), 1e-6), 0, 1.1)
    a = spread(col[..., :3], on, 6) * (0.30 + 0.70 * light)[..., None]  # Unity lights it too, so the shade is kept soft
    a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
    im = Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8))
    im.convert('L').convert('RGB').save(f'{OUT}/{name}', optimize=True) if name.endswith('.png') else im.save(f'{OUT}/{name}', quality=92, subsampling=0)


os.makedirs(OUT, exist_ok=True)
for o in everything[1:]: o.hide_render = True                           # they all stand at the origin: not on the blanket here
items = everything[:1]; picture(SIZE, SAMPLES, 'Camp_Blanket.png')
everything[0].hide_render = True
items = everything[1:]; picture(SIZE, SAMPLES, 'Camp_Gear_col.jpg')

final = [bpy.data.materials.new('Camp_Blanket'), bpy.data.materials.new('Camp_Gear')]
bpy.ops.object.select_all(action='DESELECT')
for o in everything:
    o.data.materials.clear(); o.data.materials.append(final[o is not everything[0]]); o.hide_render = False; o.select_set(True)
    for p in o.data.polygons: p.material_index = 0
bpy.ops.export_scene.fbx(filepath=f'{OUT}/Camp_Gear.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
