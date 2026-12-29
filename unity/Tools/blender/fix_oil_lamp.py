"""Gives the oil lamp a proper chimney (B1927): the scan's own is a thin black tube, 3 cm wide and 33 cm tall, which looks like
a rod running up from the lamp. This takes the tube out and turns a bulged milk-glass chimney in its place.

Run: python3 -I fix_oil_lamp.py H_vintage_oil_lamp.fbx     (rewrites the model; does nothing if it is done already)
"""
import math, sys
import bpy, bmesh

path = sys.argv[-1]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=path)
ob = next(o for o in bpy.data.objects if o.type == 'MESH')
bpy.context.view_layer.objects.active = ob
ob.select_set(True)
bpy.ops.object.parent_clear(type='CLEAR_KEEP_TRANSFORM')
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
me = ob.data
if "ip_milkglass" in me.materials:
    sys.exit("RESULT already done")
me.materials.append(bpy.data.materials.new("ip_milkglass"))
glass = len(me.materials) - 1
bm = bmesh.new()
bm.from_mesh(me)
# Everything above the burner goes: the tube, the painted flame inside it and the tube's cap.
bmesh.ops.delete(bm, geom=[f for f in bm.faces if min(v.co.z for v in f.verts) > 0.4745 or all(v.co.z > 0.46 for v in f.verts)], context='FACES')
bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
PROFILE = [(0.030, 0.452), (0.034, 0.462), (0.036, 0.475), (0.046, 0.495), (0.055, 0.520), (0.057, 0.545), (0.051, 0.575), (0.041, 0.605),
           (0.034, 0.635), (0.031, 0.665), (0.031, 0.690), (0.034, 0.700), (0.032, 0.702), (0.028, 0.690), (0.027, 0.650)]
N = 24
rings = [[bm.verts.new((r * math.cos(2 * math.pi * k / N), r * math.sin(2 * math.pi * k / N), z)) for k in range(N)] for r, z in PROFILE]
for a, b in zip(rings[:-1], rings[1:]):
    for k in range(N):
        f = bm.faces.new((a[k], a[(k + 1) % N], b[(k + 1) % N], b[k]))
        f.material_index = glass
        f.smooth = True
f = bm.faces.new(rings[-1])                      # closed a little way down, so no one looks through the lamp from above
f.material_index = glass
bm.to_mesh(me)
bm.free()
bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                         object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True, path_mode='STRIP',
                         embed_textures=False, add_leaf_bones=False)
print("RESULT oil lamp", len(me.polygons), "faces")
