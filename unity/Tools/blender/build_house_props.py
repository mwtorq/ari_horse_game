"""Converts the Poly Haven (CC0) furniture used inside the ranch house into FBX models for Unity.

Run: python3 -I build_house_props.py -- <polyhaven_gltf_dir> <unity_art_dir> <unity_data_dir>
  <polyhaven_gltf_dir>/<asset id>/<asset id>.gltf as downloaded from https://polyhaven.com (1k glTF).
Each asset is joined into one mesh, cut down to at most MAX_TRIS triangles, set on its base (origin at the
bottom center, front facing Blender -Y as Poly Haven authors them) and exported as Models/H_<id>.fbx.
Its textures are shrunk to 512 px and copied to House/Textures/<id>_<n>_diff.jpg / _nor.jpg, and the
materials (hp_<id>_<n>) are written to House/props_materials.json in the same format as materials.json.
The footprint of every model goes to <unity_data_dir>/house_props.json for colliders.
"--only a,b" after the three folders converts just those; materials and footprints already there are kept.
Run build_house_table.py after it: it lays the table and fills the fruit bowl.
"""
import bpy, json, os, sys
import numpy as np
from mathutils import Vector
from PIL import Image

argv = sys.argv[sys.argv.index("--") + 1:]
SRC, ART, DATA = argv[0], argv[1], argv[2]
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "House", "Textures")
os.makedirs(TEX, exist_ok=True)
MAX_TRIS = 6000
TEX_SIZE = 512

# The pieces the house uses (house.json names them as H_<id>).
ASSETS = ["sofa_02", "ArmChair_01", "Rockingchair_01", "Ottoman_01", "side_table_01", "vintage_oil_lamp",
          "wooden_bookshelf_worn", "vintage_grandfather_clock_01", "dining_table", "painted_wooden_chair_01",
          "painted_wooden_cabinet", "electric_stove", "pot_enamel_01", "wall_clock", "lantern_chandelier_01",
          "painted_wooden_bench", "painted_wooden_shelves", "GothicBed_01", "painted_wooden_nightstand",
          "vintage_wooden_drawer_01", "ornate_mirror_01", "vintage_day_bed", "GothicCommode_01",
          "hanging_picture_frame_01", "ClassicNightstand_01",
          # lived-in clutter (B191)
          "wooden_crate_01", "wooden_broom", "vintage_suitcase", "wicker_basket_02",
          # a home someone lives in (B2151)
          "tea_set_01", "wooden_bowl_01", "food_apple_01", "hanging_picture_frame_02", "mantel_clock_01",
          "brass_candleholders", "horse_statue_01", "book_encyclopedia_set_01",
          # things people own, in every room (B2505)
          "rubber_boots", "fishermans_hat", "jug_01", "wooden_cutting_board", "wooden_spoon", "croissant", "wicker_basket_01",
          "potted_plant_04", "standing_picture_frame_01", "vintage_electric_kettle", "brass_pan_01"]
if "--only" in argv:
    ASSETS = argv[argv.index("--only") + 1].split(",")
SMALL = {"wooden_crate_01": 2500, "wooden_broom": 2000,
         "vintage_suitcase": 3000, "wicker_basket_02": 3000, "wooden_bowl_01": 1500, "food_apple_01": 400, 
         "mantel_clock_01": 3000, "brass_candleholders": 3000, "horse_statue_01": 3500, "book_encyclopedia_set_01": 2400, "hanging_picture_frame_02": 1200,
         "rubber_boots": 3000, "fishermans_hat": 1600, "jug_01": 1500, "wooden_cutting_board": 500, "wooden_spoon": 500, "croissant": 500, "wicker_basket_01": 3600,
         "potted_plant_04": 3000, "standing_picture_frame_01": 500, "vintage_electric_kettle": 3000, "brass_pan_01": 1200}
SMALL_TEX = {"wooden_cutting_board", "wooden_spoon", "croissant", "wicker_basket_01", "potted_plant_04", "brass_pan_01", "standing_picture_frame_01"}   # 256 px
KEEP_PARTS = {"brass_candleholders": ("brass_candleholder_02",), "rubber_boots": ("rubber_boots_dirt_r", "rubber_boots_dirty_l")}       # only these objects of a set


def linked_image(sock):
    """The image feeding a socket, through a Normal Map or Separate Color node if needed."""
    if not sock.is_linked:
        return None
    n = sock.links[0].from_node
    if n.type == 'TEX_IMAGE':
        return n.image
    for s in n.inputs:
        if s.is_linked:
            img = linked_image(s)
            if img:
                return img
    return None


def save_tex(img_path, out_name, normal=False):
    im = Image.open(img_path).convert("RGB")
    size = 256 if any(out_name.startswith(a + "_") for a in SMALL_TEX) else TEX_SIZE
    if max(im.size) > size:
        im = im.resize((size, size), Image.LANCZOS)
    im.save(os.path.join(TEX, out_name), quality=90)
    return "House/Textures/" + out_name


def channel_mean(img, ch):
    if img is None:
        return None
    a = np.asarray(Image.open(bpy.path.abspath(img.filepath)).convert("RGB").resize((64, 64)), dtype=np.float32) / 255.0
    return float(a[..., ch].mean())


specs, sizes = [], {}
for aid in ASSETS:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, aid, aid + ".gltf"))
    for o in list(bpy.context.scene.objects):
        if aid in KEEP_PARTS and o.type == 'MESH' and o.name not in KEEP_PARTS[aid]:
            bpy.data.objects.remove(o)
    meshes = [o for o in bpy.context.scene.objects if o.type == 'MESH']
    for o in bpy.context.scene.objects:
        o.select_set(o.type == 'MESH')
    bpy.context.view_layer.objects.active = meshes[0]
    for o in meshes:
        if o.data.shape_keys:
            o.shape_key_clear()
    # Bake parents and transforms in, then join.
    bpy.ops.object.parent_clear(type='CLEAR_KEEP_TRANSFORM')
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    if len(meshes) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = ob.data.name = "H_" + aid
    ob.data.calc_loop_triangles()
    tris = len(ob.data.loop_triangles)
    cap = SMALL.get(aid, MAX_TRIS)
    if tris > cap:
        dec = ob.modifiers.new("dec", 'DECIMATE')
        dec.ratio = cap / tris
        bpy.ops.object.modifier_apply(modifier=dec.name)
    ob.data.calc_loop_triangles()
    tris_after = len(ob.data.loop_triangles)
    # On its base: bottom at z = 0, centered in x and y.
    co = np.array([v.co[:] for v in ob.data.vertices])
    lo, hi = co.min(0), co.max(0)
    shift = Vector((-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2, -lo[2]))
    for v in ob.data.vertices:
        v.co += shift
    sizes["H_" + aid] = [round(float(x), 3) for x in (hi - lo)]
    # Materials: one spec each, textures copied once per source image.
    done = {}
    for k, slot in enumerate(ob.material_slots):
        mat = slot.material
        if mat is None:
            continue
        name = f"hp_{aid}_{k}"
        bsdf = next((n for n in mat.node_tree.nodes if n.type == 'BSDF_PRINCIPLED'), None) if mat.use_nodes else None
        base = nrm = arm = None
        color = [1.0, 1.0, 1.0]
        alpha = 1.0
        if bsdf:
            base = linked_image(bsdf.inputs["Base Color"])
            nrm = linked_image(bsdf.inputs["Normal"])
            arm = linked_image(bsdf.inputs["Roughness"])
            if base is None:
                color = list(bsdf.inputs["Base Color"].default_value)[:3]
            if not bsdf.inputs["Alpha"].is_linked:
                alpha = float(bsdf.inputs["Alpha"].default_value)
        def tex(img, suffix):
            if img is None:
                return ""
            key = img.filepath
            if key not in done:
                done[key] = save_tex(bpy.path.abspath(img.filepath), f"{aid}_{len(done)}_{suffix}.jpg")
            return done[key]
        rough = channel_mean(arm, 1)
        metal = channel_mean(arm, 2) if arm is not None and "arm" in os.path.basename(arm.filepath) else None
        specs.append({"name": name, "base": tex(base, "diff"), "normal": tex(nrm, "nor"), "metallicGloss": "",
                      "occlusion": "", "color": [round(c, 3) for c in color],
                      "smoothness": round(0.5 if rough is None else max(0.05, min(0.85, 1.0 - rough)), 3),
                      "metallic": round(0.0 if metal is None else min(1.0, metal), 3),
                      "cull": "back", "alphaClip": 0.0, "instancing": False, "alpha": round(alpha, 3)})
        mat.name = name
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, "H_" + aid + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(os.path.join(MODELS, "H_" + aid + ".fbx"))   # no face left pointing inward (B2565)
    print("RESULT prop", aid, "tris", tris, "->", tris_after, "size", sizes["H_" + aid])

os.makedirs(os.path.join(ART, "House"), exist_ok=True)
mp = os.path.join(ART, "House", "props_materials.json")
made = {m["name"] for m in specs}
if os.path.exists(mp):
    specs = [m for m in json.load(open(mp))["materials"] if m["name"] not in made] + specs
with open(mp, "w") as f:
    json.dump({"materials": specs}, f, indent=1)
sp = os.path.join(DATA, "house_props.json")
old = json.load(open(sp))["items"] if os.path.exists(sp) else []
items = [i for i in old if i["model"] not in sizes] + [{"model": k, "size": v} for k, v in sizes.items()]
with open(sp, "w") as f:
    json.dump({"items": items}, f, indent=1)
