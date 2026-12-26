"""The player's swim strokes, from recordings of real swimmers (B1667): the front crawl at the top of the water
(unity/Assets/Ranch/Scripts/SwimCrawl.cs) and the breaststroke under it (SwimBreast.cs beside it).

    python3 -I unity/Tools/people/swim_stroke.py <125_06.bvh> unity/Assets/Ranch/Scripts/SwimCrawl.cs
    python3 -I unity/Tools/people/swim_stroke.py <126_04.bvh> unity/Assets/Ranch/Scripts/SwimBreast.cs breast

Recording: Carnegie Mellon University Graphics Lab Motion Capture Database (free to use, also in products), subject 125,
take 06, "Free Style", and subject 126, take 04, "Breast Stroke", as the BVH files of github.com/una-dinosauria/cmu-mocap.

All whole strokes are averaged into one, both arms into one arm (the other is the same half a stroke later), and stored as
directions in the swimmer's own axes, so any figure can swim it (Ranch.WalkFigure.Swim). A crawl stroke starts as the
hand goes in, a breaststroke with the arms reaching ahead. In the breaststroke both sides move together, so they are averaged as they are.
"""
import sys
import numpy as np

path, out = sys.argv[1:3]
breast = 'breast' in sys.argv[3:]
STEPS = 24


def read(path):
    """Joint positions by name, frame by frame, and the seconds between frames."""
    lines = open(path).read().split('\n')
    joints, stack, i, cur = [], [], 0, -1
    while 'MOTION' not in lines[i]:
        w = lines[i].split()
        if w and w[0] in ('ROOT', 'JOINT'):
            joints.append(dict(n=w[1], p=stack[-1] if stack else -1, c=[])); cur = len(joints) - 1
        elif w and w[0] == 'End': cur = -9
        elif w and w[0] == '{': stack.append(cur)
        elif w and w[0] == '}': stack.pop()
        elif w and w[0] == 'OFFSET' and stack[-1] != -9: joints[stack[-1]]['o'] = np.array(list(map(float, w[1:4])))
        elif w and w[0] == 'CHANNELS': joints[stack[-1]]['c'] = w[2:]
        i += 1
    dt = float(lines[i + 2].split()[2])
    rows = np.array([list(map(float, x.split())) for x in lines[i + 4:] if x.strip()][::2])

    def turn(axis, deg):
        c, s, m, k = np.cos(np.radians(deg)), np.sin(np.radians(deg)), np.zeros((len(deg), 3, 3)), 'XYZ'.index(axis)
        u, v = (k + 1) % 3, (k + 2) % 3
        m[:, k, k] = 1; m[:, u, u] = c; m[:, v, v] = c; m[:, u, v] = -s; m[:, v, u] = s
        return m
    pos, rot, k = [], [], 0
    for j in joints:
        q, t = np.tile(np.eye(3), (len(rows), 1, 1)), np.tile(j['o'], (len(rows), 1)).astype(float)
        for c in j['c']:
            if c.endswith('position'): t[:, 'XYZ'.index(c[0])] += rows[:, k]
            else: q = q @ turn(c[0], rows[:, k])
            k += 1
        if j['p'] < 0: pos.append(t); rot.append(q)
        else: pos.append(pos[j['p']] + np.einsum('nij,nj->ni', rot[j['p']], t)); rot.append(rot[j['p']] @ q)
    return {j['n']: pos[i] for i, j in enumerate(joints)}, dt * 2


unit = lambda v: v / np.linalg.norm(v, axis=-1, keepdims=True)
dot = lambda a, b: (a * b).sum(-1)
p, dt = read(path)
up = unit((p['LeftArm'] + p['RightArm']) / 2 - (p['LeftUpLeg'] + p['RightUpLeg']) / 2)       # toward the head
right = p['RightArm'] - p['LeftArm']
right = unit(right - dot(right, up)[:, None] * up)
front = np.cross(up, right)                                                                  # the way the chest faces
roll = np.degrees(np.arcsin(right[:, 1]))                                                    # the right shoulder up out of the water

if breast:
    # One stroke runs from one furthest reach ahead to the next.
    reach = np.convolve(np.pad(sum(dot(p[s + 'Hand'] - p[s + 'Arm'], up) for s in ('Left', 'Right')) / 2, 8, 'edge'), np.ones(17) / 17, 'valid')
    tops = [i for i in range(20, len(reach) - 20) if reach[i] == reach[i - 20:i + 21].max() and reach[i] > (reach.max() + reach.min()) / 2]
    usual = np.median(np.diff(tops))
    strokes = [(a, b) for a, b in zip(tops, tops[1:]) if abs(b - a - usual) < 0.25 * usual]
    parts = [('Arm', 'ForeArm'), ('ForeArm', 'Hand'), ('UpLeg', 'Leg'), ('Leg', 'Foot'), ('Foot', 'ToeBase')]

    def limb(a, b):
        both = []
        for side, s in (('Left', -1), ('Right', 1)):
            v = unit(p[side + b] - p[side + a]); own = np.stack([dot(v, right) * s, dot(v, up), dot(v, front)], -1)
            both += [own[np.round(np.linspace(i, j, STEPS, endpoint=False)).astype(int)] for i, j in strokes]
        return unit(np.mean(both, 0))
    table = np.concatenate([limb(*x) for x in parts], 1)
    rows = '\n'.join('            { ' + ', '.join(f'{v * 100:.0f}' for v in r) + ' },' for r in table)
    open(out, 'w').write(f'''using UnityEngine;

namespace Ranch
{{
    /// <summary>A breaststroke from a recording of a real swimmer (B1667). Written by unity/Tools/people/swim_stroke.py; do not edit by hand.</summary>
    static class SwimBreast
    {{
        const int Steps = {STEPS};
        public const int UpperArm = 0, Forearm = 1, Thigh = 2, Shin = 3, Foot = 4;

        /// <summary>One stroke at even steps, from the arms reaching furthest ahead. Upper arm, forearm, thigh, shin and foot as
        /// directions (out to the side, toward the head, to the chest side, in hundredths); both sides move alike.</summary>
        static readonly sbyte[,] Stroke =
        {{
{rows}
        }};

        static float At(float phase, int k)
        {{
            float t = Mathf.Repeat(phase, 1f) * Steps;
            int i = (int)t % Steps;
            return Mathf.Lerp(Stroke[i, k], Stroke[(i + 1) % Steps, k], t - Mathf.Floor(t));
        }}

        public static Vector3 Limb(int bone, float phase, Vector3 outward, Vector3 up, Vector3 front)
            => (outward * At(phase, bone * 3) + up * At(phase, bone * 3 + 1) + front * At(phase, bone * 3 + 2)).normalized;
    }}
}}
''')
    print(f'{len(strokes)} strokes of {usual * dt:.2f} s')
    sys.exit()

# One stroke runs from the left hand passing the shoulder on its way down the body to the next time it does.
reach = np.convolve(np.pad(dot(p['LeftHand'] - p['LeftArm'], up), 8, 'edge'), np.ones(17) / 17, 'valid')
half = (reach.max() + reach.min()) / 2
cuts = []
for i in range(1, len(reach)):
    if reach[i - 1] > half >= reach[i] and (not cuts or i - cuts[-1] > 25): cuts.append(i)
usual = np.median(np.diff(cuts))
strokes = [(a, b) for a, b in zip(cuts, cuts[1:]) if abs(b - a - usual) < 0.2 * usual]


def mean(track):
    """The track over an average stroke."""
    return np.mean([[track[int(round(a + (b - a) * i / STEPS))] for i in range(STEPS)] for a, b in strokes], 0)


def arm(side):
    s = 1 if side == 'Right' else -1
    own = lambda v: np.stack([dot(v, right) * s, dot(v, up), dot(v, front)], -1)              # out to the side, ahead, chest side
    return [unit(mean(own(unit(p[side + b] - p[side + a])))) for a, b in (('Arm', 'ForeArm'), ('ForeArm', 'Hand'))]


later = lambda t: np.roll(t, -STEPS // 2, 0)
upper, fore = (unit(l + later(r)) for l, r in zip(arm('Left'), arm('Right')))
tilt = mean(roll); tilt = (tilt - later(tilt)) / 2
# How high the left hand is over the middle of the chest, at the surface: the stroke starts where it goes under, reaching ahead.
rad = np.radians(tilt)
hand = upper * 0.29 + fore * 0.33
high = -(0.18 + hand[:, 0]) * np.sin(rad) - hand[:, 2] * np.cos(rad)
enter = next(i for i in range(STEPS) if high[i - 1] > 0 >= high[i] and hand[i, 1] > 0)
upper, fore, tilt = (np.roll(t, -enter, 0) for t in (upper, fore, tilt))

row = lambda i: '            { ' + ', '.join(f'{v * 100:.0f}' for v in (*upper[i], *fore[i])) + f', {tilt[i]:.0f} }},'
open(out, 'w').write(f'''using UnityEngine;

namespace Ranch
{{
    /// <summary>A front crawl from a recording of a real swimmer (B1667). Written by unity/Tools/people/swim_stroke.py; do not edit by hand.</summary>
    static class SwimCrawl
    {{
        const int Steps = {STEPS};

        /// <summary>One stroke of the left arm at even steps, from the hand going in ahead. Upper arm and forearm as directions (out to the
        /// side, toward the head, to the chest side, in hundredths), then how far the right shoulder is up, degrees.</summary>
        static readonly sbyte[,] Stroke =
        {{
{chr(10).join(row(i) for i in range(STEPS))}
        }};

        static float At(float phase, int k)
        {{
            float t = Mathf.Repeat(phase, 1f) * Steps;
            int i = (int)t % Steps;
            return Mathf.Lerp(Stroke[i, k], Stroke[(i + 1) % Steps, k], t - Mathf.Floor(t));
        }}

        /// <summary>The upper arm (bone 0) or forearm (bone 1) at this point of its own stroke, 0 to 1.</summary>
        public static Vector3 Arm(int bone, float phase, Vector3 outward, Vector3 up, Vector3 front)
            => (outward * At(phase, bone * 3) + up * At(phase, bone * 3 + 1) + front * At(phase, bone * 3 + 2)).normalized;

        /// <summary>How far the body is rolled, the right shoulder up, degrees; the phase is the left arm's.</summary>
        public static float Roll(float phase) => At(phase, 6);
    }}
}}
''')
print(f'{len(strokes)} strokes of {usual * dt:.2f} s; roll up to {tilt.max():.0f} degrees; hand highest {high.max() * 100:.0f} cm over the chest')
