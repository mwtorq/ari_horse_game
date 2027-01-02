"""Builds the economy thread's models (backlog B80, B82) and exports them to Assets/Economy/Art:

  Models/FarmStand.fbx        the roadside farm stand by the ranch gate: plank counter on four posts, a rusty
                              corrugated roof, a painted FARM STAND header board, baskets and an open crate, and an
                              A-frame chalkboard. Child meshes the game switches: Stand (static), Goods (produce on
                              show), SignOpen and SignClosed (the chalk writing on the board).
  Models/GatherFirewood.fbx   a pile of dry fallen branches (forest)
  Models/GatherHerbs.fbx      a clump of wild herbs in flower (forest and meadows)
  Models/GatherMushrooms.fbx  a cluster of brown field mushrooms (forests)
  Models/GatherShells.fbx     seashells on the sand (beach)
  Models/GatherStones.fbx     a small pile of field stones (meadows, roadsides)
  Models/GatherFlowers.fbx    a patch of wild gazanias (meadows near the ranch and town)
  Models/GatherCrystals.fbx   pale amethyst quartz points growing from a rock (cave and gem mine)
  materials.json              material specs, by material name (the contract with Economy/Editor/EconomyBuild.cs)

Run: python3 -I build_economy.py -- <polyhaven_dir> <unity_assets_dir> [--preview out.png]   (bpy 4.2 wheel)
  <polyhaven_dir>/<asset>/<asset>.gltf are the 1k glTF downloads of wicker_basket_01, wooden_crate_01,
  standing_chalkboard_01, dry_branches_medium_01, celandine_01, lambis_shell, rock_09, flower_gazania, food_apple_01 and yellow_onion
  (all CC0, polyhaven.com). The ranch's planks, corrugated iron and rock textures are reused from the repo.
Blender frame: x right, y back, z up; the stand's front (the customer side) faces -Y, which is Unity +Z.
"""
import bpy, bmesh, json, math, os, random, shutil, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sale_barn_shell
from mathutils import Vector, Matrix, noise
from PIL import Image, ImageDraw, ImageFilter, ImageFont

argv = sys.argv[sys.argv.index("--") + 1:]
SRC, ASSETS = argv[0], argv[1]
PREVIEW = argv[argv.index("--preview") + 1] if "--preview" in argv else ""
ART = os.path.join(ASSETS, "Economy", "Art")
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "Textures")
RANCH_TEX = os.path.join(ASSETS, "Ranch", "Art", "Textures")
TOWN_TEX = os.path.join(ASSETS, "World", "Art", "Textures", "Town")
os.makedirs(MODELS, exist_ok=True)
os.makedirs(TEX, exist_ok=True)
rnd = random.Random(82)
FONT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf")   # the game font (B700)
_SF = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world", "art", "fonts")   # sign fonts (B1190, SIL OFL)
SIGN_FONTS = {"sancreek": os.path.join(_SF, "Sancreek-Regular.ttf"), "fredericka": os.path.join(_SF, "FrederickatheGreat-Regular.ttf"),
              "kalam": os.path.join(_SF, "Kalam-Bold.ttf")}

bpy.ops.wm.read_factory_settings(use_empty=True)

# ------------------------------------------------------------------ materials (name -> spec, written to materials.json)
# base/normal paths are relative to Assets/. color multiplies the base map.
SPECS = {}


def spec(name, base="", normal="", color=(1, 1, 1), smooth=0.08, metal=0.0, cull="back", clip=0.0, emit=0.0):
    SPECS[name] = {"name": name, "base": base, "normal": normal, "color": list(color), "smoothness": smooth,
                   "metallic": metal, "cull": cull, "alphaClip": clip, "emission": emit}


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def shrink(src, dst, size=512):
    im = Image.open(src)
    im = im.convert("RGBA" if dst.endswith(".png") else "RGB")
    im.thumbnail((size, size), Image.LANCZOS)
    im.save(dst, quality=88) if dst.endswith(".jpg") else im.save(dst)


def ph_tex(asset, key, size=512, part=""):
    """Copies a Poly Haven asset's diffuse and GL normal map into Economy/Art/Textures as econ_<key>_diff/_nor."""
    tdir = os.path.join(SRC, asset, "textures")
    out = {}
    for kind, suffix in (("diff", "diff"), ("nor_gl", "nor")):
        f = os.path.join(tdir, f"{asset}{part}_{kind}_1k.jpg")
        if not os.path.exists(f):
            f = os.path.join(tdir, f"{asset}_{kind}_1k.png")
        if not os.path.exists(f):
            continue
        ext = ".png" if f.endswith(".png") and suffix == "diff" else ".jpg"
        dst = os.path.join(TEX, f"econ_{key}_{suffix}{ext}")
        shrink(f, dst, size)
        out[suffix] = "Economy/Art/Textures/" + os.path.basename(dst)
    return out


# ------------------------------------------------------------------ mesh helpers

def link(me, name, material):
    if material:
        me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def box_uv(bm, scale=1.0):
    """Box-projected UVs in meters (a plank texture repeats every 1/scale m)."""
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        n = f.normal
        ax = max(range(3), key=lambda i: abs(n[i]))
        for l in f.loops:
            co = l.vert.co
            if ax == 0:
                l[uv].uv = (co.y * scale, co.z * scale)
            elif ax == 1:
                l[uv].uv = (co.x * scale, co.z * scale)
            else:
                l[uv].uv = (co.x * scale, co.y * scale)


def block(name, size, at, material, rot=(0, 0, 0), uv_scale=0.6, along_x=True):
    """A box (a plank, post or rail) with box UVs; the texture grain runs along its longest side."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.scale(bm, vec=Vector(size), verts=bm.verts)
    box_uv(bm, uv_scale)
    # Turn the UVs so the plank grain follows the long axis.
    uv = bm.loops.layers.uv.active
    long_axis = max(range(3), key=lambda i: size[i])
    for f in bm.faces:
        ax = max(range(3), key=lambda i: abs(f.normal[i]))
        for l in f.loops:
            u, v = l[uv].uv
            if (ax == 0 and long_axis == 2) or (ax == 1 and long_axis == 2) or (ax == 2 and long_axis == 1):
                l[uv].uv = (v, u)
            l[uv].uv = (l[uv].uv[0] + rnd.random() * 3.0, l[uv].uv[1] + rnd.random() * 0.5)
    bmesh.ops.bevel(bm, geom=list(bm.edges), offset=min(0.008, min(size) * 0.2), segments=1, affect='EDGES')
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    ob = link(me, name, material)
    ob.location = Vector(at)
    ob.rotation_euler = rot
    return ob


def join(objs, name):
    objs = [o for o in objs if o is not None]
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    if len(objs) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.name = name
    ob.data.name = name
    return ob


def import_gltf(asset, material, max_tris, keep=None):
    """Imports a Poly Haven glTF, drops non-mesh nodes, optionally keeps only some meshes, joins, decimates."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, asset, asset + ".gltf"))
    new = [o for o in bpy.data.objects if o not in before]
    meshes = []
    for o in new:
        if o.type != 'MESH' or (keep and not any(k == o.name or (k.startswith("_") and k in o.name) for k in keep)):
            bpy.data.objects.remove(o, do_unlink=True)
        else:
            meshes.append(o)
    ob = join(meshes, asset)
    if material:
        ob.data.materials.clear()
        ob.data.materials.append(mat(material))
    tris = sum(len(p.vertices) - 2 for p in ob.data.polygons)
    if tris > max_tris:
        d = ob.modifiers.new("dec", 'DECIMATE')
        d.ratio = max_tris / tris
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.modifier_apply(modifier="dec")
    for p in ob.data.polygons:
        p.use_smooth = True
    return ob


def dup(src, at, rot=(0, 0, 0), scale=1.0, name=None):
    ob = src.copy()
    ob.data = src.data.copy()
    ob.name = name or src.name + "_c"
    bpy.context.scene.collection.objects.link(ob)
    ob.location = Vector(at)
    ob.rotation_euler = rot
    ob.scale = (scale, scale, scale) if not isinstance(scale, tuple) else scale
    return ob


def tris(ob):
    return sum(len(p.vertices) - 2 for p in ob.data.polygons)


def export(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(os.path.join(MODELS, name + ".fbx"))   # no face left pointing inward (B2565)
    print(name, sum(tris(o) for o in objs), "tris")


def hide_all():
    for o in bpy.context.scene.collection.objects:
        o.hide_render = True
        o.hide_set(True)


# ------------------------------------------------------------------ drawn textures

def header_board_png(path):
    """FARM STAND in worn white paint on a weathered plank board."""
    base = Image.open(os.path.join(RANCH_TEX, "planks_weathered_diff.jpg")).convert("RGB")
    W, H = 1024, 256
    base = base.resize((W, W)).crop((0, 300, W, 300 + H))
    paint = Image.new("L", (W, H), 0)
    d = ImageDraw.Draw(paint)
    f = ImageFont.truetype(SIGN_FONTS["sancreek"], 112)    # a western display face, like a hand-painted stand board (B1190)
    text = "FARM STAND"
    bw = d.textlength(text, font=f)
    d.text(((W - bw) / 2, 58), text, font=f, fill=255)
    # Worn: knock holes in the paint where the grain is dark, and soften the edge a little.
    grain = base.convert("L").filter(ImageFilter.GaussianBlur(1))
    r = random.Random(3)
    px = paint.load()
    gp = grain.load()
    for y in range(H):
        for x in range(W):
            if px[x, y] and (gp[x, y] < 38 or r.random() < 0.015):
                px[x, y] = int(px[x, y] * 0.55)
    paint = paint.filter(ImageFilter.GaussianBlur(0.8))
    # Fresh enough to read from the road: lighter paint, lightly worn, on a board a shade darker than the stand
    # (user, Dec 30, 2026: "sign hard to read", B1975).
    white = Image.new("RGB", (W, H), (244, 240, 226))
    base = base.point(lambda v: int(v * 0.62))
    out = Image.composite(white, base, paint)
    out.save(path, quality=90)


def chalk_png(path, lines):
    """Chalk writing on a dark green-black slate, with smudges of old writing."""
    W, H = 512, 768
    r = random.Random(len(lines[0][0]))
    im = Image.new("RGB", (W, H), (34, 40, 36))
    d = ImageDraw.Draw(im)
    for _ in range(60):                     # rubbed-out chalk haze
        x, y = r.randint(0, W), r.randint(0, H)
        rr = r.randint(30, 110)
        d.ellipse([x - rr, y - rr * 0.4, x + rr, y + rr * 0.4], fill=(44 + r.randint(0, 8), 50 + r.randint(0, 8), 46 + r.randint(0, 6)))
    im = im.filter(ImageFilter.GaussianBlur(14))
    chalk = Image.new("L", (W, H), 0)
    cd = ImageDraw.Draw(chalk)
    y = 0
    for text, size, gap in lines:
        f = ImageFont.truetype(SIGN_FONTS["fredericka" if size >= 100 else "kalam"], size)   # chalk capitals, chalk hand (B1190)
        y += gap
        tw = cd.textlength(text, font=f)
        cd.text(((W - tw) / 2, y), text, font=f, fill=255)
        y += size
    cp = chalk.load()
    for yy in range(H):
        for xx in range(W):
            if cp[xx, yy] and r.random() < 0.35:
                cp[xx, yy] = int(cp[xx, yy] * r.uniform(0.3, 0.8))
    chalk = chalk.filter(ImageFilter.GaussianBlur(0.9))
    im = Image.composite(Image.new("RGB", (W, H), (222, 224, 214)), im, chalk)
    d = ImageDraw.Draw(im)
    d.rectangle([0, 0, W - 1, H - 1], outline=(28, 32, 30), width=6)
    im.save(path, quality=90)


def cap_png(path):
    """A field mushroom cap: warm brown, darker at the crown, fine radial fibers, pale rim."""
    S = 256
    im = Image.new("RGB", (S, S))
    px = im.load()
    r = random.Random(9)
    for y in range(S):
        for x in range(S):
            u, v = x / S, y / S
            t = v                               # v runs crown (0) to rim (1) on the cap's UVs
            fiber = noise.noise(Vector((u * 40.0, v * 3.0, 0.5))) * 0.12
            k = 0.55 + 0.35 * t + fiber + r.uniform(-0.03, 0.03)
            px[x, y] = (int(min(255, 120 * k + 40 * t * t)), int(min(255, 82 * k + 34 * t * t)), int(min(255, 50 * k + 26 * t * t)))
    im.filter(ImageFilter.SMOOTH).save(path, quality=90)


# ------------------------------------------------------------------ the farm stand

def farm_stand():
    W, D, TOP = 2.4, 0.95, 0.88
    parts = []
    pl = "econ_planks"
    # Four 4x4 posts; the front pair is taller so the roof sheds water to the back.
    for x in (-W / 2 + 0.06, W / 2 - 0.06):
        parts.append(block("post", (0.09, 0.09, 2.30), (x, -D / 2 + 0.05, 1.15), pl))
        parts.append(block("post", (0.09, 0.09, 2.02), (x, D / 2 - 0.05, 1.01), pl))
    # Counter top: five boards with small gaps, a front lip.
    n = 5
    bw = (D + 0.1) / n
    for i in range(n):
        y = -D / 2 - 0.05 + bw * (i + 0.5)
        parts.append(block("top", (W + 0.08, bw - 0.012, 0.035), (0, y, TOP), pl, rot=(0, rnd.uniform(-0.004, 0.004), 0)))
    # Front skirt: horizontal boards from the ground to the counter, slightly uneven.
    rows = 6
    rh = (TOP - 0.06) / rows
    for i in range(rows):
        z = 0.04 + rh * (i + 0.5)
        parts.append(block("skirt", (W - 0.02, 0.025, rh - 0.01), (0, -D / 2 - 0.02, z), pl, rot=(0, rnd.uniform(-0.006, 0.006), 0)))
    # Side skirts and a lower shelf for spare crates.
    for x in (-W / 2 - 0.0, W / 2 + 0.0):
        for i in range(rows):
            z = 0.04 + rh * (i + 0.5)
            parts.append(block("side", (0.025, D - 0.02, rh - 0.01), (x, 0, z), pl))
    parts.append(block("shelf", (W - 0.1, D - 0.15, 0.03), (0, 0.04, 0.28), pl))
    # Bracing under the roof: front and back beams, rafters.
    parts.append(block("beam", (W + 0.1, 0.12, 0.09), (0, -D / 2 + 0.05, 2.26), pl))
    parts.append(block("beam", (W + 0.1, 0.12, 0.09), (0, D / 2 - 0.05, 1.98), pl))
    # The roof rises to the taller front posts and sheds water to the back. The angle is negative: a turn about x the
    # other way dropped the front, which put the middle rafter through the FARM STAND board and the roof under the
    # front beam (B1975).
    slope = -math.atan2(2.26 - 1.98, D - 0.1)
    for x in (-W / 2 + 0.06, 0.0, W / 2 - 0.06):
        parts.append(block("rafter", (0.05, D + 0.55, 0.09), (x, 0.0, 2.21), pl, rot=(slope, 0, 0)))
    stand = join(parts, "Stand")

    # Corrugated roof sheet: a sine-wave sheet, rusty iron.
    bm = bmesh.new()
    RW, RD, waves = W + 0.5, D + 0.75, 18
    cols = waves * 6
    verts = []
    for j in range(2):
        row = []
        for i in range(cols + 1):
            x = -RW / 2 + RW * i / cols
            z = 0.018 * math.sin(i / 6.0 * 2 * math.pi)
            y = -RD / 2 + RD * j
            row.append(bm.verts.new((x, y, z)))
        verts.append(row)
    for i in range(cols):
        bm.faces.new((verts[0][i], verts[0][i + 1], verts[1][i + 1], verts[1][i]))
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        for l in f.loops:
            l[uv].uv = (l.vert.co.x * 0.7 + 0.5, l.vert.co.y * 0.7 + 0.5)
    bmesh.ops.solidify(bm, geom=list(bm.faces), thickness=0.004)
    me = bpy.data.meshes.new("roof")
    bm.to_mesh(me)
    bm.free()
    roof = link(me, "roof", "econ_roof")
    roof.location = (0, 0.0, 2.28)
    roof.rotation_euler = (slope, 0, 0)

    # Header board across the front beam: FARM STAND.
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.scale(bm, vec=Vector((1.9, 0.03, 0.42)), verts=bm.verts)
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        for l in f.loops:
            co = l.vert.co
            l[uv].uv = (co.x / 1.9 + 0.5, co.z / 0.42 + 0.5) if f.normal.y < -0.5 else (0.02, 0.5)
    me = bpy.data.meshes.new("header")
    bm.to_mesh(me)
    bm.free()
    header = link(me, "header", "econ_header")
    header.location = (0, -D / 2 - 0.02, 1.93)
    stand = join([stand, roof, header], "Stand")
    sale_barn_shell.tin(stand, RW, waves, slope)          # the picture's ribs sit on the real ones (B1984)

    # Baskets and an open crate on the counter (kept), produce in them (Goods, shown while stocked).
    basket = import_gltf("wicker_basket_01", "econ_basket", 2200)
    crate = import_gltf("wooden_crate_01", "econ_crate", 2500, keep=["wooden_crate_01"])
    # The crate's own lid and latch are separate meshes in the source; keep only the body.
    keepers = [dup(basket, (-0.78, -0.12, TOP + 0.02), (0, 0, 0.2), 1.25, "basketA"),
               dup(basket, (0.05, -0.18, TOP + 0.02), (0, 0, -0.15), 1.25, "basketB"),
               dup(crate, (0.82, 0.02, TOP + 0.02), (0, 0, 0.05), 0.85, "crateA"),
               dup(crate, (-0.55, 0.05, 0.31), (0, 0, -0.1), 0.85, "crateB")]
    for o in (basket, crate):
        bpy.data.objects.remove(o, do_unlink=True)
    stand = join([stand] + keepers, "Stand")

    apple = import_gltf("food_apple_01", "econ_apple", 240)
    onion = import_gltf("yellow_onion", "econ_onion", 200)
    goods = []

    def heap(src, cx, cy, z0, rx, ry, count, s):
        for k in range(count):
            a = rnd.uniform(0, 2 * math.pi)
            rr = math.sqrt(rnd.random())
            x, y = cx + math.cos(a) * rx * rr, cy + math.sin(a) * ry * rr
            z = z0 + (1.0 - rr) * 0.07 + rnd.uniform(0, 0.02)
            goods.append(dup(src, (x, y, z), (rnd.uniform(-0.4, 0.4), rnd.uniform(-0.4, 0.4), rnd.uniform(0, 6.3)), s * rnd.uniform(0.9, 1.08)))

    heap(apple, -0.78, -0.12, TOP + 0.06, 0.17, 0.12, 16, 1.0)
    heap(onion, 0.05, -0.18, TOP + 0.06, 0.17, 0.12, 14, 1.0)
    heap(apple, 0.82, 0.02, TOP + 0.16, 0.26, 0.12, 18, 1.0)
    for o in (apple, onion):
        bpy.data.objects.remove(o, do_unlink=True)
    goods = join(goods, "Goods")

    # A-frame chalkboard out front, angled to the road; the chalk writing is a separate board face.
    board = import_gltf("standing_chalkboard_01", None, 2400)
    slate_index = 1
    for i, m in enumerate(board.data.materials):
        if m is not None and m.name.endswith("_board"):
            slate_index = i
        board.data.materials[i] = mat("econ_board_slate" if i == slate_index else "econ_board_frame")
    # Find the front (-Y) face of the slate to lay the writing on.
    mw = board.matrix_world
    front = [p for p in board.data.polygons if p.material_index == slate_index and p.normal.y < -0.5 and p.center.y < 0]
    if not front:
        front = [p for p in board.data.polygons if p.normal.y < -0.5]
    vs = [board.data.vertices[i].co for p in front for i in p.vertices]
    nrm = sum((p.normal for p in front), Vector()).normalized()
    xs = [v.x for v in vs]; zs = [v.z for v in vs]
    x0, x1, z0, z1 = min(xs) + 0.03, max(xs) - 0.03, min(zs) + 0.03, max(zs) - 0.03
    # The face leans back: y depends on z. Fit y = a + b z through the face points.
    n_ = len(vs)
    mz = sum(zs) / n_
    my = sum(v.y for v in vs) / n_
    b = sum((v.z - mz) * (v.y - my) for v in vs) / max(1e-6, sum((v.z - mz) ** 2 for v in vs))
    a = my - b * mz

    def writing(name, material):
        bm = bmesh.new()
        q = [bm.verts.new((x0, a + b * z0 - 0.004, z0)), bm.verts.new((x1, a + b * z0 - 0.004, z0)),
             bm.verts.new((x1, a + b * z1 - 0.004, z1)), bm.verts.new((x0, a + b * z1 - 0.004, z1))]
        f = bm.faces.new(q)
        f.normal_update()
        if f.normal.y > 0:
            f.normal_flip()
        uv = bm.loops.layers.uv.verify()
        for l in f.loops:
            l[uv].uv = ((l.vert.co.x - x0) / (x1 - x0), (l.vert.co.z - z0) / (z1 - z0))
        me = bpy.data.meshes.new(name)
        bm.to_mesh(me)
        bm.free()
        return link(me, name, material)

    so = writing("SignOpen", "econ_chalk_open")
    sc = writing("SignClosed", "econ_chalk_closed")
    place = Matrix.Translation((-1.75, -1.25, 0)) @ Matrix.Rotation(math.radians(28), 4, 'Z')
    for o in (board, so, sc):
        o.data.transform(place)
        o.data.update()
    print("board", [round(v, 2) for v in (x0, x1, z0, z1, a, b)], "slate", slate_index, len(front))
    stand = join([stand, board], "Stand")
    return [stand, goods, so, sc]


# ------------------------------------------------------------------ things to gather

def firewood():
    br = import_gltf("dry_branches_medium_01", "econ_branches", 3500)
    out = [br, dup(br, (0.12, 0.1, 0.06), (0.05, -0.04, 1.9), 1.0), dup(br, (-0.1, -0.08, 0.1), (-0.06, 0.03, 0.9), 0.9)]
    return [join(out, "Firewood")]


def herbs():
    src = import_gltf("celandine_01", "econ_herb", 2500, keep=["_c_", "_d_", "_b_"])
    # The source lays its clumps out in a row along x: gather them into one patch around the origin.
    bpy.context.view_layer.objects.active = src
    bpy.ops.object.mode_set(mode='EDIT')
    bpy.ops.mesh.select_all(action='SELECT')
    bpy.ops.mesh.separate(type='LOOSE')
    bpy.ops.object.mode_set(mode='OBJECT')
    pieces = [o for o in bpy.context.scene.collection.objects if o.name.startswith("celandine_01")]
    out = []
    for o in pieces:
        bpy.context.view_layer.objects.active = o
        bpy.ops.object.select_all(action='DESELECT')
        o.select_set(True)
        bpy.ops.object.origin_set(type='ORIGIN_GEOMETRY', center='BOUNDS')
        a = rnd.uniform(0, 2 * math.pi)
        rr = 0.12 + rnd.random() * 0.22
        o.location = (math.cos(a) * rr, math.sin(a) * rr, o.dimensions.z * 0.5 - 0.005)
        o.rotation_euler = (0, 0, rnd.uniform(0, 6.3))
        o.scale = (1.5, 1.5, 1.5)
        out.append(o)
    ob = join(out, "Herbs")
    # Origin back on the ground under the middle of the patch.
    bpy.context.scene.cursor.location = (0, 0, min((ob.matrix_world @ Vector(c)).z for c in ob.bound_box))
    bpy.ops.object.origin_set(type='ORIGIN_CURSOR')
    ob.location = (0, 0, 0)
    bpy.ops.object.transform_apply(location=True)
    return [ob]


def mushroom(at, h, r, tilt):
    """One field mushroom: a tapered stem and a domed cap with a gilled underside."""
    bm = bmesh.new()
    seg = 18
    # Stem.
    ring = []
    for j in range(4):
        z = h * j / 3.0
        rad = r * (0.32 - 0.06 * j / 3.0)
        ring.append([bm.verts.new((math.cos(2 * math.pi * i / seg) * rad, math.sin(2 * math.pi * i / seg) * rad, z)) for i in range(seg)])
    for j in range(3):
        for i in range(seg):
            bm.faces.new((ring[j][i], ring[j][(i + 1) % seg], ring[j + 1][(i + 1) % seg], ring[j + 1][i]))
    stem_faces = list(bm.faces)
    # Cap: a dome from the crown down to a rolled rim, then the flat gill disc underneath.
    rows = 7
    caps = []
    for j in range(rows + 1):
        t = j / rows
        ang = t * math.pi * 0.55
        rad = r * math.sin(ang) * 1.02
        z = h + r * 0.55 * math.cos(ang) - r * 0.05
        caps.append([bm.verts.new((math.cos(2 * math.pi * i / seg) * rad * (1 + noise.noise(Vector((i * 0.7, at[0] * 9, 0))) * 0.05),
                                   math.sin(2 * math.pi * i / seg) * rad, z)) for i in range(seg)])
    top = bm.verts.new((0, 0, h + r * 0.55 - r * 0.05 + 0.002))
    cap_faces = []
    for i in range(seg):
        cap_faces.append(bm.faces.new((top, caps[0][i], caps[0][(i + 1) % seg])))
    for j in range(rows):
        for i in range(seg):
            cap_faces.append(bm.faces.new((caps[j][i], caps[j + 1][i], caps[j + 1][(i + 1) % seg], caps[j][(i + 1) % seg])))
    under = bm.verts.new((0, 0, h - r * 0.02))
    gill_faces = [bm.faces.new((under, caps[rows][(i + 1) % seg], caps[rows][i])) for i in range(seg)]
    bm.normal_update()
    uv = bm.loops.layers.uv.verify()
    mi = {}
    for f in bm.faces:
        for l in f.loops:
            co = l.vert.co
            a = (math.atan2(co.y, co.x) / (2 * math.pi)) % 1.0
            if f in cap_faces:
                l[uv].uv = (a, min(1.0, math.hypot(co.x, co.y) / (r * 1.02)))
            else:
                l[uv].uv = (a, co.z / max(h, 1e-3))
    for f in stem_faces + gill_faces:
        f.material_index = 1
    me = bpy.data.meshes.new("mush")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat("econ_mush_cap"))
    me.materials.append(mat("econ_mush_stem"))
    ob = bpy.data.objects.new("mush", me)
    bpy.context.scene.collection.objects.link(ob)
    ob.location = Vector(at)
    ob.rotation_euler = tilt
    for p in me.polygons:
        p.use_smooth = True
    return ob


def mushrooms():
    out = []
    for k in range(9):
        a = rnd.uniform(0, 2 * math.pi)
        rr = 0.04 + rnd.random() * 0.24
        h = rnd.uniform(0.06, 0.12)
        r = rnd.uniform(0.05, 0.09)
        out.append(mushroom((math.cos(a) * rr, math.sin(a) * rr, -0.005), h, r, (rnd.uniform(-0.25, 0.25), rnd.uniform(-0.25, 0.25), 0)))
    # A few dry leaves around them would need a texture; the forest floor shows through instead.
    return [join(out, "Mushrooms")]


def shells():
    src = import_gltf("lambis_shell", "econ_shell", 900)
    out = [dup(src, (0, 0, 0), (0, 0, 0.4), 2.4), dup(src, (0.3, 0.2, 0), (0, 0.2, 2.3), 1.7),
           dup(src, (-0.25, 0.22, 0), (3.14, 0, 4.1), 1.4)]
    bpy.data.objects.remove(src, do_unlink=True)
    return [join(out, "Shells")]


def stones():
    """A small pile of field stones: rock_09 pebbles scaled up to 15-30 cm."""
    src = import_gltf("rock_09", "econ_stone", 1200)
    out = []
    for i in range(7):
        a = i * 2.4 + rnd.uniform(-0.3, 0.3)
        rr = 0.0 if i == 0 else rnd.uniform(0.2, 0.42)
        sc = rnd.uniform(2.2, 3.2) if i else 3.6
        out.append(dup(src, (math.cos(a) * rr, math.sin(a) * rr, -0.01), (rnd.uniform(-0.4, 0.4), rnd.uniform(-0.4, 0.4), rnd.uniform(0, 6.3)), sc))
    bpy.data.objects.remove(src, do_unlink=True)
    return [join(out, "Stones")]


def flowers():
    """A patch of wild gazanias (bright orange daisies), three of the source clumps gathered together."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, "flower_gazania", "flower_gazania.gltf"))
    new = [o for o in bpy.data.objects if o not in before]
    keep = {"flower_gazania_c_LOD0": (0.0, 0.0, 0.0), "flower_gazania_f_LOD0": (0.32, 0.2, 2.1), "flower_gazania_g_LOD0": (-0.3, 0.16, 4.0),
            "flower_gazania_d_LOD0": (0.05, -0.34, 1.0)}
    out = []
    for o in new:
        if o.type != 'MESH' or o.name not in keep:
            bpy.data.objects.remove(o, do_unlink=True)
            continue
        bpy.context.view_layer.objects.active = o
        bpy.ops.object.select_all(action='DESELECT')
        o.select_set(True)
        bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
        bpy.ops.object.origin_set(type='ORIGIN_GEOMETRY', center='BOUNDS')
        x, y, rz = keep[o.name]
        o.location = (x, y, o.dimensions.z * 0.5 - 0.06)
        o.rotation_euler = (0, 0, rz)
        o.scale = (2.4, 2.4, 2.4)
        o.data.materials.clear()
        o.data.materials.append(mat("econ_flower"))
        out.append(o)
    ob = join(out, "Flowers")
    print("flowers size", [round(v, 2) for v in ob.dimensions])
    for p_ in ob.data.polygons:
        p_.use_smooth = True
    return [ob]


def crystal_point(base, direction, length, radius):
    bm = bmesh.new()
    seg = 6
    lo = [bm.verts.new((math.cos(i * math.pi / 3) * radius, math.sin(i * math.pi / 3) * radius, -0.05)) for i in range(seg)]
    hi = [bm.verts.new((math.cos(i * math.pi / 3) * radius * 0.92, math.sin(i * math.pi / 3) * radius * 0.92, length * 0.72)) for i in range(seg)]
    tip = bm.verts.new((radius * 0.08, 0, length))
    for i in range(seg):
        bm.faces.new((lo[i], lo[(i + 1) % seg], hi[(i + 1) % seg], hi[i]))
        bm.faces.new((hi[i], hi[(i + 1) % seg], tip))
    bm.faces.new(list(reversed(lo)))
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        for l in f.loops:
            l[uv].uv = (l.vert.co.x * 4 + 0.5, l.vert.co.z * 4)
    me = bpy.data.meshes.new("pt")
    bm.to_mesh(me)
    bm.free()
    ob = link(me, "pt", "econ_crystal")
    q = Vector((0, 0, 1)).rotation_difference(Vector(direction).normalized())
    ob.matrix_world = Matrix.Translation(base) @ q.to_matrix().to_4x4()
    return ob


def crystals():
    # Rock: an icosphere roughened with noise, squashed, sunk into the ground.
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=3, radius=0.32)
    for v in bm.verts:
        n = noise.noise(v.co * 4.0) * 0.07 + noise.noise(v.co * 11.0) * 0.02
        v.co += v.co.normalized() * n
        v.co.z *= 0.6
        v.co.x *= 1.25
    box_uv(bm, 1.6)
    me = bpy.data.meshes.new("rock")
    bm.to_mesh(me)
    bm.free()
    rock = link(me, "rock", "econ_rock")
    rock.location = (0, 0, 0.04)
    for p in rock.data.polygons:
        p.use_smooth = True
    pts = []
    for k in range(9):
        a = rnd.uniform(0, 2 * math.pi)
        rr = rnd.uniform(0.0, 0.22)
        base = Vector((math.cos(a) * rr * 1.2, math.sin(a) * rr, 0.16 - rr * 0.35))
        d = Vector((math.cos(a) * rr * 2.2, math.sin(a) * rr * 2.2, 1.0))
        pts.append(crystal_point(base, d, rnd.uniform(0.16, 0.38) * (1.2 - rr), rnd.uniform(0.025, 0.05)))
    return [join([rock] + pts, "Crystals")]


# ------------------------------------------------------------------ textures and specs

def build_textures():
    header_board_png(os.path.join(TEX, "econ_header_diff.jpg"))
    chalk_png(os.path.join(TEX, "econ_chalk_open_diff.jpg"), [("OPEN", 150, 70), ("fresh from", 60, 60), ("the ranch", 60, 6)])
    chalk_png(os.path.join(TEX, "econ_chalk_closed_diff.jpg"), [("CLOSED", 104, 90), ("open daily", 56, 70), ("8 AM - 6 PM", 56, 8)])
    cap_png(os.path.join(TEX, "econ_mush_cap_diff.jpg"))
    rt = "Ranch/Art/Textures/"
    spec("econ_planks", rt + "planks_weathered_diff.jpg", rt + "planks_weathered_nor.jpg", (0.92, 0.88, 0.84), 0.06)
    spec("econ_roof", rt + "roof_rust_diff.jpg", rt + "corrugated_iron_nor.jpg", (1, 1, 1), 0.2, 0.3, cull="off")
    spec("econ_header", "Economy/Art/Textures/econ_header_diff.jpg", rt + "planks_weathered_nor.jpg", (1, 1, 1), 0.08)
    b = ph_tex("wicker_basket_01", "basket")
    spec("econ_basket", b.get("diff", ""), b.get("nor", ""), (1, 1, 1), 0.12)
    c = ph_tex("wooden_crate_01", "crate")
    spec("econ_crate", c.get("diff", ""), c.get("nor", ""), (1, 1, 1), 0.1)
    a = ph_tex("food_apple_01", "apple", 256)
    spec("econ_apple", a.get("diff", ""), a.get("nor", ""), (1, 1, 1), 0.45)
    o = ph_tex("yellow_onion", "onion", 256)
    spec("econ_onion", o.get("diff", ""), o.get("nor", ""), (1, 1, 1), 0.3)
    ch = ph_tex("standing_chalkboard_01", "chalkframe", part="_frame")
    spec("econ_board_frame", ch.get("diff", ""), ch.get("nor", ""), (1, 1, 1), 0.1)
    cs = ph_tex("standing_chalkboard_01", "chalkslate", part="_board")
    spec("econ_board_slate", cs.get("diff", ""), cs.get("nor", ""), (1, 1, 1), 0.12)
    spec("econ_chalk_open", "Economy/Art/Textures/econ_chalk_open_diff.jpg", "", (1, 1, 1), 0.1)
    spec("econ_chalk_closed", "Economy/Art/Textures/econ_chalk_closed_diff.jpg", "", (1, 1, 1), 0.1)
    br = ph_tex("dry_branches_medium_01", "branches")
    spec("econ_branches", br.get("diff", ""), br.get("nor", ""), (1, 1, 1), 0.05)
    hb = ph_tex("celandine_01", "herb")
    spec("econ_herb", hb.get("diff", ""), hb.get("nor", ""), (1, 1, 1), 0.15, cull="off")
    spec("econ_mush_cap", "Economy/Art/Textures/econ_mush_cap_diff.jpg", "", (1, 1, 1), 0.25)
    spec("econ_mush_stem", "", "", (0.86, 0.80, 0.70), 0.15)
    sh = ph_tex("lambis_shell", "shell")
    spec("econ_shell", sh.get("diff", ""), sh.get("nor", ""), (1, 1, 1), 0.35)
    st = ph_tex("rock_09", "stone")
    spec("econ_stone", st.get("diff", ""), st.get("nor", ""), (1, 1, 1), 0.1)
    fl = ph_tex("flower_gazania", "flower")
    spec("econ_flower", fl.get("diff", ""), fl.get("nor", ""), (1, 1, 1), 0.2, cull="off")
    spec("econ_rock", "World/Art/Textures/Town/town_stone_diff.jpg", "World/Art/Textures/Town/town_stone_nor.jpg", (0.72, 0.7, 0.68), 0.08)
    spec("econ_crystal", "", "", (0.78, 0.66, 0.88), 0.9, 0.0, emit=0.12)


# ------------------------------------------------------------------ main

build_textures()
groups = {"FarmStand": farm_stand(), "GatherFirewood": firewood(), "GatherHerbs": herbs(),
          "GatherMushrooms": mushrooms(), "GatherShells": shells(), "GatherCrystals": crystals(),
          "GatherStones": stones(), "GatherFlowers": flowers()}

if not PREVIEW:
    for name, objs in groups.items():
        export(objs, name)
    json.dump({"materials": list(SPECS.values())}, open(os.path.join(ART, "materials.json"), "w"), indent=1)
    print("materials:", len(SPECS))
else:
    # Cycles preview board: the stand open and closed, and the five things to gather, on dry grass.
    def shade(m, s):
        m.use_nodes = True
        nt = m.node_tree
        bsdf = nt.nodes["Principled BSDF"]
        bsdf.inputs["Roughness"].default_value = 1.0 - s["smoothness"]
        bsdf.inputs["Metallic"].default_value = s["metallic"]
        col = s["color"]
        if s["base"]:
            t = nt.nodes.new("ShaderNodeTexImage")
            t.image = bpy.data.images.load(os.path.join(ASSETS, s["base"]))
            if any(c != 1 for c in col):
                mix = nt.nodes.new("ShaderNodeMix")
                mix.data_type = 'RGBA'
                mix.blend_type = 'MULTIPLY'
                mix.inputs["Factor"].default_value = 1.0
                nt.links.new(t.outputs["Color"], mix.inputs[6])
                mix.inputs[7].default_value = (*col, 1)
                nt.links.new(mix.outputs[2], bsdf.inputs["Base Color"])
            else:
                nt.links.new(t.outputs["Color"], bsdf.inputs["Base Color"])
            if s["alphaClip"] > 0:
                nt.links.new(t.outputs["Alpha"], bsdf.inputs["Alpha"])
                m.blend_method = 'CLIP'
        else:
            bsdf.inputs["Base Color"].default_value = (*col, 1)
        if s["normal"]:
            n = nt.nodes.new("ShaderNodeTexImage")
            n.image = bpy.data.images.load(os.path.join(ASSETS, s["normal"]))
            n.image.colorspace_settings.name = 'Non-Color'
            nm = nt.nodes.new("ShaderNodeNormalMap")
            nt.links.new(n.outputs["Color"], nm.inputs["Color"])
            nt.links.new(nm.outputs["Normal"], bsdf.inputs["Normal"])
        if s.get("emission", 0) > 0:
            bsdf.inputs["Emission Color"].default_value = (*col, 1)
            bsdf.inputs["Emission Strength"].default_value = s["emission"] * 2
        if s["name"] == "econ_crystal":
            bsdf.inputs["Transmission Weight"].default_value = 0.6

    for nm_, s in SPECS.items():
        shade(mat(nm_), s)
    stand, goods, so, sc = groups["FarmStand"]
    # Left: the stand open with goods. Right: a copy closed, empty.
    for o in (stand, goods, so, sc):
        o.location.x -= 1.9
    for o in (stand, goods, sc):
        c = dup(o, (o.location.x + 4.6, o.location.y, o.location.z), o.rotation_euler, 1.0, o.name + "_closed")
        if o is goods:
            c.hide_render = True
    sc.hide_render = True
    lay = [("GatherFirewood", (-3.2, -3.6)), ("GatherHerbs", (-1.6, -3.4)), ("GatherMushrooms", (-0.4, -3.5)),
           ("GatherShells", (0.7, -3.5)), ("GatherCrystals", (2.0, -3.4)),
           ("GatherStones", (3.3, -3.3)), ("GatherFlowers", (-2.5, -2.4))]
    for name, (x, y) in lay:
        for o in groups[name]:
            o.location = (x, y, 0)
    ground = "/root/ph/tex/aerial_grass_rock_diff_1k.jpg"
    bpy.ops.mesh.primitive_plane_add(size=40, location=(0, 0, 0))
    g = bpy.context.view_layer.objects.active
    g.data.materials.append(mat("ground"))
    spec("ground", "", "", (0.17, 0.16, 0.09), 0.02)
    shade(mat("ground"), SPECS["ground"])
    world = bpy.data.worlds.new("w")
    bpy.context.scene.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.55, 0.66, 0.82, 1)
    world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.8
    bpy.ops.object.light_add(type='SUN', rotation=(math.radians(48), math.radians(8), math.radians(-35)))
    bpy.context.view_layer.objects.active.data.energy = 4.2
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    bpy.context.scene.collection.objects.link(cam)
    cam.location = (0.4, -9.6, 2.9)
    d = Vector((0.4, -0.6, 0.85)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    cam.data.lens = 30
    sc_ = bpy.context.scene
    sc_.camera = cam
    sc_.render.engine = 'CYCLES'
    sc_.cycles.samples = 64
    sc_.cycles.use_denoising = False
    sc_.render.resolution_x, sc_.render.resolution_y = 1600, 900
    sc_.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
