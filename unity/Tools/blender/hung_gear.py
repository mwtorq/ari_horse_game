"""What hangs and leans in the ranch barns (B1984): the halters and lead ropes were flat black sticks, the hay fork three rods
on a square pole and the broom a block of hay. Now rope halters with knots, coiled cotton lead ropes with a snap, wire
hooks on plates, a fork with curved steel tines and a stitched corn broom.

    python3 -I Tools/blender/hung_gear.py Assets/Ranch/Art            changes them in the models as they are
    python3 -I Tools/blender/hung_gear.py Assets/Ranch/Art texture    paints the broom's straw

build_env.py, build_barn_wing.py and build_barnrooms.py call dress() themselves. A second run changes nothing.
"""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

BARNS = ("Barn", "BarnOpen", "BarnRundown", "BarnRundownOpen")
WINGS = ("BarnWingA", "BarnWingB")
# model: (the box its old parts lie in, their materials), and what comes instead: (kind, hook or foot, way out of the wall, ...)
BOARD = [((3.9, 7.6, 1.1, 5.1, 7.79, 2.0), ("door_dark", "metal_dark"))]
TOOLS = [((.9, 7.2, .15, 1.9, 7.9, 1.9), ("stall_boards", "porch_wood", "metal_dark", "hay", "hay_bale"))]
HANGS = {n: (BOARD + TOOLS * (n in ("Barn", "BarnRundown")),
             [("halter", (4.05, 7.77, 1.95), (0, -1), "tack_halter_red", 3), ("lead", (4.5, 7.77, 1.95), (0, -1), "lead_rope", 5), ("halter", (4.95, 7.77, 1.95), (0, -1), "rope_blue", 8)]
             + [("fork", (1.60, 7.44, .2), (1.74, 7.79, 1.78)), ("broom", (1.10, 7.42, .2), (1.19, 7.79, 1.66))] * (n in ("Barn", "BarnRundown"))) for n in BARNS}
HANGS.update({n: ([((-1.25, -3.45, .7, -1.15, -3.30, 1.55), ("door_dark", "metal_dark")), ((6.55, -3.45, .7, 6.65, -3.30, 1.55), ("door_dark", "metal_dark"))],
                  [("halter", (-1.2, -3.34, 1.45), (0, -1), "rope_blue", 11), ("lead", (-.98, -3.34, 1.45), (0, -1), "lead_rope", 12),
                   ("halter", (6.6, -3.34, 1.45), (0, -1), "tack_halter_red", 13), ("lead", (6.82, -3.34, 1.45), (0, -1), "lead_rope", 14)]) for n in WINGS})
HANGS["BarnRooms"] = ([((8.6, -7.3, .7, 9.3, -7.0, 1.95), ("br_leather", "wash_rope", "metal_dark"))],
                      [("halter", (8.95, -7.235, 1.80), (0, 1), "tack_halter_red", 21), ("lead", (9.17, -7.235, 1.80), (0, 1), "lead_rope", 22)])


class Hung:
    """Places given as (along the wall, out from it, up) from the hook's foot."""

    def __init__(self, g, at, out, rope, seed):
        self.g, self.at, self.out, self.rope, self.rnd = g, at, out, rope, random.Random(seed)

    def p(self, s, d, z):
        (x, y, h), (ox, oy) = self.at, self.out
        return (x - oy * s + ox * d, y + ox * s + oy * d, h + z)

    def curve(self, via, step=.02):
        """A smooth line through the places."""
        out, n = [], len(via)
        for i in range(n - 1):
            a, b, c, d = via[max(i - 1, 0)], via[i], via[i + 1], via[min(i + 2, n - 1)]
            k = max(2, int(math.dist(b, c) / step))
            for t in [j / k for j in range(k)]:
                out.append(tuple(.5 * (2 * q + (r - p) * t + (2 * p - 5 * q + 4 * r - s) * t * t + (3 * q - p - 3 * r + s) * t ** 3) for p, q, r, s in zip(a, b, c, d)))
        return out + [tuple(via[-1])]

    def run(self, via, r, mat=None, strands=1, n=6, step=.02, smooth=True):
        pts = self.curve(via, step) if smooth else via
        for k in range(strands):
            o = (k - (strands - 1) / 2) * r * 2.1
            self.g.sweep([self.p(s + o, d + abs(o) * .3, z) for s, d, z in pts], (2 * r, 2 * r), mat or self.rope, 2, n, rope=40 * .004 / r)

    def knot(self, s, d, z, size=.0056, r=.0042):
        T = [math.tau * k / 24 for k in range(25)]
        turn = self.rnd.uniform(-.6, .6)
        c_, s_ = math.cos(turn), math.sin(turn)
        pts = []
        for a in T:
            u, v, w = (math.sin(a) + 2 * math.sin(2 * a)) * size * .72, (math.cos(a) - 2 * math.cos(2 * a)) * size * .95, -math.sin(3 * a) * size
            pts.append((s + u * c_ - v * s_, d + w, z + u * s_ + v * c_))
        self.run(pts, r, smooth=False)

    def hook(self):
        """A bent steel wire hook on a small plate with two screws."""
        g, p = self.g, self.p
        rows = [[p(s, d, z) for s, z in [(x * k, q * k) for x, q in ((-.012, -.034), (.012, -.034), (.016, -.028), (.016, .028), (.012, .034), (-.012, .034), (-.016, .028), (-.016, -.028))]] for d, k in ((0, 1), (.0025, 1), (.0035, .93))]
        g.rings(rows, "metal_dark", True)
        g.cap(rows[-1], "metal_dark", flip=False)
        for z in (-.024, .024):
            g.bolt(p(0, .0035, z), (self.out[0], self.out[1], 0), .004)
        g.sweep([p(*q) for q in self.curve([(0, .002, .008), (0, .022, .006), (0, .040, -.008), (0, .052, -.016), (0, .066, -.008), (0, .070, .012), (0, .068, .020)], .006)], (.008, .008), "metal_dark", 2, 8)

    def halter(self):
        """A rope halter hung by its crown: its cheeks hang side by side, the doubled noseband sags out in front."""
        self.hook()
        w, r, j = self.rnd.uniform, .004, self.rnd.choice((-1, 1))
        lean = w(-.012, .012)
        z0 = -.012
        cheek = {k: (k * w(.040, .052) + lean, .032 + w(0, .012), -.235 + w(-.012, .012)) for k in (-1, 1)}
        nose = {k: (k * w(.066, .082) + lean * 2, .034 + w(0, .016), -.455 + w(-.012, .012)) for k in (-1, 1)}
        chin = (lean * 2.4, .020, -.575)
        throat = (lean * 1.6, .016, -.345)
        self.run([cheek[-1], (-.030 + lean * .5, .050, -.10), (-.007, .056, z0 - .004), (0, .056, z0 + .002), (.007, .056, z0 - .004), (.030 + lean * .5, .050, -.10), cheek[1]], r)
        for k in (-1, 1):
            self.run([cheek[k], ((cheek[k][0] + nose[k][0]) / 2 + k * .006, .044, (cheek[k][2] + nose[k][2]) / 2), nose[k]], r, strands=2)
            self.run([cheek[k], (k * .030 + lean * 1.3, .020, -.315), throat], r)
            self.run([nose[k], (k * .045 + lean * 2, .022, -.535), chin], r)
            self.knot(*cheek[k])
            self.knot(*nose[k])
        self.run([nose[-1], (-.050 + lean * 2, .075, -.515), (lean * 2, .092, -.545), (.050 + lean * 2, .075, -.515), nose[1]], r, strands=2)
        self.run([throat, (lean * 2 + .006 * j, .014, -.46), chin], r, strands=2)
        self.knot(*throat)
        self.knot(*chin, size=.0064)
        self.run([(chin[0] - .009, chin[1], chin[2] - .008), (chin[0] - .011, chin[1] + .004, chin[2] - .035), (chin[0], chin[1] + .006, chin[2] - .05), (chin[0] + .011, chin[1] + .004, chin[2] - .035), (chin[0] + .009, chin[1], chin[2] - .008)], r, step=.01)
        c = cheek[j]
        self.run([c, (c[0] + j * .014, c[1] + .012, c[2] - .05), (c[0] + j * .012, c[1] + .010, c[2] - .15)], r)

    def lead(self):
        """Ten feet of soft cotton rope in hand-sized loops, wrapped once at the top, its snap hanging."""
        self.hook()
        w, r = self.rnd.uniform, .0075
        for q in range(4):
            R, L, tip = .062 + .010 * q + w(-.004, .004), .40 + .022 * q + w(-.012, .012), w(-.02, .02)
            T = [math.tau * k / 26 for k in range(27)]
            self.run([(R * math.sin(t) * (1 - .55 * math.cos(t)) + tip * (1 - math.cos(t)) / 2, .030 + .0125 * q + .004 * math.sin(2 * t + q) * (1 - math.cos(t)), -.006 - L / 2 + L / 2 * math.cos(t)) for t in T], r, smooth=False, n=7)
        for q in range(3):                              # the wrap that holds the coil together
            z = -.085 - .0155 * q
            T = [math.tau * k / 14 for k in range(15)]
            self.run([(.044 * math.cos(t), .049 + .030 * math.sin(t), z - .0155 * t / math.tau) for t in T], r, smooth=False, n=7)
        end = (.030, .082, -.46 + w(-.03, .03))
        self.run([(.030, .078, -.125), (.040, .084, -.25), end], r, n=7)
        g, (s, d, z) = self.g, end
        g.lathe([(.0085, 0), (.0102, .002), (.0102, .026), (.0085, .030), (.0085, 0)], self.p(s, d, z - .020), (0, 0, 1), "rope_brass", 12)     # the crimp, the swivel and the snap
        g.lathe([(0, -.012), (.0065, -.010), (.0065, .0), (.004, .004), (.004, .012)], self.p(s, d, z - .030), (0, 0, 1), "rope_brass", 10)
        T = [math.radians(-60 + 300 * k / 16) for k in range(17)]
        g.sweep([self.p(s + .0125 * math.sin(t), d, z - .068 + .026 * math.cos(t)) for t in T], (.006, .006), "rope_brass", 2, 7)
        g.sweep([self.p(s - .0125, d, z - .052), self.p(s - .0125, d, z - .086)], (.0045, .0045), "rope_brass", 2, 6)


def frame(a, b):
    """A leaning tool: its foot, the way up its handle, the way along the wall and the way out from it."""
    from mathutils import Vector
    a, b = Vector(a), Vector(b)
    up = (b - a).normalized()
    side = Vector((1, 0, 0))
    side = (side - up * side.dot(up)).normalized()
    out = side.cross(up)
    return a, up, side, out if out.y < 0 else -out, (b - a).length


def fork(g, a, b):
    o, up, side, out, L = frame(a, b)
    P = lambda s, d, h: o + side * s + out * d + up * h
    g.sweep([P(0, .0, h) for h in (.34, .5, .9, 1.3, L - .03, L)], [(.030, .030), (.033, .033), (.034, .034), (.033, .033), (.034, .034), (.026, .026)], "br_handle", 2, 12, along=True)
    g.lathe([(.011, -.06), (.0175, -.02), (.0192, .10), (.0192, .125), (.0165, .127)], P(0, 0, .33), up, "metal_dark", 12)               # the socket
    for s in (-.0825, -.0275, .0275, .0825):            # four tines from one shoulder, curved and pointed
        pts, sizes = [], []
        for k in range(13):
            t = k / 12
            e = min(1, t / .22)
            pts.append(P(s * math.sin(e * math.pi / 2), .030 * math.sin(math.pi * t) + .012 * t, .285 * (1 - t) + .004 + .03 * (1 - e) * (1 - abs(s) / .0825)))
            sizes.append((.0095 * (1 - .75 * max(0, t - .35) / .65),) * 2)
        g.sweep(pts, sizes, "metal_dark", 2, 7)


def broom(g, a, b):
    """Corn straw bound to a round handle with wire and sewn flat with three rows of twine."""
    o, up, side, out, L = frame(a, b)
    P = lambda s, d, h: o + side * s + out * d + up * h
    g.sweep([P(0, 0, h) for h in (.36, .6, 1.0, L - .02, L)], [(.025, .025), (.026, .026), (.025, .025), (.026, .026), (.018, .018)], "br_handle", 2, 12, along=True)
    rnd, N = random.Random(4), 40
    prof = [(.46, .0155, .0155), (.43, .0200, .0185), (.385, .038, .024), (.335, .078, .027), (.26, .108, .025), (.15, .128, .022), (.05, .143, .021), (.004, .150, .021)]
    rag = [rnd.uniform(-.004, .022) for _ in range(N)]
    rows = [[P(w * math.cos(math.tau * k / N) * (1 + rnd.uniform(-.012, .012)), t * math.sin(math.tau * k / N) * (1 + rnd.uniform(-.07, .07)), h + (rag[k] if i == len(prof) - 1 else 0)) for k in range(N)] for i, (h, w, t) in enumerate(prof)]
    uv = lambda i, j: [(j / N * 2, prof[i][0] * 2), ((j + 1) / N * 2, prof[i][0] * 2), ((j + 1) / N * 2, prof[i + 1][0] * 2), (j / N * 2, prof[i + 1][0] * 2)]
    g.rings(rows[::-1], "broom_corn", uvs=lambda i, j: uv(len(prof) - 2 - i, j)[2:][::-1] + uv(len(prof) - 2 - i, j)[:2][::-1])
    g.cap(rows[-1], "broom_corn", flip=True)
    size = lambda h: next((w0 + (w1 - w0) * (h0 - h) / (h0 - h1), t0 + (t1 - t0) * (h0 - h) / (h0 - h1)) for (h0, w0, t0), (h1, w1, t1) in zip(prof, prof[1:]) if h <= h0 and h >= h1)
    for h, mat, r in [(.335, "bale_string", .0021), (.295, "bale_string", .0021), (.255, "bale_string", .0021)] + [(.452 - .0042 * k, "metal_dark", .0019) for k in range(7)]:
        w, t = size(h)
        T = [math.tau * k / 28 for k in range(29)]
        g.sweep([P((w + r * .6) * math.cos(q), (t + r * .6) * math.sin(q), h) for q in T], (2 * r, 2 * r), mat, 2, 5, ends=False)


def dress(ob, name):
    """Takes the old sticks out of the model and hangs the real things there. Returns how many old parts it found."""
    from ranch_gear import Gear
    from stall_boards import islands
    from yard_props import work
    old, new = HANGS[name]

    def todo(bm, uv, names, slot):
        import bmesh
        gone = []
        for part in islands(bm):
            V = [v.co for f in part for v in f.verts]
            for (x0, y0, z0, x1, y1, z1), kinds in old:
                if names[part[0].material_index] in kinds and all(x0 <= v.x <= x1 and y0 <= v.y <= y1 and z0 <= v.z <= z1 for v in V):
                    gone.append(part)
                    break
        if not gone or "lead_rope" in names:
            return 0
        bmesh.ops.delete(bm, geom=[f for p in gone for f in p], context='FACES')
        g = Gear(bm, uv, slot)
        for kind, at, to, *more in new:
            if kind in ("fork", "broom"):
                {"fork": fork, "broom": broom}[kind](g, at, to)
            else:
                getattr(Hung(g, at, to, *more), kind)()
        return len(gone)
    return work(ob, todo)


def texture(art):
    """broom_corn_diff.png: fine dry straws side by side, running up the picture."""
    import numpy as np
    from PIL import Image
    rng, W, H = np.random.default_rng(7), 256, 256
    im = np.zeros((H, W, 3)) + np.array([150, 116, 62.0])
    top = np.zeros((H, W)) - 1
    for k in range(260):
        x, r, tone, z, sway = rng.uniform(0, W), rng.uniform(1.2, 2.9), rng.uniform(.62, 1.16), rng.uniform(0, 1), rng.integers(-1, 2)
        green = rng.uniform(-.05, .06)
        y = np.arange(H)
        c = x + 2.2 * np.sin(y / H * 2 * np.pi + rng.uniform(0, 6.28)) + sway * 0
        d = np.abs((np.arange(W)[None] - c[:, None] + W / 2) % W - W / 2)
        on = (d < r) & (z > top)
        lit = (1 - .55 * (d / r) ** 2)[..., None] * tone * (1 + .05 * np.sin(y / H * 2 * np.pi * 3 + z * 9))[:, None, None]
        col = np.array([196 * (1 - green), 160 * (1 + green * .4), 92.0]) * lit
        im[on], top[on] = col[on], z
    Image.fromarray(np.clip(im, 0, 255).astype(np.uint8)).save(os.path.join(art, "Textures", "broom_corn_diff.png"))


if __name__ == "__main__":
    art = os.path.abspath(sys.argv[1])
    if "texture" in sys.argv:
        texture(art)
        sys.exit()
    import bpy
    for name in sys.argv[2:] or HANGS:
        path = os.path.join(art, "Models", name + ".fbx")
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=path)
        obs, done = [o for o in bpy.context.scene.objects if o.type == 'MESH'], 0
        for ob in obs:
            bpy.ops.object.select_all(action='DESELECT')
            ob.select_set(True)
            bpy.context.view_layer.objects.active = ob
            bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
        was = sum(len(o.data.polygons) for o in obs)
        for ob in obs:
            if not ob.name.startswith("HayBale"):
                done += dress(ob, name)
        print("RESULT", name, "old parts", done, "faces", was, "to", sum(len(o.data.polygons) for o in obs))
        if not done:
            continue
        for o in obs:
            o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                                 object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
        sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(path)   # no face left pointing inward (B2565)
