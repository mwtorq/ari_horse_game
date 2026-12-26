"""Retarget a Rocketbox clip onto a MakeHuman (MPFB game_engine) skeleton and export it as that skeleton's own clip.

  python3 -I retarget_mh.py <fixed RB clip.fbx> <a MakeHuman person .fbx (Townsfolk_*/Rider_*)> <out.fbx> [most frames]

Why: Unity's Humanoid retargeting treats each avatar's rest pose as its reference. The MakeHuman rest pose has
bent elbows (~15 degrees) and knees (~8 degrees) where the Rocketbox rest is nearly straight, so Rocketbox clips
played on MakeHuman people came out with bent-forward arms and a crouch. Here every limb bone is turned so its
direction matches the Rocketbox bone's direction on each frame (twist carried over from the Rocketbox rotation),
which gives the same joint angles on the MakeHuman skeleton. In Unity the townsfolk then play clips made on a
skeleton like their own, so the rest-pose difference cancels out.

Knees (B1589, "legs going everywhere"): a Humanoid knee is a hinge, it only bends straight back in the thigh's own
frame. Turning each bone by its direction alone left the thighs rolled some 20 degrees off that, so Unity dropped the
sideways part of every knee bend and the feet flew out up to 16 cm to the side with each step. knee_twist() rolls the
thigh about its own length until the knee bends straight back. The feet stay where the Rocketbox clip put them.
"""
import sys, bpy
from math import exp, pi, sin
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
pairs = [('Pelvis', 'pelvis', 'Spine', 'spine_01'), ('Spine', 'spine_01', 'Spine1', 'spine_02'),
         ('Spine1', 'spine_02', 'Spine2', 'spine_03'), ('Spine2', 'spine_03', 'Neck', 'neck_01'),
         ('Neck', 'neck_01', 'Head', 'head'), ('Head', 'head', None, None)]
for s in 'LR':
    t = s.lower()
    pairs += [(f'{s} Clavicle', f'clavicle_{t}', f'{s} UpperArm', f'upperarm_{t}'),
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
if most: f1 = min(f1, f0 + most - 1)
sc = bpy.context.scene
inv3 = R3T.inverted()



def thigh_turn(a, b, ac, bc):
    """World turn of a thigh since rest, aimed at the knee (what the main loop does for every bone)."""
    sa = S.pose.bones[a]
    delta = (R3S @ sa.matrix.to_3x3()) @ rest_s[a].inverted()
    want = (WS @ S.pose.bones[ac].head - WS @ sa.head).normalized()
    have = delta @ (head_rest_t(bc) - head_rest_t(b)).normalized()
    return have.rotation_difference(want).to_matrix() @ delta, want


def knee_twist(s):
    """Per frame, the roll about the thigh (radians) that makes the knee bend straight back. A nearly straight knee
    does not say which way it bends, so each frame leans on its neighbors with a clearly bent knee."""
    t = s.lower()
    th = [p for p in pairs if p[1] == f'thigh_{t}'][0]
    rt = (head_rest_t(f'calf_{t}') - head_rest_t(f'thigh_{t}')).normalized()
    rc = (head_rest_t(f'foot_{t}') - head_rest_t(f'calf_{t}')).normalized()
    raw = []
    for f in range(f0, f1 + 1):
        sc.frame_set(f)
        D, u = thigh_turn(*th)
        w = (WS @ S.pose.bones[f'{pre}{s} Foot'].head - WS @ S.pose.bones[f'{pre}{s} Calf'].head).normalized()
        # The hinge angle that gives the same knee angle, then the roll that brings the hinge plane round to it.
        best = min((abs((Matrix.Rotation(i * pi / 360, 3, 'X') @ rc).angle(rt) - w.angle(u)), i) for i in range(-10, 300))[1]
        h = D @ (Matrix.Rotation(best * pi / 360, 3, 'X') @ rc)
        p, q = h - u * h.dot(u), w - u * w.dot(u)
        if p.length < 1e-4 or q.length < 1e-4:
            raw.append((0.0, 0.0)); continue
        turn = p.angle(q) * (1 if u.dot(p.cross(q)) > 0 else -1)
        raw.append((turn, max(0.0, sin(w.angle(u)) - 0.2) ** 2))
    n = len(raw) - 1                                      # the last frame is the first again
    loop = '_Walk' in out_path or '_Run' in out_path
    out = []
    for i in range(len(raw)):
        top = low = 0.0
        for j in range(len(raw) - (1 if loop else 0)):
            d = abs(i - j)
            if loop: d = min(d % n, n - d % n)
            k = exp(-(d / 1.6) ** 2) * raw[j][1] + exp(-(d / 8.0) ** 2) * raw[j][1] * 0.02
            top += raw[j][0] * k; low += k
        out.append(top / low if low > 1e-9 else 0.0)
    print('KNEE', s, 'roll deg', ' '.join('%.0f' % (x * 180 / pi) for x in out))
    return out


twist = {f'thigh_{s.lower()}': knee_twist(s) for s in 'LR'}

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
            if b in twist: rw = Matrix.Rotation(twist[b][f - f0], 3, want) @ rw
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
