"""The hand tools and loads of the city jobs (B1810): what the player holds while a job task is done by hand (JobTask.cs).

Run (pip bpy works):  python3 -I build_job_tools.py -- <out_dir> [preview.png]
  e.g. python3 -I Tools/world/build_job_tools.py -- Assets/Jobs/Resources/JobTools

Writes one FBX each, all our own models (no outside assets):
  Pitchfork    a four-tine hay fork: ash handle, steel ferrule and bowed head, tines curving forward to points
  BodyBrush    an oval wooden-backed grooming brush with a leather hand strap and a block of dark bristles
  Hammer       a farrier's driving hammer: hickory handle, steel head with a round face and a claw
  Rasp         a farrier's rasp: a long flat steel file on a turned wooden handle
  Bandage      a roll of cotton leg bandage with a loose tail
  Bucket       a galvanized pail with a rolled rim, ribs, a wire bail with a wooden grip, and water in it
  HayFlake     a flake off a bale: a ragged slab of hay with stray stalks and two twines
  LunchBag     a brown paper bag with gusseted sides and a folded top
  Crate        a slatted wooden produce crate with corner posts and hand slots

Axes: Blender z is Unity's local up and Blender -y is Unity's local forward. Where each model's origin is (the grip,
the bail, the middle) is said at its builder; JobTask.MakeProp relies on it. Materials are named jt_<kind> (wood, steel,
bristle, leather, cloth, galv, water, hay, twine, paper); JobTask gives each kind its own lit material.
"""
import math
import os
import random
import sys

import bpy  # noqa: E402  (bpy first: it provides bmesh)
import bmesh
from mathutils import Matrix, Vector, noise

HERE = os.path.dirname(os.path.abspath(__file__))
TEX_DIR = os.path.join(HERE, "..", "..", "Assets", "Jobs", "Resources", "JobTools", "Tex")
# Which texture each kind of stuff wears (job_tool_textures.py makes them), and how many meters one repeat covers.
TEX = {"wood": ("wood_handle", 0.3), "crate": ("wood_crate", 0.45), "wood_dark": ("wood_dark", 0.45), "steel": ("steel", 0.22), "bristle": ("bristle", 0.05),
       "leather": ("leather", 0.12), "cloth": ("cloth", 0.09), "galv": ("galv", 0.4), "hay": ("hay", 0.28), "hay_dark": ("hay", 0.28),
       "twine": ("twine", 0.03), "paper": ("paper", 0.3)}
ARGS = sys.argv[sys.argv.index("--") + 1:]
OUT = ARGS[0]
PREVIEW = ARGS[1] if len(ARGS) > 1 else None
bpy.ops.wm.read_factory_settings(use_empty=True)
random.seed(7)

COLORS = {
    "wood": (0.45, 0.31, 0.17, 1), "crate": (0.43, 0.31, 0.19, 1), "wood_dark": (0.3, 0.2, 0.12, 1), "steel": (0.32, 0.32, 0.34, 1), "bristle": (0.12, 0.09, 0.06, 1),
    "leather": (0.24, 0.13, 0.07, 1), "cloth": (0.9, 0.88, 0.82, 1), "galv": (0.62, 0.64, 0.66, 1), "water": (0.16, 0.25, 0.3, 1),
    "hay": (0.66, 0.55, 0.27, 1), "hay_dark": (0.5, 0.43, 0.2, 1), "twine": (0.8, 0.42, 0.14, 1), "paper": (0.62, 0.47, 0.31, 1),
}
MATS = {}


def mat(kind):
    if kind not in MATS:
        m = bpy.data.materials.new("jt_" + kind)
        m.diffuse_color = COLORS[kind]
        m.use_nodes = True
        b = m.node_tree.nodes.get("Principled BSDF")
        if b:
            b.inputs["Base Color"].default_value = COLORS[kind]
            tex = TEX.get(kind)
            path = os.path.join(TEX_DIR, tex[0] + ".jpg") if tex else None
            if path and os.path.exists(path):
                node = m.node_tree.nodes.new("ShaderNodeTexImage")
                node.image = bpy.data.images.load(path)
                if kind == "hay_dark":
                    mix = m.node_tree.nodes.new("ShaderNodeMix")
                    mix.data_type = 'RGBA'; mix.blend_type = 'MULTIPLY'; mix.inputs[0].default_value = 1.0
                    mix.inputs[7].default_value = (0.72, 0.74, 0.62, 1)
                    m.node_tree.links.new(node.outputs["Color"], mix.inputs[6])
                    m.node_tree.links.new(mix.outputs[2], b.inputs["Base Color"])
                else:
                    m.node_tree.links.new(node.outputs["Color"], b.inputs["Base Color"])
            b.inputs["Metallic"].default_value = 0.9 if kind in ("steel", "galv") else 0.0
            b.inputs["Roughness"].default_value = {"steel": 0.4, "galv": 0.45, "water": 0.08, "leather": 0.55}.get(kind, 0.85)
        MATS[kind] = m
    return MATS[kind]


X, Y, Z = Vector((1, 0, 0)), Vector((0, 1, 0)), Vector((0, 0, 1))


class Model:
    """Several parts in one mesh, each with its material."""

    def __init__(self, name):
        self.name = name
        self.bm = bmesh.new()
        self.kinds = []
        self.parts = []        # (faces, kind, grain axis or None for the part's longest side)

    def _mat(self, kind):
        if kind not in self.kinds:
            self.kinds.append(kind)
        return self.kinds.index(kind)

    def loft(self, rings, kind, caps=True):
        """Skins rings (lists of points, all the same count) into a tube."""
        bm, mi = self.bm, self._mat(kind)
        V = [[bm.verts.new(p) for p in r] for r in rings]
        n = len(rings[0])
        faces = []
        for a, b in zip(V, V[1:]):
            for i in range(n):
                faces.append(bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i])))
        if caps:
            faces.append(bm.faces.new(list(reversed(V[0]))))
            faces.append(bm.faces.new(V[-1]))
        for f in faces:
            f.material_index = mi
        self.parts.append((faces, kind, None))
        return faces

    def tube(self, path, radii, kind, n=8, flat=None, caps=True):
        """A round section swept along a path of points; with flat=(a, b, axis) an oval one, b wide along the axis and a across it."""
        rings = []
        up = None
        for i, c in enumerate(path):
            t = (path[min(i + 1, len(path) - 1)] - path[max(i - 1, 0)]).normalized()
            if up is None:
                up = t.orthogonal().normalized() if flat is None else flat[2]
            side = t.cross(up).normalized()
            up = side.cross(t).normalized()
            r = radii[i] if isinstance(radii, (list, tuple)) else radii
            ra, rb = (r, r) if flat is None else (flat[0] * r, flat[1] * r)
            rings.append([c + side * (ra * math.cos(2 * math.pi * k / n)) + up * (rb * math.sin(2 * math.pi * k / n)) for k in range(n)])
        return self.loft(rings, kind, caps)

    def lathe(self, profile, kind, n=20, axis=Z, origin=Vector((0, 0, 0)), caps=True):
        """Spins a profile of (radius, height) pairs around an axis."""
        a = axis.normalized()
        u = a.orthogonal().normalized()
        v = a.cross(u)
        rings = [[origin + a * h + (u * math.cos(2 * math.pi * k / n) + v * math.sin(2 * math.pi * k / n)) * r for k in range(n)] for r, h in profile]
        return self.loft(rings, kind, caps)

    def box(self, c, size, kind, bevel=0.0, rot=None):
        bm, mi = self.bm, self._mat(kind)
        made = bmesh.ops.create_cube(bm, size=1.0)["verts"]
        m = Matrix.Translation(c) @ (rot or Matrix.Identity(4)) @ Matrix.Diagonal((size[0], size[1], size[2], 1))
        bmesh.ops.transform(bm, matrix=m, verts=made)
        faces = set(f for v in made for f in v.link_faces)
        if bevel > 0:
            edges = list(set(e for v in made for e in v.link_edges))
            got = bmesh.ops.bevel(bm, geom=edges, offset=bevel, segments=2, affect='EDGES', profile=0.5)
            faces = set(f for f in bm.faces if f.is_valid and (f in faces or f in got["faces"]))
        for f in faces:
            if f.is_valid:
                f.material_index = mi
        self.parts.append((list(faces), kind, None))

    def unwrap(self):
        """Texture coordinates in real meters: v runs along each part's grain (its longest side unless told), u across it, by
        the side each face looks to. So wood grain runs along a handle or a slat, and bristles and stalks run their own way."""
        bm = self.bm
        uv = bm.loops.layers.uv.new("UVMap")
        for faces, kind, grain in self.parts:
            faces = [f for f in faces if f.is_valid]
            if not faces:
                continue
            tile = TEX.get(kind, ("", 0.3))[1]
            if grain is None:
                cs = [v.co for f in faces for v in f.verts]
                ext = [max(c[i] for c in cs) - min(c[i] for c in cs) for i in range(3)]
                grain = ext.index(max(ext))
            a, b = [i for i in range(3) if i != grain]
            for f in faces:
                n = f.normal
                if abs(n[grain]) > max(abs(n[a]), abs(n[b])):
                    ua, va = a, b               # an end: straight on
                else:
                    ua, va = (a if abs(n[a]) < abs(n[b]) else b), grain
                for lp in f.loops:
                    lp[uv].uv = (lp.vert.co[ua] / tile, lp.vert.co[va] / tile)

    def done(self):
        bm = self.bm
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
        self.unwrap()
        for f in bm.faces:
            f.smooth = True
        for e in bm.edges:
            if len(e.link_faces) == 2 and e.calc_face_angle(0) > math.radians(40):
                e.smooth = False
        me = bpy.data.meshes.new(self.name)
        bm.to_mesh(me)
        bm.free()
        for k in self.kinds:
            me.materials.append(mat(k))
        o = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(o)
        return o


def arc(a, b, bulge, n=10):
    """Points from a to b, bowed out by the vector bulge at the middle."""
    return [a.lerp(b, i / n) + bulge * math.sin(math.pi * i / n) for i in range(n + 1)]


# ---------------------------------------------------------------- pitchfork: grip end at the origin, handle up z, tines curve to -y
def pitchfork():
    m = Model("Pitchfork")
    # Ash handle 1.08 m, a touch thicker in the middle, rounded butt.
    hs = [(0.0, 0.006), (0.004, 0.012), (0.015, 0.0155), (0.3, 0.0165), (0.7, 0.017), (1.0, 0.0155), (1.08, 0.014)]
    m.tube([Z * z for z, _ in hs], [r for _, r in hs], "wood", 10)
    # Steel ferrule and the neck that carries the head.
    m.lathe([(0.0165, 1.03), (0.0172, 1.035), (0.016, 1.09), (0.012, 1.13), (0.009, 1.165)], "steel", 12)
    # The bowed crossbar, and four tines springing from it.
    half, zbar = 0.108, 1.165
    bar = [Vector((x, 0, zbar + 0.02 * (1 - (x / half) ** 2))) for x in [half * (i / 6 - 1) for i in range(13)]]
    m.tube(bar, 0.0065, "steel", 8)
    for x in (-half, -half / 3, half / 3, half):
        z0 = zbar + 0.02 * (1 - (x / half) ** 2)
        pts, rad = [], []
        for i in range(13):
            t = i / 12
            # Up from the bar and sweeping forward, as a hay fork's tines do.
            pts.append(Vector((x * (1 + 0.04 * t), -0.055 * t * t - 0.012 * math.sin(math.pi * t), z0 + 0.3 * t)))
            rad.append(0.0058 * (1 - t) ** 0.7 + 0.0009)
        m.tube(pts, rad, "steel", 6)
    return m.done()


# ---------------------------------------------------------------- body brush: middle at the origin, long along y, bristles down
def body_brush():
    m = Model("BodyBrush")
    L, W = 0.085, 0.0375
    rings, low = [], []
    for i in range(17):
        s = -1 + 2 * i / 16
        w = W * max(0.05, (1 - abs(s) ** 2.6)) ** 0.5
        y = L * s
        dome = 0.006 * (1 - s * s)
        # The wooden back: flat underneath, edges rounded, the top gently domed.
        rings.append([Vector((w * cx, y, cz * (0.009 + (dome if cz > 0 else 0)) + 0.009)) for cx, cz in
                      ((-1, -1), (-1.04, -0.2), (-0.98, 0.55), (-0.6, 0.95), (0, 1.05), (0.6, 0.95), (0.98, 0.55), (1.04, -0.2), (1, -1))])
        wb = w * 0.9
        low.append((wb, y * 0.94))
    m.loft(rings, "wood")
    # The bristles: a block set in from the edge, flaring a little, uneven underneath.
    br = []
    for depth, flare in ((0.0, 1.0), (-0.012, 1.05), (-0.026, 1.1), (-0.03, 1.02)):
        ring = [Vector((-wb * flare, y * (1 + (flare - 1) * 0.5), depth + (0.0015 * math.sin(k * 2.3) if depth < -0.02 else 0))) for k, (wb, y) in enumerate(low)]
        ring += [Vector((wb * flare, y * (1 + (flare - 1) * 0.5), depth + (0.0015 * math.cos(k * 1.7) if depth < -0.02 else 0))) for k, (wb, y) in reversed(list(enumerate(low)))]
        br.append(ring)
    m.loft(br, "bristle")
    m.parts[-1] = (m.parts[-1][0], "bristle", 2)        # the hairs run down, not along the brush
    # The leather strap over the back of the hand.
    strap = arc(Vector((-W * 1.02, 0, 0.012)), Vector((W * 1.02, 0, 0.012)), Z * 0.034, 12)
    m.tube(strap, 1.0, "leather", 8, flat=(0.0018, 0.017, Y))
    for sx in (-1, 1):
        m.lathe([(0.0, 0.0), (0.0035, 0.0005), (0.003, 0.002), (0.0, 0.0026)], "steel", 8, axis=X * sx, origin=Vector((sx * W * 1.04, 0, 0.012)))
    return m.done()


# ---------------------------------------------------------------- farrier's hammer: grip at the origin, handle up z, face to -y
def hammer():
    m = Model("Hammer")
    hs = [(-0.06, 0.6), (-0.055, 0.95), (-0.03, 1.12), (0.0, 1.0), (0.06, 0.86), (0.15, 0.84), (0.22, 0.92), (0.262, 1.02)]
    m.tube([Z * z for z, _ in hs], [w for _, w in hs], "wood", 12, flat=(0.0115, 0.016, Y))
    eye = 0.262
    secs = []
    # From the round, slightly crowned face, through the neck and the cheeks at the eye, to the root of the claw.
    for y, rx, rz, sq in ((-0.058, 0.009, 0.009, 0), (-0.056, 0.0125, 0.0125, 0), (-0.045, 0.013, 0.013, 0), (-0.036, 0.0105, 0.0105, 0), (-0.02, 0.0105, 0.012, 0.5),
                          (-0.012, 0.0125, 0.016, 1), (0.012, 0.0125, 0.016, 1), (0.02, 0.0115, 0.012, 0.6)):
        ring = []
        for k in range(8):
            a = 2 * math.pi * (k + 0.5) / 8
            c, s = math.cos(a), math.sin(a)
            # sq squares the round section off toward the eye.
            f = 1 + sq * 0.16 * abs(math.sin(2 * a))
            ring.append(Vector((rx * c * f, y, eye + rz * s * f)))
        secs.append(ring)
    m.loft(secs, "steel")
    # Two claws, flattening, spreading and curving down.
    for sx in (-1, 1):
        pts, rad = [], []
        for i in range(8):
            t = i / 7
            pts.append(Vector((sx * (0.0052 + 0.002 * t), 0.018 + 0.036 * t, eye + 0.002 - 0.015 * t * t)))
            rad.append(1 - 0.6 * t)
        m.tube(pts, rad, "steel", 6, flat=(0.0085, 0.0046, X))
    # The wedge in the eye.
    m.box(Vector((0, 0, eye + 0.0165)), (0.006, 0.02, 0.003), "steel")
    return m.done()


# ---------------------------------------------------------------- rasp: grip middle at the origin, blade up z
def rasp():
    m = Model("Rasp")
    m.lathe([(0.0, -0.055), (0.011, -0.05), (0.015, -0.03), (0.0135, 0.0), (0.0155, 0.035), (0.012, 0.05), (0.0095, 0.055)], "wood", 12)
    m.lathe([(0.0098, 0.047), (0.0104, 0.049), (0.0104, 0.058), (0.007, 0.06)], "steel", 12)
    # The blade: flat, a little thinner at the edges, the far end rounded off.
    rings = []
    for z, w in ((0.058, 0.3), (0.075, 0.75), (0.1, 1.0), (0.37, 1.0), (0.395, 0.85), (0.408, 0.5), (0.412, 0.2)):
        rings.append([Vector((0.0175 * w * cx, 0.0032 * cy, z)) for cx, cy in ((-1, -0.5), (-0.8, -1), (0.8, -1), (1, -0.5), (1, 0.5), (0.8, 1), (-0.8, 1), (-1, 0.5))])
    m.loft(rings, "steel")
    return m.done()


# ---------------------------------------------------------------- bandage roll: middle at the origin, the roll's axis along x
def bandage():
    m = Model("Bandage")
    R, H = 0.028, 0.0375
    prof = [(0.0, -H)]
    # Each end shows the wound layers as rings.
    rs = [0.005 + (R - 0.005) * i / 9 for i in range(10)]
    for i, r in enumerate(rs):
        prof.append((r, -H + (0.0009 if i % 2 else 0.0)))
    prof += [(R, -H + 0.002), (R, H - 0.002)]
    for i, r in reversed(list(enumerate(rs))):
        prof.append((r, H - (0.0009 if i % 2 else 0.0)))
    prof.append((0.0, H))
    m.lathe(prof, "cloth", 24, axis=X, caps=False)
    # The loose end: off the top of the roll, hanging in an easy curve.
    pts = [Vector((0, -R * math.sin(a), R * math.cos(a) + 0.0006)) for a in (-0.5, -0.25, 0.0)]
    for i in range(1, 11):
        t = i / 10
        pts.append(Vector((0.004 * t, -(0.02 + 0.075 * t), R + 0.0006 - 0.06 * t * t - 0.004 * math.sin(6 * t))))
    m.tube(list(reversed(pts)), 1.0, "cloth", 6, flat=(0.0007, H * 0.98, X))
    return m.done()


# ---------------------------------------------------------------- bucket: the bail's grip at the origin, the pail hanging below
def bucket():
    m = Model("Bucket")
    Rb, Rt, Hh = 0.1, 0.138, 0.25
    drop = 0.155 + Hh            # the bottom, below the grip

    def r_at(h):
        return Rb + (Rt - Rb) * h / Hh

    out = [(0.0, 0.006), (Rb - 0.008, 0.006), (Rb - 0.006, 0.0), (Rb + 0.001, 0.0), (r_at(0.012) + 0.001, 0.012)]
    for rib in (0.085, 0.17):
        out += [(r_at(rib - 0.008), rib - 0.008), (r_at(rib) + 0.0035, rib - 0.003), (r_at(rib) + 0.0035, rib + 0.003), (r_at(rib + 0.008), rib + 0.008)]
    # The rolled rim, then down the inside to the water.
    out += [(Rt, Hh - 0.006), (Rt + 0.0045, Hh - 0.003), (Rt + 0.0045, Hh + 0.002), (Rt + 0.001, Hh + 0.004), (Rt - 0.003, Hh + 0.001), (Rt - 0.004, Hh - 0.008)]
    water = Hh * 0.72
    out += [(r_at(water) - 0.003, water)]
    m.lathe([(r, h - drop) for r, h in out], "galv", 28, caps=False)
    m.lathe([(r_at(water) - 0.003, water - drop), (r_at(water) * 0.5, water - drop + 0.0006), (0.0, water - drop)], "water", 28, caps=False)
    # Ears riveted under the rim, and the wire bail with its wooden grip.
    for sx in (-1, 1):
        m.box(Vector((sx * (Rt + 0.004), 0, Hh - 0.03 - drop)), (0.004, 0.03, 0.045), "galv", 0.0012)
        m.lathe([(0.0, 0.0), (0.004, 0.0006), (0.0034, 0.0022), (0.0, 0.003)], "galv", 8, axis=X * sx, origin=Vector((sx * (Rt + 0.006), 0, Hh - 0.04 - drop)))
    ear = Hh - 0.018 - drop
    bail = []
    for i in range(25):
        a = math.pi * i / 24
        bail.append(Vector((-(Rt + 0.008) * math.cos(a), 0, ear + (0 - ear) * math.sin(a) ** 0.85)))
    m.tube(bail, 0.0026, "steel", 6)
    m.lathe([(0.0, -0.052), (0.0085, -0.05), (0.0105, -0.03), (0.011, 0.0), (0.0105, 0.03), (0.0085, 0.05), (0.0, 0.052)], "wood", 10, axis=X, origin=Vector((0, 0, 0)))
    return m.done()


# ---------------------------------------------------------------- hay flake: middle at the origin, 0.5 wide (x), 0.36 deep (y), 0.16 thick
def hay_flake():
    m = Model("HayFlake")
    bm = m.bm
    # A flake is pressed layers of stalks: thin ragged sheets, one on the other, no two the same size.
    layers = 9
    for li in range(layers):
        mi = m._mat("hay" if li % 3 else "hay_dark")
        z0 = -0.08 + 0.16 * li / layers
        th = 0.16 / layers
        nx, ny = 16, 11
        sx, sy = 0.25 * random.uniform(0.94, 1.03), 0.18 * random.uniform(0.93, 1.04)
        ox, oy = random.uniform(-0.008, 0.008), random.uniform(-0.008, 0.008)
        grid = [[None] * (ny + 1) for _ in range(2 * (nx + 1))]
        for k, zz in enumerate((z0, z0 + th * 0.92)):
            for i in range(nx + 1):
                for j in range(ny + 1):
                    u, v = i / nx * 2 - 1, j / ny * 2 - 1
                    rim = max(abs(u), abs(v))
                    p = Vector((ox + sx * u, oy + sy * v, zz))
                    n = noise.noise_vector(Vector((p.x * 14, p.y * 14, li * 3.1)))
                    # The rim frays in and out; the sheet rides up and down a little.
                    fray = 0.014 * n.x * (rim ** 6) + 0.006 * n.y * rim ** 6
                    p.x += fray * (1 if abs(u) >= abs(v) else 0.3) * (1 if u > 0 else -1)
                    p.y += fray * (1 if abs(v) > abs(u) else 0.3) * (1 if v > 0 else -1)
                    p.z += 0.004 * n.z + 0.006 * noise.noise(Vector((p.x * 5, p.y * 5, 1.7)))
                    grid[k * (nx + 1) + i][j] = bm.verts.new(p)
        sheet = []
        m.parts.append((sheet, "hay", 0))          # the stalks of a flake lie along it

        def quad(a, b, c, d):
            f = bm.faces.new((a, b, c, d))
            f.material_index = mi
            sheet.append(f)
        for i in range(nx):
            for j in range(ny):
                quad(grid[i][j], grid[i][j + 1], grid[i + 1][j + 1], grid[i + 1][j])
                t0 = nx + 1
                quad(grid[t0 + i][j], grid[t0 + i + 1][j], grid[t0 + i + 1][j + 1], grid[t0 + i][j + 1])
        t0 = nx + 1
        for i in range(nx):
            quad(grid[i][0], grid[i + 1][0], grid[t0 + i + 1][0], grid[t0 + i][0])
            quad(grid[i][ny], grid[t0 + i][ny], grid[t0 + i + 1][ny], grid[i + 1][ny])
        for j in range(ny):
            quad(grid[0][j], grid[t0][j], grid[t0][j + 1], grid[0][j + 1])
            quad(grid[nx][j], grid[nx][j + 1], grid[t0 + nx][j + 1], grid[t0 + nx][j])
    # Stalks standing out of the cut sides and lying loose on top.
    for k in range(420):
        mi = m._mat("hay" if k % 4 else "hay_dark")
        side = random.choice("xxxyyyz")
        p = Vector((random.uniform(-0.24, 0.24), random.uniform(-0.17, 0.17), random.uniform(-0.075, 0.075)))
        d = Vector((random.uniform(-1, 1), random.uniform(-1, 1), random.uniform(-0.25, 0.25)))
        if side == "x":
            p.x = math.copysign(0.24, p.x); d.x = math.copysign(abs(d.x) + 1.4, p.x)
        elif side == "y":
            p.y = math.copysign(0.17, p.y); d.y = math.copysign(abs(d.y) + 1.4, p.y)
        else:
            p.z = 0.08; d.z = random.uniform(0.02, 0.3)
        d.normalize()
        ln = random.uniform(0.025, 0.085)
        w = d.cross(Z).normalized() * random.uniform(0.0009, 0.0019)
        a, mid, b = p - d * 0.015, p + d * ln * 0.55, p + d * ln + Vector((0, 0, -0.02 * random.random()))
        v = [bm.verts.new(q) for q in (a - w, a + w, mid + w * 0.8, mid - w * 0.8, b + w * 0.25, b - w * 0.25)]
        blade = [bm.faces.new((v[0], v[1], v[2], v[3])), bm.faces.new((v[3], v[2], v[4], v[5]))]
        for f in blade:
            f.material_index = mi
        ax = [abs(d.x), abs(d.y), abs(d.z)]
        m.parts.append((blade, "hay", ax.index(max(ax))))
    # Two twines around it, biting into the hay.
    for x in (-0.13, 0.12):
        loop = []
        for i in range(37):
            a = 2 * math.pi * i / 36
            c, s = math.cos(a), math.sin(a)
            k = max(abs(c) / 0.186, abs(s) / 0.083)
            loop.append(Vector((x, c / k, s / k)))
        m.tube(loop, 0.0026, "twine", 5, caps=False)
    return m.done()


# ---------------------------------------------------------------- lunch bag: the folded top at the origin, the bag hanging below
def lunch_bag():
    m = Model("LunchBag")
    Wd, Dp, Hh = 0.1, 0.06, 0.25
    rings = []
    for i in range(15):
        t = i / 14                     # 0 the bottom, 1 the fold
        z = -Hh + Hh * t
        close = max(0.0, (t - 0.55) / 0.45) ** 1.6          # the top comes together
        d = Dp * (1 - 0.86 * close)
        w = Wd * (1 + 0.02 * math.sin(t * 9) + 0.05 * close)
        gus = Dp * 0.55 * close + 0.004 * (1 if t > 0.05 else 0)      # the side gussets fold in
        wob = 0.003 * math.sin(t * 13)
        rings.append([Vector((-w, -d, z)), Vector((0, -d - 0.004 * (1 - close) + wob, z)), Vector((w, -d, z)), Vector((w - gus, 0, z)),
                      Vector((w, d, z)), Vector((0, d + 0.004 * (1 - close) - wob, z)), Vector((-w, d, z)), Vector((-w + gus, 0, z))])
    # The top is pressed flat and folded over toward the front.
    last = rings[-1]
    for ang, rise in ((35, 0.012), (80, 0.02), (130, 0.022), (165, 0.016)):
        ra = math.radians(ang)
        c = Vector((0, -0.016 * (1 - math.cos(ra)) - 0.003, rise * math.sin(ra) * 0.6 + 0.004 * math.sin(ra)))
        ring = []
        for p in last:
            thick = p.y                      # which sheet of the flattened top this point is on
            ring.append(Vector((p.x, c.y + thick * math.cos(ra) * 0.5, c.z + thick * math.sin(ra) * 0.5 - 0.0)))
        rings.append(ring)
    m.loft(rings, "paper")
    return m.done()


# ---------------------------------------------------------------- crate: middle at the origin, 0.44 (x) by 0.32 (y) by 0.26 high
def crate():
    m = Model("Crate")
    L, D, Hh, t = 0.22, 0.16, 0.13, 0.011
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box(Vector((sx * (L - 0.016), sy * (D - 0.016), 0)), (0.028, 0.028, Hh * 2), "wood_dark", 0.003)
    for k, z in enumerate((-0.088, 0.0, 0.088)):
        for sy in (-1, 1):
            m.box(Vector((0, sy * (D + t / 2 - 0.002), z + 0.002 * (k - 1))), (L * 2 + 0.006, t, 0.072), "crate", 0.0025)
        for sx in (-1, 1):
            if z > 0.05:
                # The top end slat leaves a hand slot.
                m.box(Vector((sx * (L + t / 2 - 0.002), 0, z + 0.022)), (t, D * 2 + 0.006, 0.028), "crate", 0.0025)
                for sy in (-1, 1):
                    m.box(Vector((sx * (L + t / 2 - 0.002), sy * (D - 0.045), z - 0.014)), (t, 0.096, 0.044), "crate", 0.0025)
            else:
                m.box(Vector((sx * (L + t / 2 - 0.002), 0, z)), (t, D * 2 + 0.006, 0.072), "crate", 0.0025)
    for i in range(5):
        y = -D + 0.03 + i * (2 * D - 0.06) / 4
        m.box(Vector((0, y, -Hh + t / 2)), (L * 2 - 0.004, 0.056, t), "crate", 0.0025)
    return m.done()


BUILDERS = [pitchfork, body_brush, hammer, rasp, bandage, bucket, hay_flake, lunch_bag, crate]
os.makedirs(OUT, exist_ok=True)
objs = []
for b in BUILDERS:
    o = b()
    objs.append(o)
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, o.name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='EDGE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False)
    print("RESULT", o.name, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons), "size", tuple(round(d, 3) for d in o.dimensions))

if PREVIEW:
    # One close-up of each on a gray floor under a soft sun. Blender previews, not Unity screenshots.
    bpy.ops.mesh.primitive_plane_add(size=8)
    floor = bpy.context.object
    fm = bpy.data.materials.new("floor"); fm.use_nodes = True
    fm.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.2, 0.19, 0.18, 1)
    floor.data.materials.append(fm)
    sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
    sun.data.energy = 2.6; sun.data.angle = math.radians(8)
    sun.rotation_euler = (math.radians(50), 0, math.radians(40))
    bpy.context.scene.collection.objects.link(sun)
    world = bpy.data.worlds.new("w"); world.use_nodes = True
    world.node_tree.nodes["Background"].inputs[0].default_value = (0.7, 0.78, 0.9, 1)
    world.node_tree.nodes["Background"].inputs[1].default_value = 0.55
    bpy.context.scene.world = world
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    cam.data.lens = 70
    bpy.context.scene.collection.objects.link(cam)
    sc = bpy.context.scene
    sc.camera = cam
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = 40
    sc.cycles.device = 'CPU'
    sc.render.resolution_x, sc.render.resolution_y = 640, 480
    # How each lies or stands for its picture: rotation, and how high its origin is over the floor.
    lay = {"Pitchfork": ((90, 0, 0), 0.02), "BodyBrush": ((0, 0, 0), 0.031), "Hammer": ((90, 0, 0), 0.02), "Rasp": ((90, 0, 0), 0.016),
           "Bandage": ((0, 0, 0), 0.029), "Bucket": ((0, 0, 0), 0.405), "HayFlake": ((0, 0, 0), 0.085), "LunchBag": ((0, 0, 0), 0.25), "Crate": ((0, 0, 0), 0.13)}
    for o in objs:
        o.hide_render = True
    for o in objs:
        r, h = lay[o.name]
        o.hide_render = False
        o.rotation_euler = [math.radians(a) for a in r]
        o.location = (0, 0, h)
        bpy.context.view_layer.update()
        pts = [o.matrix_world @ Vector(c) for c in o.bound_box]
        lo = Vector((min(p.x for p in pts), min(p.y for p in pts), min(p.z for p in pts)))
        hi = Vector((max(p.x for p in pts), max(p.y for p in pts), max(p.z for p in pts)))
        mid, size = (lo + hi) / 2, (hi - lo).length
        cam.location = mid + Vector((0.75, -1.25, 0.8)).normalized() * (size * 2.15 + 0.08)
        cam.rotation_euler = (mid - cam.location).to_track_quat('-Z', 'Y').to_euler()
        sc.render.filepath = PREVIEW.replace(".png", "-" + o.name + ".png")
        bpy.ops.render.render(write_still=True)
        o.hide_render = True
    print("RESULT preview", PREVIEW)
