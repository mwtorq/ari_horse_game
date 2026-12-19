"""Exports the tacked Sleipner horse (Idle + Walk) as FBX for Unity.

Input is the shared-store Blender working file produced by horse-rider-assets/scripts/convert.py
(horse + skinned tack + rider). That file applied the armature's 48.92x object scale to the rest
pose without rescaling the clips' location keys, so they are rescaled here; joint positions then
match the original GLB exactly (checked at frames 0/12/24 of Walk).

Run: blender -b <_work.blend> --python build_horse.py -- <unity_art_dir>
"""
import bpy, os, sys

ART = sys.argv[sys.argv.index("--") + 1]
os.makedirs(os.path.join(ART, "Models"), exist_ok=True)
BIND_SCALE = 48.92374
KEEP = ("Idle_AnimalArmature", "Walk_AnimalArmature")

arm = bpy.data.objects["AnimalArmature"]
for o in list(bpy.data.objects):
    if o != arm and o.parent != arm:
        bpy.data.objects.remove(o, do_unlink=True)
for ac in list(bpy.data.actions):
    if ac.name not in KEEP:
        bpy.data.actions.remove(ac)
        continue
    for fc in ac.fcurves:
        if fc.data_path.endswith(".location"):
            for kp in fc.keyframe_points:
                kp.co[1] *= BIND_SCALE
                kp.handle_left[1] *= BIND_SCALE
                kp.handle_right[1] *= BIND_SCALE
    ac.name = ac.name.replace("_AnimalArmature", "")
    ac.use_fake_user = True

arm.animation_data_create()
arm.animation_data.action = bpy.data.actions["Idle"]
bpy.ops.object.select_all(action='DESELECT')
objs = [arm] + [o for o in bpy.data.objects if o.parent == arm]
for o in objs:
    o.select_set(True)
bpy.context.view_layer.objects.active = arm
bpy.ops.export_scene.fbx(
    filepath=os.path.join(ART, "Models", "SleipnerHorse.fbx"), use_selection=True,
    object_types={'ARMATURE', 'MESH'}, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=False,
    add_leaf_bones=False, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False,
    bake_anim=True, bake_anim_use_all_actions=True, bake_anim_use_nla_strips=False,
    bake_anim_force_startend_keying=True, bake_anim_simplify_factor=0.0, bake_anim_step=1.0)
mats = sorted({m.name for o in objs if o.type == 'MESH' for m in o.data.materials})
tris = 0
for o in objs:
    if o.type == 'MESH':
        o.data.calc_loop_triangles()
        tris += len(o.data.loop_triangles)
print("RESULT horse fbx materials", mats, "tris", tris, "actions", [a.name for a in bpy.data.actions])
