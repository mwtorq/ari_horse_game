"""The street tree of the town's and the city's sidewalks, TreeStreet.fbx (B2127). The old one was nine balls of leaf cards
round dark solid cores, so it stood in the street like a stack of clipped hedges, with no branch to be seen and no sky through
it. This one is grown: a clear trunk, limbs that leave it low and rise in a vase, side branches along each limb and sprays of
leaves only along those, so the crown has gaps, an uneven edge and wood showing in it. Same size as before (clear to about 2.1 m,
4 m wide, 7 m tall: B1836, CameraView.Canopy), same materials and leaf atlas, so wind, seasons and both looks carry on.

Run from unity/ with Blender's bpy: python -I Tools/city/build_street_tree.py -- Assets/Ranch/Art/Models Assets/CityLife/Art      (a few seconds)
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

HEIGHT, CLEAR, REACH = 6.9, 2.6, 2.0
HEART = Vector((0, 0, 4.7))
LEAVES = []                                                # (point, outward, the middle of its limb's leaves)


def along(pts, t):
    k = t * (len(pts) - 1)
    i = min(len(pts) - 2, int(k))
    return pts[i].lerp(pts[i + 1], k - i)


def grow(raw, r, root, head, length, lift, r0, sides, n):
    """A branch from root, leaving in direction head and bending up (lift) as it goes. Returns its points."""
    pts, d = [root.copy()], head.normalized()
    for k in range(n):
        d = (d + Vector((r.uniform(-0.13, 0.13), r.uniform(-0.13, 0.13), lift / n))).normalized()
        pts.append(pts[-1] + d * (length / n))
    raw.tube("bark", pts, [max(0.006, r0 * (1 - 0.8 * k / n)) for k in range(n + 1)], sides)
    return pts


def spray(raw, r, pts, mid, start, every):
    """Leaves along a twig from start (0 to 1) to its tip, and a tuft on the end."""
    length = sum((b - a).length for a, b in zip(pts[:-1], pts[1:]))
    n = max(2, int(length * (1 - start) / every))
    for k in range(n + 1):
        p = along(pts, start + (1 - start) * k / n)
        p = p + Vector((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(-0.8, 0.8))) * 0.2
        if p.z > CLEAR and math.hypot(p.x, p.y) < reach(p.z, math.atan2(p.y, p.x)) * r.uniform(0.94, 1.1):
            LEAVES.append((p, (p - mid).normalized() if (p - mid).length > 0.05 else Vector((0, 0, 1)), mid))


def grate():
    """The cast-iron grate round the trunk, 1.4 m square: two halves of slotted bars in a frame, open round the trunk
    (Tree_Grate.fbx in CityLife/Art; the soil under it is the builder's pit)."""
    bm = bmesh.new()

    def bar(x0, x1, y0, y1, z0=0.0, z1=0.022):
        vs = [bm.verts.new((x, y, z)) for z in (z0, z1) for x, y in ((x0, y0), (x1, y0), (x1, y1), (x0, y1))]
        for f in ((4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)):
            bm.faces.new([vs[i] for i in f])
    H, HOLE = 0.7, 0.24
    for s in (-1, 1):
        bar(-H, H, min(s * H, s * (H - 0.045)), max(s * H, s * (H - 0.045)))
        bar(min(s * H, s * (H - 0.045)), max(s * H, s * (H - 0.045)), -H + 0.045, H - 0.045)
        a, b = sorted((s * 0.004, s * 0.034))                       # the joint between the halves
        bar(a, b, HOLE, H - 0.045)
        bar(a, b, -H + 0.045, -HOLE)
        for y in (-0.45, 0.45):                                     # cross ribs
            bar(min(s * 0.034, s * (H - 0.045)), max(s * 0.034, s * (H - 0.045)), y - 0.014, y + 0.014)
        for k in range(1, 12):                                      # the slotted bars
            x = s * (0.02 + k * 0.0545)
            y0 = math.sqrt(max(0.0, (HOLE + 0.01) ** 2 - x * x)) if abs(x) < HOLE + 0.01 else 0.0
            for lo, hi in (((-H + 0.045, -y0), (y0, H - 0.045)) if y0 else ((-H + 0.045, H - 0.045),)):
                bar(x - 0.014, x + 0.014, lo, hi, 0.004, 0.02)
    n = 28                                                          # the ring round the trunk
    ring = [[bm.verts.new((q * math.cos(k * math.tau / n), q * math.sin(k * math.tau / n), z)) for k in range(n)]
            for q, z in ((HOLE - 0.02, 0.0), (HOLE - 0.02, 0.024), (HOLE + 0.02, 0.024))]
    for a, b in zip(ring[:-1], ring[1:]):
        for k in range(n):
            bm.faces.new((a[k], b[k], b[(k + 1) % n], a[(k + 1) % n])[::-1])
    me = bpy.data.meshes.new("Tree_Grate")
    bm.to_mesh(me)
    me.materials.append(bpy.data.materials.new("Tree_Grate"))
    ob = bpy.data.objects.new("Tree_Grate", me)
    bpy.context.scene.collection.objects.link(ob)
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    print("grate tris", sum(len(f.vertices) - 2 for f in me.polygons))
    bpy.ops.export_scene.fbx(filepath=os.path.join(sys.argv[sys.argv.index("--") + 2], "Tree_Grate.fbx"), use_selection=True,
                             apply_scale_options="FBX_SCALE_ALL", bake_space_transform=True, object_types={"MESH"},
                             mesh_smooth_type="FACE", path_mode="STRIP", embed_textures=False, add_leaf_bones=False)


def reach(z, a):
    """How far the crown reaches at height z on the side a (radians): an egg, widest a third of the way up, as a young linden's
    is, but with boughs that stand out and bays between them that change on the way up, and a top that leans off the trunk.
    Round on every side it looked like a ball on a stick from a rooftop or a bus (B2317)."""
    t = (z - 2.35) / (HEIGHT - 2.35)
    if t <= 0 or z > HEIGHT + 0.15:
        return 0.0
    egg = max(0.5 if t > 0.5 else 0.0, REACH * math.sin(math.pi * min(t, 1) ** 0.72) ** 0.62)
    bough = 0.5 + 0.5 * math.sin(3 * a + 1.5 * z) * 0.62 + 0.5 * math.sin(5 * a - 2.3 * z + 1.9) * 0.38
    lean = 0.16 * t * math.cos(a - 0.9)
    return egg * (0.6 + 0.56 * bough + lean)


def main():
    r = random.Random(2134)
    clear()
    raw = Raw("TreeStreet")
    # trunk and leader, with a flare at the soil
    tp, tr = [], []
    for k in range(10):
        t = k / 9
        tp.append(Vector((math.sin(t * 4.0) * 0.07, math.cos(t * 3.1 + 1) * 0.06, -0.25 + (HEIGHT - 0.7) * t)))
        tr.append(0.1 * (1.3 if k == 0 else 1.05 if k == 1 else 1.0) * (1 - 0.88 * max(0, t - 0.1)))
    raw.tube("bark", tp, tr, 9)
    at = lambda z: along(tp, (z + 0.25) / (HEIGHT - 0.7))      # noqa: E731
    az = 0.6
    limbs = 16
    for i in range(limbs):
        f = i / (limbs - 1)
        z = 2.2 + 3.0 * f + r.uniform(-0.08, 0.08)
        az += 2.399963 + r.uniform(-0.25, 0.25)
        out = Vector((math.cos(az), math.sin(az), 0))
        length = 1.28 * reach(z + 0.9, az) * r.uniform(0.88, 1.06) + 0.1
        limb = grow(raw, r, at(z), out + Vector((0, 0, 0.45 + 0.5 * f)), length, 0.6, 0.046 * (1 - 0.45 * f), 5, 4)
        mid = along(limb, 0.65)
        twigs = 5
        for j in range(twigs):
            t = 0.3 + 0.62 * j / (twigs - 1)
            side = out.cross(Vector((0, 0, 1))) * (1 if j % 2 else -1)
            head = side * r.uniform(0.7, 1.0) + out * r.uniform(0.2, 0.6) + Vector((0, 0, r.uniform(-0.35, 0.6)))
            long = r.uniform(0.6, 0.95) * (1.1 - 0.3 * t)
            root, tip = along(limb, t), along(limb, t) + head.normalized() * long
            if tip.z < CLEAR or math.hypot(tip.x, tip.y) > reach(tip.z, math.atan2(tip.y, tip.x)) + 0.1:     # no bare stick past the leaves
                long *= 0.55
            tw = grow(raw, r, root, head, long, 0.3, 0.014, 3, 2)
            spray(raw, r, tw, mid, 0.1, 0.1)
        spray(raw, r, limb, mid, 0.45, 0.1)
    for j in range(7):                                                           # the top, round the leader
        az += 2.399963
        root = at(4.9 + 1.2 * j / 6)
        long, head = r.uniform(0.6, 0.85), Vector((math.cos(az), math.sin(az), 1.1 + 0.2 * j))
        while long > 0.25 and (lambda q: q.z > HEIGHT or math.hypot(q.x, q.y) > reach(q.z, math.atan2(q.y, q.x)))(root + head.normalized() * long):
            long -= 0.08                                                                # no bare stick past the leaves
        tw = grow(raw, r, root, head, long, 0.4, 0.018, 3, 3)
        spray(raw, r, tw, at(5.6), 0.2, 0.12)
    spray(raw, r, tp[-2:], at(5.6), 0.0, 0.1)
    for p, out, mid in LEAVES:
        # lit as one rounded crown with soft boughs in it: lit bough by bough it read as a pile of sponges (B2229)
        leaf_card(raw, "leaf_cards", r, p, out, HEART, r.uniform(0.48, 0.74), (0, 1, 2, 3), tilt=0.75, mass_c=HEART.lerp(mid, 0.45))
    print("leaf cards", len(LEAVES))
    export_raw(raw)
    grate()


main()
