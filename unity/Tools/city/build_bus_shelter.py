"""The city bus shelter's frame (B1986): round posts on base plates, an arched roof, rails for the glass, a slatted bench and the stop sign.

    python3 -I unity/Tools/city/build_bus_shelter.py [texture size] [samples]        (Blender's bpy module; under a minute)

Writes unity/Assets/CityLife/Art/Bus_Shelter.fbx (one object, Shelter_Frame: x along the street, +z toward it, standing on y = 0)
and Bus_Shelter_col.jpg (color with soft shade baked in). The glass, the posters and the route map are added by
CityLifeBuild.ShelterModel, which holds the same measures.
"""
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

OUT = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/CityLife/Art')
SIZE = int(sys.argv[1]) if len(sys.argv) > 1 else 1024
SAMPLES = int(sys.argv[2]) if len(sys.argv) > 2 else 64
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's
made = []
at = 0.0


def mat(name, color, rough=0.5):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough
    return m


M = {k: mat(k, c, r) for k, (c, r) in {
    'red': ((0.5, 0.045, 0.03), 0.45), 'cap': ((0.62, 0.6, 0.55), 0.4), 'green': ((0.035, 0.11, 0.065), 0.5), 'dark': ((0.02, 0.02, 0.022), 0.6),
    'blue': ((0.03, 0.08, 0.26), 0.4), 'white': ((0.8, 0.8, 0.78), 0.5), 'steel': ((0.36, 0.37, 0.38), 0.4), 'yellow': ((0.72, 0.5, 0.04), 0.45),
    'smoke': ((0.16, 0.18, 0.19), 0.25), 'wood': ((0.36, 0.22, 0.11), 0.6)}.items()}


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


def tube(m, path, r=0.03, sides=10):
    pts = [U(p[0] + at, p[1], p[2]) for p in path]
    bm = bmesh.new(); rings = []; up = None
    for i, p in enumerate(pts):
        t = ((pts[min(i + 1, len(pts) - 1)] - p).normalized() + (p - pts[max(i - 1, 0)]).normalized()).normalized()
        a = t.orthogonal().normalized() if up is None else (up - t * up.dot(t)).normalized()
        up = a; b = t.cross(a)
        rings.append([bm.verts.new(p + (a * math.cos(q) + b * math.sin(q)) * r) for q in (2 * math.pi * k / sides for k in range(sides))])
    for A, B in zip(rings, rings[1:]):
        for k in range(sides): bm.faces.new((A[k], A[(k + 1) % sides], B[(k + 1) % sides], B[k]))
    bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    return add(bm, m)


# Posts with base plates and bolts.
for x in (-1.95, 1.95):
    for z in (-0.7, 0.65):
        tube('steel', [(x, 0, z), (x, 2.42, z)], 0.038, 12)
        box('steel', (x, 0.008, z), (0.16, 0.016, 0.16), 0.004)
        for bx in (-1, 1):
            for bz in (-1, 1): box('dark', (x + bx * 0.055, 0.02, z + bz * 0.055), (0.018, 0.012, 0.018))
# Roof: a shallow barrel vault of tinted panels on four curved ribs, with gutters front and back.
ARC = [(-0.95 + 1.85 * k / 12, 2.44 + 0.16 * math.sin(math.pi * k / 12)) for k in range(13)]
bm = bmesh.new()
rows = []
for z, y in ARC:
    rows.append([bm.verts.new(U(x, y + dy, z)) for x in (-2.15, 2.15) for dy in (0.0, 0.025)])
for A, B in zip(rows, rows[1:]):
    bm.faces.new((A[0], A[2], B[2], B[0])); bm.faces.new((A[1], B[1], B[3], A[3]))
    bm.faces.new((A[0], B[0], B[1], A[1])); bm.faces.new((A[2], A[3], B[3], B[2]))
bm.faces.new(rows[0]); bm.faces.new(rows[-1])
add(bm, 'smoke')
for x in (-2.15, -0.72, 0.72, 2.15): tube('steel', [(x, y - 0.02, z) for z, y in ARC], 0.022, 8)
for z, y in (ARC[0], ARC[-1]): tube('steel', [(-2.2, y - 0.02, z), (2.2, y - 0.02, z)], 0.03, 8)
for x in (-1.95, 1.95): tube('steel', [(x, 2.42, -0.7), (x, 2.42, 0.65)], 0.025, 8)
# Rails that hold the glass, on the back and both ends.
for y in (0.33, 2.27):
    tube('steel', [(-1.95, y, -0.7), (1.95, y, -0.7)], 0.022, 8)
    for x in (-1.95, 1.95): tube('steel', [(x, y, -0.7), (x, y, 0.45)], 0.022, 8)
for x in (-1.95, 1.95): tube('steel', [(x, 0.33, 0.45), (x, 2.27, 0.45)], 0.022, 8)
for x in (-0.65, 0.65): tube('steel', [(x, 0.33, -0.7), (x, 2.27, -0.7)], 0.016, 8)
# Bench: wood slats on two bent steel brackets.
for k in range(4): box('wood', (0, 0.47, -0.6 + 0.1 * k), (2.6, 0.03, 0.085), 0.006)
for x in (-1.0, 1.0):
    tube('steel', [(x, 0, -0.45), (x, 0.4, -0.45), (x, 0.445, -0.62), (x, 0.445, -0.27)], 0.02, 8)
    tube('steel', [(x, 0.445, -0.27), (x, 0.3, -0.36), (x, 0.3, -0.45)], 0.016, 8)
    box('steel', (x, 0.006, -0.45), (0.12, 0.012, 0.12), 0.003)
# The stop sign by the curb, off the downstream end: a plate with a bus on it and the route plate under it, held beside the pole by
# two straps, on the shelter's side of it, away from the buses' mirrors (B2235; the pole ran through the middle of the plates).
tube('steel', [(2.5, 0, 1.0), (2.5, 2.9, 1.0)], 0.03, 10)
tube('steel', [(2.5, 2.9, 1.0), (2.5, 2.915, 1.0)], 0.034, 10)
box('steel', (2.5, 0.008, 1.0), (0.14, 0.016, 0.14), 0.004)
ZS = 1.0 - 0.275
for y in (2.42, 2.74, 2.17):
    tube('steel', [(2.5, y - 0.014, 1.0), (2.5, y + 0.014, 1.0)], 0.036, 10)
    reach = 0.07 if y > 2.2 else 0.13                                                     # the route plate is the narrower one
    box('steel', (2.5, y, 0.99 - reach / 2), (0.022, 0.028, reach), 0.003)
box('blue', (2.5, 2.58, ZS), (0.016, 0.5, 0.46), 0.006)
for sx in (-1, 1):
    X = 2.5 + sx * 0.0095
    box('white', (X, 2.62, ZS), (0.003, 0.17, 0.32), 0.0)
    box('blue', (X + sx * 0.0015, 2.655, ZS + 0.02), (0.003, 0.055, 0.24))                 # its windows, and the door at the front
    box('blue', (X + sx * 0.0015, 2.625, ZS - 0.13), (0.003, 0.115, 0.03))
    for z in (-0.09, 0.09): box('blue', (X + sx * 0.0015, 2.545, ZS + z), (0.003, 0.03, 0.055)); box('white', (X + sx * 0.001, 2.528, ZS + z), (0.003, 0.03, 0.04))
    box('white', (X, 2.41, ZS), (0.003, 0.05, 0.3))
box('yellow', (2.5, 2.22, ZS), (0.014, 0.14, 0.34), 0.005)

# ------------------------------------------------------------------ one mesh and the bake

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
col = bake(SIZE, 4, {'COLOR'})
a = spread(col[..., :3], col[..., 3] > 0.5, 6) * (0.42 + 0.58 * light)[..., None]
a = np.where(a < 0.0031308, a * 12.92, 1.055 * np.clip(a, 1e-6, None) ** (1 / 2.4) - 0.055)
Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(OUT + '/Bus_Shelter_col.jpg', quality=92, subsampling=0)

one = bpy.data.materials.new('Bus_Shelter')
kit.name = 'Shelter_Frame'; kit.data.name = 'Shelter_Frame'
kit.data.materials.clear(); kit.data.materials.append(one)
for p in kit.data.polygons: p.material_index = 0
print('RESULT', kit.name, len(kit.data.polygons), 'faces', [round(v, 2) for v in kit.dimensions])
bpy.data.objects.remove(ground)
bpy.ops.object.select_all(action='DESELECT'); kit.select_set(True)
os.makedirs('/tmp/sp', exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath='/tmp/sp/shelter.blend')
bpy.ops.export_scene.fbx(filepath=OUT + '/Bus_Shelter.fbx', use_selection=True, axis_forward='-Z', axis_up='Y', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', add_leaf_bones=False, bake_anim=False)
