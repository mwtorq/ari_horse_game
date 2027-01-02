"""The shade trees of the city's Central Park, TreePark.fbx and its light stand-in TreeParkFar.fbx (B2540). The park's trees were
the ranch's broad ones: one closed ball of leaves each, and round on every side from the playground. These are elms as in a real
city park: a trunk that forks at about 3 m into seven limbs rising in a vase and arching out at the top, with leaves only along the
outer branches, so that limbs and sky show between the boughs and the outline is ragged. 11.5 m tall, 10 m wide, clear to about
3 m. Same materials and leaf atlas as the other trees, so wind, seasons and both looks carry on.

Run from unity/ with Blender's bpy: python -I Tools/city/build_park_elm.py -- Assets/Ranch/Art/Models      (a few seconds)
"""
import math, os, random, sys
import bpy  # noqa: F401  (before bmesh, which comes with it)
import bmesh
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "../blender/build_env.py")).read()
_env = {"bpy": bpy, "bmesh": bmesh, "math": math, "os": os, "random": random, "Vector": Vector, "MODELS": sys.argv[sys.argv.index("--") + 1]}


def clear():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)


_env["clear"] = clear
exec(compile(_src[_src.index("\nclass Raw"):_src.index("\n#          name ")], "build_env.py", "exec"), _env)
Raw, leaf_card, export_raw = _env["Raw"], _env["leaf_card"], _env["export_raw"]

UP = Vector((0, 0, 1))
HEART = Vector((0, 0, 7.0))
CLEAR = 3.0


def along(pts, t):
    k = min(max(t, 0.0), 1.0) * (len(pts) - 1)
    i = min(len(pts) - 2, int(k))
    return pts[i].lerp(pts[i + 1], k - i)


def way(pts, t):
    return (along(pts, min(1, t + 0.08)) - along(pts, max(0, t - 0.08))).normalized()


def grow(r, root, head, length, n, bend, wild):
    """The points of a branch from root in the direction head, turning by bend (a vector) on the way."""
    pts, d = [root.copy()], head.normalized()
    for _ in range(n):
        d = (d + bend / n + Vector((r.uniform(-wild, wild), r.uniform(-wild, wild), r.uniform(-wild, wild)))).normalized()
        pts.append(pts[-1] + d * (length / n))
    return pts


def build(name, far):
    """far: only the trunk and the limbs, and a third of the leaf cards at nearly twice the size."""
    r = random.Random(2540)
    look = random.Random(11)                                            # what differs between the two comes from here, so both are one tree
    raw = Raw(name)
    leaves = []

    def wood(pts, r0, r1, sides):
        raw.tube("bark", pts, [r0 + (r1 - r0) * (k / (len(pts) - 1)) ** 0.8 for k in range(len(pts))], sides)

    def spray(pts, start, every, mid):
        length = sum((b - a).length for a, b in zip(pts[:-1], pts[1:])) * (1 - start)
        n = max(1, round(length / every))
        for k in range(n + 1):
            p = along(pts, start + (1 - start) * k / n) + Vector((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(-0.7, 0.7))) * 0.24
            if p.z > CLEAR:
                leaves.append((p, mid))

    stem = [Vector((0.05 * math.sin(k * 1.1), 0.05 * math.cos(k * 1.7), z)) for k, z in enumerate((-0.25, 0.04, 0.18, 0.45, 1.1, 2.0, 2.9, 3.5))]
    raw.tube("bark", stem, [0.47, 0.40, 0.335, 0.295, 0.265, 0.25, 0.25, 0.16], 7 if far else 12)
    az = 0.4
    limbs = 7
    for i in range(limbs):
        az += (math.tau / 5 if i < 5 else 2.6) + r.uniform(-0.22, 0.22)
        out = Vector((math.cos(az), math.sin(az), 0))
        middle = i >= 5                                                 # the last two go nearly straight up
        spread = 0.16 if middle else 0.42
        long = r.uniform(8.0, 8.9) * (0.95 if middle else 1.0)
        limb = grow(r, along(stem, 0.72 + 0.05 * (i % 3)), out * spread + UP, long, 7, out * (0.1 if middle else 0.4) - UP * 0.1, 0.06)
        wood(limb, 0.15, 0.022, 5 if far else 8)
        # Each limb forks: the other half leans off to one side and ends lower.
        lean = out.cross(UP) * (1 if i % 2 else -1)
        fork = grow(r, along(limb, 0.3), way(limb, 0.3) + lean * r.uniform(0.55, 0.8) + out * 0.25, long * 0.56, 5, out * 0.3 + lean * 0.2 - UP * 0.1, 0.07)
        wood(fork, 0.085, 0.018, 4 if far else 6)
        for stemlet, first, boughs, whole in ((limb, 0.3 if middle else 0.22, 11, 1.0), (fork, 0.2, 7, 0.9)):
            for j in range(boughs):
                t = first + (0.99 - first) * j / (boughs - 1)
                d = way(stemlet, t)
                turn = az + 2.399963 * j + r.uniform(-0.3, 0.3)         # all round the limb, a little more to the outside
                head = Vector((math.cos(turn), math.sin(turn), 0)) + out * 0.35 + d * 0.5 + UP * r.uniform(-0.3, 0.3)
                size = (2.35 - 1.05 * t) * r.uniform(0.75, 1.2) * whole
                bough = grow(r, along(stemlet, t), head, size, 4, -UP * 0.15, 0.1)
                if not far:
                    wood(bough, 0.042 * (1.25 - t), 0.008, 4)
                mid = along(bough, 0.7) - UP * 0.25
                spray(bough, 0.35, 0.28, mid)
                for q in range(3):
                    s = 0.42 + 0.5 * q / 2
                    w = way(bough, s)
                    across = w.cross(UP).normalized() * (1 if q % 2 else -1)
                    twig = grow(r, along(bough, s), across * r.uniform(0.6, 1.0) + w * 0.6 + UP * r.uniform(-0.35, 0.45), r.uniform(0.5, 0.95), 2, -UP * 0.15, 0.1)
                    if not far:
                        wood(twig, 0.013, 0.005, 3)
                    spray(twig, 0.25, 0.24, mid)
            spray(stemlet[-3:], 0.3, 0.25, along(stemlet, 0.92))
    # The far one keeps every third card, larger.
    for k, (p, mid) in enumerate(leaves):
        if far and (k % 3 or sum((p - q).length < 1.1 for q, _ in leaves) < 12):      # no lone card in the air where its twig is left out
            continue
        o = p - mid
        o = (o.normalized() + (p - HEART).normalized() * 0.5).normalized() if o.length > 0.05 else UP
        leaf_card(raw, "leaf_cards", look, p, o, HEART, look.uniform(1.15, 1.55) if far else look.uniform(0.68, 0.98), (0, 1, 2, 3), tilt=0.75, mass_c=HEART.lerp(mid, 0.6))
    zs = [p.z for p, _ in leaves]
    print("RESULT", name, len(raw.f), "faces", len(leaves), "cards, leaves from", round(min(zs), 1), "to", round(max(zs), 1),
          "wide", round(max(math.hypot(p.x, p.y) for p, _ in leaves), 1))
    export_raw(raw)


clear()
build("TreePark", False)
build("TreeParkFar", True)
