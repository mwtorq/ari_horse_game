"""Builds Assets/Ranch/Art/Models/AkhalTekeHorse.fbx and its textures from the Sketchfab download of
"Akhal-Teke Stallion - Rigged & Animated 3D Model" by Animal Animator (CC BY 4.0, see THIRD_PARTY_NOTICES.md).
The download itself is not committed.

    python3 Tools/blender/build_horse_akhal.py <unzipped download dir> Assets/Ranch/Art

The source is film weight (about 160k triangles) and has only a trot, a gallop and a standing chew. This
script reduces the meshes for phones and derives a Walk from the trot: the fore legs move so the feet land
one at a time in the walk's order, the neck is steadied, and the body is re-seated on the lowest hoof
every frame so there is no moment with all four feet in the air. Unity plays it at about half speed.
"""
import bpy, sys, os, json
import numpy as np
from mathutils import Quaternion
from PIL import Image

SRC, ART = sys.argv[-2], sys.argv[-1]
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
NAME = "AkhalTekeHorse"
HOOVES = ("DEF-fore_hoof.L_52", "DEF-fore_hoof.R_60", "DEF-hind_hoof.L_76", "DEF-hind_hoof.R_81")   # LF RF LH RH
ROOT = "DEF-pelvis_86"
FORE = ("scapula", "humerus", "radius", "metacarpus", "fore_pastern", "fore_hoof", "elbow_helper", "shoulder_helper")
HIND = ("femur", "tibia", "metatarsus", "hind_pastern", "hind_hoof")
NECK = ("neck_", "DEF-head")
KEEP = {"Chewing": "Idle", "Trot": "Trot", "Run_Gallop": "Gallop"}
STRIDES = 4          # every source gait clip holds four strides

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

# ---------------------------------------------------------------- lighter meshes
import bmesh


def tri_count(o):
    o.data.calc_loop_triangles()
    return len(o.data.loop_triangles)


meshes = [o for o in bpy.data.objects if o.type == 'MESH']
before = sum(tri_count(o) for o in meshes)
for o in meshes:
    if o.data.shape_keys:
        o.shape_key_clear()                # facial morphs are not used in the game
# The body arrives as two pieces (a 16-bit index limit in the download). Join and weld them so thinning
# does not open a crack along the cut.
coat = [o for o in meshes if o.data.materials and o.data.materials[0].name == "Akhal_Teke_Baked_Mat"]
bpy.ops.object.select_all(action='DESELECT')
for o in coat:
    o.select_set(True)
bpy.context.view_layer.objects.active = coat[0]
if len(coat) > 1:
    bpy.ops.object.join()
body_obj = coat[0]
bm = bmesh.new()
bm.from_mesh(body_obj.data)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
bm.to_mesh(body_obj.data)
bm.free()

for o in [o for o in bpy.data.objects if o.type == 'MESH']:
    target = {"Akhal_Teke_Baked_Mat": 26000, "Horse_Eye_Mat": 600, "Horse_Tongue_Mat": 1500}.get(
        o.data.materials[0].name if o.data.materials else "", 0)
    n = tri_count(o)
    if target and n > target * 1.2:
        bpy.ops.object.select_all(action='DESELECT')
        o.select_set(True)
        bpy.context.view_layer.objects.active = o
        mod = o.modifiers.new("lighten", 'DECIMATE')
        mod.ratio = target / n
        while o.modifiers[0] != mod:       # the armature modifier stays last and unapplied
            bpy.ops.object.modifier_move_up(modifier=mod.name)
        bpy.ops.object.modifier_apply(modifier=mod.name)
    if o.data.materials and o.data.materials[0].name == "Akhal_Teke_Baked_Mat":
        bpy.context.view_layer.objects.active = o
        if o.data.has_custom_normals:      # stale split normals shade as flat patches
            bpy.ops.mesh.customdata_custom_splitnormals_clear()
        fix = bmesh.new()                  # thinning can flip a few triangles; face them all outward
        fix.from_mesh(o.data)
        bmesh.ops.recalc_face_normals(fix, faces=fix.faces)
        fix.to_mesh(o.data)
        fix.free()
        for poly in o.data.polygons:
            poly.use_smooth = True
after = sum(tri_count(o) for o in bpy.data.objects if o.type == 'MESH')
print("RESULT triangles", before, "->", after)

# ---------------------------------------------------------------- actions
actions = {}
for a in list(bpy.data.actions):
    if a.name in KEEP:
        a.name = KEEP[a.name]
        actions[a.name] = a
    else:
        bpy.data.actions.remove(a)


def use(action):
    arm.animation_data.action = action
    if action.slots:
        arm.animation_data.action_slot = action.slots[0]


def at(t):
    f = int(np.floor(t))
    sc.frame_set(f, subframe=float(t - f))


def hoof_low():
    return min((arm.matrix_world @ arm.pose.bones[h].head).z for h in HOOVES)


def reach_samples(n, length):
    out = {h: [] for h in HOOVES}
    for i in range(n):
        at(i * length / n)
        root = arm.matrix_world @ arm.pose.bones[ROOT].head
        for h in HOOVES:
            out[h].append(((arm.matrix_world @ arm.pose.bones[h].head) - root).y)
    return out


def phase(samples, cycles):
    v = np.array(samples) - np.mean(samples)
    n = len(v)
    c = np.sum(v * np.exp(-2j * np.pi * cycles * np.arange(n) / n))
    return (np.angle(c) / (2 * np.pi)) % 1.0


def make_walk():
    trot = actions["Trot"]
    length = float(trot.frame_range[1])               # frames for STRIDES strides; the last repeats the first
    stride = length / STRIDES
    n = 72                                            # output frames, 18 per stride
    bones = arm.pose.bones
    use(trot)
    ph = {h: phase(v, STRIDES) for h, v in reach_samples(96, length).items()}
    lf, rf, lh, rh = (ph[h] for h in HOOVES)
    # Walk order: each fore foot follows the hind foot on its own side by about a fifth of a stride.
    lag = -0.22
    want = (((lh + lag) - lf) % 1.0 + ((rh + lag) - rf) % 1.0) / 2.0
    shift = want * stride                             # a later phase is an earlier sample
    print("RESULT trot phases", [round(x, 3) for x in (lf, rf, lh, rh)], "fore shift frames", round(shift, 2))

    fore = [b.name for b in bones if any(k in b.name for k in FORE)]
    legs = [b.name for b in bones if any(k in b.name for k in FORE + HIND)]
    necks = [b.name for b in bones if any(k in b.name for k in NECK)]
    body, front, ground = [], [], []
    for f in range(n):
        at(f * length / n)
        body.append({b.name: b.matrix_basis.copy() for b in bones})
        ground.append(hoof_low())
        at((f * length / n + shift) % length)
        front.append({nm: bones[nm].matrix_basis.copy() for nm in fore})
    floor = float(np.percentile(ground, 20))

    def mean_quat(frames, name):
        qs = [fr[name].to_quaternion() for fr in frames]
        acc = np.zeros(4)
        for q in qs:
            v = np.array(q)
            acc += v if np.dot(v, np.array(qs[0])) >= 0 else -v
        return Quaternion(acc / np.linalg.norm(acc))

    means = {nm: mean_quat(front if nm in fore else body, nm) for nm in legs + necks}
    walk = bpy.data.actions.new("Walk")
    use(walk)
    for f in range(n + 1):
        src = f % n
        for b in bones:
            m = front[src][b.name] if b.name in fore else body[src][b.name]
            loc, rot, scl = m.decompose()
            if b.name in means:
                # Legs keep their full reach: pulling them toward the average pose left them half bent and
                # the whole horse crouched. Only the neck is steadied; the walk comes from timing and pace.
                if b.name not in legs:
                    rot = means[b.name].slerp(rot, 0.6)
            b.rotation_mode = 'QUATERNION'
            b.location, b.rotation_quaternion, b.scale = loc, rot, scl
        bpy.context.view_layer.update()
        rootb = bones[ROOT]
        world = arm.matrix_world @ rootb.matrix
        world.translation.z += floor - hoof_low()
        rootb.matrix = arm.matrix_world.inverted() @ world
        bpy.context.view_layer.update()
        for b in bones:
            b.keyframe_insert("location", frame=f)
            b.keyframe_insert("rotation_quaternion", frame=f)
            b.keyframe_insert("scale", frame=f)
    actions["Walk"] = walk
    after_ph = {h: phase(v, STRIDES) for h, v in reach_samples(n, n).items()}
    print("RESULT walk phases", [round(after_ph[h], 3) for h in HOOVES])


make_walk()

# Stride speeds, so Unity can play each clip at the pace of the ground under it.
speeds = {}
for nm in ("Walk", "Trot", "Gallop"):
    a = actions[nm]
    use(a)
    n = int(a.frame_range[1])
    ys, zs = [], []
    for f in range(n + 1):
        sc.frame_set(f)
        root = arm.matrix_world @ arm.pose.bones[ROOT].head
        p = arm.matrix_world @ arm.pose.bones[HOOVES[2]].head
        ys.append((p - root).y)
        zs.append(p.z)
    ys, zs = np.array(ys), np.array(zs)
    down = zs < zs.min() + 0.2 * (zs.max() - zs.min())
    v = np.gradient(ys) * sc.render.fps
    speeds[nm] = round(float(abs(np.mean(v[down]))), 2)
print("RESULT stance speeds m/s", speeds)
json.dump({"clipSpeeds": speeds}, open(os.path.join(ART, "..", "Data", "horse_akhal.json"), "w"), indent=1)

# ---------------------------------------------------------------- materials and textures
RENAME = {"Akhal_Teke_Baked_Mat": "akhal_coat", "Horse_Eye_Mat": "akhal_eye", "Horse_Hair_Mat": "akhal_hair",
          "Horse_Tongue_Mat": "akhal_mouth"}
for m in bpy.data.materials:
    if m.name in RENAME:
        m.name = RENAME[m.name]


def tex(src, dst, size, mode="RGB", quality=90):
    im = Image.open(os.path.join(SRC, "textures", src)).convert(mode)
    if im.size[0] > size:
        im = im.resize((size, size), Image.LANCZOS)
    im.save(os.path.join(TEX, dst), **({"quality": quality} if dst.endswith(".jpg") else {}))


tex("Akhal_Teke_Baked_Mat_baseColor.jpeg", "akhal_coat_diff.jpg", 2048)
tex("Akhal_Teke_Baked_Mat_normal.jpeg", "akhal_coat_nor.jpg", 2048, quality=92)
tex("Horse_Eye_Mat_baseColor.jpeg", "akhal_eye_diff.jpg", 256)
tex("Horse_Hair_Mat_baseColor.png", "akhal_hair_atlas.png", 1024, mode="RGBA")
tex("Horse_Tongue_Mat_baseColor.jpeg", "akhal_mouth_diff.jpg", 256)

mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {m["name"]: m for m in mj["materials"]}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update(kw)
    M[name] = spec


mat("akhal_coat", base="Textures/akhal_coat_diff.jpg", normal="Textures/akhal_coat_nor.jpg", smoothness=0.42)
mat("akhal_eye", base="Textures/akhal_eye_diff.jpg", smoothness=0.9)
mat("akhal_hair", base="Textures/akhal_hair_atlas.png", smoothness=0.3, cull="off", alphaClip=0.4)
mat("akhal_mouth", base="Textures/akhal_mouth_diff.jpg", smoothness=0.5)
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
                         mesh_smooth_type='FACE', use_mesh_modifiers=False, add_leaf_bones=False,
                         bake_anim=True, bake_anim_use_all_actions=True, bake_anim_use_nla_strips=False,
                         bake_anim_use_all_bones=True, bake_anim_force_startend_keying=True, bake_anim_step=1.0,
                         bake_anim_simplify_factor=0.0, path_mode='STRIP', embed_textures=False)
print("RESULT export", NAME, "tris", after, "clips", sorted(actions), "bytes", os.path.getsize(os.path.join(MODELS, NAME + ".fbx")))
