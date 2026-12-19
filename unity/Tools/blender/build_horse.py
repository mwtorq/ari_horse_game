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


def hoof_low():
    return min((arm.matrix_world @ arm.pose.bones[h].head).z for h in HOOVES)


def phase(samples):
    n = len(samples)
    c = np.sum(np.array(samples) * np.exp(-2j * np.pi * np.arange(n) / n))
    return (np.angle(c) / (2 * np.pi)) % 1.0


def make_trot():
    walk = actions["Walk"]
    n = int(walk.frame_range[1])                      # frame n repeats frame 0
    bones = arm.pose.bones
    use(walk)
    basis = []                                        # [frame][bone] -> (loc, quat, scale)
    ground, reach = [], {h: [] for h in HOOVES}
    for f in range(n):
        sc.frame_set(f)
        basis.append({b.name: b.matrix_basis.copy() for b in bones})
        ground.append(hoof_low())
        root = arm.matrix_world @ bones["BN_Root_01_01"].head
        for h in HOOVES:
            reach[h].append(((arm.matrix_world @ bones[h].head) - root).y)
    floor = float(np.median(ground))
    ph = {h: phase(reach[h]) for h in HOOVES}
    # Fore legs move so each lands with the opposite hind leg (LF with RH, RF with LH).
    want = ((ph[HOOVES[3]] - ph[HOOVES[0]]) % 1.0 + (ph[HOOVES[2]] - ph[HOOVES[1]]) % 1.0) / 2.0
    shift = int(round(want * n)) % n                  # a later phase is an earlier sample
    print("RESULT trot phases", {k[-6:]: round(v, 3) for k, v in ph.items()}, "fore shift frames", shift)

    def mean_quat(name):
        qs = [basis[f][name].to_quaternion() for f in range(n)]
        acc = np.zeros(4)
        for q in qs:
            v = np.array(q)
            acc += v if np.dot(v, np.array(qs[0])) >= 0 else -v
        return Quaternion(acc / np.linalg.norm(acc))

    legs = [b.name for b in bones if any(k in b.name for k in FORE + HIND)]
    necks = [b.name for b in bones if any(k in b.name for k in NECK)]
    fore = [b.name for b in bones if any(k in b.name for k in FORE)]
    means = {nm: mean_quat(nm) for nm in legs + necks}

    trot = bpy.data.actions.new("Trot")
    use(trot)
    for f in range(n + 1):
        src = f % n
        for b in bones:
            m = basis[(src + shift) % n if b.name in fore else src][b.name]
            loc, rot, scl = m.decompose()
            if b.name in means:
                gain = 1.38 if b.name in legs else 0.4
                rot = means[b.name].slerp(rot, gain) if gain <= 1.0 else Quaternion(
                    (means[b.name].rotation_difference(rot)).axis, (means[b.name].rotation_difference(rot)).angle * gain) @ means[b.name]
            b.rotation_mode = 'QUATERNION'
            b.location, b.rotation_quaternion, b.scale = loc, rot, scl
        bpy.context.view_layer.update()
        # Re-seat the body so the lowest hoof is on the ground, which also gives the trot its bounce.
        lift = floor - hoof_low()
        rootb = bones["BN_Root_01_01"]
        world = arm.matrix_world @ rootb.matrix
        world.translation.z += lift
        rootb.matrix = arm.matrix_world.inverted() @ world
        bpy.context.view_layer.update()
        for b in bones:
            b.keyframe_insert("location", frame=f)
            b.keyframe_insert("rotation_quaternion", frame=f)
            b.keyframe_insert("scale", frame=f)
    actions["Trot"] = trot
    # Report the result so a bad shift shows up in the log.
    reach = {h: [] for h in HOOVES}
    for f in range(n):
        sc.frame_set(f)
        root = arm.matrix_world @ bones["BN_Root_01_01"].head
        for h in HOOVES:
            reach[h].append(((arm.matrix_world @ bones[h].head) - root).y)
    print("RESULT trot phases after", {k[-6:]: round(phase(v), 3) for k, v in reach.items()},
          "stride m", {k[-6:]: round(max(v) - min(v), 2) for k, v in reach.items()})


make_trot()

# Stride speeds, so Unity can play each clip at the pace of the ground under it.
speeds = {}
for nm in ("Walk", "Trot", "Gallop"):
    a = actions[nm]
    use(a)
    n = int(a.frame_range[1])
    ys, zs = [], []
    for f in range(n + 1):
        sc.frame_set(f)
        root = arm.matrix_world @ arm.pose.bones["BN_Root_01_01"].head
        p = arm.matrix_world @ arm.pose.bones[HOOVES[2]].head
        ys.append((p - root).y)
        zs.append(p.z)
    ys, zs = np.array(ys), np.array(zs)
    down = zs < zs.min() + 0.2 * (zs.max() - zs.min())
    v = np.gradient(ys) * sc.render.fps
    speeds[nm] = round(float(abs(np.mean(v[down]))), 2)
print("RESULT stance speeds m/s", speeds)
json.dump({"clipSpeeds": speeds}, open(os.path.join(ART, "..", "Data", "horse_paint.json"), "w"), indent=1)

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
