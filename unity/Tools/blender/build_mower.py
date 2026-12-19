"""Builds the push reel mower (backlog B245, older asks B64 and D1) and exports Backlog/Resources/Backlog/ReelMower.fbx.

Run: python3 -I build_mower.py -- <unity_assets_dir>       (bpy wheel, or blender -b --python)
A classic manual reel mower, modeled from scratch: two cast wheels with rubber tires, a five-blade helical reel
between them, the bed knife and rear roller, side plates, and a tubular T-handle with wooden grips. Origin on the
ground under the middle of the reel axle; it faces -Y (Blender front, Unity +Z) with the handle rising toward +Y,
so the player pushes it ahead of them. Materials carry their own colors (the FBX importer makes URP materials from
them) because the mower is loaded from Resources only while mowing, not placed by the scene builder.
"""
import bpy, bmesh, math, os, sys
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:]
OUT = os.path.join(argv[0], "Backlog", "Resources", "Backlog")
os.makedirs(OUT, exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)

COLORS = {"mower_paint": ((0.13, 0.27, 0.16), 0.45, 0.2), "mower_steel": ((0.55, 0.56, 0.57), 0.55, 0.9),
          "mower_rubber": ((0.04, 0.04, 0.04), 0.15, 0.0), "mower_hub": ((0.62, 0.12, 0.08), 0.4, 0.2),
          "mower_grip": ((0.45, 0.29, 0.16), 0.25, 0.0)}


def mat(name):
    m = bpy.data.materials.get(name)
    if m is None:
        m = bpy.data.materials.new(name)
        m.use_nodes = True
        b = m.node_tree.nodes["Principled BSDF"]
        c, rough_inv, metal = COLORS[name]
        b.inputs["Base Color"].default_value = (*c, 1)
        b.inputs["Roughness"].default_value = 1 - rough_inv
        b.inputs["Metallic"].default_value = metal
        m.diffuse_color = (*c, 1)
    return m


parts = []


def add(ob, material, smooth=True):
    ob.data.materials.clear()
    ob.data.materials.append(mat(material))
    for p in ob.data.polygons:
        p.use_smooth = smooth
    parts.append(ob)
    return ob


def cyl(material, a, b, r, verts=16, smooth=True):
    a, b = Vector(a), Vector(b)
    d = b - a
    bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=r, depth=d.length, location=(a + b) / 2)
    ob = bpy.context.active_object
    ob.rotation_euler = d.to_track_quat('Z', 'Y').to_euler()
    return add(ob, material, smooth)


def box(material, c, size, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cube_add(size=1, location=c, rotation=rot)
    ob = bpy.context.active_object
    ob.scale = size
    return add(ob, material, False)


R_WHEEL, HALF = 0.115, 0.23          # wheel radius, half the cutting width
AX = Vector((0, 0, R_WHEEL))          # reel axle
for s in (-1, 1):
    x = s * (HALF + 0.035)
    # Tire, hub with spokes, and the side plate that carries the reel and the handle.
    bpy.ops.mesh.primitive_torus_add(major_radius=R_WHEEL - 0.016, minor_radius=0.017, location=(x, 0, R_WHEEL),
                                     rotation=(0, math.pi / 2, 0), major_segments=28, minor_segments=8)
    add(bpy.context.active_object, "mower_rubber")
    cyl("mower_hub", (x - 0.012, 0, R_WHEEL), (x + 0.012, 0, R_WHEEL), R_WHEEL - 0.03, verts=24)
    cyl("mower_steel", (x - 0.03, 0, R_WHEEL), (x + 0.03, 0, R_WHEEL), 0.022)
    plate = box("mower_paint", (s * (HALF + 0.005), 0.03, R_WHEEL), (0.008, 0.2, 0.15), rot=(math.radians(12), 0, 0))
# Reel: shaft, two spiders and five helical blades.
cyl("mower_steel", (-HALF, 0, R_WHEEL), (HALF, 0, R_WHEEL), 0.012)
REEL_R = 0.085
for x in (-HALF + 0.02, 0.0, HALF - 0.02):
    cyl("mower_paint", (x - 0.006, 0, R_WHEEL), (x + 0.006, 0, R_WHEEL), REEL_R - 0.01, verts=10, smooth=False)
for k in range(5):
    pts = []
    for i in range(13):
        t = i / 12
        x = -HALF + 0.01 + t * (2 * HALF - 0.02)
        ang = k * 2 * math.pi / 5 + t * math.radians(70)
        pts.append(Vector((x, math.sin(ang) * REEL_R, R_WHEEL + math.cos(ang) * REEL_R)))
    cu = bpy.data.curves.new(f"blade{k}", 'CURVE')
    cu.dimensions = '3D'
    cu.bevel_depth = 0.006
    cu.bevel_resolution = 1
    sp = cu.splines.new('POLY')
    sp.points.add(len(pts) - 1)
    for p, v in zip(sp.points, pts):
        p.co = (*v, 1)
    ob = bpy.data.objects.new(f"blade{k}", cu)
    bpy.context.scene.collection.objects.link(ob)
    bpy.context.view_layer.objects.active = ob
    ob.select_set(True)
    bpy.ops.object.convert(target='MESH')
    ob.select_set(False)
    add(bpy.context.view_layer.objects.active, "mower_steel")
# Bed knife under the reel and the rear roller that sets the cutting height.
box("mower_steel", (0, 0.02, 0.028), (2 * HALF, 0.05, 0.006), rot=(math.radians(-10), 0, 0))
box("mower_paint", (0, 0.05, 0.04), (2 * HALF + 0.01, 0.025, 0.03))
for s in (-1, 1):
    box("mower_paint", (s * (HALF + 0.005), 0.13, 0.055), (0.008, 0.16, 0.035), rot=(math.radians(-18), 0, 0))
cyl("mower_paint", (-HALF + 0.01, 0.2, 0.03), (HALF - 0.01, 0.2, 0.03), 0.028, verts=14)

# Handle: two tubes from the side plates up and back, meeting a cross bar with wooden grips (about 1.05 m high).
TOP = Vector((0, 1.02, 1.0))
for s in (-1, 1):
    base = Vector((s * (HALF + 0.015), 0.02, R_WHEEL))
    mid = Vector((s * 0.12, 0.42, 0.45))
    cyl("mower_steel", base, mid, 0.011, verts=10)
    cyl("mower_steel", mid, TOP + Vector((s * 0.2, 0, 0)), 0.011, verts=10)
cyl("mower_steel", TOP + Vector((-0.25, 0, 0)), TOP + Vector((0.25, 0, 0)), 0.012, verts=10)
for s in (-1, 1):
    cyl("mower_grip", TOP + Vector((s * 0.12, 0, 0)), TOP + Vector((s * 0.3, 0, 0)), 0.018, verts=12)
cyl("mower_steel", (-0.13, 0.42, 0.45), (0.13, 0.42, 0.45), 0.009, verts=8)     # handle brace

bpy.ops.object.select_all(action='DESELECT')
for o in parts:
    o.select_set(True)
bpy.context.view_layer.objects.active = parts[0]
bpy.ops.object.join()
mower = bpy.context.view_layer.objects.active
mower.name = "ReelMower"
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
if "--preview" not in argv:
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "ReelMower.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
tris = sum(len(p.vertices) - 2 for p in mower.data.polygons)
print("RESULT ReelMower tris", tris)
