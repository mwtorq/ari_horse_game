"""A jog or a run for the MakeHuman people from a recording of a real person running (B1623).

  python3 -I mocap_run.py <recording.bvh> <the player, Rider_F.fbx or Rider_M.fbx: other legs than theirs slide> <that person's MH_?_Walk.fbx> <out.fbx> \
      <start: which recorded frame the cycle begins at, -1 to find the best> <speed over the ground, m/s> <steps a minute>

Recordings: Carnegie Mellon University Graphics Lab Motion Capture Database (free to use, also in products), as the BVH
files of github.com/una-dinosauria/cmu-mocap. Used: 09_10 and 35_26 (jogs), 78_12 (run).

One whole cycle is cut out, its ends are made to meet, and every bone is turned to match the recorded one. A faster runner
does not move the legs faster all through: the foot is on the ground for a shorter time and the flight is longer. So while
a foot is down time runs at the rate that keeps it still on the ground at the wanted speed, and the flight fills the rest
of the step.

Stored like the other clips: played at five quarters of the stored rate it is in real time (WalkFigure).
"""
import sys, math, bpy
import numpy as np
from mathutils import Matrix, Quaternion, Vector

a = [x for x in sys.argv[1:] if x != '--']
bvh, model, walk, out = a[:4]
start, speed, steps = int(a[4]), float(a[5]), float(a[6])
wide = {'l': 0.0, 'r': 0.0}          # degrees each leg is turned out, so the feet do not cross (worked out below)
UNIT = 0.056444                      # these BVH files' unit in meters
RATE = 60                            # poses a second


# ---- the recording
def read(path):
    L = open(path).read().split('\n'); J, st, i, cur = [], [], 0, -1
    while 'MOTION' not in L[i]:
        w = L[i].split()
        if w and w[0] in ('ROOT', 'JOINT'):
            J.append(dict(n=w[1], p=st[-1] if st else -1, c=[])); cur = len(J) - 1
        elif w and w[0] == 'End': cur = -9
        elif w and w[0] == '{': st.append(cur)
        elif w and w[0] == '}': st.pop()
        elif w and w[0] == 'OFFSET' and st[-1] != -9: J[st[-1]]['o'] = Vector(map(float, w[1:4]))
        elif w and w[0] == 'CHANNELS': J[st[-1]]['c'] = w[2:]
        i += 1
    dt = float(L[i + 2].split()[2])
    return J, dt, [list(map(float, x.split())) for x in L[i + 4:] if x.strip()]     # the first frame is a T pose


UP = Matrix(((1, 0, 0), (0, 0, -1), (0, 1, 0)))     # Y up to Z up; the rest pose then faces -Y like the people


def pose(J, row):
    pos, rot, k = [], [], 0
    for j in J:
        q, t = Matrix.Identity(3), j['o'].copy()
        for c in j['c']:
            if c.endswith('position'): t['XYZ'.index(c[0])] += row[k]
            else: q = q @ Matrix.Rotation(math.radians(row[k]), 3, c[0])
            k += 1
        if j['p'] < 0: rot.append(q); pos.append(t)
        else: rot.append(rot[j['p']] @ q); pos.append(pos[j['p']] + rot[j['p']] @ t)
    return ({j['n']: UP @ pos[i] * UNIT for i, j in enumerate(J)}, {j['n']: UP @ rot[i] @ UP.transposed() for i, j in enumerate(J)})


J, dt, rows = read(bvh)
F = [pose(J, r) for r in rows]
rest = pose(J, [0.0] * sum(len(j['c']) for j in J))
mid = lambda p: (p['LeftUpLeg'] + p['RightUpLeg']) / 2
way = mid(F[-1][0]) - mid(F[0][0]); way.z = 0
turn = way.normalized().rotation_difference(Vector((0, -1, 0))).to_matrix()
if way.normalized().y > 0.999: turn = Matrix.Rotation(math.pi, 3, 'Z')
F = [({n: turn @ v for n, v in p.items()}, {n: turn @ m for n, m in r.items()}) for p, r in F]


def swing(p, s, a='UpLeg', b='Leg'):
    d = p[s + b] - p[s + a]
    return math.atan2(-d.y, -d.z)


gap = [swing(p, 'Left') - swing(p, 'Right') for p, _ in F]
cross = [i for i in range(1, len(gap)) if gap[i - 1] < 0 <= gap[i]]
down = [i for i in range(1, len(gap)) if gap[i - 1] >= 0 > gap[i]]
both = [b - a for z in (cross, down) for a, b in zip(z, z[1:])] or [2 * abs(cross[0] - down[0])]
guess = sum(both) / len(both)
KEY = ['LeftUpLeg', 'LeftLeg', 'LeftFoot', 'RightUpLeg', 'RightLeg', 'RightFoot', 'Spine', 'LeftArm', 'LeftForeArm', 'RightArm', 'RightForeArm']


def apart(i, j): return sum(F[i][1][n].to_quaternion().rotation_difference(F[j][1][n].to_quaternion()).angle for n in KEY) / len(KEY)


best = min((apart(i, i + n), i, n) for n in range(int(guess * 0.92), int(guess * 1.08) + 1) for i in ([start] if start >= 0 else range(len(F) - n)))
_, i0, n = best
print('RESULT cycle from frame', i0, 'of', len(F), 'is', n, 'frames, ends', round(math.degrees(best[0]), 1), 'degrees apart, steps a minute', round(120 / (n * dt)))

# straight ahead over this one cycle, not over the whole recording
go = mid(F[i0 + n][0]) - mid(F[i0][0])
m = Matrix.Rotation(math.atan2(go.x, -go.y), 3, 'Z').inverted()
F = [({q: m @ v for q, v in p.items()}, {q: m @ v for q, v in r.items()}) for p, r in F]

# ---- the person
bpy.ops.wm.read_factory_settings(use_empty=True)


def imp(path):
    was = set(bpy.data.objects); bpy.ops.import_scene.fbx(filepath=path)
    new = [o for o in bpy.data.objects if o not in was]
    return [o for o in new if o.type == 'ARMATURE'][0], new


sc = bpy.context.scene
W, wobjs = imp(walk)
w0, w1 = (int(x) for x in W.animation_data.action.frame_range)
g = []
for f in range(w0 + 1, w1 + 1):      # its first frame is the rest pose
    sc.frame_set(f); h = lambda b: W.matrix_world @ W.pose.bones[b].head
    s = lambda t: math.atan2(-(h('calf_' + t) - h('thigh_' + t)).y, -(h('calf_' + t) - h('thigh_' + t)).z)
    g.append(s('l') - s('r'))
phase = [i for i in range(len(g)) if g[i - 1] < 0 <= g[i]][0] / (len(g) - 1)
FING = [f'{f}_0{k}_{t}' for f in ('thumb', 'index', 'middle', 'ring', 'pinky') for k in (1, 2, 3) for t in 'lr']
for o in wobjs: bpy.data.objects.remove(o, do_unlink=True)

T, tobjs = imp(model)
for o in tobjs:
    if o.animation_data: o.animation_data_clear()
    if o.type not in ('ARMATURE', 'EMPTY'): bpy.data.objects.remove(o, do_unlink=True)
WT = T.matrix_world; R3 = WT.to_3x3().normalized(); inv3 = R3.inverted()
restb = {b.name: R3 @ b.matrix_local.to_3x3() for b in T.data.bones}
head = lambda b: WT @ T.data.bones[b].head_local
legT = (head('thigh_l') - head('calf_l')).length + (head('calf_l') - head('foot_l')).length
legS = (rest[0]['LeftUpLeg'] - rest[0]['LeftLeg']).length + (rest[0]['LeftLeg'] - rest[0]['LeftFoot']).length
k = legT / legS

# bone, the recorded joint that turns it, and the recorded segment its length lies along
MAP = [('pelvis', 'Hips', None), ('spine_01', 'LowerBack', None), ('spine_02', 'Spine', None), ('spine_03', 'Spine1', None),
       ('neck_01', 'Neck1', None), ('head', 'Head', None)]
for t, s in (('l', 'Left'), ('r', 'Right')):
    MAP += [(f'clavicle_{t}', s + 'Shoulder', None),
            (f'upperarm_{t}', s + 'Arm', (s + 'Arm', s + 'ForeArm', f'lowerarm_{t}')),
            (f'lowerarm_{t}', s + 'ForeArm', (s + 'ForeArm', s + 'Hand', f'hand_{t}')),
            (f'thigh_{t}', s + 'UpLeg', (s + 'UpLeg', s + 'Leg', f'calf_{t}')),
            (f'calf_{t}', s + 'Leg', (s + 'Leg', s + 'Foot', f'foot_{t}')),
            (f'foot_{t}', s + 'Foot', None), (f'ball_{t}', s + 'ToeBase', None)]


def tucked(t, thigh, calf):
    """The same hip and ankle, with a folded knee swung in when it is wide of the line between them."""
    side = 1 if t == 'l' else -1
    a, b = thigh * (head('calf_' + t) - head('thigh_' + t)).length, calf * (head('foot_' + t) - head('calf_' + t)).length
    axis = (a + b).normalized(); p = a - axis * a.dot(axis); off = side * p.x
    if off <= 0.03: return thigh, calf
    want = 0.03 + 0.03 * math.tanh((off - 0.03) / 0.08); best = (9, 0)
    for step in range(-600, 601):
        x = math.radians(step / 10)
        miss = abs(side * (p * math.cos(x) + axis.cross(p) * math.sin(x)).x - want) + abs(step) * 1e-7
        if miss < best[0]: best = (miss, x)
    m = Matrix.Rotation(best[1], 3, axis)
    return m @ thigh, m @ calf


def world(i):
    """World rotation of every mapped bone, and the hips' place, in recorded frame i."""
    p, r = F[i]; out = {}; aim = {}
    for t, s in (('l', 'Left'), ('r', 'Right')):
        m = Matrix.Rotation(math.radians(wide[t] * (1 if t == 'l' else -1)), 3, 'Y').inverted()
        aim['thigh_' + t], aim['calf_' + t] = tucked(t, m @ (p[s + 'Leg'] - p[s + 'UpLeg']).normalized(), m @ (p[s + 'Foot'] - p[s + 'Leg']).normalized())
    for b, j, seg in MAP:
        d = r[j] @ rest[1][j].inverted()
        m = d @ restb[b]
        if seg:
            want = (p[seg[1]] - p[seg[0]]).normalized()
            want = aim.get(b, want)
            have = d @ (head(seg[2]) - head(b)).normalized()
            m = have.rotation_difference(want).to_matrix() @ m
        out[b] = m.to_quaternion()
    return out, mid(p) * k


def fk(q, hipmid):
    """Heads of the leg bones for these world rotations."""
    P = {'pelvis': Vector()}
    rel = lambda b, par: q[par] @ (restb[par].inverted() @ (head(b) - head(par)))
    for t in 'lr':
        P['thigh_' + t] = rel('thigh_' + t, 'pelvis'); P['calf_' + t] = P['thigh_' + t] + rel('calf_' + t, 'thigh_' + t)
        P['foot_' + t] = P['calf_' + t] + rel('foot_' + t, 'calf_' + t); P['ball_' + t] = P['foot_' + t] + rel('ball_' + t, 'foot_' + t)
    d = hipmid - (P['thigh_l'] + P['thigh_r']) / 2
    return {b: v + d for b, v in P.items()}


def turned(b, q):
    """How far a bone has turned from its rest, in the world."""
    return q @ restb[b].to_quaternion().inverted()


def even(rots, hips):
    """Both sides run alike: every pose is averaged with its own mirror image half a cycle later. One recorded cycle has the
    runner's habits in it (a head held 15 degrees to one side, one arm wider, one step longer), and a loop repeats them for ever."""
    other = lambda b: b[:-2] + {'_l': '_r', '_r': '_l'}[b[-2:]] if b[-2:] in ('_l', '_r') else b
    at = lambda v, x: v[int(x) % n].lerp(v[(int(x) + 1) % n], x % 1) if isinstance(v[0], Vector) else v[int(x) % n].slerp(v[(int(x) + 1) % n], x % 1)
    was = {b: list(q) for b, q in rots.items()}; h0 = list(hips)
    for b in rots:
        for i in range(n + 1):
            d = turned(other(b), at(was[other(b)], (i + n / 2) % n))
            flip = Quaternion((d.w, d.x, -d.y, -d.z)) @ restb[b].to_quaternion()
            rots[b][i] = was[b][i % n].slerp(flip, 0.5)
    for i in range(n + 1):
        h = at(h0, (i + n / 2) % n)
        hips[i] = (h0[i % n] + Vector((-h.x, h.y, h.z))) / 2


def steady(rots):
    """The chest leans no more than a real runner's, and the head rides level, looking where the runner is going."""
    pitch = lambda b, q: math.atan2(-(turned(b, q) @ Vector((0, 0, 1))).y, (turned(b, q) @ Vector((0, 0, 1))).z)
    for b, most in (('spine_01', 7), ('spine_02', 9), ('spine_03', 11)):
        lean = sum(pitch(b, q) for q in rots[b][:n]) / n; back = max(0.0, lean - math.radians(most))
        # nose down is a turn about +X here (the runner faces -Y)
        rots[b] = [Quaternion((1, 0, 0), -back) @ q for q in rots[b]]
    for b, part, nod in (('neck_01', 0.5, 7), ('head', 0.8, 1)):
        level = Quaternion((1, 0, 0), math.radians(nod)) @ restb[b].to_quaternion()
        rots[b] = [q.slerp(level, part) for q in rots[b]]


HALF = (head('thigh_l') - head('thigh_r')).length / 2
for go_round in range(3):
    C = [world(i) for i in range(i0, i0 + n + 1)]
    # the ends meet: the difference is spread over the whole cycle
    rots = {b: [C[i][0][b] for i in range(n + 1)] for b, _, _ in MAP}
    for b, q in rots.items():
        off = q[0] @ q[n].inverted()
        if off.w < 0: off.negate()
        rots[b] = [Quaternion().slerp(off, i / n) @ q[i] for i in range(n + 1)]
    hip = [c[1] for c in C]
    go = (hip[n] - hip[0]) / n
    hips = [hip[i] - go * i for i in range(n + 1)]
    c0 = sum((h for h in hips[:n]), Vector()) / n
    hips = [Vector((h.x - c0.x, h.y - c0.y, h.z)) for h in hips]
    even(rots, hips); steady(rots)
    legs = [fk({b: rots[b][i] for b in rots}, hips[i]) for i in range(n + 1)]
    low = min(min(l['ball_l'].z, l['ball_r'].z) for l in legs)
    # a foot comes down at most two thirds of the way from its own hip to the middle
    for t, side in (('l', 1), ('r', -1)):
        inn = [side * (l['thigh_' + t].x - l['foot_' + t].x) for l in legs if l['ball_' + t].z < low + 0.02]
        over = sum(inn) / len(inn) - HALF * 0.65
        if go_round < 2 and over > 0: wide[t] += math.degrees(math.atan2(over, legT))
flat = head('ball_l').z
# ---- when a foot is down, and how fast the ground goes by under it
on, back = [], []
for i in range(n):
    c = 0
    for t in 'lr':
        z = legs[i]['ball_' + t].z - low; v = (legs[(i + 1) % n]['ball_' + t] - legs[i]['ball_' + t]).y / dt
        if z < 0.035 and v > 1.0: c = max(c, v); back.append(v)
    on.append(c)
ground = float(np.median(back)); held = sum(c > 0 for c in on); contact = held * dt / 2; flight = (n - held) * dt / 2
step = 60 / steps
new_contact = contact * ground / speed; new_flight = step - new_contact
rate = np.array([min(1.3, max(0.35, c / speed)) if c else new_flight / max(flight, 1e-3) for c in on])
sig = 0.008 / dt; ker = np.exp(-0.5 * (np.arange(-20, 21) / sig) ** 2); ker /= ker.sum()
rate = np.array([sum(ker[j + 20] * rate[(i + j) % n] for j in range(-20, 21)) for i in range(n)])
when = np.concatenate([[0], np.cumsum(rate * dt)]); when *= 2 * step / when[-1]
for t, side in (('l', 1), ('r', -1)):
    inn = [side * (legs[i]['thigh_' + t].x - legs[i]['foot_' + t].x) * 100 for i in range(n)]
    print('RESULT foot', t, 'inside its hip %.0f to %.0f cm, on the ground %.0f' % (min(inn), max(inn), sum(v for i, v in enumerate(inn) if legs[i]['ball_' + t].z < low + 0.02) / max(1, sum(legs[i]['ball_' + t].z < low + 0.02 for i in range(n)))), 'hip half', round(100 * (legs[0]['thigh_l'] - legs[0]['thigh_r']).length / 2))
print('RESULT legs turned out', {t: round(v, 1) for t, v in wide.items()}, 'travel across', round((hip[n] - hip[0]).x * 100, 1), 'cm')
print('RESULT recorded: ground %.2f m/s, foot down %.3f s, flight %.3f s; now %.2f m/s, %.3f s, %.3f s' % (ground, contact, flight, speed, new_contact, new_flight))

# ---- the same foot at the same point of the cycle as in the walk
gp = [legs[i]['calf_l'].y - legs[i]['thigh_l'].y - legs[i]['calf_r'].y + legs[i]['thigh_r'].y for i in range(n)]
x = [i for i in range(n) if gp[i - 1] > 0 >= gp[i]][0]
total = when[-1]; N = round(total * RATE); shift = when[x] - phase * total
sc.render.fps = round(RATE / 1.25); sc.render.fps_base = 1
for pb in T.pose.bones: pb.rotation_mode = 'QUATERNION'
order = [b for b, _, _ in MAP]
drop = flat - low
# fingers loosely closed: curl each joint round the hand's own hinge
curl = {}
for t in 'lr':
    palm = (head(f'index_01_{t}') - head(f'hand_{t}')).cross(head(f'pinky_01_{t}') - head(f'hand_{t}')).normalized() * (1 if t == 'l' else -1)
    for f in ('index', 'middle', 'ring', 'pinky'):
        along = (head(f'{f}_02_{t}') - head(f'{f}_01_{t}')).normalized(); axis = palm.cross(along).normalized()
        for j, deg in ((1, 38), (2, 48), (3, 28)):
            m = restb[f'{f}_0{j}_{t}']; curl[f'{f}_0{j}_{t}'] = Quaternion(m.inverted() @ axis, math.radians(deg))
for f in range(N + 1):
    s = (f / N * total + shift) % total
    i = min(int(np.searchsorted(when, s, side='right')) - 1, n - 1); u = (s - when[i]) / (when[i + 1] - when[i])
    q = {b: rots[b][i].slerp(rots[b][i + 1], u) for b in order}
    h = hips[i].lerp(hips[i + 1], u)
    P = fk(q, h)
    for b in order:
        pb = T.pose.bones[b]
        loc = pb.matrix.to_translation()
        if b == 'pelvis':
            p = P['pelvis'] + Vector((head('pelvis').x, head('pelvis').y - speed / 1.25 * f / (RATE / 1.25), drop))
            loc = WT.inverted() @ p
        m = Matrix.LocRotScale(loc, (inv3 @ q[b].to_matrix()).to_quaternion(), None)
        basis = T.convert_space(pose_bone=pb, matrix=m, from_space='POSE', to_space='LOCAL')
        pb.rotation_quaternion = basis.to_quaternion()
        pb.location = basis.to_translation() if b == 'pelvis' else Vector()
        pb.keyframe_insert('rotation_quaternion', frame=f + 1); pb.keyframe_insert('location', frame=f + 1)
        bpy.context.view_layer.update()
    for b, c in curl.items():
        pb = T.pose.bones[b]; pb.rotation_quaternion = c; pb.keyframe_insert('rotation_quaternion', frame=f + 1)

T.animation_data.action.name = 'Take'
# The file starts with one frame of the rest pose. Unity builds the clip's avatar from the first frame there is, and a leg folded
# in it came out with the foot turned by up to 170 degrees and the arms rolled (B1623). PeopleImportRules starts the clip after it.
for pb in T.pose.bones:
    pb.rotation_quaternion = (1, 0, 0, 0); pb.location = (0, 0, 0)
    pb.keyframe_insert('rotation_quaternion', frame=0); pb.keyframe_insert('location', frame=0)
sc.frame_start, sc.frame_end = 0, N + 1
sc.frame_set(0)
bpy.ops.export_scene.fbx(filepath=out, object_types={'ARMATURE', 'EMPTY'}, add_leaf_bones=False, bake_anim=True,
                         bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0,
                         use_armature_deform_only=False)
print('RESULT', out, N, 'poses,', 'stored speed %.2f' % (speed / 1.25), 'phase %.2f' % phase)
