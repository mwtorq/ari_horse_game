"""The heavy-duty pickup that hauls the horse trailer (B1979): made from the ranch pickup (Truck.fbx, see build_truck.py),
so it needs no download. Longer, wider and taller, on bigger tires, with dual rear wheels under flared fenders, a grille
guard, tow mirrors, cab clearance lights and a rack behind the cab.

Run (pip bpy 5.3):  python3 -I build_truck_hd.py -- <unity_assets_dir> [--single]
Reads  Trailer/Resources/Trailer/Truck.fbx, writes Trailer/Resources/Trailer/TruckHD.fbx (same textures, same object
names: TruckBody, TruckGlass, Wheel_FL, Wheel_FR, Wheel_RL, Wheel_RR, each wheel pivoted on its axle).
Blender space: Z up, meters; the nose points to -Y (Unity +Z).
"""
import bpy, bmesh, sys, os, math
from mathutils import Vector, Matrix

ARGS = sys.argv[sys.argv.index('--') + 1:]
ART = ARGS[0]
# "--single" makes the single-rear-wheel heavy-duty pickup, TruckHDSingle.fbx (user, Dec 30, 2026: "Not all trucks
# should be dually"): the same truck with one tire a side at the back and no fender flares.
SINGLE = '--single' in ARGS
NAME = 'TruckHDSingle' if SINGLE else 'TruckHD'
DIR = os.path.join(ART, 'Trailer', 'Resources', 'Trailer')

SX, SY, SZ = 1.07, 1.12, 1.10      # body: wider, longer, taller
WHEEL = 1.18                        # tire size
LIFT = 0.05                         # extra ride height over the bigger tires
DUAL = 0.33                         # the outer rear wheel sits this far outside the inner one

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(DIR, 'Truck.fbx'))
obs = {o.name: o for o in bpy.data.objects if o.type == 'MESH'}
for o in bpy.data.objects: o.select_set(o.type == 'MESH')
bpy.context.view_layer.objects.active = obs['TruckBody']
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)


def box(o):
    cs = [o.matrix_world @ v.co for v in o.data.vertices]
    return Vector((min(c.x for c in cs), min(c.y for c in cs), min(c.z for c in cs))), Vector((max(c.x for c in cs), max(c.y for c in cs), max(c.z for c in cs)))


wheels = [obs[n] for n in ('Wheel_FL', 'Wheel_FR', 'Wheel_RL', 'Wheel_RR')]
lo, hi = box(wheels[0])
R0 = (hi.z - lo.z) / 2
R1 = R0 * WHEEL
axles = {}
for w in wheels:
    a, b = box(w)
    c = (a + b) / 2
    new = Vector((c.x * SX, c.y * SY, R1))
    outer = w.name[-2] == 'R' and not SINGLE
    for v in w.data.vertices:
        v.co = (v.co - c) * WHEEL + new
    if outer:                                            # dual rear wheels: a second tire outside the first
        bm = bmesh.new(); bm.from_mesh(w.data)
        dup = bmesh.ops.duplicate(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:])
        side = 1.0 if new.x > 0 else -1.0
        for v in [g for g in dup['geom'] if isinstance(g, bmesh.types.BMVert)]:
            v.co.x += side * DUAL
        bm.to_mesh(w.data); bm.free()
    axles[w.name] = new

body, glass = obs['TruckBody'], obs['TruckGlass']
for o in (body, glass):
    for v in o.data.vertices:
        v.co = Vector((v.co.x * SX, v.co.y * SY, (v.co.z - R0) * SZ + R1 + LIFT))
blo, bhi = box(body)
glo, ghi = box(glass)

# Paint for the new body parts: the texture point of a door panel, so they take the truck's own color.
me = body.data
uvl = me.uv_layers.active.data
paint_i = [i for i, m in enumerate(me.materials) if m.name.startswith('Truck_Body')][0]
best, best_d = None, 1e9
for p in me.polygons:
    if p.material_index != paint_i or abs(p.normal.x) < 0.9: continue
    d = abs(p.center.y - (glo.y + ghi.y) / 2) + abs(p.center.z - (blo.z + (glo.z - blo.z) * 0.7)) * 2
    if d < best_d: best_d, best = d, p
PAINT_UV = uvl[best.loop_indices[0]].uv.copy()


def mat(name, rgb, rough=0.5, metal=0.0, emit=None):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*rgb, 1)
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    m.diffuse_color = (*rgb, 1)
    me.materials.append(m)
    return len(me.materials) - 1


BLACK = mat('TruckHD_Black', (0.035, 0.035, 0.038), 0.45, 0.6)
AMBER = mat('TruckHD_Amber', (0.95, 0.55, 0.08), 0.3)
MIRROR = mat('TruckHD_Mirror', (0.55, 0.6, 0.65), 0.08, 1.0)

bm = bmesh.new(); bm.from_mesh(me)
uv = bm.loops.layers.uv.verify()


def add(a, b, mi, rot=None):
    """A box from corner a to corner b; painted parts take the door's texture point."""
    g = bmesh.ops.create_cube(bm, size=1.0)
    c = (Vector(a) + Vector(b)) / 2
    s = Vector((abs(b[0] - a[0]), abs(b[1] - a[1]), abs(b[2] - a[2])))
    vs = g['verts']
    for v in vs:
        v.co = Vector((v.co.x * s.x, v.co.y * s.y, v.co.z * s.z))
        if rot is not None: v.co = rot @ v.co
        v.co += c
    for f in {f for v in vs for f in v.link_faces}:
        f.material_index = mi
        for l in f.loops: l[uv].uv = PAINT_UV


def ring_frame(d):
    """Two unit vectors square to direction d."""
    d = d.normalized()
    up = Vector((0, 0, 1)) if abs(d.z) < 0.9 else Vector((1, 0, 0))
    a = d.cross(up).normalized()
    return a, d.cross(a).normalized()


def pipe(pts, r, mi, sides=10, bend=0.06, smooth=True):
    """A round tube through the points, its corners bent in an arc (not mitered), ends capped."""
    pts = [Vector(p) for p in pts]
    path = [pts[0]]
    for k in range(1, len(pts) - 1):                      # round each corner
        a, b, c = pts[k - 1], pts[k], pts[k + 1]
        rr = min(bend, (b - a).length * 0.45, (c - b).length * 0.45)
        p0, p1 = b + (a - b).normalized() * rr, b + (c - b).normalized() * rr
        for t in (0.0, 0.25, 0.5, 0.75, 1.0):
            path.append((1 - t) ** 2 * p0 + 2 * t * (1 - t) * b + t * t * p1)
    path.append(pts[-1])
    rings = []
    u = None
    for k, c in enumerate(path):
        d = (path[min(k + 1, len(path) - 1)] - path[max(k - 1, 0)])
        a, b2 = ring_frame(d)
        if u is not None:                                 # keep the rings from twisting along the tube
            a = (u - d.normalized() * u.dot(d.normalized())).normalized()
            b2 = d.normalized().cross(a)
        u = a
        rings.append([bm.verts.new(c + (a * math.cos(2 * math.pi * i / sides) + b2 * math.sin(2 * math.pi * i / sides)) * r)
                      for i in range(sides)])
    faces = []
    for k in range(len(rings) - 1):
        for i in range(sides):
            faces.append(bm.faces.new((rings[k][i], rings[k][(i + 1) % sides], rings[k + 1][(i + 1) % sides], rings[k + 1][i])))
    faces.append(bm.faces.new(list(reversed(rings[0]))))
    faces.append(bm.faces.new(rings[-1]))
    for f in faces:
        f.material_index = mi
        f.smooth = smooth and len(f.verts) == 4
        for l in f.loops: l[uv].uv = PAINT_UV
    return faces


def tube(p, q, r, mi):
    """A round bar from p to q."""
    pipe([p, q], r, mi)


def rbox(a, b, mi, bevel=0.012, segments=2):
    """A box with rounded edges (a molded housing, a lamp lens)."""
    n0 = len(bm.verts)
    add(a, b, mi)
    bm.verts.ensure_lookup_table()
    vs = bm.verts[n0:]
    es = list({e for v in vs for e in v.link_edges})
    out = bmesh.ops.bevel(bm, geom=es, offset=bevel, segments=segments, affect='EDGES', profile=0.5)
    for f in out['faces']:
        f.material_index = mi
        f.smooth = True
        for l in f.loops: l[uv].uv = PAINT_UV


front, back = blo.y, bhi.y
half = bhi.x
roof = bhi.z
rear_y = axles['Wheel_RL'].y
# Flared fenders over the dual rear wheels, in the truck's paint: one smooth arch each, thick at the lip, that
# follows the tire and blends back into the bed side.
for s in (() if SINGLE else (-1, 1)):
    x0, x1 = s * (half - 0.04), s * (abs(axles['Wheel_RL'].x) + DUAL + 0.16)
    ra, n = R1 + 0.10, 28
    prof = ((x0, 0.16), (x0 + (x1 - x0) * 0.55, 0.10), (x1 - s * 0.03, 0.035), (x1, 0.0), (x1, -0.035), (x1 - s * 0.035, -0.04), (x0, -0.04))
    rows = []
    for k in range(n + 1):
        am = math.radians(4 + 172 * k / n)
        ease = min(1.0, math.sin(math.radians(180 * k / n)) * 2.2 + 0.25)       # the flare tapers into the body at both ends
        rows.append([bm.verts.new((x0 + (px - x0) * ease, rear_y - math.cos(am) * (ra + pr), R1 + math.sin(am) * (ra + pr))) for px, pr in prof])
    fl = []
    for k in range(n):
        for i in range(len(prof)):
            q = (rows[k][i], rows[k][(i + 1) % len(prof)], rows[k + 1][(i + 1) % len(prof)], rows[k + 1][i])
            fl.append(bm.faces.new(q if s > 0 else tuple(reversed(q))))
    fl.append(bm.faces.new(rows[0] if s < 0 else list(reversed(rows[0]))))
    fl.append(bm.faces.new(rows[-1] if s > 0 else list(reversed(rows[-1]))))
    for f in fl:
        f.material_index = paint_i
        f.smooth = len(f.verts) == 4
        for l in f.loops: l[uv].uv = PAINT_UV
    rbox((x1 - s * 0.10, rear_y - 0.06, R1 + ra + 0.035), (x1 - s * 0.03, rear_y + 0.06, R1 + ra + 0.062), AMBER, 0.008)   # fender light
# Mud flaps behind the rear wheels, hung from a bar.
fx = abs(axles['Wheel_RL'].x) + (0.0 if SINGLE else DUAL / 2)
fw = 0.17 if SINGLE else 0.33
for s in (-1, 1):
    rbox((s * fx - fw, rear_y + R1 + 0.10, 0.16), (s * fx + fw, rear_y + R1 + 0.125, R1 + 0.16), BLACK, 0.006, 1)
    rbox((s * fx - fw * 0.8, rear_y + R1 + 0.095, 0.2), (s * fx + fw * 0.8, rear_y + R1 + 0.1, 0.24), MIRROR, 0.002, 1)   # bright weight strip
# Grille guard: two flat uprights with a bent tube hoop around each headlight and three cross tubes.
gy = front - 0.085
gz0, gz1 = R1 - 0.02, blo.z + (roof - blo.z) * 0.60
hx = half - 0.16
for s in (-1, 1):
    rbox((s * 0.40, gy - 0.012, gz0), (s * 0.46, gy + 0.05, gz1 + 0.02), BLACK, 0.01)                 # plate upright
    rbox((s * 0.40, gy + 0.03, gz0 + 0.06), (s * 0.46, front + 0.14, gz0 + 0.13), BLACK, 0.008)       # frame mount
    pipe([(s * 0.43, gy + 0.02, gz1 - 0.02), (s * hx, gy + 0.07, gz1 - 0.05), (s * hx, gy + 0.07, gz1 - 0.36),
          (s * 0.43, gy + 0.02, gz1 - 0.39)], 0.022, BLACK, bend=0.09)                               # headlight hoop
    for z in (gz1 - 0.15, gz1 - 0.26):
        pipe([(s * 0.46, gy + 0.02, z), (s * hx, gy + 0.07, z)], 0.011, BLACK)                        # brush bars
for z in (gz0 + 0.14, (gz0 + gz1) / 2, gz1 - 0.04):
    pipe([(-0.40, gy + 0.02, z), (0.40, gy + 0.02, z)], 0.024, BLACK)
# Tow mirrors: a two-arm bracket on the door and a tall molded head with a main glass and a small spot glass.
my = glo.y + (ghi.y - glo.y) * 0.16
mz = glo.z + 0.1
for s in (-1, 1):
    pipe([(s * (half - 0.13), my + 0.02, mz + 0.12), (s * (half + 0.04), my, mz + 0.14), (s * (half + 0.17), my - 0.02, mz + 0.13)], 0.014, BLACK, bend=0.05)
    pipe([(s * (half - 0.13), my + 0.02, mz - 0.07), (s * (half + 0.04), my, mz - 0.05), (s * (half + 0.17), my - 0.02, mz - 0.03)], 0.014, BLACK, bend=0.05)
    rbox((s * (half + 0.115), my - 0.075, mz - 0.10), (s * (half + 0.255), my + 0.0, mz + 0.22), BLACK, 0.022, 3)
    add((s * (half + 0.13), my - 0.004, mz + 0.0), (s * (half + 0.24), my + 0.006, mz + 0.205), MIRROR)
    add((s * (half + 0.13), my - 0.004, mz - 0.085), (s * (half + 0.24), my + 0.006, mz - 0.015), MIRROR)
    add((s * (half + 0.15), my - 0.082, mz + 0.08), (s * (half + 0.22), my - 0.07, mz + 0.105), AMBER)   # turn light on the housing
# Five clearance lights across the front of the roof, each a low rounded lens.
ly = glo.y + (ghi.y - glo.y) * 0.34
# Each sits on the roof under it (B2144): the body's highest point is its rails, so they hung 6 cm in the air.
from mathutils.bvhtree import BVHTree
skin = BVHTree.FromBMesh(bm)
for x in (-0.5, -0.25, 0.0, 0.25, 0.5):
    under = [skin.ray_cast(Vector((x + i, ly + j, roof + 0.5)), Vector((0, 0, -1)))[0].z for i in (-0.05, 0.05) for j in (-0.03, 0.035)]
    rbox((x - 0.05, ly - 0.03, min(under) - 0.006), (x + 0.05, ly + 0.035, max(under) + 0.022), AMBER, 0.011, 3)
# Rack behind the cab: one bent tube hoop, cross tubes and a punched plate behind the window.
ry = ghi.y + 0.2
rz0, rz1 = glo.z - 0.12, roof + 0.03
rx = half - 0.14
pipe([(-rx, ry, rz0 - 0.1), (-rx, ry, rz1), (rx, ry, rz1), (rx, ry, rz0 - 0.1)], 0.03, BLACK, bend=0.11)
for z in ((rz0 + rz1) / 2 + 0.12, rz0 + 0.1):
    pipe([(-rx, ry, z), (rx, ry, z)], 0.022, BLACK)
for x in (-0.56, -0.28, 0.0, 0.28, 0.56):
    pipe([(x, ry, rz0 + 0.1), (x, ry, (rz0 + rz1) / 2 + 0.12)], 0.012, BLACK)
for k in range(7):                                        # louvers across the top panel
    z = (rz0 + rz1) / 2 + 0.16 + k * ((rz1 - 0.05) - ((rz0 + rz1) / 2 + 0.16)) / 7
    rbox((-rx + 0.03, ry - 0.006, z), (rx - 0.03, ry + 0.006, z + 0.028), BLACK, 0.003, 1)
for s in (-1, 1):                                         # feet on the bed rails
    rbox((s * rx - 0.05, ry - 0.07, rz0 - 0.12), (s * rx + 0.05, ry + 0.07, rz0 - 0.095), BLACK, 0.006, 1)
# Receiver hitch under the back bumper, with the ball mount and the tow ball.
rbox((-0.05, back - 0.14, R1 - 0.02), (0.05, back + 0.10, R1 + 0.07), BLACK, 0.008, 1)
rbox((-0.033, back + 0.06, R1 - 0.005), (0.033, back + 0.24, R1 + 0.055), BLACK, 0.006, 1)
pipe([(0, back + 0.2, R1 + 0.05), (0, back + 0.2, R1 + 0.085)], 0.016, MIRROR, 8)
g = bmesh.ops.create_uvsphere(bm, u_segments=12, v_segments=8, radius=0.03)
for v in g['verts']: v.co += Vector((0, back + 0.2, R1 + 0.11))
for f in {f for v in g['verts'] for f in v.link_faces}:
    f.material_index = MIRROR; f.smooth = True
    for l in f.loops: l[uv].uv = PAINT_UV
for s in (-1, 1):                                         # safety-chain loops
    pipe([(s * 0.09, back - 0.02, R1 + 0.0), (s * 0.09, back + 0.05, R1 + 0.0), (s * 0.13, back + 0.05, R1 + 0.0), (s * 0.13, back - 0.02, R1 + 0.0)], 0.008, BLACK, 6, 0.02)
bmesh.ops.recalc_face_normals(bm, faces=[f for f in bm.faces if f.material_index in (BLACK, AMBER, MIRROR)])
bm.to_mesh(me); bm.free()

# Each wheel turns about its axle.
for w in wheels:
    c = axles[w.name]
    for v in w.data.vertices: v.co -= c
    w.location = c

objs = [body, glass] + wheels
for o in bpy.data.objects: o.select_set(False)
for o in objs: o.select_set(True)
bpy.context.view_layer.objects.active = body
bpy.ops.export_scene.fbx(filepath=os.path.join(DIR, NAME + '.fbx'), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                         bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE',
                         use_mesh_modifiers=True, path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
a, b = box(body)
print('RESULT', NAME, 'size', [round(x, 2) for x in (b - a)], 'wheel radius', round(R1, 3), 'was', round(R0, 3))
