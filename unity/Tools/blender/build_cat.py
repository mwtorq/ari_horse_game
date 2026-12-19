"""Builds Assets/Ranch/Art/Models/BarnCat.fbx and its textures from the Sketchfab download of "Animated cat"
by xman (CC BY 4.0, see THIRD_PARTY_NOTICES.md). The download itself is not committed.

    python3 Tools/blender/build_cat.py <unzipped download dir> Assets/Ranch/Art

The model is a sitting cat with one clip (it washes a front paw), kept as "Groom". It is scaled to life size,
set on the ground and turned to face Blender -Y (Unity +Z). A ginger coat is made from the gray one for the
second barn cat.
"""
import bpy, sys, os, json, math
import numpy as np
from mathutils import Vector, Matrix
from PIL import Image

SRC, ART = sys.argv[-2], sys.argv[-1]
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
NAME, HEIGHT = "BarnCat", 0.44          # a sitting house cat, ground to ear tips, in meters

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, "scene.gltf"))
sc = bpy.context.scene
sc.render.fps = 24
for o in list(bpy.data.objects):
    if o.type == 'MESH' and o.name.startswith("Icosphere"):
        bpy.data.objects.remove(o, do_unlink=True)
arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
arm.name = NAME
arm.data.name = NAME
act = bpy.data.actions[0]
act.name = "Groom"
sc.frame_set(0)
bpy.context.view_layer.update()


def bounds():
    dg = bpy.context.evaluated_depsgraph_get()
    pts = []
    for o in bpy.data.objects:
        if o.type == 'MESH':
            ev = o.evaluated_get(dg)
            pts += [ev.matrix_world @ v.co for v in ev.data.vertices]
    a = np.array(pts)
    return a.min(0), a.max(0)


def head_dir():
    pb = arm.pose.bones
    head = next(b for b in pb if "j_head" in b.name)
    body = next(b for b in pb if "j_body" in b.name)
    d = (arm.matrix_world @ head.head) - (arm.matrix_world @ body.head)
    return math.atan2(d.y, d.x)


root = bpy.data.objects.new(NAME + "Root", None)
sc.collection.objects.link(root)
for o in bpy.data.objects:
    if o.parent is None and o is not root:
        o.parent = root
lo, hi = bounds()
s = HEIGHT / (hi[2] - lo[2])
root.scale = (s, s, s)
root.rotation_euler = (0, 0, -math.pi / 2 - head_dir())        # face -Y
bpy.context.view_layer.update()
lo, hi = bounds()
root.location = (-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2, -lo[2])
bpy.context.view_layer.update()
lo, hi = bounds()
print("RESULT cat bounds", lo.round(3), hi.round(3), "facing", round(math.degrees(head_dir())))

RENAME = {"Material_81": "cat_coat", "Material_105": "cat_eye", "Material_93": "cat_fur"}
for m in bpy.data.materials:
    if m.name in RENAME:
        m.name = RENAME[m.name]

coat = Image.open(os.path.join(SRC, "textures", "Material_81_baseColor.png")).convert("RGB")
coat.save(os.path.join(TEX, "cat_coat_diff.jpg"), quality=90)
a = np.asarray(coat, dtype=np.float32) / 255.0
lum, sat = a.mean(2), a.max(2) - a.min(2)
gray = (1 - np.clip((sat - 0.06) / 0.08, 0, 1))[..., None]           # the pelt is gray; eyes, nose and pads are not
mean = float(np.median(lum[lum > 0.08]))
ginger = np.array((0.60, 0.39, 0.22), dtype=np.float32)[None, None, :] * (np.clip(lum / mean, 0, 2.2)[..., None] ** 0.8)
Image.fromarray((np.clip(ginger * gray + a * (1 - gray), 0, 1) * 255 + 0.5).astype(np.uint8)).save(
    os.path.join(TEX, "cat_coat_ginger.jpg"), quality=90)
fur = Image.open(os.path.join(SRC, "textures", "Material_93_baseColor.png")).convert("RGBA")
fur.save(os.path.join(TEX, "cat_fur_atlas.png"))
f = np.asarray(fur, dtype=np.float32) / 255.0                       # tufts and whiskers, in the ginger coat's color
fl = f[..., :3].mean(2)
fmean = float(np.median(fl[f[..., 3] > 0.5])) if (f[..., 3] > 0.5).any() else 0.3
f[..., :3] = np.clip(np.array((0.60, 0.39, 0.22), dtype=np.float32)[None, None, :] * (np.clip(fl / fmean, 0.3, 2.2)[..., None] ** 0.8), 0, 1)
Image.fromarray((f * 255 + 0.5).astype(np.uint8)).save(os.path.join(TEX, "cat_fur_ginger_atlas.png"))

mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {m["name"]: m for m in mj["materials"]}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update(kw)
    M[name] = spec


mat("cat_coat", base="Textures/cat_coat_diff.jpg", smoothness=0.18)
mat("cat_eye", base="Textures/cat_coat_diff.jpg", smoothness=0.7)
mat("cat_fur", base="Textures/cat_fur_atlas.png", smoothness=0.1, cull="off", alphaClip=0.35)
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)

arm.animation_data.action = act
if act.slots:
    arm.animation_data.action_slot = act.slots[0]
for o in bpy.data.objects:
    o.select_set(True)
bpy.context.view_layer.objects.active = arm
bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, NAME + ".fbx"), use_selection=True,
                         apply_scale_options='FBX_SCALE_ALL', object_types={'EMPTY', 'ARMATURE', 'MESH'},
                         mesh_smooth_type='OFF', use_mesh_modifiers=False, add_leaf_bones=False,
                         bake_anim=True, bake_anim_use_all_actions=True, bake_anim_use_nla_strips=False,
                         bake_anim_use_all_bones=True, bake_anim_force_startend_keying=True, bake_anim_step=1.0,
                         bake_anim_simplify_factor=0.0, path_mode='STRIP', embed_textures=False)
print("RESULT export", NAME, "bytes", os.path.getsize(os.path.join(MODELS, NAME + ".fbx")), "frames", act.frame_range[:])
