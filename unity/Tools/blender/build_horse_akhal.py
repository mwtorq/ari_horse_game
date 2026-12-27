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
        # The download's morphs hold the mouth shut and shape the face (target_0 is fully on). Clearing
        # them left the bare base mesh: a gaping mouth. Bake the mix as it stands on the first frame.
        keys = o.data.shape_keys.key_blocks
        n = len(o.data.vertices)
        base = np.empty(n * 3)
        keys[0].data.foreach_get("co", base)
        mix = base.copy()
        for kb in keys[1:]:
            co = np.empty(n * 3)
            kb.data.foreach_get("co", co)
            mix += kb.value * (co - base)
        print("RESULT face morphs baked", [(kb.name, round(kb.value, 2)) for kb in keys])
        o.shape_key_clear()
        o.data.vertices.foreach_set("co", mix)
        o.data.update()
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

HEAD_KEYS = ("head", "jaw", "lip", "nostril", "lid", "brow", "cheek", "ear", "eye", "chin", "tongue", "neck_05")


def thin(o, group, remove):
    """Removes about `remove` triangles from the part of the mesh in vertex group `group`."""
    n = tri_count(o)
    if remove <= 0:
        return
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    mod = o.modifiers.new("lighten", 'DECIMATE')
    mod.ratio = max(0.05, (n - remove) / n)
    if group:
        mod.vertex_group = group
        mod.vertex_group_factor = 1.0
    while o.modifiers[0] != mod:           # the armature modifier stays last and unapplied
        bpy.ops.object.modifier_move_up(modifier=mod.name)
    bpy.ops.object.modifier_apply(modifier=mod.name)


for o in [o for o in bpy.data.objects if o.type == 'MESH']:
    matname = o.data.materials[0].name if o.data.materials else ""
    if matname == "Akhal_Teke_Baked_Mat":
        # The head holds almost half the triangles and shows every lost one, so it is thinned gently and
        # the body takes most of the cut. (One even cut over the whole mesh crumpled the face.)
        head_groups = {g.index for g in o.vertex_groups if any(k in g.name for k in HEAD_KEYS)}
        gh, gb = o.vertex_groups.new(name="thin_head"), o.vertex_groups.new(name="thin_body")
        hv, bv = [], []
        for v in o.data.vertices:
            w = sum(g.weight for g in v.groups if g.group in head_groups)
            (hv if w > 0.5 else bv).append(v.index)
        gh.add(hv, 1.0, 'REPLACE')
        gb.add(bv, 1.0, 'REPLACE')
        n0 = tri_count(o)
        head_tris = int(n0 * len(hv) / max(1, len(hv) + len(bv)))
        thin(o, "thin_body", (n0 - head_tris) - 24000)
        thin(o, "thin_head", tri_count(o) - 24000 - 26000)
        for gname in ("thin_head", "thin_body"):
            o.vertex_groups.remove(o.vertex_groups[gname])
        print("RESULT coat triangles", n0, "->", tri_count(o), "head share before", head_tris)
    else:
        target = {"Horse_Eye_Mat": 900, "Horse_Tongue_Mat": 1500}.get(matname, 0)
        if target and tri_count(o) > target * 1.2:
            thin(o, "", tri_count(o) - target)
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


# ---------------------------------------------------------------- gaits (see gait_synth.py)
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gait_synth as gs

TOPS = ("DEF-scapula.L_59", "DEF-scapula.R_67", "DEF-femur.L_80", "DEF-femur.R_85")   # LF RF LH RH
SWAY = ("tail", "mane", "hair")
trot_stride = float(actions["Trot"].frame_range[1]) / STRIDES
gallop_stride = float(actions["Gallop"].frame_range[1]) / STRIDES

# Walk: four beats (hind, same-side fore, other hind, other fore), each hoof planted for 62% of the stride,
# a shorter reach than the trot, and the body's height and pitch solved onto the planted hooves.
actions["Walk"] = gs.synth(arm, actions["Trot"], "Walk", HOOVES, TOPS, ROOT, stride=trot_stride, frames=26,
                           offsets=[0.25, 0.75, 0.0, 0.5], duty=[0.62] * 4, gain=(1.0, 1.0), trunk=0.4, keep=SWAY)
# Canter: three beats from the four-beat gallop (the second hind lands with the first fore), shorter reach.
gallop_stance = gs.source_stance(arm, actions["Gallop"], HOOVES, stride=gallop_stride)
actions["Canter"] = gs.synth(arm, actions["Gallop"], "Canter", HOOVES, TOPS, ROOT, stride=gallop_stride, frames=15,
                             offsets=gs.canter_offsets(gallop_stance), gain=(0.85, 0.85), trunk=0.9, ground=False,
                             keep=SWAY)
actions["Jump"], jump_times = gs.make_jump(arm, actions["Gallop"], "Jump", HOOVES, ROOT, stride=gallop_stride)

# Ground speed each clip really covers, so Unity plays it at the pace of the ground under it.
speeds = {
    "Walk": gs.measure(arm, actions["Walk"], HOOVES),
    "Trot": gs.measure(arm, actions["Trot"], HOOVES, strides=STRIDES),
    "Canter": gs.measure(arm, actions["Canter"], HOOVES),
    "Gallop": gs.measure(arm, actions["Gallop"], HOOVES, strides=STRIDES),
}
speeds = {k: round(v, 2) for k, v in speeds.items()}
print("RESULT stance speeds m/s", speeds)
json.dump({"clipSpeeds": speeds,
           "jump": {"clip": "Jump", "start": 0.0, "takeoff": jump_times[0], "air": jump_times[1],
                    "length": jump_times[2], "speed": speeds["Gallop"]},
           "gaits": [0, 1.6, 3.5, 5.2, 8.8]},
          open(os.path.join(ART, "..", "Data", "horse_akhal.json"), "w"), indent=1)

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
# After this script, run soften_coat.py (see its header): it fades the painted-in rib streaks from
# akhal_coat_diff.jpg, starting from the download's texture.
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


# The download's normal map carves every rib and muscle; at full strength with a glossy coat the horse
# read as starved. Half strength and a duller coat keep the shape without the gaunt look.
mat("akhal_coat", base="Textures/akhal_coat_diff.jpg", normal="Textures/akhal_coat_nor.jpg", smoothness=0.18, normalScale=0.5)
mat("akhal_eye", base="Textures/akhal_eye_diff.jpg", smoothness=0.9)
mat("akhal_hair", base="Textures/akhal_hair_atlas.png", smoothness=0.12, cull="off", alphaClip=0.4)
mat("akhal_mouth", base="Textures/akhal_mouth_diff.jpg", smoothness=0.5)
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)

# ---------------------------------------------------------------- saddle
def add_saddle():
    """The Akhal-Teke download is bareback. This refits the paint horse's saddle (same CC BY 4.0 credit as
    PaintHorse.fbx, which must be built first) to this horse's back and binds it to the spine under it."""
    paint = os.path.join(MODELS, "PaintHorse.fbx")
    if not os.path.exists(paint):
        print("RESULT saddle skipped: build PaintHorse.fbx first")
        return
    objs0, acts0, arms0 = set(bpy.data.objects), set(bpy.data.actions), set(bpy.data.armatures)
    bpy.ops.import_scene.fbx(filepath=paint)
    new = [o for o in bpy.data.objects if o not in objs0]
    for act in [x for x in bpy.data.actions if x not in acts0]:
        bpy.data.actions.remove(act)
    def has(o, prefix):
        return o.type == 'MESH' and any(m and m.name.startswith(prefix) for m in o.data.materials)

    def world_points(o):
        return np.array([list(o.matrix_world @ v.co) for v in o.data.vertices])

    tack_obs = [o for o in new if has(o, "horse_tack")]
    coat_obs = [o for o in new if has(o, "horse_coat")]
    if not tack_obs or not coat_obs:
        print("RESULT saddle skipped: no tack or coat mesh in PaintHorse.fbx")
        return
    src = max(tack_obs, key=lambda o: world_points(o)[:, 1].mean())     # the saddle, not the bridle (head is -Y)
    paint_body = world_points(coat_obs[0])
    mw = src.matrix_world.copy()

    def profile(points, yc):
        """Top of the back, half width of the barrel and belly height at the cross-section y = yc."""
        sl = points[np.abs(points[:, 1] - yc) < 0.12]
        top = sl[np.abs(sl[:, 0]) < 0.08][:, 2].max()
        body = sl[sl[:, 2] > 0.75]
        belly = body[np.abs(body[:, 0]) < 0.1][:, 2].min()
        half = np.abs(body[np.abs(body[:, 2] - (top - 0.4)) < 0.08][:, 0]).max()
        return top, half, belly

    bm = bmesh.new()
    bm.from_mesh(src.data)
    me = bpy.data.meshes.new("AkhalSaddle")
    bm.to_mesh(me)
    bm.free()
    sad = np.array([list(mw @ v.co) for v in me.vertices])
    yc_p = float((sad[:, 1].min() + sad[:, 1].max()) / 2.0)
    top_p, half_p, belly_p = profile(paint_body, yc_p)

    arm.data.pose_position = 'REST'
    bpy.context.view_layer.update()
    coat_ob = max((o for o in bpy.data.objects if o.type == 'MESH' and o not in new), key=lambda o: len(o.data.vertices))
    body = np.array([list(coat_ob.matrix_world @ v.co) for v in coat_ob.data.vertices])
    print("RESULT saddle fits", coat_ob.name, body.shape)
    # Same place between the fore and hind hooves as on the paint horse.
    shoes = [o for o in new if has(o, "horse_shoe")]
    mid_p = float(world_points(shoes[0])[:, 1].mean()) if shoes else 0.035
    hoof_y = [(arm.matrix_world @ arm.data.bones[h].head_local).y for h in HOOVES]
    yc_a = float(np.mean(hoof_y)) + (yc_p - mid_p)
    top_a, half_a, belly_a = profile(body, yc_a)
    sx = half_a / half_p
    sz = (top_a - belly_a) / (top_p - belly_p)
    fit = sad.copy()
    fit[:, 0] = sad[:, 0] * sx
    fit[:, 1] = sad[:, 1] - yc_p + yc_a
    fit[:, 2] = top_a + (sad[:, 2] - top_p) * np.where(sad[:, 2] < top_p, sz, 1.0) - 0.015
    for v, co in zip(me.vertices, fit):
        v.co = co
    tack = [m for m in src.data.materials if m and m.name.startswith("horse_tack")][0]
    tack.name = "horse_tack"
    me.materials.clear()
    me.materials.append(tack)
    for poly in me.polygons:
        poly.material_index = 0
        poly.use_smooth = True
    ob = bpy.data.objects.new("AkhalSaddle", me)
    sc.collection.objects.link(ob)
    spine = [b for b in arm.data.bones if "spine" in b.name]
    centre = np.array([0.0, yc_a, top_a])
    bone = min(spine, key=lambda b: np.linalg.norm(np.array(arm.matrix_world @ ((b.head_local + b.tail_local) / 2.0)) - centre))
    grp = ob.vertex_groups.new(name=bone.name)
    grp.add(list(range(len(me.vertices))), 1.0, 'REPLACE')
    ob.parent = arm
    # no parent inverse here: the saddle fit below was tuned with the armature scale applied
    mod = ob.modifiers.new("Armature", 'ARMATURE')
    mod.object = arm
    # Bridle: the paint horse's headstall carried onto this head by landmarks (poll, eyes, muzzle tip) and
    # bound to the head bone.
    try:
        import tack_fit
        p_arm = [o for o in new if o.type == 'ARMATURE'][0]
        p_arm.data.pose_position = 'REST'
        bpy.context.view_layer.update()

        def joint(a, key):
            b = [x for x in a.data.bones if key in x.name][0]
            return np.array(a.matrix_world @ b.head_local)

        bridle_src = min(tack_obs, key=lambda o: world_points(o)[:, 1].mean())
        if bridle_src is src:
            raise RuntimeError("no separate bridle mesh")
        p_frame = tack_fit.head_frame(world_points(coat_obs[0]), np.vstack([world_points(o) for o in new if has(o, "horse_eye")]),
                                      (joint(p_arm, "L_Ear_00") + joint(p_arm, "R_Ear_00")) / 2.0,
                                      (joint(p_arm, "L_Nose") + joint(p_arm, "R_Nose")) / 2.0)
        mine = [o for o in bpy.data.objects if o.type == 'MESH' and o not in new and o is not ob]
        eyes = np.vstack([world_points(o) for o in mine if any(m and "eye" in m.name.lower() for m in o.data.materials)])
        mouth = [o for o in mine if any(m and "mouth" in m.name.lower() for m in o.data.materials)][0]
        a_frame = tack_fit.head_frame(body, eyes, (joint(arm, "ear_01.L") + joint(arm, "ear_01.R")) / 2.0,
                                      world_points(mouth).mean(axis=0))
        bme = bridle_src.data.copy()
        bme.name = "AkhalBridle"
        carried = tack_fit.carry(world_points(bridle_src), p_frame, a_frame)
        for v, co in zip(bme.vertices, carried):
            v.co = co
        bme.materials.clear()
        bme.materials.append(tack)
        for poly in bme.polygons:
            poly.material_index = 0
            poly.use_smooth = True
        bob = bpy.data.objects.new("AkhalBridle", bme)
        sc.collection.objects.link(bob)
        # Each bridle vertex moves with the skin under it: weights copied from the nearest coat vertex
        # (the skull is not one bone on this rig, so one rigid bone left the straps floating off the face).
        from mathutils import kdtree
        tree = kdtree.KDTree(len(coat_ob.data.vertices))
        for i, co in enumerate(body):
            tree.insert(co, i)
        tree.balance()
        names = {g.index: g.name for g in coat_ob.vertex_groups}
        groups = {}
        for vi, co in enumerate(carried):
            _, near, _ = tree.find(co)
            for g in coat_ob.data.vertices[near].groups:
                if g.weight > 0.01:
                    nm = names[g.group]
                    if nm not in groups:
                        groups[nm] = bob.vertex_groups.new(name=nm)
                    groups[nm].add([vi], g.weight, 'REPLACE')
        head_bone = max(groups, key=lambda nm: sum(1 for v in bme.vertices for g in v.groups if bob.vertex_groups[g.group].name == nm))
        class _B: name = head_bone
        head_bone = _B
        bob.parent = arm
        bob.matrix_parent_inverse = arm.matrix_world.inverted()
        bmod = bob.modifiers.new("Armature", 'ARMATURE')
        bmod.object = arm
        print("RESULT bridle", len(bme.polygons), "faces on", head_bone.name, "head length %.2f -> %.2f width %.2f -> %.2f" %
              (p_frame["length"], a_frame["length"], p_frame["width"], a_frame["width"]))
    except Exception as e:
        print("RESULT bridle skipped:", e)
    for o in new:
        bpy.data.objects.remove(o, do_unlink=True)
    for a2 in [x for x in bpy.data.armatures if x not in arms0]:
        bpy.data.armatures.remove(a2)
    arm.data.pose_position = 'POSE'
    bpy.context.view_layer.update()
    print("RESULT saddle", len(me.polygons), "faces on", bone.name, "centre y %.2f" % yc_a, "back top %.2f" % top_a,
          "seat top %.2f" % float(fit[np.abs(fit[:, 0]) < 0.06][:, 2].max()), "scale x %.2f z %.2f" % (sx, sz))


add_saddle()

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
print("RESULT export", NAME, "tris", sum(tri_count(o) for o in bpy.data.objects if o.type == 'MESH'), "clips", sorted(actions), "bytes", os.path.getsize(os.path.join(MODELS, NAME + ".fbx")))
