"""Builds the kitchen garden on the ranch (backlog B247, design point 12 "plant") and exports its model:

  Models/GardenBeds.fbx      six raised wooden beds filled with soil, a watering can at the end (static)

What grows in the beds comes from build_crops.py (B1508).

Run: python3 -I build_garden.py -- <polyhaven_dir> <unity_art_dir> [--preview out.png]   (bpy wheel)
  <polyhaven_dir>/planter_box_02/ and /watering_can_metal_01/ hold the 1k glTF downloads, and
  <polyhaven_dir>/tex/farm_soil_diff_1k.jpg and _nor_gl_1k.jpg the soil texture (all CC0, polyhaven.com).

Modeled in the ranch layout frame (x right, y back, z up) with the origin at the middle of the garden; the six
beds are in two rows along x.
Material names are the contract with materials.json.
"""
import bpy, bmesh, math, os, random, sys
from mathutils import Vector, Matrix, noise
from PIL import Image

argv = sys.argv[sys.argv.index("--") + 1:]
SRC, ART = argv[0], argv[1]
PREVIEW = argv[argv.index("--preview") + 1] if "--preview" in argv else ""
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "Textures")
BED_X = (-1.6, 0.0, 1.6)
BED_Y = (-0.8, 0.8)
SOIL_Z = 0.37            # soil top inside a bed (the box rim is at 0.45)
rnd = random.Random(247)

bpy.ops.wm.read_factory_settings(use_empty=True)


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def link(me, name, material):
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def import_gltf(asset, material, max_tris):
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
    return ob


def copy_at(src, at, rz, name):
    ob = src.copy()
    ob.data = src.data.copy()
    ob.name = name
    bpy.context.scene.collection.objects.link(ob)
    ob.location = Vector(at)
    ob.rotation_euler = (0, 0, rz)
    return ob


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.name = name
    return ob


def export(ob, name):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)


def soil_top(c):
    """Raked, crumbly soil: a low mound with clods, down at the sides."""
    bm = bmesh.new()
    r = bmesh.ops.create_grid(bm, x_segments=30, y_segments=11, size=0.5)
    for v in r["verts"]:
        v.co.x *= 1.16
        v.co.y *= 0.38
        edge = max(0.0, min(1.0, (0.58 - abs(v.co.x)) / 0.08, (0.19 - abs(v.co.y)) / 0.06))
        q = Vector((v.co.x + c[0] * 7, v.co.y + c[1] * 7, 0.0))
        v.co.z = 0.006 * edge + 0.007 * noise.noise(q * 9) + 0.007 * noise.noise(q * 31)
    bmesh.ops.translate(bm, vec=Vector(c), verts=bm.verts)
    uvl = bm.loops.layers.uv.new("UVMap")      # the box's own layer name: with another name, joining them loses it
    for f in bm.faces:
        f.smooth = True
        for loop in f.loops:
            co = loop.vert.co
            loop[uvl].uv = (co.x / 0.6, co.y / 0.6)
    me = bpy.data.meshes.new("Soil")
    bm.to_mesh(me)
    bm.free()
    return link(me, "Soil", "garden_soil")


# ------------------------------------------------------------------ build

os.makedirs(TEX, exist_ok=True)
box = import_gltf("planter_box_02", "garden_box", 2600)
can = import_gltf("watering_can_metal_01", "garden_can", 2400)
parts = []
for j, y in enumerate(BED_Y):
    for i, x in enumerate(BED_X):
        parts.append(copy_at(box, (x, y, 0.0), rnd.uniform(-0.02, 0.02) + (math.pi if (i + j) % 2 else 0.0), f"Bed{j}{i}"))
        parts.append(soil_top((x, y, SOIL_Z)))
parts.append(copy_at(can, (2.5, -0.35, 0.0), 2.3, "Can"))
bpy.data.objects.remove(box, do_unlink=True)
bpy.data.objects.remove(can, do_unlink=True)
for o in parts:
    for p in o.data.polygons:
        p.use_smooth = o.name.startswith(("Can", "Soil"))
beds = join(parts, "GardenBeds")
for o in (beds,):
    print(o.name, sum(len(p.vertices) - 2 for p in o.data.polygons), "tris")


def shrink(src, dst, size=512):
    im = Image.open(src).convert("RGB")
    im.thumbnail((size, size), Image.LANCZOS)
    im.save(dst, quality=88)


if not PREVIEW:
    os.makedirs(MODELS, exist_ok=True)
    export(beds, "GardenBeds")
    shrink(os.path.join(SRC, "tex", "farm_soil_diff_1k.jpg"), os.path.join(TEX, "garden_soil_diff.jpg"))
    shrink(os.path.join(SRC, "tex", "farm_soil_nor_gl_1k.jpg"), os.path.join(TEX, "garden_soil_nor.jpg"))
    for asset, key in (("planter_box_02", "box"), ("watering_can_metal_01", "can")):
        for kind, suffix in (("diff", "diff"), ("nor_gl", "nor")):
            shrink(os.path.join(SRC, asset, "textures", f"{asset}_{kind}_1k.jpg"), os.path.join(TEX, f"garden_{key}_{suffix}.jpg"))
else:
    # Cycles preview, on a grass-colored ground.
    def textured(name, img, normal=None, alpha=False, color=None):
        m = mat(name)
        m.use_nodes = True
        nt = m.node_tree
        bsdf = nt.nodes["Principled BSDF"]
        bsdf.inputs["Roughness"].default_value = 0.8
        if img:
            t = nt.nodes.new("ShaderNodeTexImage")
            t.image = bpy.data.images.load(img)
            nt.links.new(t.outputs["Color"], bsdf.inputs["Base Color"])
            if alpha:
                nt.links.new(t.outputs["Alpha"], bsdf.inputs["Alpha"])
                m.blend_method = 'CLIP'
        if color:
            bsdf.inputs["Base Color"].default_value = (*color, 1)

    textured("garden_box", os.path.join(SRC, "planter_box_02/textures/planter_box_02_diff_1k.jpg"))
    textured("garden_can", os.path.join(SRC, "watering_can_metal_01/textures/watering_can_metal_01_diff_1k.jpg"))
    textured("garden_soil", os.path.join(SRC, "tex/farm_soil_diff_1k.jpg"))
    bpy.ops.mesh.primitive_plane_add(size=30, location=(0, 0, 0))
    g = bpy.context.view_layer.objects.active
    g.data.materials.append(mat("ground"))
    textured("ground", None, color=(0.16, 0.24, 0.08))
    world = bpy.data.worlds.new("w")
    bpy.context.scene.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.55, 0.68, 0.85, 1)
    world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.7
    bpy.ops.object.light_add(type='SUN', rotation=(math.radians(50), 0, math.radians(30)))
    bpy.context.view_layer.objects.active.data.energy = 4.0
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    bpy.context.scene.collection.objects.link(cam)
    cam.location = (2.6, -2.9, 1.55)
    d = Vector((0, 0, 0.3)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    cam.data.lens = 35
    sc = bpy.context.scene
    sc.camera = cam
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = 48
    sc.render.resolution_x, sc.render.resolution_y = 1280, 720
    sc.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
