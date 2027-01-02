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
  HayWad       a loose forkful of hay: a tangled lump with stalks standing out, no twine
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
       "twine": ("twine", 0.03), "paper": ("paper", 0.3),
       # the fan stall's goods (B1984): the weave of cloth.jpg under each team color
       "jersey_in": ("cloth", 0.05), "jersey_navy": ("cloth", 0.05), "jersey_red": ("cloth", 0.05), "trim_gold": ("cloth", 0.05), "trim_white": ("cloth", 0.05),
       "iron": ("steel", 0.22), "stump": ("wood_dark", 0.5), "endgrain": ("wood_handle", 0.5),
       "bark": ("bark", 0.5), "sack": ("cloth", 0.03), "saddle": ("leather", 0.12), "pad": ("cloth", 0.05), "sack_print": ("cloth", 0.03), "pallet": ("wood_crate", 0.45)}        # Poly Haven bark_brown_02 (CC0), the generated trees' bark
# Stuff that wears another's texture under a color of its own (the picture times this color).
TINT = {"hay_dark": (0.72, 0.74, 0.62, 1), "jersey_in": (0.16, 0.16, 0.2, 1), "jersey_navy": (0.1, 0.14, 0.34, 1), "jersey_red": (0.66, 0.1, 0.1, 1), "trim_gold": (0.95, 0.72, 0.16, 1),
        "trim_white": (0.95, 0.94, 0.9, 1), "iron": (0.3, 0.3, 0.32, 1), "endgrain": (0.8, 0.72, 0.6, 1), "bark": (0.5, 0.38, 0.27, 1), "sack": (0.86, 0.83, 0.74, 1), "saddle": (0.25, 0.22, 0.2, 1), "pad": (0.16, 0.2, 0.36, 1), "sack_print": (0.2, 0.38, 0.2, 1), "pallet": (0.85, 0.78, 0.66, 1)}
ARGS = sys.argv[sys.argv.index("--") + 1:]
OUT = ARGS[0]
PREVIEW = ARGS[1] if len(ARGS) > 1 else None
bpy.ops.wm.read_factory_settings(use_empty=True)
random.seed(7)

COLORS = {
    "wood": (0.45, 0.31, 0.17, 1), "crate": (0.43, 0.31, 0.19, 1), "wood_dark": (0.3, 0.2, 0.12, 1), "steel": (0.32, 0.32, 0.34, 1), "bristle": (0.12, 0.09, 0.06, 1),
    "leather": (0.24, 0.13, 0.07, 1), "cloth": (0.9, 0.88, 0.82, 1), "galv": (0.62, 0.64, 0.66, 1), "water": (0.16, 0.25, 0.3, 1),
    "hay": (0.66, 0.55, 0.27, 1), "hay_dark": (0.5, 0.43, 0.2, 1), "twine": (0.8, 0.42, 0.14, 1), "paper": (0.62, 0.47, 0.31, 1),
    "jersey_in": (0.1, 0.1, 0.12, 1), "jersey_navy": (0.09, 0.12, 0.3, 1), "jersey_red": (0.6, 0.09, 0.09, 1), "trim_gold": (0.86, 0.65, 0.14, 1), "trim_white": (0.86, 0.85, 0.81, 1),
    "iron": (0.13, 0.13, 0.14, 1), "stump": (0.3, 0.2, 0.12, 1), "endgrain": (0.5, 0.38, 0.24, 1),
    "bark": (0.3, 0.23, 0.16, 1), "leaf_dry": (0.34, 0.22, 0.09, 1),
    "rubber": (0.05, 0.05, 0.05, 1), "chalkboard": (0.07, 0.09, 0.08, 1), "chalk": (0.85, 0.85, 0.8, 1), "sack": (0.78, 0.75, 0.66, 1), "saddle": (0.05, 0.045, 0.04, 1), "pad": (0.08, 0.1, 0.22, 1), "sack_print": (0.18, 0.34, 0.18, 1), "pallet": (0.55, 0.45, 0.32, 1),
    "ball_white": (0.86, 0.86, 0.84, 1), "ball_black": (0.06, 0.06, 0.07, 1), "ball_gold": (0.86, 0.66, 0.16, 1),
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
                if kind in TINT:
                    mix = m.node_tree.nodes.new("ShaderNodeMix")
                    mix.data_type = 'RGBA'; mix.blend_type = 'MULTIPLY'; mix.inputs[0].default_value = 1.0
                    mix.inputs[7].default_value = TINT[kind]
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
    # (second pass, B1984: eight flat sides and a 26 mm face read as a lump; now sixteen, with a 30 mm face, a clear
    # waist behind it and square cheeks at the eye)
    for y, rx, rz, sq in ((-0.066, 0.011, 0.011, 0), (-0.064, 0.015, 0.015, 0), (-0.05, 0.0155, 0.0155, 0), (-0.042, 0.0105, 0.0105, 0), (-0.024, 0.0105, 0.012, 0.5),
                          (-0.014, 0.0135, 0.0175, 1), (0.014, 0.0135, 0.0175, 1), (0.022, 0.0115, 0.012, 0.6)):
        ring = []
        for k in range(16):
            a = 2 * math.pi * (k + 0.5) / 16
            c, s = math.cos(a), math.sin(a)
            # sq squares the round section off toward the eye.
            f = 1 + sq * 0.16 * abs(math.sin(2 * a)) ** 0.7
            ring.append(Vector((rx * c * f, y, eye + rz * s * f)))
        secs.append(ring)
    m.loft(secs, "steel")
    # Two claws, flattening, spreading and curving down.
    for sx in (-1, 1):
        pts, rad = [], []
        for i in range(8):
            t = i / 7
            pts.append(Vector((sx * (0.0056 + 0.003 * t), 0.02 + 0.05 * t, eye + 0.003 - 0.026 * t * t)))
            rad.append(1 - 0.7 * t)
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
        rings.append([Vector((0.0215 * w * cx, 0.0032 * cy, z)) for cx, cy in ((-1, -0.5), (-0.8, -1), (0.8, -1), (1, -0.5), (1, 0.5), (0.8, 1), (-0.8, 1), (-1, 0.5))])
    m.loft(rings, "steel")
    # (second pass, B1984: a plain bar read as a kitchen file.) A farrier's rasp is 43 mm wide and cut on both faces: the
    # rasp half in coarse raised teeth, the file half in fine slanting ridges. Rasp teeth on the front (-y), the far half
    # of each face cut the other way.
    hw = 0.0215 * 0.94
    for face in (-1, 1):
        for k in range(26):
            z = 0.108 + k * 0.0098
            coarse = (k < 13) == (face < 0)
            if coarse:      # two staggered rows of raised teeth
                for col in range(5):
                    x = -hw + (col + 0.5 + 0.5 * (k % 2)) * (2 * hw / 5.5)
                    m.box(Vector((x, face * 0.0036, z)), (0.0042, 0.0012, 0.0034), "steel", rot=Matrix.Rotation(face * 0.5, 4, 'X'))
            else:           # a fine ridge right across, slanted
                m.box(Vector((0, face * 0.0034, z)), (2 * hw, 0.0007, 0.0016), "steel", rot=Matrix.Rotation(0.35, 4, 'Y'))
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


# ---------------------------------------------------------------- hay wad: a loose forkful, no twine, middle at the origin
def hay_wad():
    m = Model("HayWad")
    bm = m.bm
    random.seed(77)
    # A tangled lump: lobed and uneven, with stalks standing out all around. A forkful has no twine and no pressed sides.
    nu, nv = 20, 11
    ring = []
    for j in range(nv + 1):
        row = []
        ph = math.pi * j / nv
        for i in range(nu):
            th = 2 * math.pi * i / nu
            d = Vector((math.sin(ph) * math.cos(th), math.sin(ph) * math.sin(th), math.cos(ph)))
            n = noise.noise(d * 2.3 + Vector((4.1, 0.3, 7.7))) * 0.28 + noise.noise(d * 6.0) * 0.1
            q = Vector((d.x * 0.125, d.y * 0.095, d.z * 0.048)) * (1 + n * 1.5)
            q.z += 0.012 * math.sin(th * 2 + 1.0) * math.sin(ph)
            row.append(bm.verts.new(q))
        ring.append(row)
    lump = []
    mi = m._mat("hay_dark")
    for j in range(nv):
        for i in range(nu):
            a, b, c, d2 = ring[j][i], ring[j][(i + 1) % nu], ring[j + 1][(i + 1) % nu], ring[j + 1][i]
            if j == 0:
                f = bm.faces.new((a, c, d2)) if i % 1 == 0 else None
            elif j == nv - 1:
                f = bm.faces.new((a, b, d2))
            else:
                f = bm.faces.new((a, b, c, d2))
            f.material_index = mi
            lump.append(f)
    m.parts.append((lump, "hay", 0))
    # Strands: each a curved ribbon of three pieces. Most lie tangled along the lump, some stand out of it, and a few
    # long ones hang off underneath, as they do from a fork.
    for k in range(1300):
        mi = m._mat("hay" if k % 4 else "hay_dark")
        d = Vector((random.gauss(0, 1), random.gauss(0, 1), random.gauss(0, 0.6)))
        d.normalize()
        p = Vector((d.x * 0.14, d.y * 0.105, d.z * 0.055)) * random.uniform(0.85, 1.12)
        t = Vector((random.gauss(0, 1), random.gauss(0, 1), random.gauss(0, 0.4))).normalized()
        hang = k % 12 == 0
        if hang:
            p.z = -abs(p.z)
            d = (t * 0.5 + Vector((0, 0, -1))).normalized()
            ln = random.uniform(0.12, 0.24)
        else:
            d = (d * random.uniform(0.0, 0.75) + t).normalized()
            ln = random.uniform(0.06, 0.16)
        bend = Vector((random.gauss(0, 1), random.gauss(0, 1), random.gauss(0, 1))).normalized() * ln * random.uniform(0.1, 0.35)
        sag = Vector((0, 0, -0.03 * random.random() * ln / 0.1))
        w = d.cross(Z)
        if w.length < 0.01:
            w = Vector((1, 0, 0))
        w = w.normalized() * random.uniform(0.001, 0.002)
        pts = [p - d * 0.03, p + d * ln * 0.35 + bend * 0.75, p + d * ln * 0.7 + bend + sag * 0.5, p + d * ln + bend * 0.6 + sag]
        wid = [1.0, 0.95, 0.75, 0.25]
        v = [(bm.verts.new(q - w * f), bm.verts.new(q + w * f)) for q, f in zip(pts, wid)]
        blade = [bm.faces.new((v[n][0], v[n][1], v[n + 1][1], v[n + 1][0])) for n in range(3)]
        for f in blade:
            f.material_index = mi
        ax = [abs(d.x), abs(d.y), abs(d.z)]
        m.parts.append((blade, "hay", ax.index(max(ax))))
    return m.done()


# ---------------------------------------------------------------- lunch bag: the folded top at the origin, the bag hanging below
def lunch_bag():
    """A brown paper lunch sack, 20 x 12 cm and 25 cm tall, origin at its top: the sides pleated in by their gussets,
    soft creases, and the top rolled down twice toward the front (build 3766: a pinched, torn-looking fold)."""
    m = Model("LunchBag")
    Wd, Dp, Hh = 0.1, 0.06, 0.25
    rings = []
    for i in range(13):
        t = i / 12                     # 0 the bottom, 1 the top
        z = -Hh + (Hh - 0.03) * t
        gus = 0.004 + 0.012 * min(1.0, t * 3)                   # the side gussets fold in
        wob = 0.0025 * math.sin(t * 11 + 0.6)
        w = Wd * (1 + 0.012 * math.sin(t * 7))
        rings.append([Vector((-w, -Dp, z)), Vector((0, -Dp - 0.003 + wob, z)), Vector((w, -Dp, z)), Vector((w - gus, 0, z)),
                      Vector((w, Dp, z)), Vector((0, Dp + 0.003 - wob, z)), Vector((-w, Dp, z)), Vector((-w + gus, 0, z))])
    # the top pressed flat: the sheets come together over 3 cm
    for k, t in enumerate((0.35, 0.7, 1.0)):
        z = -0.03 + 0.03 * t
        d = Dp * (1 - 0.82 * t)
        rings.append([Vector((-Wd, -d, z)), Vector((0, -d, z)), Vector((Wd, -d, z)), Vector((Wd - 0.016 * (1 - t), 0, z)),
                      Vector((Wd, d, z)), Vector((0, d, z)), Vector((-Wd, d, z)), Vector((-Wd + 0.016 * (1 - t), 0, z))])
    m.loft(rings, "paper", caps=True)
    # rolled down twice toward the front, lying on the front face under the flat top
    for k, (y, z, r) in enumerate(((-0.014, -0.004, 0.011), (-0.026, -0.022, 0.0115))):
        m.tube([Vector((x, y, z)) for x in (-Wd * 1.01, -Wd * 0.5, 0.0, Wd * 0.5, Wd * 1.01)], r, "paper", 10, caps=True)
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



# ---------------------------------------------------------------- hay bale (B1984): a small square bale, origin at its middle
def hay_bale():
    """90 x 46 x 36 cm. A baler presses a bale out of flakes set on edge, one against the next along its length, so its
    long sides show the flakes' ragged rims as ribs, its two ends are cut stalk ends, and two twines bite into it."""
    m = Model("HayBale")
    bm = m.bm
    HX, HY, HZ = 0.45, 0.23, 0.18
    flakes = 9
    ny, nz = 7, 6
    for li in range(flakes):
        mi = m._mat("hay" if li % 3 else "hay_dark")
        x0 = -HX + 2 * HX * li / flakes
        th = 2 * HX / flakes
        sy, sz = HY * random.uniform(0.965, 1.02), HZ * random.uniform(0.965, 1.02)
        grid = [[None] * (nz + 1) for _ in range(2 * (ny + 1))]
        for k, xx in enumerate((x0 - th * 0.03, x0 + th * 1.03)):
            for i in range(ny + 1):
                for j in range(nz + 1):
                    u, v = i / ny * 2 - 1, j / nz * 2 - 1
                    rim = max(abs(u), abs(v))
                    # rounded long edges, and the sides bulging a little between the twines
                    cy, cz = sy * u, sz * v
                    rr = 0.05
                    if abs(cy) > sy - rr and abs(cz) > sz - rr:
                        dy, dz = abs(cy) - (sy - rr), abs(cz) - (sz - rr)
                        dl = math.hypot(dy, dz)
                        if dl > rr:
                            cy = math.copysign(sy - rr + dy * rr / dl, cy); cz = math.copysign(sz - rr + dz * rr / dl, cz)
                    p = Vector((xx, cy, cz))
                    n = noise.noise_vector(Vector((p.y * 11, p.z * 11, li * 3.1 + 40)))
                    fray = (0.009 * n.x + 0.004 * n.y) * rim ** 5 + 0.006 * math.sin(li * 2.4) * rim ** 5
                    p.y += fray * (1 if abs(u) >= abs(v) else 0.3) * (1 if u > 0 else -1)
                    p.z += fray * (1 if abs(v) > abs(u) else 0.3) * (1 if v > 0 else -1)
                    p.x += (0.012 * n.z if (li, k) in ((0, 0), (flakes - 1, 1)) else 0.0)
                    grid[k * (ny + 1) + i][j] = bm.verts.new(p)
        sheet, rimf = [], []
        m.parts.append((sheet, "hay", 0))          # flat faces: cut stalk ends, the stalks lie across them every way
        m.parts.append((rimf, "hay", 1))           # the rims: stalks lie around the bale's girth

        def quad(a, b, c, d, to):
            f = bm.faces.new((a, b, c, d))
            f.material_index = mi
            to.append(f)
        t0 = ny + 1
        if li == 0 or li == flakes - 1:            # only the two ends of the bale show a flake's flat face
            base = 0 if li == 0 else t0
            for i in range(ny):
                for j in range(nz):
                    quad(grid[base + i][j], grid[base + i][j + 1], grid[base + i + 1][j + 1], grid[base + i + 1][j], sheet)
        for i in range(ny):
            quad(grid[i][0], grid[i + 1][0], grid[t0 + i + 1][0], grid[t0 + i][0], rimf)
            quad(grid[i][nz], grid[t0 + i][nz], grid[t0 + i + 1][nz], grid[i + 1][nz], rimf)
        for j in range(nz):
            quad(grid[0][j], grid[t0][j], grid[t0][j + 1], grid[0][j + 1], rimf)
            quad(grid[ny][j], grid[ny][j + 1], grid[t0 + ny][j + 1], grid[t0 + ny][j], rimf)
    # Stalk ends standing out of the two cut ends, and loose stalks on the sides and the top.
    for k in range(190):
        mi = m._mat("hay" if k % 4 else "hay_dark")
        side = random.choice("xxxxyyzz")
        p = Vector((random.uniform(-HX, HX), random.uniform(-HY, HY) * 0.94, random.uniform(-HZ, HZ) * 0.94))
        d = Vector((random.uniform(-1, 1), random.uniform(-1, 1), random.uniform(-0.3, 0.3)))
        if side == "x":
            p.x = math.copysign(HX, p.x); d.x = math.copysign(abs(d.x) + 1.4, p.x)
        elif side == "y":
            p.y = math.copysign(HY, p.y); d.y = math.copysign(abs(d.y) + 0.5, p.y); d.x *= 0.3; d.z = random.uniform(-1.2, 1.2)
        else:
            p.z = HZ; d.z = random.uniform(0.02, 0.25); d.x *= 0.3
        d.normalize()
        ln = random.uniform(0.03, 0.1) * (1.0 if side == 'x' else 0.55)
        w = d.cross(Z if abs(d.z) < 0.9 else X).normalized() * random.uniform(0.0012, 0.0024)
        a, mid, b = p - d * 0.015, p + d * ln * 0.55, p + d * ln + Vector((0, 0, -0.025 * random.random()))
        v = [bm.verts.new(q) for q in (a - w, a + w, mid + w * 0.8, mid - w * 0.8, b + w * 0.25, b - w * 0.25)]
        blade = [bm.faces.new((v[0], v[1], v[2], v[3])), bm.faces.new((v[3], v[2], v[4], v[5]))]
        for f in blade:
            f.material_index = mi
        ax = [abs(d.x), abs(d.y), abs(d.z)]
        m.parts.append((blade, "hay", ax.index(max(ax))))
    # Two twines the long way around, biting into the hay at the ends.
    for y in (-0.105, 0.1):
        loop = []
        for i in range(49):
            a = 2 * math.pi * i / 48
            c, sn = math.cos(a), math.sin(a)
            k = max(abs(c) / (HX + 0.004), abs(sn) / (HZ + 0.004))
            q = Vector((c / k, y, sn / k))
            if abs(abs(q.x) - HX) < 0.03 and abs(abs(q.z) - HZ) < 0.03:        # pulled in around the corners
                q.x -= math.copysign(0.012, q.x); q.z -= math.copysign(0.012, q.z)
            loop.append(q)
        m.tube(loop, 0.003, "twine", 5, caps=False)
    return m.done()


# ---------------------------------------------------------------- the fan stall's goods (B1984)
def _soft_slab(m, c, hx, hy, hz, kind, sag=0.0, n=8):
    """A folded piece of cloth: a slab with round edges whose top is a little uneven. Origin of the slab at c (its bottom middle)."""
    bm, mi = m.bm, m._mat(kind)
    rows = []
    for k, (zf, inset) in enumerate(((0.0, 0.012), (0.18, 0.0), (0.82, 0.0), (1.0, 0.014))):
        ring = []
        for i in range(4 * n):
            t = i / (4 * n) * 2 * math.pi
            # a rounded rectangle (superellipse)
            cx, sy_ = math.cos(t), math.sin(t)
            x = math.copysign(abs(cx) ** 0.5, cx) * (hx - inset)
            y = math.copysign(abs(sy_) ** 0.5, sy_) * (hy - inset)
            z = zf * 2 * hz
            if k >= 2:
                z += sag * noise.noise(Vector((x * 9 + c.x * 7, y * 9, c.z * 31)))
            ring.append(c + Vector((x, y, z)))
        rows.append(ring)
    return m.loft(rows, kind, caps=True)


def _jersey_folded(name, body, trim):
    """A jersey folded for the counter, 34 x 28 x 4 cm, origin under its middle, the collar toward -y: the front panel
    lying on the folded-under sleeves and tail, its round ribbed collar with the back of the neck showing inside it,
    a chest band, a crest, and the soft creases of folded cloth."""
    m = Model(name)
    bm = m.bm
    HX, HY, TH = 0.17, 0.14, 0.04
    nx, ny = 30, 26
    mi, ti, ii = m._mat(body), m._mat(trim), m._mat("jersey_in")
    bf, tf, inf = [], [], []
    NECK = Vector((0, -HY + 0.03, 0))

    def top(x, y):
        u, v = x / HX, y / HY
        edge = max(abs(u), abs(v))
        # pillowy: full in the middle, rolling down to the folds at the rim
        z = TH * (0.62 + 0.38 * (1 - edge ** 6) ** 0.5) if edge < 1 else TH * 0.62
        z += 0.0025 * noise.noise(Vector((x * 14, y * 14, 5.0))) * (1 - edge ** 4)
        z -= 0.003 * math.exp(-((y - 0.085) / 0.006) ** 2)                 # the crease where the tail is tucked under
        z -= 0.002 * math.exp(-((abs(x) - 0.118) / 0.006) ** 2)            # the two creases where the sleeves fold back
        d = math.hypot((x - NECK.x) / 0.05, (y - NECK.y) / 0.028)
        if d < 1:
            z -= 0.006 * (1 - d ** 4)                                      # the neck opening dips
        return z

    def rr(u, v):
        """Unit square to a rounded rectangle."""
        x, y = HX * u, HY * v
        r = 0.022
        ax, ay = abs(x) - (HX - r), abs(y) - (HY - r)
        if ax > 0 and ay > 0:
            l = math.hypot(ax, ay)
            if l > r:
                x = math.copysign(HX - r + ax * r / l, x); y = math.copysign(HY - r + ay * r / l, y)
        return x, y
    grid = [[None] * (ny + 1) for _ in range(nx + 1)]
    for i in range(nx + 1):
        for j in range(ny + 1):
            x, y = rr(i / nx * 2 - 1, j / ny * 2 - 1)
            grid[i][j] = bm.verts.new(Vector((x, y, top(x, y))))
    for i in range(nx):
        for j in range(ny):
            f = bm.faces.new((grid[i][j], grid[i + 1][j], grid[i + 1][j + 1], grid[i][j + 1]))
            c = f.calc_center_median()
            d = math.hypot((c.x - NECK.x) / 0.05, (c.y - NECK.y) / 0.028)
            if d < 1:
                f.material_index = ii; inf.append(f)
            elif -0.01 < c.y < 0.03 or 0.04 < c.y < 0.056:
                f.material_index = ti; tf.append(f)
            else:
                f.material_index = mi; bf.append(f)
    # the sides: the layers of the fold show as two soft rolls, down to the counter
    rim = [grid[i][0] for i in range(nx + 1)] + [grid[nx][j] for j in range(1, ny + 1)] + [grid[i][ny] for i in range(nx - 1, -1, -1)] + [grid[0][j] for j in range(ny - 1, 0, -1)]
    prev = rim
    for zf, out in ((0.5, 0.004), (0.32, -0.002), (0.16, 0.004), (0.0, -0.003)):
        ring = []
        for v0 in rim:
            n2 = Vector((v0.co.x / HX, v0.co.y / HY, 0))
            n2 = n2.normalized() if n2.length > 0 else n2
            ring.append(bm.verts.new(Vector((v0.co.x + n2.x * out, v0.co.y + n2.y * out, TH * zf))))
        for k in range(len(rim)):
            f = bm.faces.new((prev[k], ring[k], ring[(k + 1) % len(rim)], prev[(k + 1) % len(rim)]))
            f.material_index = mi; bf.append(f)
        prev = ring
    m.parts.append((bf, body, 1))
    m.parts.append((tf, trim, 1))
    m.parts.append((inf, "jersey_in", 1))
    # the ribbed collar around the neck opening
    ring = []
    for k in range(25):
        a = 2 * math.pi * k / 24
        x, y = NECK.x + 0.05 * math.cos(a), NECK.y + 0.028 * math.sin(a)
        # the back of the collar stands up where the jersey is folded under it (build 3766: a flat ring read as a plate)
        ring.append(Vector((x, y, top(x, y) + 0.004 + 0.007 * max(0.0, -math.sin(a)))))
    m.tube(ring, 0.0055, trim, 6, caps=False)
    # the team crest sewn on the left chest, and the shoulder seams running out from the collar
    m.box(Vector((-0.085, -0.06, top(-0.085, -0.06) + 0.0012)), (0.036, 0.042, 0.0016), trim)
    for sx in (-1, 1):
        pts = [Vector((sx * (0.05 + 0.1 * t), -HY + 0.03 - 0.012 * t, 0)) for t in (0.0, 0.5, 1.0)]
        m.tube([Vector((q.x, q.y, top(q.x, q.y) + 0.0008)) for q in pts], 0.0012, body, 4, caps=False)
    # the maker's label sewn inside the back of the neck
    m.box(Vector((NECK.x, NECK.y + 0.019, top(NECK.x, NECK.y + 0.019) + 0.0012)), (0.03, 0.014, 0.0012), "trim_white")
    return m.done()


def jersey_navy():
    return _jersey_folded("FanJerseyNavy", "jersey_navy", "trim_gold")


def jersey_red():
    return _jersey_folded("FanJerseyRed", "jersey_red", "trim_white")


def _jersey_hung(name, body, trim):
    """A jersey on a hanger, origin at the top of the hook: 52 cm across the sleeves, 70 cm long, hanging in soft folds.
    Collar, sleeve ends, chest band and hem stripe are the cloth itself in the trim color."""
    m = Model(name)
    bm = m.bm
    mi, ti = m._mat(body), m._mat(trim)
    nx, nz = 20, 30
    bf, tf = [], []
    for side in (-1, 1):                        # front (-y) and back
        grid = []
        for j in range(nz + 1):
            z = -0.075 - (0.77 - 0.075) * j / nz
            if z > -0.105:                      # the shoulder slope
                wd = 0.075 + (0.2 - 0.075) * (-0.075 - z) / 0.03
            elif z > -0.235:                    # the sleeve
                wd = 0.2 + 0.062 * math.sin(math.pi * (-0.105 - z) / 0.13) ** 0.7
            else:                               # the body, a little wider at the hem
                wd = 0.187 + 0.013 * (-0.235 - z) / 0.535
            row = []
            for i in range(nx + 1):
                u = i / nx * 2 - 1
                x = wd * u
                down = min(1.0, max(0.0, (-z - 0.12) / 0.45))
                fold = 0.016 * math.sin(u * 8.0 + 1.3) * down + 0.006 * noise.noise(Vector((x * 8, z * 8, 3 if side > 0 else 9)))
                y = side * (0.006 + 0.036 * (1 - u * u) ** 0.5 * (1 - 0.35 * down)) + (-fold if side < 0 else fold * 0.6)
                if abs(u) == 1:
                    y = 0.0
                row.append(bm.verts.new(Vector((x, y, z))))
            grid.append(row)
        for j in range(nz):
            for i in range(nx):
                q = (grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i]) if side < 0 else (grid[j][i], grid[j + 1][i], grid[j + 1][i + 1], grid[j][i + 1])
                f = bm.faces.new(q)
                c = f.calc_center_median()
                neck = math.hypot(c.x, (c.z + 0.075) * 1.25)
                is_trim = (abs(c.x) > 0.2 and c.z < -0.195) or (-0.335 < c.z < -0.27) \
                    or (-0.375 < c.z < -0.355) or c.z < -0.745
                hole = neck <= 0.07 and side < 0             # the neck opening of the front: the back shows through
                if hole:
                    bmesh.ops.delete(bm, geom=[f], context='FACES_ONLY')
                    continue
                f.material_index = ti if is_trim else mi
                (tf if is_trim else bf).append(f)
    m.parts.append((bf, body, 2))
    m.parts.append((tf, trim, 2))
    bmesh.ops.remove_doubles(bm, verts=bm.verts[:], dist=0.0005)
    m.tube([Vector((0.072 * math.cos(a), -0.012 - 0.03 * math.sin(a) ** 0.5, -0.079 - 0.058 * math.sin(a))) for a in [math.pi * i / 12 for i in range(13)]],
           0.009, trim, 6, flat=(0.45, 1.0, Z))
    # hanger: wire shoulders and a hook
    m.tube([Vector((-0.2, 0, -0.1)), Vector((-0.06, 0, -0.062)), Vector((0, 0, -0.05)), Vector((0.06, 0, -0.062)), Vector((0.2, 0, -0.1))], 0.004, "steel", 6)
    m.tube([Vector((0, 0, -0.05))] + [Vector((0.02 - 0.02 * math.cos(a), 0, -0.02 + 0.02 * math.sin(a))) for a in [math.pi * 1.25 * i / 10 for i in range(11)]], 0.003, "steel", 6)
    return m.done()


def jersey_hung_navy():
    return _jersey_hung("FanJerseyHungNavy", "jersey_navy", "trim_gold")


def jersey_hung_red():
    return _jersey_hung("FanJerseyHungRed", "jersey_red", "trim_white")


def _cap(name, body, trim):
    """A ball cap, origin under its middle, the bill toward -y: six panels, a button, a curved bill and its stitching."""
    m = Model(name)
    R, HT = 0.088, 0.105
    prof = [(R * math.cos(a) * (1.0 if a < 0.3 else 1.0), 0.004 + HT * math.sin(a) ** 0.9) for a in [math.pi / 2 * i / 9 for i in range(10)]]
    prof = [(R * 0.985, 0.0)] + prof[:-1] + [(0.004, 0.004 + HT)]
    m.lathe(prof, body, n=24)
    for k in range(6):                            # panel seams
        a = math.pi / 6 + k * math.pi / 3
        m.tube([Vector((R * 1.004 * math.cos(t) * math.cos(a), R * 1.004 * math.cos(t) * math.sin(a), 0.004 + HT * math.sin(t) ** 0.9 + 0.0005)) for t in [math.pi / 2 * i / 9 for i in range(1, 10)]], 0.0011, body, 4, caps=False)      # stitched in the cap's own color (build 3766: gold piping read as a toy)
    m.lathe([(0.0, 0.0), (0.011, 0.001), (0.011, 0.005), (0.0, 0.007)], body, n=10, origin=Vector((0, 0, HT + 0.002)), caps=False)
    # the team's letter embroidered on the front: a raised "C" in the trim color, lying on the crown
    def on_crown(az, el, lift=0.0015):
        rr_ = R * math.cos(el) + lift
        return Vector((rr_ * math.cos(az), rr_ * math.sin(az), 0.004 + HT * math.sin(el) ** 0.9 + lift))
    letter = []
    for k in range(15):
        q = math.radians(50 + 260 * k / 14)                  # the open side of the C toward the wearer's right
        letter.append(on_crown(-math.pi / 2 + 0.2 * math.cos(q), 0.5 + 0.26 * math.sin(q)))
    m.tube(letter, 0.0032, trim, 6, caps=True)
    # the bill: a curved plate out of the front, bowed down at its sides
    rows = []
    for j in range(9):
        t = j / 8
        row_top, row_bot = [], []
        for i in range(19):
            a = math.pi * (0.5 + (i / 18 - 0.5) * 0.8)          # across the front, +-72 degrees
            r = R * 0.99 + 0.075 * t * math.sin((i / 18) * math.pi) ** 0.42
            x, y = r * math.cos(a), -r * math.sin(a)
            z = 0.012 - 0.012 * t - 0.02 * (math.cos(a) / math.cos(math.pi * 0.1)) ** 2 * (0.4 + 0.6 * t)
            row_top.append(Vector((x, y, z + 0.0035)))
            row_bot.append(Vector((x, y, z)))
        rows.append(row_top + row_bot[::-1])
    m.loft(rows, body, caps=True)
    return m.done()


def cap_navy():
    return _cap("FanCapNavy", "jersey_navy", "trim_gold")


def cap_red():
    return _cap("FanCapRed", "jersey_red", "trim_white")


def _ball(name, light, dark):
    """A soccer ball, 22 cm, origin at its middle: the classic 12 dark five-sided and 20 light six-sided panels, each
    swelling a little between its stitched seams."""
    m = Model(name)
    bm = m.bm
    R = 0.11
    t = (1 + 5 ** 0.5) / 2
    rot = Matrix.Rotation(0.5, 3, 'X') @ Matrix.Rotation(0.3, 3, 'Z')
    ico = [rot @ Vector(v).normalized() for v in ((-1, t, 0), (1, t, 0), (-1, -t, 0), (1, -t, 0), (0, -1, t), (0, 1, t), (0, -1, -t), (0, 1, -t), (t, 0, -1), (t, 0, 1), (-t, 0, -1), (-t, 0, 1))]
    edge = min((a - b).length for a in ico for b in ico if a is not b)
    near = lambda i: [j for j in range(12) if j != i and (ico[i] - ico[j]).length < edge * 1.01]
    panels = []
    for i in range(12):                                   # five-sided: one around each corner of the icosahedron
        ns = near(i)
        ref = (ico[ns[0]] - ico[i]).normalized()
        ns.sort(key=lambda j: math.atan2((ico[j] - ico[i]).dot(ico[i].cross(ref)), (ico[j] - ico[i]).dot(ref)))
        panels.append(([(ico[i] * 2 + ico[j]) / 3 for j in ns], dark))
    for i in range(12):                                   # six-sided: one on each face
        for j in near(i):
            for k in near(i):
                if i < j < k and (ico[j] - ico[k]).length < edge * 1.01:
                    a, b, c = ico[i], ico[j], ico[k]
                    panels.append(([(a * 2 + b) / 3, (a + b * 2) / 3, (b * 2 + c) / 3, (b + c * 2) / 3, (c * 2 + a) / 3, (c + a * 2) / 3], light))
    K = 4
    for corners, kind in panels:
        mi = m._mat(kind)
        mid = sum(corners, Vector()) / len(corners)
        faces = []
        for e in range(len(corners)):
            c0, c1 = corners[e], corners[(e + 1) % len(corners)]
            pt = {}
            for u in range(K + 1):
                for v in range(K + 1 - u):
                    w = (u + v) / K                       # 0 at the panel's middle, 1 on its edge
                    p = (mid + (c0 - mid) * (u / K) + (c1 - mid) * (v / K)).normalized()
                    pt[u, v] = bm.verts.new(p * R * (1 - 0.02 * w ** 6))
            for u in range(K):
                for v in range(K - u):
                    faces.append(bm.faces.new((pt[u, v], pt[u + 1, v], pt[u, v + 1])))
                    if u + v < K - 1:
                        faces.append(bm.faces.new((pt[u + 1, v], pt[u + 1, v + 1], pt[u, v + 1])))
        for f in faces:
            f.material_index = mi
        m.parts.append((faces, kind, None))
        bmesh.ops.remove_doubles(bm, verts=list(set(v for f in faces for v in f.verts)), dist=1e-5)
    return m.done()


def ball_white():
    return _ball("FanBallWhite", "ball_white", "ball_black")


def ball_gold():
    return _ball("FanBallGold", "ball_gold", "ball_black")


# ---------------------------------------------------------------- farrier's anvil on its stump (B1984): origin on the ground under its middle
def anvil():
    """A London-pattern anvil, long along x with the horn to -x: a flat hardened face, a step, a round tapering horn, a
    waisted body on four spread feet, spiked to a sawn log; a horseshoe lies on the log beside it."""
    m = Model("Anvil")
    H = 0.6                                    # the log's top
    # The log: bark sides a little out of true, a chamfered top of pale end grain.
    prof = [(0.0, 0.0), (0.245, 0.0), (0.25, 0.04), (0.238, 0.3), (0.242, H - 0.02), (0.228, H)]
    m.lathe(prof, "stump", 22, axis=Z, caps=False)
    m.lathe([(0.228, H), (0.12, H + 0.002), (0.0, H + 0.003)], "endgrain", 22, axis=Z, caps=False)

    def rect(cx, hx, hy, z, r=0.012, n=3):
        """A rounded rectangle at height z, counterclockwise."""
        ring = []
        for sx, sy, a0 in ((1, 1, 0), (-1, 1, 90), (-1, -1, 180), (1, -1, 270)):
            for k in range(n + 1):
                a = math.radians(a0 + 90 * k / n)
                ring.append(Vector((cx + sx * (hx - r) + r * math.cos(a), sy * (hy - r) + r * math.sin(a), z)))
        return ring
    # Feet, waist and the body under the face, as one stack.
    c = 0.05
    m.loft([rect(c, 0.15, 0.085, H + 0.003, 0.02), rect(c, 0.15, 0.085, H + 0.03, 0.02), rect(c, 0.1, 0.055, H + 0.065), rect(c, 0.075, 0.042, H + 0.11),
            rect(c, 0.085, 0.045, H + 0.15), rect(c + 0.02, 0.15, 0.052, H + 0.185, 0.008)], "iron")
    # The face: a hard flat slab with crisp edges, its heel overhanging; the step in front of it a finger lower.
    m.loft([rect(c + 0.045, 0.185, 0.054, H + 0.185, 0.005), rect(c + 0.045, 0.185, 0.054, H + 0.247, 0.005), rect(c + 0.045, 0.182, 0.051, H + 0.25, 0.005)], "steel")
    m.loft([rect(-0.115, 0.03, 0.05, H + 0.185, 0.005), rect(-0.115, 0.03, 0.05, H + 0.236, 0.005)], "iron")
    # The horn: round, its top line level with the step, tapering to a blunt point.
    rings = []
    for x, ry, rz in ((-0.14, 0.049, 0.036), (-0.19, 0.043, 0.033), (-0.25, 0.032, 0.026), (-0.31, 0.02, 0.017), (-0.355, 0.009, 0.008), (-0.37, 0.003, 0.003)):
        rings.append([Vector((x, ry * math.cos(2 * math.pi * k / 14), H + 0.236 - rz + rz * math.sin(2 * math.pi * k / 14))) for k in range(14)])
    m.loft(rings, "iron")
    # The hardy hole's dark square near the heel.
    m.box(Vector((c + 0.18, 0, H + 0.2505)), (0.022, 0.022, 0.001), "ball_black")
    # A horseshoe on the log.
    pts = []
    for k in range(15):
        a = math.radians(-125 + 250 * k / 14)
        pts.append(Vector((0.0 + 0.052 * math.sin(a) * 0.92, -0.165 + 0.058 * -math.cos(a), H + 0.009)))
    m.tube(pts, 1.0, "steel", 6, flat=(0.0095, 0.004, Z))
    return m.done()


def fallen_branch():
    """A limb about 3.3 m long, fallen across the bridle path, lying along x with its snapped end at -x; origin on the
    ground under its middle. Crooked and tapering, it rests on the ground along its length, with a side limb, forked
    twigs and a few clusters of dry leaves, and splinters at the snapped end (build 3770: straight tubes and stick twigs)."""
    m = Model("FallenBranch")
    rnd = random.Random(23)
    def limb(a, b, r0, r1, n, bend, lift=0.0, sides=10, kind="bark"):
        pts, rad = [], []
        for i in range(n + 1):
            t = i / n
            p = a.lerp(b, t) + bend * math.sin(math.pi * t) + Vector((0, 0, lift * t * t))
            p += Vector((rnd.uniform(-1, 1) * 0.012, rnd.uniform(-1, 1) * 0.012, 0))
            r = r0 + (r1 - r0) * t
            pts.append(p); rad.append(r)
        m.tube(pts, rad, kind, sides, caps=True)
        return pts, rad
    # the main limb, lying on the ground: each point up by its own radius
    main = []
    for i in range(12):
        t = i / 11
        x = -1.65 + 3.3 * t
        y = 0.09 * math.sin(t * 5.2) + 0.05 * math.sin(t * 11.0)
        r = 0.105 * (1 - t) ** 0.8 + 0.022
        main.append((Vector((x, y, r * 0.96)), r))
    m.tube([p for p, _ in main], [r for _, r in main], "bark", 12, caps=True)
    # the snapped end: pale torn wood with splinters standing out of it
    base, rb = main[0]
    for k in range(9):
        a = 2 * math.pi * k / 9 + rnd.uniform(-0.2, 0.2)
        rr = rb * rnd.uniform(0.25, 0.8)
        root = base + Vector((0.01, rr * math.cos(a), rr * math.sin(a)))
        tip = root + Vector((-rnd.uniform(0.03, 0.11), rr * math.cos(a) * 0.2, rr * math.sin(a) * 0.2))
        m.tube([root, tip], [rb * 0.2, rb * 0.03], "endgrain", 5, caps=True)
    m.lathe([(0.0, 0.0), (rb * 0.97, 0.0)], "endgrain", n=12, axis=X, origin=base + Vector((-0.004, 0, 0)), caps=False)
    # a side limb off the upper side, resting on its own twigs at the end
    def at(t):
        f = t * 11; i = min(10, int(f)); u = f - i
        return main[i][0].lerp(main[i + 1][0], u), main[i][1] + (main[i + 1][1] - main[i][1]) * u
    sp, sr = at(0.38)
    limb(sp, sp + Vector((0.9, 0.75, 0.12)), sr * 0.55, 0.012, 7, Vector((0.05, -0.08, 0.05)))
    tips = [sp + Vector((0.9, 0.75, 0.12))]
    # twigs along both, each forking once
    for k in range(11):
        t = 0.2 + 0.07 * k
        p, r = at(t)
        side = 1 if k % 2 == 0 else -1
        d = Vector((rnd.uniform(0.3, 0.7), side * rnd.uniform(0.5, 1.0), rnd.uniform(0.05, 0.4))).normalized()
        ln = rnd.uniform(0.25, 0.6)
        root = p + Vector((0, side * r * 0.6, r * 0.3))
        end = root + d * ln
        end.z = max(end.z, 0.015)
        limb(root, end, max(0.006, r * 0.28), 0.004, 3, Vector((0, 0, 0.02)), sides=5)
        f1 = end + Vector((rnd.uniform(0.08, 0.2), side * rnd.uniform(0.03, 0.12), rnd.uniform(-0.02, 0.06)))
        f2 = end + Vector((rnd.uniform(0.05, 0.15), -side * rnd.uniform(0.0, 0.08), rnd.uniform(0.0, 0.08)))
        mid_ = root.lerp(end, 0.6)
        limb(mid_, f1, 0.004, 0.0025, 2, Vector((0, 0, 0)), sides=4)
        limb(end, f2, 0.0035, 0.002, 2, Vector((0, 0, 0)), sides=4)
        tips += [f1, f2, end]
    # a few clusters of dry, curled leaves still on the twigs, and some fallen under them
    for c in tips:
        if rnd.random() < 0.45:
            continue
        for q in range(rnd.randint(3, 6)):
            lc = c + Vector((rnd.uniform(-0.05, 0.05), rnd.uniform(-0.05, 0.05), rnd.uniform(-0.03, 0.03)))
            lc.z = max(lc.z, 0.006)
            L, W = rnd.uniform(0.045, 0.075), rnd.uniform(0.022, 0.034)
            ang = rnd.uniform(0, 2 * math.pi)
            ax, ay = Vector((math.cos(ang), math.sin(ang), 0)), Vector((-math.sin(ang), math.cos(ang), 0))
            tilt = Vector((0, 0, rnd.uniform(-0.6, 0.6)))
            rows = []
            for i in range(5):
                u = i / 4
                w = W * math.sin(math.pi * min(0.98, max(0.02, u))) + 0.001
                curl = 0.35 * w
                cc = lc + (ax + tilt) * (L * (u - 0.5))
                rows.append([cc - ay * w + Vector((0, 0, curl)), cc + Vector((0, 0, -0.001)), cc + ay * w + Vector((0, 0, curl)),
                             cc + Vector((0, 0, 0.0015))])
            m.loft(rows, "leaf_dry", caps=True)
    return m.done()


def _sack(m, c, yaw, rnd):
    """A 50 lb feed sack of woven plastic lying flat, 86 x 46 cm and 15 cm thick, filled soft: the top bulges and the
    sewn ends pinch flat, with the brand's green band printed across its middle. c is its bottom middle."""
    L, W, T = 0.43, 0.23, 0.15
    ca, sa = math.cos(yaw), math.sin(yaw)
    def P(x, y, z):
        return c + Vector((x * ca - y * sa, x * sa + y * ca, z))
    rows = []
    nx = 9
    for i in range(nx + 1):
        u = -1 + 2 * i / nx
        pinch = max(0.0, (abs(u) - 0.82) / 0.18)              # the sewn ends flatten to a seam
        th = T * (1 - 0.85 * pinch) * (1 + 0.04 * rnd.uniform(-1, 1))
        w = W * (1 + 0.05 * (1 - u * u)) * (1 - 0.06 * pinch)
        ring = []
        for k in range(14):
            a = 2 * math.pi * k / 14
            ca_, sa_ = math.cos(a), math.sin(a)
            y = w * (abs(ca_) ** 0.35) * (1 if ca_ >= 0 else -1)
            z = th * 0.5 + th * 0.5 * (abs(sa_) ** 0.5) * (1 if sa_ >= 0 else -1) * (1.0 if sa_ >= 0 else 0.9)
            if sa_ < 0:
                z = max(0.004, z * 0.5)                      # flat where it lies
            ring.append(P(u * L, y, z))
        rows.append(ring)
    # the print band across the middle, in its own material: split the loft in three
    third = [rows[:4], rows[3:7], rows[6:]]
    m.loft(third[0], "sack", caps=True)
    m.loft(third[1], "sack_print", caps=False)
    m.loft(third[2], "sack", caps=True)
    for sx in (-1, 1):                                     # the stitched seams
        m.tube([P(sx * L * 0.985, -W * 0.95, T * 0.08), P(sx * L * 0.985, W * 0.95, T * 0.08)], 0.006, "sack", 5, caps=True)


def feed_sacks():
    """Ten feed sacks on a wooden pallet, stacked crosswise in layers as a store sets them out, 120 x 100 cm and about
    80 cm high; origin on the ground under the pallet's middle."""
    m = Model("FeedSacks")
    rnd = random.Random(31)
    # the pallet: three runners and top boards
    for y in (-0.45, 0.0, 0.45):
        m.box(Vector((0, y, 0.045)), (1.2, 0.09, 0.09), "pallet", 0.004)
    for k in range(7):
        x = -0.55 + k * (1.1 / 6)
        m.box(Vector((x, 0, 0.102)), (0.13, 1.0, 0.022), "pallet", 0.003)
    z = 0.113
    for yaw in (0.0, 90.0, 0.0, 90.0, None):
        # each layer is two rows of sacks lying side by side, turned across the layer below
        if yaw == 0.0:
            for sy in (-0.24, 0.24):
                _sack(m, Vector((rnd.uniform(-0.03, 0.03), sy + rnd.uniform(-0.02, 0.02), z)), math.radians(rnd.uniform(-3, 3)), rnd)
        elif yaw == 90.0:
            for sx in (-0.25, 0.25):
                _sack(m, Vector((sx + rnd.uniform(-0.02, 0.02), rnd.uniform(-0.03, 0.03), z)), math.radians(90 + rnd.uniform(-3, 3)), rnd)
        else:
            _sack(m, Vector((0.05, 0.08, z)), math.radians(14), rnd)    # one more laid on top, a little askew
        z += 0.13
    return m.done()


def saddle_rack():
    """A wooden saddle stand with a black English saddle on it, as the mounted unit sets one out to clean: a sawhorse
    rack 60 cm long with a rounded top rail at 95 cm, the saddle on a navy pad, its flaps and stirrup leathers hanging
    down with the irons run up. Origin on the ground under its middle, the rail along x, the pommel toward +x."""
    m = Model("SaddleRack")
    H = 0.95
    # the stand: a rounded top rail, two splayed A legs at each end, and a low brace
    m.tube([Vector((-0.32, 0, H - 0.03)), Vector((0.32, 0, H - 0.03))], 0.035, "wood", 10, flat=(1.0, 0.8, Z))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.tube([Vector((sx * 0.27, 0, H - 0.05)), Vector((sx * 0.3, sy * 0.3, 0.0))], 0.02, "wood", 6)
        m.tube([Vector((sx * 0.285, -0.2, 0.3)), Vector((sx * 0.285, 0.2, 0.3))], 0.014, "wood", 6)
    m.tube([Vector((-0.285, 0, 0.3)), Vector((0.285, 0, 0.3))], 0.014, "wood", 6)
    top = H + 0.005
    # the saddle pad: a soft quilted panel over the rail, hanging a little below the flaps
    def drape(u, v, w, lift=0.0):
        # u along the horse (-1 cantle .. 1 pommel), v around the rail (-1 .. 1 down each side)
        a = v * math.radians(88)
        r = 0.05 + lift
        y = math.sin(a) * (r + w * abs(v) ** 1.6)
        z = top - 0.03 + math.cos(a) * r - (w * abs(v) ** 1.6) * 0.98
        return Vector((u * 0.3, y, z))
    rows = []
    for i in range(9):
        u = -1 + 2 * i / 8
        rows.append([drape(u * (1.0 - 0.08 * abs(u) ** 4), -1 + 2 * k / 12, 0.2 * (1 - 0.15 * u * u), 0.004) for k in range(13)])
    m.loft(rows, "pad", caps=False)
    # the seat: a deep, narrow shell rising to the cantle at -x and the pommel at +x
    seat = []
    for i in range(11):
        u = -1 + 2 * i / 10
        rise = 0.09 * max(0.0, -u) ** 2.2 + 0.05 * max(0.0, u) ** 1.8
        half = 0.13 * (1 - 0.55 * max(0.0, u) ** 1.5) * (1 - 0.15 * max(0.0, -u) ** 3)
        ring = []
        for k in range(9):
            v = -1 + 2 * k / 8
            ring.append(Vector((u * 0.24, v * half, top + 0.045 + rise - 0.075 * v * v)))      # the seat's sides roll down over the pad
        seat.append(ring)
    seat_under = [[p - Vector((0, 0, 0.022)) for p in r] for r in seat]
    m.loft([seat[i] + list(reversed(seat_under[i])) for i in range(11)], "saddle", caps=True)      # one closed shell, 22 mm of leather and tree
    # the flaps, one down each side, a little forward, and the knee rolls on them
    for sy in (-1, 1):
        fl = []
        for i in range(7):
            t = i / 6
            v = sy * (0.3 + 0.75 * t)                          # from under the seat's edge down past the pad
            ua, ub = 0.68 - 0.05 * t + 0.08 * t * t, -0.48 + 0.15 * t
            w = 0.2 * 1.12
            fl.append([drape(ua, v, w, 0.018), drape(ub, v, w, 0.018), drape(ub, v, w, 0.01), drape(ua, v, w, 0.01)])
        m.loft(fl, "saddle", caps=True)
        m.tube([drape(0.6, sy * 0.4, 0.224, 0.03), drape(0.66, sy * 0.7, 0.224, 0.03), drape(0.6, sy * 0.95, 0.224, 0.03)], 0.016, "saddle", 8)      # the knee roll
        # a stirrup leather run up under the flap, its iron lying against the flap
        m.tube([drape(0.15, sy * 0.3, 0.224, 0.024), drape(0.15, sy * 0.62, 0.224, 0.024)], 0.004, "saddle", 4, flat=(1.0, 3.0, X))     # the stirrup leather
        c_ = drape(0.15, sy * 0.7, 0.224, 0.03)
        ir = [c_ + Vector((0.055 * math.cos(a), 0, -0.065 * math.sin(a))) for a in [math.pi * k / 8 for k in range(0, 9)]]
        m.tube(ir, 0.006, "steel", 6, caps=True)
        m.box(c_ + Vector((0, 0, -0.065)), (0.115, 0.03, 0.007), "steel", 0.002)      # the iron run up the leather
    return m.done()


def shoeing_box():
    """A farrier's shoeing box, 56 x 30 cm and 24 cm to the top of its handle: an open wooden tray with slanted ends and a
    round handle rail, the tools standing in it (nippers, a rasp, a driving hammer, a hoof knife) and a row of steel
    shoes hung on the rail. Origin on the ground under its middle, long along x."""
    m = Model("ShoeingBox")
    L, W, H = 0.28, 0.15, 0.12
    m.box(Vector((0, 0, 0.012)), (2 * L - 0.04, 2 * W - 0.034, 0.018), "wood_dark", 0.002)          # the floor, between the sides
    for sy in (-1, 1):
        m.box(Vector((0, sy * (W - 0.008), H / 2 + 0.003)), (2 * L - 0.038, 0.016, H), "wood_dark", 0.002)  # the sides, between the ends
    for sx in (-1, 1):                                                                           # the ends rise to hold the rail
        m.box(Vector((sx * (L - 0.009), 0, 0.12)), (0.018, 2 * W, 0.22), "wood_dark", 0.002)
    m.tube([Vector((-L + 0.02, 0, 0.21)), Vector((L - 0.02, 0, 0.21))], 0.014, "wood", 8)       # the handle rail
    m.box(Vector((0, 0, 0.07)), (2 * L - 0.02, 0.012, 0.1), "wood_dark", 0.001)                  # the divider
    # the shoes hung on the rail
    for k in range(4):
        x = -0.17 + k * 0.05
        pts = [Vector((x + 0.036 * math.cos(a), 0.016, 0.135 + 0.05 * math.sin(a))) for a in [math.radians(-30 + 240 * i / 10) for i in range(11)]]
        m.tube(pts, 0.006, "iron", 5, flat=(1.0, 1.6, X))
    # the tools standing in the tray
    m.tube([Vector((0.12, -0.07, 0.03)), Vector((0.13, -0.07, 0.3))], 0.011, "wood", 6)          # the hammer's handle
    m.box(Vector((0.13, -0.07, 0.31)), (0.1, 0.025, 0.025), "steel", 0.003)
    m.tube([Vector((0.02, -0.08, 0.03)), Vector((0.0, -0.09, 0.32))], 0.006, "steel", 5)        # the nippers' jaws up, handles down
    m.tube([Vector((0.04, -0.08, 0.03)), Vector((0.035, -0.09, 0.3))], 0.006, "steel", 5)
    m.box(Vector((0.017, -0.09, 0.33)), (0.045, 0.02, 0.03), "steel", 0.004)
    m.box(Vector((-0.1, -0.08, 0.2)), (0.05, 0.01, 0.34), "steel", 0.002)                      # the rasp
    m.box(Vector((-0.1, -0.08, 0.02)), (0.028, 0.026, 0.06), "wood", 0.004)
    m.tube([Vector((-0.2, 0.07, 0.03)), Vector((-0.2, 0.075, 0.16))], 0.01, "wood", 6)         # the hoof knife
    m.box(Vector((-0.2, 0.075, 0.2)), (0.012, 0.018, 0.08), "steel", 0.002)
    m.lathe([(0.035, 0.0), (0.035, 0.05), (0.0, 0.05)], "galv", n=14, origin=Vector((0.15, 0.08, 0.02)), caps=True)      # a tin of nails
    return m.done()


def mounting_block():
    """A wooden three-step mounting block, 75 cm long, 50 cm wide and 60 cm tall, as a yard keeps by the rails:
    stringers, treads with a little overhang and a worn rubber top, the risers open. Origin on the ground under its middle,
    the steps climbing toward +x."""
    m = Model("MountingBlock")
    D, W = 0.375, 0.25
    for sy in (-1, 1):                                                                           # the stepped side boards
        for k in range(3):
            x0 = -D + k * 0.25
            m.box(Vector((x0 + (2 * D - k * 0.25) / 2, sy * (W - 0.012 - 0.001 * k), k * 0.2 + 0.1)), (2 * D - k * 0.25, 0.024, 0.2), "crate", 0.003)
    for k in range(3):
        x = -D + 0.125 + k * 0.25
        z = (k + 1) * 0.2
        m.box(Vector((x + 0.005, 0, z - 0.012)), (0.27, 2 * W + 0.02, 0.024), "crate", 0.003)      # the tread, overhanging
        m.box(Vector((x + 0.005, 0, z + 0.002)), (0.24, 2 * W - 0.04, 0.006), "rubber", 0.002)     # its black rubber mat
        m.box(Vector((x - 0.115, 0, z / 2)), (0.022, 2 * W - 0.05, z - 0.02), "crate", 0.002)     # the riser
    m.box(Vector((D - 0.012, 0, 0.3)), (0.024, 2 * W - 0.05, 0.6), "crate", 0.002)                 # the back
    return m.done()


FONT = os.path.join(HERE, "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")


def _words(m, text, size, M, kind):
    """Flat lettering (the game font, B700) laid into the model with the matrix M: x along the line, y up the board."""
    cu = bpy.data.curves.new("words", 'FONT')
    cu.body = text
    cu.size = size
    cu.resolution_u = 2                             # few points per curve: lettering, not a high-poly logo
    cu.align_x = 'CENTER'
    cu.align_y = 'CENTER'
    try:
        cu.font = bpy.data.fonts.load(FONT)
    except Exception:
        pass
    ob = bpy.data.objects.new("words", cu)
    bpy.context.scene.collection.objects.link(ob)
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    before = set(m.bm.faces)
    m.bm.from_mesh(me)
    mi = m._mat(kind)
    new = [f for f in m.bm.faces if f not in before]
    vs = {v for f in new for v in f.verts}
    for v in vs:
        v.co = M @ Vector((v.co.x, v.co.y, 0.0))
    for f in new:
        f.material_index = mi
    m.parts.append((new, kind, None))
    bpy.data.objects.remove(ob)


def pony_sign():
    """A sandwich-board sign for the pony rides."""
    return _sandwich("PonySign", (("PONY", 0.15, 0.78), ("RIDES", 0.15, 0.61), ("for kids", 0.075, 0.42), ("Ask Theo", 0.06, 0.27)))


def fan_sign():
    """The stadium fan stall's sandwich board (the stall's tents came with a fair stall's own boards)."""
    return _sandwich("FanSign", (("FAN", 0.15, 0.78), ("SHOP", 0.15, 0.61), ("jerseys caps", 0.065, 0.44), ("signed balls", 0.065, 0.33)))


def _sandwich(name, lines):
    """A sandwich-board sign: two chalkboards 56 x 80 cm in wooden frames, hinged at the top and standing splayed,
    lettered in chalk both sides. Origin on the ground under its middle; the boards face +y and -y."""
    m = Model(name)
    Hh, Wd, sp = 0.95, 0.31, 0.22                  # height at the hinge, half width, half the spread at the feet
    for sy in (-1, 1):
        tilt = math.atan2(sp, Hh)
        up = Vector((0, -sy * math.sin(tilt), math.cos(tilt)))
        out = Vector((0, sy * math.cos(tilt), math.sin(tilt)))
        base = Vector((0, sy * sp, 0))
        def at(x, h, d=0.0):
            return base + Vector((x, 0, 0)) + up * h + out * d
        for sx in (-1, 1):                                                          # the two legs of the frame
            m.tube([at(sx * Wd, 0.0), at(sx * Wd, Hh / math.cos(tilt) - 0.02)], 0.018, "wood", 6, flat=(1.0, 0.6, out))
        for h in (0.12, Hh / math.cos(tilt) - 0.04):                                # the top and bottom rails
            m.tube([at(-Wd, h), at(Wd, h)], 0.016, "wood", 6, flat=(1.0, 0.6, out))
        # the chalkboard in the frame
        rows = [[at(-Wd + 0.012, h, 0.0), at(Wd - 0.012, h, 0.0), at(Wd - 0.012, h, -0.006), at(-Wd + 0.012, h, -0.006)] for h in (0.14, Hh / math.cos(tilt) - 0.06)]
        m.loft(rows, "chalkboard", caps=True)
        # chalk lettering on its face
        xa = Vector((sy, 0, 0)) if sy > 0 else Vector((-1, 0, 0))
        def M(h, d=0.0015):
            c = at(0, h, d)
            xx = Vector((-1, 0, 0)) if sy > 0 else Vector((1, 0, 0))
            return Matrix(((xx.x, up.x, out.x, c.x), (xx.y, up.y, out.y, c.y), (xx.z, up.z, out.z, c.z), (0, 0, 0, 1)))
        for text, size, h in lines:
            _words(m, text, size, M(h), "chalk")
    m.tube([Vector((-Wd, 0, Hh)), Vector((Wd, 0, Hh))], 0.01, "steel", 6)          # the hinge pin
    for sx in (-1, 1):                                                              # the chain that keeps it from spreading
        m.tube([Vector((sx * (Wd - 0.03), -sp * 0.55, 0.45)), Vector((sx * (Wd - 0.03), 0, 0.43)), Vector((sx * (Wd - 0.03), sp * 0.55, 0.45))], 0.003, "steel", 4)
    return m.done()


BUILDERS = [pitchfork, body_brush, hammer, rasp, bandage, bucket, hay_flake, lunch_bag, crate,
            hay_bale, jersey_navy, jersey_red, jersey_hung_navy, jersey_hung_red, cap_navy, cap_red, ball_white, ball_gold, anvil, hay_wad, fallen_branch, feed_sacks, saddle_rack, shoeing_box, mounting_block, pony_sign, fan_sign]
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
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../blender"))); import turn_faces; turn_faces.after(os.path.join(OUT, o.name + ".fbx"))   # no face left pointing inward (B2565)
    print("RESULT", o.name, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons), "size", tuple(round(d, 3) for d in o.dimensions))

ONLY = ARGS[2].split(",") if len(ARGS) > 2 else None        # preview only these models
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
           "Bandage": ((0, 0, 0), 0.029), "FallenBranch": ((0, 0, 0), 0.0), "FeedSacks": ((0, 0, 0), 0.0), "SaddleRack": ((0, 0, 0), 0.0), "ShoeingBox": ((0, 0, 0), 0.0), "MountingBlock": ((0, 0, 0), 0.0), "PonySign": ((0, 0, 0), 0.0), "FanSign": ((0, 0, 0), 0.0), "Bucket": ((0, 0, 0), 0.405), "HayFlake": ((0, 0, 0), 0.085), "HayWad": ((0, 0, 0), 0.075), "LunchBag": ((0, 0, 0), 0.25), "Crate": ((0, 0, 0), 0.13),
           "HayBale": ((0, 0, 0), 0.185), "FanJerseyNavy": ((0, 0, 0), 0.0), "FanJerseyRed": ((0, 0, 0), 0.0), "FanJerseyHungNavy": ((0, 0, 0), 0.8),
           "FanJerseyHungRed": ((0, 0, 0), 0.8), "FanCapNavy": ((0, 0, 0), 0.0), "FanCapRed": ((0, 0, 0), 0.0), "FanBallWhite": ((0, 0, 0), 0.11), "FanBallGold": ((0, 0, 0), 0.11), "Anvil": ((0, 0, 0), 0.0)}
    for o in objs:
        o.hide_render = True
    for o in objs:
        if ONLY and o.name not in ONLY:
            continue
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
