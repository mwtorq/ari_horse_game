"""Builds Assets/Ranch/Art/Models/PaintHorse.fbx and its textures from the Sketchfab download of
"Horse" by henrysteve973 (CC BY 4.0, see THIRD_PARTY_NOTICES.md). The download itself is not committed.

    python3 Tools/blender/build_horse.py <unzipped download dir> Assets/Ranch/Art

Keeps the clips the game uses under clean names and adds a Trot. The source has no trot: this one is the
walk with the fore legs moved a quarter stride so the diagonal pairs land together, a longer reach, a
steadier neck and the body re-seated on the lowest hoof every frame.
"""
import bpy, sys, os, json, math
import numpy as np
from mathutils import Matrix, Quaternion, Vector
from PIL import Image

SRC, ART = sys.argv[-2], sys.argv[-1]
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
NAME = "PaintHorse"
SCALE = 0.1  # the download is ten times life size

KEEP = {  # source action suffix -> clip name
    "1 Ilde": "Idle", "2 Ilde": "IdleShift", "3 Ilde": "IdleLook", "6 Eat": "Eat", "Walk": "Walk", "Walk_L": "WalkL",
    "Walk_R": "WalkR", "Gallop": "Gallop", "Gallop_L": "GallopL", "Gallop_R": "GallopR", "Jump_Run": "JumpRun",
    "Run_Stop": "RunStop", "Buck_1": "Buck", "Sleep": "Sleep",
}
HOOVES = ("BN_L_Toe_042_0_044", "BN_R_Toe_047_0_050", "BN_L_Toe_2_055_0_059", "BN_R_Toe_2_059_0_065")
FORE = ("Clavicle", "UpperArm", "Forearm", "_Hand_", "Toe_042", "Toe_047")
HIND = ("Thing", "Calf", "HorseLink", "Foot", "Toe_2")
NECK = ("Neck", "Head_00")

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, "scene.gltf"), guess_original_bind_pose=False)
sc = bpy.context.scene
sc.render.fps = 24
for o in list(bpy.data.objects):
    if o.type == 'MESH' and o.name.startswith("Icosphere"):
        bpy.data.objects.remove(o, do_unlink=True)
arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
arm.name = NAME
arm.data.name = NAME
for o in bpy.data.objects:
    if o.parent is None:
        o.scale = [s * SCALE for s in o.scale]
bpy.context.view_layer.update()

# ---------------------------------------------------------------- actions
actions = {}
for a in list(bpy.data.actions):
    key = a.name.split("|")[-1]
    if key in KEEP:
        a.name = KEEP[key]
        actions[a.name] = a
    else:
        bpy.data.actions.remove(a)


def use(action):
    arm.animation_data.action = action
    if action.slots:
        arm.animation_data.action_slot = action.slots[0]


# ---------------------------------------------------------------- gaits (see gait_synth.py)
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gait_synth as gs

ROOT = "BN_Root_01_01"
TOPS = tuple([b.name for b in arm.data.bones if key in b.name and side in b.name][0]
             for key, side in (("Clavicle", "_L_"), ("Clavicle", "_R_"), ("Thing", "_L_"), ("Thing", "_R_")))
SWAY = ("Hair", "Tail")
authored_walk = actions["Walk"]
# Walk: the download's walk lets the fore hooves slide and float (they cover less ground than the hind).
# Rebuilt with four even beats, every hoof planted 62% of the stride, a longer fore reach and the body
# solved onto the planted hooves.
actions["Walk"] = gs.synth(arm, authored_walk, "WalkBuilt", HOOVES, TOPS, ROOT, frames=26,
                           offsets=[0.25, 0.75, 0.0, 0.5], duty=[0.62] * 4, gain=(1.45, 1.2), trunk=0.5, keep=SWAY)
# Trot: the download has none. Diagonal pairs land together, planted 44% of the stride, longer reach.
actions["Trot"] = gs.synth(arm, authored_walk, "Trot", HOOVES, TOPS, ROOT, frames=17,
                           offsets=[0.0, 0.5, 0.5, 0.0], duty=[0.44] * 4, gain=(1.7, 1.4), trunk=0.3, keep=SWAY)
# Canter: three beats from the four-beat gallop (the second hind lands with the first fore), shorter reach.
gallop_stance = gs.source_stance(arm, actions["Gallop"], HOOVES)
actions["Canter"] = gs.synth(arm, actions["Gallop"], "Canter", HOOVES, TOPS, ROOT, frames=15,
                             offsets=gs.canter_offsets(gallop_stance), gain=(0.85, 0.85), trunk=0.9, ground=False,
                             keep=SWAY)
bpy.data.actions.remove(authored_walk)
actions["Walk"].name = "Walk"

speeds = {nm: round(gs.measure(arm, actions[nm], HOOVES), 2) for nm in ("Walk", "Trot", "Canter", "Gallop")}
print("RESULT stance speeds m/s", speeds)

# The download's jump clip carries its own rise and fall. Find when every hoof is off the ground.
jump = actions["JumpRun"]
gs.use(arm, jump)
n = int(jump.frame_range[1])
air = []
for f in range(n + 1):
    sc.frame_set(f)
    air.append(min((arm.matrix_world @ arm.pose.bones[h].head).z for h in HOOVES) > 0.12)
start, length = gs._longest_run(np.array(air[:-1]))
jump_speed = round(gs.measure(arm, jump, HOOVES), 2)
jump_info = {"clip": "JumpRun", "start": 0.27, "takeoff": round(start / sc.render.fps, 3),
             "air": round(length / sc.render.fps, 3), "length": round(n / sc.render.fps, 3), "speed": jump_speed}
print("RESULT jump", jump_info)
json.dump({"clipSpeeds": speeds, "jump": jump_info, "gaits": [0, 1.4, 3.2, 5.6, 9.0]},
          open(os.path.join(ART, "..", "Data", "horse_paint.json"), "w"), indent=1)

# ---------------------------------------------------------------- materials and textures
RENAME = {"Horse": "horse_coat", "Hair": "horse_hair", "Saddle": "horse_tack", "Horseshoe": "horse_shoe", "Cornea": "horse_eye"}
for m in bpy.data.materials:
    if m.name in RENAME:
        m.name = RENAME[m.name]


def tex(src, dst, size, quality=90):
    im = Image.open(os.path.join(SRC, "textures", src)).convert("RGB")
    if im.size[0] > size:
        im = im.resize((size, size), Image.LANCZOS)
    im.save(os.path.join(TEX, dst), quality=quality)


tex("Horse_baseColor.png", "horse_coat_diff.jpg", 2048)
tex("Horse_normal.png", "horse_coat_nor.jpg", 2048, 92)
tex("Hair_baseColor.png", "horse_hair_diff.jpg", 1024)
tex("Hair_normal.png", "horse_hair_nor.jpg", 1024, 92)
tex("Saddle_baseColor.png", "horse_tack_diff.jpg", 1024)
tex("Saddle_normal.png", "horse_tack_nor.jpg", 1024, 92)
tex("Horseshoe_baseColor.png", "horse_shoe_diff.jpg", 256)

mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {m["name"]: m for m in mj["materials"]}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update(kw)
    M[name] = spec


mat("horse_coat", base="Textures/horse_coat_diff.jpg", normal="Textures/horse_coat_nor.jpg", smoothness=0.32)
mat("horse_hair", base="Textures/horse_hair_diff.jpg", normal="Textures/horse_hair_nor.jpg", smoothness=0.25, cull="off")
mat("horse_tack", base="Textures/horse_tack_diff.jpg", normal="Textures/horse_tack_nor.jpg", smoothness=0.3)
mat("horse_shoe", base="Textures/horse_shoe_diff.jpg", smoothness=0.45, metallic=0.6)
mat("horse_eye", color=[0.03, 0.02, 0.02], smoothness=0.9)
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)

# ---------------------------------------------------------------- export
use(actions["Idle"])
sc.frame_set(0)
for o in bpy.data.objects:
    o.select_set(True)
bpy.context.view_layer.objects.active = arm
bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, NAME + ".fbx"), use_selection=True,
                         apply_scale_options='FBX_SCALE_ALL', object_types={'EMPTY', 'ARMATURE', 'MESH'},
                         mesh_smooth_type='OFF', use_mesh_modifiers=False, add_leaf_bones=False,
                         bake_anim=True, bake_anim_use_all_actions=True, bake_anim_use_nla_strips=False,
                         bake_anim_use_all_bones=True, bake_anim_force_startend_keying=True, bake_anim_step=1.0,
                         bake_anim_simplify_factor=0.0, path_mode='STRIP', embed_textures=False)
tris = 0
for o in bpy.data.objects:
    if o.type == 'MESH':
        o.data.calc_loop_triangles()
        tris += len(o.data.loop_triangles)
print("RESULT export", NAME, "tris", tris, "clips", sorted(actions), "bytes", os.path.getsize(os.path.join(MODELS, NAME + ".fbx")))
