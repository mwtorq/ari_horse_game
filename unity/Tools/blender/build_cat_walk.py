"""Builds Assets/Ranch/Art/Models/BarnCatWalk.fbx and its two coats from the Sketchfab download of "cat Walk" by
Erina eka syaharani (CC BY 4.0, see THIRD_PARTY_NOTICES.md). The download itself is not committed.

    python3 Tools/blender/build_cat_walk.py <unzipped download dir> Assets/Ranch/Art

The model is a ginger tabby with one in-place walk cycle, kept as "Walk". It is scaled to life size (ground to
ear tips about 0.30 m while walking), set on the ground and turned to face Blender -Y
(Unity +Z). A gray tabby coat is made from the ginger one for the gray barn cat. The game shows this model while
a barn cat walks from one of its places to another (B572); the sitting BarnCat stays for washing.
"""
import bpy, sys, os, json, math
import numpy as np
from mathutils import Vector
from PIL import Image

SRC, ART = sys.argv[-2], sys.argv[-1]
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
NAME, HEIGHT = "BarnCatWalk", 0.30          # a grown house cat walking, ground to ear tips, in meters

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, "scene.gltf"))
sc = bpy.context.scene
sc.render.fps = 24
for o in list(bpy.data.objects):
    if o.type == 'MESH' and o.name.startswith("Icosphere"):
        bpy.data.objects.remove(o, do_unlink=True)
    elif o.type in ('LIGHT', 'CAMERA') or o.name.startswith("Lamp"):
        bpy.data.objects.remove(o, do_unlink=True)
arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
arm.name = NAME
arm.data.name = NAME
act = bpy.data.actions[0]
act.name = "Walk"
F0, F1 = int(act.frame_range[0]), int(act.frame_range[1])
sc.frame_set(F0)
bpy.context.view_layer.update()


def verts():
    dg = bpy.context.evaluated_depsgraph_get()
    pts = []
    for o in bpy.data.objects:
        if o.type == 'MESH':
            ev = o.evaluated_get(dg)
            pts += [ev.matrix_world @ v.co for v in ev.data.vertices]
    return np.array(pts)


def bounds():
    a = verts()
    return a.min(0), a.max(0)


root = bpy.data.objects.new(NAME + "Root", None)
sc.collection.objects.link(root)
for o in bpy.data.objects:
    if o.parent is None and o is not root:
        o.parent = root
bpy.context.view_layer.update()
lo, hi = bounds()
ext = hi - lo
print("RESULT raw extent", ext.round(3))
# The long horizontal axis is the body (tail included); the up axis is Z after glTF import.
long_axis = 0 if ext[0] > ext[1] else 1
# Which end is the head: the head end is the higher one (ears above the rump; the tail hangs lower).
a = verts()
mid = (lo[long_axis] + hi[long_axis]) / 2
front = a[a[:, long_axis] > mid]
back = a[a[:, long_axis] <= mid]
head_plus = front[:, 2].max() > back[:, 2].max()
# Face -Y: the head end goes to -Y.
if long_axis == 1:
    yaw = math.pi if head_plus else 0.0
else:
    yaw = -math.pi / 2 if head_plus else math.pi / 2
root.rotation_euler = (0, 0, yaw)
bpy.context.view_layer.update()
lo, hi = bounds()
s = HEIGHT / (hi[2] - lo[2])
root.scale = (s, s, s)
bpy.context.view_layer.update()
lo, hi = bounds()
root.location = (-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2 - (0.0), -lo[2])
bpy.context.view_layer.update()

# Ground contact over the cycle: the lowest point should stay on the ground in every frame.
lows = []
for f in range(F0, F1 + 1, 2):
    sc.frame_set(f)
    lows.append(bounds()[0][2])
sc.frame_set(F0)
root.location.z -= min(lows)
bpy.context.view_layer.update()
lo, hi = bounds()
print("RESULT cat bounds", np.array(lo).round(3), np.array(hi).round(3), "ground drift", round(max(lows) - min(lows), 3))

# Stride: how far a paw travels back along the body while it is on the ground. The walk is in place, so the cat
# moves forward at stride / (half a cycle).
paw_bones = [b for b in arm.pose.bones if not b.children and b.parent is not None]
best = 0.0
for b in paw_bones:
    pts = []
    for f in range(F0, F1 + 1):
        sc.frame_set(f)
        p = arm.matrix_world @ b.head
        pts.append((p.y, p.z))
    pts = np.array(pts)
    zmin = pts[:, 1].min()
    if zmin > lo[2] + 0.05:          # not a foot
        continue
    planted = pts[pts[:, 1] < zmin + 0.012]
    if len(planted) > 3:
        best = max(best, planted[:, 0].max() - planted[:, 0].min())
sc.frame_set(F0)
cycle = (F1 - F0) / sc.render.fps
speed = (best * 2) / cycle if best > 0 else 0.5
print("RESULT stride", round(best, 3), "cycle s", round(cycle, 3), "walk speed m/s", round(speed, 3))

for m in bpy.data.materials:
    m.name = "cat_walk_coat"
src = [f for f in os.listdir(os.path.join(SRC, "textures")) if f.lower().endswith((".jpg", ".jpeg", ".png"))][0]
coat = Image.open(os.path.join(SRC, "textures", src)).convert("RGB")
coat.save(os.path.join(TEX, "cat_walk_ginger.jpg"), quality=90)
c = np.asarray(coat, dtype=np.float32) / 255.0
mx, mn = c.max(2), c.min(2)
sat = (mx - mn) / np.maximum(mx, 1e-3)
r, g, b = c[..., 0], c[..., 1], c[..., 2]
# Orange-to-brown fur (red above green above blue) becomes gray tabby; pink nose, pads and the eye stay.
orange = ((r > g) & (g > b * 1.05) & (r - b > 0.08)).astype(np.float32)
pink = ((r > g * 1.12) & (b > g * 0.98)).astype(np.float32)
w = np.clip(orange * np.clip((sat - 0.12) / 0.15, 0, 1) - pink, 0, 1)[..., None]
lum = (0.3 * r + 0.59 * g + 0.11 * b)[..., None]
grayfur = np.clip(lum ** 1.08 * np.array((0.98, 1.0, 1.05), dtype=np.float32)[None, None, :] * 0.92, 0, 1)
Image.fromarray((np.clip(grayfur * w + c * (1 - w), 0, 1) * 255 + 0.5).astype(np.uint8)).save(
    os.path.join(TEX, "cat_walk_gray.jpg"), quality=90)

mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {m["name"]: m for m in mj["materials"]}
M["cat_walk_coat"] = {"name": "cat_walk_coat", "base": "Textures/cat_walk_ginger.jpg", "normal": "", "metallicGloss": "",
                      "occlusion": "", "color": [1, 1, 1], "smoothness": 0.16, "metallic": 0.0, "cull": "back",
                      "alphaClip": 0.0, "instancing": False}
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)

json.dump({"speed": round(speed, 3), "cycle": round(cycle, 3), "height": HEIGHT},
          open(os.path.join(ART, "..", "Data", "cat_walk.json"), "w"), indent=1)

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
