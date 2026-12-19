"""Builds a gait clip from another gait clip of the same horse, with the hooves kept honest.

Each leg's own motion over one stride is taken from the source clip and re-timed: when the hoof lands
(offset), how long it stays planted (duty) and how far it reaches (gain). The trunk keeps a damped copy of
its source motion. Then the body's height and pitch are solved every frame so the lowest fore hoof and the
lowest hind hoof both rest on the ground, instead of hovering.

Used by build_horse.py and build_horse_akhal.py. Leg order everywhere: LF, RF, LH, RH.
"""
import math

import bpy
import numpy as np
from mathutils import Matrix, Quaternion

SAMPLES = 120  # source samples per stride


def use(arm, action):
    arm.animation_data_create()
    arm.animation_data.action = action
    if getattr(action, "slots", None):
        arm.animation_data.action_slot = action.slots[0]


def _subtree(bone):
    return [bone.name] + [c.name for c in bone.children_recursive]


def leg_sets(arm, tops):
    """tops: the top bone name of each leg (LF, RF, LH, RH) -> list of bone-name lists."""
    return [_subtree(arm.data.bones[t]) for t in tops]


def _longest_run(mask):
    """Start index and length of the longest circular run of True."""
    n = len(mask)
    if mask.all():
        return 0, n
    best = (0, 0)
    start = next(i for i in range(n) if not mask[i])
    i = 0
    while i < n:
        j = (start + i) % n
        if mask[j]:
            k = 0
            while k < n and mask[(j + k) % n]:
                k += 1
            if k > best[1]:
                best = (j, k)
            i += k
        else:
            i += 1
    return best


def _mean_quat(qs):
    acc = np.zeros(4)
    ref = np.array(qs[0])
    for q in qs:
        v = np.array(q)
        acc += v if np.dot(v, ref) >= 0 else -v
    return Quaternion(acc / np.linalg.norm(acc))


def _gain(mean, rot, gain):
    if abs(gain - 1.0) < 1e-4:
        return rot
    if gain <= 1.0:
        return mean.slerp(rot, gain)
    d = mean.rotation_difference(rot)
    return Quaternion(d.axis, d.angle * gain) @ mean


def sample_source(arm, action, hooves, first, stride):
    """Pose of every bone and height of every hoof at SAMPLES points of one stride starting at frame `first`."""
    sc = bpy.context.scene
    use(arm, action)
    bones = arm.pose.bones
    poses, heights = [], []
    for i in range(SAMPLES):
        f = first + stride * i / SAMPLES
        sc.frame_set(int(math.floor(f)), subframe=f - math.floor(f))
        poses.append({b.name: b.matrix_basis.copy() for b in bones})
        heights.append([list(arm.matrix_world @ bones[h].head)[1:] for h in hooves])
    return poses, np.array(heights)  # [sample][leg] -> (y, z)


def planted(y, z):
    """Samples where a hoof is on the ground: travelling rearward under the body (+Y, the head is at -Y)
    and in the lower part of its path. Height alone is not enough: authored clips let hooves float."""
    n = len(y)
    w = max(1, n // 40)
    vy = (np.roll(y, -w) - np.roll(y, w)) / (2.0 * w)          # smoothed, circular
    return (vy > 0.3 * np.percentile(vy, 80)) & (z < z.min() + 0.5 * (z.max() - z.min()))


def stance(track):
    """Per leg: (phase the hoof lands, share of the stride it stays down) in the source."""
    out = []
    for k in range(track.shape[1]):
        on, length = _longest_run(planted(track[:, k, 0], track[:, k, 1]))
        out.append((on / SAMPLES, max(length, 2) / SAMPLES))
    return out


def synth(arm, source, name, hooves, tops, root, *, first=0.0, stride=None, frames=24, offsets, duty=None,
          gain=(1.0, 1.0), trunk=0.35, ground=True, max_pitch=5.0, keep=(), log=print):
    """Creates action `name`. offsets: landing phase per leg; duty: planted share per leg (None keeps the
    source's); gain: reach scale for (fore, hind); trunk: how much of the trunk's source motion is kept;
    keep: name fragments of bones that keep their full source motion (tail, mane)."""
    sc = bpy.context.scene
    bones = arm.pose.bones
    if stride is None:
        stride = float(source.frame_range[1] - source.frame_range[0])
    poses, heights = sample_source(arm, source, hooves, float(source.frame_range[0]) + first, stride)
    src = stance(heights)
    floor = float(np.median(heights[:, :, 1].min(axis=1)))
    legs = leg_sets(arm, tops)
    leg_of = {}
    for k, names in enumerate(legs):
        for nm in names:
            leg_of[nm] = k
    means = {nm: _mean_quat([poses[i][nm].to_quaternion() for i in range(0, SAMPLES, 4)]) for nm in poses[0]}
    duty = list(duty) if duty is not None else [d for _, d in src]
    log("RESULT", name, "source stance (land, duty)", [(round(a, 2), round(d, 2)) for a, d in src],
        "target offsets", offsets, "duty", [round(d, 2) for d in duty])

    def leg_sample(k, t):
        u = (t - offsets[k]) % 1.0
        on, d_src = src[k]
        d = duty[k]
        s = on + (u / d) * d_src if u < d else on + d_src + ((u - d) / (1.0 - d)) * (1.0 - d_src)
        return int(round(s * SAMPLES)) % SAMPLES

    act = bpy.data.actions.new(name)
    use(arm, act)
    rootb = bones[root]
    solved, lowest = [], []
    # Pass 1: pose every frame and solve the ground contact; pass 2: smooth the solve and key.
    def pose(f):
        t = (f % frames) / frames
        ti = int(round(t * SAMPLES)) % SAMPLES
        for b in bones:
            k = leg_of.get(b.name)
            m = poses[leg_sample(k, t) if k is not None else ti][b.name]
            loc, rot, scl = m.decompose()
            if k is not None:
                rot = _gain(means[b.name], rot, gain[0] if k < 2 else gain[1])
            elif not any(key in b.name for key in keep):
                rot = _gain(means[b.name], rot, trunk)
                if b.name == root:
                    mean_loc = poses[0][b.name].to_translation()
                    loc = mean_loc.lerp(loc, trunk)
            b.rotation_mode = 'QUATERNION'
            b.location, b.rotation_quaternion, b.scale = loc, rot, scl
        bpy.context.view_layer.update()

    def lows():
        p = [arm.matrix_world @ bones[h].head for h in hooves]
        fk = 0 if p[0].z <= p[1].z else 1
        hk = 2 if p[2].z <= p[3].z else 3
        return p[fk], p[hk]

    def apply(pitch, lift):
        world = arm.matrix_world @ rootb.matrix
        pivot = world.translation.copy()
        rot = Matrix.Translation(pivot) @ Matrix.Rotation(pitch, 4, 'X') @ Matrix.Translation(-pivot)
        world = Matrix.Translation((0.0, 0.0, lift)) @ rot @ world
        rootb.matrix = arm.matrix_world.inverted() @ world
        bpy.context.view_layer.update()

    for f in range(frames):
        pose(f)
        pitch = lift = 0.0
        if ground:
            for _ in range(3):
                fore, hind = lows()
                span = fore.y - hind.y
                # Rotating about +X by a moves a point at y by y*a in height, so the two ends level out at
                # a = (hind.z - fore.z) / (fore.y - hind.y). (atan2 here once returned angles near 180 degrees
                # because the span is negative, which pinned the pitch at +-max and made the body rock.)
                step = math.atan((hind.z - fore.z) / span) if abs(span) > 0.2 else 0.0
                step = max(-math.radians(max_pitch) - pitch, min(math.radians(max_pitch) - pitch, step))
                apply(step, 0.0)
                pitch += step
                fore, hind = lows()
                d = floor - min(fore.z, hind.z)
                apply(0.0, d)
                lift += d
        else:
            fore, hind = lows()
        lowest.append(min(fore.z, hind.z))
        solved.append((pitch, lift))
    sm = np.array(solved)
    if not ground:
        # No per-frame solve (gaits with a moment of suspension): one lift for the whole clip, so the
        # lowest hoof of the stride meets the floor instead of sinking into it or hovering.
        sm[:, 1] = floor - min(lowest)
    if ground:
        kern = np.array([0.25, 0.5, 0.25])
        for c in range(2):
            col = sm[:, c]
            sm[:, c] = kern[0] * np.roll(col, 1) + kern[1] * col + kern[2] * np.roll(col, -1)
    for f in range(frames + 1):
        pose(f)
        apply(float(sm[f % frames, 0]), float(sm[f % frames, 1]))
        for b in bones:
            b.keyframe_insert("location", frame=f)
            b.keyframe_insert("rotation_quaternion", frame=f)
            b.keyframe_insert("scale", frame=f)
    return act


def measure(arm, action, hooves, strides=1, log=print, label=None):
    """Ground speed a clip really covers (median hoof speed while planted), plus landing phases."""
    sc = bpy.context.scene
    fps = sc.render.fps
    use(arm, action)
    f0, f1 = action.frame_range
    n = int(round(f1 - f0))
    sub = 4
    pts = []
    for i in range(n * sub):
        f = f0 + i / sub
        sc.frame_set(int(math.floor(f)), subframe=f - math.floor(f))
        pts.append([list(arm.matrix_world @ arm.pose.bones[h].head) for h in hooves])
    pts = np.array(pts)
    total = len(pts)
    speeds, lands, duties = [], [], []
    for k in range(4):
        z, y = pts[:, k, 2], pts[:, k, 1]
        vy = (np.roll(y, -1) - y) * fps * sub
        vy_s = (np.roll(y, -2) - np.roll(y, 2)) / 4.0
        low = (vy_s > 0) & (z < z.min() + 0.035)            # truly on the ground
        if low.mean() < 0.06:
            low = planted(y, z)
        speeds.append(float(np.median(vy[low])) if low.any() else 0.0)
        duties.append(float(low.mean()))
        on = np.flatnonzero(low & ~np.roll(low, 1))
        lands.append(round(float(on[0]) / total * strides % 1.0, 2) if len(on) else None)
    speed = float(np.median(np.abs(speeds)))
    log("RESULT", label or action.name, "speed m/s %.2f" % speed, "per hoof", [round(abs(s), 2) for s in speeds],
        "duty", [round(d, 2) for d in duties], "lands", lands, "stride s %.2f" % (n / fps / strides),
        "stride m %.2f" % (speed * n / fps / strides))
    return speed


def source_stance(arm, action, hooves, first=0.0, stride=None):
    if stride is None:
        stride = float(action.frame_range[1] - action.frame_range[0])
    _, track = sample_source(arm, action, hooves, float(action.frame_range[0]) + first, stride)
    return stance(track)


def canter_offsets(src):
    """Landing phases for a three-beat canter from a four-beat gallop's: trailing hind, then the other
    hind together with the first fore, then the leading fore."""
    land = [a for a, _ in src]
    lh, rh = land[2], land[3]
    first_hind, second_hind = (2, 3) if (rh - lh) % 1.0 < 0.5 else (3, 2)
    base = land[first_hind]
    rel = lambda k: (land[k] - base) % 1.0
    first_fore, lead_fore = (0, 1) if rel(0) < rel(1) else (1, 0)
    pair = (rel(second_hind) + rel(first_fore)) / 2.0
    out = list(land)
    out[second_hind] = (base + pair) % 1.0
    out[first_fore] = (base + pair) % 1.0
    # Spread the three beats evenly enough to hear: hind, pair, lead fore, then suspension.
    out[lead_fore] = (base + max(rel(lead_fore), pair + 0.2)) % 1.0
    return [round(v, 3) for v in out]


def make_jump(arm, gallop, name, hooves, root, *, first=0.0, stride=None, air=0.64, height=0.55, pitch=13.0,
              lead=0.6, log=print):
    """A jump made from a gallop stride: gallop up, hold the gathered (all hooves off) part of the stride
    through a flight of `air` seconds while the body follows an arc and tips nose-up then nose-down, land
    and gallop on. Returns timings in seconds: (takeoff, air, total)."""
    sc = bpy.context.scene
    fps = sc.render.fps
    bones = arm.pose.bones
    if stride is None:
        stride = float(gallop.frame_range[1] - gallop.frame_range[0])
    poses, track = sample_source(arm, gallop, hooves, float(gallop.frame_range[0]) + first, stride)
    z = track[:, :, 1]
    up = (z > z.min(axis=0) + 0.05).all(axis=1)                # every hoof off the ground
    start, length = _longest_run(up)
    off, on = start / SAMPLES, (start + length) / SAMPLES       # suspension begins / ends (phase)
    stride_s = stride / fps
    t_lead, t_out = lead * stride_s, lead * stride_s
    total = t_lead + air + t_out
    frames = int(round(total * fps))
    log("RESULT", name, "suspension phase %.2f..%.2f" % (off, on), "takeoff s %.2f air %.2f total %.2f" % (t_lead, air, total))
    act = bpy.data.actions.new(name)
    use(arm, act)
    rootb = bones[root]
    for f in range(frames + 1):
        t = f / fps
        if t < t_lead:
            ph = off - lead * (1.0 - t / t_lead)
            u = None
        elif t < t_lead + air:
            u = (t - t_lead) / air
            ph = off + (on - off) * (3 * u * u - 2 * u * u * u)
        else:
            ph = on + lead * min(1.0, (t - t_lead - air) / t_out)
            u = None
        i = int(round((ph % 1.0) * SAMPLES)) % SAMPLES
        for b in bones:
            loc, rot, scl = poses[i][b.name].decompose()
            b.rotation_mode = 'QUATERNION'
            b.location, b.rotation_quaternion, b.scale = loc, rot, scl
        bpy.context.view_layer.update()
        if u is not None:
            lift = height * 4.0 * u * (1.0 - u)
            tip = pitch * math.cos(math.pi * u)
        else:
            lift = 0.0
            before, after = t_lead - t, t - (t_lead + air)
            tip = pitch * max(0.0, 1.0 - before / 0.14) if t < t_lead else -pitch * max(0.0, 1.0 - after / 0.16)
        world = arm.matrix_world @ rootb.matrix
        pivot = world.translation.copy()
        turn = Matrix.Translation(pivot) @ Matrix.Rotation(math.radians(-tip), 4, "X") @ Matrix.Translation(-pivot)
        world = Matrix.Translation((0.0, 0.0, lift)) @ turn @ world
        rootb.matrix = arm.matrix_world.inverted() @ world
        bpy.context.view_layer.update()
        for b in bones:
            b.keyframe_insert("location", frame=f)
            b.keyframe_insert("rotation_quaternion", frame=f)
            b.keyframe_insert("scale", frame=f)
    return act, (round(t_lead, 3), round(air, 3), round(frames / fps, 3))
