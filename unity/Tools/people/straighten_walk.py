"""A walk clip with straighter standing legs (B2325). The women's usual walk kept the knee that carries them bent 25 to 33 degrees
to the end of each step, about twice what people do, so they crept along.

While a foot is down the hips rise by up to MOST, as far as the legs on the ground let them, and both legs are bent again so
that every foot stays where it was at every moment: no sliding, same step, same speed. The first frame, the rest pose that Unity
makes the clip's avatar from (rest_first.py), stays as it is.

    python3 -I unity/Tools/people/straighten_walk.py <in.fbx> <out.fbx>          (they may be the same file; run it once)
"""
import math
import sys
import bpy
import numpy as np
from mathutils import Matrix, Vector

MOST, KEEP, LEAST = 0.022, 0.42, math.radians(7)      # m; share of the bend that stays; no standing knee straighter than this
DOWN = 0.135                                         # an ankle lower than this (m) is that of a foot on the ground

src, out = sys.argv[1:3]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=src)
rig = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
rig.name = 'Rider'
sc = bpy.context.scene
first, last = (round(f) for f in rig.animation_data.action.frame_range)
bone = lambda end: next(b for b in rig.pose.bones if b.name.endswith(end))
hips, legs = bone('Pelvis'), [[bone(s + n) for n in (' Thigh', ' Calf', ' Foot')] for s in 'LR']
W = rig.matrix_world.copy()
at = lambda b: W @ b.head


def knee(leg):
    a, b, c = (at(x) for x in leg)
    return math.pi - (a - b).angle(c - b)


def span(leg, bend):
    """Hip to ankle with the knee bent by so much."""
    a, b, c = (at(x) for x in leg)
    p, q = (b - a).length, (c - b).length
    return math.sqrt(p * p + q * q + 2 * p * q * math.cos(bend))


def room(leg, keep=KEEP):
    """How far the hips may rise for this leg (m): to the bend it should have, its foot staying where it is."""
    bend = knee(leg)
    want = max(LEAST, bend * keep)
    if want >= bend: return 0.0
    d = at(leg[0]) - at(leg[2])
    flat = d.x * d.x + d.y * d.y
    return max(0.0, math.sqrt(max(span(leg, want) ** 2 - flat, 0)) - d.z)


poses, rise, most, bends = [], [], [], []
for f in range(first, last + 1):
    sc.frame_set(f)
    poses.append({b.name: b.matrix_basis.copy() for b in rig.pose.bones})
    if f == first: continue
    down = [leg for leg in legs if at(leg[2]).z < DOWN] or [min(legs, key=lambda q: at(q[2]).z)]
    rise.append(min(MOST, min(room(q) for q in down)))
    most.append(min(room(q, 0) for q in legs))             # no leg, on the ground or not, is ever pulled straight
    bends.append([math.degrees(knee(q)) for q in legs])
raw = np.array(rise)
# The clip repeats: smooth round its end, never above what the legs allow.
n = len(raw) - 1 if (poses[1][hips.name].translation - poses[-1][hips.name].translation).length < 0.02 else len(raw)
k = np.exp(-0.5 * (np.arange(-6, 7) / 2.2) ** 2); k /= k.sum()
low = np.array([min(raw[(i + j) % n] for j in (-1, 0, 1)) for i in range(n)])
soft = np.array([sum(k[j + 6] * low[(i + j) % n] for j in range(-6, 7)) for i in range(n)])
rise = np.minimum(soft, np.array(most[:n]))
rise = np.append(rise, rise[0]) if n < len(raw) else rise

inv = W.inverted()


def turn(b, m3):
    """Turns a bone about its own head, in the world."""
    h = at(b)
    b.matrix = inv @ Matrix.Translation(h) @ m3.to_4x4() @ Matrix.Translation(-h) @ W @ b.matrix
    bpy.context.view_layer.update()


rig.animation_data_clear()
for o in [o for o in bpy.data.objects if o != rig]: bpy.data.objects.remove(o, do_unlink=True)
rig.matrix_world = W
after = []
for i, pose in enumerate(poses):
    for b in rig.pose.bones:
        b.rotation_mode = 'QUATERNION'
        b.matrix_basis = pose[b.name]
    bpy.context.view_layer.update()
    if i:
        feet = [(W @ leg[2].matrix).copy() for leg in legs]
        knees = [at(leg[1]) - (at(leg[0]) + at(leg[2])) / 2 for leg in legs]
        hips.matrix = inv @ Matrix.Translation((0, 0, float(rise[i - 1]))) @ W @ hips.matrix
        bpy.context.view_layer.update()
        for (up, low_, foot), was, pole in zip(legs, feet, knees):
            s, e = at(up), was.translation
            a, c = (at(low_) - s).length, (at(foot) - at(low_)).length
            d = min(a + c - 1e-4, (e - s).length); r = (e - s).normalized()
            x = (a * a + d * d - c * c) / (2 * d)
            side = (pole - r * pole.dot(r)).normalized()
            mid = s + r * x + side * math.sqrt(max(a * a - x * x, 0))
            turn(up, (at(low_) - s).rotation_difference(mid - s).to_matrix())
            turn(low_, (at(foot) - at(low_)).rotation_difference(s + r * d - at(low_)).to_matrix())
            turn(foot, was.to_3x3() @ (W @ foot.matrix).to_3x3().inverted())
            assert (at(foot) - was.translation).length < 0.001, 'a foot moved'
        after.append([math.degrees(knee(q)) for q in legs])
    for b in rig.pose.bones:
        b.keyframe_insert('location', frame=i); b.keyframe_insert('rotation_quaternion', frame=i)
rig.animation_data.action.name = 'Take'
sc.frame_start, sc.frame_end = 0, len(poses) - 1
sc.frame_set(0)
bpy.ops.export_scene.fbx(filepath=out, object_types={'ARMATURE'}, add_leaf_bones=False, bake_anim=True,
                         bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0,
                         use_armature_deform_only=False)
for i in range(0, len(after), 2): print(i, 'rise %.1f cm' % (rise[i] * 100), 'knees', [round(v) for v in bends[i]], '->', [round(v) for v in after[i]])
print('RESULT', out, len(poses) - 1, 'poses')
