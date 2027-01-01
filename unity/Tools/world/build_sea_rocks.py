"""Sea city boulders (B686, second pass): two real scanned rocks from Poly Haven (CC0), cut down for phones.

Run (pip bpy works):  python3 -I build_sea_rocks.py -- <dl_dir> <world_art_dir>
  <dl_dir> holds the Poly Haven glTF 1k downloads rock_07 and rock_09, one folder each, with the textures in a
  textures/ folder beside the .gltf (api.polyhaven.com/files/<id> lists the files).
Writes <world_art_dir>/Models/Town/MerBoulder1.fbx and MerBoulder2.fbx, and their diffuse and normal maps as
<world_art_dir>/Textures/Town/rock_07_diff.jpg (and _nor.jpg, and the same for rock_09). WorldTown.cs gives the
materials "r_rock07" and "r_rock09" those textures. rock_growth.py paints the sea's growth on them first.

Each rock is decimated to about 1,600 triangles, set on its flattest side, sunk 8 cm so it sits in the sand, and
scaled to about 1.9 m across, the size of the BeachRock it replaces on the sea floor (make_world.py scales it).
Models face -Y (Blender front), which lands on Unity +Z.
"""
import bpy, os, shutil, sys, tempfile
from mathutils import Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rock_growth

argv = sys.argv[sys.argv.index("--") + 1:]
DL, ART = argv[0], argv[1]
MODELS = os.path.join(ART, "Models", "Town")
TEX = os.path.join(ART, "Textures", "Town")
TARGET_TRIS = 1600
WIDTH = 1.9

for k, asset in enumerate(("rock_07", "rock_09")):
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    src = os.path.join(DL, asset)
    gl = [f for f in os.listdir(src) if f.endswith(".gltf")][0]
    bpy.ops.import_scene.gltf(filepath=os.path.join(src, gl))
    obs = [o for o in bpy.context.scene.objects if o.type == 'MESH']
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    if len(obs) > 1:
        bpy.ops.object.join()
    o = bpy.context.view_layer.objects.active
    bpy.ops.object.parent_clear(type='CLEAR_KEEP_TRANSFORM')
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    tris = sum(len(p.vertices) - 2 for p in o.data.polygons)
    mod = o.modifiers.new("dec", 'DECIMATE')
    mod.ratio = min(1.0, TARGET_TRIS / max(tris, 1))
    bpy.ops.object.modifier_apply(modifier="dec")
    # glTF import is Y-up converted to Blender Z-up already; center it, scale to WIDTH across, base at z = -0.08
    vs = [o.matrix_world @ v.co for v in o.data.vertices]
    lo = Vector((min(v.x for v in vs), min(v.y for v in vs), min(v.z for v in vs)))
    hi = Vector((max(v.x for v in vs), max(v.y for v in vs), max(v.z for v in vs)))
    s = WIDTH / max(hi.x - lo.x, hi.y - lo.y)
    for v in o.data.vertices:
        v.co = Vector(((v.co.x - (lo.x + hi.x) / 2) * s, (v.co.y - (lo.y + hi.y) / 2) * s, (v.co.z - lo.z) * s - 0.08))
    mat = bpy.data.materials.new("r_" + asset.replace("_", ""))
    o.data.materials.clear()
    o.data.materials.append(mat)
    for p in o.data.polygons:
        p.use_smooth = True
    name = "MerBoulder%d" % (k + 1)
    clean = tempfile.mkdtemp()
    for kind, out in (("diff", "diff"), ("nor_gl", "nor")):
        shutil.copy(os.path.join(src, "textures", "%s_%s_1k.jpg" % (asset, kind)), os.path.join(clean, "%s_%s.jpg" % (asset, out)))
    rock_growth.finish(o, clean, ART, asset, k + 1)                                    # B1984: algae, crusts, coral knobs and weed
    o.name = name
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False)
    print("RESULT model", name, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons),
          "size %.2f x %.2f x %.2f" % ((hi.x - lo.x) * s, (hi.y - lo.y) * s, (hi.z - lo.z) * s))
