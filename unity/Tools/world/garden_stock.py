"""Frank's Garden Center, stocked (backlog B1508): potted herbs, flowers and vegetable starters, crates heaped with
fresh vegetables and fruit, racks of seed packets and a pumpkin pile, all from the plants he sells
(Tools/blender/plant_kit.py). They are their own mesh, Shop_Frank_Plants_Goods, with the garden_plants and
seed_packets materials, because the shared goods atlas of shop_goods.py is full.
"""
import bpy, math, os, re, sys
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "blender"))
import plant_kit
import plant_paint

PACKETS = "seed_packets"
PCOLS, PROWS = 9, 7             # cells of seed_packets_diff.jpg, as build_crops.py lays them out

HERBS = ["basil", "parsley", "mint", "cilantro", "dill", "chives", "rosemary", "thyme", "sage", "lavender", "chamomile"]
FLOWERS = ["marigold", "zinnia", "daisy", "poppy", "tulip", "daffodil", "dahlia", "petunia", "pansy", "snapdragon", "lily", "rose"]
STARTERS = ["tomato", "pepper", "chili", "eggplant", "broccoli", "cauliflower", "cabbage", "kale", "spinach", "chard", "lettuce",
            "leek", "celery", "strawberry", "zucchini", "cucumber"]
SIZE = {"tomato": 0.4, "cucumber": 0.38, "zucchini": 0.5, "eggplant": 0.5, "pepper": 0.55, "chili": 0.55, "cauliflower": 0.5, "broccoli": 0.5, "cabbage": 0.5,
        "kale": 0.55, "leek": 0.6, "celery": 0.6, "chard": 0.6, "dill": 0.6, "lily": 0.65, "dahlia": 0.65, "rose": 0.62, "poppy": 0.65}
# crop: (how far apart in the crate, layers, lies on its side)
CRATES = {"tomato": (0.074, 2, 0), "pepper": (0.082, 2, 0), "cucumber": (0.05, 2, 1), "zucchini": (0.055, 2, 1), "eggplant": (0.09, 2, 1), "onion": (0.074, 2, 0),
          "potato": (0.082, 2, 1), "yam": (0.085, 2, 1), "corn": (0.062, 2, 1), "squash": (0.1, 2, 1), "beet": (0.08, 2, 0), "turnip": (0.085, 2, 0),
          "carrot": (0.042, 2, 1), "garlic": (0.06, 1, 0), "cantaloupe": (0.145, 1, 0), "chili": (0.036, 2, 1)}
HIGH = {"pepper": 0.08, "garlic": 0.02, "onion": 0.034, "beet": 0.03, "turnip": 0.03}      # how far above its middle a crop's own origin is


class Stock:
    def __init__(self, seed):
        self.sheet = plant_paint.Sheet(os.environ.get("GARDEN_SHEET"))      # a kept sheet saves painting it again (20 s)
        self.p = plant_kit.Plants(self.sheet, seed, 0.5)
        self.packs = []                              # (corner points, packet number)
        src = open(os.path.join(HERE, "..", "..", "Assets", "Economy", "Scripts", "Plants.cs"), encoding="utf-8").read()
        self.count = len(re.findall(r'^\s+P\(\d+, "', src, re.M))
        self.turn = {}

    def next(self, name, items):
        """Steps through a list, so every kind is on show before any is repeated."""
        k = self.turn.get(name, 0)
        self.turn[name] = k + 1
        return items[(k * 5 + k // len(items)) % len(items)] if len(items) % 5 else items[k % len(items)]

    # ---------------------------------------------------------------- single things
    def pot(self, pid, x, y, z, r=0.055, size=None, clay=True):
        plant_kit.potted(self.p, pid, (x, y, z), size or SIZE.get(pid, 0.8), r, pid in FLOWERS or pid in HERBS, clay)

    def packet(self, x, y, z, rz, n, w=0.085, lean=0.25):
        """A seed packet standing up, its front toward -y at rz 0, leaning back."""
        h = w * 1.43
        M = Matrix.Translation((x, y, z)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(-lean, 4, 'X')
        self.packs.append(([M @ Vector(q) for q in ((-w / 2, 0, 0), (w / 2, 0, 0), (w / 2, 0, h), (-w / 2, 0, h))], n % self.count))

    def rack(self, g, x, y, z, rz, cols, rows, first, step=0.1, tier=0.16):
        """A wooden stand of seed packets in steps, facing -y at rz 0. Each row is a little ledge."""
        R = Matrix.Rotation(rz, 3, 'Z')
        c = Vector((x, y, z))
        W = cols * step + 0.04
        q = c + R @ Vector((0, 0.05, rows * tier / 2 + 0.02))
        g.box(q, (W, 0.02, rows * tier + 0.04), rz, "rack_wood")
        for r in range(rows):
            q = c + R @ Vector((0, 0.005, r * tier + 0.012))
            g.box(q, (W, 0.075, 0.014), rz, "rack_wood")
            q = c + R @ Vector((0, -0.032, r * tier + 0.034))
            g.box(q, (W, 0.008, 0.032), rz, "rack_wood")
            for k in range(cols):
                q = c + R @ Vector(((k - (cols - 1) / 2) * step, -0.012, r * tier + 0.02))
                self.packet(q.x, q.y, q.z, rz + self.p.u(-0.05, 0.05), first + r * cols + k)

    def crate(self, g, kind, x, y, z, rz, w=0.46, d=0.32, tilt=0.0):
        """A shallow slatted crate heaped with one crop, tipped toward the buyer by `tilt`."""
        M = Matrix.Translation((x, y, z)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(tilt, 4, 'X')
        h = 0.11
        def board(cx, cy, cz, sx, sy, sz):
            vs = [g.bm.verts.new(M @ Vector((cx + a * sx / 2, cy + b * sy / 2, cz + e * sz / 2))) for a in (-1, 1) for b in (-1, 1) for e in (-1, 1)]
            for f in ((0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (1, 5, 7, 3), (0, 2, 6, 4)):
                g._face([vs[i] for i in f], "rack_wood", [(0.1, 0.1), (0.9, 0.1), (0.9, 0.3), (0.1, 0.3)])
        board(0, 0, 0.006, w, d, 0.012)
        for sy in (-1, 1):
            for k in (0, 1):
                board(0, sy * (d / 2 - 0.005), 0.034 + k * 0.05, w, 0.01, 0.04)
        for sx in (-1, 1):
            board(sx * (w / 2 - 0.006), 0, h / 2, 0.012, d, h)
        gap, layers, flat = CRATES[kind]
        p, u = self.p, self.p.u
        p.part, keep, p.M = "fruit", p.M, M
        up = HIGH.get(kind, 0.0)
        half = {"cucumber": 0.085, "zucchini": 0.1, "corn": 0.09, "squash": -0.09, "eggplant": 0.085, "carrot": 0.085, "chili": 0.04}.get(kind, 0)
        for L in range(layers):
            zz = 0.012 + h * 0.5 + L * gap * 0.62 + (0.02 if layers < 3 else 0)       # the crate's middle is out of sight: fill from half way
            iw, idp = w - 0.04 - gap - L * gap * 0.7, d - 0.04 - (0.17 if flat and kind in ("cucumber", "zucchini", "corn", "carrot", "eggplant", "squash") else gap) - L * gap * 0.6
            nx, ny = max(1, int(iw / gap) + 1), max(1, int(max(0, idp) / (gap if not half else 0.09)) + 1)
            for i in range(nx):
                for j in range(ny):
                    px = (i / max(1, nx - 1) - 0.5) * iw + u(-0.1, 0.1) * gap if nx > 1 else 0
                    py = (j / max(1, ny - 1) - 0.5) * idp + u(-0.1, 0.1) * gap if ny > 1 else 0
                    if flat:
                        face = (u(-0.16, 0.16), -1 if kind == "corn" else 1, u(-0.06, 0.06))
                        p.fruit(kind, (px, py + half, zz + 0.012), 1.0, face, 8)
                    else:
                        p.fruit(kind, (px, py, zz + up + u(-0.005, 0.005)), 1.0, (u(-0.4, 0.4), u(-0.5, 0.2), 1), 8)
        p.M, p.part = keep, "plant"
        return w

    def pile(self, kind, places):
        self.p.part = "fruit"
        for x, y, z, s in places:
            self.p.fruit(kind, (x, y, z), s, (self.p.u(-1, 1), self.p.u(-1, 1), 0.06) if kind == "watermelon" else None, 14)
        self.p.part = "plant"

    # ---------------------------------------------------------------- shelf picks (shop_goods.fill_rows)
    def pots_on_shelf(self, name, items, n=3, r=0.05, clay=True):
        def f(g, p, rz, n_, hmax, u):
            gap = r * 2.7
            self.p.flat = True
            for k in range(n):
                q = p + u * (gap * (k + 0.5))
                pid = self.next(name, items)
                self.pot(pid, q.x, q.y, q.z, r, min(SIZE.get(pid, 0.8), (hmax - 0.12) / 0.42), clay)
            self.p.flat = False
            return n * gap
        return f

    def crate_on_shelf(self, kinds):
        def f(g, p, rz, n_, hmax, u):
            q = p + u * 0.22
            return self.crate(g, self.next("crate", kinds), q.x, q.y, q.z, rz, 0.42, 0.3)
        return f

    def rack_on_shelf(self, cols=6):
        def f(g, p, rz, n_, hmax, u):
            q = p + u * (cols * 0.05 + 0.02)
            first = self.turn.get("packets", 0)
            rows = max(1, min(3, int((hmax - 0.02) / 0.16)))
            self.turn["packets"] = first + cols * rows
            self.rack(g, q.x, q.y, q.z, rz, cols, rows, first)
            return cols * 0.1 + 0.05
        return f

    def finish(self, name):
        ob = self.p.finish(name, joined=True)
        ob = ob[0] if isinstance(ob, (list, tuple)) else ob
        me = bpy.data.meshes.new(name + "_packets")
        me.from_pydata([v for pts, _ in self.packs for v in pts], [], [[k * 4 + i for i in range(4)] for k in range(len(self.packs))])
        uv = me.uv_layers.new(name="UVMap")
        for k, (_, n) in enumerate(self.packs):
            c, r = n % PCOLS, n // PCOLS
            cw, ch = (1024 // PCOLS) / 1024, (1024 // PROWS) / 1024
            for i, (a, b) in enumerate(((0.02, 0.98), (0.98, 0.98), (0.98, 0.02), (0.02, 0.02))):
                uv.data[k * 4 + i].uv = ((c + a) * cw, 1 - (r + b) * ch)
        me.materials.append(bpy.data.materials.get(PACKETS) or bpy.data.materials.new(PACKETS))
        po = bpy.data.objects.new(name.replace("_Plants", "_Packets"), me)
        bpy.context.scene.collection.objects.link(po)
        print("GARDEN stock tris", sum(len(f.vertices) - 2 for o in (ob, po) for f in o.data.polygons), "packets", len(self.packs))
        return [ob, po]


# ==================================================================== the shop
def dress(g, sg, rows, hw, hd, fl, cols, H, WT, CEIL):
    """Everything in Frank's: called by shop_goods' "garden" theme with the shared goods `g` (wood, tools, bags)."""
    s = Stock(1508)
    lows = sorted({z for _, _, _, z in rows})
    for a, u, L, z in rows:
        k = lows.index(z)
        # crates low down, packets and herbs at eye height, flowers above
        if k == 0:
            picks = [s.crate_on_shelf(list(CRATES)), s.crate_on_shelf(list(CRATES)), sg.ph("can_water"), sg.ph("sprinkler")]
        elif k == 1:
            picks = [s.rack_on_shelf(), s.pots_on_shelf("starter", STARTERS), s.pots_on_shelf("herb", HERBS)]
        elif k == 2:
            picks = [s.pots_on_shelf("herb", HERBS), s.rack_on_shelf(), sg.ph("gloves", 2), s.pots_on_shelf("flower", FLOWERS)]
        else:
            picks = [s.pots_on_shelf("flower", FLOWERS, 3, 0.055), s.pots_on_shelf("starter", STARTERS), sg.ph("clay_pot", 2)]
        # each kind of good in turn along the shelf, not at random, so nothing stands in a long run
        class Turns(list):
            n = k
            def __getitem__(self, _):
                self.n += 1
                return list.__getitem__(self, self.n % len(self))
        sg.fill_rows(g, [(a, u, L, z)], Turns(picks), H)
    return s


def floor(g, sg, s, hw, hd, fl, cols, WT):
    c1, c2 = sg._corners(hw, hd, fl)
    side1, side2 = math.copysign(1, c1.x), math.copysign(1, c2.x)
    # potting soil in one front corner
    g.put("compost", c1.x, c1.y, c1.z, 0.3)
    g.put("compost", c1.x + 0.5, c1.y + 0.1, c1.z, -0.2)
    g.put("compost", c1.x + 0.25, c1.y + 0.05, c1.z + g.dim("compost").z * 0.8, 0.1)
    # pumpkins and watermelons on a low pallet in the other
    x, y = c2.x, c2.y
    for k in range(5):
        g.box((x, y - 0.4 + k * 0.2, fl + 0.09), (1.15, 0.12, 0.02), 0.0, "rack_wood")
    for sx in (-0.5, 0, 0.5):
        g.box((x + sx, y, fl + 0.04), (0.08, 0.92, 0.08), 0.0, "rack_wood")
    z = fl + 0.1
    s.pile("pumpkin", [(x - side2 * (0.42 - i * 0.26), y - 0.3 + j * 0.27, z, s.p.u(0.95, 1.12)) for i in range(2) for j in range(3)] + [(x - side2 * 0.29, y - 0.16, z + 0.15, 0.95), (x - side2 * 0.29, y + 0.12, z + 0.15, 0.9)])
    s.pile("watermelon", [(x + side2 * (0.13 + i * 0.27), y - 0.28 + j * 0.28, z, s.p.u(0.95, 1.1)) for i in range(2) for j in range(3)] + [(x + side2 * 0.27, y - 0.14, z + 0.16, 1.0)])
    cols.append((x, y, fl + 0.2, 1.2, 0.95, 0.4))
    # display tables: produce, flowers, vegetable starters and herbs
    for i, c in enumerate(sg._islands(hw, fl)):
        top = sg.table(g, c, w=1.3, d=0.85)
        cols.append((c.x, c.y, fl + 0.45, 1.3, 0.85, 0.9))
        if i % 3 == 0:                                      # four tilted crates, two to a side, backs together
            kinds = ("tomato", "pepper", "corn", "eggplant")
            for k in range(4):
                back = k // 2
                rz = math.pi if back else 0.0
                s.crate(g, kinds[k], c.x + (-0.32 if k % 2 else 0.32), c.y + (0.21 if back else -0.21), top.z + 0.035, rz, 0.58, 0.36, 0.2)
        else:
            items, name = (FLOWERS, "flower") if i % 3 == 1 else (STARTERS + HERBS, "starter")
            for r_ in range(4):
                for k in range(7):
                    s.pot(s.next(name + "table", items), c.x + (k - 3) * 0.17 + (0.04 if r_ % 2 else -0.04), c.y + (r_ - 1.5) * 0.19, top.z, 0.058)
    # a stand of every packet by the door, front and back
    rx, ry = side2 * (hw - WT - 0.62), y + 1.15
    face = math.pi / 2 if rx < 0 else -math.pi / 2
    g.box((rx, ry, fl + 0.2), (0.24, 1.0, 0.4), 0.0, "rack_wood")
    s.rack(g, rx - side2 * 0.06, ry, fl + 0.4, face, 9, 7, 0, 0.1, 0.16)
    cols.append((rx, ry, fl + 0.8, 0.26, 1.0, 1.6))
    for k in range(2):
        g.put("spade", -hw + WT + 0.25, -3.4 - sg.bk() + k * 0.25, fl, math.pi / 2, tilt=('X', 0.1))
    x0, x1 = sg.counter_span()
    s.rack(g, x0 + 2.0, 2.3 + sg.bk(), fl + 1.02, 0.0, 6, 2, 30)
    for k in range(4):
        s.pot(s.next("herb", HERBS), x0 + 2.5 + k * 0.15, 2.3 + sg.bk(), fl + 1.02, 0.05)


def outside(g, sg, s, hw, hd, fl, cols, WT):
    """The two front windows and the boardwalk."""
    top, y = fl + 0.94, -hd + WT + 0.17
    s.p.flat = True
    for side in (-1, 1):
        cx = side * (2 * hw / 3)
        g.box((cx, y, fl + 0.47), (1.8, 0.3, 0.94), 0.0, "rack_wood")
        for k in range(9):
            s.pot(s.next("window", FLOWERS + ["lavender", "rosemary"]), cx - 0.76 + k * 0.19, y + (0.04 if k % 2 else -0.05), top, 0.062, None, side < 0)
    py, pz = -hd - 0.5, fl - 0.09
    for side in (-1, 1):
        cx = side * (hw - 1.25)
        cols.append((cx, py, pz + 0.22, 1.7, 0.6, 0.44))
        for t, (dy, h) in enumerate(((0.14, 0.44), (-0.16, 0.22))):         # two wooden steps of flowers
            g.box((cx, py + dy, pz + h - 0.015), (1.7, 0.28, 0.03), 0.0, "rack_wood")
            for sx in (-0.82, 0, 0.82):
                g.box((cx + sx, py + dy, pz + (h - 0.03) / 2), (0.03, 0.24, h - 0.03), 0.0, "rack_wood")
            for k in range(8):
                s.pot(s.next("porch", FLOWERS + HERBS[:3] + STARTERS[:4]), cx - 0.72 + k * 0.205, py + dy, pz + h, 0.066)
