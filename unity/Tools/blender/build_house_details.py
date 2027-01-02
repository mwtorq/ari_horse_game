"""Wallpaper, rag rugs and the bed's patchwork quilt for the ranch house (B2276).

Build 3766's rooms were bare painted walls, rugs that read as floor tile, and a bed with one white sheet.
Run after build_house_props.py and build_house_lived_in.py, before build_house.py:
  python3.11 -I build_house_details.py -- <unity_art_dir> <unity_data_dir> [<a still of a mare and foal, foal-pair.png>]
Pictures (House/Textures), all drawn here: house_paper_diff.jpg (stripes and small sprigs, pale, tinted by the material),
rag_rug_diff.jpg (woven rag strips, 1.2 m a tile, the strips along the picture's rows), quilt_diff.jpg (patchwork), beadboard_diff.jpg (white boards).
Model: H_GothicBed_01.fbx gets a quilt laid over its bedding. The tall picture frame held its maker's gray sample card; with a still of the game it gets
an old brown photograph of a mare and foal in a cream mat. Safe to run twice.
"""
import bpy, bmesh, json, math, os, sys
import numpy as np
from mathutils import Matrix, Vector
from mathutils.bvhtree import BVHTree
from PIL import Image, ImageDraw, ImageFilter

ARGS = sys.argv[sys.argv.index("--") + 1:]
ART, DATA = ARGS[:2]
TEX = os.path.join(ART, "House", "Textures")
MODELS = os.path.join(ART, "Models")
rng = np.random.default_rng(21)


def noise(n, cells, seed):
    """Smooth noise that tiles, around 0."""
    r = np.random.default_rng(seed)
    c = r.normal(0, 1, (cells[1], cells[0]))
    c = np.pad(c, ((2, 2), (2, 2)), "wrap")
    big = Image.fromarray(c.astype(np.float32)).resize((round(n * c.shape[1] / cells[0]), round(n * c.shape[0] / cells[1])), Image.BICUBIC)
    a = np.asarray(big)
    y, x = round(2 * n / cells[1]), round(2 * n / cells[0])
    return a[y:y + n, x:x + n]


def save(name, a):
    Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).save(os.path.join(TEX, name), quality=90)
    print("RESULT picture", name, [round(float(x)) for x in np.clip(a, 0, 255).mean((0, 1))])


# ------------------------------------------------------------------ wallpaper: 0.64 m a tile
N = 1024
K = 3
ink = Image.new("L", (N * K, N * K), 0)
d = ImageDraw.Draw(ink)
def leaf(x, y, a, l, w, v):
    c, s = math.cos(a), math.sin(a)
    pts = [(t * l, w * math.sin(math.pi * t ** 0.8) * sg) for sg, ts in ((1, np.linspace(0, 1, 9)), (-1, np.linspace(1, 0, 9))) for t in ts]
    for ox in (-N, 0, N):
        for oy in (-N, 0, N):
            d.polygon([((x + ox + p * c - q * s) * K, (y + oy + p * s + q * c) * K) for p, q in pts], fill=v)
def stem(x, y, a, l, bend):
    p = [(x + math.cos(a) * t * l - math.sin(a) * bend * t * t * l, y + math.sin(a) * t * l + math.cos(a) * bend * t * t * l) for t in np.linspace(0, 1, 10)]
    for ox in (-N, 0, N):
        for oy in (-N, 0, N):
            d.line([((u + ox) * K, (v + oy) * K) for u, v in p], fill=150, width=int(2.2 * K))
    return p
COLS, ROWS = 4, 4
for i in range(COLS):
    for j in range(ROWS):
        x, y = (i + 0.5) * N / COLS, (j + 0.5 + 0.5 * (i % 2)) * N / ROWS
        up = -math.pi / 2
        for a, l, b in ((up, 62, 0.25 if (i + j) % 2 else -0.25), (up + 0.7, 40, 0.3), (up - 0.7, 40, -0.3)):
            p = stem(x, y + 34, a, l, b)
            for k in (4, 7):
                for sg in (-1, 1):
                    leaf(*p[k], a + sg * 0.9, 17, 4.2, 135)
            fx, fy = p[-1]
            for q in range(5):
                leaf(fx, fy, q * 2 * math.pi / 5 + i, 12, 5, 190)
            leaf(fx - 2, fy, 0, 4, 2.5, 60)
ink = np.asarray(ink.resize((N, N), Image.LANCZOS), float) / 255
xx = (np.arange(N) + 0.5) / N
stripe = np.zeros(N)
for i in range(COLS):                                                     # between the sprigs a pair of fine lines and a faint band
    u = (xx * COLS - i) % COLS
    stripe += 0.16 * np.exp(-((np.minimum(u, COLS - u) - 0.06) / 0.012) ** 2) + 0.05 * (np.minimum(u, COLS - u) < 0.045)
fiber = noise(N, (256, 90), 1) * 1.3 + noise(N, (90, 256), 2) * 1.0 + noise(N, (5, 4), 3) * 2.0
paper = 222 - 62 * np.clip(ink, 0, 1) * 0.62 - 95 * stripe[None] * 0.5 + fiber
paper = paper[..., None] * np.array([1.0, 0.99, 0.965]) + ink[..., None] * np.array([3.0, 1.0, -7.0])
save("house_paper_diff.jpg", paper)

# ------------------------------------------------------------------ rag rug: 1.2 m a tile, strips 11 mm deep
strips = 108
rag = np.array([(118, 92, 76), (158, 132, 104), (92, 104, 116), (176, 160, 134), (132, 74, 62), (104, 112, 92), (146, 118, 98), (84, 74, 72)], float)
order, last = [], -1
while len(order) < strips:                                                 # each rag runs a few rows, then the next is tied on
    k = int(rng.choice(8, p=[.17, .17, .13, .16, .09, .09, .13, .06]))
    if k != last:
        order += [k] * int(rng.integers(1, 5)); last = k
order = np.array(order[:strips])
yy = (np.arange(N) + 0.5) / N * strips
warp = noise(N, (26, 54), 5) * 0.28
pos = (yy[:, None] + warp) % strips
row = pos.astype(int) % strips
v = pos - np.floor(pos)
c = rag[order[row]]
puff = 0.62 + 0.42 * np.sin(np.pi * np.clip(v, 0, 1)) ** 0.6                # each strip is round
wx = (np.arange(N) + 0.5) / N * 72
weave = 0.9 + 0.14 * np.abs(np.sin(np.pi * (wx[None] + 0.5 * (row % 2))))   # warp threads pull it in every 17 mm
fold = 1 + 0.07 * noise(N, (190, 108), 6) + 0.05 * noise(N, (60, 108), 7)
save("rag_rug_diff.jpg", c * (puff * weave * fold)[..., None])

# ------------------------------------------------------------------ quilt: 1.5 m a tile, nine-patch and plain squares of 25 cm
P = 6
cloths = np.array([(122, 44, 42), (58, 76, 104), (196, 176, 140), (88, 104, 82), (150, 98, 66), (214, 200, 172), (92, 108, 134), (140, 66, 60)], float)
q = np.zeros((N, N, 3))
S = N / P
yy, xx = np.mgrid[0:N, 0:N] + 0.5
height = np.ones((N, N))
for i in range(P):
    for j in range(P):
        x0, y0 = int(round(i * S)), int(round(j * S)); x1, y1 = int(round((i + 1) * S)), int(round((j + 1) * S))
        u, w = (xx[y0:y1, x0:x1] - i * S) / S, (yy[y0:y1, x0:x1] - j * S) / S
        if (i + j) % 2:                                                    # a nine-patch: one print and cream
            a, b = cloths[[0, 1, 3, 4, 6, 7][(i * 2 + j * 3) % 6]], cloths[5]
            cell = ((u * 3).astype(int) + (w * 3).astype(int)) % 2
            col = np.where(cell[..., None] == 0, a, b)
            dots = (np.sin(u * 3 * 14) * np.sin(w * 3 * 14) > 0.72) & (cell == 0)
            col = np.where(dots[..., None], col * 0.55 + cloths[5] * 0.45, col)
            seam = np.minimum(np.abs(u * 3 - np.round(u * 3)), np.abs(w * 3 - np.round(w * 3))) / 3
        else:
            col = np.broadcast_to(cloths[2], u.shape + (3,)) * 1.03
            seam = np.minimum(np.minimum(u, 1 - u), np.minimum(w, 1 - w))
        q[y0:y1, x0:x1] = col
        quilted = np.minimum(np.abs(((u + w) * 4) % 1 - 0.5), np.abs(((u - w) * 4) % 1 - 0.5)) / 8        # stitched in diamonds
        height[y0:y1, x0:x1] = np.minimum(1, 0.74 + 3.2 * np.sqrt(np.minimum(seam * 3, quilted * 2.2)))
thread = 1 + 0.030 * noise(N, (512, 256), 8) + 0.025 * noise(N, (200, 512), 9) + 0.03 * noise(N, (7, 7), 10)
save("quilt_diff.jpg", q * (height * thread)[..., None])

# ------------------------------------------------------------------ painted beadboard: 1 m a tile, boards 8 cm wide with a bead between
u = (np.arange(N) + 0.5) / N * 12
f = np.minimum(u % 1, 1 - u % 1) * 1000 / 12                               # mm from the joint
prof = 1 - 0.34 * np.exp(-(f / 1.3) ** 2) - 0.20 * np.exp(-((f - 7) / 1.1) ** 2) + 0.03 * np.exp(-((f - 3.6) / 1.8) ** 2)
tone = np.random.default_rng(4).normal(0, 0.006, 12)[np.floor(u).astype(int) % 12]
brush = 0.007 * noise(N, (300, 10), 11) + 0.006 * noise(N, (14, 5), 12)
save("beadboard_diff.jpg", 226 * (prof[None] + tone[None] + brush)[..., None] * np.array([1.0, 0.99, 0.965]))

# ------------------------------------------------------------------ the tall frame's photograph (the frame shows u 0.165 to 0.835)
if len(ARGS) > 2:
    im = Image.open(ARGS[2]).convert("L")
    W, H = im.size
    w, h = 400, 600                                                        # the mat's opening
    c = im.crop((int(W * 0.395), int(H * 0.02), int(W * 0.395) + int(H * 0.74 * w / h), int(H * 0.76))).resize((w, h), Image.LANCZOS).filter(ImageFilter.GaussianBlur(0.9))
    a = np.asarray(c, float) / 255
    a = np.clip((a - 0.12) / 0.72, 0, 1) ** 1.1
    yy, xx = np.mgrid[0:h, 0:w]
    a *= 1 - 0.30 * ((xx / w - 0.5) ** 2 + (yy / h - 0.5) ** 2) * 2
    a += np.random.default_rng(6).normal(0, 0.022, a.shape)
    photo = np.array([44, 34, 26]) + np.clip(a, 0, 1)[..., None] * (np.array([222, 206, 176]) - np.array([44, 34, 26]))
    sheet = np.ones((N, N, 3)) * np.array([214, 205, 184]) + noise(N, (240, 240), 13)[..., None] * 1.4
    x0, y0 = (N - w) // 2, (N - h) // 2 - 14
    sheet[y0 - 5:y0 + h + 5, x0 - 5:x0 + w + 5] = (176, 166, 146)            # the mat's cut edge
    sheet[y0:y0 + h, x0:x0 + w] = photo
    save("hanging_picture_frame_01_2_diff.jpg", sheet)

# ------------------------------------------------------------------ materials
mp = os.path.join(ART, "House", "props_materials.json")
specs = {m["name"]: m for m in json.load(open(mp))["materials"]}
specs["hp_quilt"] = {"metallicGloss": "", "occlusion": "", "metallic": 0.0, "cull": "off", "alphaClip": 0.0, "instancing": False, "alpha": 1.0,
                     "name": "hp_quilt", "base": "House/Textures/quilt_diff.jpg", "normal": "", "color": [0.92, 0.9, 0.86], "smoothness": 0.03}
with open(mp, "w") as f:
    json.dump({"materials": list(specs.values())}, f, indent=1)

# ------------------------------------------------------------------ the quilt on the bed
bpy.ops.wm.read_factory_settings(use_empty=True)
path = os.path.join(MODELS, "H_GothicBed_01.fbx")
bpy.ops.import_scene.fbx(filepath=path)
obs = [o for o in bpy.data.objects if o.type == 'MESH']
for o in obs:
    o.data.transform(o.matrix_world); o.parent = None; o.matrix_world = Matrix.Identity(4)
for o in [o for o in obs if any(m and m.name.startswith("hp_quilt") for m in o.data.materials)]:      # run before: take the old quilt's faces off
    k = [m.name.split(".")[0] for m in o.data.materials].index("hp_quilt")
    bm = bmesh.new(); bm.from_mesh(o.data)
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.material_index == k], context='FACES')
    bm.to_mesh(o.data); bm.free()
    o.data.materials.pop(index=k)
bm = bmesh.new()
for o in obs:
    bm.from_mesh(o.data)
lo = [min(v.co[i] for v in bm.verts) for i in range(3)]; hi = [max(v.co[i] for v in bm.verts) for i in range(3)]
print("bed", [round(x, 2) for x in lo], [round(x, 2) for x in hi])
tree = BVHTree.FromBMesh(bm)
bm.free()
LIFT = 0.014
def top_at(x, y):
    h = tree.ray_cast(Vector((x, y, 0.75)), Vector((0, 0, -1)))
    return h[0].z + LIFT if h[0] is not None else 0.44
def side_at(y, z, sg):
    h = tree.ray_cast(Vector((sg * 2, y, z)), Vector((-sg, 0, 0)))
    return abs(h[0].x) + LIFT if h[0] is not None else 0.72
ys = np.linspace(-0.92, 0.5, 30)
TOPX = np.linspace(-0.6, 0.6, 19)
SZ = [0.40, 0.35, 0.30, 0.25, 0.205]
rows = []
for y in ys:
    r = [(-side_at(y, z, -1), z) for z in reversed(SZ)] + [(x, top_at(x, y)) for x in TOPX] + [(side_at(y, z, 1), z) for z in SZ]
    rows.append(r)
g = np.array(rows)                                                        # rows, points, (x, z)
for _ in range(3):                                                        # thick cloth bridges small folds: never below what is under it
    m = g.copy()
    m[1:-1, 1:-1] = (g[1:-1, 1:-1] * 2 + g[:-2, 1:-1] + g[2:, 1:-1] + g[1:-1, :-2] + g[1:-1, 2:]) / 6
    nt = len(SZ)
    g[:, nt:-nt, 1] = np.maximum(g[:, nt:-nt, 1], m[:, nt:-nt, 1])
    g[:, :nt, 0] = np.minimum(g[:, :nt, 0], m[:, :nt, 0]); g[:, -nt:, 0] = np.maximum(g[:, -nt:, 0], m[:, -nt:, 0])
hem = 0.012 * np.sin(ys * 23) + 0.008 * np.sin(ys * 41 + 1)               # the hanging edge waves a little
g[:, 0, 0] -= np.abs(hem); g[:, -1, 0] += np.abs(hem[::-1])
bm = bmesh.new()
uv = bm.loops.layers.uv.new("UVMap")
arc = np.concatenate([np.zeros((len(ys), 1)), np.cumsum(np.hypot(*np.moveaxis(np.diff(g, axis=1), 2, 0)), 1)], 1)
arc -= arc[:, arc.shape[1] // 2][:, None]
pts, flat = [], {}
# the two ends turn down to the sheet, so the quilt has a thick edge
for k, (y, drop) in enumerate([(ys[0] - 0.004, LIFT)] + [(y, 0.0) for y in ys] + [(ys[-1] + 0.012, LIFT)]):
    r = min(max(k - 1, 0), len(ys) - 1)
    line = []
    for j in range(g.shape[1]):
        x, z = g[r, j]
        side = j < len(SZ) or j >= g.shape[1] - len(SZ)
        v = bm.verts.new((x - (math.copysign(drop, x) if side else 0), y, z - (0 if side else drop)))
        flat[v] = ((arc[r, j] + 0.75) / 1.5, (y + 0.92) / 1.5)
        line.append(v)
    pts.append(line)
for a, b in zip(pts[:-1], pts[1:]):
    for j in range(len(a) - 1):
        f = bm.faces.new((a[j], a[j + 1], b[j + 1], b[j]))
        f.smooth = True
        for l in f.loops:
            l[uv].uv = flat[l.vert]
me = bpy.data.meshes.new("quilt")
bm.to_mesh(me); bm.free()
me.materials.append(bpy.data.materials.get("hp_quilt") or bpy.data.materials.new("hp_quilt"))
quilt = bpy.data.objects.new("quilt", me)
bpy.context.scene.collection.objects.link(quilt)
bpy.ops.object.select_all(action='DESELECT')
for o in obs + [quilt]:
    o.data.uv_layers.active.name = "UVMap"
    o.select_set(True)
ob = obs[0]
bpy.context.view_layer.objects.active = ob
bpy.ops.object.join()
ob.name = ob.data.name = "H_GothicBed_01"
for m in ob.data.materials:
    m.name = m.name.split(".")[0]
bpy.ops.export_scene.fbx(filepath=path, use_selection=True, object_types={'MESH'}, apply_scale_options='FBX_SCALE_ALL', axis_forward='-Z', axis_up='Y',
                         mesh_smooth_type='FACE', use_mesh_modifiers=True, add_leaf_bones=False, bake_anim=False, path_mode='STRIP')
print("RESULT bed", len(ob.data.polygons), [m.name for m in ob.data.materials])
