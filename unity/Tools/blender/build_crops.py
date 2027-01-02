"""Makes every plant of the ranch garden and Frank's Garden Center (backlog B1508):

  Assets/Ranch/Art/Textures/garden_plants_atlas.png   the one picture sheet every plant uses (plant_paint.py)
  Assets/Backlog/Resources/Crops/ID.fbx               a full bed of the plant: ID_plant, and ID_fruit shown at harvest
  Assets/Economy/Resources/Icons/g_ID.png             the picked crop, for the shop and bag cards
                             .../seed_ID.png          its seed packet
                             .../start_ID.png         a potted starter plant
  Assets/World/Art/Textures/Town/seed_packets_diff.jpg    packet fronts for the racks in Frank's shop

The plants' ids and names come from Assets/Economy/Scripts/Plants.cs. No outside art.
Run:  python -I Tools/blender/build_crops.py -- <unity/Assets> <work dir> [--only id,id] [--no-icons] [--part 0/4]
--part splits the slow picture making over several runs; run it without --part last (it skips pictures already in the
work dir) to make the packets.
"""
import math, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
from mathutils import Matrix, Vector
from PIL import Image, ImageDraw, ImageFilter, ImageFont
import plant_kit as K
import plant_paint

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS, WORK = argv[0], argv[1]
ONLY = argv[argv.index("--only") + 1].split(",") if "--only" in argv else None
PART = tuple(map(int, argv[argv.index("--part") + 1].split("/"))) if "--part" in argv else None
ICONS = os.path.join(ASSETS, "Economy", "Resources", "Icons")
CROPS = os.path.join(ASSETS, "Backlog", "Resources", "Crops")
SHEET = os.path.join(ASSETS, "Ranch", "Art", "Textures", "garden_plants_atlas.png")
PACKETS = os.path.join(ASSETS, "World", "Art", "Textures", "Town", "seed_packets_diff.jpg")
FONT = next((os.path.join(d, f) for d, _, fs in os.walk(os.path.join(ASSETS, "Fonts")) for f in fs if f.lower().endswith((".ttf", ".otf"))), None)
PCOLS, PROWS = 9, 7              # cells of the packet sheet; shop_goods.py uses the same numbers


def catalog():
    src = open(os.path.join(ASSETS, "Economy", "Scripts", "Plants.cs"), encoding="utf-8").read()
    rows = re.findall(r'P\((\d+), "(\w+)", "([^"]+)", "([^"]+)", "([^"]+)", (\w), (\d+), (\d+), (\d+), (\d+), (\d+)', src)
    return [dict(n=int(r[0]), id=r[1], title=r[2], kind=r[5], starter=int(r[10])) for r in rows]


def material(path):
    m = bpy.data.materials.get(K.MAT) or bpy.data.materials.new(K.MAT)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Roughness"].default_value = 0.62
    t = nt.nodes.new("ShaderNodeTexImage")
    t.image = bpy.data.images.load(path)
    nt.links.new(t.outputs["Color"], b.inputs["Base Color"])
    g = nt.nodes.new("ShaderNodeMath")
    g.operation = 'GREATER_THAN'
    g.inputs[1].default_value = 0.42
    nt.links.new(t.outputs["Alpha"], g.inputs[0])
    nt.links.new(g.outputs[0], b.inputs["Alpha"])


def wipe():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    for me in list(bpy.data.meshes):
        bpy.data.meshes.remove(me)


def shoot(path, look=(0.45, -1.0, 0.5), size=256):
    sc = bpy.context.scene
    bpy.context.view_layer.update()
    pts = [o.matrix_world @ v.co for o in sc.objects if o.type == "MESH" for v in o.data.vertices]
    d = Vector(look).normalized()
    cd = bpy.data.cameras.new("c")
    cd.type = "ORTHO"
    cam = bpy.data.objects.new("c", cd)
    sc.collection.objects.link(cam)
    q = (-d).to_track_quat("-Z", "Y")
    right, up = q @ Vector((1, 0, 0)), q @ Vector((0, 1, 0))
    xs, ys = [p.dot(right) for p in pts], [p.dot(up) for p in pts]
    mid = right * (min(xs) + max(xs)) / 2 + up * (min(ys) + max(ys)) / 2
    cam.location, cam.rotation_mode = mid + d * 6, "QUATERNION"
    cam.rotation_quaternion = q
    cd.ortho_scale = max(max(xs) - min(xs), max(ys) - min(ys)) * 1.08
    sc.camera = cam
    for loc, e, col in (((3, -4, 6), 3.0, (1, 0.96, 0.9)), ((-5, -3, 2), 0.9, (0.85, 0.9, 1))):
        ld = bpy.data.lights.new("l", "SUN")
        ld.energy, ld.color, ld.angle = e, col, math.radians(12)
        lo = bpy.data.objects.new("l", ld)
        sc.collection.objects.link(lo)
        lo.rotation_euler = (-Vector(loc).normalized()).to_track_quat("-Z", "Y").to_euler()
    sc.render.resolution_x = sc.render.resolution_y = size
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


def setup():
    sc = bpy.context.scene
    sc.render.engine, sc.cycles.samples, sc.cycles.use_denoising = "CYCLES", 40, False
    sc.cycles.transparent_max_bounces = 64
    sc.render.film_transparent = True
    sc.render.image_settings.file_format, sc.render.image_settings.color_mode = "PNG", "RGBA"
    sc.view_settings.view_transform = "Standard"
    w = bpy.data.worlds.new("w")
    w.use_nodes = True
    w.node_tree.nodes["Background"].inputs[0].default_value = (0.8, 0.86, 0.95, 1)
    w.node_tree.nodes["Background"].inputs[1].default_value = 0.7
    sc.world = w


# ------------------------------------------------------------------ the picked crop
PILES = {   # fruit kind, places (x, y, z, axis)
    "tomato": ("tomato", [(-0.045, 0, 0.03, (0.2, -0.3, 1)), (0.042, 0.01, 0.03, (-0.3, -0.2, 1)), (0, -0.05, 0.03, (0.1, -0.6, 0.8))]),
    "cucumber": ("cucumber", [(-0.02, 0.09, 0.02, (0.25, 1, 0)), (0.05, 0.085, 0.02, (0.4, 1, 0))]),
    "zucchini": ("zucchini", [(-0.03, 0.1, 0.02, (0.3, 1, 0)), (0.05, 0.09, 0.02, (0.5, 1, 0))]),
    "pepper": ("pepper", [(-0.045, 0, 0.085, (0, 0, 1)), (0.045, 0.01, 0.085, (0.1, 0, 1)), (0.0, -0.075, 0.085, (0, -0.15, 1))]),
    "chili": ("chili", [(-0.04 + i * 0.022, 0.05 - (i % 2) * 0.012, 0.01, (0.2 * i - 0.4, 1, 0)) for i in range(5)]),
    "eggplant": ("eggplant", [(-0.04, 0.08, 0.044, (0.15, 1, 0)), (0.06, 0.075, 0.044, (0.35, 1, 0))]),
    "onion": ("onion", [(-0.045, 0, 0.034, None), (0.045, 0.01, 0.034, (0.3, 0.1, 1)), (0, -0.065, 0.036, (0.2, -0.8, 0.7))]),
    "garlic": ("garlic", [(-0.034, 0, 0.02, None), (0.034, 0.01, 0.02, (0.2, 0, 1)), (0, -0.05, 0.027, (0.3, -1, 0.35))]),
    "leek": ("leek", [(-0.03 + i * 0.034, -0.1, 0.017, (0.12 * (i - 1), 1, 0)) for i in range(3)]),
    "potato": ("potato", [(-0.05, 0, 0.034, (1, 0.3, 0)), (0.05, 0.02, 0.034, (0.3, 1, 0)), (0, -0.06, 0.034, (1, -0.4, 0)), (0.0, -0.01, 0.085, (0.7, 0.7, 0))]),
    "sweetpotato": ("yam", [(-0.03, 0, 0.034, (0.3, 1, 0)), (0.045, 0.01, 0.034, (0.6, 1, 0)), (0.01, 0.0, 0.085, (0.9, 0.6, 0))]),
    "corn": ("corn", [(-0.04, 0.09, 0.028, (-0.1, -1, 0)), (0.05, 0.085, 0.028, (0.2, -1, 0))]),
    "peas": ("pod", [(-0.05 + i * 0.018, 0.04 + (i % 3) * 0.008, 0.008 + (i % 2) * 0.008, (0.3 * i - 0.9, 1, 0)) for i in range(7)]),
    "beans": ("bean", [(-0.04 + i * 0.013, 0.065 + (i % 3) * 0.006, 0.006 + (i % 2) * 0.007, (0.12 * i - 0.3, 1, 0)) for i in range(8)]),
    "pumpkin": ("pumpkin", [(0, 0, 0, None)]), "watermelon": ("watermelon", [(0, 0, 0, (1, 0.35, 0.05))]), "cantaloupe": ("cantaloupe", [(-0.07, 0, 0, None), (0.075, -0.02, 0, None)]),
    "squash": ("squash", [(-0.05, 0, 0, None), (0.05, -0.02, 0.05, (0.35, 1, 0.02))]),
}
BERRIES = {"strawberry": (0.0155, 1.0), "blueberry": (0.0085, 1.0), "raspberry": (0.012, 1.0), "blackberry": (0.012, 1.0)}


def basket(p, kind):
    """A little wooden berry basket, heaped."""
    r, _ = BERRIES[kind]
    for a in range(4):
        q = [Vector((math.cos(a * math.pi / 2 + math.pi / 4 + s * math.pi / 2), math.sin(a * math.pi / 2 + math.pi / 4 + s * math.pi / 2), 0)) for s in (0, 1)]
        p.face([q[0] * 0.062, q[1] * 0.062, q[1] * 0.08 + Vector((0, 0, 0.055)), q[0] * 0.08 + Vector((0, 0, 0.055))], "s_wood", [(0, 0), (1, 0), (1, 1), (0, 1)])
    p.part = "fruit"
    n = int(0.0068 / (r * r) * 0.9)
    for layer in range(3):
        for i in range(int(n * (1 - layer * 0.3))):
            a, rr = i * 2.39996 + layer, 0.056 * (1 - layer * 0.24) * math.sqrt((i + 0.5) / (n * (1 - layer * 0.3)))
            p.fruit(kind, (math.cos(a) * rr, math.sin(a) * rr, 0.045 + layer * r * 1.25 + r), 1.0, (p.u(-1, 1), p.u(-1, 1), 0.7))


def picked(p, c):
    pid, kind = c["id"], c["kind"]
    if pid in PILES:
        fk, places = PILES[pid]
        for x, y, z, d in places:
            p.fruit(fk, (x, y, z), 1.0, d, 14)
        return (0.35, -1, 0.75)
    if pid in BERRIES:
        basket(p, pid)
        return (0.35, -1, 0.9)
    if pid in ("beet", "turnip", "radish", "parsnip", "carrot"):
        # a bunch laid down, leaves away from you
        n = 3 if pid != "radish" else 5
        for i in range(n):
            x = (i - (n - 1) / 2) * {"beet": 0.075, "turnip": 0.082, "radish": 0.034, "parsnip": 0.05, "carrot": 0.04}[pid]
            keep = p.M.copy()
            p.M = Matrix.Translation((x, 0, 0.03)) @ Matrix.Rotation(-math.pi / 2 + 0.06, 4, 'X') @ Matrix.Rotation(i * 1.3, 4, 'Z')
            p.fruit(pid, (0, 0, 0), 1.0, (0, 0, 1), 12)
            p.rosette({"beet": "beet", "turnip": "radish", "radish": "radish", "parsnip": "parsnip", "carrot": "fern"}[pid],
                      [(5, 0.28, 0.2 if pid != "radish" else 0.12, 0.09 if pid != "radish" else 0.05, 0.15)], (0, 0, 0.0))
            p.M = keep
        return (0.25, -1, 1.1)
    if kind in "HBO":
        # a tied bunch standing up: stems drawn in at the tie
        many = {"sunflower": 1, "rose": 2, "dahlia": 2, "lily": 2, "oats": 3, "alfalfa": 3, "lavender": 2, "chives": 3}.get(pid, 4)
        make = K.PLANTS[pid][2]
        if pid == "sunflower":
            p.part = "fruit"
            for x, z, s in ((-0.09, 0.0, 1.0), (0.1, 0.03, 0.92), (0.0, 0.17, 0.96)):
                p.tube([(0.02 * (1 if x > 0 else -1), 0.02, -0.34), (x * 0.6, 0.02, -0.12), (x, 0.0, z)], 0.007, "s_stem", 6)
                p.bloom("f_sunflower", (x, -0.03 - z * 0.05, z), 0.22 * s, (x * 1.2, -1, 0.25), 0.07, 14)
                p.card("heart", (x * 0.5, 0.0, -0.13), 2.6 if x < 0 else -2.6, 1.0, 0.16, 0.13, 0.5)
            return (0.1, -1, 0.15)
        for i in range(many):
            a = i * 2 * math.pi / many
            p.M = Matrix.Translation((math.cos(a) * 0.012 * (many > 1), math.sin(a) * 0.012 * (many > 1), 0)) @ Matrix.Rotation(0.13 * (many > 1), 4, Vector((-math.sin(a), math.cos(a), 0))) @ Matrix.Rotation(a if pid != "daffodil" else 0.0, 4, 'Z')
            make(p)
        p.M = Matrix.Identity(4)
        p.turned((0, 0, 0.045), [(0.019, -0.008), (0.021, 0), (0.019, 0.008)], "s_twine", 14)
        p.tube([(0, 0, -0.05), (0, 0, 0.05)], 0.013, "s_straw" if pid == "oats" else "s_stem", 9, 0.016)
        return (0.3, -1, 0.35)
    if pid in ("broccoli", "cauliflower"):
        # the cut head in a collar of its leaves
        p.rosette("broccoli", [(7, 0.95, 0.17, 0.12, 0.2), (6, 0.6, 0.15, 0.11, 0.1)], (0, 0, 0), 3)
        p.part = "fruit"
        p.fruit(pid, (0, 0, 0.045), 1.9)
        return (0.3, -1, 0.95)
    # whole heads and bunches of leaves
    K.PLANTS[pid][2](p)
    return (0.3, -1, 0.75)


# ------------------------------------------------------------------ packets
INK = {"V": (44, 92, 48), "F": (150, 36, 52), "H": (66, 104, 66), "B": (110, 52, 120), "O": (146, 98, 36)}


def packet_front(c, W=408, H=584):
    """The front of a seed packet: name band, the crop's picture on a pale ground, and a small line below."""
    ink = INK[c["kind"]]
    im = Image.new("RGB", (W, H), (240, 232, 208))
    d = ImageDraw.Draw(im)
    for y in range(H):                                                   # paper, a little darker to the foot
        k = 1 - 0.06 * y / H
        d.line([(0, y), (W, y)], fill=tuple(int(v * k) for v in (243, 235, 212)))
    d.rectangle([0, 0, W, 118], fill=ink)
    d.rectangle([12, 130, W - 12, H - 74], outline=ink, width=4)
    size = 66
    while True:
        f = ImageFont.truetype(FONT, size)
        try:
            f.set_variation_by_name("Bold")
        except Exception:
            pass
        tw = d.textlength(c["title"], font=f)
        if tw < W - 40 or size < 24:
            break
        size -= 2
    d.text(((W - tw) / 2, 59), c["title"], font=f, fill=(250, 244, 224), anchor="lm")
    pic = Image.open(os.path.join(WORK, "g_%s.png" % c["id"])).convert("RGBA")
    pic = pic.crop(pic.getbbox())
    k = min((W - 48) / pic.width, (H - 240) / pic.height)
    pic = pic.resize((max(1, int(pic.width * k)), max(1, int(pic.height * k))), Image.LANCZOS)
    sh = Image.new("RGBA", im.size, (0, 0, 0, 0))
    at = ((W - pic.width) // 2, 130 + (H - 204 - pic.height) // 2)
    sh.paste((70, 56, 36, 110), (at[0] + 8, at[1] + 10), pic.split()[3])
    im.paste(Image.alpha_composite(im.convert("RGBA"), sh.filter(ImageFilter.GaussianBlur(7))).convert("RGB"))
    im.paste(pic, at, pic)
    f = ImageFont.truetype(FONT, 30)
    d.text((W / 2, H - 38), "Frank's Garden Center", font=f, fill=ink, anchor="mm")
    return im


def packet_icon(front):
    """The packet standing up at a slight angle, with its folded top and a soft shadow."""
    S = 768
    W, H = 420, 640
    face = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(face)
    d.rounded_rectangle([0, 0, W - 1, H - 1], 10, fill=(228, 220, 196, 255))
    face.paste(front.resize((W, H - 40)), (0, 36))
    d.line([(0, 36), (W, 36)], fill=(150, 140, 116, 255), width=3)
    light = Image.new("L", (W, H))
    light.putdata([int(255 * min(1, max(0, 0.5 + 0.5 * math.cos((x / W - 0.3) * 3.0)))) for y in range(1) for x in range(W)] * H)
    face = Image.composite(face, Image.composite(face, Image.new("RGBA", face.size, (60, 48, 30, 255)), Image.new("L", face.size, 205)), light)
    mask = Image.new("L", (W, H), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, W - 1, H - 1], 10, fill=255)
    face.putalpha(mask)
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    back = Image.new("RGBA", face.size, (0, 0, 0, 0))
    back.paste((206, 196, 168, 255), (0, 0), mask)
    for layer, off in ((back, 10), (face, 0)):
        r = layer.rotate(-6, Image.BICUBIC, expand=True)
        im.alpha_composite(r, ((S - r.width) // 2 + off, (S - r.height) // 2 + off // 2))
    out = im.resize((256, 256), Image.LANCZOS)
    return out


# ------------------------------------------------------------------ run
def main():
    os.makedirs(WORK, exist_ok=True)
    os.makedirs(CROPS, exist_ok=True)
    cat = catalog()
    missing = [c["id"] for c in cat if c["id"] not in K.PLANTS] + [i for i in K.PLANTS if i not in {c["id"] for c in cat}]
    assert not missing, missing
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sheet = plant_paint.Sheet(os.path.join(WORK, "sheet"))
    if not os.path.exists(os.path.join(WORK, "sheet.json")):
        sheet.save(os.path.join(WORK, "sheet"))
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world"))
    from goods_pictures import calm                                          # B2566: duller tomatoes, peppers and petals
    dull = calm(sheet.im, 0.24)
    dull.putalpha(sheet.im.convert("RGBA").getchannel("A"))
    dull.save(SHEET, optimize=True)
    material(SHEET)
    setup()
    mine = [c for i, c in enumerate(cat) if (not ONLY or c["id"] in ONLY) and (not PART or i % PART[1] == PART[0])]
    for c in mine:
        pid = c["id"]
        wipe()
        p = K.bed(sheet, pid)
        n = p.tris()
        obs = p.finish(pid)
        lo = min(v.co.z for o in obs for v in o.data.vertices)
        for o in obs:
            o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=os.path.join(CROPS, pid + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                                 bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
        print("CROP", pid, "tris", n, "parts", len(obs), "lowest %.3f" % lo)
        if "--no-icons" in argv:
            continue
        g = os.path.join(WORK, "g_%s.png" % pid)
        if not os.path.exists(g):
            wipe()
            p = K.Plants(sheet, 7 + c["n"], 1.4)
            look = picked(p, c)
            p.finish(pid)
            shoot(g, look, 384)
        st = os.path.join(WORK, "start_%s.png" % pid)
        if c["starter"] and not os.path.exists(st):
            wipe()
            p = K.Plants(sheet, 21 + c["n"], 1.4)
            K.potted(p, pid, (0, 0, 0), start_size(pid), 0.055, c["kind"] == "B", True, 0.5)
            p.finish(pid)
            shoot(st, (0.3, -1, 0.55), 384)
    if PART or "--no-icons" in argv:
        return
    packs = Image.new("RGB", (1024, 1024), (240, 232, 208))
    cw, ch = 1024 // PCOLS, 1024 // PROWS
    for i, c in enumerate(cat):
        front = packet_front(c)
        packs.paste(front.resize((cw, ch), Image.LANCZOS), ((i % PCOLS) * cw, (i // PCOLS) * ch))
        packet_icon(front).save(os.path.join(ICONS, "seed_%s.png" % c["id"]), optimize=True)
        if c["id"] not in ("carrot", "lettuce"):
            Image.open(os.path.join(WORK, "g_%s.png" % c["id"])).resize((256, 256), Image.LANCZOS).save(os.path.join(ICONS, "g_%s.png" % c["id"]), optimize=True)
        if c["starter"]:
            Image.open(os.path.join(WORK, "start_%s.png" % c["id"])).resize((256, 256), Image.LANCZOS).save(os.path.join(ICONS, "start_%s.png" % c["id"]), optimize=True)
    packs.save(PACKETS, quality=90)


def start_size(pid):
    """How big a plant stands in its pot, as a share of its size in the garden."""
    return {"corn": 0.2, "sunflower": 0.3, "tomato": 0.4, "cucumber": 0.38, "raspberry": 0.42, "blackberry": 0.42, "pumpkin": 0.5, "squash": 0.5, "watermelon": 0.5,
            "cantaloupe": 0.5, "zucchini": 0.5, "rose": 0.6, "blueberry": 0.6, "eggplant": 0.5, "pepper": 0.55, "chili": 0.55, "cauliflower": 0.5, "broccoli": 0.5, "cabbage": 0.5,
            "kale": 0.55, "dahlia": 0.6, "lily": 0.65, "zinnia": 0.7, "poppy": 0.65, "daisy": 0.7, "dill": 0.6, "celery": 0.6, "leek": 0.6, "chard": 0.6, "lavender": 0.7, "rosemary": 0.75}.get(pid, 0.8)


main()
