"""Toys, bowls and the saddle pouch for the pets (B1742, B1743, B1745): a tennis ball and a rubber bone for dogs, a bell ball and a
toy mouse for cats, an empty bowl with the food and the water that fill it, and the leather pouch a small pet rides in.

    python -I Tools/pets/build_pet_toys.py -- Assets/Pets/Resources/Pets/Things

One 512 px picture (pet_toys.jpg), drawn here, holds every surface. Sizes are meters; the pouch is stretched to its pet by
Pets.PetPack.

The pet saddlebags and backpacks sold at the clothing shops (B1795) are built by build_pet_bags.py, which uses this file's Part.
"""
import math
import os
import sys

import bpy
import numpy as np
from PIL import Image, ImageFilter

OUT = sys.argv[sys.argv.index("--") + 1]
N = 512
rng = np.random.default_rng(11)
# name: (column, row) of a 128 px tile, u0 v0 u1 v1 worked out in box()
TILES = {k: (i % 4, i // 4) for i, k in enumerate(
    ["felt", "felt2", "rubber", "plush", "leather", "leather2", "fleece", "strap", "pink", "blue", "metal", "glaze", "food", "water", "dark", "yellow"])}


def box(name, m=.03):
    c, r = TILES[name]
    return ((c + m) / 4, 1 - (r + 1 - m) / 4, (c + 1 - m) / 4, 1 - (r + m) / 4)


def noise(w, h, blur):
    a = Image.fromarray((rng.random((h, w)) * 255).astype("uint8")).filter(ImageFilter.GaussianBlur(blur))
    a = np.asarray(a, "f4")
    return ((a - a.mean()) / (a.std() + 1e-6))[..., None]


def picture():
    im = np.zeros((N, N, 3), "f4")

    def tile(name, rgb, *grain):
        c, r = TILES[name]
        t = np.zeros((128, 128, 3), "f4") + rgb
        for blur, k in grain:
            t += noise(128, 128, blur) * k
        im[r * 128:r * 128 + 128, c * 128:c * 128 + 128] = t
        return im[r * 128:r * 128 + 128, c * 128:c * 128 + 128]

    felt = tile("felt", (196, 204, 74), (.6, 9), (2.0, 5))
    y, x = np.mgrid[0:128, 0:128] / 127.0
    seam = np.abs(y - (.5 + .26 * np.sin(x * 4 * np.pi)))                   # the seam of a tennis ball winds round it twice
    felt[seam < .022] = (232, 232, 220)
    tile("felt2", (188, 196, 70), (.6, 9))
    tile("rubber", (176, 44, 38), (5, 4), (.7, 2))
    tile("plush", (126, 122, 118), (.8, 10), (2.5, 6))
    tile("leather", (112, 66, 36), (12, 6), (2.2, 3), (.6, 3))
    t = tile("leather2", (96, 55, 30), (9, 7), (.7, 4))
    for k in (10, 117):                                                    # rows of stitches along both edges
        t[k - 1:k + 2][:, (np.arange(128) % 9) < 6] = (214, 190, 142)
    tile("fleece", (220, 208, 186), (2.6, 8), (1.0, 6))
    t = tile("strap", (66, 38, 22), (6, 5), (.6, 3))
    t[:, 8:11][(np.arange(128) % 9) < 6] = (200, 176, 130)
    t[:, 117:120][(np.arange(128) % 9) < 6] = (200, 176, 130)
    tile("pink", (206, 138, 132), (4, 4))
    t = tile("blue", (52, 92, 160), (4, 4))
    t[(np.arange(128) % 42) < 12] = (226, 222, 208)
    tile("metal", (186, 176, 150), (7, 9), (1, 3))
    tile("glaze", (58, 88, 104), (6, 3))
    food = tile("food", (96, 62, 38))
    for _ in range(420):
        cx, cy, r = rng.integers(0, 128), rng.integers(0, 128), rng.uniform(4, 6)
        yy, xx = np.mgrid[0:128, 0:128]
        d = np.hypot((xx - cx + 64) % 128 - 64, (yy - cy + 64) % 128 - 64)
        m = d < r
        food[m] = np.array([138, 92, 54]) * rng.uniform(.8, 1.15) * (1 - .35 * (d[m] / r) ** 2)[:, None]
    tile("water", (120, 146, 152), (9, 5))
    tile("dark", (24, 22, 22), (3, 2))
    tile("yellow", (222, 176, 48), (4, 4))
    Image.fromarray(np.clip(im, 0, 255).astype("uint8")).save(os.path.join(OUT, "pet_toys.jpg"), quality=91)


class Part:
    def __init__(self, name):
        self.name, self.v, self.f, self.uv = name, [], [], []

    def grid(self, tile, rows, closed=False, m=.03, rep=1):
        """Rows of points, joined into a skin; the tile lies once over the whole of it, or goes round it rep times,
        every other one mirrored so no edge shows (rep must divide the columns)."""
        u0, v0, u1, v1 = box(tile, m)
        s, R, C = len(self.v), len(rows), len(rows[0])
        for r in rows:
            self.v += [tuple(p) for p in r]
        for i in range(R - 1):
            for k in range(C if closed else C - 1):
                k2 = (k + 1) % C
                self.f.append((s + i * C + k, s + i * C + k2, s + (i + 1) * C + k2, s + (i + 1) * C + k))
                n = C if closed else C - 1
                h = n // rep
                u = [abs((a + h) % (2 * h) - h) / h if rep > 1 else a / n for a in (k, k + 1)]
                self.uv.append([(u0 + (u1 - u0) * u[a - k], v0 + (v1 - v0) * b / (R - 1)) for a, b in ((k, i), (k + 1, i), (k + 1, i + 1), (k, i + 1))])

    def ball(self, tile, c, r, sq=(1, 1, 1), sides=20, rings=11):
        rows = []
        for i in range(rings):
            a = -math.pi / 2 + math.pi * i / (rings - 1)
            q = max(1e-4, math.cos(a))
            rows.append([(c[0] + r * sq[0] * q * math.cos(2 * math.pi * k / sides), c[1] + r * sq[1] * q * math.sin(2 * math.pi * k / sides), c[2] + r * sq[2] * math.sin(a)) for k in range(sides)])
        self.grid(tile, rows, True)

    def tube(self, tile, pts, r, sides=8):
        """A round cord along points; r one number or one for each point."""
        P = np.array(pts, float)
        rs = np.broadcast_to(np.array(r, float), (len(P),))
        rows, side = [], None
        for i, p in enumerate(P):
            d = P[min(i + 1, len(P) - 1)] - P[max(i - 1, 0)]
            d /= np.linalg.norm(d) + 1e-9
            if side is None:
                side = np.cross(d, (0, 0, 1) if abs(d[2]) < .9 else (1, 0, 0))
            side = side - d * (side @ d)
            side /= np.linalg.norm(side)
            up = np.cross(side, d)
            rows.append([p + rs[i] * (side * math.cos(2 * math.pi * k / sides) - up * math.sin(2 * math.pi * k / sides)) for k in range(sides)])
        self.grid(tile, rows, True)

    def disc(self, tile, r, sides=28, dome=.004):
        rows = [[(r * q * math.cos(2 * math.pi * k / sides), r * q * math.sin(2 * math.pi * k / sides), dome * (1 - q * q)) for k in range(sides)] for q in (1, .7, .4, .001)]
        s = len(self.uv)
        self.grid(tile, rows, True)
        u0, v0, u1, v1 = box(tile)
        for n in range(s, len(self.uv)):
            self.uv[n] = [((u0 + u1) / 2 + (u1 - u0) * .5 * self.v[j][0] / r, (v0 + v1) / 2 + (v1 - v0) * .5 * self.v[j][1] / r) for j in self.f[n]]

    def out(self):
        me = bpy.data.meshes.new(self.name)
        me.from_pydata(self.v, [], self.f)
        layer = me.uv_layers.new(name="UVMap")
        for poly, quad in zip(me.polygons, self.uv):
            poly.use_smooth = True
            for li, uv in zip(poly.loop_indices, quad):
                layer.data[li].uv = uv
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        for o in bpy.data.objects:
            o.select_set(o == ob)
        bpy.context.view_layer.objects.active = ob
        bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, self.name + ".fbx"), use_selection=True, object_types={"MESH"},
                                 apply_scale_options="FBX_SCALE_ALL", bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False)
        return ob


BACK = .30                                                                # how round a horse's back is behind the saddle (radius)


def arch(x):
    return -x * x / (2 * BACK)


def pouch():
    """Open at the top, 36 cm wide, 40 cm long and 21 cm deep, its foot shaped to the horse's back; a pad lies under it, a fleece roll
    goes round its mouth and two straps go down to the pad's ends. Blender front (the horse's head) is -y."""
    p = Part("PetPouch")
    W, L, H, n = .18, .20, .21, 40
    loop = []
    for k in range(n):                                                   # a rectangle with round corners
        a = 2 * math.pi * k / n
        c, s = math.cos(a), math.sin(a)
        q = (abs(c) ** 5 + abs(s) ** 5) ** (-1 / 5)
        loop.append((c * q, s * q))
    bulge = lambda t: 1 + .07 * math.sin(math.pi * min(1, t * 1.15))
    zz = lambda x, t: arch(x) * (1 - t) + .012 + (H - .012) * t
    rows = [[(x * W * bulge(t), y * L * bulge(t), zz(x * W, t)) for x, y in loop] for t in (0, .12, .3, .5, .7, .86, 1)]
    p.grid("leather", rows, True, rep=8)
    p.grid("fleece", [[(x * W * q, y * L * q, zz(x * W, t)) for x, y in loop] for q, t in ((1.0, 1), (.93, .97), (.92, .5), (.91, .16))], True, rep=8)
    p.grid("fleece", [[(x * W * q, y * L * q, max(zz(x * W * q, .16), .03)) for x, y in loop] for q in (.91, .5, .01)], True)
    roll = []
    for i in range(9):
        a = 2 * math.pi * i / 8
        q = .965 + .10 * math.cos(a)
        roll.append([(x * W * q, y * L * q, H + .016 * math.sin(a)) for x, y in loop])
    p.grid("fleece", roll, True, rep=20)
    # the pad, a finger thick, hanging down both flanks
    xs = np.linspace(-.27, .27, 19)
    for dz, flip in ((.012, 1), (.002, -1)):
        p.grid("leather2", [[(x, y * flip, arch(x) + dz) for x in xs] for y in (-.235, 0, .235)])
    for y in (-.235, .235):
        p.tube("leather2", [(x, y, arch(x) + .007) for x in xs], .0065, 8)
    for x in (-.27, .27):
        p.tube("leather2", [(x, y, arch(x) + .007) for y in (-.235, 0, .235)], .0065, 8)
    # two straps over the pouch's sides to the pad, each with a buckle
    for sx in (-1, 1):
        for y in (-.09, .09):
            path = [(W * bulge(t) + .006, zz(W, t)) for t in (.92, .7, .5, .3, .12)] + [(.205, arch(.205) + .018), (.25, arch(.25) + .018)]
            p.grid("strap", [[(sx * a, y + sx * d, b) for d in (.013, -.013)] for a, b in path])
            a, b = path[2]
            for (y0, z0), (y1, z1) in (((-.018, -.014), (.018, -.014)), ((.018, -.014), (.018, .014)), ((.018, .014), (-.018, .014)), ((-.018, .014), (-.018, -.014))):
                p.tube("metal", [(sx * (a + .003), y + y0, b + z0), (sx * (a + .003), y + y1, b + z1)], .0028, 6)
    # a small pocket behind, with a flap
    y = L * bulge(.45)
    face = lambda x, z, d: (x, y + d * (1 - (x / .1) ** 4), z)
    xs = np.linspace(-.1, .1, 11)
    p.grid("leather2", [[face(x, z, d) for x in xs[::-1]] for z, d in ((.05, .004), (.055, .024), (.1, .03), (.135, .03))])
    p.grid("leather", [[face(x, z, d) for x in xs[::-1]] for z, d in ((.105 - 0, .034), (.13, .036), (.15, .028), (.158, .002))])
    p.ball("metal", (0, y + .037, .112), .007)
    return p


def main():
    os.makedirs(OUT, exist_ok=True)
    bpy.ops.wm.read_factory_settings(use_empty=True)
    picture()
    p = Part("PetBall")
    p.ball("felt", (0, 0, 0), .034, sides=24, rings=15)
    p.out()
    p = Part("PetBone")
    ys = np.linspace(-.055, .055, 7)
    p.tube("rubber", [(0, y, 0) for y in ys], [.017 - .004 * math.cos(y / .055 * math.pi / 2) for y in ys], 14)
    for e in (-1, 1):
        for f in (-1, 1):
            p.ball("rubber", (f * .016, e * .064, 0), .021, sides=16, rings=9)
    p.out()
    p = Part("PetBell")
    p.ball("blue", (0, 0, 0), .024, sides=20, rings=11)
    p.out()
    p = Part("PetMouse")
    rows = []
    for i in range(12):
        t = i / 11
        r = .021 * math.sin(math.pi * min(1, .04 + t * .95)) ** .6 * (.45 + .55 * t)
        rows.append([(1.0 * r * math.cos(2 * math.pi * k / 16), -.042 + .082 * t, .004 + max(-.003, .019 + r * 1.05 * math.sin(2 * math.pi * k / 16) - .004)) for k in range(16)])
    p.grid("plush", rows, True)
    for e in (-1, 1):
        p.ball("pink", (e * .013, -.014, .037), .0095, (1, .35, 1), 12, 7)
        p.ball("dark", (e * .0085, -.031, .027), .0026, sides=8, rings=5)
    p.ball("pink", (0, -.043, .020), .0032, sides=8, rings=5)
    p.tube("pink", [(.012 * math.sin(t * 5), .036 + .075 * t, .010 - .004 * t) for t in np.linspace(0, 1, 10)], .0022, 6)
    p.out()
    p = Part("PetBowl")
    prof = [(.105, 0), (.12, .012), (.108, .055), (.104, .062), (.098, .058), (.088, .02), (.06, .014), (.001, .013)]
    p.grid("glaze", [[(r * math.cos(2 * math.pi * k / 28), r * math.sin(2 * math.pi * k / 28), z) for k in range(28)] for r, z in prof], True)
    p.out()
    for name, tile, dome in (("PetKibble", "food", .008), ("PetSip", "water", 0)):
        p = Part(name)
        p.disc(tile, .0945, dome=dome)
        p.out()
    pouch().out()
    if len(sys.argv) > sys.argv.index("--") + 2:
        bpy.ops.wm.save_as_mainfile(filepath=sys.argv[-1])
    sys.stdout.flush()
    os._exit(0)


if __name__ == "__main__":
    main()
