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


def tube(p, q, r, mi):
    """A square bar from p to q."""
    p, q = Vector(p), Vector(q)
    d = q - p
    rot = d.to_track_quat('Z', 'Y').to_matrix()
    add((-r, -r, -d.length / 2), (r, r, d.length / 2), mi, rot)
    for v in bm.verts[-8:]:
        v.co += (p + q) / 2


front, back = blo.y, bhi.y
half = bhi.x
roof = bhi.z
rear_y = axles['Wheel_RL'].y
# Flared fenders over the dual rear wheels, in the truck's paint.
for s in (() if SINGLE else (-1, 1)):
    x0, x1 = s * (half - 0.05), s * (abs(axles['Wheel_RL'].x) + DUAL + 0.17)
    ra, n = R1 + 0.11, 9
    for k in range(n):                                   # an arched flare that follows the tire
        a0 = math.radians(8 + 164 * k / n); a1 = math.radians(8 + 164 * (k + 1) / n); am = (a0 + a1) / 2
        seg = 2 * ra * math.sin((a1 - a0) / 2) + 0.012
        add((x0, -seg / 2, -0.03), (x1, seg / 2, 0.03), paint_i, Matrix.Rotation(math.pi / 2 - am, 3, 'X'))
        for v in bm.verts[-8:]:
            v.co += Vector((0, rear_y - math.cos(am) * ra, R1 + math.sin(am) * ra)) - Vector(((x0 + x1) / 2, 0, 0)) + Vector(((x0 + x1) / 2, 0, 0))
    add((x1 - s * 0.09, rear_y - 0.05, R1 + ra + 0.03), (x1 - s * 0.03, rear_y + 0.05, R1 + ra + 0.05), AMBER)   # fender light
# Grille guard.
gy = front - 0.07
gz0, gz1 = R1 + 0.02, blo.z + (roof - blo.z) * 0.60
for s in (-1, 1):
    tube((s * 0.42, gy, gz0), (s * 0.42, gy, gz1), 0.028, BLACK)
    tube((s * 0.42, gy, gz0 + 0.1), (s * 0.42, front + 0.12, gz0 + 0.1), 0.035, BLACK)                # mounts
    tube((s * 0.42, gy, gz1), (s * (half - 0.22), gy + 0.05, gz1 - 0.06), 0.022, BLACK)               # headlight hoops
    tube((s * (half - 0.22), gy + 0.05, gz1 - 0.06), (s * (half - 0.22), gy + 0.05, gz1 - 0.34), 0.022, BLACK)
    tube((s * (half - 0.22), gy + 0.05, gz1 - 0.34), (s * 0.42, gy, gz1 - 0.36), 0.022, BLACK)
for z in (gz0 + 0.12, (gz0 + gz1) / 2, gz1 - 0.02):
    tube((-0.42, gy, z), (0.42, gy, z), 0.024, BLACK)
# Tow mirrors on arms.
my = glo.y + (ghi.y - glo.y) * 0.16
mz = glo.z + 0.1
for s in (-1, 1):
    tube((s * (half - 0.12), my, mz + 0.1), (s * (half + 0.16), my - 0.02, mz + 0.12), 0.016, BLACK)
    tube((s * (half - 0.12), my, mz - 0.06), (s * (half + 0.16), my - 0.02, mz - 0.02), 0.016, BLACK)
    add((s * (half + 0.12), my - 0.06, mz - 0.08), (s * (half + 0.24), my + 0.0, mz + 0.2), BLACK)
    add((s * (half + 0.132), my + 0.0, mz - 0.065), (s * (half + 0.228), my + 0.006, mz + 0.185), MIRROR)
# Five clearance lights across the front of the roof.
ly = glo.y + (ghi.y - glo.y) * 0.34
for x in (-0.5, -0.25, 0.0, 0.25, 0.5):
    add((x - 0.045, ly - 0.03, roof - 0.005), (x + 0.045, ly + 0.03, roof + 0.03), AMBER)
# Rack behind the cab.
ry = ghi.y + 0.2
rz0, rz1 = glo.z - 0.12, roof + 0.02
for s in (-1, 1):
    tube((s * (half - 0.14), ry, rz0), (s * (half - 0.14), ry, rz1), 0.03, BLACK)
for z in (rz1, (rz0 + rz1) / 2 + 0.1, rz0 + 0.12):
    tube((-(half - 0.14), ry, z), (half - 0.14, ry, z), 0.026, BLACK)
for x in (-0.42, 0.0, 0.42):
    tube((x, ry, rz0 + 0.12), (x, ry, rz1), 0.014, BLACK)
# Receiver hitch under the back bumper.
add((-0.06, back - 0.1, R1 - 0.02), (0.06, back + 0.14, R1 + 0.08), BLACK)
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
