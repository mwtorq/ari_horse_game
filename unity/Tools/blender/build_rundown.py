"""Worn and broken versions of the ranch for the rundown start (backlog B190): weathered and peeling textures, broken
fence sections, a gate off its hinge, broken stall gates, boards over windows, loose porch boards, junk piles, a
mud puddle under the leaking trough, and a copy of the barn with holes rusted through the roof.

    python3 Tools/blender/build_rundown.py -- Assets/Ranch/Art        (bpy wheel; or blender -b --python ... -- <art>)

Textures are derived from CC0 Poly Haven sources (downloaded into a cache folder on first run) and the ranch's own
textures. BarnRundown.fbx is made from Barn.fbx, so run this again whenever build_env.py rebuilds the barn.
Material names are the contract with RanchSceneBuilder (Rundown part), which assigns URP materials by name.
"""
import bpy, bmesh, json, math, os, sys, urllib.request
import numpy as np
from mathutils import Vector, Matrix
from PIL import Image

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
ART = os.path.abspath(argv[-1])
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
CACHE = os.environ.get("RUNDOWN_CACHE", "/tmp/rundown_src")
os.makedirs(CACHE, exist_ok=True)
rng = np.random.default_rng(190)

# ------------------------------------------------------------------ textures
PH = "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/{0}/{0}_{1}_1k.jpg"


def poly(asset, kind="diff"):
    path = os.path.join(CACHE, f"{asset}_{kind}.jpg")
    if not os.path.exists(path):
        urllib.request.urlretrieve(PH.format(asset, "nor_gl" if kind == "nor" else kind), path)
    return np.asarray(Image.open(path).convert("RGB").resize((1024, 1024), Image.LANCZOS)).astype(np.float32) / 255.0


def own(name):
    return np.asarray(Image.open(os.path.join(TEX, name)).convert("RGB").resize((1024, 1024), Image.LANCZOS)).astype(np.float32) / 255.0


def save(a, name):
    Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).save(os.path.join(TEX, name), quality=90)


def noise(size, sx, sy, seed):
    """Tileable smooth noise (filtered in frequency space, so it wraps). sx, sy are feature sizes in pixels."""
    r = np.random.default_rng(seed)
    f = np.fft.fft2(r.standard_normal((size, size)))
    ky, kx = np.meshgrid(np.fft.fftfreq(size), np.fft.fftfreq(size), indexing="ij")
    n = np.real(np.fft.ifft2(f * np.exp(-((kx * sx) ** 2 + (ky * sy) ** 2))))
    return (n - n.mean()) / (n.std() + 1e-6)


def peel_mask(cover, seed):
    """1 where the paint has flaked off: thin flakes and cracks stretched along the wood grain (vertical in all
    sources), denser in a few broad weathered zones so the wear is uneven rather than an even camouflage."""
    zones = noise(1024, 160, 260, seed + 3)
    n = noise(1024, 7, 70, seed) * 0.65 + noise(1024, 3, 22, seed + 1) * 0.35 + zones * 0.55
    t = np.quantile(n, 1 - cover)
    m = np.clip((n - t) / 0.08, 0, 1)
    edge = np.clip(1 - np.abs(n - t) / 0.06, 0, 1)            # a thin lifted rim where paint meets bare wood
    return m[..., None], edge[..., None]


grey = poly("wood_planks_grey")
bare = (grey - grey.mean()) * 0.8 + np.array((0.6, 0.58, 0.55))   # sun-bleached silver-grey bare wood
grime = np.clip(noise(1024, 60, 500, 7) * 0.35 + 0.5, 0, 1)[..., None]   # faint dirt in long vertical streaks


def peeled(paint, cover, seed, tint=(0.9, 0.88, 0.82), dirt=0.1, under=None):
    m, edge = peel_mask(cover, seed)
    p = paint * np.array(tint) * (1 - dirt * grime)
    out = p * (1 - m) + (bare if under is None else under) * m
    return out * (1 - 0.14 * edge)


white = own("paint_white_diff.jpg")
save(peeled(white, 0.3, 11), "fence_worn_diff.jpg")
save(peeled(white, 0.36, 21, tint=(0.8, 0.77, 0.69), dirt=0.3), "siding_worn_diff.jpg")
save(peeled(white, 0.42, 31, tint=(0.74, 0.71, 0.64), dirt=0.25), "trim_worn_diff.jpg")
red = own("barn_planks_diff.jpg")
lum = red.mean(axis=2, keepdims=True)
faded = (red * 0.45 + lum * 0.55) * np.array((0.9, 0.84, 0.82))                       # sun-faded, less saturated
old_wood = (grey - grey.mean()) * 1.1 + np.array((0.33, 0.3, 0.27))   # dark, rain-stained barn boards
save(peeled(faded * 0.9, 0.4, 41, tint=(1, 1, 1), dirt=0.3, under=old_wood), "barn_red_worn_diff.jpg")   # much of the red is gone
rust = poly("rust_coarse_01")
iron = own("corrugated_iron_diff.jpg")
rm = np.clip((noise(1024, 160, 40, 51) * 0.6 + noise(1024, 60, 10, 52) * 0.4 - 0.15) / 0.9 + 0.55, 0, 1) ** 1.3
rm = rm[..., None]                                             # soft rust bleeding along the corrugations (image x)
aged = iron * np.array((0.56, 0.55, 0.52))                      # dull, dirty galvanizing
save(aged * (1 - rm) + rust * rm, "roof_rust_diff.jpg")
slate = own("roof_slates_diff.jpg")
moss = np.clip(noise(1024, 50, 50, 61) * 0.7 + noise(1024, 9, 9, 62) * 0.3 - 0.3, 0, 1)[..., None] ** 0.8
moss_rgb = np.array((0.28, 0.33, 0.16)) * (0.7 + 0.6 * np.clip(noise(1024, 4, 4, 63) * 0.5 + 0.5, 0, 1))[..., None]
stain = np.clip(noise(1024, 60, 300, 64) * 0.15 + 0.85, 0.6, 1)[..., None]       # dark streaks run down the slates
save(np.clip(slate * 0.62 * stain * (1 - moss) + moss_rgb * moss, 0, 1), "roof_slate_worn_diff.jpg")
save(rust, "rust_diff.jpg")
save(poly("rust_coarse_01", "nor"), "rust_nor.jpg")
save(grey, "boards_grey_diff.jpg")
save(poly("wood_planks_grey", "nor"), "boards_grey_nor.jpg")
save(np.rot90(poly("green_rough_planks")), "shutter_worn_diff.jpg")
save(np.rot90(poly("green_rough_planks", "nor")), "shutter_worn_nor.jpg")
print("RESULT textures")

# ------------------------------------------------------------------ meshes (same conventions as build_env.py)
TILE = {"shutter_worn": (1.0, False), "roof_slate_worn": (0.5, False), "fence_worn": (1.5, True), "boards_grey": (1.2, True), "rust": (0.8, False), "roof_rust": (2.0, True),
        "rubber_old": (0.6, False), "mud_wet": (1.5, False), "door_dark": (1.0, False), "porch_wood": (1.5, True),
        "metal_dark": (1.0, False), "barn_red_worn": (2.4, False), "trim_worn": (1.2, False)}


class Mesh:
    def __init__(self, name):
        self.name, self.bm, self.mats = name, bmesh.new(), []

    def mi(self, mat):
        if mat not in self.mats:
            self.mats.append(mat)
        return self.mats.index(mat)

    def box(self, mat, c, size, rz=0.0, ry=0.0, rx=0.0):
        r = bmesh.ops.create_cube(self.bm, size=1.0)
        m = (Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(ry, 4, 'Y') @
             Matrix.Rotation(rx, 4, 'X') @ Matrix.Diagonal((*size, 1)))
        bmesh.ops.transform(self.bm, matrix=m, verts=r["verts"])
        idx = self.mi(mat)
        for f in {f for v in r["verts"] for f in v.link_faces}:
            f.material_index = idx
        return r["verts"]

    def beam(self, mat, a, b, w, h, roll=0.0):
        a, b = Vector(a), Vector(b)
        d = b - a
        rz = math.atan2(d.y, d.x)
        ry = -math.atan2(d.z, math.hypot(d.x, d.y))
        return self.box(mat, (a + b) / 2, (d.length, w, h), rz=rz, ry=ry, rx=roll)

    def ring(self, mat, c, r_major, r_minor, seg=20, sides=8, squash=1.0):
        """Torus lying flat (a tire)."""
        idx = self.mi(mat)
        grid = []
        for i in range(seg):
            a = 2 * math.pi * i / seg
            row = []
            for j in range(sides):
                b = 2 * math.pi * j / sides
                rr = r_major + r_minor * math.cos(b)
                row.append(self.bm.verts.new((c[0] + rr * math.cos(a), c[1] + rr * math.sin(a),
                                              c[2] + r_minor * squash * math.sin(b))))
            grid.append(row)
        for i in range(seg):
            for j in range(sides):
                f = self.bm.faces.new((grid[i][j], grid[(i + 1) % seg][j], grid[(i + 1) % seg][(j + 1) % sides],
                                       grid[i][(j + 1) % sides]))
                f.material_index = idx
                f.smooth = True

    def cyl(self, mat, c, r, h, sides=16, cap=True):
        idx = self.mi(mat)
        lo = [self.bm.verts.new((c[0] + r * math.cos(2 * math.pi * i / sides), c[1] + r * math.sin(2 * math.pi * i / sides), c[2])) for i in range(sides)]
        hi = [self.bm.verts.new((v.co.x, v.co.y, c[2] + h)) for v in lo]
        for i in range(sides):
            j = (i + 1) % sides
            f = self.bm.faces.new((lo[i], lo[j], hi[j], hi[i]))
            f.material_index, f.smooth = idx, True
        if cap:
            self.bm.faces.new(lo[::-1]).material_index = idx
            self.bm.faces.new(hi).material_index = idx
        return lo + hi

    def transform(self, verts, matrix):
        bmesh.ops.transform(self.bm, matrix=matrix, verts=list(verts))

    def mark(self):
        self.bm.verts.ensure_lookup_table()
        return len(self.bm.verts)

    def since(self, mark):
        self.bm.verts.ensure_lookup_table()
        return [self.bm.verts[i] for i in range(mark, len(self.bm.verts))]

    def finish(self):
        bmesh.ops.recalc_face_normals(self.bm, faces=self.bm.faces)
        uv = self.bm.loops.layers.uv.new("UVMap")
        for f in self.bm.faces:
            tile, horiz = TILE.get(self.mats[f.material_index], (1.0, False))
            n = f.normal
            for l in f.loops:
                p = l.vert.co
                if abs(n.z) > max(abs(n.x), abs(n.y)):
                    u, v = p.x, p.y
                elif abs(n.x) > abs(n.y):
                    u, v = p.y, p.z
                else:
                    u, v = p.x, p.z
                if horiz:
                    u, v = v, u
                l[uv].uv = (u / tile, v / tile)
        me = bpy.data.meshes.new(self.name)
        self.bm.to_mesh(me)
        self.bm.free()
        for m in self.mats:
            me.materials.append(bpy.data.materials.get(m) or bpy.data.materials.new(m))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        return ob


def export(ob, name=None):
    name = name or ob.name
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    ob.data.calc_loop_triangles()
    print("RESULT export", name, "tris", len(ob.data.loop_triangles))


def clear():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    for me in list(bpy.data.meshes):
        bpy.data.meshes.remove(me)


def splinters(m, mat, at, along, n=3, size=0.035, length=0.12):
    """A few thin jagged slivers sticking out of a snapped board end."""
    at, along = Vector(at), Vector(along).normalized()
    for i in range(n):
        off = Vector((0, float(rng.uniform(-0.012, 0.012)), float(rng.uniform(-size, size))))
        ln = length * float(rng.uniform(0.4, 1.0))
        tip = at + along * ln + Vector((0, float(rng.uniform(-0.01, 0.01)), float(rng.uniform(-0.03, 0.03))))
        m.beam(mat, at + off, tip, 0.012, float(rng.uniform(0.012, 0.03)))


bpy.ops.wm.read_factory_settings(use_empty=True)

# ------------------------------------------------------------------ fences (post at origin, rails run along +X)
SEG, RY, RT, RH = 2.4, -0.085, 0.035, 0.14
F = "fence_worn"

m = Mesh("FenceBoardBrokenA")                     # leaning post, top rail fallen, middle rail dropped at one end
m.box(F, (0.07, 0, 0.55), (0.13, 0.13, 1.6), ry=-0.14)
m.box(F, (SEG / 2, RY, 0.45), (SEG + 0.06, RT, RH))
m.beam(F, (0.18, RY - 0.02, 0.09), (SEG, RY, 0.8), RT, RH)
m.beam(F, (0.25, -0.55, 0.04), (1.25, -0.72, 0.05), RH, RT)                       # top rail, snapped in two, in the grass
m.beam(F, (1.33, -0.7, 0.05), (2.35, -0.48, 0.04), RH, RT)
splinters(m, F, (1.25, -0.72, 0.05), (1, -0.15, 0))
splinters(m, F, (1.33, -0.7, 0.05), (-1, 0.2, 0))
export(m.finish()); clear()

m = Mesh("FenceBoardBrokenB")                     # middle rail snapped and sagging in a V, bottom rail gone
m.box(F, (0, 0, 0.55), (0.13, 0.13, 1.6))
m.box(F, (SEG / 2, RY, 1.15), (SEG + 0.06, RT, RH))
m.beam(F, (0.0, RY, 0.8), (1.16, RY - 0.01, 0.52), RT, RH)
m.beam(F, (1.24, RY - 0.01, 0.5), (SEG, RY, 0.8), RT, RH)
splinters(m, F, (1.16, RY, 0.52), (1, 0, -0.3))
splinters(m, F, (1.24, RY, 0.5), (-1, 0, -0.3))
m.beam(F, (0.12, -0.2, 0.62), (1.9, -0.6, 0.03), RT, RH)                          # bottom rail leaning against the post
export(m.finish()); clear()

m = Mesh("FenceBoardBrokenC")                     # post snapped off, the whole section slumped to the ground
m.box(F, (0, 0, 0.28), (0.13, 0.13, 0.66))
for i in range(4):
    m.box(F, (float(rng.uniform(-0.04, 0.04)), float(rng.uniform(-0.04, 0.04)), 0.62 + 0.04 * i),
          (0.05, 0.05, float(rng.uniform(0.06, 0.14))), rz=float(rng.uniform(0, 3)), ry=float(rng.uniform(-0.3, 0.3)))
m.beam(F, (-0.25, -0.35, 0.07), (-0.2, -1.8, 0.07), 0.13, 0.13)                   # the top of the post, lying in the grass
for z in (0.45, 0.8, 1.15):
    m.beam(F, (0.3, RY - 0.25 * (z - 0.4), 0.05 + 0.04 * z), (SEG, RY, z), RT, RH)
export(m.finish()); clear()

PSEG = 2.0
m = Mesh("FencePicketBroken")                     # pickets missing and leaning, one lying in the grass
m.box(F, (0, 0, 0.5), (0.1, 0.1, 1.2))
m.box(F, (PSEG / 2, -0.06, 0.3), (PSEG, 0.03, 0.08))
m.beam(F, (0, -0.06, 0.75), (PSEG * 0.55, -0.06, 0.66), 0.03, 0.08)
m.beam(F, (PSEG * 0.62, -0.06, 0.62), (PSEG, -0.06, 0.75), 0.03, 0.08)
n = int(PSEG / 0.14)
for i in range(n):
    x = (i + 0.5) * PSEG / n
    r = rng.random()
    if r < 0.22:
        continue                                                                       # missing
    tilt = float(rng.uniform(-0.25, 0.25)) if r < 0.45 else float(rng.uniform(-0.04, 0.04))
    m.box(F, (x + 0.45 * math.sin(tilt) * 0.5, -0.09, 0.47), (0.075, 0.022, 0.9), ry=tilt)
m.beam(F, (0.6, -0.5, 0.03), (1.45, -0.35, 0.03), 0.075, 0.022)
export(m.finish()); clear()

GATE = 3.6
m = Mesh("FenceGateBroken")                       # hanging off its bottom hinge: dropped, swung part open, a rail gone
m.box(F, (0, 0, 0.6), (0.16, 0.16, 1.7))
k = m.mark()
for z in (0.3, 1.14):
    m.box(F, (GATE / 2, -0.12, z), (GATE - 0.2, 0.04, 0.12))
m.beam(F, (0.2, -0.12, 0.72), (GATE * 0.45, -0.12, 0.7), 0.04, 0.12)              # middle rail broken off short
splinters(m, F, (GATE * 0.45, -0.12, 0.7), (1, 0, 0))
for x in (0.15, GATE - 0.15):
    m.box(F, (x, -0.12, 0.72), (0.1, 0.045, 1.0))
m.beam(F, (0.2, -0.15, 0.3), (GATE - 0.2, -0.15, 1.14), 0.04, 0.12)
m.box("rust", (0.12, -0.09, 0.45), (0.12, 0.08, 0.04))
leaf = m.since(k)
hinge = Vector((0.12, -0.1, 0.45))
m.transform(leaf, Matrix.Translation(hinge) @ Matrix.Rotation(math.radians(38), 4, 'Z') @
            Matrix.Rotation(math.radians(7.5), 4, 'Y') @ Matrix.Translation(-hinge))
m.box("rust", (0.12, -0.09, 1.0), (0.12, 0.08, 0.04), rx=0.5)                     # top hinge strap, torn loose
export(m.finish()); clear()

# ------------------------------------------------------------------ stall gate off its hinges (hinge at origin, leaf along -Y)
m = Mesh("StallGateBroken")
g0, g1 = 0.08, 1.36
k = m.mark()
m.box("porch_wood", (0, -(g0 + g1) / 2, 0.32), (0.05, g1 - g0, 0.12))
m.beam("porch_wood", (0, -g0, 1.38), (0, -(g0 + g1) * 0.42, 1.36), 0.05, 0.12)       # top rail snapped
splinters(m, "porch_wood", (0, -(g0 + g1) * 0.42, 1.36), (0, -1, 0))
for gy_ in (g0 + 0.06, g1 - 0.06):
    m.box("porch_wood", (0, -gy_, 0.85), (0.05, 0.12, 1.18))
m.box("porch_wood", (0.03, -(g0 + g1) / 2 + 0.25, 0.85), (0.03, g1 - g0 - 0.7, 0.96))  # boards, part kicked out
m.box("metal_dark", (-0.035, -(g0 + 0.14), 0.45), (0.02, 0.4, 0.05))
leaf = m.since(k)
pivot = Vector((0, -g1, 0.0))
m.transform(leaf, Matrix.Translation(Vector((0.22, 0.05, 0))) @ Matrix.Translation(pivot) @
            Matrix.Rotation(math.radians(-24), 4, 'Z') @ Matrix.Rotation(math.radians(-9), 4, 'X') @
            Matrix.Translation(-pivot))
m.beam("porch_wood", (0.55, -0.3, 0.03), (0.9, -1.15, 0.04), 0.12, 0.03)          # a kicked-out board on the floor
export(m.finish()); clear()

# ------------------------------------------------------------------ boards nailed over a window (facing -Y, centered)
for name, w, h in (("BoardsOverWindow", 0.95, 1.5), ("BoardsOverWindowSmall", 0.95, 1.4)):
    m = Mesh(name)
    for i, (zf, ang) in enumerate(((-0.33, 0.06), (0.02, -0.04), (0.36, 0.09))):
        z = zf * h
        ln = w + 0.42
        m.box("boards_grey", (float(rng.uniform(-0.04, 0.04)), -0.085 - 0.004 * i, z), (ln, 0.025, 0.17), ry=ang)
        for sx in (-1, 1):
            p = Vector((sx * (w / 2 + 0.12), -0.1 - 0.004 * i, z + sx * math.tan(-ang) * (w / 2 + 0.12)))
            m.box("rust", p, (0.022, 0.012, 0.022))                                   # nail heads
    m.box("boards_grey", (0.1, -0.11, 0.0), (0.16, 0.025, h * 1.05), ry=0.55)        # one board nailed across the rest
    export(m.finish()); clear()

# ------------------------------------------------------------------ loose and broken porch boards, in house model space
hd, py0 = 7.5 / 2, -7.5 / 2 - 2.4
m = Mesh("PorchDamage")
for x, y in ((-2.9, -4.6), (-2.73, -4.6), (1.4, -5.2), (3.6, -4.4)):
    m.box("door_dark", (x, y, 0.701), (0.15, 0.9, 0.004))                              # gaps where floorboards are gone
m.beam("porch_wood", (-3.2, -4.2, 0.72), (-2.1, -5.6, 0.95), 0.15, 0.03)            # a board sprung up at one end
m.beam("porch_wood", (1.2, -5.5, 0.71), (1.9, -4.8, 0.74), 0.15, 0.03)
splinters(m, "porch_wood", (1.9, -4.8, 0.74), (1, 1, 0))
m.box("door_dark", (0, py0 - 0.3, 0.561), (1.4, 0.24, 0.004))                       # top step board gone
m.beam("porch_wood", (-0.5, py0 - 0.65, 0.4), (0.9, py0 - 1.25, 0.03), 0.3, 0.06)   # ...lying broken on the steps
m.beam("porch_wood", (0.95, py0 - 1.3, 0.03), (1.7, py0 - 1.5, 0.03), 0.28, 0.06)
export(m.finish()); clear()

# ------------------------------------------------------------------ the rest of the house's wear, in house model space
HW, HD, HWALL, HR = 10.5, 7.5, 6.2, 9.1
hw_, hd_, ov = HW / 2, HD / 2, 0.45
m = Mesh("HouseDamage")
eave = Vector((0, -(hd_ + ov), HWALL - ov * (HR - HWALL) / hd_))
ridge_ = Vector((0, 0.0, HR + 0.03))
roll = math.atan2(ridge_.z - eave.z, ridge_.y - eave.y)                         # tilt of the front slope
nrm = Vector((0, -math.sin(roll), math.cos(roll)))                              # out of the roof, up and to the front
top = lambda x, t: Vector((x, 0, 0)) + ridge_.lerp(eave, t) + nrm * (0.16 + 0.012)
for (x, t, w, h) in ((-3.1, 0.55, 1.3, 0.9), (1.6, 0.35, 0.8, 0.6), (3.9, 0.75, 1.0, 0.7), (-0.6, 0.85, 0.7, 0.5)):
    c = top(x, t)
    m.box("rubber_old", c, (w, h, 0.01), rx=roll)                              # slates gone: a dark gap into the attic
    for i in (-1, 1):                                                           # two bare battens across the gap
        cc = top(x, t + i * h * 0.22 / 5.3) + nrm * 0.01                       # 5.3 m is the slope length
        m.box("boards_grey", cc, (w * 0.95, 0.05, 0.025), rx=roll)
for (x, y) in ((-2.4, -5.4), (-2.0, -5.9), (2.8, -4.9), (4.4, -5.3)):           # slates slid off onto the ground
    m.box("roof_slate_worn", (x, y + float(rng.uniform(-0.2, 0.2)), 0.02), (0.3, 0.5, 0.012), rz=float(rng.uniform(0, 3)))
# a gutter torn loose at one end and hanging off the front eave
gz = eave.z - 0.08
m.beam("rust", (-hw_ - 0.2, eave.y - 0.06, gz), (1.2, eave.y - 0.06, gz), 0.12, 0.1)
m.beam("rust", (1.3, eave.y - 0.06, gz - 0.02), (hw_ - 0.6, eave.y - 0.35, gz - 1.6), 0.12, 0.1)
m.beam("rust", (hw_ - 0.6, eave.y - 0.35, gz - 1.6), (hw_ - 0.45, eave.y - 0.4, 0.05), 0.08, 0.08)
# broken panes in the upper windows that are not boarded: jagged dark holes in the glass
for x in (-3.6, 0.0, 1.8):
    k = m.mark()
    pts = [(0.0, 0.0)]
    for i in range(9):
        a = 2 * math.pi * i / 9
        r = float(rng.uniform(0.12, 0.42))
        pts.append((r * math.cos(a) * 0.95, r * math.sin(a) * 1.3))
    vs = [m.bm.verts.new((x + px + 0.08, -hd_ - 0.046, 4.75 + pz)) for px, pz in pts]   # just in front of the glass
    for i in range(1, 10):
        m.bm.faces.new((vs[0], vs[i], vs[1 + i % 9])).material_index = m.mi("rubber_old")
# shutters: one hanging by a single hinge, two fallen into the grass along the front
m.box("shutter_worn", (-3.6 - 0.95 / 2 - 0.33 - 0.12, -hd_ - 0.12, 2.2), (0.42, 0.05, 1.6), ry=0.42)
m.box("shutter_worn", (2.6, -hd_ - 0.9, 0.04), (0.42, 1.5, 0.05), rz=0.3)
m.box("shutter_worn", (-5.9, -1.2, 0.05), (1.4, 0.42, 0.05), rz=-0.2, ry=0.05)
export(m.finish()); clear()

# ------------------------------------------------------------------ junk piles
def tire(m, c, tilt=0.0, rz=0.0):
    k = m.mark()
    m.ring("rubber_old", (0, 0, 0), 0.31, 0.1, squash=0.9)
    m.transform(m.since(k), Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(tilt, 4, 'X'))


def board_pile(m, c, n, spread=0.9):
    for i in range(n):
        a = Vector((c[0], c[1], 0)) + Vector((float(rng.uniform(-spread, spread)), float(rng.uniform(-spread, spread)) * 0.6, 0.02 + 0.03 * i))
        d = Vector((math.cos(float(rng.uniform(0, math.pi))), math.sin(float(rng.uniform(0, math.pi))), 0)) * float(rng.uniform(0.8, 1.7))
        m.beam("boards_grey", a - d / 2, a + d / 2 + Vector((0, 0, float(rng.uniform(0, 0.12)))), float(rng.uniform(0.1, 0.18)), 0.025)


def junk(name, parts):
    m = Mesh(name)
    for p in parts:
        p(m)
    export(m.finish()); clear()


def lying_barrel(m, c, rz):
    k = m.mark()
    m.cyl("rust", (0, 0, -0.44), 0.29, 0.88, sides=18)
    for z in (-0.32, 0.0, 0.32):
        m.cyl("rust", (0, 0, z), 0.3, 0.04, sides=18, cap=False)
    m.transform(m.since(k), Matrix.Translation(Vector((c[0], c[1], 0.29))) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(math.pi / 2, 4, 'Y'))


def standing_barrel(m, c):
    m.cyl("rust", c, 0.29, 0.88, sides=18)
    for z in (0.12, 0.44, 0.76):
        m.cyl("rust", (c[0], c[1], c[2] + z), 0.3, 0.04, sides=18, cap=False)


junk("JunkPileA", [lambda m: tire(m, (0, 0, 0.09)), lambda m: tire(m, (0.05, 0.03, 0.27), tilt=0.08),
                   lambda m: tire(m, (0.7, 0.45, 0.31), tilt=1.35, rz=0.4), lambda m: lying_barrel(m, (-0.9, 0.3), 0.6),
                   lambda m: board_pile(m, (0.2, -0.7), 5)])
junk("JunkPileB", [lambda m: standing_barrel(m, (0, 0, 0)), lambda m: lying_barrel(m, (0.85, -0.2), -0.3),
                   lambda m: board_pile(m, (-0.6, 0.4), 7, 1.1), lambda m: tire(m, (-0.2, -0.75, 0.09), rz=0.3)])
junk("JunkPileC", [lambda m: board_pile(m, (0, 0), 10, 1.3), lambda m: tire(m, (1.1, 0.4, 0.09)),
                   lambda m: m.box("rust", (-0.8, -0.5, 0.35), (1.1, 0.04, 0.7), rz=0.4, rx=1.25)])   # a sheet of rusty tin

# ------------------------------------------------------------------ mud where the trough leaks
m = Mesh("TroughPuddle")
idx = m.mi("mud_wet")
pts = []
for i in range(28):
    a = 2 * math.pi * i / 28
    r = 1.0 + 0.25 * math.sin(3 * a + 1) + 0.12 * math.sin(7 * a)
    pts.append(m.bm.verts.new((1.25 * r * math.cos(a), 0.85 * r * math.sin(a), 0.015)))
c0 = m.bm.verts.new((0, 0, 0.012))
for i in range(28):
    m.bm.faces.new((c0, pts[i], pts[(i + 1) % 28])).material_index = idx
export(m.finish()); clear()

# ------------------------------------------------------------------ barn with holes rusted through the roof
bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, "Barn.fbx"))
barn = [o for o in bpy.context.selected_objects if o.type == 'MESH'][0]
bpy.context.view_layer.objects.active = barn
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
for slot in barn.material_slots:
    base = slot.material.name.split(".")[0]
    rename = {"roof_metal": "roof_rust", "barn_red": "barn_red_worn", "trim_white": "trim_worn", "glass": "glass_dirty"}.get(base, base)
    slot.material = bpy.data.materials.get(rename) or bpy.data.materials.new(rename)
roof_i = [i for i, s in enumerate(barn.material_slots) if s.material.name == "roof_rust"][0]

# split the roof off (a copy keeps the UVs), cut ragged holes through it with a boolean, then join it back
def is_roof(c, mi):
    return mi == roof_i and c.z > 2.4 and not (abs(c.x) < 1.2 and abs(c.y) < 1.2)   # every roof but the cupola


roof = barn.copy()
roof.data = barn.data.copy()
roof.name = "roof"
bpy.context.scene.collection.objects.link(roof)
for ob, keep_roof in ((barn, False), (roof, True)):
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    gone = [f for f in bm.faces if is_roof(f.calc_center_median(), f.material_index) != keep_roof]
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    bm.to_mesh(ob.data)
    bm.free()

# Barn.fbx projects the roof UVs straight down, which smears the sheet texture on the steep slopes. Lay them out
# along each slope instead (corrugations run down the roof), so the rust reads.
bm = bmesh.new()
bm.from_mesh(roof.data)
uvl = bm.loops.layers.uv[0] if len(bm.loops.layers.uv) else bm.loops.layers.uv.new("UVMap")
for f in bm.faces:
    n = f.normal
    t = n.cross(Vector((0, 1, 0)))
    if t.length < 0.2:
        t = Vector((1, 0, 0))
    t.normalize()
    for l in f.loops:
        l[uvl].uv = (l.vert.co.dot(t) / 2.0, l.vert.co.y / 2.0)   # image x (the corrugations) runs down the slope
bm.to_mesh(roof.data)
bm.free()

HOLES = [(-1.9, 4.6, 1.35), (2.5, -3.6, 1.2), (-4.6, -5.2, 1.0), (1.3, 6.3, 0.7), (4.7, 2.4, 0.75), (-2.8, -1.2, 0.6),
         (-4.9, 1.8, 0.7), (2.9, 1.0, 0.5), (-0.9, -6.4, 0.55), (7.4, -1.5, 0.9), (9.0, 2.6, 0.6)]   # last two: lean-to
cut = Mesh("cutters")
cut.mi("roof_rust")
for (hx, hy, hr) in HOLES:
    n = 11
    ring = []
    for i in range(n):
        a = 2 * math.pi * i / n
        r = hr * float(rng.uniform(0.55, 1.15))
        ring.append((hx + r * math.cos(a), hy + 1.3 * r * math.sin(a)))
    lo = [cut.bm.verts.new((x, y, 2.0)) for x, y in ring]
    hi = [cut.bm.verts.new((x, y, 11.0)) for x, y in ring]
    cut.bm.faces.new(lo[::-1]); cut.bm.faces.new(hi)
    for i in range(n):
        cut.bm.faces.new((lo[i], lo[(i + 1) % n], hi[(i + 1) % n], hi[i]))
cutter = cut.finish()
mod = roof.modifiers.new("holes", 'BOOLEAN')
mod.operation, mod.solver, mod.object = 'DIFFERENCE', 'EXACT', cutter
bpy.context.view_layer.objects.active = roof
bpy.ops.object.modifier_apply(modifier="holes")
bpy.data.objects.remove(cutter, do_unlink=True)

# missing boards: ragged slots through the -X side wall and the lean-to's outer wall, and battens torn off
def is_wall(c, mi):
    name = barn.material_slots[mi].material.name
    return name in ("barn_red_worn", "porch_wood") and c.z < 4.5 and (c.x < -5.2 or c.x > 9.9)


walls = barn.copy()
walls.data = barn.data.copy()
walls.name = "walls"
bpy.context.scene.collection.objects.link(walls)
for ob, keep in ((barn, False), (walls, True)):
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    gone = [f for f in bm.faces if is_wall(f.calc_center_median(), f.material_index) != keep]
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    bm.to_mesh(ob.data)
    bm.free()
bm = bmesh.new()
bm.from_mesh(walls.data)
seen, torn = set(), []
for f in bm.faces:
    if f in seen:
        continue
    part, stack = set(), [f]
    while stack:
        g = stack.pop()
        if g in part:
            continue
        part.add(g)
        for e in g.edges:
            stack.extend(e.link_faces)
    seen |= part
    vs = {v for g in part for v in g.verts}
    ys = [v.co.y for v in vs]
    if 0.05 < max(ys) - min(ys) < 0.1 and rng.random() < 0.3:          # a batten
        torn.extend(part)
bmesh.ops.delete(bm, geom=list(set(torn)), context='FACES')
bm.to_mesh(walls.data)
bm.free()
slots = Mesh("slots")
slots.mi("barn_red_worn")
for side_x, ys in ((-5.5, (-6.6, -3.4, -0.6, 0.4, 3.3, 6.4, 7.2)), (10.1, (-5.6, -3.9, -0.7, 1.0, 2.9))):
    for y in ys:
        w = float(rng.uniform(0.16, 0.34))
        z0, z1 = float(rng.uniform(0.25, 0.9)), float(rng.uniform(1.5, 3.0 if side_x < 0 else 2.4))
        jag = [float(rng.uniform(-0.12, 0.12)) for _ in range(2)]
        prof = [(y - w / 2, z0 + jag[0]), (y + w / 2, z0 - jag[0]), (y + w / 2, z1 + jag[1]), (y - w / 2, z1 - jag[1])]
        lo = [slots.bm.verts.new((side_x - 0.4, py, pz)) for py, pz in prof]
        hi = [slots.bm.verts.new((side_x + 0.4, py, pz)) for py, pz in prof]
        slots.bm.faces.new(lo[::-1]); slots.bm.faces.new(hi)
        for i in range(4):
            slots.bm.faces.new((lo[i], lo[(i + 1) % 4], hi[(i + 1) % 4], hi[i]))
slot_ob = slots.finish()
mod = walls.modifiers.new("slots", 'BOOLEAN')
mod.operation, mod.solver, mod.object = 'DIFFERENCE', 'EXACT', slot_ob
bpy.context.view_layer.objects.active = walls
bpy.ops.object.modifier_apply(modifier="slots")
bpy.data.objects.remove(slot_ob, do_unlink=True)

# the left sliding door has jumped its track: dropped at one end and leaning out from the wall
bm = bmesh.new()
bm.from_mesh(barn.data)
door = {v for f in bm.faces if -4.55 < f.calc_center_median().x < -2.15 and -8.35 < f.calc_center_median().y < -7.95
        and f.calc_center_median().z < 4.1 for v in f.verts}
piv = Vector((-2.25, -8.1, 0.0))
bmesh.ops.transform(bm, verts=list(door), matrix=Matrix.Translation(piv + Vector((0, -0.32, 0))) @
                    Matrix.Rotation(math.radians(-11), 4, 'Y') @ Matrix.Rotation(math.radians(-9), 4, 'X') @ Matrix.Translation(-piv))
bm.to_mesh(barn.data)
bm.free()

# purlins showing through the holes, torn sheet edges curling up, and what fell in on the aisle floor
hw, knee, ridge, WALL = 5.5, (3.9, 7.6), 9.0, 4.6


def roof_z(x):
    ax = abs(x)
    if ax <= knee[0]:
        return ridge + (knee[1] - ridge) * ax / knee[0]
    return knee[1] + (WALL - knee[1]) * (ax - knee[0]) / (hw - knee[0])


d = Mesh("damage")
for (hx, hy, hr) in HOLES:
    if abs(hx) > 5.5:
        continue                                   # lean-to holes: no purlin model there
    for px in (hx - hr * 0.45, hx + hr * 0.4):
        z = roof_z(px) - 0.09
        d.box("boards_grey", (px, hy, z), (0.09, hr * 2.6 + 0.6, 0.14))
    sx = 1 if hx >= 0 else -1
    ex = hx - sx * hr * 0.7
    z0 = roof_z(ex) + 0.07
    d.box("roof_rust", (ex, hy + hr * 0.2, z0 + 0.1), (0.5, 0.75, 0.012), ry=sx * 0.55, rz=0.2)   # a curled flap of sheet
for (fx, fy) in ((-1.6, 4.3), (1.4, -3.9)):                                                    # fallen pieces in the aisle
    d.box("roof_rust", (fx, fy, 0.23), (1.1, 0.7, 0.012), rz=0.5, ry=0.08)
    for i in range(3):
        a = Vector((fx + float(rng.uniform(-0.8, 0.8)), fy + float(rng.uniform(-0.6, 0.6)), 0.24 + 0.02 * i))
        dv = Vector((math.cos(float(rng.uniform(0, 3.1))), math.sin(float(rng.uniform(0, 3.1))), 0)) * 0.9
        d.beam("boards_grey", a - dv / 2, a + dv / 2, 0.12, 0.03)
dmg = d.finish()

for o in (roof, walls, dmg):
    o.select_set(True)
barn.select_set(True)
bpy.context.view_layer.objects.active = barn
bpy.ops.object.join()
barn.name = "BarnRundown"
barn.data.name = "BarnRundown"
# the imported FBX carries the axis change as object rotation; put it back so the export matches Barn.fbx
export(barn, "BarnRundown")
clear()

# ------------------------------------------------------------------ material specs
mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {x["name"]: x for x in mj["materials"]}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update(kw)
    M[name] = spec


mat("fence_worn", base="Textures/fence_worn_diff.jpg", normal="Textures/boards_grey_nor.jpg", smoothness=0.12, instancing=True)
mat("house_siding_worn", base="Textures/siding_worn_diff.jpg", normal="Textures/boards_grey_nor.jpg", smoothness=0.12)
mat("trim_worn", base="Textures/trim_worn_diff.jpg", normal="Textures/boards_grey_nor.jpg", smoothness=0.12)
mat("barn_red_worn", base="Textures/barn_red_worn_diff.jpg", normal="Textures/planks_white_nor.jpg", smoothness=0.08)
mat("roof_rust", base="Textures/roof_rust_diff.jpg", normal="Textures/corrugated_iron_nor.jpg", smoothness=0.16, metallic=0.1)
mat("roof_slate_worn", base="Textures/roof_slate_worn_diff.jpg", normal="Textures/roof_slates_nor.jpg", smoothness=0.08)
mat("shutter_worn", base="Textures/shutter_worn_diff.jpg", normal="Textures/shutter_worn_nor.jpg", smoothness=0.15)
mat("rust", base="Textures/rust_diff.jpg", normal="Textures/rust_nor.jpg", smoothness=0.18, metallic=0.25)
mat("pump_rust", base="Textures/rust_diff.jpg", normal="Textures/rust_nor.jpg", color=[0.78, 0.7, 0.66], smoothness=0.22, metallic=0.3)
mat("trough_rust", base="Textures/roof_rust_diff.jpg", normal="Textures/corrugated_iron_nor.jpg", smoothness=0.25, metallic=0.3)
mat("boards_grey", base="Textures/boards_grey_diff.jpg", normal="Textures/boards_grey_nor.jpg", smoothness=0.1, instancing=True)
mat("glass_dirty", color=[0.11, 0.115, 0.1], smoothness=0.3)
mat("rubber_old", color=[0.035, 0.035, 0.038], smoothness=0.1)
mat("mud_wet", base="Textures/terrain_path_diff.jpg", color=[0.42, 0.36, 0.3], smoothness=0.72)
mat("weeds_dry", base="Textures/ground_tuft_atlas.png", color=[0.86, 0.78, 0.5], smoothness=0.0, cull="off", alphaClip=0.3, instancing=True)
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)
print("RESULT materials", len(mj["materials"]))
