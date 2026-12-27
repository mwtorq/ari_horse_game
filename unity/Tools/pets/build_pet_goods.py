"""What the Pet Adoption Center's desk sells (B1797): toys, bowls, food and treats, and the shop pictures of these and of the pet
saddlebags and backpacks (B1795).

    python Tools/pets/build_pet_goods.py -- Assets/Pets/Resources/Pets/Things Assets/Pets/Resources/Pets FONT.ttf [--pictures a,b]

Writes pet_goods.jpg with the models PetRope, PetDisc, PetWand, PetFish, PetBowlStone, PetBowlSteel and PetFeeder, then one 256 px
picture for each thing in Shop/. Food bags and treat pouches are only pictures: in play you see the bowl or the treat.
"""
import math
import os
import sys

import bpy
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_pet_toys as toys  # noqa: E402

ARGS = sys.argv[sys.argv.index("--") + 1:]
OUT, PETS, FONT = ARGS[:3]
SHOP = os.path.join(PETS, "Shop")
NAMES = ["rope", "rope2", "disc", "discrim", "stick", "feather", "feather2", "fish", "fin", "stone", "stoneband", "steel", "plastic", "hopper", "kibble", "black"]
toys.TILES.update({k: (i % 4, i // 4) for i, k in enumerate(NAMES)})
noise = toys.noise


def picture():
    im = np.zeros((512, 512, 3), "f4")
    y, x = np.mgrid[0:128, 0:128]

    def tile(name, a):
        c, r = toys.TILES[name]
        im[r * 128:r * 128 + 128, c * 128:c * 128 + 128] = a

    flat = lambda rgb, *g: np.zeros((128, 128, 3), "f4") + rgb + sum((noise(128, 128, b) * k for b, k in g), 0)
    twist = (((x + y * 2) // 16) % 4)[..., None]
    strand = (np.abs(((x + y * 2) % 16) - 8) / 8)[..., None]
    for name, a, b in (("rope", (52, 98, 150), (222, 214, 196)), ("rope2", (176, 60, 44), (222, 214, 196))):
        tile(name, np.where(twist == 0, np.array(a, "f4"), np.array(b, "f4")) * (1 - .35 * strand) + noise(128, 128, .8) * 5)
    rings = (np.sin(y / 128 * 40) * 5)[..., None]
    tile("disc", flat((196, 78, 36), (8, 3)) + rings)
    tile("discrim", flat((172, 64, 30), (8, 3)))
    tile("stick", flat((168, 126, 78), (1, 4)) + (np.sin(x / 5 + np.sin(y / 30) * 2) * 6)[..., None])
    barb = (np.abs(((np.abs(x - 64) * 1.3 + y) % 7) - 3.5) * 5)[..., None]
    quill = (np.abs(x - 64) < 3)[..., None]
    tile("feather", np.where(quill, 214, np.array((44, 126, 132), "f4") + barb) + noise(128, 128, .8) * 4)
    tile("feather2", np.where(quill, 214, np.array((206, 112, 40), "f4") + barb) + noise(128, 128, .8) * 4)
    scale = np.hypot(((x + (y // 14 % 2) * 9) % 18) - 9, (y % 14) - 0)
    tile("fish", flat((92, 128, 142), (.8, 5)) - ((np.abs(scale - 10) < 1.4) * 26)[..., None])
    tile("fin", flat((196, 118, 74), (.8, 6)) - ((x % 12 < 2) * 26)[..., None])
    speck = (np.random.default_rng(3).random((128, 128)) < .02)[..., None]
    tile("stone", np.where(speck, 120, flat((206, 196, 176), (6, 3))))
    band = flat((70, 98, 112), (5, 4))
    for k in range(4):                                                      # paw prints around the band
        cx = 16 + k * 32
        for dx, dy, r in ((0, 6, 7), (-8, -4, 3.4), (-3, -9, 3.4), (3, -9, 3.4), (8, -4, 3.4)):
            band[np.hypot(x - cx - dx, y - 64 - dy) < r] = (214, 204, 184)
    tile("stoneband", band)
    tile("steel", flat((170, 172, 174), (12, 7)) + (np.random.default_rng(4).random((128, 1)) * 14 - 7)[..., None])
    tile("plastic", flat((92, 104, 100), (7, 3)))
    tile("black", flat((28, 27, 27), (3, 2)))
    k = flat((104, 68, 42))
    rng = np.random.default_rng(6)
    for _ in range(420):
        cx, cy, r = rng.integers(0, 128), rng.integers(0, 128), rng.uniform(4, 6)
        d = np.hypot((x - cx + 64) % 128 - 64, (y - cy + 64) % 128 - 64)
        m = d < r
        k[m] = np.array([146, 98, 58]) * rng.uniform(.8, 1.15) * (1 - .35 * (d[m] / r) ** 2)[:, None]
    tile("kibble", k)
    tile("hopper", k * .72 + 52)                                           # food seen through a smoky window
    Image.fromarray(np.clip(im, 0, 255).astype("uint8")).save(os.path.join(OUT, "pet_goods.jpg"), quality=91)


def lathe(p, tile, prof, sides=32, **kw):
    p.grid(tile, [[(r * math.cos(2 * math.pi * k / sides), r * math.sin(2 * math.pi * k / sides), z) for k in range(sides)] for r, z in prof], True, **kw)


def models():
    P = toys.Part
    p = P("PetRope")
    ys = np.linspace(-.12, .12, 15)
    p.tube("rope", [(.006 * math.sin(y * 20), y, .017) for y in ys], .014, 12)
    for e in (-1, 1):
        p.ball("rope2", (0, e * .118, .024), .024, sides=16, rings=9)
        for k in range(9):
            a = k * 2 * math.pi / 9
            p.tube("rope", [(0, e * .135, .02), (.010 * math.cos(a), e * .155, .018 + .008 * math.sin(a)), (.024 * math.cos(a), e * .178, .013 + .010 * math.sin(a))], [.004, .003, .0015], 5)
    p.out()
    p = P("PetDisc")
    lathe(p, "disc", [(.0005, .022), (.03, .0218), (.06, .021), (.085, .019), (.098, .014)], 36)
    lathe(p, "discrim", [(.098, .014), (.103, .008), (.102, .002), (.098, .0005), (.095, .003), (.094, .012), (.08, .0165), (.04, .019), (.0005, .0195)], 36)
    p.out()
    p = P("PetWand")
    p.tube("stick", [(0, y, .006) for y in np.linspace(.0, .42, 5)], .0045, 8)
    line = [(0, 0, .006), (.004, -.05, .012), (0, -.10, .010), (0, -.14, .008)]
    p.tube("black", line, .0012, 5)
    p.ball("fin", (0, -.146, .008), .008, sides=10, rings=7)
    for k, (tile, a, l) in enumerate((("feather", -.5, .11), ("feather2", .1, .13), ("feather", .6, .10))):
        rows = []
        for t in np.linspace(0, 1, 9):
            w = .016 * math.sin(math.pi * (.08 + .9 * t)) ** .7
            c = np.array((math.sin(a) * l * t, -.15 - math.cos(a) * l * t, .008 + .02 * math.sin(t * 2.4) + k * .003))
            s = np.array((math.cos(a), math.sin(a), 0))
            rows.append([c - s * w, c + (0, 0, .003), c + s * w])
        p.grid(tile, rows)
        p.grid(tile, [r[::-1] for r in rows])
    p.out()
    p = P("PetFish")
    rows = []
    for t in np.linspace(0, 1, 13):
        r = .001 + .030 * math.sin(math.pi * min(1, t * 1.02)) ** .7 * (1 - .35 * t)
        rows.append([(r * .62 * math.cos(2 * math.pi * k / 16), -.065 + .115 * t, .019 + r * .62 * math.sin(2 * math.pi * k / 16) * (1 if True else 0)) for k in range(16)])
    rows = [[(x * 1.6, y, z) for x, y, z in r] for r in rows]
    p.grid("fish", rows, True, rep=4)
    for s in (-1, 1):
        q = [[(s * .002 * (1 - t) + s * .034 * t + dx, .046 + .040 * t, .019 + dz) for dx, dz in ((-.008 * (1 + t), 0), (0, .006 * (1 - t)), (.008 * (1 + t), 0), (0, -.006 * (1 - t)))] for t in (0, .5, 1)]
        p.grid("fin", q, True)
        p.ball("black", (s * .016, -.045, .030), .0032, sides=8, rings=5)
    p.out()
    p = P("PetBowlStone")
    lathe(p, "stone", [(.095, 0), (.118, .006), (.126, .014)], 40)
    lathe(p, "stoneband", [(.126, .014), (.124, .052)], 40)
    lathe(p, "stone", [(.124, .052), (.121, .064), (.115, .067), (.108, .062), (.092, .022), (.06, .014), (.0005, .013)], 40)
    p.out()
    p = P("PetBowlSteel")
    lathe(p, "plastic", [(.12, 0), (.138, .003), (.134, .02), (.112, .034)], 40)
    lathe(p, "steel", [(.112, .034), (.118, .074), (.128, .079), (.129, .083), (.122, .085), (.113, .080), (.098, .030), (.065, .020), (.0005, .019)], 40)
    p.out()
    p = P("PetFeeder")
    n = 40
    loop = []
    for k in range(n):
        a = 2 * math.pi * k / n
        q = (abs(math.cos(a)) ** 5 + abs(math.sin(a)) ** 5) ** (-1 / 5)
        loop.append((math.cos(a) * q, math.sin(a) * q))
    box = lambda tile, w, d, y, prof: p.grid(tile, [[(x * w * s, y + e * d * s, z) for x, e in loop] for s, z in prof], True, rep=4)
    box("plastic", .11, .085, .075, [(.98, 0), (1, .006), (1, .10), (.97, .115)])
    box("hopper", .102, .078, .075, [(.98, .115), (1, .20), (.99, .30)])
    box("plastic", .108, .083, .075, [(.97, .298), (1.0, .302), (1.0, .322), (.93, .334), (.6, .339), (.01, .340)])
    lathe(p, "plastic", [(.090, 0), (.104, .006), (.108, .048), (.104, .054), (.098, .050), (.086, .018), (.05, .013), (.0005, .012)], 36)
    p.v = [(x, y - (.055 if i >= len(p.v) - 36 * 8 else 0), z) for i, (x, y, z) in enumerate(p.v)]
    s = len(p.v)
    lathe(p, "kibble", [(.0005, .040), (.05, .038), (.090, .030)], 36)
    p.v[s:] = [(x, y - .055, z) for x, y, z in p.v[s:]]
    p.out()


# ------------------------------------------------------------------------------------------------ the shop pictures

def fnt(px):
    f = ImageFont.truetype(FONT, px)
    try:
        f.set_variation_by_axes([700])
    except Exception:
        pass
    return f


def center(d, y, s, px, fill, w=512):
    f = fnt(px)
    while d.textlength(s, font=f) > w * .86:
        px -= 2
        f = fnt(px)
    d.text(((w - d.textlength(s, font=f)) / 2, y), s, font=f, fill=fill)


def paw(d, x, y, r, fill):
    d.ellipse((x - r, y - r * .7, x + r, y + r * .8), fill=fill)
    for dx, dy in ((-1.25, -.7), (-.45, -1.35), (.45, -1.35), (1.25, -.7)):
        d.ellipse((x + dx * r - r * .38, y + dy * r - r * .5, x + dx * r + r * .38, y + dy * r + r * .5), fill=fill)


def fishy(d, x, y, r, fill):
    d.ellipse((x - r * 1.5, y - r * .75, x + r, y + r * .75), fill=fill)
    d.polygon([(x + r * .7, y), (x + r * 1.8, y - r * .8), (x + r * 1.8, y + r * .8)], fill=fill)


def bone(d, x, y, r, fill):
    d.rectangle((x - r * 1.2, y - r * .32, x + r * 1.2, y + r * .32), fill=fill)
    for e in (-1, 1):
        for f in (-1, 1):
            d.ellipse((x + e * r * 1.3 - r * .45, y + f * r * .36 - r * .45, x + e * r * 1.3 + r * .45, y + f * r * .36 + r * .45), fill=fill)


# name: top line, big words, small line, ground color, band color, mark
PACKS = {
    "food_dog": ("Barnyard Kitchen", "DOG FOOD", "beef and barley", (122, 48, 34), (222, 204, 164), paw, True),
    "food_puppy": ("Barnyard Kitchen", "PUPPY FOOD", "small bites", (58, 92, 118), (226, 210, 172), paw, True),
    "food_cat": ("Barnyard Kitchen", "CAT FOOD", "chicken and rice", (66, 94, 66), (226, 210, 172), fishy, True),
    "food_kitten": ("Barnyard Kitchen", "KITTEN FOOD", "small bites", (150, 104, 48), (232, 218, 182), fishy, True),
    "treat_biscuit": ("Good Dog", "BISCUITS", "peanut butter", (164, 112, 56), (238, 224, 190), bone, False),
    "treat_chicken": ("Good Dog", "CHICKEN STRIPS", "oven dried", (138, 52, 40), (236, 214, 176), bone, False),
    "treat_salmon": ("Good Cat", "SALMON BITES", "freeze dried", (190, 98, 76), (240, 226, 200), fishy, False),
    "treat_catnip": ("Good Cat", "CATNIP TREATS", "crunchy", (74, 110, 72), (232, 224, 190), fishy, False),
}


def label(key):
    top, big, small, ground, band, mark, _ = PACKS[key]
    im = Image.new("RGB", (512, 640), ground)
    d = ImageDraw.Draw(im)
    d.rectangle((0, 210, 512, 430), fill=band)
    d.rectangle((0, 218, 512, 224), fill=ground)
    d.rectangle((0, 416, 512, 422), fill=ground)
    center(d, 82, top, 50, band)
    mark(d, 256, 180 if mark is not paw else 178, 24, band)
    center(d, 262, big, 88, ground)
    center(d, 358, small, 40, ground)
    mark(d, 256, 520, 52, band)
    a = np.asarray(im, "f4")
    a = a + noise(512, 640, 14) * 3 + noise(512, 640, .8) * 2
    path = "/tmp/label_%s.png" % key
    Image.fromarray(np.clip(a, 0, 255).astype("uint8")).save(path)
    return path


def material(path, rough=.8):
    m = bpy.data.materials.new("m")
    m.use_nodes = True
    t = m.node_tree.nodes.new("ShaderNodeTexImage")
    t.image = bpy.data.images.load(os.path.abspath(path))
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Roughness"].default_value = rough
    m.node_tree.links.new(t.outputs[0], b.inputs[0])
    return m


def pack(key):
    """A pillow-shaped bag, crimped at both ends."""
    big = PACKS[key][6]
    W, H, D = (.15, .24, .055) if big else (.075, .105, .018)
    n, r = 25, 31
    v, f, uv = [], [], []
    for side in (-1, 1):
        s = len(v)
        for j in range(r):
            for i in range(n):
                a, b = i / (n - 1) * 2 - 1, j / (r - 1) * 2 - 1
                puff = max(0, 1 - a ** 4) ** .5 * max(0, 1 - abs(b) ** 5) ** .6
                x = a * W * (1 - .06 * (1 - abs(b) ** 6) + .03 * (abs(b) > .92))
                wr = .0025 * math.sin(i * 1.7 + j * .9) * (abs(b) > .6)
                v.append((x, side * (D * puff + .0015 + wr * puff), H * (b + 1)))
                uv.append((i / (n - 1) if side < 0 else 1 - i / (n - 1), j / (r - 1)))
        for j in range(r - 1):
            for i in range(n - 1):
                q = [s + j * n + i, s + j * n + i + 1, s + (j + 1) * n + i + 1, s + (j + 1) * n + i]
                f.append(q if side < 0 else q[::-1])
    me = bpy.data.meshes.new("pack")
    me.from_pydata(v, [], f)
    u = me.uv_layers.new()
    for p in me.polygons:
        p.use_smooth = True
        for li in p.loop_indices:
            u.data[li].uv = uv[me.loops[li].vertex_index]
    o = bpy.data.objects.new("pack", me)
    bpy.context.scene.collection.objects.link(o)
    me.materials.append(material(label(key), .55))


def shoot(name, look_from, px=256):
    s = bpy.context.scene
    pts = np.array([o.matrix_world @ v.co for o in s.objects if o.type == "MESH" for v in o.data.vertices])
    d = Vector(look_from).normalized()
    rot = (-d).to_track_quat("-Z", "Y")
    R = np.array(rot.to_matrix())
    q = pts @ R
    lo, hi = q.min(0), q.max(0)
    c = bpy.data.cameras.new("c")
    c.type = "ORTHO"
    c.ortho_scale = float(max(hi[0] - lo[0], hi[1] - lo[1])) * 1.06
    o = bpy.data.objects.new("c", c)
    s.collection.objects.link(o)
    o.rotation_euler = rot.to_euler()
    o.location = Vector(R @ np.array(((lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, hi[2] + 1)))
    s.camera = o
    w = bpy.data.worlds.new("w")
    s.world = w
    w.use_nodes = True
    w.node_tree.nodes["Background"].inputs[0].default_value = (.82, .85, .9, 1)
    w.node_tree.nodes["Background"].inputs[1].default_value = .75
    l = bpy.data.lights.new("l", "SUN")
    l.energy, l.angle = 2.6, .3
    lo_ = bpy.data.objects.new("l", l)
    s.collection.objects.link(lo_)
    lo_.rotation_euler = Vector((.5, .75, -.9)).to_track_quat("-Z", "Y").to_euler()
    s.render.engine = "CYCLES"
    s.cycles.samples = 32
    s.cycles.use_denoising = False
    s.render.film_transparent = True
    s.render.resolution_x = s.render.resolution_y = px * 2
    s.view_settings.view_transform = "Standard"
    s.render.image_settings.color_mode = "RGBA"
    s.render.filepath = "/tmp/shop_%s.png" % name
    bpy.ops.render.render(write_still=True)
    Image.open(s.render.filepath).resize((px, px), Image.LANCZOS).save(os.path.join(SHOP, name + ".png"))


def fresh():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def shop(only):
    os.makedirs(SHOP, exist_ok=True)
    want = lambda n: not only or any(n.startswith(o) for o in only)
    for name, model, pic, eye in (("toy_ball", "PetBall", "pet_toys", (.5, -1, .5)), ("toy_bone", "PetBone", "pet_toys", (1, -.55, .9)), ("toy_bell", "PetBell", "pet_toys", (.5, -1, .5)),
                                  ("toy_mouse", "PetMouse", "pet_toys", (1, -.8, .7)), ("toy_rope", "PetRope", "pet_goods", (1, -.7, 1.1)), ("toy_disc", "PetDisc", "pet_goods", (.3, -1, 1.1)),
                                  ("toy_wand", "PetWand", "pet_goods", (1, -.6, 1.2)), ("toy_fish", "PetFish", "pet_goods", (1, -.5, 1.0)), ("bowl_plain", "PetBowl", "pet_toys", (.3, -1, .75)),
                                  ("bowl_stone", "PetBowlStone", "pet_goods", (.3, -1, .75)), ("bowl_steel", "PetBowlSteel", "pet_goods", (.3, -1, .75)), ("bowl_feeder", "PetFeeder", "pet_goods", (.55, -1, .55))):
        if want(name):
            fresh()
            bpy.ops.import_scene.fbx(filepath=os.path.join(OUT, model + ".fbx"))
            m = material(os.path.join(OUT, pic + ".jpg"))
            for o in bpy.data.objects:
                if o.type == "MESH":
                    o.data.materials.clear()
                    o.data.materials.append(m)
            shoot(name, eye)
    for style in ("brown", "black", "tooled", "plaid", "navy", "blanket", "rose"):
        for kind, folder, model, eye in (("saddlebag", "Things", "PetPouch", (.8, -1, .75)), ("backpack", "Bags", "PetPackF", (.75, 1, .35))):
            if want("%s_%s" % (kind, style)):
                fresh()
                bpy.ops.import_scene.fbx(filepath=os.path.join(PETS, folder, model + ".fbx"))
                m = material(os.path.join(PETS, "Bags", "bag_%s.jpg" % style))
                for o in bpy.data.objects:
                    if o.type == "MESH":
                        o.data.materials.clear()
                        o.data.materials.append(m)
                shoot("%s_%s" % (kind, style), eye)
    for key in PACKS:
        if want(key):
            fresh()
            pack(key)
            shoot(key, (.35, -1, .18))


def main():
    only = ARGS[ARGS.index("--pictures") + 1].split(",") if "--pictures" in ARGS else None
    if only is None or only == ["none"]:
        fresh()
        picture()
        models()
    shop(only)
    sys.stdout.flush()
    os._exit(0)


main()
