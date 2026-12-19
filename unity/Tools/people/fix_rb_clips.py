"""Give the Rocketbox clip files a real rest pose, so Unity's Humanoid retargeting reads them correctly.

  python3 -I fix_rb_clips.py <clip.fbx from Rocketbox> <RB model.fbx with the same Bip01 skeleton> <out.fbx>

Rocketbox ships its clips as skeleton-only FBX whose bone defaults are the clip's first frame (the walk file's
"rest" is mid-stride: knees bent 25-45 degrees, arms hanging). Unity builds the clip's Humanoid avatar from those
defaults, so every frame is retargeted relative to a mid-stride pose and the people walk with odd arm and leg
motions. This script plays the clip on the skeleton of a Rocketbox model (whose bind pose is a normal A-pose),
copying each bone's world rotation per frame and keeping the model's own bone offsets, and exports that skeleton
with the animation baked. The pelvis path is scaled by the hip-height ratio. Meshes are not exported.
"""
import sys, bpy
from mathutils import Matrix

clip_path, model_path, out_path = sys.argv[sys.argv.index('--') + 1:][:3]
bpy.ops.wm.read_factory_settings(use_empty=True)


def imp(path):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=path)
    new = [o for o in bpy.data.objects if o not in before]
    return [o for o in new if o.type == 'ARMATURE'][0], new


src, _ = imp(clip_path)
dst, dst_objs = imp(model_path)
act = src.animation_data.action
f0, f1 = int(act.frame_range[0]), int(act.frame_range[1])
scene = bpy.context.scene
scene.frame_start, scene.frame_end = f0, f1
for o in dst_objs:   # drop the model's own animation and meshes
    if o.animation_data: o.animation_data_clear()
    if o.type != 'ARMATURE' and o.type != 'EMPTY':
        bpy.data.objects.remove(o, do_unlink=True)

root = next(b for b in dst.data.bones if b.name.endswith('Pelvis'))
names = [b.name for b in dst.data.bones if b.name in src.pose.bones]
depth = lambda b: 0 if b.parent is None else 1 + depth(b.parent)
levels = {}
for n in names: levels.setdefault(depth(dst.data.bones[n]), []).append(n)
pel_src = (src.matrix_world @ src.data.bones[root.name].head_local).z
pel_dst = (dst.matrix_world @ dst.data.bones[root.name].head_local).z
ratio = pel_dst / pel_src
print('hip height clip %.3f model %.3f ratio %.3f' % (pel_src, pel_dst, ratio))
inv_dst = dst.matrix_world.inverted()
for pb in dst.pose.bones: pb.rotation_mode = 'QUATERNION'

for f in range(f0, f1 + 1):
    scene.frame_set(f)
    for d in sorted(levels):
        for n in levels[d]:
            pb = dst.pose.bones[n]
            want = inv_dst @ src.matrix_world @ src.pose.bones[n].matrix          # armature space of dst
            if pb.parent is None or n == root.name or dst.data.bones[n].parent is None:
                loc = want.to_translation()
                if n == root.name:   # scale the hip path to the model's size around the clip's own origin
                    loc = inv_dst @ ((src.matrix_world @ src.pose.bones[n].head) * ratio)
                m = Matrix.LocRotScale(loc, want.to_quaternion(), None)
                pb.matrix_basis = dst.convert_space(pose_bone=pb, matrix=m, from_space='POSE', to_space='LOCAL')
            else:
                m = Matrix.LocRotScale(pb.matrix.to_translation(), want.to_quaternion(), None)
                basis = dst.convert_space(pose_bone=pb, matrix=m, from_space='POSE', to_space='LOCAL')
                pb.rotation_quaternion = basis.to_quaternion()
                pb.location = (0, 0, 0)
            pb.keyframe_insert('rotation_quaternion', frame=f)
            pb.keyframe_insert('location', frame=f)
        bpy.context.view_layer.update()

bpy.data.objects.remove(src, do_unlink=True)
for o in list(bpy.data.objects):
    if o is not dst and o.type == 'ARMATURE': bpy.data.objects.remove(o, do_unlink=True)
dst.animation_data.action.name = 'Take'
# The FBX exporter writes bone defaults from the pose on the current frame, so key the rest pose one frame
# before the clip, stand on it while exporting, and bake only the clip's own frames.
for pb in dst.pose.bones:
    pb.rotation_quaternion = (1, 0, 0, 0); pb.location = (0, 0, 0)
    pb.keyframe_insert('rotation_quaternion', frame=f0 - 1); pb.keyframe_insert('location', frame=f0 - 1)
scene.frame_start, scene.frame_end = f0, f1
scene.frame_set(f0 - 1)
bpy.ops.export_scene.fbx(filepath=out_path, use_selection=False, object_types={'ARMATURE', 'EMPTY'},
                         add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False,
                         bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0, use_armature_deform_only=False)
print('RESULT', out_path, f1 - f0 + 1, 'frames')
