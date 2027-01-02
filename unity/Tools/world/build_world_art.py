"""World map art: pine trees, the needle atlas and far-tree impostors (billboards) for every tree kind.

Run (pip bpy works):  python3 -I build_world_art.py -- <ranch_art_dir> <world_art_dir>
Writes <world_art_dir>/Models/PineA.fbx, PineB.fbx, Imp_<tree>.fbx and Textures/world_needle_atlas.png,
world_impostor_atlas.png, world_leaf_autumn_atlas.png. All original work (procedural); the leaf atlas and bark it
reads come from the ranch art (Poly Haven CC0 derived).

Models face -Y (Blender front), which lands on Unity +Z with default FBX axes, same as Tools/blender/build_env.py.
Material names are the contract with Assets/World/Editor/WorldBuilder.cs.
"""
import bpy, bmesh, math, os, random, sys
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter

argv = sys.argv[sys.argv.index("--") + 1:]
RANCH_ART, ART = argv[0], argv[1]
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "Textures")
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)

# Every tree kind the world places; each gets an impostor tile. Height/width are the impostor quad size (m).
KINDS = [("TreeA", "ranch"), ("TreeB", "ranch"), ("TreeC", "ranch"), ("TreeFarA", "ranch"), ("TreeFarB", "ranch"),
         ("PineA", "world"), ("PineB", "world"), ("AutumnA", "autumn")]


# ------------------------------------------------------------------ textures
def needle_atlas(path, size=1024):
    """2 x 2 tiles of conifer sprigs: a twig with dense, dark needles, alpha cut-out."""
    S = size * 2
    img = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    r_ = random.Random(7)
    t = S // 2
    for tile in range(4):
        ox, oy = (tile % 2) * t, (tile // 2) * t
        twigs = []
        # main twig from the tile's bottom-center upward, with side twigs
        base = (ox + t * 0.5, oy + t * 0.97)
        tip = (ox + t * r_.uniform(0.42, 0.58), oy + t * 0.05)
        twigs.append((base, tip, 1.0))
        for k in range(9):
            s = 0.12 + 0.08 * k
            p = (base[0] + (tip[0] - base[0]) * s, base[1] + (tip[1] - base[1]) * s)
            side = -1 if k % 2 else 1
            L = t * (0.42 - 0.035 * k) * r_.uniform(0.8, 1.1)
            a = math.radians(r_.uniform(35, 55))
            q = (p[0] + side * L * math.sin(a), p[1] - L * math.cos(a))
            twigs.append((p, q, 0.6))
        for (p, q, w) in twigs:
            d.line([p, q], fill=(58, 42, 26, 255), width=int(6 * w) + 2)
        for (p, q, w) in twigs:
            n = int(110 * w) + 40
            for i in range(n):
                s = i / n
                c = (p[0] + (q[0] - p[0]) * s, p[1] + (q[1] - p[1]) * s)
                ang = math.atan2(q[1] - p[1], q[0] - p[0])
                for side in (-1, 1):
                    a = ang + side * math.radians(r_.uniform(48, 72))
                    L = t * 0.095 * w * (1.0 - 0.4 * s) * r_.uniform(0.8, 1.2) + 8
                    e = (c[0] + math.cos(a) * L, c[1] + math.sin(a) * L)
                    g = r_.uniform(0.75, 1.15)
                    col = (int(30 * g), int(58 * g), int(30 * g), 255) if r_.random() > 0.15 else (int(58 * g), int(84 * g), int(40 * g), 255)
                    d.line([c, e], fill=col, width=3)
    img = img.resize((size, size), Image.LANCZOS)
    # bleed color under transparent pixels so mips do not fringe white
    a = np.array(img).astype(np.float32)
    rgb, al = a[..., :3], a[..., 3:] / 255
    blur = np.array(Image.fromarray(np.uint8(rgb * al)).filter(ImageFilter.GaussianBlur(6))).astype(np.float32)
    wa = np.array(Image.fromarray(np.uint8(al[..., 0] * 255)).filter(ImageFilter.GaussianBlur(6))).astype(np.float32)[..., None] / 255
    fill = blur / np.maximum(wa, 1e-3)
    out = np.where(al > 0.02, rgb, fill)
    img = Image.fromarray(np.uint8(np.clip(np.concatenate([out, a[..., 3:]], -1), 0, 255)), "RGBA")
    img.save(path)


def autumn_atlas(src, path):
    """The ranch leaf atlas recolored to the render's autumn oranges and golds (alpha untouched)."""
    im = np.array(Image.open(src).convert("RGBA")).astype(np.float32) / 255
    rgb = im[..., :3]
    lum = rgb @ np.array([0.3, 0.59, 0.11])
    r_ = np.random.default_rng(3)
    # three hues by a coarse noise so one crown mixes orange, gold and a little red
    n = r_.uniform(0, 1, (16, 16))
    n = np.array(Image.fromarray(np.uint8(n * 255)).resize(lum.shape[::-1], Image.BICUBIC)) / 255.0
    orange, gold, red = np.array([0.86, 0.42, 0.10]), np.array([0.85, 0.66, 0.16]), np.array([0.62, 0.20, 0.08])
    hue = np.where(n[..., None] < 0.4, orange, np.where(n[..., None] < 0.8, gold, red))
    out = np.clip(hue * (0.35 + 1.5 * lum[..., None]), 0, 1)
    Image.fromarray(np.uint8(np.concatenate([out, im[..., 3:]], -1) * 255), "RGBA").save(path)


import subprocess
subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "pine_boughs.py"), os.path.join(TEX, "world_needle_atlas.png")], check=True)     # needle_atlas() until B1984
autumn_atlas(os.path.join(RANCH_ART, "Textures", "foliage_leaf_atlas.png"), os.path.join(TEX, "world_leaf_autumn_atlas.png"))
# The fall leaves the game shows are made by Tools/seasons/make_season_trees.py (Seasons/world_leaf_autumn_atlas).


# ------------------------------------------------------------------ mesh helper
class Raw:
    def __init__(self, name):
        self.name, self.v, self.n, self.f, self.uv, self.mi, self.mats = name, [], [], [], [], [], []

    def mat(self, m):
        if m not in self.mats:
            self.mats.append(m)
        return self.mats.index(m)

    def quad(self, mat, pts, normals, uvs):
        b = len(self.v)
        self.v += [tuple(p) for p in pts]
        self.n += [tuple(n) for n in normals]
        self.f.append((b, b + 1, b + 2, b + 3))
        self.uv.append(uvs)
        self.mi.append(self.mat(mat))

    def tube(self, mat, pts, radii, sides=6, vscale=2.0):
        idx = self.mat(mat)
        ref = Vector((0, 0, 1)) if abs((pts[-1] - pts[0]).normalized().z) < 0.9 else Vector((1, 0, 0))
        rings, dist = [], 0.0
        for k, p in enumerate(pts):
            d = (pts[min(k + 1, len(pts) - 1)] - pts[max(k - 1, 0)]).normalized()
            u = d.cross(ref).normalized()
            w = d.cross(u).normalized()
            if k:
                dist += (p - pts[k - 1]).length
            b = len(self.v)
            for i in range(sides + 1):
                a = i / sides * math.tau
                nrm = u * math.cos(a) + w * math.sin(a)
                self.v.append(tuple(p + nrm * radii[k]))
                self.n.append(tuple(nrm))
            rings.append((b, dist))
        for (b0, d0), (b1, d1) in zip(rings[:-1], rings[1:]):
            for i in range(sides):
                self.f.append((b0 + i, b0 + i + 1, b1 + i + 1, b1 + i))
                self.uv.append([(i / sides * 2, d0 / vscale), ((i + 1) / sides * 2, d0 / vscale),
                                ((i + 1) / sides * 2, d1 / vscale), (i / sides * 2, d1 / vscale)])
                self.mi.append(idx)

    def trunk(self, mat, at, height, radius, sides, seed, vscale=2.0):
        """The same trunk as Tools/blender/build_env.py: round, swelling over the last half meter into uneven root ridges that
        go well under the ground, as pines stand on slopes (B1984, build 3765: they were seven-sided posts set on the
        ground). `at` gives the middle at a share of the height."""
        r_ = random.Random(seed)
        idx = self.mat(mat)
        lobes = 3 if sides < 9 else 5
        p1, p2, p3 = (r_.uniform(0, math.tau) for _ in range(3))
        zs = [-0.5, 0.0, 0.14, 0.34, 0.7, 1.4] if sides >= 9 else [-0.5, 0.05, 0.4, 1.3]
        ts = [(z + 0.5) / (height * 0.9 + 0.5) for z in zs]
        ts += [k / 8 for k in range(1, 9) if k / 8 > ts[-1] + 0.05]

        def rad(t, a):
            z = height * 0.9 * t - 0.5 * (1 - t)
            stem = radius * (1 - 0.86 * t) * (0.8 + 0.2 * min(1, t * 3))
            ridge = 0.62 * math.cos(lobes * a + p1) + 0.38 * math.cos((lobes - 2) * a + p2)
            flare = radius * 0.5 * math.exp(-max(z + 0.05, 0) / 0.3)
            return max(0.035, stem * (1 + 0.07 * ridge * math.exp(-max(z, 0) / 2.5) + 0.03 * math.sin(a + p3 + z * 0.9)) + flare * (1 + 0.85 * ridge))

        rings, dist = [], 0.0
        for k, t in enumerate(ts):
            c = at(t)
            if k:
                dist += (c - at(ts[k - 1])).length
            b = len(self.v)
            for i in range(sides + 1):
                a = i % sides / sides * math.tau
                r, e = rad(t, a), 0.05
                out, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
                up = (rad(min(1, t + 0.004), a) - rad(max(0, t - 0.004), a)) / (height * 0.9 * (min(1, t + 0.004) - max(0, t - 0.004)))
                n = (out - side * ((rad(t, a + e) - rad(t, a - e)) / (2 * e * r)) - Vector((0, 0, 1)) * up).normalized()
                self.v.append(tuple(c + out * r))
                self.n.append(tuple(n))
            rings.append((b, dist))
        for (b0, d0), (b1, d1) in zip(rings[:-1], rings[1:]):
            for i in range(sides):
                self.f.append((b0 + i, b0 + i + 1, b1 + i + 1, b1 + i))
                u0, u1 = i / sides * 2, (i + 1) / sides * 2
                self.uv.append([(u0, d0 / vscale), (u1, d0 / vscale), (u1, d1 / vscale), (u0, d1 / vscale)])
                self.mi.append(idx)

    def cone(self, mat, z0, z1, r0, sides=10):
        idx = self.mat(mat)
        b = len(self.v)
        for i in range(sides):
            a = i / sides * math.tau
            self.v.append((math.cos(a) * r0, math.sin(a) * r0, z0))
            self.n.append((math.cos(a), math.sin(a), 0.5))
        self.v.append((0, 0, z1))
        self.n.append((0, 0, 1))
        for i in range(sides):
            self.f.append((b + i, b + (i + 1) % sides, b + sides))
            self.uv.append([(0.5, 0.5)] * 3)
            self.mi.append(idx)

    def finish(self):
        me = bpy.data.meshes.new(self.name)
        me.from_pydata(self.v, [], self.f)
        uvl = me.uv_layers.new(name="UVMap")
        loop_n, li = [], 0
        for poly, uvs, mi in zip(me.polygons, self.uv, self.mi):
            poly.material_index = mi
            poly.use_smooth = True
            for k, vi in enumerate(poly.vertices):
                uvl.data[li].uv = uvs[k]
                loop_n.append(self.n[vi])
                li += 1
        me.normals_split_custom_set(loop_n)
        for m_ in self.mats:
            me.materials.append(bpy.data.materials.get(m_) or bpy.data.materials.new(m_))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        print("RESULT mesh", self.name, "tris", sum(len(f) - 2 for f in self.f))
        return ob


def export(ob, name):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_mesh_modifiers=False,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../blender"))); import turn_faces; turn_faces.after(os.path.join(MODELS, name + ".fbx"))   # no face left pointing inward (B2565)


def clear():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)


def atlas_uv(tile, cols, rows, inset=0.004):
    c, r = tile % cols, tile // cols
    u0, u1 = c / cols + inset, (c + 1) / cols - inset
    v1, v0 = 1 - r / rows - inset, 1 - (r + 1) / rows + inset
    return [(u0, v0), (u1, v0), (u1, v1), (u0, v1)]


# ------------------------------------------------------------------ pines
def make_pine(name, seed, height, max_r, trunk_r, whorl_gap, slender=1.0, cards_per_m2=2.2):
    """A spruce-like spire: tapered trunk, a dark inner cone so sky never shows through the middle, and needle-sprig
    cards over the cone surface and along drooping whorl branches, facing outward so the tree reads full from the
    side and from above (the render's near-black dense pine spires)."""
    r_ = random.Random(seed)
    raw, tone = Raw(name), random.Random(seed + 7000)
    tp = [Vector((r_.uniform(-0.05, 0.05) * t, r_.uniform(-0.05, 0.05) * t, height * t - 0.5 * (1 - t))) for t in np.linspace(0, 1, 7)]

    def middle(t):
        i = min(5, int(t * 6))
        return tp[i].lerp(tp[i + 1], t * 6 - i)

    raw.trunk("bark", middle, height / 0.9, trunk_r * 1.3, 11, seed + 900)
    # The crown starts well over a rider's head (B1984, build 3756: at 0.14 of the height the boughs hung to the ground
    # and the Dark Forest was a black wall on stumps). Under it the trunk carries short dead snags, as in any pine wood.
    z_base = height * 0.25
    for k in range(13):
        z = height * (0.07 + 0.2 * (k + r_.random()) / 13)
        ang = k * 2.4 + r_.uniform(-0.4, 0.4)
        out = Vector((math.cos(ang), math.sin(ang), 0))
        L = r_.uniform(0.35, 1.5)
        raw.tube("bark", [Vector((0, 0, z)) + out * trunk_r * 0.9, Vector((0, 0, z + r_.uniform(-0.12, 0.06))) + out * (trunk_r + 0.55 * L),
                          Vector((0, 0, z - r_.uniform(0.05, 0.3) * L)) + out * (trunk_r + L)], [0.035, 0.022, 0.006], 4)

    def radius_at(z):
        t = (z - z_base) / (height - z_base)
        return max_r * max(0.0, 1 - t) ** (0.9 * slender) + 0.25

    raw.cone("pine_core", z_base + 0.6, height * 0.96, max_r * 0.62, 12)

    def card(p, out, size, hang, lit=1.0):
        # plane spanned by the branch direction and its horizontal side, tipped toward the viewer side
        side = Vector((0, 0, 1)).cross(out)
        if side.length < 1e-3:
            side = Vector((1, 0, 0))
        side.normalize()
        along = (out + Vector((0, 0, -hang))).normalized()
        n = along.cross(side).normalized()
        if n.z < 0:
            n = -n
        roll = r_.uniform(-0.6, 0.6)
        tilt = r_.uniform(0.35, 1.0)                     # 0: flat sprig, 1: sprig hangs, facing outward
        a = side * math.cos(roll) + along * math.sin(roll)
        b = (along * math.cos(roll) - side * math.sin(roll)) * (1 - tilt) + Vector((0, 0, -1)) * tilt
        b.normalize()
        h_ = size / 2
        pts = [p - a * h_, p + a * h_, p + a * h_ - b * size * 1.1, p - a * h_ - b * size * 1.1]
        pts = [q + b * size * 0.35 for q in pts]
        # Sprigs near the trunk face down into the tree's own shade and the outer ones up to the sky, and no two quite the
        # same way: with one direction for all, a wood in shade was a flat green wall (build 3765, style-pines).
        nrm = (out * 0.65 + Vector((tone.uniform(-0.4, 0.4), tone.uniform(-0.4, 0.4), 1.25 * lit - 0.5 + tone.uniform(-0.3, 0.3)))).normalized()
        raw.quad("needle_cards", pts, [nrm] * 4, atlas_uv(r_.randrange(4), 2, 2))

    # whorl branches
    z = z_base
    while z < height - 0.6:
        L = radius_at(z)
        n_br = 7 if L > 1.5 else 5
        phase = r_.uniform(0, math.tau)
        for bi in range(n_br):
            ang = phase + bi / n_br * math.tau + r_.uniform(-0.25, 0.25)
            out = Vector((math.cos(ang), math.sin(ang), 0))
            hang = 0.15 + 0.3 * (L / max_r)
            if z < z_base + (height - z_base) * 0.55:            # the bough itself, seen from under the tree
                raw.tube("bark", [Vector((0, 0, z)) + out * trunk_r * 0.5, Vector((0, 0, z - hang * L * 0.42)) + out * (L * 0.85)], [0.04, 0.012], 3)
            n_c = max(2, int(L / 0.55))
            for c in range(n_c):
                s = (c + 0.7) / n_c
                p = Vector((0, 0, z)) + out * (L * s) + Vector((0, 0, -hang * L * s * s * 0.6))
                card(p, out, (0.8 + 0.9 * (1 - 0.4 * s)) * min(1.0, 0.5 + L / max_r) * r_.uniform(0.85, 1.15), hang, s)
        z += whorl_gap * r_.uniform(0.85, 1.15)
    # fill the cone surface between whorls
    slant = math.hypot(max_r, height - z_base)
    area = math.pi * max_r * slant
    for _ in range(int(area * cards_per_m2)):
        u = math.sqrt(r_.uniform(0.0, 1.0))                 # uniform over the cone surface
        zz = height - (height - z_base) * u
        ang = r_.uniform(0, math.tau)
        out = Vector((math.cos(ang), math.sin(ang), 0))
        p = Vector((0, 0, zz)) + out * radius_at(zz) * r_.uniform(0.7, 1.0)
        card(p, out, r_.uniform(0.8, 1.3) * (0.55 + 0.45 * u), 0.35)
    tip = Vector((0, 0, height))
    for bi in range(3):
        ang = bi / 3 * math.pi
        side = Vector((math.cos(ang), math.sin(ang), 0))
        raw.quad("needle_cards", [tip - side * 0.4 + Vector((0, 0, -1.6)), tip + side * 0.4 + Vector((0, 0, -1.6)),
                                  tip + side * 0.2 + Vector((0, 0, 0.35)), tip - side * 0.2 + Vector((0, 0, 0.35))],
                 [Vector((0, 0, 1))] * 4, atlas_uv(0, 2, 2))
    ob = raw.finish()
    export(ob, name)
    clear()


bpy.ops.wm.read_factory_settings(use_empty=True)
make_pine("PineA", 101, 19.0, 3.4, 0.28, 0.62)
make_pine("PineB", 202, 15.0, 2.9, 0.235, 0.55, slender=1.15)


# ------------------------------------------------------------------ impostors
TILE_PX = 512
LEAFY_LIGHT = (8.0, 2.0)                 # sky, sun: see lights()
COLS, ROWS = 4, 2                        # 8 kinds; side views in the top half of the atlas, top views below


def setup_materials():
    def img_mat(name, path, alpha=True, tint=None):
        m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
        m.use_nodes = True
        nt = m.node_tree
        nt.nodes.clear()
        out = nt.nodes.new("ShaderNodeOutputMaterial")
        bsdf = nt.nodes.new("ShaderNodeBsdfPrincipled")
        nt.links.new(bsdf.outputs[0], out.inputs[0])
        if path:
            tex = nt.nodes.new("ShaderNodeTexImage")
            tex.image = bpy.data.images.load(path)
            nt.links.new(tex.outputs["Color"], bsdf.inputs["Base Color"])
            if alpha:
                nt.links.new(tex.outputs["Alpha"], bsdf.inputs["Alpha"])
        if tint:
            bsdf.inputs["Base Color"].default_value = (*tint, 1)
        bsdf.inputs["Roughness"].default_value = 0.9
        m.blend_method = 'CLIP' if hasattr(m, "blend_method") else None
        return m
    rt = os.path.join(RANCH_ART, "Textures")
    return {
        "leaf_cards": img_mat("leaf_cards", os.path.join(rt, "foliage_leaf_atlas.png")),
        "leaf_autumn": img_mat("leaf_autumn", os.path.join(TEX, "world_leaf_autumn_atlas.png")),
        "needle_cards": img_mat("needle_cards", os.path.join(TEX, "world_needle_atlas.png")),
        "bark": img_mat("bark", os.path.join(rt, "tree02_bark_diff.jpg"), alpha=False),
        # Only a little darker than the leaves: near-black showed through every gap as dark blotches (B1843).
        "canopy_core": img_mat("canopy_core", None, tint=(0.075, 0.15, 0.04)),
        "canopy_core_autumn": img_mat("canopy_core_autumn", None, tint=(0.30, 0.13, 0.03)),
        "pine_core": img_mat("pine_core", None, tint=(0.045, 0.075, 0.04)),
    }


def load_kind(name, src, mats):
    path = os.path.join(ART if src == "world" else RANCH_ART, "Models", ("TreeFarA" if src == "autumn" else name) + ".fbx")
    bpy.ops.import_scene.fbx(filepath=path)
    obs = [o for o in bpy.context.selected_objects if o.type == 'MESH']
    for o in obs:
        for i, slot in enumerate(o.material_slots):
            key = slot.material.name.split(".")[0] if slot.material else ""
            # AutumnA (src "autumn") is a green tree outside fall now (B1984: it stood orange in a spring wood), so its
            # far picture is baked green like TreeFarA's; Tools/seasons/make_season_trees.py turns it gold for fall.
            if key in mats:
                o.material_slots[i].material = mats[key]
    return obs


def bounds(obs):
    pts = [o.matrix_world @ Vector(c) for o in obs for c in o.bound_box]
    lo = Vector((min(p.x for p in pts), min(p.y for p in pts), min(p.z for p in pts)))
    hi = Vector((max(p.x for p in pts), max(p.y for p in pts), max(p.z for p in pts)))
    return lo, hi


def render_view(path, lo, hi, top):
    sc = bpy.context.scene
    cam_d = bpy.data.cameras.new("cam")
    cam_d.type = 'ORTHO'
    cam = bpy.data.objects.new("cam", cam_d)
    sc.collection.objects.link(cam)
    sc.camera = cam
    w = max(hi.x - lo.x, hi.y - lo.y)
    hgt = hi.z - max(lo.z, 0)
    if top:
        cam.location = (0, 0, hi.z + 20)
        cam.rotation_euler = (0, 0, 0)
        cam_d.ortho_scale = w
    else:
        cam.location = (0, -60, hgt / 2)
        cam.rotation_euler = (math.radians(90), 0, 0)
        cam_d.ortho_scale = max(w, hgt)
    cam_d.clip_end = 500
    sc.render.resolution_x = sc.render.resolution_y = TILE_PX
    sc.render.film_transparent = True
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = 24
    sc.cycles.use_denoising = False
    sc.render.image_settings.file_format = 'PNG'
    sc.render.image_settings.color_mode = 'RGBA'
    sc.view_settings.view_transform = 'Standard'
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)
    bpy.data.objects.remove(cam, do_unlink=True)
    return w, hgt, max(w, hgt)


def lights(sky, sun_power):
    """Leafy trees take mostly sky light: the game lights the picture again, so strong shade here came out twice."""
    world = bpy.data.worlds.get("w") or bpy.data.worlds.new("w")
    bpy.context.scene.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs[1].default_value = sky
    if "sun" in bpy.data.objects:
        bpy.data.objects["sun"].data.energy = sun_power
        return
    sun_d = bpy.data.lights.new("sun", 'SUN')
    sun_d.energy = sun_power
    sun = bpy.data.objects.new("sun", sun_d)
    sun.rotation_euler = (math.radians(35), 0, math.radians(30))
    bpy.context.scene.collection.objects.link(sun)


bpy.ops.wm.read_factory_settings(use_empty=True)
mats = setup_materials()
tmp = "/tmp/world_imp"
os.makedirs(tmp, exist_ok=True)
atlas = Image.new("RGBA", (COLS * TILE_PX, ROWS * 2 * TILE_PX), (0, 0, 0, 0))
dims = {}
for i, (name, src) in enumerate(KINDS):
    obs = load_kind(name, src, mats)
    lights(*((0.9, 2.2) if src == "world" else LEAFY_LIGHT))
    lo, hi = bounds(obs)
    w, hgt, side_scale = render_view(f"{tmp}/{name}_side.png", lo, hi, top=False)
    _, _, _ = render_view(f"{tmp}/{name}_top.png", lo, hi, top=True)
    dims[name] = (w, hgt, side_scale)
    c, r = i % COLS, i // COLS
    atlas.paste(Image.open(f"{tmp}/{name}_side.png"), (c * TILE_PX, r * TILE_PX))
    atlas.paste(Image.open(f"{tmp}/{name}_top.png"), (c * TILE_PX, (ROWS + r) * TILE_PX))
    for o in obs:
        bpy.data.objects.remove(o, do_unlink=True)
    print("RESULT impostor", name, "w %.1f h %.1f" % (w, hgt))
# bleed color into transparent texels for clean mips
a = np.array(atlas).astype(np.float32)
rgb, al = a[..., :3], a[..., 3:] / 255
blur = np.array(Image.fromarray(np.uint8(rgb * al)).filter(ImageFilter.GaussianBlur(8))).astype(np.float32)
wa = np.array(Image.fromarray(np.uint8(al[..., 0] * 255)).filter(ImageFilter.GaussianBlur(8))).astype(np.float32)[..., None] / 255
out = np.where(al > 0.02, rgb, blur / np.maximum(wa, 1e-3))
Image.fromarray(np.uint8(np.clip(np.concatenate([out, a[..., 3:]], -1), 0, 255)), "RGBA").save(os.path.join(TEX, "world_impostor_atlas.png"))
# The pine pictures come out of the render near black and gray, and the game lights them again: a far pine forest
# read as a black slab (B1984, build 3748). Repainted in the needles' own greens, the view from above drawn again.
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import paint_far_pines
paint_far_pines.paint(os.path.join(TEX, "world_impostor_atlas.png"))

# Impostor meshes: two crossed side cards, one shared material, and for pines a top card at mid height. The leafy trees
# have no top card (B1843): from the ground it was seen edge-on, a flat ragged shelf sticking out of the crown.
for i, (name, src) in enumerate(KINDS):
    w, hgt, s = dims[name]
    raw = Raw("Imp_" + name)
    c, r = i % COLS, i // COLS
    u0, u1 = c / COLS + 0.002, (c + 1) / COLS - 0.002
    v1, v0 = 1 - r / (ROWS * 2) - 0.002, 1 - (r + 1) / (ROWS * 2) + 0.002
    for k in range(2):
        a_ = k * math.pi / 2
        d = Vector((math.cos(a_), math.sin(a_), 0)) * (s / 2)
        nrm = Vector((0, 0, 1))
        raw.quad("impostor", [-d + Vector((0, 0, hgt / 2 - s / 2)), d + Vector((0, 0, hgt / 2 - s / 2)),
                              d + Vector((0, 0, hgt / 2 + s / 2)), -d + Vector((0, 0, hgt / 2 + s / 2))],
                 [(nrm + Vector((-math.sin(a_), math.cos(a_), 0)) * 0.0).normalized()] * 4,
                 [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
    if not name.startswith("Pine"):
        export(raw.finish(), "Imp_" + name)
        clear()
        continue
    tv1, tv0 = 1 - (ROWS + r) / (ROWS * 2) - 0.002, 1 - (ROWS + r + 1) / (ROWS * 2) + 0.002
    zt = hgt * 0.24   # a pine is widest near the ground: at 0.78 the card stuck out of the thin top like a hat
    h2 = w / 2
    raw.quad("impostor", [(-h2, -h2, zt), (h2, -h2, zt), (h2, h2, zt), (-h2, h2, zt)], [(0, 0, 1)] * 4,
             [(u0, tv0), (u1, tv0), (u1, tv1), (u0, tv1)])
    ob = raw.finish()
    export(ob, "Imp_" + name)
    clear()
print("RESULT done")
