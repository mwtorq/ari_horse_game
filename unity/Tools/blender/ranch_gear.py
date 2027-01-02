"""The ranch's larger gear, rebuilt because it looked like toys (B1984): the wheelbarrow and its load, the auto-care machine in
the food room, each stall's feeder and drinking bowl, and the stall name plates.

    python3 -I Tools/blender/ranch_gear.py Assets/Ranch/Art            makes the models again in place
    python3 -I Tools/blender/ranch_gear.py Assets/Ranch/Art texture    makes br_galv, br_ash, br_feed and br_brass _diff.jpg

build_barnrooms.py and build_stall_plate.py call dress() themselves. Places, sizes and names stay as they were.
"""
import json, math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

TILES = {"br_galv": .8, "br_barrow": .7, "br_manure": .45, "br_grain": .25, "br_dung": .12, "stall_boards": 2.0}


class Gear:
    """Small shape tools over one mesh. Every shape gets its UVs at once."""

    def __init__(self, bm, uv, slot):
        self.bm, self.uv, self.slot, self.rnd = bm, uv, slot, random.Random(1984)

    def face(self, vs, mat, smooth=True, uvs=None):
        f = self.bm.faces.new(vs)
        f.material_index, f.smooth = self.slot(mat), smooth
        f.normal_update()
        if uvs is None:
            k = max(range(3), key=lambda i: abs(f.normal[i]))
            a, b = [(1, 2), (0, 2), (0, 1)][k]
            t = TILES.get(mat, 1.0)
            uvs = [(v.co[a] / t, v.co[b] / t) for v in vs]
        for l, c in zip(f.loops, uvs):
            l[self.uv].uv = c
        return f

    def rings(self, rows, mat, sharp=False, closed=True, uvs=None):
        """Joins rows of points. sharp: each band has its own points, so its edges stay crisp."""
        from mathutils import Vector
        new = lambda r: [self.bm.verts.new(Vector(p)) for p in r]
        V = None if sharp else [new(r) for r in rows]
        out = []
        for i in range(len(rows) - 1):
            a, b = (new(rows[i]), new(rows[i + 1])) if sharp else (V[i], V[i + 1])
            n = len(a)
            for j in range(n if closed else n - 1):
                k = (j + 1) % n
                out.append(self.face((a[j], a[k], b[k], b[j]), mat, True, None if uvs is None else uvs(i, j)))
        return out

    def cap(self, row, mat, flip=False):
        from mathutils import Vector
        vs = [self.bm.verts.new(Vector(p)) for p in row]
        return self.face(vs[::-1] if flip else vs, mat, False)

    def lathe(self, prof, at, axis, mat, seg=24, sharp=False):
        """prof: (radius, height along the axis), from one end to the other, outside on the right-hand side."""
        from mathutils import Vector
        z = Vector(axis).normalized()
        x = z.orthogonal().normalized()
        y = z.cross(x)
        c = Vector(at)
        rows = [[c + z * h + (x * math.cos(math.tau * k / seg) + y * math.sin(math.tau * k / seg)) * max(r, 1e-4) for k in range(seg)] for r, h in prof]
        return self.rings(rows, mat, sharp)

    def rod(self, at, axis, r, length, mat, seg=14, edge=.0):
        h, e = length / 2, edge
        prof = [(0, -h), (r - e, -h)] + ([(r, -h + e), (r, h - e)] if e else [(r, h)]) + [(r - e, h), (0, h)]
        return self.lathe(prof if e else [(0, -h), (r, -h), (r, h), (0, h)], at, axis, mat, seg, True)

    def sweep(self, pts, size, mat, power=8, n=16, along=None, ends=True, one=None, rope=0):
        """rope: pictures to the meter along a rope, whose picture goes once around it. one: a single place in the picture for the whole bar. A bar along points. size: (width, height) or one for each point; power 2 is round, 8 a bar with soft corners."""
        from mathutils import Vector
        P = [Vector(p) for p in pts]
        sizes = size if isinstance(size, list) else [size] * len(P)
        powers = power if isinstance(power, list) else [power] * len(P)
        rows, up, run, lens = [], None, 0.0, []
        for i, p in enumerate(P):
            t = (P[min(i + 1, len(P) - 1)] - P[max(i - 1, 0)]).normalized()
            if up is None:
                up = Vector((0, 0, 1)) if abs(t.z) < .9 else Vector((0, 1, 0))
            side = t.cross(up).normalized()
            up = side.cross(t).normalized()
            w, h = sizes[i][0] / 2, sizes[i][1] / 2
            row = []
            for k in range(n):
                a = math.tau * (k + .5) / n
                c, s = math.cos(a), math.sin(a)
                q = (abs(c) ** powers[i] + abs(s) ** powers[i]) ** (-1 / powers[i])
                row.append(p + side * (c * q * w) + up * (s * q * h))
            rows.append(row)
            run += (p - P[i - 1]).length if i else 0
            lens.append(run)
        if along:                                       # wood: the picture's grain runs up, a quarter meter wide
            o = self.rnd.random()
            uvs = lambda i, j: [(o + j / n * .55, o + lens[i]), (o + (j + 1) / n * .55, o + lens[i]), (o + (j + 1) / n * .55, o + lens[i + 1]), (o + j / n * .55, o + lens[i + 1])]
        elif rope:
            uvs = lambda i, j: [(j / n, lens[i] * rope), ((j + 1) / n, lens[i] * rope), ((j + 1) / n, lens[i + 1] * rope), (j / n, lens[i + 1] * rope)]
        else:
            uvs = (lambda i, j: [one] * 4) if one else None
        self.rings(rows, mat, uvs=uvs)
        if ends:
            for f in (self.cap(rows[0], mat, True), self.cap(rows[-1], mat)):
                for l in f.loops if one else ():
                    l[self.uv].uv = one

    def pipe(self, pts, r, mat, bend=.05, n=12):
        """A round pipe with rounded elbows."""
        self.sweep(rounded(pts, bend, 5, False), (2 * r, 2 * r), mat, 2, n)

    def box(self, c, size, mat, edge=.002):
        """A box with small chamfers."""
        x, y, z = (s / 2 for s in size)
        e = min(edge, x * .4, y * .4, z * .4)
        ring = lambda i, h: [(c[0] + a, c[1] + b, c[2] + h) for a, b in rect(x - i, y - i, e)]
        rows = [ring(e, -z), ring(0, -z + e), ring(0, z - e), ring(e, z)]
        for f in self.rings(rows, mat, True):
            f.smooth = False
        self.cap(rows[0], mat, True)
        self.cap(rows[-1], mat)

    def bolt(self, at, axis, r=.007, mat="metal_dark"):
        self.lathe([(r, 0), (r * .9, r * .35), (r * .5, r * .6), (0, r * .66)], at, axis, mat, 8)


def rect(x, y, e):
    return [(x - e, -y), (x, -y + e), (x, y - e), (x - e, y), (-x + e, y), (-x, y - e), (-x, -y + e), (-x + e, -y)]


def rounded(pts, r, k=5, closed=True):
    """Points with every corner cut to a curve."""
    from mathutils import Vector
    P = [Vector(p) for p in pts]
    out, n = [], len(P)
    for i, p in enumerate(P):
        if not closed and i in (0, n - 1):
            out.append(p)
            continue
        a, b = P[i - 1] - p, P[(i + 1) % n] - p
        d = min(r, a.length * .48, b.length * .48)
        a, b = p + a.normalized() * d, p + b.normalized() * d
        for j in range(k):
            t = j / (k - 1)
            out.append(a * (1 - t) ** 2 + p * (2 * t * (1 - t)) + b * t * t)
    return out


# ------------------------------------------------------------------ wheelbarrow
TOP = [(-.31, .38), (-.31, -.32), (-.18, -.6), (.18, -.6), (.31, -.32), (.31, .38)]
BOT = [(-.17, .25), (-.17, -.18), (-.1, -.28), (.1, -.28), (.17, -.18), (.17, .25)]
Z0, Z1 = .345, .64
AXLE = (-.72, .2)


def tray_ring(t, inset=0.0, z=None):
    """The tray's outline at height t (0 the floor, 1 the rim), rounded at the corners."""
    top, bot = rounded([(x, y, 0) for x, y in TOP], .085, 7), rounded([(x, y, 0) for x, y in BOT], .06, 7)
    h = Z0 + (Z1 - Z0) * t if z is None else z
    out = []
    for a, b in zip(top, bot):
        p = b.lerp(a, t)
        m = p.length or 1
        out.append((p.x * (1 - inset / m), p.y * (1 - inset / m), h))
    return out


def handle(y):
    """Middle of the right handle at y: (x, z)."""
    t = (y + .72) / 1.34
    return .075 + .195 * t, .2 + .16 * t


def barrow(g):
    steel = "br_barrow"
    hs = [0, .04, .12, .3, .5, .7, .88, 1]
    shape = lambda inset, lift: [tray_ring(0, .05 + inset, Z0 + lift), tray_ring(0, .016 + inset, Z0 + .003 + lift), tray_ring(.03, .004 + inset, Z0 + .014 + lift)] + \
        [tray_ring(t, inset) for t in hs[2:]]
    out, ins = shape(0, 0), shape(.004, .004)
    g.cap(out[0], steel, False)
    g.rings([r[::-1] for r in out], steel)
    g.cap(ins[0], steel, True)
    g.rings(ins, steel)
    lip = tray_ring(1, -.004)
    g.sweep(lip + lip[:2], (.021, .021), steel, 2, 10, ends=False)          # the rolled edge, on the tray's own edge
    for s in (-1, 1):
        ys = [-.79, -.45, -.1, .25, .5]
        pts = [(s * handle(y)[0], y, handle(y)[1]) for y in ys] + [(s * .268, .64, .364), (s * .277, .74, .396), (s * .284, .86, .44), (s * .289, .97, .48), (s * .291, 1.03, .503)]
        sizes = [(.036, .044)] * 7 + [(.038, .038), (.034, .034), (.033, .033)]
        g.sweep(pts, sizes, "br_handle", [7] * 6 + [6, 3, 2, 2], 16, along=True)
        g.sweep([(s * .2868, .915, .461), (s * .288, .94, .4695), (s * .289, .98, .4838), (s * .2912, 1.035, .505), (s * .2915, 1.045, .508)],
                [(.041, .041), (.0385, .0385), (.0385, .0385), (.0395, .0395), (.03, .03)], "mower_rubber_br", 2, 14)
        # one bent steel bar for each leg, flat on the ground, bolted up to the handle
        hx = lambda y: s * handle(y)[0]
        g.pipe([(hx(.42), .42, handle(.42)[1] - .015), (s * .238, .41, .0125), (s * .238, .25, .0125), (hx(.1), .1, handle(.1)[1] - .015)], .0115, "metal_dark", .06, 10)
        for y in (.42, .1):
            g.bolt((hx(y), y, handle(y)[1] + .021), (0, 0, 1), .009)
        # a flat brace from the handle up to the front of the tray
        x, z = handle(-.56)
        g.sweep([(s * (x - .004), -.6, handle(-.6)[1] + .024), (s * x, -.555, z + .026), (s * .118, -.452, .492), (s * .12, -.474, .52)], (.024, .004), "metal_dark", 8, 8)
        g.bolt((s * (x - .001), -.58, handle(-.58)[1] + .027), (0, 0, 1), .007)
        # the axle's bracket under the handle
        g.box((s * .078, AXLE[0], AXLE[1] - .02), (.006, .06, .05), "metal_dark")
    g.sweep([(-.238, .33, .13), (.238, .33, .13)], (.018, .004), "metal_dark", 8, 8)
    for s in (-1, 1):                                                        # the brace between the legs reaches both bars
        g.sweep([(s * .238, .41, .13), (s * .238, .33, .13), (s * .235, .19, .13)], (.004, .018), "metal_dark", 8, 8)
    z = handle(-.2)[1] + .02
    g.box((0, -.2, (z + Z0) / 2), (.33, .05, Z0 - z + .004), "br_handle")    # the block that levels the tray
    g.box((0, .2, Z0 - .006), (.44, .04, .012), "metal_dark")
    for x, y in ((-.11, .2), (.11, .2), (-.1, -.2), (.1, -.2)):
        g.bolt((x, y, Z0 + .004), (0, 0, 1), .008, steel)
    # the wheel: tire with a ribbed tread, dished steel rim, hub and axle
    at, side = (0, AXLE[0], AXLE[1]), (1, 0, 0)
    half = [(.128, .030), (.134, .039), (.150, .0445), (.168, .0445), (.185, .038), (.195, .029), (.197, .022), (.1915, .020), (.1915, .014), (.1985, .012), (.2, .005), (.1935, .003)]
    g.lathe([(r, -x) for r, x in half] + [(r, x) for r, x in half[::-1]], at, side, "mower_rubber_br", 44)
    dish = [(.1285, .031), (.126, .035), (.119, .033), (.113, .018), (.100, .011), (.062, .010), (.046, .020), (.029, .024)]
    for s in (-1, 1):
        g.lathe([(r, s * x) for r, x in (dish if s < 0 else dish[::-1])], at, side, "br_rim", 36)
        g.lathe([(r, s * x) for r, x in ([(.029, .022), (.027, .058), (.013, .060), (.0105, .088), (0, .089)][::-s])], at, side, "metal_dark", 18, True)


def load(g):
    """Muck heaped in the tray. The game flattens it toward z = .45 when there is less, so its edge fits the tray at any height."""
    size = lambda z: (z - Z0) / (Z1 - Z0)
    from mathutils import Vector, noise
    from straw_bed import PALE
    edge = tray_ring(size(.505), .004, .55)
    rows = [tray_ring(size(.478), .004, .50)[::-1], edge[::-1]]
    top = lambda x, y, r: .55 + .125 * (1 - r ** 2.3) + .05 * r ** .5 * noise.noise(Vector((x * 7, y * 7, 3))) * (1 - r ** 4) + .018 * noise.noise(Vector((x * 26, y * 26, 8))) * (1 - r ** 6)
    for r in (.93, .84, .73, .61, .48, .34, .2, .08):
        rows.append([(x * r, y * r - .06 * (1 - r), top(x * r, y * r, r)) for x, y, _ in edge[::-1]])
    g.rings([r[::-1] for r in rows], "br_manure")
    g.cap(rows[-1][::-1], "br_manure").smooth = True
    rnd = random.Random(4)

    def spot():
        while True:                                                         # anywhere on the heap, evenly
            x, y = rnd.uniform(-.24, .24), rnd.uniform(-.44, .32)
            r = max(abs(x) / .245, (y + .06) / .37 if y > -.06 else (-.06 - y) / .38, (abs(x) + max(0, -.2 - y) * .55) / .245)
            if r < .86:
                return x, y, top(x, y, r)
    for _ in range(46):                                                     # droppings, some half sunk
        x, y, z = spot()
        r = rnd.uniform(.02, .031)
        a = rnd.random() * 6.28
        g.lathe([(0, -.9 * r), (.62 * r, -.72 * r), (r * 1.02, -.1 * r), (.9 * r, .42 * r), (.5 * r, .8 * r), (0, .92 * r)], (x, y, z + r * rnd.uniform(-.2, .5)),
                (math.cos(a), math.sin(a), rnd.uniform(-.4, .4)), "br_dung", 9)
    for _ in range(70):                                                     # bedding that came along
        x, y, z = spot()
        a, h = rnd.random() * 6.28, rnd.uniform(.03, .085)
        d = (math.cos(a) * h, math.sin(a) * h)
        ends = []
        for s in (-1, 1):
            p = (x + d[0] * s, y + d[1] * s)
            r = min(1, max(abs(p[0]) / .245, abs(p[1] + .06) / .38))
            ends.append((p[0], p[1], max(z - .02, top(p[0], p[1], r)) + .004 + rnd.uniform(0, .01)))
        mid = [(a + b) / 2 for a, b in zip(*ends)]
        mid[2] = max(mid[2], z + .005)
        g.sweep([ends[0], mid, ends[1]], (.0042, .0026), "straw_damp", 4, 4, one=PALE[rnd.randrange(len(PALE))])


# ------------------------------------------------------------------ the auto-care machine
def machine(g):
    L = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Ranch", "Data", "barn_leanto.json")))
    wall, fl = L["x"][0] + .027, L["floor"]
    zinc, dark, white = "br_galv", "metal_dark", "br_pipe"
    X, Y, z0, z1, zt = wall + .62, 2.7, fl + 1.05, fl + 1.65, fl + 2.3
    square = lambda h, z, r=.035: [(p.x, p.y, z) for p in rounded([(X + a * h, Y + b * h, 0) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))], r, 4)]
    bead = lambda z: [(.5, z - .018), (.509, z - .008), (.509, z + .008), (.5, z + .018)]
    prof = [(.15, z0 - .02), (.16, z0), (.5, z1), (.516, z1), (.516, z1 + .035), (.5, z1 + .035)] + bead(z1 + .22) + bead(z1 + .42) + [(.5, zt - .04), (.514, zt - .04), (.514, zt)]
    g.rings([square(h, z) for h, z in prof], zinc, True)
    # lid: a shallow pan with a raised middle, hinges at the wall and a pull in front
    lid = [(.525, zt - .012), (.527, zt + .018), (.515, zt + .024), (.42, zt + .03), (.40, zt + .045)]
    g.rings([square(h, z) for h, z in lid], zinc, True)
    g.cap(square(*lid[-1]), zinc)
    for s in (-1, 1):
        g.box((X - .515, Y + s * .3, zt + .008), (.03, .09, .03), dark)
    g.pipe([(X + .525, Y - .08, zt + .005), (X + .565, Y - .08, zt + .005), (X + .565, Y + .08, zt + .005), (X + .525, Y + .08, zt + .005)], .006, dark, .02, 8)
    for s in (-1, 1):                                                       # bolts along the seam flange
        for k in range(6):
            t = -.42 + .168 * k
            g.bolt((X + s * .516, Y + t, z1 + .0175), (s, 0, 0), .007, zinc)
            g.bolt((X + t, Y + s * .516, z1 + .0175), (0, s, 0), .007, zinc)
    # a sight window on the room's side shows how full it is
    w = X + .5
    g.box((w + .006, Y - .3, z1 + .32), (.012, .075, .47), dark)
    g.box((w + .0135, Y - .3, z1 + .21), (.003, .045, .21), "br_grain", .0005)
    g.box((w + .0135, Y - .3, z1 + .43), (.003, .045, .2), "br_tank", .0005)
    for a in (-1, 1):                                                       # angle iron legs on bolted feet
        for b in (-1, 1):
            x, y, h = X + a * .485, Y + b * .485, z1 + .03 - fl
            g.box((x, y - b * .022, fl + h / 2), (.006, .05, h), zinc)
            g.box((x - a * .022, y, fl + h / 2), (.05, .006, h), zinc)
            g.box((x - a * .02, y - b * .02, fl + .004), (.1, .1, .008), zinc)
            for c in (-1, 1):
                g.bolt((x - a * .02 + c * .034, y - b * .02 + c * .034 * a * b, fl + .008), (0, 0, 1), .009)
    for a in (-1, 1):
        g.box((X + a * .48, Y, fl + .36), (.005, .95, .035), zinc)
        g.box((X, Y + a * .48, fl + .41), (.95, .005, .035), zinc)
    # throat with a slide gate, auger tube through the barn wall, and the gear motor that turns it
    za = z0 - .24
    g.rod((X, Y, z0 - .11), (0, 0, 1), .075, .2, zinc, 24)
    g.box((X + .05, Y, z0 - .05), (.34, .2, .012), zinc)
    g.box((X + .225, Y, z0 - .05), (.012, .12, .03), dark)
    a0, a1 = wall - .01, X + .13
    g.rod(((a0 + a1) / 2, Y, za), (1, 0, 0), .065, a1 - a0, zinc, 28)
    g.lathe([(.066, 0), (.1, 0), (.1, .012), (.078, .014), (.076, .05), (.066, .05)], (wall, Y, za), (1, 0, 0), dark, 28, True)
    for k in range(4):
        t = math.tau * (k + .5) / 4
        g.bolt((wall + .012, Y + .089 * math.cos(t), za + .089 * math.sin(t)), (1, 0, 0), .006, zinc)
    g.rod((X - .2, Y, za), (1, 0, 0), .07, .03, zinc, 28)
    g.lathe([(.05, 0), (.088, 0), (.088, .018), (.06, .02), (.06, .05)], (a1 - .005, Y, za), (1, 0, 0), dark, 28, True)
    fins = [(.05, 0), (.07, .004)]
    for k in range(7):
        h = .012 + k * .02
        fins += [(.07, h), (.078, h + .002), (.078, h + .007), (.07, h + .009)]
    g.lathe(fins + [(.07, .155), (.073, .157), (.073, .2), (.062, .212), (.02, .215), (0, .215)], (a1 + .04, Y, za), (1, 0, 0), "br_motor", 28, True)
    g.box((a1 + .11, Y - .005, za + .088), (.09, .075, .04), "br_motor", .006)
    # a molded water tank with ribs around it
    tx, ty = wall + .5, 1.15
    tank = [(0, .0), (.395, .0), (.413, .012), (.42, .035)]
    for h in (.28, .56, .84):
        tank += [(.42, h - .035), (.411, h - .02), (.411, h + .02), (.42, h + .035)]
    tank += [(.42, 1.06), (.413, 1.10), (.385, 1.145), (.32, 1.18), (.22, 1.2), (.205, 1.202)]
    g.lathe([(r, h) for r, h in tank], (tx, ty, fl), (0, 0, 1), "br_tank", 48)
    g.lathe([(.2, 1.19), (.2, 1.215), (.19, 1.218), (.188, 1.222), (.188, 1.25), (.18, 1.256), (.05, 1.26), (0, 1.26)], (tx, ty, fl), (0, 0, 1), "br_tank", 40, True)
    for k in range(20):
        t = math.tau * k / 20
        g.box((tx + .19 * math.cos(t), ty + .19 * math.sin(t), fl + 1.236), (.008, .008, .026), "br_tank", .001)
    # white pipe: out at the tank's foot, up the wall and through it; the supply comes back over the top
    px = wall + .045
    up = [(tx - .405, ty, fl + .16), (px, ty, fl + .16), (px, ty, fl + 1.8), (wall - .02, ty, fl + 1.8)]
    down = [(wall - .02, ty + .2, fl + 1.95), (tx - .12, ty + .2, fl + 1.95), (tx - .12, ty + .2, fl + 1.16)]
    g.rod((tx - .40, ty, fl + .16), (1, 0, 0), .036, .04, dark, 20)
    for pts in (up, down):
        g.pipe(pts, .018, white, .035, 14)
    for p, ax in (((px, ty, fl + .24), (0, 0, 1)), ((px, ty, fl + 1.72), (0, 0, 1)), ((px, ty, fl + 1.0), (0, 0, 1)), ((tx - .2, ty + .2, fl + 1.95), (1, 0, 0)),
                  ((tx - .12, ty + .2, fl + 1.87), (0, 0, 1))):
        g.rod(p, ax, .0235, .05, white, 18, .002)
    for p in ((wall + .004, ty, fl + 1.8), (wall + .004, ty + .2, fl + 1.95)):
        g.rod(p, (1, 0, 0), .04, .008, white, 24)
    for z in (.55, 1.4):
        g.box((wall + .012, ty, fl + z), (.024, .055, .02), dark)
        g.rod((px, ty, fl + z), (0, 0, 1), .0215, .014, dark, 18)
    g.rod((px, ty, fl + 1.0), (1, 0, 0), .024, .07, white, 18)               # the shut-off valve, with a red lever
    g.sweep([(px + .036, ty, fl + 1.0), (px + .045, ty, fl + 1.005), (px + .045, ty + .01, fl + 1.1)], (.018, .005), "br_rim", 6, 8)
    g.pipe([(wall + .04, 2.1, fl + 1.26), (wall + .05, 2.13, fl + 1.02), (wall + .16, 2.45, fl + .80), (a1 + .11, Y - .12, za + .05), (a1 + .11, Y - .04, za + .09)], .0095, dark, .14, 10)


def feeder(g):
    """One stall's feeder (drop pipe and steel pan) and its drinking bowl. x = 0 is the wall, the unit stands at -x."""
    zinc, dark = "br_galv", "metal_dark"
    y, z = -1.1, 1.0
    shape = lambda dx, dy, h, r, b=.014: [(p.x, p.y, h) for p in rounded([(-.012 - dx, y - dy, 0), (-b, y - dy, 0), (-b, y + dy, 0), (-.012 - dx, y + dy, 0)], r, 6)]
    out = [shape(.27, .17, z - .18, .05), shape(.285, .185, z - .176, .06), shape(.30, .195, z - .155, .07), shape(.365, .245, z - .004, .08)]
    lip = [shape(.372, .252, z - .008, .085), shape(.376, .256, z + .002, .085), shape(.368, .248, z + .008, .085, .017), shape(.358, .238, z + .002, .08, .024)]
    ins = [shape(.295, .19, z - .15, .07, .024)]
    g.cap(out[0], zinc, True)
    g.rings(out + lip + ins, zinc)
    rows = [shape(.33, .215, z - .075, .07, .024)]
    mid = (-.012 - .165, y)
    for r in (.8, .58, .34, .12):
        rows.append([(mid[0] + (a - mid[0]) * r, mid[1] + (b - mid[1]) * r, z - .075 + .03 * (1 - r ** 2) + .004 * math.sin(a * 90 + b * 70)) for a, b, _ in rows[0]])
    g.rings(rows, "br_grain")
    g.cap(rows[-1], "br_grain").smooth = True
    for s in (-1, 1):                                                       # straps that carry the pan
        g.box((-.006, y + s * .17, z - .03), (.012, .035, .3), dark)
        g.bolt((-.012, y + s * .17, z + .09), (-1, 0, 0), .008, zinc)
    x = -.085
    g.pipe([(x, y, 3.75), (x, y, 1.38), (-.17, y, 1.16)], .05, zinc, .09, 24)
    g.lathe([(.046, 0), (0, .0005)], (-.1704, y, 1.159), (-.36, 0, -.93), "br_tank", 24)            # the open end is dark
    g.rod((x, y, 1.46), (0, 0, 1), .056, .05, zinc, 24)
    g.rod((x, y, 2.6), (0, 0, 1), .054, .06, zinc, 24)
    for h in (1.75, 2.9):
        g.box((-.016, y, h), (.032, .15, .03), dark)
        g.rod((x, y, h), (0, 0, 1), .0535, .03, dark, 24)
    # drinking bowl: cast iron, with a back plate and the paddle a horse pushes
    c = (-.172, 1.0, .84)
    g.lathe([(0, 0), (.055, 0), (.085, .012), (.118, .045), (.146, .1), (.158, .155), (.163, .158), (.163, .168), (.156, .171), (.148, .166), (.138, .11), (.105, .05), (.05, .026), (0, .024)],
            c, (0, 0, 1), "br_bowl", 32)
    g.lathe([(.1445, .142), (0, .1421)], c, (0, 0, 1), "trough_water", 32)
    g.box((-.009, 1.0, .97), (.018, .2, .34), "br_bowl", .006)
    g.box((-.03, 1.0, .9), (.06, .1, .1), "br_bowl", .012)
    for s in (-1, 1):
        g.bolt((-.018, 1.0 + s * .075, 1.11), (-1, 0, 0), .009, zinc)
        g.bolt((-.018, 1.0 + s * .075, .83), (-1, 0, 0), .009, zinc)
    g.box((-.035, 1.0, 1.045), (.045, .06, .055), "br_bowl", .008)
    g.sweep([(-.05, 1.0, 1.04), (-.09, 1.0, 1.03), (-.13, 1.0, .975), (-.155, 1.0, .945)], (.055, .005), zinc, 6, 10)
    g.pipe([(-.035, 1.0, 3.8), (-.035, 1.0, 1.06)], .0125, "br_pipe", .02, 12)
    g.rod((-.035, 1.0, 1.095), (0, 0, 1), .019, .03, zinc, 6)
    for h in (1.6, 2.5, 3.3):
        g.box((-.011, 1.0, h), (.022, .045, .018), dark)
        g.rod((-.035, 1.0, h), (0, 0, 1), .0155, .012, dark, 14)


def plate(bm, uv, names):
    """The board is one plank; the brass is one brushed sheet, darker at its edges."""
    wood, brass = names.index("name_board"), names.index("name_brass")
    for f in bm.faces:
        for l in f.loops:
            x, _, z = l.vert.co
            l[uv].uv = (x / 2 + .2, .25 + z * .088 / .2) if f.material_index == wood else (x / .62 + .5, z / .155 + .5)
    return wood, brass


def dress(ob, name):
    """Makes `name` again in this object's mesh; the control box of the machine stays as it is."""
    from yard_props import work
    jobs = {"Wheelbarrow": barrow, "WheelbarrowMuck": load, "AutoCare": machine, "AutoCareStall": feeder}

    def todo(bm, uv, names, slot):
        if name == "StallPlate":
            plate(bm, uv, names)
            return 1
        import bmesh
        keep = names.index("br_power") if "br_power" in names else -1
        bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.material_index != keep], context='FACES')
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
        jobs[name](Gear(bm, uv, slot))
        bmesh.ops.dissolve_degenerate(bm, edges=[e for e in bm.edges if e.calc_length() < 3e-4], dist=3e-4)
        return len(bm.faces)
    return work(ob, todo)


# ------------------------------------------------------------------ pictures
def texture(art):
    import numpy as np
    from PIL import Image, ImageDraw, ImageFilter
    from scipy.ndimage import gaussian_filter
    from scipy.spatial import cKDTree
    tex = os.path.join(art, "Textures")
    R = np.random.default_rng(1984)
    S = 512
    soft = lambda sy, sx, seed=0: (lambda a: (a - a.mean()) / a.std())(gaussian_filter(np.random.default_rng(seed).standard_normal((S, S)), (sy, sx), mode="wrap"))
    save = lambda a, n: Image.fromarray((np.clip(a, 0, 1) * 255).astype("uint8")).save(os.path.join(tex, n), quality=90)
    # zinc: pale crystals, gray runs and a little white bloom
    p = R.random((2200, 2)) * S
    tree = cKDTree(p, boxsize=S)
    yy, xx = np.mgrid[0:S, 0:S]
    _, near = tree.query(np.stack([yy, xx], -1).reshape(-1, 2) + .01 * 0)
    a = R.normal(0, 1, len(p))[near].reshape(S, S)
    v = .60 + .030 * gaussian_filter(a, .7, mode="wrap") + .030 * soft(60, 5, 1) + .028 * soft(40, 40, 2) + .035 * np.clip(soft(9, 7, 3) - 1.4, 0, 2) + .008 * soft(.6, .6, 4)
    dirt = np.clip(soft(50, 9, 5) - 1.1, 0, 1.5) * .07
    save(np.stack([v - dirt * .8, v + .006 - dirt, v + .012 - dirt * 1.35], -1), "br_galv_diff.jpg")
    # ash handle: long grain, gray with handling
    grain = .5 * soft(90, 1.1, 6) + .35 * soft(60, 3, 7) + .15 * soft(12, .7, 8)
    lines = np.clip(soft(130, 1.0, 9) - 1.0, 0, 2)
    v = 1 + .09 * grain - .12 * lines + .07 * soft(70, 40, 10)
    gray = np.clip(.45 + .25 * soft(60, 30, 11), 0, 1)[..., None]
    c = np.array([.53, .41, .28]) * (1 - gray) + np.array([.47, .415, .345]) * gray
    save(c * v[..., None], "br_ash_diff.jpg")
    # feed: pellets, oats and cracked corn
    im = Image.new("RGB", (S, S), (70, 52, 32))
    for k in range(5200):
        kind = R.random()
        col, l, w = (np.array([137, 104, 62]), 12, 5) if kind < .5 else (np.array([176, 148, 98]), 11, 4) if kind < .9 else (np.array([186, 137, 58]), 6, 5)
        col = col * R.uniform(.72, 1.12) * (.72 + .28 * k / 5200)
        t = R.random() * math.pi
        x, y = R.random(2) * S
        tile = Image.new("L", (40, 40), 0)
        ImageDraw.Draw(tile).ellipse((20 - l, 20 - w, 20 + l, 20 + w), fill=255)
        tile = tile.rotate(math.degrees(t)).resize((26, 26), Image.BILINEAR)
        shade = Image.new("RGB", (26, 26), tuple(int(q * .45) for q in col))
        body = Image.new("RGB", (26, 26), tuple(int(min(255, q)) for q in col))
        for dx in (-S, 0, S):
            for dy in (-S, 0, S):
                if -26 < x + dx < S and -26 < y + dy < S:
                    im.paste(shade, (int(x + dx), int(y + dy) + 2), tile)
                    im.paste(body, (int(x + dx), int(y + dy)), tile)
    im.filter(ImageFilter.GaussianBlur(.5)).save(os.path.join(tex, "br_feed_diff.jpg"), quality=90)
    # brass: brushed along, darker toward the edges and the screws
    H, W = 128, 512
    R2 = np.random.default_rng(12)
    n = lambda sy, sx: (lambda a: (a - a.mean()) / a.std())(gaussian_filter(R2.standard_normal((H, W)), (sy, sx)))
    yy, xx = np.mgrid[0:H, 0:W]
    edge = np.minimum(np.minimum(xx, W - 1 - xx) / W * 4, np.minimum(yy, H - 1 - yy) / H)
    dull = np.clip(1 - edge / .16, 0, 1) ** 1.5 * .34 + np.clip(n(14, 30) - .6, 0, 2) * .05
    v = .9 + .018 * n(.5, 45) + .025 * n(10, 60)
    save(np.stack([v - dull, v - dull * 1.06, v - dull * .95], -1), "br_brass_diff.jpg")


if __name__ == "__main__":
    art = os.path.abspath(sys.argv[1])
    if "texture" in sys.argv:
        texture(art)
        sys.exit()
    import bpy
    only = sys.argv[2:] or ["Wheelbarrow", "WheelbarrowMuck", "AutoCare", "AutoCareStall", "StallPlate"]
    for name in only:
        path = os.path.join(art, "Models", name + ".fbx")
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=path)
        ob = [o for o in bpy.context.scene.objects if o.type == 'MESH'][0]
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
        done = dress(ob, name)
        ob.data.calc_loop_triangles()
        lo, hi = [[round(f(v.co[i] for v in ob.data.vertices), 2) for i in range(3)] for f in (min, max)]
        print("RESULT", name, "changed", done, "triangles", len(ob.data.loop_triangles), lo, hi, [m.name for m in ob.data.materials])
        ob.select_set(True)
        bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                                 object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
        sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(path, sheets=name == "Wheelbarrow")   # no face left pointing inward (B2565)
