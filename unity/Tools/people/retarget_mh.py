"""Retarget a Rocketbox clip onto a MakeHuman (MPFB game_engine) skeleton and export it as that skeleton's own clip.

  python3 -I retarget_mh.py <fixed RB clip.fbx> <a MakeHuman person .fbx (Townsfolk_*/Rider_*)> <out.fbx> [most frames]

Why: Unity's Humanoid retargeting treats each avatar's rest pose as its reference. The MakeHuman rest pose has
bent elbows (~15 degrees) and knees (~8 degrees) where the Rocketbox rest is nearly straight, so Rocketbox clips
played on MakeHuman people came out with bent-forward arms and a crouch. Here every limb bone is turned so its
direction matches the Rocketbox bone's direction on each frame (twist carried over from the Rocketbox rotation),
which gives the same joint angles on the MakeHuman skeleton. In Unity the townsfolk then play clips made on a
skeleton like their own, so the rest-pose difference cancels out.
"""
import sys, bpy
from mathutils import Matrix, Vector

args = sys.argv[sys.argv.index('--') + 1:]
clip_path, model_path, out_path = args[:3]
most = int(args[3]) if len(args) > 3 else 0      # keep only the first frames of a long clip (the seated idle)
bpy.ops.wm.read_factory_settings(use_empty=True)


def imp(path):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=path)
    new = [o for o in bpy.data.objects if o not in before]
    return [o for o in new if o.type == 'ARMATURE'][0], new


S, _ = imp(clip_path)
T, tobjs = imp(model_path)
for o in tobjs:
    if o.animation_data: o.animation_data_clear()
    if o.type not in ('ARMATURE', 'EMPTY'): bpy.data.objects.remove(o, do_unlink=True)

pre = 'Bip01 ' if 'Bip01 Pelvis' in S.pose.bones else 'Bip02 '
# The trunk and head turn by as much as the Rocketbox ones do. Their joints lie elsewhere in the body (the MakeHuman spine starts
# behind and below), so aimed joint to joint like the limbs, people stood with a hollow back and the belly pushed forward (B1641).
pairs = [('Pelvis', 'pelvis', None, None), ('Spine', 'spine_01', None, None), ('Spine1', 'spine_02', None, None),
         ('Spine2', 'spine_03', None, None), ('Neck', 'neck_01', None, None), ('Head', 'head', None, None)]
for s in 'LR':
    t = s.lower()
    pairs += [(f'{s} Clavicle', f'clavicle_{t}', None, None),
              (f'{s} UpperArm', f'upperarm_{t}', f'{s} Forearm', f'lowerarm_{t}'),
              (f'{s} Forearm', f'lowerarm_{t}', f'{s} Hand', f'hand_{t}'),
              (f'{s} Hand', f'hand_{t}', f'{s} Finger2', f'middle_01_{t}'),   # wrist aimed at the middle knuckle
              (f'{s} Thigh', f'thigh_{t}', f'{s} Calf', f'calf_{t}'),
              (f'{s} Calf', f'calf_{t}', f'{s} Foot', f'foot_{t}'),
              (f'{s} Foot', f'foot_{t}', f'{s} Toe0', f'ball_{t}'),
              (f'{s} Toe0', f'ball_{t}', None, None)]
    # Fingers: Rocketbox Finger0..4 (thumb, index, middle, ring, pinky), three joints each. Without these the
    # MakeHuman hands kept their flat rest pose while the wrists moved, which read as stiff, odd hand motions.
    for k, f in enumerate(('thumb', 'index', 'middle', 'ring', 'pinky')):
        j = [f'{s} Finger{k}', f'{s} Finger{k}1', f'{s} Finger{k}2']
        m = [f'{f}_01_{t}', f'{f}_02_{t}', f'{f}_03_{t}']
        pairs += [(j[0], m[0], j[1], m[1]), (j[1], m[1], j[2], m[2]), (j[2], m[2], None, None)]
pairs = [(pre + a, b, pre + ac if ac else None, bc) for a, b, ac, bc in pairs
         if pre + a in S.pose.bones and b in T.pose.bones]
depth = lambda b: 0 if b.parent is None else 1 + depth(b.parent)
pairs.sort(key=lambda p: depth(T.data.bones[p[1]]))

WS, WT = S.matrix_world, T.matrix_world
R3S, R3T = WS.to_3x3().normalized(), WT.to_3x3().normalized()
rest_s = {a: R3S @ S.data.bones[a].matrix_local.to_3x3() for a, *_ in pairs}
rest_t = {b: R3T @ T.data.bones[b].matrix_local.to_3x3() for _, b, *_ in pairs}
head_rest_t = lambda n: WT @ T.data.bones[n].head_local
hip_s = (WS @ S.data.bones[pre + 'Pelvis'].head_local)
hip_t = head_rest_t('pelvis')
k = hip_t.z / hip_s.z
for pb in T.pose.bones: pb.rotation_mode = 'QUATERNION'
act = S.animation_data.action
f0, f1 = int(act.frame_range[0]), int(act.frame_range[1])
sc = bpy.context.scene
sc.frame_set(f0)
if all(abs(b.matrix_basis.to_quaternion().w) > 0.99999 for b in S.pose.bones): f0 += 1     # the rest pose rest_first.py put in front
if most: f1 = min(f1, f0 + most - 1)
inv3 = R3T.inverted()

for f in range(f0, f1 + 1):
    sc.frame_set(f)
    for a, b, ac, bc in pairs:
        sa = S.pose.bones[a]
        delta = (R3S @ sa.matrix.to_3x3()) @ rest_s[a].inverted()           # world rotation since rest
        rw = delta @ rest_t[b]
        if ac and bc:
            want = (WS @ S.pose.bones[ac].head - WS @ sa.head).normalized()
            have = delta @ (head_rest_t(bc) - head_rest_t(b)).normalized()
            rw = have.rotation_difference(want).to_matrix() @ rw
        pb = T.pose.bones[b]
        loc = pb.matrix.to_translation()
        if b == 'pelvis':
            p = WS @ sa.head
            loc = WT.inverted() @ Vector((hip_t.x + (p.x - hip_s.x) * k, hip_t.y + (p.y - hip_s.y) * k, hip_t.z + (p.z - hip_s.z) * k))
        m = Matrix.LocRotScale(loc, (inv3 @ rw).to_quaternion(), None)
        basis = T.convert_space(pose_bone=pb, matrix=m, from_space='POSE', to_space='LOCAL')
        pb.rotation_quaternion = basis.to_quaternion()
        pb.location = basis.to_translation() if b == 'pelvis' else Vector()
        pb.keyframe_insert('rotation_quaternion', frame=f)
        pb.keyframe_insert('location', frame=f)
        bpy.context.view_layer.update()

bpy.data.objects.remove(S, do_unlink=True)
T.animation_data.action.name = 'Take'
for pb in T.pose.bones:   # rest pose one frame early: the exporter writes bone defaults from the current frame
    pb.rotation_quaternion = (1, 0, 0, 0); pb.location = (0, 0, 0)
    pb.keyframe_insert('rotation_quaternion', frame=f0 - 1); pb.keyframe_insert('location', frame=f0 - 1)
sc.frame_start, sc.frame_end = f0, f1
sc.frame_set(f0 - 1)
bpy.ops.export_scene.fbx(filepath=out_path, object_types={'ARMATURE', 'EMPTY'}, add_leaf_bones=False,
                         bake_anim=True, bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False,
                         bake_anim_simplify_factor=0.0, use_armature_deform_only=False)
print('RESULT', out_path, f1 - f0 + 1, 'frames, hip scale %.3f' % k, 'fps', sc.render.fps)
