"""Builds the wash rack beside the barn (backlog B244, design point 5 "wash") and exports Models/WashRack.fbx.

Run: python3 -I build_washrack.py -- <polyhaven_dir> <unity_art_dir>     (bpy wheel, or blender -b --python)
  <polyhaven_dir>/garden_hose_wall_mounted_01/ and /wooden_bucket_01/ hold the 1k glTF downloads, and
  <polyhaven_dir>/tex/brushed_concrete_Diffuse.jpg and _nor_gl.jpg the 1k texture (all CC0, polyhaven.com).

The rack is modeled in the barn's own frame (x right, y back, z up) with its origin at the middle of the pad,
like the props in layout.json; the barn's right side wall is at x = -1.9 from that origin. A broom-finished
concrete pad with a floor drain, two tie posts with cross-ties hung on hooks, the wall-mounted hose reel on the
barn wall with its hose run out across the pad, and a wooden bucket. Material names are the contract with
materials.json (RanchSceneBuilder assigns URP materials by name). Textures are shrunk to 512 px and copied to
Textures/wash_*.jpg.
"""
import bpy, bmesh, math, os, sys
from mathutils import Vector, Matrix
from PIL import Image

argv = sys.argv[sys.argv.index("--") + 1:]
SRC, ART = argv[0], argv[1]
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "Textures")
WALL_X = -1.9          # barn side wall, from the pad's middle
PAD_TOP = -0.12        # the holder stands at the barn floor (0.2 above the ground); the pad is 8 cm proud
PAD = (3.3, 4.6)       # x by y

bpy.ops.wm.read_factory_settings(use_empty=True)


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def box_obj(name, material, c, size, rz=0.0, bevel=0.0):
    bm = bmesh.new()
    r = bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.transform(bm, matrix=Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Diagonal((*size, 1)),
                        verts=r["verts"])
    if bevel > 0:
        bmesh.ops.bevel(bm, geom=list(bm.edges), offset=bevel, segments=2, affect='EDGES')
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def box_uv(ob, tile):
    """World-space box mapping, tile meters per repeat."""
    me = ob.data
    uv = me.uv_layers.new(name="UVMap")
    for p in me.polygons:
        n = p.normal
        for li in p.loop_indices:
            co = ob.matrix_world @ me.vertices[me.loops[li].vertex_index].co
            if abs(n.z) >= max(abs(n.x), abs(n.y)):
                u, v = co.x, co.y
            elif abs(n.x) > abs(n.y):
                u, v = co.y, co.z
            else:
                u, v = co.x, co.z
            uv.data[li].uv = (u / tile, v / tile)


def tube(name, material, pts, radius, sides=8):
    cu = bpy.data.curves.new(name, 'CURVE')
    cu.dimensions = '3D'
    cu.bevel_depth = radius
    cu.bevel_resolution = 2
    cu.resolution_u = 6
    sp = cu.splines.new('BEZIER')
    sp.bezier_points.add(len(pts) - 1)
    for bp, p in zip(sp.bezier_points, pts):
        bp.co = Vector(p)
        bp.handle_left_type = bp.handle_right_type = 'AUTO'
    ob = bpy.data.objects.new(name, cu)
    bpy.context.scene.collection.objects.link(ob)
    ob.data.materials.append(mat(material))
    bpy.context.view_layer.objects.active = ob
    ob.select_set(True)
    bpy.ops.object.convert(target='MESH')
    ob = bpy.context.view_layer.objects.active
    ob.select_set(False)
    return ob


def import_gltf(asset, material, at, rz, max_tris):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, asset, asset + ".gltf"))
    new = [o for o in bpy.data.objects if o not in before]
    meshes = [o for o in new if o.type == 'MESH']
    for o in new:
        if o.type != 'MESH':
            bpy.data.objects.remove(o, do_unlink=True)
    bpy.ops.object.select_all(action='DESELECT')
    for o in meshes:
        o.select_set(True)
    bpy.context.view_layer.objects.active = meshes[0]
    if len(meshes) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.data.materials.clear()
    ob.data.materials.append(mat(material))
    tris = sum(len(p.vertices) - 2 for p in ob.data.polygons)
    if tris > max_tris:
        d = ob.modifiers.new("dec", 'DECIMATE')
        d.ratio = max_tris / tris
        bpy.ops.object.modifier_apply(modifier="dec")
    ob.location = Vector(at)
    ob.rotation_euler = (0, 0, rz)
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.name = material
    return ob


def shrink(src, dst, size=512):
    im = Image.open(src).convert("RGB")
    im.thumbnail((size, size), Image.LANCZOS)
    im.save(dst, quality=88)


objs = []
# Pad: buried deep so it sits flush on a sloped yard, with a slight fall to the drain (bevelled top edge).
# The pad runs right up to the barn's foundation (6 cm proud of the wall), so no ground shows between them.
PAD_X0 = WALL_X + 0.06
pad = box_obj("Pad", "wash_concrete", ((PAD_X0 + PAD[0] / 2) / 2, 0, PAD_TOP - 0.45), (PAD[0] / 2 - PAD_X0, PAD[1], 0.9), bevel=0.03)
box_uv(pad, 2.0)
objs.append(pad)
# Floor drain: a square cast grate in the middle, with slots.
objs.append(box_obj("DrainFrame", "metal_dark", (0, -0.2, PAD_TOP + 0.004), (0.34, 0.34, 0.012)))
for i in range(5):
    objs.append(box_obj(f"DrainBar{i}", "wash_drain", (0, -0.2 - 0.12 + i * 0.06, PAD_TOP + 0.006), (0.28, 0.022, 0.012)))

# Tie posts at the head end (+y), 2.4 m apart; each with an eye bolt and a cross-tie hung on a hook.
for s in (-1, 1):
    x, y = s * 1.2, 1.95
    post = box_obj(f"Post{s}", "porch_wood", (x, y, PAD_TOP + 0.75), (0.15, 0.15, 2.2), bevel=0.012)
    box_uv(post, 1.5)
    objs.append(post)
    objs.append(box_obj(f"Cap{s}", "porch_wood", (x, y, PAD_TOP + 1.87), (0.19, 0.19, 0.04), bevel=0.008))
    eye = bpy.ops.mesh.primitive_torus_add(major_radius=0.035, minor_radius=0.007, location=(x - s * 0.085, y, PAD_TOP + 1.5),
                                           rotation=(0, math.pi / 2, 0), major_segments=12, minor_segments=6)
    e = bpy.context.view_layer.objects.active
    e.data.materials.append(mat("metal_dark"))
    objs.append(e)
    # The tie hangs from the eye in a loose loop down the inside face of the post, snap at the bottom.
    hx = x - s * 0.11
    rope = tube(f"Tie{s}", "wash_rope", [(hx, y, PAD_TOP + 1.47), (hx - s * 0.03, y - 0.02, PAD_TOP + 1.05),
                                          (hx - s * 0.01, y + 0.03, PAD_TOP + 0.78), (hx, y + 0.01, PAD_TOP + 1.12)], 0.009)
    objs.append(rope)
    objs.append(box_obj(f"Snap{s}", "metal_dark", (hx - s * 0.01, y + 0.03, PAD_TOP + 0.74), (0.02, 0.012, 0.07)))

# Hose reel on the barn wall (Poly Haven garden_hose_wall_mounted_01, front turned to face the pad), hose run out.
reel = import_gltf("garden_hose_wall_mounted_01", "wash_hose_reel", (WALL_X + 0.02, -1.35, PAD_TOP + 0.75), math.pi / 2, 6000)
# Sit its back flat on the wall.
minx = min((reel.matrix_world @ v.co).x for v in reel.data.vertices)
reel.location.x += WALL_X + 0.01 - minx
bpy.context.view_layer.objects.active = reel
bpy.ops.object.select_all(action='DESELECT')
reel.select_set(True)
bpy.ops.object.transform_apply(location=True)
objs.append(reel)
zs = [(reel.matrix_world @ v.co).z for v in reel.data.vertices]
lo = min(zs)
hose = tube("Hose", "wash_hose", [(WALL_X + 0.18, -1.35, lo + 0.12), (WALL_X + 0.3, -1.2, PAD_TOP + 0.03),
                                  (-0.6, -0.8, PAD_TOP + 0.015), (-0.2, 0.4, PAD_TOP + 0.015),
                                  (0.55, 0.2, PAD_TOP + 0.015), (0.75, -0.55, PAD_TOP + 0.015)], 0.011)
objs.append(hose)
objs.append(box_obj("Nozzle", "metal_dark", (0.78, -0.62, PAD_TOP + 0.02), (0.03, 0.12, 0.03), rz=0.3))

# Wooden bucket at the foot corner of the pad.
bucket = import_gltf("wooden_bucket_01", "wash_bucket", (1.15, -1.75, PAD_TOP), 0.4, 3000)
minz = min((bucket.matrix_world @ v.co).z for v in bucket.data.vertices)
bucket.location.z += PAD_TOP - minz
bpy.context.view_layer.objects.active = bucket
bpy.ops.object.select_all(action='DESELECT')
bucket.select_set(True)
bpy.ops.object.transform_apply(location=True)
objs.append(bucket)

for o in objs:
    for p in o.data.polygons:
        p.use_smooth = o.name in ("Hose", "wash_hose_reel", "wash_bucket") or o.name.startswith("Tie")
bpy.ops.object.select_all(action='DESELECT')
for o in objs:
    o.select_set(True)
bpy.context.view_layer.objects.active = objs[0]
bpy.ops.object.join()
rack = bpy.context.view_layer.objects.active
rack.name = "WashRack"
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import yard_props
yard_props.dress("WashRack", [rack])
if "--preview" not in argv:
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, "WashRack.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    os.makedirs(TEX, exist_ok=True)
    shrink(os.path.join(SRC, "tex", "brushed_concrete_Diffuse.jpg"), os.path.join(TEX, "wash_concrete_diff.jpg"))
    shrink(os.path.join(SRC, "tex", "brushed_concrete_nor_gl.jpg"), os.path.join(TEX, "wash_concrete_nor.jpg"))
    for asset, key in (("garden_hose_wall_mounted_01", "hose_reel"), ("wooden_bucket_01", "bucket")):
        for kind, suffix in (("diff", "diff"), ("nor_gl", "nor")):
            shrink(os.path.join(SRC, asset, "textures", f"{asset}_{kind}_1k.jpg"), os.path.join(TEX, f"wash_{key}_{suffix}.jpg"))
tris = sum(len(p.vertices) - 2 for p in rack.data.polygons)
print("RESULT WashRack tris", tris, "materials", [m.name for m in rack.data.materials])
