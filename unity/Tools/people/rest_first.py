"""A copy of a clip that starts with one frame of the rest pose (B1589, B1623; the townsfolk's and the crowd's clips B1641).

Unity builds a clip file's avatar from the first frame there is. With a leg in mid-step there, the feet, shins and arms came out
turned. PeopleImportRules starts every clip in Art/Animations after that frame. A file that already has it stays as it is.

    python3 -I unity/Tools/people/rest_first.py <in.fbx> <out.fbx>          (they may be the same file)
"""
import shutil
import sys
import bpy

src, out = sys.argv[1:3]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=src)
rig = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
rig.name = 'Rider'
sc = bpy.context.scene
first, last = (round(f) for f in rig.animation_data.action.frame_range)
sc.frame_set(first)
if all(abs(b.matrix_basis.to_quaternion().w) > 0.99999 for b in rig.pose.bones):
    if src != out: shutil.copyfile(src, out)
    print('RESULT', out, 'had the rest pose already')
    sys.exit()
# every pose as it is, one frame later than the rest pose
poses = []
for f in range(first, last + 1):
    sc.frame_set(f)
    poses.append((rig.matrix_world.copy(), {b.name: b.matrix_basis.copy() for b in rig.pose.bones}))
rig.animation_data_clear()
for o in [o for o in bpy.data.objects if o != rig]: bpy.data.objects.remove(o, do_unlink=True)
rig.matrix_world = poses[0][0]
moved = max((m.translation - poses[0][0].translation).length for m, _ in poses)
assert moved < 1e-3, f'the rig itself moves by {moved:.3f} m'
for i, pose in enumerate([None] + [p for _, p in poses]):
    for b in rig.pose.bones:
        b.rotation_mode = 'QUATERNION'
        loc, rot, _ = pose[b.name].decompose() if pose else ((0, 0, 0), (1, 0, 0, 0), None)
        b.location = loc; b.rotation_quaternion = rot
        b.keyframe_insert('location', frame=i); b.keyframe_insert('rotation_quaternion', frame=i)
rig.animation_data.action.name = 'Take'
sc.frame_start, sc.frame_end = 0, len(poses)
sc.frame_set(0)
bpy.ops.export_scene.fbx(filepath=out, object_types={'ARMATURE'}, add_leaf_bones=False, bake_anim=True,
                         bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0,
                         use_armature_deform_only=False)
print('RESULT', out, len(poses), 'poses at', sc.render.fps)
