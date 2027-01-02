"""The ranch house's own small things (B2505): books that fill the living room shelves, coats and a hat on the hall's hooks, a green coat and
a lead rope in the mudroom, worn leather boots under the bench, a board with bread, a jug of spoons and a dish towel in the kitchen.

Run after build_house_props.py, before build_house.py, from unity/:
  python3 Tools/blender/build_house_things.py -- Assets/Ranch/Art Assets/Ranch/Data
Models: H_shelf_books, H_hall_coats, H_mud_coat, H_lead_rope, H_work_boots, H_bread_board, H_spoon_jug, H_dish_towel. Pictures (House/Textures):
house_books_diff.jpg (bindings drawn by Tools/world/make_books.py), house_leather_diff.jpg and rope_lead_diff.jpg (the game's own, from World),
coat_cloth_diff.jpg (canvas and wool, drawn here), rug_fringe.png, and the family photograph for the standing frame (from the tall frame's).
"""
import bpy, bmesh, json, math, os, random, sys
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image, ImageDraw, ImageFont

argv = sys.argv[sys.argv.index("--") + 1:]
ART, DATA = os.path.abspath(argv[0]), os.path.abspath(argv[1])
HERE = os.path.dirname(os.path.abspath(__file__))
WORLD = os.path.join(HERE, "..", "world")
TOWN = os.path.join(HERE, "../../Assets/World/Art/Textures/Town")
TEX, MODELS = os.path.join(ART, "House", "Textures"), os.path.join(ART, "Models")
T = lambda n: os.path.join(TEX, n)
sys.path.insert(0, WORLD)
import make_books
sys.argv = ["build_town_art.py", "--", "/tmp", "/tmp", "/tmp"]                            # its Mesh and tubes, without building the town
src = open(os.path.join(WORLD, "build_town_art.py")).read()
town = {"__name__": "town", "__file__": os.path.join(WORLD, "build_town_art.py")}
exec(compile(src[:src.rindex("\nmain()")], "build_town_art.py", "exec"), town)
import vineyard_art
sys.path.insert(0, HERE)
from hanging_coat import hung_coat
Mesh, _tube = town["Mesh"], town["_tube"]
bpy.ops.wm.read_factory_settings(use_empty=True)

# ------------------------------------------------------------------ pictures
# Books: 2 rows of 16 bindings, each 64 x 256 px; the last one is page edges.
rng = np.random.default_rng(2505)
W, H, COLS = 64, 256, 16
sheet = np.zeros((2 * H, COLS * W, 3), np.float32)
GAME = os.path.join(HERE, "../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf")          # the one game font (B700)
TITLES = ("HORSES OF THE WEST", "THE GARDEN YEAR", "A PRAIRIE HOME", "FARM & FIELD", "THE RED BARN", "WILD RIVERS", "POEMS", "THE LONG TRAIL", "BIRDS OF THE PLAINS", "HOME BAKING",
          "THE BLUE MARE", "STORM COUNTRY", "HYMNS", "THE QUIET HILLS", "ATLAS", "WINTER WHEAT", "THE OLD ORCHARD", "ROPES & KNOTS", "A GIRL AND HER PONY", "THE STARS ABOVE", "SADDLE & BRIDLE",
          "LETTERS HOME", "THE COPPER KETTLE", "TREES", "MY ANTELOPE SUMMER", "THE FERRYMAN", "CARE OF THE HORSE", "LANTERN LIGHT", "DUSTY ROADS", "THE MILLER'S TALE", "QUILTS")
make_books.marks = lambda rng, w, h: np.zeros((h, w), bool)                                # its noise for lettering reads as a bar code up close: real titles go on below
for i in range(2 * COLS):
    r, c = divmod(i, COLS)
    if i == 2 * COLS - 1:
        sheet[r * H:, c * W:] = np.array([224, 212, 184]) * (0.78 + 0.34 * np.repeat(rng.random((1, W)), H, 0) * 1.0)[..., None]
        continue
    kind = ("leather", "cloth", "cloth", "paper")[rng.integers(0, 4)]
    pal = make_books.LEATHER if kind == "leather" else make_books.CLOTH
    col = np.float32(pal[rng.integers(0, len(pal))])
    if kind != "leather":
        col = col * 0.62 + col.mean() * 0.2
    small = make_books.spine(rng, 26 if kind != "leather" else 32, 200, kind, col)
    bind = Image.fromarray(np.clip(small, 0, 255).astype(np.uint8)).resize((W, H), Image.LANCZOS)
    pasted = small[40:120].mean() > 150
    size = 30
    while True:                                                                            # the title runs down the back, as large as fits
        fo = ImageFont.truetype(GAME, size)
        box = fo.getbbox(TITLES[i % len(TITLES)])
        if box[2] - box[0] < (84 if kind != "leather" else 100) or size < 11:
            break
        size -= 1
    word = Image.new("L", (box[2] - box[0] + 4, box[3] - box[1] + 4), 0)
    ImageDraw.Draw(word).text((2 - box[0], 2 - box[1]), TITLES[i % len(TITLES)], font=fo, fill=215)
    word = word.rotate(-90, expand=True)
    at = ((W - word.width) // 2, (104 if kind != "leather" else 132) - word.height // 2)
    bind.paste(Image.new("RGB", word.size, (52, 38, 28) if pasted or (kind != "leather" and np.mean(col) > 96) else (216, 180, 104)), at, word)
    sheet[r * H:(r + 1) * H, c * W:(c + 1) * W] = np.asarray(bind, np.float32)
Image.fromarray(np.clip(sheet * 0.82, 0, 255).astype(np.uint8)).save(T("house_books_diff.jpg"), quality=90)
Image.open(os.path.join(TOWN, "town_leather_diff.jpg")).convert("RGB").resize((512, 512), Image.LANCZOS).save(T("house_leather_diff.jpg"), quality=90)
Image.open(os.path.join(TOWN, "town_leather_nor.png")).convert("RGB").resize((512, 512), Image.LANCZOS).save(T("house_leather_nor.jpg"), quality=92)
Image.open(os.path.join(TOWN, "rope_diff.jpg")).convert("RGB").save(T("rope_lead_diff.jpg"), quality=90)
n = 256                                                                                   # waxed cloth: a fine twill, wear along its creases
yy, xx = np.mgrid[0:n, 0:n]
fx, fy = np.meshgrid(np.fft.fftfreq(n) * n, np.fft.fftfreq(n) * n)
soft = lambda k: (lambda v: v / v.std())(np.fft.ifft2(np.fft.fft2(rng.standard_normal((n, n))) * np.exp(-(fx ** 2 + fy ** 2) / (2 * k * k))).real)
twill = np.sin((xx + yy) * 2 * math.pi * 32 / n) * 7
Image.fromarray(np.clip(196 + twill + 9 * soft(5) + 5 * soft(40), 0, 255).astype(np.uint8)).convert("RGB").save(T("coat_cloth_diff.jpg"), quality=90)
im = Image.new("RGBA", (1024, 256), (196, 180, 148, 0))                                     # a rug's fringe: 0.25 m of knotted warp ends, knots at the foot
d = ImageDraw.Draw(im)
fr = random.Random(5)
for k in range(16):
    x = (k + 0.5) * 64
    d.rectangle([x - 18, 226, x + 18, 256], fill=(170, 154, 124, 255))
    d.ellipse([x - 15, 196, x + 15, 234], fill=(206, 190, 158, 255))
    for q in range(9):
        a, b = x + (q - 4) * 2.4, x + (q - 4) * 4.6 + fr.uniform(-5, 5)
        t = fr.randint(6, 60)
        v = fr.randint(-26, 14)
        d.line([(a, 204), ((a + b) / 2 + fr.uniform(-3, 3), 120), (b, t)], fill=(200 + v, 184 + v, 152 + v, 255), width=5)
im.resize((512, 128), Image.LANCZOS).save(T("rug_fringe.png"))
ph = np.asarray(Image.open(T("hanging_picture_frame_01_2_diff.jpg")).convert("RGB"))        # the mare and foal
k_ = ph.shape[0] / 1024
cv = np.zeros((256, 256, 3), np.uint8) + np.uint8([206, 196, 174])                          # in place of its city canal with parked cars
cv[:, 42:214] = np.asarray(Image.fromarray(ph[int(200 * k_):int(796 * k_), int(314 * k_):int(710 * k_)]).resize((172, 256), Image.LANCZOS))
Image.fromarray(cv).save(T("standing_photo_diff.jpg"), quality=92)

# ------------------------------------------------------------------ materials
mp = os.path.join(ART, "House", "props_materials.json")
specs = {m["name"]: m for m in json.load(open(mp))["materials"]}


def spec(name, base, smooth, color=(1.0, 1.0, 1.0), normal="", **more):
    m = {"name": name, "base": "House/Textures/" + base if base else "", "normal": "House/Textures/" + normal if normal else "", "metallicGloss": "", "occlusion": "",
         "color": list(color), "smoothness": smooth, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False, "alpha": 1.0}
    m.update(more)
    specs[name] = m


spec("hp_books", "house_books_diff.jpg", 0.2)
spec("hp_coat_tan", "coat_cloth_diff.jpg", 0.12, (0.52, 0.40, 0.25))
spec("hp_coat_green", "coat_cloth_diff.jpg", 0.16, (0.24, 0.27, 0.17))
spec("hp_lining", "coat_cloth_diff.jpg", 0.2, (0.20, 0.14, 0.10))
spec("hp_boot_leather", "house_leather_diff.jpg", 0.24, (0.30, 0.175, 0.095), "house_leather_nor.jpg")
spec("hp_boot_dark", "house_leather_diff.jpg", 0.28, (0.15, 0.12, 0.10), "house_leather_nor.jpg")
spec("hp_sole", "", 0.06, (0.05, 0.045, 0.04))
spec("hp_lace", "", 0.05, (0.42, 0.33, 0.20))
spec("hp_button", "", 0.35, (0.10, 0.08, 0.06))
spec("hp_rope", "rope_lead_diff.jpg", 0.05, (0.62, 0.74, 0.86))
spec("hp_snap", "", 0.6, (0.72, 0.60, 0.36), metallic=0.9)
spec("hp_towel", "fabric_pattern_05_diff.jpg", 0.02, (0.97, 0.97, 0.97), cull="off")
for a, c in (("hp_side_table_01_0", (0.52, 0.42, 0.36)), ("hp_dining_table_0", (0.72, 0.60, 0.52))):        # raw orange pine read as plastic
    specs[a]["color"] = list(c)
art = next(m for m in specs.values() if m["name"].startswith("hp_standing_picture_frame_01_") and ("_2_diff" in m["base"] or "standing_photo" in m["base"]))
art.update(base="House/Textures/standing_photo_diff.jpg", normal="", smoothness=0.45)


def save_specs():
    with open(mp, "w") as f:
        json.dump({"materials": list(specs.values())}, f, indent=1)


# ------------------------------------------------------------------ models
sp = os.path.join(DATA, "house_props.json")
sizes = {i["model"]: i["size"] for i in json.load(open(sp))["items"]}


def bring(name):
    old = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"))
    ob = next(o for o in bpy.data.objects if o not in old and o.type == 'MESH')
    ob.data.transform(ob.matrix_world)
    ob.parent = None
    ob.matrix_world = Matrix.Identity(4)
    for m in list(ob.data.materials):
        if "." in m.name:
            base = bpy.data.materials.get(m.name.split(".")[0])
            if base:
                ob.data.materials[list(ob.data.materials).index(m)] = base
            else:
                m.name = m.name.split(".")[0]
    return ob


def out(obs, name, swap=None):
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        for k, m in enumerate(o.data.materials):
            to = (swap or {}).get(m.name.split(".")[0])
            if to:
                o.data.materials[k] = bpy.data.materials.get(to) or bpy.data.materials.new(to)
        o.data.uv_layers.active.name = "UVMap"
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    if len(obs) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = ob.data.name = name
    co = np.array([v.co[:] for v in ob.data.vertices])
    sizes[name] = [round(float(x), 3) for x in co.max(0) - co.min(0)]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True, path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(os.path.join(MODELS, name + ".fbx"))   # no face left pointing inward (B2565)
    ob.data.calc_loop_triangles()
    print("RESULT model", name, len(ob.data.loop_triangles), "triangles, size", sizes[name], co.min(0).round(3), co.max(0).round(3), [m.name for m in ob.data.materials])
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o)


rnd = random.Random(2505)
# --- the living room's shelves (the shelf's own space: front toward -y, boards' tops at these heights). The encyclopedias and the clock stay.
m = Mesh("books")


def book(x, z, w, h, dp, yb, tilt=0.0, k=None, flat=False, yaw=0.0):
    """A bound book standing at x with its back toward -y: covers a little taller than the pages, a round back. flat lays it down."""
    k = rnd.randrange(31) if k is None else k
    u0, v0 = (k % 16) / 16, 0.5 if k < 16 else 0.0
    U = lambda a, b: (u0 + (0.03 + 0.94 * a) / 16, v0 + (0.004 + 0.992 * b) * 0.5)
    pg = lambda a, b: (15 / 16 + (0.05 + 0.9 * a) / 16, 0.01 + 0.48 * b)
    M = Matrix.Translation((x, yb, z)) @ (Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Translation((0, 0, w / 2)) @ Matrix.Rotation(math.radians(90), 4, 'Y') @ Matrix.Translation((-0.0, 0, -h / 2)) if flat else Matrix.Rotation(tilt, 4, 'Y'))
    V = lambda a, b, c: m.bm.verts.new(M @ Vector((a, b, c)))
    def quad(ps, uvs, want, smooth=False):
        f = m.bm.faces.new([V(*p) for p in ps])
        f.normal_update()
        n_ = (M.to_3x3() @ Vector(want)).normalized()
        m.faced[f] = n_
        f.smooth = smooth
        m.own_uv[f] = {v: uv for v, uv in zip(list(f.verts), uvs)}
        m._tag({f}, "hp_books")
    hw, c = w / 2, 0.0035
    arc = [(-hw, 0.006), (-hw * 0.72, -0.001), (0.0, -0.005), (hw * 0.72, -0.001), (hw, 0.006)]
    for i in range(4):                                                                     # the back, its binding around it
        (a, ya), (b, yb_) = arc[i], arc[i + 1]
        quad([(a, ya, 0), (b, yb_, 0), (b, yb_, h), (a, ya, h)], [U(i / 4, 0), U((i + 1) / 4, 0), U((i + 1) / 4, 1), U(i / 4, 1)], ((a + b), -0.03, 0), True)
    for s in (-1, 1):                                                                      # covers
        quad([(s * hw, 0.006, 0), (s * hw, dp, 0), (s * hw, dp, h), (s * hw, 0.006, h)], [U(0.46, 0.50), U(0.54, 0.50), U(0.54, 0.56), U(0.46, 0.56)], (s, 0, 0))
        quad([(s * hw, dp, 0), (s * (hw - c), dp, 0), (s * (hw - c), dp, h), (s * hw, dp, h)], [U(0.46, 0.50), U(0.5, 0.50), U(0.5, 0.56), U(0.46, 0.56)], (0, 1, 0))
        quad([(s * hw, 0.004, h), (s * (hw - c), 0.004, h), (s * (hw - c), dp, h), (s * hw, dp, h)], [U(0.46, 0.50), U(0.5, 0.50), U(0.5, 0.56), U(0.46, 0.56)], (0, 0, 1))
    top = h - 0.004
    quad([(-hw + c, 0.002, top), (hw - c, 0.002, top), (hw - c, dp - 0.005, top), (-hw + c, dp - 0.005, top)], [pg(0, 0), pg(1, 0), pg(1, 1), pg(0, 1)], (0, 0, 1))
    if flat:
        quad([(-hw + c, dp - 0.005, 0), (hw - c, dp - 0.005, 0), (hw - c, dp - 0.005, top), (-hw + c, dp - 0.005, top)], [pg(0, 0), pg(1, 0), pg(1, 1), pg(0, 1)], (0, 1, 0))


def row(x0, x1, z, hmax, lean=True):
    """Books from x0 to x1, in short sets of one size, their backs not quite in line; the last one leans on the rest."""
    x = x0
    while x < x1 - 0.06:
        run, h0, w0, d0 = rnd.choice((1, 1, 2, 3, 4)), rnd.uniform(0.66, 1.0) * hmax, rnd.uniform(0.020, 0.048), rnd.uniform(0.135, 0.19)
        k0 = rnd.randrange(31)
        for q in range(run):
            h = h0 * (1 if run > 2 else rnd.uniform(0.95, 1.03))
            w = w0 * rnd.uniform(0.9, 1.1)
            if x + w > x1:
                return x
            book(x + w / 2, z, w, min(h, hmax), d0, -0.10 + rnd.uniform(-0.012, 0.012), k=k0 if run > 2 else None)
            x += w + 0.0012
    if lean and x < x1:
        h = 0.72 * hmax
        book(x + 0.018 + h * math.sin(0.2), z + 0.004, 0.026, h, 0.15, -0.095, tilt=-0.2)
    return x


S1, S2, S3, S4, S5, S6 = 0.115, 0.395, 0.675, 0.962, 1.282, 1.662
row(-0.60, 0.58, S3, 0.235)                                                               # two full shelves
row(-0.60, -0.02, S4, 0.26)
row(0.11, 0.58, S2, 0.24)
row(-0.60, -0.30, S6, 0.29)
for i, (w, h, a) in enumerate(((0.045, 0.27, 0.05), (0.03, 0.25, -0.12), (0.034, 0.22, 0.2))):      # a few lying flat
    book(0.37, S6 + (0, 0.046, 0.077)[i], w, h, 0.19, -0.12, flat=True, yaw=a)
book(-0.42, S1, 0.05, 0.3, 0.22, -0.12, flat=True, yaw=0.1); book(-0.43, S1 + 0.051, 0.04, 0.28, 0.21, -0.12, flat=True, yaw=-0.05)
b = m.finish()
bk = bring("H_wicker_basket_01")                                                          # a basket on the lowest shelf
bk.data.transform(Matrix.Translation((0.25, 0.0, S1)) @ Matrix.Rotation(0.06, 4, 'Z'))
fr_ = bring("H_standing_picture_frame_01")                                                # the photograph on the top one, turned to the room
fr_.data.transform(Matrix.Translation((-0.02, -0.06, S6)) @ Matrix.Rotation(math.radians(-76), 4, 'Z'))
out([b, bk, fr_], "H_shelf_books")

# --- coats: the peg is the big hook's tip, 7.7 cm out from the board; +y is the wall
swap = {"t_iron": "hp_button"}
c1 = hung_coat("coat", "hp_coat_tan", "hp_lining", "hp_button", long=1.10, chest=0.27, seed=3)
c1.data.transform(Matrix.Translation((-0.25, 0, 0)))
hat = bring("H_fishermans_hat")
hat.data.transform(Matrix.Translation((0.25, -0.02, 0.035)) @ Matrix.Rotation(math.radians(78), 4, 'X') @ Matrix.Rotation(0.3, 4, 'Z') @ Matrix.Translation((0, 0, -0.085)))
out([c1, hat], "H_hall_coats", swap)
out([hung_coat("coat", "hp_coat_green", "hp_lining", "hp_button", long=0.88, chest=0.28, seed=8)], "H_mud_coat", swap)
m = Mesh("rope")
for q in range(4):                                                                        # a cotton lead rope in loose loops over a hook, its snap hanging
    R, L = 0.085 + 0.008 * q, 0.34 + 0.025 * q
    pts = [(R * math.sin(t) * (1 - 0.35 * math.cos(t)), -0.012 * q + 0.004 * math.sin(3 * t + q), 0.02 - L / 2 + L / 2 * math.cos(t)) for t in [math.tau * k / 26 for k in range(26)]]
    _tube(m, "hp_rope", pts, 0.0095, sides=8, closed=True)
_tube(m, "hp_rope", [(0.02, -0.055, -0.02), (0.035, -0.058, -0.2), (0.03, -0.055, -0.45), (0.034, -0.052, -0.54)], 0.0095, sides=8)
_tube(m, "hp_snap", [(0.034, -0.052, -0.535), (0.034, -0.052, -0.58)], 0.012, sides=10)
_tube(m, "hp_snap", [(0.034 + 0.016 * math.sin(t), -0.052, -0.605 - 0.026 * math.cos(t)) for t in [math.tau * k / 14 for k in range(14)]], 0.0045, sides=6, closed=True)
out([m.finish()], "H_lead_rope")

# --- two pairs of work boots, as they stand on the bench's lower shelf
m = Mesh("boots")
for cx, mat, tall, yaw in ((-0.27, "hp_boot_leather", 0.262, 0.05), (0.27, "hp_boot_dark", 0.255, -0.08)):
    for s in (-1, 1):
        vineyard_art.boot(m, cx + s * 0.062, 0, 0, yaw + s * 0.07, mat, tall=tall, slouch=0.010 * (s > 0))
out([m.finish()], "H_work_boots", {"g_black": "hp_sole", "g_tan": "hp_lace"})

# --- the kitchen
board = bring("H_wooden_cutting_board")
obs = [board]
for x, y, a in ((-0.07, 0.01, 0.3), (0.09, -0.02, -0.5), (0.02, 0.075, 1.7)):
    c = bring("H_croissant")
    c.data.transform(Matrix.Translation((x, y, 0.030)) @ Matrix.Rotation(a, 4, 'Z') @ Matrix.Scale(0.78, 4))
    obs.append(c)
out(obs, "H_bread_board")
jug = bring("H_jug_01")
obs = [jug]
for a, t, x in ((0.3, 0.24, 0.02), (2.2, 0.20, -0.015), (4.1, 0.27, 0.0)):
    sn = bring("H_wooden_spoon")
    co = np.array([v.co[:] for v in sn.data.vertices])
    end = 1 if abs(co[co[:, 1] > co[:, 1].max() - 0.05][:, 0]).max() > abs(co[co[:, 1] < co[:, 1].min() + 0.05][:, 0]).max() else -1      # the bowl goes up
    sn.data.transform(Matrix.Translation((x, 0, 0.155)) @ Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(t, 4, 'Y') @ Matrix.Rotation(math.radians(90) * end, 4, 'X'))
    obs.append(sn)
out(obs, "H_spoon_jug")
m = Mesh("towel")                                                                          # over the sink's front: inside, across the rim, down the apron
from mathutils import noise


def cloth(u, v):
    s = v * 0.50
    if s < 0.10:
        y, z = 0.060, -0.10 + s
    elif s < 0.172:
        t = (s - 0.10) / 0.072
        y, z = 0.060 - 0.066 * t, 0.006 * math.sin(math.pi * t)
    else:
        y, z = -0.006, -(s - 0.172)
    hang = max(0.0, (s - 0.172) / 0.33)
    w = 0.155 - 0.016 * hang
    y -= (0.004 + 0.014 * abs(math.sin(u * 9.5 + 0.6))) * hang + 0.003
    return ((u - 0.5) * 2 * w + 0.006 * math.sin(v * 7) * hang, y, z - 0.012 * (u - 0.4) * hang)


town["_cloth"](m, ["hp_towel"], cloth, 20, 26, 0.004)
t = m.finish()
uv = t.data.uv_layers.active.data
for p in t.data.polygons:
    for li in p.loop_indices:
        v = t.data.vertices[t.data.loops[li].vertex_index].co
        uv[li].uv = ((v.x + 0.2) / 0.75, (v.z + (0.1 if v.y > 0.03 else 0.0)) / 0.75)
out([t], "H_dish_towel")
save_specs()
with open(sp, "w") as f:
    json.dump({"items": [{"model": a, "size": b} for a, b in sizes.items()]}, f, indent=1)
