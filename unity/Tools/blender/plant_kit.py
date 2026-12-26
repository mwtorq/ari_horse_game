"""Garden plants (backlog B1508): builds every plant Frank sells seeds of, from cards and turned shapes that all use
the one sheet painted by plant_paint.py. Used by build_crops.py (the garden's grown beds and the shop pictures) and by
Tools/world/shop_goods.py (the pots, trays and crates in Frank's Garden Center).

A Plants object gathers faces in two parts: "plant" (what grows) and "fruit" (what shows when the bed is ready).
PLANTS maps each plant's id (Assets/Economy/Scripts/Plants.cs) to how it is planted and drawn. Blender axes, meters,
soil at z = 0.
"""
import bmesh, bpy, math, os, random, sys
from mathutils import Matrix, Vector

MAT = "garden_plants"


class Plants:
    def __init__(self, sheet, seed=1, detail=1.0):
        self.sheet, self.rnd, self.detail = sheet, random.Random(seed), detail
        self.bm = {k: bmesh.new() for k in ("plant", "fruit")}
        self.uvl = {k: b.loops.layers.uv.new("UVMap") for k, b in self.bm.items()}
        self.lite = detail <= 0.5       # for the many small pots in the shop: flat leaves, simple stems and blooms
        self.flat = False               # and single flat leaves, for pots at the back of a shelf
        self.part = "plant"
        self.M = Matrix.Identity(4)

    # ------------------------------------------------------------ faces
    def face(self, pts, pic, uvs):
        bm, l = self.bm[self.part], self.uvl[self.part]
        f = bm.faces.new([bm.verts.new(self.M @ Vector(p)) for p in pts])
        for loop, (u, v) in zip(f.loops, uvs):
            loop[l].uv = self.sheet.uv(pic, u, v)
        f.smooth = True

    def grid(self, rows, pic, uvs, closed=False):
        """A strip of rings or rows sharing vertices, so it shades smoothly."""
        bm, l = self.bm[self.part], self.uvl[self.part]
        V = [[bm.verts.new(self.M @ Vector(p)) for p in r] for r in rows]
        n = len(rows[0])
        for i in range(len(rows) - 1):
            for k in range(n if closed else n - 1):
                k2 = (k + 1) % n
                ku = k + 1
                q = [(V[i][k], uvs[i][k]), (V[i][k2], uvs[i][ku]), (V[i + 1][k2], uvs[i + 1][ku]), (V[i + 1][k], uvs[i + 1][k])]
                if (q[0][0].co - q[1][0].co).length < 1e-6:
                    q.pop(1)
                elif (q[2][0].co - q[3][0].co).length < 1e-6:
                    q.pop(3)
                try:
                    f = bm.faces.new([a for a, _ in q])
                except ValueError:
                    continue
                f.smooth = True
                for loop, (_, uv) in zip(f.loops, q):
                    loop[l].uv = self.sheet.uv(pic, *uv)

    # ------------------------------------------------------------ parts
    def card(self, pic, base, yaw, pitch, length, width, curl=0.4, segs=2, fold=0.22, twist=0.0):
        """A leaf: stem end at base, leaning out by pitch (0 is straight up), bending down by curl, folded a little
        along its midrib."""
        rot = Matrix.Rotation(yaw, 3, 'Z')
        base = Vector(base)
        if self.flat:
            segs = 1
        rows, uvs, p = [], [], Vector((0, 0, 0))
        for i in range(segs + 1):
            t = i / segs
            a = pitch + curl * t
            if i:
                am = pitch + curl * (t - 0.5 / segs)
                p = p + Vector((0, math.sin(am), math.cos(am))) * (length / segs)
            up = Vector((0, -math.cos(a), math.sin(a)))
            s = Vector((math.cos(twist), 0, 0)) + up * math.sin(twist)
            lift = up * (fold * width / 2)
            row = [base + rot @ (p - s * width / 2 + lift), base + rot @ p, base + rot @ (p + s * width / 2 + lift)]
            rows.append(row[::2] if self.lite else row)
            uvs.append([(0, t), (1, t)] if self.lite else [(0, t), (0.5, t), (1, t)])
        self.grid(rows, pic, uvs)

    def tube(self, pts, r, pic="s_stem", sides=4, r1=None):
        pts = [Vector(p) for p in pts]
        rows, uvs = [], []
        if self.lite:
            sides = min(sides, 3)
        for i, p in enumerate(pts):
            t = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
            n = t.cross(Vector((0.31, 0.95, 0.05))).normalized()
            b = t.cross(n)
            k = r + ((r1 if r1 is not None else r) - r) * i / (len(pts) - 1)
            rows.append([p + (n * math.cos(2 * math.pi * j / sides) + b * math.sin(2 * math.pi * j / sides)) * k for j in range(sides)])
            uvs.append([(j / sides, i / (len(pts) - 1)) for j in range(sides + 1)])
        self.grid(rows, pic, uvs, True)

    def turned(self, c, prof, pic, sides=8, ribs=0, rib=0.0, tilt=None, sx=1.0, wrap=1.0):
        """A profile [(radius, z)] turned round an axis through c. tilt: a direction the axis points in."""
        sides = max(5, int(round(sides * self.detail)))
        c = Vector(c)
        R = Vector(tilt).normalized().to_track_quat('Z', 'Y').to_matrix() if tilt is not None else Matrix.Identity(3)
        L = [0.0]
        for a, b in zip(prof, prof[1:]):
            L.append(L[-1] + math.hypot(b[0] - a[0], b[1] - a[1]))
        rows, uvs = [], []
        for (r, z), l in zip(prof, L):
            ring = []
            for j in range(sides):
                a = 2 * math.pi * j / sides
                k = r * (1 - rib * (0.5 + 0.5 * math.cos(ribs * a))) if ribs else r
                ring.append(c + R @ Vector((math.cos(a) * k * sx, math.sin(a) * k, z)))
            rows.append(ring)
            uvs.append([((j / sides * wrap) % 1.0001, l / L[-1]) for j in range(sides + 1)])
        self.grid(rows, pic, uvs, True)

    def ball(self, c, r, pic, k=1.0, sides=8, rings=5, **kw):
        prof = [(max(0.0, math.sin(math.pi * i / rings)) * r if 0 < i < rings else 0.0, -math.cos(math.pi * i / rings) * r * k) for i in range(rings + 1)]
        self.turned(c, prof, pic, sides, **kw)

    def bloom(self, pic, c, size, face=(0, 0, 1), cup=0.18, sides=8, turn=0.0):
        """A flower seen from the front: a shallow dish carrying the picture."""
        c = Vector(c)
        R = Vector(face).normalized().to_track_quat('Z', 'Y').to_matrix()
        rows, uvs = [], []
        if self.lite:
            sides = 5 if self.flat else min(sides, 7)
        for r, z in ((0.0, 0.0), (1.0, cup)) if self.lite else ((0.0, 0.0), (0.55, cup * 0.35), (1.0, cup)):
            # round the other way, so the picture side is the front the game lights
            rows.append([c + R @ Vector((math.cos(turn - 2 * math.pi * j / sides) * r * size / 2, math.sin(turn - 2 * math.pi * j / sides) * r * size / 2, z * size)) for j in range(sides)])
            uvs.append([(0.5 + math.cos(2 * math.pi * j / sides) * r * 0.5, 0.5 - math.sin(2 * math.pi * j / sides) * r * 0.5) for j in range(sides + 1)])
        self.grid(rows, pic, uvs, True)

    def arc(self, base, yaw, lean, length, segs=3, bend=0.3):
        """Points along a stem that starts leaning by `lean` and bends out by `bend`."""
        p = Vector(base)
        pts = [p.copy()]
        for i in range(segs):
            a = lean + bend * (i + 0.5) / segs
            p = p + Vector((-math.sin(yaw) * math.sin(a), math.cos(yaw) * math.sin(a), math.cos(a))) * (length / segs)
            pts.append(p.copy())
        return pts

    def u(self, a, b):
        return self.rnd.uniform(a, b)

    # ------------------------------------------------------------ habits
    def rosette(self, pic, rings, c=(0, 0, 0), segs=2):
        """Leaves from one crown. rings: (count, pitch, length, width, curl) from the outside in."""
        for k, (n, pitch, L, W, curl) in enumerate(rings):
            for i in range(n):
                s = self.u(0.86, 1.1)
                self.card(pic, Vector(c) + Vector((0, 0, 0.004 * k)), 2 * math.pi * i / n + k * 0.6 + self.u(-0.22, 0.22), pitch + self.u(-0.1, 0.1), L * s, W * s, curl + self.u(-0.08, 0.1), segs)

    def bush(self, pic, h, stems=4, per=5, L=0.12, W=0.09, lean=0.3, stem="s_stem", r=0.004, pitch=1.0, curl=0.5, base=0.15, crown=True):
        """Stems from one root with leaves along them. Returns the points where fruit and flowers hang, and the tips."""
        nodes, tips = [], []
        for s in range(stems):
            yaw = 2 * math.pi * s / stems + self.u(-0.3, 0.3)
            pts = self.arc((0, 0, 0), yaw, 0.04 if stems == 1 else lean * self.u(0.6, 1.1), h * self.u(0.82, 1.05), 3, lean * 0.7)
            self.tube(pts, r, stem, 3, r * 0.5)
            for i in range(per):
                t = base + ((1 if crown else 0.72) - base) * i / max(1, per - 1)
                j = min(2, int(t * 3))
                p = pts[j].lerp(pts[j + 1], t * 3 - j) if t < 1 else pts[-1]
                k = self.u(0.82, 1.1) * (1.0 - 0.35 * t)
                a = yaw + i * 2.4 + self.u(-0.4, 0.4)
                self.card(pic, p, a, pitch * (1.05 - 0.5 * t) + self.u(-0.12, 0.12), L * k, W * k, curl, 2)
                if 0.25 < t < 0.95:
                    nodes.append((p, a))
            if crown:
                self.card(pic, pts[-1], yaw + 2.1, 0.45, L * 0.62, W * 0.62, 0.4, 2)
            tips.append((pts[-1], (pts[-1] - pts[-2]).normalized()))
        return nodes, tips

    def stake(self, pic, h, n, L, W, stem="s_stem", wood=True, spread=0.05):
        """A vine tied up a stake. Returns places for fruit."""
        if wood:
            self.tube([(0, 0, -0.03), (0, 0, h + 0.06)], 0.008, "s_wood", 4)
        pts = [Vector((math.cos(i * 1.9) * 0.022, math.sin(i * 1.9) * 0.022, h * i / 6)) for i in range(7)]
        self.tube(pts, 0.0055, stem, 4, 0.003)
        nodes = []
        n = n if self.lite else int(n * 1.7)
        if not self.lite:
            self.rosette(pic, [(6, 1.1, L * 0.85, W * 0.85, 0.4)])
        for i in range(n):
            t = 0.06 + 0.94 * i / n
            a = i * 2.4 + self.u(-0.3, 0.3)
            p = Vector((0, 0, h * t)) + Vector((-math.sin(a), math.cos(a), 0)) * 0.015
            k = self.u(0.85, 1.1) * (1 - 0.35 * t)
            self.card(pic, p, a, self.u(0.85, 1.15), L * k, W * k, 0.7, 2)
            nodes.append((p, a + 1.2))
        return nodes

    def leaves_on_stalks(self, pic, n, h, L, W, reach, stem="s_stem"):
        """Big leaves held up on their own stalks (squash, pumpkin, melon)."""
        for i in range(n):
            a = 2 * math.pi * i / n + self.u(-0.35, 0.35)
            R = reach * self.u(0.35, 1.0)
            foot, top = Vector((-math.sin(a) * R * 0.35, math.cos(a) * R * 0.35, 0)), Vector((-math.sin(a) * R, math.cos(a) * R, h * self.u(0.6, 1.1)))
            self.tube([foot, foot.lerp(top, 0.55) + Vector((0, 0, h * 0.12)), top], 0.005, stem, 3)
            k = self.u(0.8, 1.1)
            self.card(pic, top - Vector((-math.sin(a), math.cos(a), 0)) * L * 0.25, a + self.u(-0.4, 0.4), self.u(1.05, 1.35), L * k, W * k, 0.45, 2, 0.16)

    # ------------------------------------------------------------ what is picked; also used for the shop pictures and crates
    def fruit(self, kind, c, s=1.0, face=None, sides=9):
        c, d = Vector(c), Vector(face) if face is not None else Vector((0, 0, 1))
        T = dict(tilt=d)
        def round_(r, pic, k=1.0, cal=True, **kw):
            self.ball(c, r * s, "s_" + pic, k, sides, 6, **T, **kw)
            if cal:
                self.card_star(c + d.normalized() * r * s * k * 0.94, d, r * s * 0.85)
        if kind == "tomato": round_(0.036, "tomato", 0.84)
        elif kind == "pepper":
            self.turned(c, [(0, -0.085 * s), (0.026 * s, -0.078 * s), (0.034 * s, -0.04 * s), (0.04 * s, -0.008 * s), (0.026 * s, 0.006 * s), (0, -0.002 * s)], "s_pepper" if self.rnd.random() < 0.65 else "s_pepper_gold", 12, 3, 0.16, **T)
            self.tube([c, c + d.normalized() * 0.028 * s], 0.005 * s, "s_stem", 4)
        elif kind == "chili":
            pts = [c + d.normalized() * (-0.085 * s * t) + Vector((0.016 * s * t * t, 0.01 * s * t * t, 0)) for t in (1, 0.66, 0.33, 0)]
            self.tube(pts, 0.0015 * s, "s_chili", 5, 0.0095 * s)
            self.tube([c, c + d.normalized() * 0.02 * s], 0.003 * s, "s_stem", 3)
        elif kind == "eggplant":
            self.turned(c, [(0, -0.17 * s), (0.034 * s, -0.155 * s), (0.044 * s, -0.115 * s), (0.034 * s, -0.05 * s), (0.02 * s, -0.008 * s), (0, 0)], "s_eggplant", 10, **T)
            self.card_star(c, d, 0.036 * s)
            self.tube([c, c + d.normalized() * 0.03 * s], 0.005 * s, "s_stem", 4)
        elif kind in ("cucumber", "zucchini"):
            L, r = (0.17, 0.021) if kind == "cucumber" else (0.2, 0.024)
            self.turned(c, [(0, -L * s), (r * 0.8 * s, -L * 0.96 * s), (r * s, -L * 0.7 * s), (r * 0.95 * s, -L * 0.3 * s), (r * 0.62 * s, -L * 0.04 * s), (0, 0)], "s_" + kind, 8, **T)
            self.tube([c, c + d.normalized() * 0.02 * s], 0.006 * s, "s_stem", 4)
        elif kind == "pod":
            self.turned(c, [(0, -0.08 * s), (0.008 * s, -0.066 * s), (0.0095 * s, -0.04 * s), (0.008 * s, -0.014 * s), (0, 0)], "s_pod", 6, sx=0.55, **T)
        elif kind == "bean":
            pts = [c + d.normalized() * (-0.13 * s * t) + Vector((0.012 * s * math.sin(3 * t), 0, 0)) for t in (1, 0.7, 0.35, 0)]
            self.tube(pts, 0.004 * s, "s_bean", 4, 0.0035 * s)
        elif kind == "pumpkin":
            r = 0.115 * s
            self.turned(c, [(0, 0.012 * s), (r * 0.62, 0), (r, r * 0.5), (r * 1.02, r * 0.86), (r * 0.7, r * 1.38), (r * 0.2, r * 1.42), (0, r * 1.3)], "s_pumpkin", 20, 10, 0.12, wrap=1.0)
            top = c + Vector((0, 0, r * 1.3))
            self.tube([top, top + Vector((0.008 * s, 0, 0.03 * s)), top + Vector((0.026 * s, 0.006 * s, 0.048 * s))], 0.013 * s, "s_stem", 5, 0.009 * s)
        elif kind == "squash":
            self.turned(c, [(0, 0), (0.036 * s, 0.006 * s), (0.05 * s, 0.045 * s), (0.036 * s, 0.09 * s), (0.028 * s, 0.13 * s), (0.029 * s, 0.17 * s), (0.016 * s, 0.186 * s), (0, 0.187 * s)], "s_squash", 10, **T)
            self.tube([c + d.normalized() * 0.185 * s, c + d.normalized() * 0.205 * s], 0.007 * s, "s_bark", 4)
        elif kind in ("watermelon", "cantaloupe"):
            r = (0.105 if kind == "watermelon" else 0.07) * s
            self.ball(c + Vector((0, 0, r * 0.96)), r, "s_" + kind, 1.25 if kind == "watermelon" else 1.04, 12, 7, **T)
        elif kind == "strawberry":
            self.turned(c, [(0, -0.034 * s), (0.008 * s, -0.029 * s), (0.0155 * s, -0.012 * s), (0.013 * s, -0.002 * s), (0, 0)], "s_strawberry", 7, **T)
            self.card_star(c, d, 0.017 * s)
        elif kind in ("blueberry",):
            self.ball(c, 0.0085 * s, "s_blueberry", 0.9, 6, 4, **T)
        elif kind in ("raspberry", "blackberry"):
            self.turned(c, [(0, -0.024 * s), (0.008 * s, -0.02 * s), (0.0115 * s, -0.009 * s), (0.009 * s, 0), (0, 0.001 * s)], "s_" + kind, 6, **T)
        elif kind == "corn":
            ax = d.normalized()
            self.turned(c, [(0, 0), (0.02 * s, 0.002 * s), (0.026 * s, 0.04 * s), (0.025 * s, 0.12 * s), (0.017 * s, 0.175 * s), (0, 0.19 * s)], "s_corn", 9, **T)
            for a in (0.4, 2.3) if self.lite else (0.4, 2.3, 4.2):
                self.husk(c, ax, a, 0.15 * s, 0.05 * s)
        elif kind == "potato": self.ball(c, 0.034 * s, "s_potato", 1.0, 8, 5, sx=1.4, **T)
        elif kind == "yam": self.turned(c, [(0, -0.09 * s), (0.02 * s, -0.06 * s), (0.034 * s, 0), (0.024 * s, 0.05 * s), (0, 0.085 * s)], "s_yam", 8, **T)
        elif kind == "onion":
            self.turned(c, [(0, -0.034 * s), (0.026 * s, -0.026 * s), (0.038 * s, 0), (0.024 * s, 0.027 * s), (0.007 * s, 0.042 * s), (0.004 * s, 0.062 * s), (0, 0.064 * s)], "s_onion", 10, **T)
        elif kind == "garlic":
            self.turned(c, [(0, -0.02 * s), (0.02 * s, -0.018 * s), (0.029 * s, 0), (0.016 * s, 0.022 * s), (0.005 * s, 0.034 * s), (0.004 * s, 0.07 * s), (0, 0.071 * s)], "s_garlic", 12, 6, 0.1, **T)
        elif kind in ("beet", "turnip", "radish"):
            r = {"beet": 0.036, "turnip": 0.04, "radish": 0.015}[kind] * s
            self.turned(c, [(0, -r * 2.4), (r * 0.1, -r * 1.6), (r * 0.62, -r * 0.8), (r, 0), (r * 0.72, r * 0.62), (r * 0.2, r * 0.82), (0, r * 0.82)], "s_" + kind, 9, **T)
        elif kind in ("carrot", "parsnip"):
            r, L = (0.017 * s, 0.17 * s) if kind == "carrot" else (0.023 * s, 0.19 * s)
            self.turned(c, [(0, -L), (r * 0.3, -L * 0.8), (r * 0.75, -L * 0.3), (r, -L * 0.04), (r * 0.6, 0), (0, 0)], "s_" + kind, 7, **T)
        elif kind == "leek": self.turned(c, [(0, 0), (0.016 * s, 0.004 * s), (0.014 * s, 0.05 * s), (0.014 * s, 0.17 * s), (0.017 * s, 0.22 * s)], "s_leek", 7, **T)
        elif kind == "broccoli":
            self.turned(c, [(0.014 * s, -0.06 * s), (0.018 * s, -0.01 * s), (0.03 * s, 0.01 * s)], "s_celery", 7, **T)
            for i in range(9):
                a, rr = i * 2.4, 0.034 * s * math.sqrt(i / 9)
                self.ball(c + Vector((math.cos(a) * rr, math.sin(a) * rr, 0.034 * s - rr * 0.5)), 0.021 * s, "s_curd", 0.85, 6, 4)
        elif kind == "cauliflower":
            for i in range(11):
                a, rr = i * 2.4, 0.052 * s * math.sqrt(i / 11)
                self.ball(c + Vector((math.cos(a) * rr, math.sin(a) * rr, 0.034 * s - rr * 0.55)), 0.026 * s, "s_curd_white", 0.85, 6, 4)

    def husk(self, c, ax, a, L, W):
        n = ax.orthogonal().normalized()
        q = Matrix.Rotation(a, 3, ax)
        out, side = q @ n, q @ ax.cross(n)
        rows, uvs = [], []
        for t in (0, 0.5, 1.0):
            m = c + ax * L * t + out * (0.022 + 0.01 * t * t) * (L / 0.15)
            w = W * (0.7 if t == 0 else 1.0 if t < 1 else 0.05)
            rows.append([m - side * w / 2, m + out * 0.004, m + side * w / 2])
            uvs.append([(0, t), (0.5, t), (1, t)])
        self.grid(rows, "s_husk", uvs)

    def card_star(self, c, d, r):
        """The green star at the top of a tomato, strawberry or eggplant."""
        d = Vector(d).normalized()
        n = d.orthogonal().normalized()
        for i in range(5):
            q = Matrix.Rotation(i * 2 * math.pi / 5, 3, d)
            o, s = q @ n, q @ d.cross(n)
            self.face([c - s * r * 0.16 + d * 0.001, c + s * r * 0.16 + d * 0.001, c + o * r - d * r * 0.12], "s_stem", [(0, 0), (1, 0), (0.5, 1)])

    # ------------------------------------------------------------ making the meshes
    def finish(self, name, parts=("plant", "fruit"), joined=False):
        obs = []
        if joined:
            tmp = bpy.data.meshes.new("tmp")
            self.bm["fruit"].to_mesh(tmp)
            self.bm["plant"].from_mesh(tmp)
            bpy.data.meshes.remove(tmp)
            parts = ("plant",)
        for p in parts:
            if not self.bm[p].faces:
                continue
            me = bpy.data.meshes.new(name if joined else name + "_" + p)
            self.bm[p].to_mesh(me)
            me.materials.append(bpy.data.materials.get(MAT) or bpy.data.materials.new(MAT))
            ob = bpy.data.objects.new(me.name, me)
            bpy.context.scene.collection.objects.link(ob)
            obs.append(ob)
        return obs

    def tris(self):
        return sum(len(f.verts) - 2 for b in self.bm.values() for f in b.faces)


# ==================================================================== every plant
def skirt(p, pic, L, W, n=7, pitch=1.05):
    """Low leaves round the foot of a plant, so a full bed hides its soil. The cheap plants in the shop skip them."""
    if not p.lite:
        p.rosette(pic, [(n, pitch, L, W, 0.45)])
    return p


def down(k=0.0, r=None):
    return (r.uniform(-0.2, 0.2) if r else 0.1, r.uniform(-0.2, 0.2) if r else 0, 1)


def hang(p, nodes, kind, n, drop=0.02, out=0.03, s=1.0):
    """Fruit on short stalks from places along the stems."""
    long = {"eggplant": 0.15, "bean": 0.13, "cucumber": 0.16, "pod": 0.09, "pepper": 0.08, "chili": 0.07, "tomato": 0.065}.get(kind, 0.03) * s
    nodes = [q for q in nodes if q[0].z - drop > long] or nodes[-n:]       # high enough to hang clear of the soil
    p.part = "fruit"
    for (q, a) in p.rnd.sample(nodes, min(n, len(nodes))):
        o = Vector((-math.sin(a), math.cos(a), 0)) * out
        c = q + o - Vector((0, 0, drop))
        p.tube([q, q + o * 0.7, c], 0.0025, "s_stem", 3)
        p.fruit(kind, c, s * p.u(0.88, 1.08), down(0, p.rnd), 8)
    p.part = "plant"


def flowers(p, tips, pic, size, cup=0.18, up=0.8):
    p.part = "fruit"
    for t, d in tips:
        f = (d + Vector((p.u(-0.4, 0.4), p.u(-0.4, 0.4), up))).normalized()
        p.bloom(pic, t + d * 0.004, size * p.u(0.88, 1.08), f, cup)
        p.ball(t - f * size * 0.03, size * 0.09, "s_stem", 0.8, 5, 3)
    p.part = "plant"


def heap(p, kind, places, s=1.0):
    p.part = "fruit"
    for x, y, z, d in places:
        p.fruit(kind, (x, y, z), s * p.u(0.9, 1.08), d)
    p.part = "plant"


def shoulders(p, kind, z, s=1.0):
    p.part = "fruit"
    p.fruit(kind, (0, 0, z), s, (0.05, 0.03, 1))
    p.part = "plant"


def blades(p, pic, n, L, W, pitch, curl, crown=0.0):
    for i in range(n):
        k = p.u(0.8, 1.08)
        p.card(pic, (0, 0, crown), i * 2.4 + p.u(-0.2, 0.2), pitch * p.u(0.4, 1.2), L * k, W, curl * p.u(0.6, 1.3), 4, 0.5)


def leafy(pic, rings):
    return lambda p: p.rosette(pic, rings)


def root(pic, kind, rings, z, s=1.0):
    def f(p):
        p.rosette(pic, rings, (0, 0, z + 0.012))
        shoulders(p, kind, z, s)
    return f


def _tomato(p): hang(p, p.stake("tomato", 0.72, 19, 0.26, 0.21), "tomato", 6, 0.04, 0.05)
def _cucumber(p): hang(p, p.stake("cucumber", 0.7, 13, 0.17, 0.17), "cucumber", 4, 0.02, 0.05)
def _peas(p): hang(p, p.stake("pea", 0.62, 15, 0.2, 0.17), "pod", 10, 0.015, 0.045)
def _beans(p): hang(p, p.stake("bean", 0.68, 13, 0.2, 0.2), "bean", 9, 0.015, 0.045)
def _pepper(p): hang(skirt(p, "oval", 0.16, 0.1), p.bush("oval", 0.36, 4 if p.lite else 6, 8, 0.15, 0.1, 0.32)[0], "pepper", 4, 0.02, 0.03)
def _chili(p): hang(skirt(p, "oval", 0.13, 0.08), p.bush("oval", 0.34, 5 if p.lite else 7, 8, 0.11, 0.065, 0.36)[0], "chili", 9, 0.012, 0.025)
def _eggplant(p): hang(skirt(p, "oval_big", 0.2, 0.16, 6), p.bush("oval_big", 0.42, 3 if p.lite else 4, 5 if p.lite else 7, 0.19, 0.15, 0.32, "s_bark", 0.006)[0], "eggplant", 3, 0.03, 0.045)


def _zucchini(p):
    p.leaves_on_stalks("squash", 9, 0.3, 0.24, 0.25, 0.2)
    p.part = "fruit"
    for a in (0.5, 2.4, 4.4):
        d = Vector((math.cos(a), math.sin(a), 0.25)).normalized()
        p.fruit("zucchini", d * 0.23 + Vector((0, 0, 0.02)), 1.0, d)
    p.part = "plant"


def ground(leaf, kind, n, h, L, places, s=1.0):
    def f(p):
        p.leaves_on_stalks(leaf, n if p.lite else int(n * 1.35), h, L, L * 1.05, 0.26)
        for sd in (-1, 1):
            p.tube([(0, 0, 0.01), (sd * 0.12, 0.03 * sd, 0.018), (sd * 0.24, -0.04 * sd, 0.012)], 0.005, "s_stem", 3)
        p.part = "fruit"
        for x, y, face in places:
            p.fruit(kind, (x, y, 0.0), s * p.u(0.9, 1.06), face)
        p.part = "plant"
    return f


def along(pts, t):
    """The point a share t of the way up a stalk."""
    k = min(max(t, 0.0), 0.999) * (len(pts) - 1)
    return pts[int(k)].lerp(pts[int(k) + 1], k - int(k))


def _corn(p):
    pts = p.arc((0, 0, 0), p.u(0, 6), 0.0, 1.35, 4, 0.06)
    p.tube(pts, 0.0092, "s_stem", 6, 0.0035)
    turn = p.u(0, 6)
    for i in range(10):
        t = 0.05 + i * 0.088
        c = along(pts, t)
        if not p.lite:
            p.tube([c - Vector((0, 0, 0.012)), c + Vector((0, 0, 0.055))], 0.0118 - i * 0.0006, "s_husk", 5, 0.0085 - i * 0.0005)
        size = 0.78 + 0.22 * math.sin(math.pi * min(1, (i + 1) / 7))
        p.card("blade", c + Vector((0, 0, 0.04)), turn + i * math.pi + p.u(-0.45, 0.45), 0.4, p.u(0.46, 0.6) * size, 0.14, 1.55, 4, 0.35)
    for i in range(5):
        p.card("oats", pts[-1], i * 1.3, 0.35 if i else 0.0, 0.22, 0.1, 0.4, 2)
    p.part = "fruit"
    for t, a in ((0.4, 0.6), (0.51, 3.6)):
        d = Vector((math.cos(a) * 0.27, math.sin(a) * 0.27, 1)).normalized()
        c = along(pts, t) + Vector((math.cos(a), math.sin(a), 0)) * 0.016
        p.fruit("corn", c, 0.88, d)
        for k in range(4):
            p.husk(c, d, 1.2 + k * 1.57, 0.165 + 0.012 * (k % 2), 0.062)
        for k in range(4):
            tip = c + d * 0.16
            p.tube([tip, tip + d * 0.03 + Vector((math.cos(k * 1.6), math.sin(k * 1.6), 0)) * 0.014, tip + d * 0.03 + Vector((math.cos(k * 1.6), math.sin(k * 1.6), -0.5)) * 0.03], 0.0014, "s_twine", 3)
    p.part = "plant"


def _celery(p):
    for i in range(11):
        a, k = i * 2.4, i / 11
        R = 0.028 * math.sqrt(1 - k * 0.8)
        b = Vector((math.cos(a) * R, math.sin(a) * R, 0))
        t = b * (1.6 + 0.8 * (1 - k)) + Vector((0, 0, 0.2))
        p.tube([b, b * 1.15 + Vector((0, 0, 0.1)), t], 0.01, "s_celery", 5, 0.007)
        p.card("celery", t - Vector((0, 0, 0.035)), a - math.pi / 2, 0.25 + 0.3 * (1 - k), 0.2, 0.18, 0.5, 2)


def _leek(p):
    p.part = "fruit"; p.fruit("leek", (0, 0, 0), 0.62, (0, 0, 1)); p.part = "plant"
    p.fruit("leek", (0, 0, 0), 0.6, (0, 0, 1))
    for i in range(8):
        p.card("blade_blue", (0, 0, 0.1 + i * 0.006), (i % 2) * math.pi + p.u(-0.2, 0.2), 0.2 + 0.07 * (7 - i), p.u(0.28, 0.36), 0.07, 0.8, 3, 0.55)


def _cabbage(p):
    p.rosette("cabbage", [(7, 1.05, 0.24, 0.24, 0.35), (6, 0.75, 0.2, 0.22, -0.1)])
    p.part = "fruit"
    p.ball((0, 0, 0.09), 0.078, "s_cabbage", 0.92, 12, 7)
    for i in range(6):
        p.card("cabbage", (0, 0, 0.02), i * 1.05, 0.95, 0.2, 0.17, -1.6, 3, 0.35)
    p.part = "plant"


def cole(kind, z):
    def f(p):
        p.tube([(0, 0, 0), (0, 0, z)], 0.013, "s_celery", 6)
        p.rosette("broccoli", [(6, 1.15, 0.28, 0.17, 0.5), (6, 0.75, 0.24, 0.15, 0.3)], (0, 0, z * 0.45), 3)
        p.part = "fruit"; p.fruit(kind, (0, 0, z + 0.01), 1.6); p.part = "plant"
    return f


def _onion(p):
    p.part = "fruit"; p.fruit("onion", (0, 0, 0.012), 1.0); p.part = "plant"
    blades(p, "blade_blue", 7, 0.36, 0.022, 0.35, 0.8, 0.02)


def _garlic(p):
    p.part = "fruit"; p.fruit("garlic", (0, 0, 0.006), 0.95); p.part = "plant"
    blades(p, "blade_blue", 7, 0.36, 0.028, 0.45, 0.9, 0.03)


def _potato(p):
    n, t = p.bush("potato", 0.32, 4, 5, 0.2, 0.15, 0.42)
    flowers(p, t[:2], "f_blossom", 0.03)
    heap(p, "potato", [(0.1, 0.06, 0.02, (1, 0.2, 0.2)), (-0.09, 0.07, 0.018, (0.4, 1, 0.1)), (0.02, -0.1, 0.02, (1, -0.4, 0.1))])


def _yam(p):
    p.leaves_on_stalks("heart", 13, 0.14, 0.12, 0.11, 0.24, "s_stem_red")
    heap(p, "yam", [(0.09, 0.07, 0.025, (1, 0.3, 0.1)), (-0.1, -0.05, 0.022, (-0.6, 1, 0.1))])


def _strawberry(p):
    p.rosette("strawberry", [(8, 1.0, 0.19, 0.17, 0.5), (5, 0.45, 0.17, 0.15, 0.4)], segs=3)
    p.part = "fruit"
    for i in range(7):
        a = i * 0.9 + p.u(-0.2, 0.2)
        e = Vector((math.cos(a), math.sin(a), 0)) * p.u(0.1, 0.16) + Vector((0, 0, 0.035))
        p.tube([(0, 0, 0.03), e * 0.6 + Vector((0, 0, 0.07)), e], 0.0022, "s_stem_pale", 3)
        p.fruit("strawberry", e, 1.1, (math.cos(a) * -0.4, math.sin(a) * -0.4, 1))
    for a in (0.4, 2.7):
        e = Vector((math.cos(a) * 0.09, math.sin(a) * 0.09, 0.13))
        p.tube([(0, 0, 0.03), e], 0.0022, "s_stem_pale", 3)
        p.bloom("f_blossom", e, 0.032, (math.cos(a), math.sin(a), 1))
    p.part = "plant"


def _blueberry(p):
    n, t = skirt(p, "blueberry", 0.17, 0.12).bush("blueberry", 0.42, 5 if p.lite else 7, 5 if p.lite else 7, 0.17, 0.12, 0.4, "s_bark", 0.005)
    p.part = "fruit"
    for q, a in p.rnd.sample(n, min(8, len(n))):
        for k in range(5):
            p.fruit("blueberry", q + Vector((math.cos(a + k) * 0.014, math.sin(a + k) * 0.014, -0.012 - 0.008 * (k % 3))), 1.1)
    p.part = "plant"


def bramble(kind):
    def f(p):
        hang(p, p.stake("bramble", 0.66, 14, 0.2, 0.18, "s_bark"), kind, 13, 0.02, 0.05, 1.25)
    return f


def herb(pic, h, stems, per, L, W, lean=0.35, stem="s_stem", pitch=0.95, curl=0.45, r=0.0025):
    return lambda p: p.bush(pic, h, stems, per, L, W, lean, stem, r, pitch, curl)


def sprigs(pic, n, L, W, spread, stem=None, part_top=None):
    def f(p):
        for i in range(n):
            a, k = i * 2.4, math.sqrt((i + 0.5) / n)
            p.card(pic, (math.cos(a) * 0.012, math.sin(a) * 0.012, 0), a + p.u(-0.3, 0.3), spread * k, L * p.u(0.82, 1.08), W, 0.25, 2, 0.1)
            p.card(pic, (math.cos(a) * 0.012, math.sin(a) * 0.012, 0), a + 1.57, spread * k * 0.8, L * p.u(0.75, 1.0), W, 0.2, 2, 0.1)
    return f


def daisylike(leaf, pic, size, h, stems=5, per=4, L=0.1, W=0.07, lean=0.3, cup=0.12, pitch=0.9):
    def f(p):
        n, t = skirt(p, leaf, L * 1.1, W * 1.1).bush(leaf, h, stems if p.lite else stems + 2, per if p.lite else per + 1, L, W, lean, crown=False, r=0.0028, pitch=pitch)
        flowers(p, t, "f_" + pic, size, cup)
    return f


def _sunflower(p):
    pts = p.arc((0, 0, 0), p.u(-0.5, 0.5), 0.0, 1.3, 5, 0.16)
    p.tube(pts, 0.0088, "s_stem", 6, 0.0055)
    for i in range(13):
        c = along(pts, 0.07 + i * 0.07)
        yaw, k = i * 2.4 + p.u(-0.3, 0.3), 0.66 + 0.42 * math.sin(math.pi * (0.2 + i / 15))
        out = c + Vector((-math.sin(yaw), math.cos(yaw), 0)) * 0.05 + Vector((0, 0, 0.035))
        if not p.lite:
            p.tube([c, out], 0.0028, "s_stem", 3, 0.002)
        p.card("heart", c if p.lite else out, yaw, 0.9, 0.28 * k, 0.25 * k, 0.8, 3)
    p.part = "fruit"
    d = Vector((p.u(-0.3, 0.3), -1, 0.35)).normalized()
    top = pts[-1]
    p.tube([top, top + Vector((0, -0.01, 0.03)), top + Vector((0, -0.035, 0.035))], 0.008, "s_stem", 4)
    p.ball(top + Vector((0, -0.032, 0.04)), 0.05, "s_stem", 0.3, 8, 4, tilt=d)
    p.bloom("f_sunflower", top + Vector((0, -0.05, 0.045)), 0.27, d, 0.06, 12)
    p.part = "plant"


def _tulip(p):
    p.rosette("blade_blue", [(4, 0.4, 0.24, 0.07, 0.5)], segs=3)
    pts = p.arc((0, 0, 0), p.u(0, 6), 0.03, 0.27, 3, 0.1)
    p.tube(pts, 0.004, "s_stem_pale", 4)
    p.part = "fruit"
    for k in range(6):
        p.card("f_tulip", pts[-1] - Vector((0, 0, 0.004)), k * math.pi / 3, 0.75 if k % 2 else 0.68, 0.066, -0.05, -1.05, 4, -0.5)     # wound the other way: the outside is what shows
    p.part = "plant"


def _daffodil(p):
    blades(p, "blade_blue", 6, 0.3, 0.024, 0.25, 0.5)
    for k in range(2):
        a = p.u(0, 6)
        pts = p.arc((0, 0, 0), a, 0.05 + 0.1 * k, 0.32, 3, 0.15)
        p.tube(pts, 0.0035, "s_stem", 4)
        d = Vector((p.u(-0.7, 0.7), -1, 0.25)).normalized()
        p.part = "fruit"
        c = pts[-1] + d * 0.012
        p.bloom("f_daffodil", c, 0.1, d, 0.05)
        q = d.to_track_quat('Z', 'Y').to_matrix()
        prof = [(0.009, 0.0), (0.012, 0.016), (0.02, 0.032)]
        p.turned(c, prof, "s_pepper_gold", 9, tilt=d)
        p.part = "plant"


def _rose(p):
    n, t = skirt(p, "rose", 0.17, 0.13).bush("rose", 0.46, 4 if p.lite else 6, 6 if p.lite else 8, 0.17, 0.13, 0.3, "s_bark", 0.005, crown=False)
    p.part = "fruit"
    for q, d in t:
        f = (d + Vector((p.u(-0.3, 0.3), p.u(-0.5, 0.1), 0.5))).normalized()
        s = p.u(0.9, 1.1)
        p.ball(q, 0.01, "s_stem", 0.9, 6, 3)
        p.bloom("f_rose", q + f * 0.004, 0.09 * s, f, 0.34, 10)
        p.bloom("f_rose", q + f * 0.01, 0.068 * s, f, 0.55, 10, 0.4)
        p.bloom("f_rose", q + f * 0.016, 0.046 * s, f, 0.8, 8, 0.9)
        p.bloom("f_rose", q + f * 0.022, 0.026 * s, f, 1.0, 7, 0.2)
    p.part = "plant"


def spikes(pic, leafpic, n, h, L, W):
    def f(p):
        nd, t = p.bush(leafpic, h * 0.7, n, 3, 0.12, 0.08, 0.22, crown=False)
        p.part = "fruit"
        for q, d in t:
            y = p.u(0, 3)
            for k in range(3):
                p.card(pic, q - d * 0.04, y + k * 1.05, 0.06, L, W, 0.05, 1, 0.0)
        p.part = "plant"
    return f


def _lavender(p):
    if p.lite:
        p.rosette("rosemary", [(6, 0.8, 0.18, 0.09, 0.3)])
        for i in range(11):
            a, k = i * 2.4, math.sqrt((i + 0.5) / 11)
            tip = Vector((-math.sin(a) * 0.12 * k, math.cos(a) * 0.12 * k, p.u(0.24, 0.31) - 0.05 * k))
            p.tube([(0, 0, 0.02), tip], 0.002, "s_stem", 3)
            p.turned(tip, [(0, -0.004), (0.0085, 0.03), (0, 0.08)], "s_lavender", 5, tilt=tip)
        return
    # a loose mound of narrow gray-green leaves with the flower stems standing out of it
    p.rosette("rosemary", [(10, 1.05, 0.17, 0.085, 0.3), (9, 0.65, 0.19, 0.085, 0.25), (6, 0.25, 0.19, 0.08, 0.2)])
    for i in range(34):
        a, k = i * 2.4, math.sqrt((i + 0.5) / 34)
        pts = p.arc((-math.sin(a) * 0.03 * k, math.cos(a) * 0.03 * k, 0.03), a, 0.1 + 0.42 * k, p.u(0.22, 0.29), 2, 0.12)
        p.tube(pts, 0.0016, "s_stem", 3)
        d = (pts[-1] - pts[-2]).normalized()
        L = p.u(0.055, 0.08)
        p.turned(pts[-1], [(0, -0.004), (0.0062, 0.006), (0.0068, L * 0.45), (0, L)], "s_lavender", 5, tilt=d)


def _lily(p):
    n, t = p.bush("lance", 0.42, 2, 5, 0.15, 0.13, 0.15)
    p.part = "fruit"
    for q, d in t:
        for k in range(2):
            f = Vector((p.u(-0.8, 0.8), -0.8 if k else 0.8, 0.6)).normalized()
            p.tube([q, q + f * 0.03], 0.003, "s_stem", 3)
            p.bloom("f_lily", q + f * 0.03, 0.13, f, 0.3, 12)
    p.part = "plant"


def _oats(p):
    for i in range(13):
        a, k = i * 2.4, math.sqrt((i + 0.5) / 13)
        R = 0.02 if p.lite else 0.065 * k      # sown loose in a bed, bunched in a pot
        pts = p.arc((-math.sin(a) * R, math.cos(a) * R, 0), a, 0.12 * k, 0.52, 3, 0.25 * k)
        p.tube(pts, 0.0022, "s_straw", 3)
        p.card("blade", pts[1], a + 1.2, 0.5, 0.22, 0.03, 0.9, 2)
        p.part = "fruit"
        for t in (0, 1.57):
            p.card("oats", pts[-1] - Vector((0, 0, 0.02)), a + t, 0.2 * k, 0.19, 0.09, 0.5, 2, 0.0)
        p.part = "plant"


# id: (rows, across, how to draw one). A bed is 1.0 m by 0.24 m of plants.
PLANTS = {
    # vegetables
    "carrot": (2, 6, root("fern", "carrot", [(8, 0.55, 0.28, 0.16, 0.55)], 0.012)),
    "lettuce": (2, 3, leafy("lettuce", [(8, 1.0, 0.18, 0.17, 0.2), (7, 0.6, 0.16, 0.15, 0.1), (5, 0.2, 0.12, 0.12, 0.0)])),
    "tomato": (1, 3, _tomato), "cucumber": (1, 3, _cucumber), "zucchini": (1, 2, _zucchini), "pepper": (1, 4, _pepper), "chili": (1, 4, _chili),
    "eggplant": (1, 3, _eggplant), "broccoli": (1, 3, cole("broccoli", 0.16)), "cauliflower": (1, 3, cole("cauliflower", 0.1)), "cabbage": (1, 3, _cabbage),
    "kale": (1, 4, leafy("kale", [(7, 0.85, 0.3, 0.17, 0.5), (6, 0.35, 0.26, 0.14, 0.35)])), "spinach": (2, 5, leafy("spinach", [(7, 0.95, 0.15, 0.085, 0.3), (5, 0.4, 0.12, 0.07, 0.2)])),
    "chard": (1, 5, leafy("chard", [(6, 0.6, 0.32, 0.16, 0.5), (4, 0.2, 0.28, 0.13, 0.3)])), "onion": (2, 5, _onion), "garlic": (2, 5, _garlic), "leek": (2, 5, _leek),
    "potato": (1, 4, _potato), "sweetpotato": (1, 3, _yam), "beet": (2, 5, root("beet", "beet", [(7, 0.55, 0.22, 0.11, 0.5)], 0.012)),
    "turnip": (2, 4, root("radish", "turnip", [(8, 0.65, 0.24, 0.11, 0.5)], 0.014)), "radish": (2, 7, root("radish", "radish", [(6, 0.6, 0.14, 0.07, 0.4)], 0.008, 1.2)),
    "parsnip": (2, 5, root("parsnip", "parsnip", [(7, 0.5, 0.27, 0.15, 0.6)], 0.008)), "celery": (1, 5, _celery), "corn": (2, 4, _corn), "peas": (1, 5, _peas), "beans": (1, 5, _beans),
    "pumpkin": (1, 2, ground("squash", "pumpkin", 9, 0.22, 0.21, [(0.13, -0.05, None), (-0.16, 0.06, None)])),
    "squash": (1, 2, ground("squash", "squash", 9, 0.2, 0.2, [(0.12, -0.06, (0.9, 0.4, 0.25)), (-0.1, 0.08, (-0.6, 0.9, 0.3)), (-0.08, -0.09, (-0.9, -0.2, 0.25))], 1.0)),
    # fruit
    "strawberry": (2, 4, _strawberry), "blueberry": (1, 3, _blueberry), "raspberry": (1, 5, bramble("raspberry")), "blackberry": (1, 5, bramble("blackberry")),
    "watermelon": (1, 2, ground("melon", "watermelon", 10, 0.15, 0.17, [(0.11, -0.05, (1, 0.3, 0.05)), (-0.12, 0.05, (0.3, 1, 0.05))])),
    "cantaloupe": (1, 2, ground("cucumber", "cantaloupe", 10, 0.15, 0.16, [(0.12, -0.05, None), (-0.13, 0.05, None), (0.01, 0.1, None)])),
    # herbs
    "basil": (2, 4, herb("basil", 0.19, 6, 6, 0.1, 0.075)), "parsley": (2, 5, leafy("parsley", [(8, 0.8, 0.19, 0.16, 0.4), (6, 0.3, 0.18, 0.14, 0.2)])),
    "mint": (2, 4, herb("mint", 0.22, 6, 6, 0.075, 0.045)), "cilantro": (2, 5, leafy("parsley", [(7, 0.6, 0.23, 0.13, 0.3), (6, 0.25, 0.24, 0.12, 0.2)])),
    "dill": (2, 5, leafy("dill", [(6, 0.5, 0.34, 0.24, 0.4), (4, 0.15, 0.38, 0.22, 0.2)])), "chives": (2, 5, lambda p: blades(p, "blade", 22, 0.24, 0.007, 0.35, 0.4)),
    "rosemary": (1, 4, sprigs("rosemary", 13, 0.32, 0.075, 0.5)), "thyme": (2, 5, sprigs("thyme", 14, 0.15, 0.05, 1.0)), "sage": (1, 4, herb("sage", 0.24, 6, 6, 0.11, 0.05, 0.4)),
    "lavender": (1, 5, _lavender), "chamomile": (2, 4, daisylike("feather", "daisy", 0.034, 0.27, 8, 3, 0.11, 0.08)),
    # flowers
    "sunflower": (1, 4, _sunflower), "marigold": (2, 4, daisylike("feather", "marigold", 0.066, 0.2, 6, 4, 0.1, 0.075, 0.35, 0.3)),
    "zinnia": (2, 4, daisylike("oval", "zinnia", 0.08, 0.34, 4, 4, 0.1, 0.055, 0.22, 0.16)), "daisy": (2, 4, daisylike("lance", "daisy", 0.075, 0.32, 5, 3, 0.13, 0.08, 0.28)),
    "poppy": (2, 4, daisylike("feather", "poppy", 0.085, 0.36, 4, 3, 0.15, 0.1, 0.22, 0.34)), "tulip": (2, 9, _tulip), "daffodil": (2, 7, _daffodil), "rose": (1, 3, _rose),
    "dahlia": (1, 4, daisylike("dahlia", "dahlia", 0.12, 0.4, 4, 5, 0.17, 0.14, 0.26, 0.2)), "petunia": (2, 4, daisylike("sprig", "petunia", 0.066, 0.17, 7, 4, 0.1, 0.07, 0.5, 0.26)),
    "pansy": (2, 5, daisylike("oval", "pansy", 0.055, 0.14, 5, 4, 0.065, 0.04, 0.4, 0.05)), "snapdragon": (2, 5, lambda p: spikes("snap_pink" if p.rnd.random() < 0.6 else "snap_gold", "lance", 3, 0.3, 0.26, 0.2)(p)),
    "lily": (2, 4, _lily),
    # feed for the horses
    "oats": (2, 7, _oats), "alfalfa": (2, 5, herb("alfalfa", 0.3, 8, 4, 0.16, 0.11, 0.35)),
}


def bed(sheet, pid, seed=0):
    """One garden bed full of a plant: the "plant" part and the "fruit" part."""
    rows, across, make = PLANTS[pid]
    p = Plants(sheet, sum(map(ord, pid)) + seed)
    for r in range(rows):
        for i in range(across):
            x = (i - (across - 1) / 2) * 1.0 / across + p.u(-0.015, 0.015) + (0.03 if r else -0.03 if rows > 1 else 0)
            y = (r - (rows - 1) / 2) * 0.2 + p.u(-0.012, 0.012)
            p.M = Matrix.Translation((x, y, 0)) @ Matrix.Rotation(0 if pid in ("sunflower", "daffodil", "watermelon", "cantaloupe", "pumpkin", "squash") else p.u(0, 6.28), 4, 'Z') @ Matrix.Scale(p.u(0.9, 1.06), 4)
            make(p)
    p.M = Matrix.Identity(4)
    return p


def pot(p, at, r=0.055, h=0.095, clay=True):
    """A pot of soil. Returns the soil's height."""
    keep = p.M
    p.M = keep @ Matrix.Translation(at)
    pic = "s_clay" if clay else "s_plastic"
    if p.lite:          # a plain cone of a pot with a rim, seen from a few feet away
        p.turned((0, 0, 0), [(r * 0.7, 0.001), (r * 0.98, h * 0.8), (r * 1.08, h), (r * 0.92, h * 0.96)], pic, 12)
        p.turned((0, 0, 0), [(r * 0.95, h * 0.9), (0, h * 0.91)], "s_soil", 12)
        p.M = keep
        return h * 0.89
    p.turned((0, 0, 0), [(0, 0.001), (r * 0.7, 0.001), (r * 0.93, h * 0.78), (r * 1.06, h * 0.78), (r * 1.08, h), (r * 0.95, h), (r * 0.92, h * 0.88)], pic, 12)
    p.turned((0, 0, 0), [(r * 0.93, h * 0.87), (r * 0.5, h * 0.9), (0, h * 0.91)], "s_soil", 10)
    p.M = keep
    return h * 0.89


def potted(p, pid, at, size=0.5, r=0.055, ripe=False, clay=True, turn=None):
    """One young (or full) plant of a kind in a pot."""
    keep = p.M
    z = pot(p, at, r, r * 1.72, clay)
    was = {k: len(b.faces) for k, b in p.bm.items()}
    p.M = keep @ Matrix.Translation(Vector(at) + Vector((0, 0, z))) @ Matrix.Rotation(p.u(0, 6.28) if turn is None else turn, 4, 'Z') @ Matrix.Scale(size, 4)
    PLANTS[pid][2](p)
    if not ripe:
        b = p.bm["fruit"]
        b.faces.ensure_lookup_table()
        bmesh.ops.delete(b, geom=b.faces[was["fruit"]:], context='FACES')
    p.M = keep
