"""The pet bags sold at the clothing shops (B1795): one picture for each style, which the saddle pouch (build_pet_toys.py) and the
backpack both wear, and the backpack itself, once for each rider because its straps lie on that rider's shoulders.

    python Tools/pets/build_pet_bags.py -- Assets/Pets/Resources/Pets/Bags Assets/People/Art/Models [--pictures-only]

The pictures keep the layout of pet_toys.jpg (4 by 4 tiles), at twice its size. The backpack is saved in the space of the rider's
spine_03 bone at rest (Blender: front -y), and Pets.PetPack hangs it there.
"""
import math
import os
import sys

import bpy
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree
from PIL import Image, ImageFilter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_pet_toys as toys  # noqa: E402  (reads OUT from the same command line)

OUT = toys.OUT
S = 256                                                                    # a tile in the 1024 px picture
rng = np.random.default_rng(5)

# spine_03 at rest, and the height of the top of the bag: under the nape, level with the top of the shoulders
RIDERS = {"F": dict(spine=(0, -.007, 1.172), top=1.425, back=.102), "M": dict(spine=(0, .021, 1.236), top=1.535, back=.099)}


# ------------------------------------------------------------------------------------------------ the pictures

def noise(blur, w=S, h=S):
    a = Image.fromarray((rng.random((h * 3, w * 3)) * 255).astype("uint8")).filter(ImageFilter.GaussianBlur(blur))
    a = np.asarray(a, "f4")[h:2 * h, w:2 * w]
    return ((a - a.mean()) / (a.std() + 1e-6))[..., None]


def leather(rgb, k=1.0):
    """Hide: broad cloudy shade, fine pebbled grain and a few creases."""
    a = np.zeros((S, S, 3), "f4") + rgb
    v = max(rgb) / 110.0
    a += noise(24) * 5 * k * v + noise(5) * 2.5 * k * v
    grain = noise(1.5)
    return a + np.where(grain < -.9, -7 * v, grain * 1.6 * v) + noise(.7) * 1.8 * v


def cloth(rgb, k=1.0):
    """Woven canvas: over and under, a little uneven."""
    y, x = np.mgrid[0:S, 0:S]
    weave = (((x // 2 + y // 2) % 2) * 2 - 1)[..., None]
    a = np.zeros((S, S, 3), "f4") + rgb
    v = .35 + max(rgb) / 160.0
    return a + weave * 3.2 * k * v + noise(18) * 3.5 * v + noise(.8) * 3 * v


def plaid():
    """Buffalo check in brushed wool: red and black, the crossings darker."""
    y, x = np.mgrid[0:S, 0:S]
    a, b = (x // 32) % 2, (y // 32) % 2
    t = ((x + y) // 2) % 2                                                  # the twill where a dark and a red thread cross
    red, dark, mix = np.array((150, 26, 28.)), np.array((26, 22, 23.)), np.array((84, 22, 24.))
    im = np.where((a + b == 0)[..., None], red, np.where((a + b == 2)[..., None], dark, mix + (t * 14 - 7)[..., None]))
    return im + noise(.9) * 5 + noise(14) * 3


def blanket():
    """A Western saddle blanket: bands and stepped diamonds in turquoise, rust, cream and black, woven crosswise."""
    y, x = np.mgrid[0:S, 0:S]
    teal, rust, cream, black, sand = [np.array(c, "f4") for c in ((34, 118, 122), (158, 66, 36), (218, 202, 168), (34, 29, 28), (186, 142, 88))]
    im = np.zeros((S, S, 3), "f4") + teal
    row = y // 4 * 4
    for y0, y1, c in ((0, 20, black), (20, 28, cream), (28, 44, rust), (44, 52, cream), (204, 212, cream), (212, 228, rust), (228, 236, cream), (236, 256, black)):
        im[(row >= y0) & (row < y1)] = c
    for cx in (0, 64, 128, 192, 256):
        d = np.abs(x // 4 * 4 + 2 - cx) + np.abs(row + 2 - 128)
        for r, c in ((58, black), (52, cream), (42, rust), (28, sand), (14, black)):
            im[(d < r) & (row >= 52) & (row < 204)] = c
    rib = np.sin(y * math.pi / 2)[..., None]
    return im + rib * 5 + noise(.8) * 5 + noise(16) * 3


def quilt():
    """Rose cotton, stitched in diamonds, puffed between the seams."""
    y, x = np.mgrid[0:S, 0:S]
    p = S / 4
    u, v = ((x + y) / p) % 1, ((x - y) / p) % 1
    puff = np.minimum(np.minimum(u, 1 - u), np.minimum(v, 1 - v)) * 2
    im = np.array((178, 104, 114.)) * (.74 + .32 * np.clip(puff * 1.7, 0, 1) ** .6)[..., None]
    return im + noise(.8) * 3 + noise(20) * 3


def tooled():
    """Saddle tan, stamped with a basket weave, darker in the cuts."""
    y, x = np.mgrid[0:S, 0:S]
    c = 32
    odd = ((x // c + y // c) % 2).astype(bool)
    a, b = np.where(odd, x % c, y % c), np.where(odd, y % c, x % c)
    lines = (a % 8 < 2) & (b > 3) & (b < c - 4)
    edge = (b < 2) | (b > c - 3)
    im = leather((158, 98, 52), .8)
    im -= (lines * 26 + edge * 40)[..., None]
    im += (((a % 8) == 3) & ~edge)[..., None] * 12
    return im


def stitched(a, rgb, edges, along):
    a = a.copy()
    dash = (np.arange(S) % 14) < 9
    for e in edges:
        if along == "x":
            a[e - 1:e + 2, dash] = rgb
            a[e + 2:e + 4, dash] *= .7
        else:
            a[dash, e - 1:e + 2] = rgb
            a[dash, e + 2:e + 4] *= .7
    return a


BRASS, STEEL = (176, 142, 78), (168, 168, 166)
WOOL, GRAYWOOL = (214, 202, 180), (150, 146, 142)
# name: body, panels and pad, straps, thread, buckles, fleece
STYLES = {
    "brown": (lambda: leather((112, 66, 36)), lambda: leather((92, 53, 29)), (60, 35, 21), (206, 180, 132), BRASS, WOOL),
    "black": (lambda: leather((36, 33, 32)), lambda: leather((28, 26, 26)), (20, 18, 18), (128, 122, 114), STEEL, GRAYWOOL),
    "tooled": (tooled, lambda: leather((132, 78, 40)), (92, 52, 27), (226, 204, 160), BRASS, WOOL),
    "plaid": (plaid, lambda: leather((38, 32, 30)), (30, 25, 23), (150, 60, 50), STEEL, WOOL),
    "navy": (lambda: cloth((38, 52, 82)), lambda: cloth((31, 42, 68)), (98, 58, 32), (196, 186, 160), BRASS, WOOL),
    "blanket": (blanket, lambda: leather((104, 60, 33)), (70, 41, 24), (214, 190, 142), BRASS, WOOL),
    "rose": (quilt, lambda: cloth((150, 84, 95)), (118, 82, 60), (236, 220, 208), BRASS, WOOL),
}


def picture(style):
    body, panel, strap, thread, metal, wool = STYLES[style]
    im = np.zeros((S * 4, S * 4, 3), "f4") + 60

    def put(name, a):
        c, r = toys.TILES[name]
        im[r * S:r * S + S, c * S:c * S + S] = a

    put("leather", body())
    put("leather2", stitched(panel(), thread, (20, 235), "x"))
    put("strap", stitched(leather(strap), thread, (18, 237), "y"))
    y = noise(3) * 9 + noise(1.2) * 7
    put("fleece", np.zeros((S, S, 3), "f4") + wool + y)
    put("metal", np.zeros((S, S, 3), "f4") + metal + noise(14) * 9 + noise(1) * 3)
    put("dark", np.zeros((S, S, 3), "f4") + (26, 24, 24) + noise(2) * 2)
    Image.fromarray(np.clip(im, 0, 255).astype("uint8")).save(os.path.join(OUT, "bag_%s.jpg" % style), quality=88)


# ------------------------------------------------------------------------------------------------ the backpack

def torso(models, rider):
    """The rider's shirts as one surface, and a ray from inside that gives the outermost cloth near the body."""
    bpy.ops.import_scene.fbx(filepath=os.path.join(models, "Rider_%s.fbx" % rider))
    v, f = [], []
    for o in list(bpy.data.objects):
        if o.type == "MESH" and o.name in ("Shirt_Sweater", "Shirt_Tee", "Shirt_Button"):
            s = len(v)
            v += [o.matrix_world @ p.co for p in o.data.vertices]
            f += [[s + i for i in p.vertices] for p in o.data.polygons]
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o)
    tree = BVHTree.FromPolygons(v, f)

    def out(c, d):
        c, d = Vector(c), Vector(d).normalized()
        far, at = None, c
        for _ in range(8):
            hit = tree.ray_cast(at, d, .3)[0]
            if hit is None or (far is not None and (hit - far).length > .03):
                break
            far, at = hit, hit + d * .0005
        return far
    return out


def smooth(p, times=3):
    p = np.array(p, float)
    for _ in range(times):
        p[1:-1] = p[1:-1] * .5 + (p[:-2] + p[2:]) * .25
    return p


def ribbon(part, tile, path, wide, normals, thick=.007):
    """A flat padded strap along a path; both faces and both edges."""
    P, Nn = np.array(path, float), np.array(normals, float)
    rows = []
    for i, p in enumerate(P):
        d = P[min(i + 1, len(P) - 1)] - P[max(i - 1, 0)]
        n = Nn[i] - d * (Nn[i] @ d) / (d @ d)
        n /= np.linalg.norm(n)
        s = np.cross(d / np.linalg.norm(d), n)
        w = wide[i] if hasattr(wide, "__len__") else wide
        ring = [(-1, 0), (-.86, 1), (0, 1.25), (.86, 1), (1, 0), (.86, -.1), (0, -.1), (-.86, -.1)]
        rows.append([p + s * a * w / 2 + n * b * thick for a, b in ring])
    part.grid(tile, rows, True, rep=2)


def backpack(models, rider):
    r = RIDERS[rider]
    out = torso(models, rider)
    p = toys.Part("PetPack" + rider)
    W, D, H, n = .165, .105, .37, 48                                       # half its width and depth, its height
    top, y0 = r["top"] - .055, r["back"]
    mid = y0 + D
    loop = []
    for k in range(n):
        a = 2 * math.pi * k / n
        c, s = math.cos(a), math.sin(a)
        q = (abs(c) ** 4 + abs(s) ** 4) ** (-1 / 4)
        loop.append((c * q, s * q))

    def at(x, y, t, puff=1.0):
        """t 0 is the foot, 1 the rim. Flat against the back, full toward the rear, narrower at the rim."""
        fat = (1 + .09 * math.sin(math.pi * min(1, t * 1.05)) - .03 * t) * puff
        yy = y * D * (fat * 1.08 if y > 0 else puff)
        return (x * W * fat, mid + yy, top - H + H * t)

    foot = [[at(x, y, 0, q)[:2] + (top - H + .03 * (q / .96) ** 6 - .03,) for x, y in loop] for q in (.01, .5, .8, .9, .96)]
    p.grid("leather2", foot, True)
    p.grid("leather2", [[(at(x, y, t, .96 + .04 * min(1, t / .06))) for x, y in loop] for t in (0, .03, .08, .15, .22)], True, rep=8)
    p.grid("leather", [[at(x, y, t) for x, y in loop] for t in (.22, .3, .4, .52, .64, .76, .88, 1)], True, rep=8)
    p.tube("strap", [at(x, y, .22, 1.004) for x, y in loop + loop[:1]], .0045, 6)
    # The lining keeps a finger's width off the leather all the way round: along the rider's back the two once lay in the same place and
    # flickered through each other (B1860). Its floor is a cushion a hand below the rim, and a pet sinks into it.
    p.grid("fleece", [[at(x, y, t, q) for x, y in loop] for q, t in ((.99, 1), (.91, .97), (.88, .9), (.88, .70))], True, rep=8)
    p.grid("fleece", [[np.array(at(x, y, .70, q)) + (0, 0, .02 * (1 - (q / .88) ** 2)) for x, y in loop] for q in (.88, .66, .44, .22, .01)], True, rep=8)
    roll = []
    for i in range(9):
        a = 2 * math.pi * i / 8
        q = .97 + .075 * math.cos(a)
        roll.append([tuple(np.array(at(x, y, 1, q)) + (0, 0, .015 * math.sin(a))) for x, y in loop])
    p.grid("fleece", roll, True, rep=24)

    # the pocket on the rear, with its flap, strap and buckle
    def rear(x, z, d):
        t = (z - top + H) / H
        k = abs(x / W) / (1 + .09 * math.sin(math.pi * min(1, t * 1.05)) - .03 * t)
        y = (1 - min(.98, k) ** 4) ** .25
        return (x, at(0, y, t)[1] + d, z)

    base = top - H
    xs = np.linspace(-.112, .112, 15)
    side = lambda x: (1 - (abs(x) / .1125) ** 6)
    p.grid("leather", [[rear(x, base + z, .002 + d * side(x)) for x in xs[::-1]] for z, d in ((.045, 0), (.05, .026), (.08, .036), (.13, .038), (.18, .034), (.195, .03))])
    p.grid("leather2", [[rear(x, base + z - .02 * (1 - (x / .112) ** 2) * k, .004 + d * side(x)) for x in xs[::-1]] for z, d, k in ((.135, .040, 1), (.16, .042, .8), (.19, .040, .5), (.212, .026, .2), (.222, 0, 0))])
    p.grid("strap", [[rear(x, base + z, d) for x in (.012, 0, -.012)] for z, d in ((.085, .041), (.115, .046), (.14, .049), (.17, .050), (.195, .047), (.214, .03))])

    def buckle(c, w, h, face):
        c, (sx, sz) = np.array(c), face
        q = [c + np.array(sx) * a * w + np.array(sz) * b * h for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1), (-1, -1))]
        for a, b in zip(q, q[1:]):
            p.tube("metal", [a, b], .0022, 6)
    buckle(rear(0, base + .112, .050), .017, .012, ((1, 0, 0), (0, 0, 1)))
    # two small side pockets
    for e in (-1, 1):
        zs = ((.05, 0), (.056, .02), (.09, .028), (.14, .026), (.152, .022), (.15, .004))
        rows = []
        for z, d in zs:
            t = z / H
            row = []
            for a in np.linspace(-.062, .062, 9):
                x0 = at(1, 0, t)[0]
                row.append((e * (x0 * (1 - abs(a / D) ** 4) ** .25 + .001 + d * (1 - (abs(a) / .0625) ** 4)), mid + a * e, base + z))
            rows.append(row)
        p.grid("leather2", rows)
    # a carrying loop at the nape
    p.tube("strap", [(.045 * math.cos(a), y0 + .012, top + .004 + .042 * math.sin(a)) for a in np.linspace(math.pi, 0, 13)], .0055, 8)

    # the shoulder straps: out of the back under the rim, over the shoulder, down the chest and around under the arm to the foot
    for e in (-1, 1):
        path, nor = [], []
        z0 = r["top"]
        for deg in np.linspace(136, 28, 18):
            f = (136 - deg) / 108
            a = math.radians(deg)
            d = (0, -math.cos(a), math.sin(a))
            c = (.082 + .012 * math.sin(f * math.pi), -.02, z0 - .10)
            h = out(c, d)
            if h is None:
                continue
            path.append(np.array(h) + np.array(d) * .004)
            nor.append(d)
        for k, z in enumerate(np.linspace(path[-1][2] - .02, z0 - .20, 6)):    # down the chest, sliding outward
            x = .087 + .028 * ((k + 1) / 6) ** 1.6
            h = out((x, -.02, z), (0, -1, 0))
            path.append(np.array(h) + (0, -.004, 0)), nor.append((0, -1, 0))
        z1 = z0 - .20
        for k, deg in enumerate((-48, -30, -12, 6, 24, 40)):                   # around the ribs, under the arm
            a = math.radians(deg)
            d = (math.cos(a), math.sin(a), 0)
            h = out((.02, -.02, z1 - .022 * (k + 1)), d)
            path.append(np.array(h) + np.array(d) * .004), nor.append(d)
        path.append(np.array((W * .86, y0 + .006, base + .035)))
        nor.append((1, 0, 0))
        path.insert(0, np.array((path[0][0], y0 - .004, top - .03)))
        nor.insert(0, (0, .3, 1))
        path = smooth(path, 2)
        for i in range(1, 19):                                             # smoothing pulls the bends in: back out onto the cloth
            c = np.array((path[i][0], -.02, z0 - .10))
            d = path[i] - c
            h = out(c, d)
            if h is not None and np.linalg.norm(np.array(h) - c) + .003 > np.linalg.norm(d):
                path[i] = c + d / np.linalg.norm(d) * (np.linalg.norm(np.array(h) - c) + .003)
        m = len(path)
        wide = [.046 if i < 19 else max(.022, .046 - .008 * (i - 18)) for i in range(m)]
        nor = [np.array(q, float) * (e, 1, 1) for q in smooth(nor, 2)]
        path = path * (e, 1, 1)
        ribbon(p, "strap", path if e > 0 else path, wide, nor)
        i = 23
        t = path[i + 1] - path[i - 1]
        t /= np.linalg.norm(t)
        nn = nor[i] / np.linalg.norm(nor[i])
        buckle(path[i] + nn * .009, .017, .012, (tuple(np.cross(t, nn)), tuple(t)))
    p.v = [tuple(np.array(q, float) - r["spine"]) for q in p.v]
    return p


def main():
    args = sys.argv[sys.argv.index("--") + 1:]
    os.makedirs(OUT, exist_ok=True)
    for style in STYLES:
        picture(style)
    if "--pictures-only" not in args:
        for rider in RIDERS:
            bpy.ops.wm.read_factory_settings(use_empty=True)
            backpack(args[1], rider).out()
    sys.stdout.flush()
    os._exit(0)


if __name__ == "__main__":
    main()
