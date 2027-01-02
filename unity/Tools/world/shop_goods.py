"""Realistic shop goods (B511): what each shop sells, on its shelves, walls, tables and counter.

Imported by build_town_art.py (run inside Blender's Python). Goods are CC0 Poly Haven models (decimated) plus
goods drawn here (saddles from the paint horse, bridles, garments, hats, books, labeled sacks, jars and tins).
Every good shares ONE material, "pg_goods", over one 2048 texture atlas (color, normal and a metal/smoothness
mask), so a shop's goods add one draw call and about 5 MB of textures in all.

Shop room coordinates come from build_town_art.house(): room centered on 0, door wall at -y, back wall at +y,
floor at FLOOR, counter across y = 2.3.
"""
import bpy, bmesh, json, math, os, random
from mathutils import Vector, Matrix
from PIL import Image, ImageDraw, ImageFont, ImageFilter, ImageOps

import goods_pictures as gp

FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
SERIF = "/usr/share/fonts/truetype/crosextra/Caladea-Bold.ttf"
A, G = 2048, 12                       # atlas size and cells per side
CELL = A // G                         # px per cell
MAT = "pg_goods"
STATS = {}
BRIDLE_BUST = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "bridle_bust.json")))
# Triangle budget (iPad 9th gen, 3 GB, B233): turned shapes drawn here get this share of their sides. The scanned goods get
# the budget listed here in full: at a fifth of their old one they came out as torn scraps nobody could name (B1899: a bucket was a ring of
# splinters, a fuel can a heap of black shreds), and only the shops near you are loaded.
SIDE_SCALE = 0.42
SEAT = lambda *a, **k: None         # build_town_art.seat_at, set by the builder: the sit points of seats drawn here

# key: (Poly Haven id, triangle budget, metal, smoothness)
ASSETS = {
    "apple": ("food_apple_01", 56, 0, 0.5), "lemon": ("lemon", 44, 0, 0.5), "lime": ("food_lime_01", 40, 0, 0.5),
    "pear": ("food_pears_asian_01", 120, 0, 0.45), "bananas": ("bananas", 240, 0, 0.35), "yam": ("sweet_potato", 40, 0, 0.2),
    "croissant": ("croissant", 56, 0, 0.35), "buns": ("hamburger_buns", 150, 0, 0.3), "cake": ("carrot_cake", 200, 0, 0.3),
    "cheese": ("CheeseBox_01", 100, 0, 0.2), "cans": ("russian_food_cans_01", 110, 0.6, 0.5), "cartons": ("long_life_food", 170, 0, 0.3),
    "gallon": ("plastic_bottle_gallon", 120, 0, 0.55), "jug": ("jug_01", 170, 0, 0.6), "plate": ("carved_wooden_plate", 60, 0, 0.3),
    "bowl": ("wooden_bowl_02", 110, 0, 0.3), "bowl_big": ("wooden_bowl_01", 110, 0, 0.3), "enamel": ("pot_enamel_01", 230, 0, 0.55),
    "crock": ("ceramic_pot", 160, 0, 0.45), "basket": ("wicker_basket_02", 220, 0, 0.15), "bucket": ("wooden_bucket_02", 560, 0, 0.2),
    "crate": ("wooden_crate_02", 130, 0, 0.15), "tray": ("seeding_tray_01", 250, 0, 0.3), "clay_pot": ("planter_pot_clay", 100, 0, 0.2),
    "plant": ("potted_plant_04", 300, 0, 0.3), "compost": ("compost_bag_02", 150, 0, 0.35), "can_water": ("watering_can_metal_01", 230, 0.8, 0.45),
    "gloves": ("garden_gloves_01", 170, 0, 0.15), "spade": ("rusted_spade_01", 130, 0.5, 0.35), "sprinkler": ("garden_sprinkler_01", 260, 0.3, 0.5),
    "planter": ("planter_box_01", 400, 0, 0.2), "jerry": ("plastic_jerrycan", 180, 0, 0.45), "jerry_metal": ("metal_jerrycan_green", 300, 0.6, 0.45),
    "cleaner": ("leather_cleaner_can", 60, 0.7, 0.5), "toolbox": ("metal_toolbox", 400, 0.7, 0.45), "hatchet": ("hatchet", 110, 0.5, 0.4),
    "saw": ("handsaw_wood", 80, 0.6, 0.45), "hammer": ("cross_pein_hammer", 64, 0.5, 0.4), "sledge": ("sledgehammer_01", 80, 0.5, 0.35),
    "crowbar": ("crowbar_01", 60, 0.8, 0.4), "oil_tin": ("oil_tin", 70, 0.7, 0.45), "oil_can": ("small_oil_can_01", 170, 0.8, 0.5),
    "tape": ("measuring_tape_01", 110, 0.2, 0.5), "mallet": ("wooden_hammer_01", 64, 0, 0.25), "lamp": ("vintage_oil_lamp", 300, 0.7, 0.6),
    "bucket_hat": ("fishermans_hat", 300, 0, 0.1), "boots_rubber": ("rubber_boots", 640, 0, 0.45), "horse_bust": ("horse_head", 380, 0, 0.45),
    "statue": ("horse_statue_01", 420, 0.9, 0.6), "frame": ("fancy_picture_frame_01", 60, 0.4, 0.5), "photo": ("standing_picture_frame_01", 44, 0.2, 0.5),
    "clock": ("wall_clock", 100, 0.2, 0.5), "binder": ("binder_notebook", 420, 0, 0.3), "medbox": ("medical_box", 200, 0, 0.45),
    "medtape": ("medical_tape", 48, 0, 0.3), "bleach": ("bleach_bottle", 100, 0, 0.5), "spray": ("multi_cleaner_bottle", 110, 0, 0.55),
    "watch": ("pocket_watch", 120, 0.9, 0.75), "brass_a": ("brass_vase_03", 110, 0.9, 0.65), "brass_b": ("brass_vase_04", 110, 0.9, 0.65),
    "vase": ("ceramic_vase_01", 150, 0, 0.7), "vase_old": ("antique_ceramic_vase_01", 150, 0, 0.65),
}


# ====================================================================== textures drawn here
def _font(size, serif=False):
    return ImageFont.truetype(SERIF if serif else FONT, size)


def _noise(size, base, amp, seed, blur=0.6):
    rnd = random.Random(seed)
    im = Image.new("RGB", (size, size), base)
    px = im.load()
    for y in range(size):
        for x in range(size):
            d = rnd.randint(-amp, amp)
            r, g, b = base
            px[x, y] = (max(0, min(255, r + d)), max(0, min(255, g + d)), max(0, min(255, b + d)))
    return im.filter(ImageFilter.GaussianBlur(blur))


def _plaid(c1, c2, c3, seed):
    S = 256
    im = _noise(S, c1, 10, seed)
    d = ImageDraw.Draw(im, "RGBA")
    for k in range(0, S, 64):
        d.rectangle([k + 10, 0, k + 34, S], fill=c2 + (150,))
        d.rectangle([0, k + 10, S, k + 34], fill=c2 + (150,))
        d.rectangle([k + 48, 0, k + 51, S], fill=c3 + (200,))
        d.rectangle([0, k + 48, S, k + 51], fill=c3 + (200,))
    return im


def _twill(base, seed):
    S = 256
    im = _noise(S, base, 14, seed, 0.4)
    d = ImageDraw.Draw(im, "RGBA")
    for k in range(-S, S, 5):
        d.line([(k, S), (k + S, 0)], fill=(255, 255, 255, 26), width=1)
    return im


def _rib(base, seed):
    S = 256
    im = _noise(S, base, 8, seed)
    d = ImageDraw.Draw(im, "RGBA")
    for k in range(0, S, 8):
        d.rectangle([k, 0, k + 2, S], fill=(0, 0, 0, 30))
    return im


def _columns(items, draw):
    """A cell split into len(items) vertical strips, each drawn by draw(d, box, item)."""
    S = 512
    im = Image.new("RGB", (S, S), (200, 200, 200))
    d = ImageDraw.Draw(im)
    w = S / len(items)
    for i, it in enumerate(items):
        draw(d, (int(i * w), 0, int((i + 1) * w), S), it)
    return im


# Painted trade boards over the back shelves (B511: the walls say what the shop sells). Six boards per atlas block.
TRADE_SIGNS = {
    "garden": ("SEEDS  ·  PLANTS  ·  TOOLS", (40, 80, 45)), "feed": ("FEED  ·  HAY  ·  GRAIN", (110, 35, 30)),
    "treats": ("HORSE TREATS & FEED", (120, 40, 60)), "tack": ("SADDLES  ·  BRIDLES  ·  TACK", (70, 40, 25)),
    "clothing": ("WESTERN WEAR  ·  BOOTS", (35, 55, 95)), "equipment": ("HARDWARE  ·  RANCH TOOLS", (45, 45, 50)),
    "farrier": ("HORSESHOES  ·  FARRIER", (60, 50, 45)), "general": ("GENERAL MERCHANDISE", (95, 30, 30)),
    "sales": ("HORSES BOUGHT & SOLD", (40, 70, 50)), "breeding": ("STUD SERVICE  ·  FOALS", (70, 45, 30)),
    "vet": ("VETERINARY CARE", (30, 85, 110)), "bakery": ("FRESH BAKED DAILY", (130, 70, 30)),
    "cafe": ("COFFEE  ·  CAKES  ·  LUNCH", (75, 45, 35)), "diner": ("HOT MEALS  ·  OPEN LATE", (140, 30, 30)),
    "grocery": ("GROCERIES  ·  FRESH PRODUCE", (45, 95, 45)), "jewelry": ("FINE JEWELRY  ·  WATCHES", (25, 25, 45)),
    "books": ("BOOKS  ·  MAPS  ·  PAPERS", (60, 35, 70)), "gifts": ("GIFTS & KEEPSAKES", (110, 60, 90)),
    "fish": ("FRESH FISH  ·  DAILY CATCH", (30, 70, 100)),
}
BOARD_ROWS = 7          # painted boards per atlas cell (7 x 146 px); 3 cells hold 21 trades
SIGN_ORDER = sorted(TRADE_SIGNS)


# B1190 (user: "Vary font and design of all shop and business signs", inside too): each trade's board has its own
# lettering and paint (Tools/world/sign_styles.py), in the spirit of the shop's name board outside.
TRADE_LOOKS = {
    "garden": ("slab", "berkshire"), "feed": ("western", "sancreek"), "treats": ("script", "shrikhand"), "tack": ("western", "rye"),
    "clothing": ("gilt", "abril"), "equipment": ("slab", "germania"), "farrier": ("western", "peralta"), "general": ("slab", "emblema"),
    "sales": ("gilt", "cinzel"), "breeding": ("gilt", "yeseva"), "vet": ("enamel", "bungeeinline"), "bakery": ("script", "pacifico"),
    "cafe": ("script", "yellowtail"), "diner": ("enamel", "bungeeshade"), "grocery": ("plain", "ranchers"), "jewelry": ("gilt", "limelight"),
    "books": ("gilt", "marcellus"), "gifts": ("script", "playball"), "fish": ("enamel", "chango"),
}


def _trade_look(nm):
    style, fk = TRADE_LOOKS.get(nm, ("slab", "emblema"))
    col = TRADE_SIGNS[nm][1]
    look = dict(style=style, font=fk, paint="cream", ink="cream", shadow="black", wear=0.6, scale=1.25)
    if style == "western":
        look.update(paint=(190, 160, 120), ink="brown")
    elif style == "gilt":
        look.update(ink="gold")
    elif style == "script":
        look.update(ink=col, outline="white", paint={"treats": "blush", "bakery": "butter", "cafe": "robin", "gifts": "mint"}[nm])
    elif style in ("enamel", "plain"):
        look.update(paint="enamel", ink=col)
    import sign_styles
    if style not in ("western", "script", "enamel", "plain"):    # paint the board in the trade's own color
        sign_styles.PAINT.setdefault("trade_" + nm, col)
        look["paint"] = "trade_" + nm
    return look


def _trade_boards(names):
    """BOARD_ROWS painted boards stacked in one square image (each 1024 x 146)."""
    import sign_styles
    S = 1024
    H = S // BOARD_ROWS
    im = Image.new("RGB", (S, S), (60, 45, 30))
    for k, nm in enumerate(names):
        text, col = TRADE_SIGNS[nm]
        look = _trade_look(nm)
        if look["style"] == "script":          # scripts are lettered in upper and lower case, never all capitals
            text = " ".join(w if w in ("&", "·") else w.capitalize() for w in text.split(" "))
        im.paste(sign_styles.draw(text, look, S, H, seed="inside"), (0, k * H))
    return im


def _trade_prints():
    """Four framed prints that say what a shop sells, 2 x 2 (original, procedural): a horse's head, a show rosette,
    a still life of bread and wheat, a bouquet in a jug."""
    S, h = 512, 256
    im = Image.new("RGB", (S, S))
    d = ImageDraw.Draw(im)
    rnd = random.Random(47)
    bgs = [(196, 182, 150), (40, 62, 52), (92, 70, 52), (150, 168, 176)]
    for k in range(4):
        x0, y0 = (k % 2) * h, (k // 2) * h
        b = bgs[k]
        for y in range(h):                                   # soft vignette background
            t = abs(y - h / 2) / (h / 2)
            d.line([(x0, y0 + y), (x0 + h, y0 + y)], fill=tuple(int(c * (1 - 0.25 * t)) for c in b))
        if k == 0:                                           # bay horse head in profile, white blaze
            def smooth(pts, n=6):
                out = []
                for i in range(len(pts)):
                    p0, p1, p2, p3 = pts[i - 1], pts[i], pts[(i + 1) % len(pts)], pts[(i + 2) % len(pts)]
                    for j in range(n):
                        t = j / n
                        out.append(tuple(0.5 * (2 * p1[c] + (-p0[c] + p2[c]) * t + (2 * p0[c] - 5 * p1[c] + 4 * p2[c] - p3[c]) * t * t
                                                + (-p0[c] + 3 * p1[c] - 3 * p2[c] + p3[c]) * t ** 3) for c in (0, 1)))
                return [(x0 + x, y0 + y) for x, y in out]
            c, dk = (122, 64, 32), (58, 30, 16)
            head = [(66, 256), (78, 170), (98, 112), (124, 72), (150, 56), (176, 70), (196, 104), (214, 140), (218, 160),
                    (206, 172), (184, 170), (162, 160), (148, 168), (140, 200), (150, 256)]
            d.polygon(smooth(head), fill=c)
            d.polygon(smooth([(132, 66), (136, 28), (152, 58)], 4), fill=c)                       # ear
            d.polygon(smooth([(60, 256), (70, 170), (92, 108), (120, 68), (130, 64), (104, 116), (84, 180), (76, 256)], 4), fill=dk)  # mane
            d.polygon(smooth([(150, 64), (160, 62), (198, 118), (212, 150), (204, 152), (186, 118)], 4), fill=(232, 224, 210))  # blaze
            d.polygon(smooth([(140, 140), (162, 150), (176, 136), (160, 128)], 4), fill=(104, 54, 26))  # cheek shade
            d.ellipse([x0 + 150, y0 + 92, x0 + 162, y0 + 101], fill=(20, 12, 8))                  # eye
            d.ellipse([x0 + 202, y0 + 148, x0 + 211, y0 + 157], fill=(40, 22, 14))               # nostril
            d.line([(x0 + 206, y0 + 167), (x0 + 192, y0 + 166)], fill=(50, 26, 14), width=2)      # mouth
            d.line([(x0 + 140, y0 + 74), (x0 + 152, y0 + 160)], fill=(70, 44, 30), width=5)       # halter
            d.line([(x0 + 176, y0 + 128), (x0 + 152, y0 + 140)], fill=(70, 44, 30), width=5)
        elif k == 1:                                         # blue rosette with tails
            cx, cy = x0 + 128, y0 + 105
            d.polygon([(cx - 30, cy + 30), (cx - 55, cy + 140), (cx - 35, cy + 128), (cx - 22, cy + 145), (cx - 5, cy + 35)], fill=(30, 70, 170))
            d.polygon([(cx + 30, cy + 30), (cx + 55, cy + 140), (cx + 35, cy + 128), (cx + 22, cy + 145), (cx + 5, cy + 35)], fill=(30, 70, 170))
            for r, col in ((75, (40, 85, 190)), (58, (230, 225, 210)), (50, (35, 75, 175)), (30, (215, 175, 70))):
                pts = [(cx + math.cos(a) * (r + (5 if j % 2 else 0)), cy + math.sin(a) * (r + (5 if j % 2 else 0)))
                       for j, a in enumerate(2 * math.pi * q / 36 for q in range(36))]
                d.polygon(pts, fill=col)
            d.ellipse([cx - 14, cy - 14, cx + 14, cy + 14], fill=(240, 210, 110))
        elif k == 2:                                         # loaves and a wheat sheaf on a table
            d.rectangle([x0, y0 + 190, x0 + h, y0 + h], fill=(70, 46, 28))
            for j in range(9):                               # wheat stalks
                a = -0.5 + j * 0.12
                bx, by = x0 + 175, y0 + 190
                tx, ty = bx + math.sin(a) * 140, by - math.cos(a) * 140
                d.line([(bx, by), (tx, ty)], fill=(205, 170, 80), width=3)
                d.ellipse([tx - 6, ty - 18, tx + 6, ty + 6], fill=(220, 180, 85))
            d.ellipse([x0 + 30, y0 + 150, x0 + 150, y0 + 205], fill=(185, 120, 55))
            d.ellipse([x0 + 40, y0 + 155, x0 + 140, y0 + 185], fill=(205, 145, 70))
            for j in range(3):
                d.line([(x0 + 60 + j * 25, y0 + 160), (x0 + 75 + j * 25, y0 + 180)], fill=(235, 205, 150), width=3)
            d.ellipse([x0 + 120, y0 + 168, x0 + 200, y0 + 210], fill=(160, 100, 45))
        else:                                                # bouquet in a stoneware jug
            d.rectangle([x0, y0 + 205, x0 + h, y0 + h], fill=(110, 95, 80))
            d.polygon([(x0 + 100, y0 + 225), (x0 + 95, y0 + 160), (x0 + 110, y0 + 140), (x0 + 146, y0 + 140), (x0 + 161, y0 + 160), (x0 + 156, y0 + 225)], fill=(200, 190, 170))
            d.rectangle([x0 + 100, y0 + 150, x0 + 156, y0 + 158], fill=(60, 80, 130))
            for j in range(16):
                fx, fy = x0 + 128 + rnd.randint(-70, 70), y0 + 95 + rnd.randint(-55, 40)
                d.line([(x0 + 128, y0 + 145), (fx, fy)], fill=(60, 100, 45), width=2)
            for j in range(16):
                fx, fy = x0 + 128 + rnd.randint(-70, 70), y0 + 95 + rnd.randint(-55, 40)
                col = [(220, 60, 70), (245, 230, 120), (240, 240, 235), (190, 110, 200), (240, 140, 60)][j % 5]
                r = rnd.randint(9, 15)
                d.ellipse([fx - r, fy - r, fx + r, fy + r], fill=col)
                d.ellipse([fx - 3, fy - 3, fx + 3, fy + 3], fill=(120, 90, 30))
    return im.filter(ImageFilter.GaussianBlur(0.6))


TRADE_PRINTS = {"tack": (0, 1), "feed": (0, 1), "treats": (0, 1), "sales": (0, 1), "breeding": (0, 1), "vet": (0,),
                "farrier": (0, 1), "equipment": (0, 1), "bakery": (2,), "cafe": (2, 3), "diner": (2,), "grocery": (2, 3),
                "garden": (3,), "gifts": (3, 0), "jewelry": (3,), "books": (0, 3), "clothing": (1, 3), "general": (0, 2, 3),
                "fish": (3,)}


def _town_art(tex_dir, col, row, box=(0.0, 0.0, 1.0, 1.0), size=256):
    """Part of one of the game's own oil paintings (town_art_diff.png, 4 x 4), as the halls and homes hang."""
    im = Image.open(os.path.join(tex_dir, "town_art_diff.png")).convert("RGB")
    t = im.width / 4
    a, b, c, d = box
    return im.crop((int((col + a) * t), int((row + b) * t), int((col + c) * t), int((row + d) * t))).resize((size, size), Image.LANCZOS)


def _still_life(name, seed, size=256):
    """A picture from art_sources/ (rendered from our own and CC0 models) painted over like the game's other oil paintings."""
    import make_art_atlas as aa
    im = aa.finish(aa.paint(aa.source(name), seed, r=2), seed)
    return Image.fromarray((im * 255).astype("uint8")).resize((size, size), Image.LANCZOS)


def _paintings(tex_dir):
    """Four small framed pictures, 2 x 2: a gray horse, hills, a log cabin and a pinto's head (B2516: they were flat cartoons)."""
    im = Image.new("RGB", (512, 512))
    for k, (col, row) in enumerate(((0, 0), (1, 2), (2, 2), (3, 2))):
        im.paste(_town_art(tex_dir, col, row, (0.02, 0.02, 0.98, 0.98)), ((k % 2) * 256, (k // 2) * 256))
    return im


# Chalkboard price lists, by kind of shop (4 boards, 2 x 2 in one block).
CHALK = [
    ("TODAY", ["Saddle pads ...... 12", "Hoof oil ........... 6", "Sweet feed ........ 8", "Carrots .............. 3"]),
    ("FRESH TODAY", ["Apple pie ........... 10", "Pancakes ........... 12", "Hot cocoa .......... 8", "Lemonade ........... 4"]),
    ("THIS WEEK", ["Nails, 1 lb ....... 3", "Boards ............... 5", "Seed packets ..... 2", "Lantern oil ........ 4"]),
    ("JUST IN", ["Felt hats", "Riding boots", "Silver rings", "Picture books"]),
]
CHALK_OF = {"tack": 0, "feed": 0, "treats": 0, "vet": 0, "farrier": 0, "sales": 0, "breeding": 0,
            "bakery": 1, "cafe": 1, "diner": 1, "grocery": 1, "general": 2, "equipment": 2, "garden": 2,
            "clothing": 3, "jewelry": 3, "books": 3, "gifts": 3, "fish": 1}


def _chalkboards():
    S, h = 1024, 512
    im = Image.new("RGB", (S, S), (40, 30, 22))
    d = ImageDraw.Draw(im)
    for k, (title, lines) in enumerate(CHALK):
        x0, y0 = (k % 2) * h, (k // 2) * h
        d.rectangle([x0 + 22, y0 + 22, x0 + h - 22, y0 + h - 22], fill=(38, 44, 40))
        for j in range(40):                                  # chalk dust smears
            r = random.Random(k * 100 + j)
            x, y = x0 + r.randint(30, h - 60), y0 + r.randint(30, h - 40)
            d.line([(x, y), (x + r.randint(20, 60), y + r.randint(-4, 4))], fill=(58, 64, 60), width=r.randint(3, 8))
        import sign_styles
        f = sign_styles.font("fredericka", 64)                     # chalk-drawn capitals (B1190)
        size = 64
        while d.textlength(title, font=f) > h - 96:                # B2370: FRESH TODAY ran over the board's frame
            size -= 2
            f = sign_styles.font("fredericka", size)
        tw = d.textlength(title, font=f)
        d.text((x0 + (h - tw) / 2, y0 + 50 + (64 - size)), title, font=f, fill=(235, 235, 225))
        d.line([(x0 + 80, y0 + 130), (x0 + h - 80, y0 + 130)], fill=(220, 220, 210), width=4)
        f2 = sign_styles.font("kalam", 40)                          # chalk handwriting (B1190)
        for i, ln in enumerate(lines):
            d.text((x0 + 60, y0 + 165 + i * 72), ln, font=f2, fill=(230, 230, 220) if i % 2 == 0 else (240, 225, 160))
    return im.filter(ImageFilter.GaussianBlur(0.7))


# B1961 (user, Dec 30, 2026: "Grocery aisle signs"): the supermarket's hanging aisle boards were blank. The goods atlas
# is full, so their four lettered faces go on the two unused strips of the last trade-board cell, two to a strip.
AISLE_BOARDS = [("CANNED\nGOODS", (36, 84, 52)), ("DAIRY\n& EGGS", (30, 70, 130)), ("BREAD &\nCEREAL", (150, 40, 30)),
                ("SNACKS\n& CANDY", (150, 40, 30))]


def _aisle_board(text, ink, W, H):
    im = Image.new("RGB", (W, H), (244, 240, 226))
    d = ImageDraw.Draw(im)
    d.rectangle([5, 5, W - 6, H - 6], outline=ink, width=5)
    f = _font(54)
    lines = text.split("\n")
    for k, ln in enumerate(lines):
        bb = d.textbbox((0, 0), ln, font=f)
        d.text(((W - (bb[2] - bb[0])) / 2 - bb[0], H / 2 + (k - len(lines) / 2) * 58 + 4), ln, font=f, fill=ink)
    return im


def _aisle_cell():
    """(cell, first free row) of the trade-board cell that holds the aisle boards."""
    return "trade%d" % ((len(SIGN_ORDER) - 1) // BOARD_ROWS), len(SIGN_ORDER) % BOARD_ROWS


def _aisle_sub(k):
    row = _aisle_cell()[1] + k // 2
    rh = (1024 // BOARD_ROWS) / 1024.0
    return ((k % 2) / 2 + 0.006, 1.0 - (row + 1) * rh + 0.004, (k % 2 + 1) / 2 - 0.006, 1.0 - row * rh - 0.004)


SIGNS = ["open", "thanks", "sale", "new", "special", "calendar"]      # 2 x 3 on the "signs" cell


def _signs():
    """Printed shop signs (B511 signage pass): OPEN, thank you, sale, new arrivals, today's special, a wall calendar."""
    W, H = 512, 341
    im = Image.new("RGB", (1024, 1024), (236, 230, 214))
    d = ImageDraw.Draw(im)
    import sign_styles
    def center(k, text, y, size, fill, serif=False):
        x0, y0 = (k % 2) * W, (k // 2) * H
        f = sign_styles.font(serif, size) if isinstance(serif, str) else _font(size, serif)   # B1190: each card its own face
        d.text((x0 + (W - d.textlength(text, font=f)) / 2, y0 + y), text, font=f, fill=fill)
    def field(k, fill, edge):
        x0, y0 = (k % 2) * W, (k // 2) * H
        d.rectangle([x0, y0, x0 + W - 1, y0 + H - 1], fill=fill)
        d.rectangle([x0 + 16, y0 + 16, x0 + W - 17, y0 + H - 17], outline=edge, width=7)
    field(0, (176, 34, 30), (245, 240, 228))
    center(0, "OPEN", 82, 150, (248, 244, 232), "bungeeinline")
    field(1, (236, 228, 204), (36, 84, 52))
    center(1, "Thank You", 40, 104, (36, 84, 52), "lobster")
    center(1, "Come Again", 180, 80, (36, 84, 52), "lobster")
    field(2, (244, 204, 60), (170, 30, 26))
    center(2, "SALE", 66, 150, (170, 30, 26), "shrikhand")
    field(3, (242, 240, 232), (36, 70, 130))
    center(3, "NEW", 34, 120, (36, 70, 130), "germania")
    center(3, "ARRIVALS", 186, 80, (36, 70, 130), "germania")
    field(4, (34, 72, 50), (232, 222, 190))
    center(4, "Today\u2019s", 30, 96, (232, 222, 190), "pacifico")
    center(4, "SPECIAL", 192, 72, (244, 204, 60), "chango")          # B2370: 92 ran off both ends of the card
    # an advertising calendar: a red band and a month of days
    x0, y0 = W, 2 * H
    d.rectangle([x0, y0, x0 + W - 1, y0 + H - 1], fill=(246, 243, 234))
    d.rectangle([x0, y0, x0 + W - 1, y0 + 78], fill=(160, 36, 32))
    center(5, "FEED & SUPPLY CO.", 14, 44, (246, 243, 234), "cinzel")
    f = _font(30)
    for n in range(30):
        cx, cy = x0 + 40 + (n % 7) * 64, y0 + 96 + (n // 7) * 47
        d.text((cx, cy), str(n + 1), font=f, fill=(170, 30, 26) if n % 7 == 0 else (50, 50, 55))
    for j in range(6):
        d.line([(x0 + 24, y0 + 90 + j * 47), (x0 + W - 24, y0 + 90 + j * 47)], fill=(190, 186, 176), width=2)
    return im.filter(ImageFilter.GaussianBlur(0.6))


def _sign_sub(key):
    k = SIGNS.index(key)
    c, r = k % 2, k // 2
    return (c / 2 + 0.008, 1 - (r + 1) * 341 / 1024 + 0.006, (c + 1) / 2 - 0.008, 1 - r * 341 / 1024 - 0.006)


def _sack(text, sub, ink, hessian, seed):
    im = hessian.copy().resize((512, 512))
    d = ImageDraw.Draw(im, "RGBA")
    d.rectangle([60, 150, 452, 380], fill=(240, 232, 210, 200))
    d.rectangle([70, 160, 442, 370], outline=ink + (255,), width=6)
    f = _font(64 if len(text) < 8 else 48)
    tw = d.textlength(text, font=f)
    d.text(((512 - tw) / 2, 200), text, font=f, fill=ink + (255,))
    f2 = _font(30)
    tw = d.textlength(sub, font=f2)
    d.text(((512 - tw) / 2, 300), sub, font=f2, fill=ink + (230,))
    return im


def _books(seed):
    rnd = random.Random(seed)
    cloth = [(120, 30, 30), (30, 50, 90), (40, 80, 50), (90, 60, 30), (20, 20, 25), (130, 100, 40), (70, 30, 70), (160, 140, 110)]
    def draw(d, box, c):
        x0, y0, x1, y1 = box
        d.rectangle(box, fill=c)
        g = (200, 170, 80)
        for yy in (40, 60, 440, 460):
            d.rectangle([x0 + 4, y0 + yy, x1 - 4, y0 + yy + 6], fill=g)
        for k in range(3):
            yy = 150 + k * 40 + rnd.randint(0, 20)
            d.rectangle([x0 + 14, yy, x1 - 14, yy + 14], fill=g)
    return _columns(cloth, draw)


def _seed_packets():
    veg = [("CARROT", (230, 120, 30)), ("TOMATO", (200, 40, 30)), ("BEANS", (70, 140, 50)), ("SQUASH", (220, 170, 40)),
           ("LETTUCE", (120, 180, 60)), ("RADISH", (200, 60, 90)), ("PEAS", (90, 160, 70)), ("CORN", (230, 200, 60))]
    S = 512
    im = Image.new("RGB", (S, S), (240, 235, 220))
    d = ImageDraw.Draw(im)
    f = _font(26)
    for i, (n, c) in enumerate(veg):
        x0, y0 = (i % 4) * 128, (i // 4) * 256
        d.rectangle([x0 + 4, y0 + 4, x0 + 124, y0 + 252], fill=(245, 240, 225), outline=(120, 100, 80), width=2)
        d.ellipse([x0 + 24, y0 + 40, x0 + 104, y0 + 150], fill=c)
        d.rectangle([x0 + 60, y0 + 18, x0 + 68, y0 + 48], fill=(60, 120, 40))
        tw = d.textlength(n, font=f)
        d.text((x0 + 64 - tw / 2, y0 + 180), n, font=f, fill=(60, 40, 20))
    return im


def _rosettes():
    cols = [(30, 60, 160), (190, 30, 30), (240, 240, 240), (230, 190, 40)]
    S = 512
    im = Image.new("RGB", (S, S), (200, 200, 200))
    d = ImageDraw.Draw(im)
    for i, c in enumerate(cols):
        x0 = i * 128
        d.rectangle([x0, 0, x0 + 128, S], fill=c)
        for k in range(0, S, 12):
            d.line([(x0, k), (x0 + 128, k + 6)], fill=tuple(max(0, v - 40) for v in c), width=3)
        d.ellipse([x0 + 34, 200, x0 + 94, 260], fill=(240, 200, 60))
    return im


def _flat(c, seed=0, amp=6):
    return _noise(128, c, amp, seed)


def _height_normal(im, strength=2.0):
    """A normal map from an image's brightness (for the textures drawn here)."""
    g = ImageOps.grayscale(im).filter(ImageFilter.GaussianBlur(1))
    w, h = g.size
    p = g.load()
    out = Image.new("RGB", (w, h))
    o = out.load()
    for y in range(h):
        for x in range(w):
            dx = (p[(x + 1) % w, y] - p[(x - 1) % w, y]) / 255.0 * strength
            dy = (p[x, (y + 1) % h] - p[x, (y - 1) % h]) / 255.0 * strength
            n = Vector((-dx, dy, 1.0)).normalized()
            o[x, y] = (int((n.x * 0.5 + 0.5) * 255), int((n.y * 0.5 + 0.5) * 255), int((n.z * 0.5 + 0.5) * 255))
    return out


# ====================================================================== the atlas
class Atlas:
    def __init__(self):
        self.diff = Image.new("RGB", (A, A), (128, 128, 128))
        self.nor = Image.new("RGB", (A, A), (128, 128, 255))
        self.mask = Image.new("RGBA", (A, A), (0, 0, 0, 60))
        self.cells, self.n = {}, 0
        self.used = set()

    def add(self, key, diff, nor=None, metal=0.0, smooth=0.25, span=1, bump=0.0):
        # find a free span x span block
        i = 0
        while True:
            cx, cy = i % G, i // G
            assert cy + span <= G, "goods atlas is full at " + key
            block = {(cx + a, cy + b) for a in range(span) for b in range(span)}
            if cx + span <= G and cy + span <= G and not (block & self.used):
                break
            i += 1
        self.used |= block
        px, py, sz = cx * CELL, cy * CELL, CELL * span
        d = diff.convert("RGB").resize((sz, sz), Image.LANCZOS)
        self.diff.paste(d, (px, py))
        if nor is None and bump > 0:
            nor = _height_normal(d.resize((min(sz, 256), min(sz, 256))), bump)
        if nor is not None:
            self.nor.paste(nor.convert("RGB").resize((sz, sz), Image.LANCZOS), (px, py))
        self.mask.paste((int(metal * 255), 0, 0, int(smooth * 255)), (px, py, px + sz, py + sz))
        pad = 2.0
        self.cells[key] = ((px + pad) / A, 1.0 - (py + sz - pad) / A, (sz - 2 * pad) / A)

    def repaint(self, key, diff, smooth=0.25):
        """A new picture on a cell that is already laid out."""
        u0, v0, s = self.cells[key]
        sz = round(s * A + 4)
        px, py = round(u0 * A - 2), round((1 - v0) * A + 2) - sz
        self.diff.paste(diff.convert("RGB").resize((sz, sz), Image.LANCZOS), (px, py))
        self.nor.paste((128, 128, 255), (px, py, px + sz, py + sz))
        self.mask.paste((0, 0, 0, int(smooth * 255)), (px, py, px + sz, py + sz))

    def uv(self, key, u, v, sub=None):
        u0, v0, s = self.cells[key]
        u, v = min(1.0, max(0.0, u)), min(1.0, max(0.0, v))
        if sub:
            a, b, c, d = sub
            u, v = a + (c - a) * u, b + (d - b) * v
        return (u0 + u * s, v0 + v * s)

    def free(self):
        return G * G - len(self.used)

    def save(self, tex_dir):
        print("GOODS atlas cells used", len(self.used), "of", G * G)
        gp.calm(self.diff).save(os.path.join(tex_dir, "goods_atlas_diff.jpg"), quality=92)
        self.nor.save(os.path.join(tex_dir, "goods_atlas_nor.jpg"), quality=92)
        self.mask.save(os.path.join(tex_dir, "goods_atlas_mask.png"))


# ====================================================================== the goods library
class Library:
    def __init__(self, src, ranch_art, tex_dir):
        self.atlas = Atlas()
        self.meshes, self.dims = {}, {}
        self.src, self.ranch_art = src, ranch_art
        rtex = os.path.join(ranch_art, "Textures")
        def rimg(n):
            return Image.open(os.path.join(rtex, n))
        at = self.atlas
        hessian = rimg("br_hessian_diff.jpg")
        # cloth, leather, metal and other surfaces for the goods drawn here
        at.add("plaid_red", _plaid((150, 30, 30), (40, 20, 20), (230, 220, 200), 1), bump=1.0, smooth=0.08)
        at.add("plaid_blue", _plaid((40, 70, 130), (20, 30, 50), (220, 210, 180), 2), bump=1.0, smooth=0.08)
        at.add("plaid_green", _plaid((50, 90, 50), (20, 35, 25), (200, 60, 40), 3), bump=1.0, smooth=0.08)
        at.add("denim", _twill((60, 85, 130), 4), bump=1.5, smooth=0.08)
        at.add("knit_cream", _rib((225, 215, 190), 5), bump=2.0, smooth=0.05)
        at.add("knit_gray", _rib((120, 120, 125), 6), bump=2.0, smooth=0.05)
        at.add("canvas_tan", _twill((170, 140, 95), 7), bump=1.2, smooth=0.08)
        at.add("felt_brown", _noise(128, (110, 75, 45), 8, 8), smooth=0.1)
        at.add("felt_black", _noise(128, (35, 32, 30), 6, 9), smooth=0.12)
        at.add("felt_white", _noise(128, (225, 218, 200), 6, 10), smooth=0.1)
        at.add("leather", rimg("br_leather_diff.jpg"), rimg("br_leather_nor.jpg"), smooth=0.4)
        at.add("leather_black", ImageOps.colorize(ImageOps.grayscale(rimg("br_leather_diff.jpg")), (8, 8, 8), (90, 85, 80)),
               rimg("br_leather_nor.jpg"), smooth=0.45)
        at.add("wool_red", rimg("br_wool_red_diff.jpg"), rimg("br_wool_red_nor.jpg"), smooth=0.05)
        at.add("wool_navy", rimg("br_wool_navy_diff.jpg"), rimg("br_wool_navy_nor.jpg"), smooth=0.05)
        at.add("hay", rimg("hay_diff.jpg"), bump=2.0, smooth=0.05)
        at.add("hessian", hessian, rimg("br_hessian_nor.jpg"), smooth=0.05)
        at.add("sack_oats", _sack("OATS", "WHOLE ROLLED", (40, 70, 40), hessian, 1), rimg("br_hessian_nor.jpg"), smooth=0.05)
        at.add("sack_sweet", _sack("SWEET FEED", "MOLASSES MIX", (120, 30, 25), hessian, 2), rimg("br_hessian_nor.jpg"), smooth=0.05)
        at.add("sack_pellet", _sack("PELLETS", "COMPLETE FEED", (30, 50, 110), hessian, 3), rimg("br_hessian_nor.jpg"), smooth=0.05)
        at.add("sack_bran", _sack("BRAN", "WHEAT MASH", (100, 70, 30), hessian, 4), rimg("br_hessian_nor.jpg"), smooth=0.05)
        at.add("sack_seed", _sack("GRASS SEED", "PASTURE MIX", (50, 100, 40), hessian, 5), rimg("br_hessian_nor.jpg"), smooth=0.05)
        at.add("sack_flour", _sack("FLOUR", "STONE GROUND", (60, 60, 60), _noise(256, (232, 226, 210), 8, 11), 6), smooth=0.05)
        # B2533: cream paper labels with a small picture, their words fitted (they were loud blocks of color with the names cut off)
        at.add("jars_treat", gp.strips([("APPLE BITS", "HORSE TREATS", (132, 46, 38), "fruit", (168, 92, 62), True), ("PEPPERMINTS", "HARD CANDY", (52, 94, 70), "seal", (212, 196, 186), True),
                                        ("OAT COOKIES", "HORSE TREATS", (104, 66, 38), "wheat", (172, 134, 86), True), ("SUGAR CUBES", "PURE CANE", (62, 86, 126), "seal", (222, 216, 202), True)], SERIF, 41), smooth=0.5)
        at.add("jars_food", gp.strips([("HONEY", "WILDFLOWER", (134, 88, 32), "seal", (176, 112, 38), False), ("BERRY JAM", "HOME COOKED", (112, 36, 52), "fruit", (98, 32, 42), False),
                                       ("PICKLES", "DILL", (66, 88, 48), "leaf", (112, 122, 66), True), ("PEACHES", "IN SYRUP", (160, 86, 44), "fruit", (202, 140, 76), True)], SERIF, 42), smooth=0.5)
        at.add("tins_care", gp.strips([("HOOF OIL", "PINE TAR", (52, 46, 42), "horse", (72, 62, 52), False), ("FLY SPRAY", "STABLE USE", (150, 112, 40), "horse", (186, 176, 152), False),
                                       ("SHAMPOO", "COAT & MANE", (52, 94, 118), "horse", (178, 186, 186), False), ("LINIMENT", "RUB IN WELL", (128, 48, 42), "horse", (192, 178, 156), False)], SERIF, 43), smooth=0.45, metal=0.15)
        at.add("tins_vet", gp.strips([("ELECTROLYTES", "ADD TO WATER", (54, 92, 122), "seal", (200, 200, 194), False), ("CALM TEA", "CHAMOMILE", (86, 104, 66), "leaf", (196, 190, 168), False),
                                      ("TONIC", "IRON & HERBS", (98, 52, 88), "leaf", (190, 182, 180), False), ("WORMER", "SPRING & FALL", (146, 72, 42), "horse", (204, 194, 174), False)], FONT, 44), smooth=0.45)
        at.add("books", _books(12), bump=0.8, smooth=0.25)
        at.add("seeds", _seed_packets(), smooth=0.2)
        at.add("grocery", gp.cartons(SERIF, 45), smooth=0.2)
        at.add("rosette", _rosettes(), smooth=0.3)
        at.add("lick", gp.salt_blocks(13), bump=1.2, smooth=0.12)
        at.add("carrot", gp.carrot_skin(14), bump=0.8, smooth=0.3)
        at.add("leafy", _noise(128, (82, 104, 54), 18, 15), smooth=0.3)
        at.add("bread", gp.crust(46), bump=1.0, smooth=0.2)                               # B2534: a baked crust (the loaves were plain orange)
        at.add("iron", _noise(128, (58, 58, 60), 14, 17), metal=0.9, smooth=0.35)
        at.add("steel", _noise(128, (175, 178, 182), 6, 18), metal=1.0, smooth=0.6)
        at.add("gold", _noise(128, (190, 148, 84), 7, 19), metal=1.0, smooth=0.68)             # B2516: aged brass (it read as yellow plastic)
        at.add("silver", _noise(128, (210, 210, 215), 4, 20), metal=1.0, smooth=0.85)
        at.add("gem", _columns([(c,) for c in ((180, 20, 40), (30, 60, 190), (30, 150, 80), (240, 240, 250))],
                               lambda d, b, it: d.rectangle(b, fill=it[0])), smooth=0.95)
        at.add("velvet", _noise(128, (40, 30, 60), 6, 21), smooth=0.15)
        at.add("brush_wood", _noise(128, (150, 105, 60), 10, 22), smooth=0.4)
        at.add("bristle", _rib((60, 50, 40), 23), smooth=0.1)
        at.add("paint_red", _flat((170, 35, 30)), smooth=0.5)
        at.add("paint_white", _flat((235, 232, 225)), smooth=0.5)
        at.add("plastic_blue", _flat((40, 90, 170)), smooth=0.55)
        at.add("ceramic_white", _flat((240, 238, 232), amp=3), smooth=0.8)
        at.add("rack_wood", Image.open(os.path.join(tex_dir, "town_wood_diff.jpg")), Image.open(os.path.join(tex_dir, "town_wood_nor.jpg")),
               smooth=0.2)
        at.add("tack", rimg("horse_tack_diff.jpg"), rimg("horse_tack_nor.jpg"), smooth=0.4, span=2)
        at.add("paintings", _paintings(tex_dir), smooth=0.25)
        at.add("chalk", _chalkboards(), smooth=0.1, span=2)
        at.add("signs", _signs(), smooth=0.3, span=2)
        prints = _trade_prints()
        prints.paste(_town_art(tex_dir, 0, 1, (0.1, 0.06, 1.0, 0.96)), (0, 0))                # B2516: a painted chestnut in place of a cartoon horse
        for k, name in ((1, "20_ribbon"), (2, "21_bread"), (3, "22_flowers")):                 # B2569: and real ribbons, bread and flowers, painted
            prints.paste(_still_life(name, k), ((k % 2) * 256, (k // 2) * 256))
        at.add("prints", prints, smooth=0.35)
        for b in range(0, len(SIGN_ORDER), BOARD_ROWS):
            sheet = _trade_boards(SIGN_ORDER[b:b + BOARD_ROWS])
            if "trade%d" % (b // BOARD_ROWS) == _aisle_cell()[0]:             # B1961: the grocery's aisle boards on its unused strips
                row, H = _aisle_cell()[1], 1024 // BOARD_ROWS
                assert 0 < row and row + (len(AISLE_BOARDS) + 1) // 2 <= BOARD_ROWS, "no free strips left for the aisle boards"
                for k, (text, ink) in enumerate(AISLE_BOARDS):
                    sheet.paste(_aisle_board(text, ink, 512, H), ((k % 2) * 512, (row + k // 2) * H))
            at.add("trade%d" % (b // BOARD_ROWS), sheet, smooth=0.35, span=2)
        for key, (pid, tris, metal, smooth) in ASSETS.items():
            self._load(key, pid, tris, metal, smooth)
        self._saddle(os.path.join(ranch_art, "Models", "PaintHorse.fbx"))
        # The scanned rubber boots and fisherman's hat fell apart when cut down to a shop's triangles: flat torn sheets, and a hat
        # like a heap of gray paper on Ray's porch (B1832). They are drawn here instead; their atlas cells stay, so the atlas is the same.
        for key, draw in (("boots_rubber", lambda g: g.riding_boots(0.0, 0.0, 0.0, 0.0, "leather")),
                          ("bucket_hat", lambda g: g.bucket_hat(0.0, 0.0, 0.0, 0.0, "canvas_tan")),
                          ("binder", lambda g: g.ledgers(0.0, 0.0, 0.0))):       # B1899: loose sheets, no telling what they were
            g = Goods(self, 0)
            draw(g)
            self._keep(key, g.finish("PG_" + key + "_drawn"))
        self.fish_cell = "boots_rubber:0"                                                  # B2532: nothing uses the scanned boots' cell now, so the fish lie on it
        at.repaint(self.fish_cell, gp.fish_skin([p[:2] for p in FISH_PROFILE], FISH_REACH, 47), smooth=0.6)
        self.carton_cell, self.glaze_cell = "bucket_hat:0", "binder:0"                       # B2538, B2539: two more that nothing uses now
        at.repaint(self.carton_cell, gp.shoe_cartons(SERIF, 48), smooth=0.1)
        at.repaint(self.glaze_cell, gp.glazes(49), smooth=0.75)

    def _keep(self, key, ob):
        me = ob.data
        me.name = "PG_" + key
        me.use_fake_user = True
        if me.uv_layers:
            me.uv_layers[0].name = "UVMap"
        vs = [v.co for v in me.vertices]
        lo = Vector([min(v[i] for v in vs) for i in range(3)])
        hi = Vector([max(v[i] for v in vs) for i in range(3)])
        off = Vector(((lo.x + hi.x) / 2, (lo.y + hi.y) / 2, lo.z))
        for v in me.vertices:
            v.co -= off
        self.meshes[key] = me
        self.dims[key] = hi - lo
        bpy.data.objects.remove(ob, do_unlink=True)

    def _load(self, key, pid, tris, metal, smooth):
        before = set(bpy.data.objects)
        bpy.ops.import_scene.gltf(filepath=os.path.join(self.src, pid, pid + ".gltf"))
        new = [o for o in bpy.data.objects if o not in before]
        meshes = [o for o in new if o.type == 'MESH']
        for o in new:
            if o.type != 'MESH':
                bpy.data.objects.remove(o, do_unlink=True)
        for o in bpy.context.selected_objects:
            o.select_set(False)
        for o in meshes:
            o.select_set(True)
        bpy.context.view_layer.objects.active = meshes[0]
        if len(meshes) > 1:
            bpy.ops.object.join()
        ob = bpy.context.view_layer.objects.active
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        me = ob.data
        # one atlas cell per material of the asset
        cells = []
        for k, mt in enumerate(me.materials):
            diff = nor = None
            if mt and mt.node_tree:
                for n in mt.node_tree.nodes:
                    if n.type == 'TEX_IMAGE' and n.image:
                        p = bpy.path.abspath(n.image.filepath_raw or n.image.filepath)
                        if not os.path.isabs(p):
                            p = os.path.join(self.src, pid, p)
                        b = os.path.basename(p)
                        if "_diff" in b:
                            diff = p
                        elif "_nor" in b:
                            nor = p
            ck = f"{key}:{k}"
            pic = Image.open(diff) if diff else _flat((180, 180, 180))
            self.atlas.add(ck, gp.dull_reds(pic) if key == "enamel" else pic, Image.open(nor) if nor else None, metal, smooth)
            cells.append(ck)
        n = sum(len(p.vertices) - 2 for p in me.polygons)
        if me.shape_keys:
            ob.shape_key_clear()                  # some scans ship a basis shape key, which blocks the decimate
        def tri_count(m_):
            return sum(len(p.vertices) - 2 for p in m_.polygons)
        if n > tris:
            # glTF splits vertices at UV seams: weld them first, or the decimate pulls the pieces apart into shreds (B1899)
            bm = bmesh.new()
            bm.from_mesh(me)
            bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
            bm.to_mesh(me)
            bm.free()
            keep = me.copy()
            d = ob.modifiers.new("dec", 'DECIMATE')
            d.ratio = tris / n
            bpy.ops.object.modifier_apply(modifier="dec")
            if tri_count(ob.data) > 2 * tris:
                # glTF splits vertices at UV seams, which can stop the collapse short (the vase kept 560 tris):
                # weld them and try again from the original; keep whichever came out smaller
                first = ob.data
                ob.data = keep
                bm = bmesh.new()
                bm.from_mesh(keep)
                bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
                bm.to_mesh(keep)
                bm.free()
                d = ob.modifiers.new("dec", 'DECIMATE')
                d.ratio = tris / max(1, tri_count(keep))
                bpy.ops.object.modifier_apply(modifier="dec")
                if tri_count(ob.data) > tri_count(first):
                    welded, ob.data = ob.data, first
                    bpy.data.meshes.remove(welded)
                else:
                    bpy.data.meshes.remove(first)
            else:
                bpy.data.meshes.remove(keep)
        me = ob.data
        uvl = me.uv_layers.active.data if me.uv_layers else None
        for p in me.polygons:
            ck = cells[min(p.material_index, len(cells) - 1)]
            for li in p.loop_indices:
                u, v = uvl[li].uv if uvl else (0.5, 0.5)
                uvl[li].uv = self.atlas.uv(ck, u, v)
            p.use_smooth = True
            p.material_index = 0
        me.materials.clear()
        me.materials.append(bpy.data.materials.get(MAT) or bpy.data.materials.new(MAT))
        print("GOODS asset", key, pid, "tris", sum(len(p.vertices) - 2 for p in me.polygons), "cells", len(cells))
        self._keep(key, ob)

    def _saddle(self, path):
        """The paint horse's Western saddle (CC BY, see THIRD_PARTY_NOTICES), girth cut away, seat base at 0,
        pommel toward +x."""
        before = set(bpy.data.objects)
        bpy.ops.import_scene.fbx(filepath=path)
        new = [o for o in bpy.data.objects if o not in before]
        sad = None
        for o in new:
            if o.type == 'MESH' and [m.name for m in o.data.materials] == ["horse_tack"]:
                if sad is None or len(o.data.vertices) > len(sad.data.vertices):
                    sad = o
        sad.parent = None
        sad.modifiers.clear()
        if sad.data.shape_keys:
            sad.shape_key_clear()
        mw = sad.matrix_world.copy()
        for o in new:
            if o is not sad:
                bpy.data.objects.remove(o, do_unlink=True)
        sad.matrix_world = mw
        for o in bpy.context.selected_objects:
            o.select_set(False)
        sad.select_set(True)
        bpy.context.view_layer.objects.active = sad
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        while len(sad.data.uv_layers) > 1:
            sad.data.uv_layers.remove(sad.data.uv_layers[-1])
        hi_z = max(v.co.z for v in sad.data.vertices)
        bm = bmesh.new()
        bm.from_mesh(sad.data)
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.z < hi_z - 0.62], context='VERTS')
        bm.to_mesh(sad.data)
        bm.free()
        n = sum(len(p.vertices) - 2 for p in sad.data.polygons)
        if n > 700:
            d = sad.modifiers.new("dec", 'DECIMATE')
            d.ratio = 700 / n
            bpy.ops.object.modifier_apply(modifier="dec")
        me = sad.data
        vs = [v.co for v in me.vertices]
        cx = sum(v.x for v in vs) / len(vs)
        cy = sum(v.y for v in vs) / len(vs)
        mid = [v for v in vs if abs(v.x - cx) < 0.05 and abs(v.y - cy) < 0.12]
        seat = min(v.z for v in mid) if mid else min(v.z for v in vs)
        R = Matrix.Rotation(math.pi / 2, 3, 'Z')
        for v in me.vertices:
            v.co = R @ (v.co - Vector((cx, cy, seat)))
        uvl = me.uv_layers.active.data
        for p in me.polygons:
            for li in p.loop_indices:
                u, v = uvl[li].uv
                uvl[li].uv = self.atlas.uv("tack", u % 1.0 if u != 1.0 else 1.0, v % 1.0 if v != 1.0 else 1.0)
            p.use_smooth = True
            p.material_index = 0
        me.materials.clear()
        me.materials.append(bpy.data.materials.get(MAT) or bpy.data.materials.new(MAT))
        lo_z = min(v.co.z for v in me.vertices)
        self.saddle_drop = -lo_z                      # how far the skirts hang below the seat base
        me.name = "PG_saddle"
        me.use_fake_user = True
        if me.uv_layers:
            me.uv_layers[0].name = "UVMap"
        vs = [v.co for v in me.vertices]
        self.dims["saddle"] = Vector([max(v[i] for v in vs) - min(v[i] for v in vs) for i in range(3)])
        self.meshes["saddle"] = me
        print("GOODS saddle tris", sum(len(p.vertices) - 2 for p in me.polygons), "size", tuple(round(x, 2) for x in self.dims["saddle"]))
        bpy.data.objects.remove(sad, do_unlink=True)


# ====================================================================== one shop's goods
class Goods:
    """Goods of one shop, gathered into one bmesh with the shared material."""

    def __init__(self, lib, seed):
        self.lib, self.at = lib, lib.atlas
        self.bm = bmesh.new()
        self.uv = self.bm.loops.layers.uv.new("UVMap")
        self.rnd = random.Random(seed)

    # -- placing a library model
    def put(self, key, x, y, z, rz=0.0, s=1.0, tilt=None):
        me = self.lib.meshes[key]
        STATS[key] = STATS.get(key, 0) + sum(len(p_.vertices) - 2 for p_ in me.polygons)
        n0 = len(self.bm.verts)
        self.bm.from_mesh(me)
        self.bm.verts.ensure_lookup_table()
        new = self.bm.verts[n0:]
        M = Matrix.Translation((x, y, z)) @ Matrix.Rotation(rz, 4, 'Z')
        if tilt:
            M = M @ Matrix.Rotation(tilt[1], 4, tilt[0])
        M = M @ Matrix.Scale(s, 4)
        bmesh.ops.transform(self.bm, matrix=M, verts=new)
        return self.lib.dims[key] * s

    def dim(self, key):
        return self.lib.dims[key]

    # -- shapes drawn here, UV'd into an atlas cell (or a part of it)
    def _face(self, vs, cell, uvs, smooth=False):
        try:
            f = self.bm.faces.new(vs)
        except ValueError:
            return None
        for l, (u, v) in zip(f.loops, uvs):
            l[self.uv].uv = self.at.uv(cell, u, v, self.sub)
        f.smooth = smooth
        return f

    sub = None

    def box(self, c, size, rz, cell, sub=None):
        self.sub = sub
        c = Vector(c)
        R = Matrix.Rotation(rz, 3, 'Z')
        sx, sy, sz = size[0] / 2, size[1] / 2, size[2] / 2
        P = [c + R @ Vector((x, y, z)) for z in (-sz, sz) for y in (-sy, sy) for x in (-sx, sx)]
        V = [self.bm.verts.new(p) for p in P]
        quads = [(0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (0, 2, 6, 4), (1, 5, 7, 3)]
        for q in quads:
            self._face([V[i] for i in q], cell, [(0, 0), (1, 0), (1, 1), (0, 1)])
        self.sub = None

    def lathe(self, c, prof, cell, sides=12, rz=0.0, sub=None, sx=1.0, sy=1.0):
        """Turn a profile [(radius, z), ...] (bottom to top) around a vertical axis; v runs along the profile."""
        self.sub = sub
        sides = max(5, int(round(sides * SIDE_SCALE)))
        c = Vector(c)
        L = [0.0]
        for i in range(1, len(prof)):
            L.append(L[-1] + math.hypot(prof[i][0] - prof[i - 1][0], prof[i][1] - prof[i - 1][1]))
        tot = L[-1] or 1.0
        rings = []
        for (r, z) in prof:
            ring = []
            for k in range(sides):
                a = 2 * math.pi * k / sides + rz
                ring.append(self.bm.verts.new(c + Vector((math.cos(a) * r * sx, math.sin(a) * r * sy, z))))
            rings.append(ring)
        for i in range(len(prof) - 1):
            for k in range(sides):
                k2 = (k + 1) % sides
                uv = [(k / sides, L[i] / tot), ((k + 1) / sides, L[i] / tot), ((k + 1) / sides, L[i + 1] / tot), (k / sides, L[i + 1] / tot)]
                q = [rings[i][k], rings[i][k2], rings[i + 1][k2], rings[i + 1][k]]
                # a ring of radius 0 (a pole) makes triangles, not quads with a collapsed edge
                if prof[i][0] < 1e-4:
                    q, uv = q[1:], uv[1:]
                elif prof[i + 1][0] < 1e-4:
                    q, uv = q[:3], uv[:3]
                self._face(q, cell, uv, smooth=True)
        if prof[0][0] > 1e-4:
            self._face(rings[0][::-1], cell, [(0.5, 0)] * sides)
        if prof[-1][0] > 1e-4:
            self._face(rings[-1], cell, [(0.5, 1)] * sides)
        self.sub = None

    def tube(self, pts, r, cell, sides=6, sub=None, caps=False, closed=False):
        self.sub = sub
        pts = [Vector(p) for p in pts]
        rings = []
        for i, p in enumerate(pts):
            t = (pts[(i + 1) % len(pts)] - pts[i - 1] if closed else pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
            n = t.cross(Vector((0, 0, 1)))
            if n.length < 1e-3:
                n = t.cross(Vector((1, 0, 0)))
            n.normalize()
            b = t.cross(n)
            rings.append([self.bm.verts.new(p + (n * math.cos(2 * math.pi * k / sides) + b * math.sin(2 * math.pi * k / sides)) * r)
                          for k in range(sides)])
        for i in range(len(pts) - (0 if closed else 1)):
            i2 = (i + 1) % len(pts)
            for k in range(sides):
                k2 = (k + 1) % sides
                self._face([rings[i][k], rings[i][k2], rings[i2][k2], rings[i2][k]], cell,
                           [(k / sides, i / len(pts)), ((k + 1) / sides, i / len(pts)), ((k + 1) / sides, (i + 1) / len(pts)),
                            (k / sides, (i + 1) / len(pts))], smooth=True)
        for end in (rings[0][::-1], rings[-1]) if caps else ():
            self._face(end, cell, [(0.5 + 0.4 * math.cos(2 * math.pi * k / sides), 0.5 + 0.4 * math.sin(2 * math.pi * k / sides)) for k in range(sides)])
        self.sub = None

    def slab(self, outline, depth, c, rz, cell, sub=None, lean=0.0):
        """A flat shape: outline [(x, z), ...] in the item's front plane, `depth` thick, front toward -y, rotated rz."""
        self.sub = sub
        c = Vector(c)
        R = Matrix.Rotation(rz, 3, 'Z') @ Matrix.Rotation(lean, 3, 'X')
        xs = [p[0] for p in outline]
        zs = [p[1] for p in outline]
        x0, x1, z0, z1 = min(xs), max(xs), min(zs), max(zs)
        F = [self.bm.verts.new(c + R @ Vector((x, -depth / 2, z))) for x, z in outline]
        B = [self.bm.verts.new(c + R @ Vector((x, depth / 2, z))) for x, z in outline]
        uvs = [((x - x0) / (x1 - x0), (z - z0) / (z1 - z0)) for x, z in outline]
        self._face(F, cell, uvs)
        self._face(B[::-1], cell, uvs[::-1])
        n = len(outline)
        for i in range(n):
            j = (i + 1) % n
            self._face([F[i], B[i], B[j], F[j]], cell, [uvs[i], uvs[i], uvs[j], uvs[j]])
        self.sub = None

    def lump(self, c, size, cell, rz=0.0, sub=None, noise=0.08, top=0.0):
        """A soft sack shape: a rounded box, slightly squashed under its own weight."""
        self.sub = sub
        c = Vector(c)
        R = Matrix.Rotation(rz, 3, 'Z')
        N = 3
        grid = {}
        rnd = self.rnd
        def vert(i, j, k):
            key = (i, j, k)
            if key not in grid:
                p = Vector((i / N * 2 - 1, j / N * 2 - 1, k / N * 2 - 1))
                q = p.normalized() * 1.0
                p = p.lerp(q * 1.2, 0.45)
                p.x *= size[0] / 2 * (1 + rnd.uniform(-noise, noise))
                p.y *= size[1] / 2 * (1 + rnd.uniform(-noise, noise))
                p.z = (p.z + 1) / 2 * size[2]
                if top and k == N:
                    p.z -= top
                grid[key] = self.bm.verts.new(c + R @ p)
            return grid[key]
        def quad(a, b, cc, d, uvs):
            self._face([a, b, cc, d], cell, uvs, smooth=True)
        for a in range(N):
            for b in range(N):
                u0, u1, v0, v1 = a / N, (a + 1) / N, b / N, (b + 1) / N
                quad(vert(a, 0, b), vert(a + 1, 0, b), vert(a + 1, 0, b + 1), vert(a, 0, b + 1), [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])  # front
                quad(vert(a + 1, N, b), vert(a, N, b), vert(a, N, b + 1), vert(a + 1, N, b + 1), [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
                quad(vert(0, a + 1, b), vert(0, a, b), vert(0, a, b + 1), vert(0, a + 1, b + 1), [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
                quad(vert(N, a, b), vert(N, a + 1, b), vert(N, a + 1, b + 1), vert(N, a, b + 1), [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
                quad(vert(a, b, N), vert(a + 1, b, N), vert(a + 1, b + 1, N), vert(a, b + 1, N), [(0.05, 0.05)] * 4)
                quad(vert(a, b + 1, 0), vert(a + 1, b + 1, 0), vert(a + 1, b, 0), vert(a, b, 0), [(0.05, 0.05)] * 4)
        self.sub = None

    def finish(self, name):
        bmesh.ops.recalc_face_normals(self.bm, faces=self.bm.faces)
        me = bpy.data.meshes.new(name)
        self.bm.to_mesh(me)
        self.bm.free()
        me.materials.append(bpy.data.materials.get(MAT) or bpy.data.materials.new(MAT))
        ob = bpy.data.objects.new(name, me)
        bpy.context.scene.collection.objects.link(ob)
        return ob

    def tris(self):
        return sum(len(f.verts) - 2 for f in self.bm.faces)

    # ================================================================== goods drawn here
    def saddle(self, x, y, z, rz):
        """Saddle with its seat base at (x, y, z), pommel toward rz."""
        self.put("saddle", x, y, z, rz)

    def saddle_rack(self, x, y, z, face):
        """A wall rack (arms out from the wall along `face`, an angle) and the saddle on it."""
        d = Vector((math.cos(face), math.sin(face), 0))
        base = Vector((x, y, z))
        self.box(base + d * 0.02, (0.04, 0.44, 0.34), face, "rack_wood")
        for s in (-0.13, 0.13):
            side = Vector((-d.y, d.x, 0)) * s
            self.box(base + d * 0.3 + side + Vector((0, 0, -0.12)), (0.56, 0.05, 0.05), face, "rack_wood")
        self.box(base + d * 0.32 + Vector((0, 0, -0.06)), (0.6, 0.18, 0.06), face, "rack_wood")
        self.saddle(base.x + d.x * 0.36, base.y + d.y * 0.36, base.z - 0.03, face)

    def saddle_stand(self, x, y, z, rz):
        """A floor stand (A-frame trestle) with a saddle on top; z is the floor."""
        R = Matrix.Rotation(rz, 3, 'Z')
        for s in (-0.3, 0.3):
            for t in (-0.16, 0.16):
                self.box(Vector((x, y, z)) + R @ Vector((s, t * 0.6, 0.42)), (0.05, 0.05, 0.84), rz, "rack_wood")
        self.box(Vector((x, y, z + 0.86)), (0.75, 0.16, 0.06), rz, "rack_wood")
        self.box(Vector((x, y, z + 0.25)), (0.75, 0.05, 0.05), rz, "rack_wood")
        self.saddle(x, y, z + 0.9, rz)

    def barrow(self, x, y, z, rz):
        """A new red wheelbarrow, side on to the street: wheel toward +x, wood handles back, two iron legs (B1899).
        The tray is one closed piece of steel, outside and inside joined under a rolled lip. As two loose shells the
        inside was turned to face out, so in the game you looked through the tray at the wall behind it (B1905)."""
        c, R = Vector((x, y, z)), Matrix.Rotation(rz, 3, 'Z')
        P = lambda a, b, h: c + R @ Vector((a, b, h))
        N = 28
        def ring(back, front, half, h0, h1, inset=0.0):    # a rounded oblong, narrower at the nose, its height running from back to front
            mid, ha = (back + front) / 2, (front - back) / 2 - inset
            out = []
            for k in range(N):
                t = 2 * math.pi * (k + 0.5) / N
                ca, sb = math.cos(t), math.sin(t)
                u, v = math.copysign(abs(ca) ** 0.42, ca), math.copysign(abs(sb) ** 0.42, sb)
                w = (half - inset) * (1 - 0.13 * (u + 1) / 2)
                out.append(P(mid + ha * u, w * v, h0 + (h1 - h0) * (u + 1) / 2))
            return out
        outer = [ring(-0.20, 0.10, 0.145, 0.325, 0.345), ring(-0.255, 0.165, 0.185, 0.345, 0.37), ring(-0.40, 0.50, 0.30, 0.62, 0.66)]
        inner = [ring(-0.40, 0.50, 0.30, 0.622, 0.662, 0.012), ring(-0.255, 0.165, 0.185, 0.357, 0.382, 0.01), ring(-0.20, 0.10, 0.145, 0.339, 0.359, 0.01)]
        loops = [[self.bm.verts.new(p) for p in l] for l in outer + inner]
        flat = lambda n: [(0.5 + 0.4 * math.cos(2 * math.pi * k / n), 0.5 + 0.4 * math.sin(2 * math.pi * k / n)) for k in range(n)]
        self._face(loops[0][::-1], "paint_red", flat(N)[::-1])
        for lo, hi in zip(loops, loops[1:]):
            for k in range(N):
                m = (k + 1) % N
                self._face([lo[k], lo[m], hi[m], hi[k]], "paint_red", [(0.1, 0.1), (0.9, 0.1), (0.9, 0.9), (0.1, 0.9)], True)
        self._face(loops[-1], "paint_red", flat(N))
        lip = ring(-0.405, 0.505, 0.305, 0.622, 0.662)
        self.tube(lip, 0.013, "paint_red", sides=7, closed=True)
        wx, wr = 0.56, 0.19                        # the wheel's axle: its height, and the tire's radius
        for s_ in (-1, 1):
            # one straight ash rail a side, from the axle, under the tray and back to the grip
            self.tube([P(wx + 0.05, s_ * 0.085, wr), P(-0.30, s_ * 0.2, 0.345), P(-0.62, s_ * 0.245, 0.45), P(-0.80, s_ * 0.262, 0.52)], 0.021, "rack_wood", sides=8, caps=True)
            self.tube([P(-0.70, s_ * 0.2525, 0.481), P(-0.845, s_ * 0.266, 0.5375)], 0.027, "felt_black", sides=8, caps=True)
            # a leg of bent steel bar with a flat foot, and a stay from the axle up to the nose
            self.tube([P(-0.02, s_ * 0.165, 0.315), P(-0.19, s_ * 0.225, 0.03), P(-0.215, s_ * 0.228, 0.013), P(-0.315, s_ * 0.228, 0.013), P(-0.34, s_ * 0.226, 0.03), P(-0.36, s_ * 0.208, 0.35)], 0.013, "iron", sides=6)
            self.tube([P(wx, s_ * 0.085, wr + 0.015), P(0.40, s_ * 0.12, 0.555)], 0.01, "iron", sides=5)
        self.tube([P(-0.118, -0.199, 0.15), P(-0.118, 0.199, 0.15)], 0.009, "iron", sides=5)          # the bar between the legs
        self.tube([P(-0.28, -0.2, 0.335), P(-0.28, 0.2, 0.335)], 0.016, "rack_wood", sides=6)        # the cross rail under the tray
        n = 24                                     # a fat black tire on a dished steel wheel
        tire = [P(wx + (wr - 0.044) * math.cos(2 * math.pi * k / n), 0.0, wr + (wr - 0.044) * math.sin(2 * math.pi * k / n)) for k in range(n)]
        self.tube(tire, 0.044, "felt_black", sides=9, closed=True)
        self.tube([P(wx, -0.026, wr), P(wx, 0.026, wr)], wr - 0.075, "steel", sides=20, caps=True)
        self.tube([P(wx, -0.045, wr), P(wx, 0.045, wr)], 0.034, "paint_red", sides=12, caps=True)
        self.tube([P(wx, -0.1, wr), P(wx, 0.1, wr)], 0.011, "steel", sides=6, caps=True)

    def tool_bin(self, x, y, z):
        """A slatted wood bin of long-handled tools standing against the wall: a pitchfork, a rake, a shovel, a broom, heads up
        where the street can see them (B1899)."""
        W, D = 0.86, 0.32
        for sx in (-1, 1):
            for sy in (-1, 1):
                self.box((x + sx * (W / 2 - 0.02), y + sy * (D / 2 - 0.02), z + 0.29), (0.045, 0.045, 0.58), 0.0, "rack_wood")
        for h in (0.12, 0.30, 0.50):
            for sy in (-1, 1):
                self.box((x, y + sy * D / 2, z + h), (W + 0.02, 0.018, 0.1), 0.0, "rack_wood")
            for sx in (-1, 1):
                self.box((x + sx * W / 2, y, z + h), (0.018, D, 0.1), 0.0, "rack_wood")
        self.box((x, y, z + 0.05), (W, D, 0.02), 0.0, "rack_wood")
        def handle(k, top):
            q0, q1 = Vector((x + k, y - 0.03, z + 0.06)), Vector((x + k * 1.12, y + 0.07, z + top))
            self.tube([q0, q1], 0.016, "brush_wood", sides=6)
            return q1
        q = handle(-0.31, 1.18)                                                    # pitchfork: four curved tines
        self.tube([q + Vector((-0.09, 0, 0.05)), q, q + Vector((0.09, 0, 0.05))], 0.009, "iron", sides=5)
        for t in (-0.09, -0.03, 0.03, 0.09):
            self.tube([q + Vector((t, 0, 0.045)), q + Vector((t, -0.03, 0.17)), q + Vector((t * 0.95, 0.0, 0.33))], 0.006, "steel", sides=4)
        q = handle(-0.10, 1.38)                                                    # garden rake: a bar of short teeth
        self.box(q + Vector((0, 0, 0.0)), (0.36, 0.022, 0.03), 0.0, "paint_red")
        for k in range(9):
            t = -0.16 + 0.04 * k
            self.tube([q + Vector((t, 0, 0)), q + Vector((t, -0.075, -0.01))], 0.005, "steel", sides=4)
        q = handle(0.12, 1.14)                                                     # shovel: a rounded steel blade
        blade = [(-0.1, 0.0), (0.1, 0.0), (0.108, 0.16), (0.075, 0.25), (0.0, 0.3), (-0.075, 0.25), (-0.108, 0.16)]
        self.slab(blade, 0.012, q, 0.0, "steel", lean=-0.06)
        self.tube([q + Vector((0, -0.004, -0.12)), q + Vector((0, -0.01, 0.1))], 0.021, "steel", sides=6)
        q = handle(0.31, 1.2)                                                      # push broom: a wood head, stiff bristles
        self.box(q + Vector((0, 0, 0.02)), (0.3, 0.07, 0.05), 0.0, "paint_red")
        self.box(q + Vector((0, 0, 0.09)), (0.29, 0.06, 0.1), 0.0, "bristle")

    def bridle(self, x, y, z, face, leather="leather"):
        """A horse's head on a wall board wearing a bridle, its reins laid up over the neck (build_bridle_bust.py). The
        bare bridles that hung here before, a narrow headstall over a long loop of reins, read as rude (B1727)."""
        out = Vector((math.cos(face), math.sin(face), 0)); across = Vector((out.y, -out.x, 0))
        o = Vector((x, y, z - 0.2))
        self.box(o + out * 0.015, (0.03, 0.36, 0.6), face, "rack_wood")
        for part, cell in (("head", "brush_wood"), ("eye", "felt_black"), ("bridle", leather), ("bit", "steel")):
            v = BRIDLE_BUST[part]["v"]; pts = [Vector(v[i:i + 3]) for i in range(0, len(v), 3)]
            vs = [self.bm.verts.new(o + across * p.x + out * (p.y + 0.03) + Vector((0, 0, p.z))) for p in pts]
            t = BRIDLE_BUST[part]["t"]
            for i in range(0, len(t), 3):
                self._face([vs[k] for k in t[i:i + 3]], cell, [(0.5 + pts[k].y * 0.9, 0.5 + pts[k].z * 0.9) for k in t[i:i + 3]], True)

    def blanket(self, x, y, z, along, cell, w=0.75, hang=0.5):
        """A folded blanket or saddle pad draped over a bar running along `along` (an angle)."""
        u = Vector((math.cos(along), math.sin(along), 0))
        n = Vector((-u.y, u.x, 0))
        self.sub = None
        rows = []
        NV, NU = 10, 6
        for j in range(NV + 1):
            t = j / NV * 2 - 1
            if abs(t) < 0.2:
                a = t / 0.2 * math.pi / 2
                off, dz = math.sin(a) * 0.035, math.cos(a) * 0.035
            else:
                k = (abs(t) - 0.2) / 0.8
                off, dz = math.copysign(0.035 + 0.02 * k, t), -k * hang
            row = []
            for i in range(NU + 1):
                s = (i / NU - 0.5) * w
                fold = 0.01 * math.sin(i * 1.7 + j) * min(1.0, abs(t) * 2)
                row.append(self.bm.verts.new(Vector((x, y, z)) + u * s + n * (off + math.copysign(fold, t or 1)) + Vector((0, 0, dz))))
            rows.append(row)
        # A thin closed pad (front sheet, back sheet 6 mm toward the bar, edge strips), so the normals can be
        # oriented as one solid and both sides render.
        bar = Vector((x, y, z))
        back = []
        for row in rows:
            br = []
            for v in row:
                w = v.co - bar
                w -= w.project(u)
                d = -w.normalized() * 0.006 if w.length > 1e-4 else Vector((0, 0, -0.006))
                br.append(self.bm.verts.new(v.co + d))
            back.append(br)
        for j in range(NV):
            for i in range(NU):
                uv = [(i / NU, j / NV), ((i + 1) / NU, j / NV), ((i + 1) / NU, (j + 1) / NV), (i / NU, (j + 1) / NV)]
                self._face([rows[j][i], rows[j][i + 1], rows[j + 1][i + 1], rows[j + 1][i]], cell, uv, smooth=True)
                self._face([back[j + 1][i], back[j + 1][i + 1], back[j][i + 1], back[j][i]], cell, uv[::-1], smooth=True)
        edge = [(j, 0) for j in range(NV + 1)] + [(NV, i) for i in range(1, NU + 1)] + \
               [(j, NU) for j in range(NV - 1, -1, -1)] + [(0, i) for i in range(NU - 1, 0, -1)]
        for k in range(len(edge)):
            (j0, i0), (j1, i1) = edge[k], edge[(k + 1) % len(edge)]
            self._face([rows[j0][i0], rows[j1][i1], back[j1][i1], back[j0][i0]], cell, [(0, 0), (1, 0), (1, 1), (0, 1)])

    def garment(self, x, y, z, along, cell, kind="shirt", s=1.0):
        """A shirt, jacket or pair of jeans hanging from a rail at (x, y, z), seen side-on along the rail."""
        if kind == "jeans":
            out = [(-0.2, 0), (0.2, 0), (0.19, -0.95), (0.04, -0.95), (0.0, -0.3), (-0.04, -0.95), (-0.19, -0.95)]
        elif kind == "coat":
            out = [(-0.22, -0.02), (-0.05, 0.02), (0.05, 0.02), (0.22, -0.02), (0.3, -0.12), (0.34, -0.7), (0.26, -0.7), (0.23, -0.25),
                   (0.22, -0.95), (-0.22, -0.95), (-0.23, -0.25), (-0.26, -0.7), (-0.34, -0.7), (-0.3, -0.12)]
        else:
            out = [(-0.2, -0.02), (-0.05, 0.02), (0.05, 0.02), (0.2, -0.02), (0.29, -0.1), (0.34, -0.42), (0.26, -0.44), (0.21, -0.2),
                   (0.2, -0.72), (-0.2, -0.72), (-0.21, -0.2), (-0.26, -0.44), (-0.34, -0.42), (-0.29, -0.1)]
        out = [(a * s, b * s) for a, b in out]
        # hung side-on: its flat face looks along the rail; full in the middle and thin at the seams (B2517: it was a flat board)
        c, R = Vector((x, y, z - 0.05)), Matrix.Rotation(along + math.pi / 2, 3, 'Z')
        my = sum(b for a, b in out) / len(out)
        rows = [(-0.026, 0.9), (0.0, 1.0), (0.026, 0.9)]
        V = [[self.bm.verts.new(c + R @ Vector((a * k, d, my + (b - my) * (0.5 + 0.5 * k)))) for a, b in out] for d, k in rows]
        uv = [(0.5 + a / 0.8, 1.0 + b / 1.05) for a, b in out]
        n = len(out)
        for lo, hi in zip(V, V[1:]):
            for q in range(n):
                e = (q + 1) % n
                self._face([lo[q], hi[q], hi[e], lo[e]], cell, [uv[q], uv[q], uv[e], uv[e]], smooth=True)
        self._face(V[0], cell, uv, smooth=True)
        self._face(V[-1][::-1], cell, uv[::-1], smooth=True)
        self.tube([(x, y, z - 0.04), (x, y, z + 0.04)], 0.004, "steel", sides=4)       # hanger hook

    def folded(self, x, y, z, rz, cells, n=None, w=0.34, d=0.28):
        """A stack of folded clothes; returns its height."""
        n = n or self.rnd.randint(3, 6)
        h = 0
        for k in range(n):
            t = 0.06 + self.rnd.uniform(-0.01, 0.01)
            c, R = Vector((x + self.rnd.uniform(-0.01, 0.01), y, z + h)), Matrix.Rotation(rz + self.rnd.uniform(-0.05, 0.05), 3, 'Z')
            cell = cells[self.rnd.randrange(len(cells))]
            if k:                                                # the dark crease under each garment (B2517: they were sharp blocks)
                a, b = w / 2 - 0.015, d / 2 - 0.015
                E = [[self.bm.verts.new(c + R @ Vector((px, py, zz))) for px, py in ((-a, -b), (a, -b), (a, b), (-a, b))] for zz in (-0.006, 0.006)]
                for i in range(4):
                    e = (i + 1) % 4
                    self._face([E[0][i], E[0][e], E[1][e], E[1][i]], "felt_black", [(0.2, 0.2), (0.8, 0.2), (0.8, 0.8), (0.2, 0.8)])
            V = []
            for zz, g in ((0.005, 0.014), (t * 0.55, 0.0), (t, 0.014)):
                a, b, q = w / 2 - g, d / 2 - g, 0.035
                V.append([(px, py, zz) for px, py in ((a, -b), (a, b), (-a, b), (-a, -b))] if k < n - 1 else          # only the top one shows its round corners
                         [(px, py, zz) for px, py in ((a, q - b), (a, b - q), (a - q, b), (q - a, b), (-a, b - q), (-a, q - b), (q - a, -b), (a - q, -b))])
            W = [[self.bm.verts.new(c + R @ Vector(p)) for p in lp] for lp in V]
            for lo in range(2):
                for i in range(len(V[0])):
                    e = (i + 1) % len(V[0])
                    ax = 0 if abs(V[lo][e][0] - V[lo][i][0]) > abs(V[lo][e][1] - V[lo][i][1]) else 1      # the cloth's own size on every side, so a plaid keeps its squares
                    self._face([W[lo][i], W[lo][e], W[lo + 1][e], W[lo + 1][i]], cell,
                               [(0.5 + V[j][m][ax] / w, V[j][m][2] / w) for j, m in ((lo, i), (lo, e), (lo + 1, e), (lo + 1, i))], smooth=True)
            self._face(W[-1], cell, [(0.5 + px / w, 0.5 + py / w) for px, py, _ in V[-1]])
            h += t
        return h

    def cowboy_hat(self, x, y, z, rz, cell):
        prof = [(0.0, 0.0), (0.21, 0.0), (0.22, 0.03), (0.19, 0.035), (0.1, 0.04), (0.095, 0.14), (0.075, 0.155), (0.0, 0.13)]
        self.lathe((x, y, z), prof, cell, sides=14, rz=rz, sx=1.0, sy=0.85)

    def helmet(self, x, y, z, rz, cell):
        prof = [(0.0, 0.0), (0.12, 0.0), (0.125, 0.05), (0.115, 0.11), (0.08, 0.16), (0.0, 0.18)]
        self.lathe((x, y, z), prof, cell, sides=12, rz=rz, sx=1.0, sy=1.15)
        f = Vector((math.cos(rz - math.pi / 2), math.sin(rz - math.pi / 2), 0))
        self.box(Vector((x, y, z + 0.04)) + f * 0.14, (0.16, 0.06, 0.012), rz, cell)

    def rings(self, loops, cell, cap=(True, True)):
        """A skin over closed loops of points, bottom to top; v runs up it."""
        n = len(loops[0])
        V = [[self.bm.verts.new(q) for q in lp] for lp in loops]
        m = len(loops) - 1
        for i in range(m):
            for k in range(n):
                k2 = (k + 1) % n
                self._face([V[i][k], V[i][k2], V[i + 1][k2], V[i + 1][k]], cell,
                           [(k / n, i / m), ((k + 1) / n, i / m), ((k + 1) / n, (i + 1) / m), (k / n, (i + 1) / m)], smooth=True)
        if cap[0]:
            self._face(V[0][::-1], cell, [(0.5, 0.0)] * n)
        if cap[1]:
            self._face(V[-1], cell, [(0.5, 1.0)] * n)

    def riding_boots(self, x, y, z, rz, cell):
        """A pair of tall leather boots with a rounded toe, a stacked heel and an open top (B1832)."""
        R = Matrix.Rotation(rz, 3, 'Z')
        sole = "leather_black" if cell != "leather_black" else "iron"
        # height, toe, back of the heel, half width (the toe points to -y)
        body = [(0.022, -0.200, 0.052, 0.040), (0.045, -0.212, 0.060, 0.046), (0.070, -0.192, 0.062, 0.046), (0.095, -0.135, 0.060, 0.044),
                (0.125, -0.076, 0.056, 0.042), (0.165, -0.056, 0.054, 0.042), (0.260, -0.062, 0.064, 0.053), (0.360, -0.064, 0.066, 0.057),
                (0.400, -0.066, 0.068, 0.058)]
        N = 10
        for side, turn in ((-0.068, 0.07), (0.066, -0.05)):
            T = Matrix.Rotation(turn, 3, 'Z')
            at = lambda q: Vector((x, y, z)) + R @ (Vector((side, 0.0, 0.0)) + T @ q)

            def loop(h, toe, heel, w, grow=0.0, dip=0.0):
                out = []
                for k in range(N):
                    a = 2 * math.pi * k / N
                    t = (1 - math.cos(a)) / 2                                  # 0 at the heel, 1 at the toe
                    yy = (heel + grow) + (toe - grow - heel - grow) * t
                    ww = (w + grow) * (abs(math.sin(a)) ** 0.8) * (1.0 if math.sin(a) >= 0 else -1.0)
                    out.append(at(Vector((ww, yy, h - dip * math.sin(a) ** 2))))
                return out
            loops = [loop(*b, dip=0.03 if i == len(body) - 1 else 0.0) for i, b in enumerate(body)]
            loops.append(loop(0.395, -0.058, 0.060, 0.050, dip=0.03))          # over the rim and down inside
            self.rings(loops, cell, cap=(True, False))
            self.rings([loop(0.395, -0.058, 0.060, 0.050, dip=0.03), loop(0.300, -0.052, 0.054, 0.045)], sole, cap=(False, False))
            self._face([self.bm.verts.new(q) for q in loop(0.300, -0.052, 0.054, 0.045)], sole, [(0.5, 0.5)] * N)
            # the sole, a welt wider than the foot, and the heel under the back of it
            self.rings([loop(0.012, -0.204, 0.052, 0.042, grow=0.004), loop(0.024, -0.204, 0.052, 0.042, grow=0.004)], sole)
            self.rings([loop(0.0, -0.022, 0.050, 0.033), loop(0.014, -0.028, 0.054, 0.038)], sole)
            self.rings([loop(0.0, -0.198, -0.070, 0.036), loop(0.014, -0.202, -0.050, 0.042)], sole)

    def ledgers(self, x, y, z):
        """Two shop ledgers lying one on the other: cloth covers, a leather spine, cream pages between (B1899)."""
        for k, (w, d, rz, cover) in enumerate(((0.34, 0.25, 0.06, "wool_navy"), (0.31, 0.23, -0.16, "wool_red"))):
            R, b = Matrix.Rotation(rz, 3, 'Z'), Vector((x, y, z + k * 0.05))
            for h in (0.003, 0.045):
                self.box(b + Vector((0, 0, h)), (w, d, 0.006), rz, cover)
            self.box(b + Vector((0, 0, 0.024)), (w - 0.02, d - 0.02, 0.036), rz, "felt_white")
            self.box(b + R @ Vector((0, d / 2 - 0.002, 0.024)), (w + 0.004, 0.014, 0.049), rz, "leather")
            self.box(b + R @ Vector((0, 0, 0.049)), (w * 0.4, d * 0.3, 0.002), rz, "felt_white")

    def bucket_hat(self, x, y, z, rz, cell):
        """A soft cloth hat set down on its brim (B1832)."""
        N = 14
        loops = []
        for r, h in ((0.165, 0.004), (0.168, 0.010), (0.135, 0.030), (0.102, 0.046), (0.100, 0.062), (0.094, 0.105), (0.080, 0.122), (0.045, 0.128)):
            wave = 0.35 if r > 0.13 else 0.0
            loops.append([Vector((x, y, z)) + Matrix.Rotation(rz, 3, 'Z') @ Vector((math.cos(a) * r * 0.94, math.sin(a) * r * 1.08, h + wave * 0.012 * (1 + math.sin(2 * a))))
                          for a in (2 * math.pi * k / N for k in range(N))])
        self.rings(loops, cell)
        band = [[Vector((x, y, z)) + Matrix.Rotation(rz, 3, 'Z') @ Vector((math.cos(a) * r * 0.94, math.sin(a) * r * 1.08, h)) for a in (2 * math.pi * k / N for k in range(N))]
                for r, h in ((0.1035, 0.047), (0.1015, 0.066))]
        self.rings(band, "leather", cap=(False, False))

    def jar(self, x, y, z, cell, col, h=0.2, r=0.06):
        sub = (col / 4, 0, (col + 1) / 4, 1)
        self.lathe((x, y, z), [(0.0, 0.0), (r, 0.0), (r, h * 0.82), (r * 0.75, h * 0.9), (r * 0.78, h), (0.0, h)], cell, sides=10, sub=sub)

    def tin(self, x, y, z, cell, col, h=0.17, r=0.05):
        sub = (col / 4, 0, (col + 1) / 4, 1)
        self.lathe((x, y, z), [(0.0, 0.0), (r, 0.0), (r, h), (0.0, h)], cell, sides=10, sub=sub)

    def bottle(self, x, y, z, cell, col, h=0.26, r=0.045):
        sub = (col / 4, 0, (col + 1) / 4, 1)
        self.lathe((x, y, z), [(0.0, 0.0), (r, 0.0), (r, h * 0.62), (r * 0.35, h * 0.82), (r * 0.3, h), (0.0, h)], cell, sides=10, sub=sub)

    def book(self, x, y, z, rz, col, h, w, d=0.2):
        sub = (col / 8, 0, (col + 1) / 8, 1)
        self.box((x, y, z + h / 2), (w, d, h), rz, "books", sub)

    def books_row(self, a, u, L, z, rz, hmax, lean_end=True):
        t = 0.05
        while t < L - 0.05:
            h = min(hmax, self.rnd.uniform(0.18, 0.3))
            w = self.rnd.uniform(0.025, 0.055)
            p = a + u * (t + w / 2)
            self.book(p.x, p.y, z, rz, self.rnd.randrange(8), h, w, self.rnd.uniform(0.15, 0.22))
            t += w + 0.003
            if self.rnd.random() < 0.04:
                t += 0.12                                  # a gap with a book lying flat
                p = a + u * (t - 0.06)
                self.box((p.x, p.y, z + 0.02), (0.22, 0.16, 0.04), rz + 0.1, "books", (0.3, 0, 0.4, 1))

    def seed_packet(self, x, y, z, rz, k, lean=-0.25):
        sub = ((k % 4) / 4, (1 - (k // 4)) / 2 if k >= 4 else 0.5, (k % 4 + 1) / 4, 1.0 if k < 4 else 0.5)
        sub = ((k % 4) / 4, 0.5 if k < 4 else 0.0, (k % 4 + 1) / 4, 1.0 if k < 4 else 0.5)
        self.slab([(-0.045, 0), (0.045, 0), (0.045, 0.16), (-0.045, 0.16)], 0.006, (x, y, z), rz, "seeds", sub, lean=lean)

    def seed_rack(self, x, y, z, rz, rows=3, cols=6):
        """A slanted wooden seed-packet display on a shelf or counter."""
        R = Matrix.Rotation(rz, 3, 'Z')
        self.box(Vector((x, y, z + 0.25)) + R @ Vector((0, 0.06, 0)), (cols * 0.1 + 0.06, 0.03, 0.5), rz, "rack_wood")
        for r_ in range(rows):
            for c_ in range(cols):
                p = Vector((x, y, z)) + R @ Vector(((c_ - (cols - 1) / 2) * 0.1, 0.03 - r_ * 0.0, 0.04 + r_ * 0.15))
                self.seed_packet(p.x, p.y, p.z, rz, self.rnd.randrange(8))

    def sack(self, x, y, z, rz, cell, size=(0.46, 0.26, 0.6)):
        self.lump((x, y, z), size, cell, rz, top=0.04)

    def sack_pile(self, x, y, z, rz, cells, layers=3):
        R = Matrix.Rotation(rz, 3, 'Z')
        self.box((x, y, z + 0.06), (1.1, 1.0, 0.12), rz, "rack_wood")               # pallet
        h = z + 0.12
        for L_ in range(layers):
            for i in range(2):
                for j in range(2):
                    if L_ == layers - 1 and self.rnd.random() < 0.3:
                        continue
                    off = R @ Vector(((i - 0.5) * 0.5, (j - 0.5) * 0.46, 0))
                    self.lump(Vector((x, y, h)) + off, (0.48, 0.42, 0.2), cells[self.rnd.randrange(len(cells))],
                              rz + (L_ % 2) * math.pi / 2, noise=0.05)
            h += 0.19

    def hay_bale(self, x, y, z, rz):
        self.box((x, y, z + 0.2), (0.9, 0.45, 0.4), rz, "hay")
        R = Matrix.Rotation(rz, 3, 'Z')
        for s in (-0.22, 0.22):
            for t in (-1, 1):
                p = Vector((x, y, z)) + R @ Vector((s, t * 0.226, 0.2))
                self.box(p, (0.012, 0.004, 0.41), rz, "hessian")

    def horseshoe(self, x, y, z, face, cell="iron"):
        d = Vector((math.cos(face), math.sin(face), 0))
        side = Vector((-d.y, d.x, 0))
        pts = []
        for k in range(9):
            a = math.radians(-110 + k * 27.5)
            pts.append(Vector((x, y, z)) + side * math.sin(a) * 0.06 + Vector((0, 0, -math.cos(a) * 0.065)) + d * 0.01)
        self.tube(pts, 0.009, cell, sides=4)

    def carrot(self, crown, way, length, r):
        """One carrot lying along `way` from its crown, with a few thin leaf stalks trailing the other way (B2568: they were orange spikes)."""
        way = Vector(way).normalized()
        side = way.cross(Vector((0, 0, 1))).normalized()
        up = side.cross(way)
        prof = ((0.0, 0.4), (0.08, 0.95), (0.35, 0.95), (0.75, 0.55), (1.0, 0.07))
        bend = self.rnd.uniform(-0.012, 0.012)
        rings = []
        for t, w in prof:
            c = Vector(crown) + way * (t * length) + side * (bend * math.sin(t * math.pi))
            rings.append([self.bm.verts.new(c + (side * math.cos(a) + up * math.sin(a)) * r * w) for a in [k * math.pi / 3 for k in range(6)]])
        for i in range(len(prof) - 1):
            v0, v1 = prof[i][0], prof[i + 1][0]
            for k in range(6):
                k2 = (k + 1) % 6
                self._face([rings[i][k2], rings[i][k], rings[i + 1][k], rings[i + 1][k2]], "carrot",
                           [((k + 1) / 6, v0), (k / 6, v0), (k / 6, v1), ((k + 1) / 6, v1)], smooth=True)
        self._face(rings[0], "carrot", [(0.5, 0.01)] * 6)
        for k in (-1, 0, 1):
            tip = Vector(crown) - way * self.rnd.uniform(0.05, 0.085) + side * (k * 0.018) + Vector((0, 0, self.rnd.uniform(-0.004, 0.012)))
            self.tube([Vector(crown), tip], 0.0035, "leafy", sides=3)

    def salt_block(self, c, size, rz, white=False):
        """A pressed salt block: eased edges all around and the round dish in its top that the press leaves (B2568: it was a plain box)."""
        R = Matrix.Rotation(rz, 3, 'Z')
        c, hx, hy, h = Vector(c), size[0] / 2, size[1] / 2, size[2]
        e, n = 0.012, 4
        self.sub = (0.52, 0.02, 0.98, 0.98) if white else (0.02, 0.02, 0.48, 0.98)

        def ring(ins, z, rnd):
            out = []
            for sx, sy in ((1, 1), (-1, 1), (-1, -1), (1, -1)):
                for first in ((0, 1) if sx * sy > 0 else (1, 0)):
                    out.append(self.bm.verts.new(c + R @ Vector((sx * (hx - ins - (rnd if first else 0)), sy * (hy - ins - (0 if first else rnd)), z))))
            return out

        def dish(rad, z):
            return [self.bm.verts.new(c + R @ Vector((rad * math.cos(a), rad * math.sin(a), z))) for a in [math.pi / 8 + k * math.pi / 4 for k in range(8)]]
        rr = [ring(e, 0.0, e), ring(0.0, e, e), ring(0.0, h - e, e), ring(e, h, e), dish(hx * 0.5, h), dish(hx * 0.3, h - 0.014)]
        vs = [0.0, 0.05, 0.62, 0.68, 0.85, 0.95]
        for i in range(len(rr) - 1):
            for k in range(8):
                k2 = (k + 1) % 8
                self._face([rr[i][k], rr[i][k2], rr[i + 1][k2], rr[i + 1][k]], "lick", [(k / 8, vs[i]), ((k + 1) / 8, vs[i]), ((k + 1) / 8, vs[i + 1]), (k / 8, vs[i + 1])])
        self._face(rr[-1], "lick", [(0.5 + 0.2 * math.cos(k * math.pi / 4), 0.5 + 0.2 * math.sin(k * math.pi / 4)) for k in range(8)])
        self.sub = None

    def trophy(self, x, y, z, s=1.0):
        prof = [(0.0, 0), (0.06, 0), (0.06, 0.03), (0.02, 0.04), (0.015, 0.1), (0.05, 0.12), (0.075, 0.2), (0.07, 0.21), (0.0, 0.2)]
        self.lathe((x, y, z), [(r * s, h * s) for r, h in prof], "gold", sides=12)

    def rosette(self, x, y, z, face, col):
        d = Vector((math.cos(face), math.sin(face), 0))
        sub = (col / 4, 0, (col + 1) / 4, 1)
        side = Vector((-d.y, d.x, 0))
        pts = [(math.cos(2 * math.pi * k / 12) * 0.06, math.sin(2 * math.pi * k / 12) * 0.06) for k in range(12)]
        self.slab(pts, 0.01, (x, y, z), face + math.pi / 2 - math.pi / 2, "rosette", sub)
        for s in (-0.02, 0.02):
            p = Vector((x, y, z)) + side * s
            self.slab([(-0.017, 0), (0.017, 0), (0.017, -0.16), (0, -0.14), (-0.017, -0.16)], 0.004, (p.x, p.y, p.z - 0.04),
                      face + math.pi / 2 - math.pi / 2, "rosette", sub)

    def ring(self, x, y, z, metal="gold", gem=None):
        # a ring is 2 cm across: six segments and three sides are plenty (B233 triangle budget, 3 GB iPad)
        pts = [Vector((x + math.cos(2 * math.pi * k / 6) * 0.011, y, z + 0.012 + math.sin(2 * math.pi * k / 6) * 0.011)) for k in range(7)]
        self.tube(pts, 0.0025, metal, sides=3)
        if gem is not None:
            self.lathe((x, y, z + 0.022), [(0.0, 0), (0.005, 0.003), (0.004, 0.007), (0.0, 0.008)], "gem", sides=4,
                       sub=(gem / 4, 0, (gem + 1) / 4, 1))

    def necklace(self, x, y, z, face, metal="gold", gem=0):
        d = Vector((math.cos(face), math.sin(face), 0))
        side = Vector((-d.y, d.x, 0))
        pts = [Vector((x, y, z)) + side * (math.sin(a) * 0.07) + Vector((0, 0, -0.1 + math.cos(a) * 0.1)) for a in
               [math.radians(-100 + k * 25) for k in range(9)]]
        self.tube(pts, 0.0025, metal, sides=3)
        lo = Vector((x, y, z - 0.004))
        self.lathe(lo, [(0.0, 0), (0.01, 0.006), (0.0, 0.016)], "gem", sides=5, sub=(gem / 4, 0, (gem + 1) / 4, 1))

    def brush(self, x, y, z, rz):
        self.box((x, y, z + 0.03), (0.2, 0.07, 0.03), rz, "brush_wood")
        self.box((x, y, z + 0.012), (0.19, 0.065, 0.025), rz, "bristle")

    def trade_board(self, theme, x, y, z, w, h, face):
        """The shop's painted trade board, hung flat on a wall; `face` is the angle the lettering faces.
        A closed 3 cm slab (so the normals orient as a solid) inside a wood frame; only its front shows the letters."""
        if theme not in TRADE_SIGNS:
            return
        i = SIGN_ORDER.index(theme)
        cell, k = "trade%d" % (i // BOARD_ROWS), i % BOARD_ROWS
        d = Vector((math.cos(face), math.sin(face), 0))
        side = Vector((-d.y, d.x, 0))                 # to the reader's right
        up = Vector((0, 0, 1))
        c = Vector((x, y, z))
        self.box(c + d * 0.015, (abs(side.x) * (w + 0.08) + abs(d.x) * 0.03, abs(side.y) * (w + 0.08) + abs(d.y) * 0.03, h + 0.08),
                 0.0, "rack_wood")
        V = {}
        for a in (0, 1):
            for b in (0, 1):
                for e in (0, 1):             # e = 1 front
                    V[a, b, e] = self.bm.verts.new(c + side * (a - 0.5) * w + up * (b - 0.5) * h + d * (0.025 + 0.01 * e))
        rh = (1024 // BOARD_ROWS) / 1024.0
        v0, v1 = 1.0 - (k + 1) * rh + 0.004, 1.0 - k * rh - 0.004
        edge = [(0.01, v0), (0.02, v0), (0.02, v0 + 0.002), (0.01, v0 + 0.002)]
        self.sub = None
        self._face([V[0, 0, 1], V[1, 0, 1], V[1, 1, 1], V[0, 1, 1]], cell, [(0, v0), (1, v0), (1, v1), (0, v1)])   # front
        self._face([V[0, 1, 0], V[1, 1, 0], V[1, 0, 0], V[0, 0, 0]], cell, edge)
        self._face([V[0, 0, 0], V[1, 0, 0], V[1, 0, 1], V[0, 0, 1]], cell, edge)
        self._face([V[0, 1, 1], V[1, 1, 1], V[1, 1, 0], V[0, 1, 0]], cell, edge)
        self._face([V[0, 0, 0], V[0, 0, 1], V[0, 1, 1], V[0, 1, 0]], cell, edge)
        self._face([V[1, 0, 1], V[1, 0, 0], V[1, 1, 0], V[1, 1, 1]], cell, edge)

    def panel(self, cell, sub, x, y, z, w, h, face, frame="rack_wood", depth=0.025, border=0.04):
        """A flat picture on a wall (painting, chalkboard): a closed slab in a wood frame, `face` = facing angle.
        sub = (u0, v0, u1, v1) part of the cell shown on the front."""
        d = Vector((math.cos(face), math.sin(face), 0))
        side = Vector((-d.y, d.x, 0))
        up = Vector((0, 0, 1))
        c = Vector((x, y, z))
        if frame:
            self.box(c + d * (depth / 2), (abs(side.x) * (w + 2 * border) + abs(d.x) * depth,
                                            abs(side.y) * (w + 2 * border) + abs(d.y) * depth, h + 2 * border), 0.0, frame)
        V = {}
        for a in (0, 1):
            for b in (0, 1):
                for e in (0, 1):
                    V[a, b, e] = self.bm.verts.new(c + side * (a - 0.5) * w + up * (b - 0.5) * h + d * (depth + 0.004 * e - 0.002))
        u0, v0, u1, v1 = sub
        edge = [(u0, v0)] * 4
        self.sub = None
        self._face([V[0, 0, 1], V[1, 0, 1], V[1, 1, 1], V[0, 1, 1]], cell, [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
        self._face([V[0, 1, 0], V[1, 1, 0], V[1, 0, 0], V[0, 0, 0]], cell, edge)
        self._face([V[0, 0, 0], V[1, 0, 0], V[1, 0, 1], V[0, 0, 1]], cell, edge)
        self._face([V[0, 1, 1], V[1, 1, 1], V[1, 1, 0], V[0, 1, 0]], cell, edge)
        self._face([V[0, 0, 0], V[0, 0, 1], V[0, 1, 1], V[0, 1, 0]], cell, edge)
        self._face([V[1, 0, 1], V[1, 0, 0], V[1, 1, 0], V[1, 1, 1]], cell, edge)

    def register(self, x, y, z):
        """A brass cash register (B511 close-up pass): drawer base, body, three stepped rows of ivory keys on the
        shopkeeper's side (+y), a glass-fronted price window on top facing the customer, and a crank."""
        self.box((x, y, z + 0.05), (0.44, 0.40, 0.10), 0.0, "rack_wood")                 # drawer base
        self.box((x, y + 0.201, z + 0.05), (0.36, 0.006, 0.05), 0.0, "gold")              # drawer front plate
        self.lathe((x, y + 0.215, z + 0.05), [(0.0, 0.0), (0.012, 0.0), (0.012, 0.012), (0.0, 0.012)], "gold", sides=6)
        self.box((x, y - 0.06, z + 0.21), (0.40, 0.24, 0.22), 0.0, "gold")                # body
        self.box((x, y - 0.06, z + 0.325), (0.42, 0.26, 0.012), 0.0, "iron")              # dark band under the head
        for r_ in range(3):                                                               # stepped key rows
            sy, sz = y + 0.085 + r_ * 0.04, z + 0.20 - r_ * 0.045
            self.box((x, sy, sz - 0.02), (0.38, 0.04, 0.04 + 0.09 - r_ * 0.045), 0.0, "iron")
            for k in range(6):
                self.lathe((x - 0.15 + k * 0.06, sy, sz + 0.025 - r_ * 0.0), [(0.0, 0.0), (0.014, 0.0), (0.014, 0.01), (0.0, 0.01)],
                           "paint_white", sides=6)
        self.box((x, y - 0.08, z + 0.39), (0.34, 0.14, 0.12), 0.0, "gold")                # price window head
        self.box((x, y - 0.151, z + 0.39), (0.26, 0.004, 0.07), 0.0, "paint_white")       # the price card, customer side
        self.box((x, y - 0.009, z + 0.39), (0.26, 0.004, 0.07), 0.0, "paint_white")       # and the keeper's side
        self.box((x, y - 0.08, z + 0.455), (0.36, 0.16, 0.012), 0.0, "iron")
        self.tube([Vector((x + 0.2, y - 0.06, z + 0.2)), Vector((x + 0.25, y - 0.06, z + 0.2)), Vector((x + 0.25, y - 0.06, z + 0.27))],
                  0.008, "iron", sides=5)                                                 # crank
        self.lathe((x + 0.25, y - 0.06, z + 0.27), [(0.0, 0.0), (0.014, 0.0), (0.014, 0.03), (0.0, 0.03)], "rack_wood", sides=6)

    def wall_clock(self, x, y, z, hour, five):
        """A round wall clock on the back wall, facing the door (-y): wood rim, white face, hour dots, two hands."""
        R, n = 0.15, 11
        for k in range(n):                                                    # the face, as chords of a disc
            zz = -R + (k + 0.5) * 2 * R / n
            self.box((x, y, z + zz), (2 * math.sqrt(R * R - zz * zz), 0.008, 2 * R / n + 0.001), 0.0, "paint_white")
        self.tube([Vector((x + math.cos(a) * R, y - 0.004, z + math.sin(a) * R)) for a in [2 * math.pi * k / 16 for k in range(17)]],
                  0.016, "rack_wood", sides=5)
        for k in range(12):
            a = 2 * math.pi * k / 12
            d = 0.02 if k % 3 == 0 else 0.011
            self.box((x + math.sin(a) * (R - 0.035), y - 0.006, z + math.cos(a) * (R - 0.035)), (d, 0.004, d), 0.0, "iron")
        c = Vector((x, y - 0.009, z))
        ah, am = 2 * math.pi * (hour + five / 12) / 12, 2 * math.pi * five / 12
        self.tube([c, c + Vector((-math.sin(ah) * 0.075, 0, math.cos(ah) * 0.075))], 0.006, "iron", sides=4)
        self.tube([c, c + Vector((-math.sin(am) * 0.115, 0, math.cos(am) * 0.115))], 0.004, "iron", sides=4)

    def bell(self, x, y, z):
        """A brass counter bell."""
        self.lathe((x, y, z), [(0.0, 0.0), (0.045, 0.0), (0.045, 0.01), (0.04, 0.03), (0.022, 0.05), (0.0, 0.058)], "gold", sides=10)

    def scale(self, x, y, z, rz):
        """A shop scale: iron base, column and a steel pan."""
        self.box((x, y, z + 0.03), (0.3, 0.22, 0.06), rz, "iron")
        self.box((x, y, z + 0.14), (0.05, 0.05, 0.16), rz, "iron")
        self.lathe((x, y, z + 0.22), [(0.0, 0.0), (0.13, 0.0), (0.15, 0.03), (0.0, 0.03)], "steel", sides=12)
        self.box((x, y - 0.11, z + 0.1), (0.16, 0.02, 0.1), rz, "paint_white")

    def candle(self, x, y, z, h=0.18):
        self.lathe((x, y, z), [(0.0, 0), (0.025, 0), (0.025, h), (0.0, h)], "paint_white", sides=8)


# ====================================================================== dressing a shop
def row_face(a, u, L):
    """The angle a shelf row's goods face (into the room)."""
    mid = a + u * (L / 2)
    n = Vector((-u.y, u.x, 0))
    if n.dot(-mid) < 0:
        n = -n
    return math.atan2(n.x, -n.y), n


SIGN_WALL = None      # dress() sets it: (back wall y, floor z) of the shop being dressed


def sign_room(p, u, z):
    """B1829: how tall goods may stand here. In front of the trade board, the calendar and the clock on the back wall
    only low things go on the top shelf, so the lettering reads from the counter."""
    if SIGN_WALL is None or z < SIGN_WALL[1] + 1.8 or SIGN_WALL[0] - p.y > 0.8:
        return 9.0
    half = 1.6 if LAYOUT.get("back") != "split" else 2.0
    return 9.0 if min(p.x, p.x + u.x * 0.45) > half or max(p.x, p.x + u.x * 0.45) < -half else SIGN_CLEAR


SIGN_CLEAR = 0.17     # from the top shelf to just under the trade board


def fill_rows(g, rows, picks, hmax_of, skip_mid=True):
    """Walk every shelf row; picks are callables f(g, p, rz, n, hmax) -> width used (0 = nothing placed)."""
    for a, u, L, z in rows:
        rz, n = row_face(a, u, L)
        hmax = hmax_of(z)
        t = 0.08
        while t < L - 0.15:
            if skip_mid and abs(t - L / 2) < 0.06:
                t += 0.08
                continue
            p = a + u * t
            f = picks[g.rnd.randrange(len(picks))]
            w = f(g, Vector((p.x, p.y, z)), rz, n, min(hmax, sign_room(p, u, z)), u)
            t += max(0.12, w) + g.rnd.uniform(0.02, 0.07)


STAND_TOOLS = ("hammer", "hatchet", "crowbar", "mallet")


def ph(key, count=1, gap=0.01, s=1.0, maxh=None):
    """A Poly Haven good, `count` of them in a row along the shelf."""
    def f(g, p, rz, n, hmax, u):
        dm = g.dim(key) * s
        w, dpt, h = dm.x, dm.y, dm.z
        rot = 0.0
        if dpt > w * 1.25 and dpt > 0.36:
            w, dpt, rot = dpt, w, math.pi / 2
        if h > hmax:
            return 0
        tot = 0
        held = key in STAND_TOOLS                 # a hammer does not stand on its handle by itself: a slotted wood block holds it
        if held:
            w = max(w, 0.09)
            L_ = count * (w + gap) - gap
            q = p + u * (L_ / 2)
            g.box((q.x, q.y, q.z + 0.03), (L_ + 0.03, 0.12, 0.06), math.atan2(u.y, u.x), "rack_wood")
        for k in range(count):
            q = p + u * (tot + w / 2)
            g.put(key, q.x, q.y, q.z + (0.012 if held else 0.0), rz + rot + g.rnd.uniform(-0.15, 0.15), s)
            tot += w + gap
        return tot
    return f


def in_basket(fruit, n=7):
    def f(g, p, rz, n_, hmax, u):
        b = g.dim("basket")
        if b.z + 0.08 > hmax:
            return 0
        q = p + u * (b.x / 2)
        g.put("basket", q.x, q.y, q.z, rz)
        fd = g.dim(fruit)
        for k in range(n):
            ox, oy = g.rnd.uniform(-0.1, 0.1), g.rnd.uniform(-0.06, 0.06)
            g.put(fruit, q.x + ox, q.y + oy, q.z + b.z * 0.55 + (k % 3) * fd.z * 0.4, g.rnd.uniform(0, 6.28))
        return b.x
    return f


def in_crate_tilted(fruit, n=10):
    """Produce in a shallow crate (the cheese box scaled up), for display tables."""
    def f(g, p, rz, n_, hmax, u):
        q = p + u * 0.25
        g.box((q.x, q.y, q.z + 0.05), (0.48, 0.34, 0.1), rz, "rack_wood")
        fd = g.dim(fruit)
        for k in range(n):
            ox, oy = g.rnd.uniform(-0.19, 0.19), g.rnd.uniform(-0.12, 0.12)
            g.put(fruit, q.x + ox, q.y + oy, q.z + 0.07 + (k % 2) * fd.z * 0.6, g.rnd.uniform(0, 6.28))
        return 0.5
    return f


def jars(cell, n=4, h=0.2, r=0.055):
    def f(g, p, rz, n_, hmax, u):
        if h > hmax:
            return 0
        col = g.rnd.randrange(4)
        for k in range(n):
            q = p + u * (r + k * (2 * r + 0.012))
            g.jar(q.x, q.y, q.z, cell, col, h, r)
        return n * (2 * r + 0.012)
    return f


def tins(cell, n=5, h=0.17, r=0.045, bottles=False):
    def f(g, p, rz, n_, hmax, u):
        if h > hmax:
            return 0
        col = g.rnd.randrange(4)
        for k in range(n):
            q = p + u * (r + k * (2 * r + 0.01)) + n_ * g.rnd.uniform(-0.04, 0.04)
            (g.bottle if bottles else g.tin)(q.x, q.y, q.z, cell, col, h, r)
        return n * (2 * r + 0.01)
    return f


def folded_stack(cells, w=0.34):
    def f(g, p, rz, n_, hmax, u):
        q = p + u * (w / 2)
        g.folded(q.x, q.y, q.z, rz, cells, n=max(2, min(6, int(hmax / 0.065))))
        return w
    return f


def hats(cell):
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.17:
            return 0
        q = p + u * 0.21
        g.cowboy_hat(q.x, q.y, q.z, rz, cell)
        return 0.42
    return f


def helmets(cell):
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.2:
            return 0
        q = p + u * 0.14
        g.helmet(q.x, q.y, q.z, rz, cell)
        return 0.28
    return f


def boots_pair(cell):
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.44:
            return 0
        q = p + u * 0.12
        g.riding_boots(q.x, q.y, q.z, rz, cell)
        return 0.26
    return f


def books_fill():
    def f(g, p, rz, n_, hmax, u):
        L = g.rnd.uniform(0.5, 0.9)
        g.books_row(p, u, L, p.z, rz, hmax - 0.03)
        return L
    return f


def seed_rack_f():
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.5:
            return 0
        q = p + u * 0.33
        g.seed_rack(q.x, q.y, q.z, rz, rows=3, cols=6)
        return 0.66
    return f


def brushes(n=3):
    def f(g, p, rz, n_, hmax, u):
        for k in range(n):
            q = p + u * (0.1 + k * 0.08) + Vector((0, 0, k * 0.0))
            g.brush(q.x, q.y, q.z + k * 0.032, rz + g.rnd.uniform(-0.2, 0.2))
        return 0.24
    return f


def trophies():
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.25:
            return 0
        for k, s in enumerate((0.9, 1.2, 0.9)):
            q = p + u * (0.08 + k * 0.15)
            g.trophy(q.x, q.y, q.z, s)
        return 0.42
    return f


POTS = (((0.05, 0.0), (0.085, 0.06), (0.1, 0.13), (0.07, 0.2), (0.035, 0.25), (0.045, 0.28)),         # a bottle vase, a jar, a bowl and a tall vase:
        ((0.06, 0.0), (0.095, 0.05), (0.1, 0.11), (0.075, 0.16), (0.07, 0.175)),                              # (radius, height) from the foot to the lip
        ((0.045, 0.0), (0.07, 0.03), (0.1, 0.07), (0.115, 0.1)),
        ((0.05, 0.0), (0.062, 0.1), (0.075, 0.2), (0.06, 0.27), (0.07, 0.31)))


def pot(g, x, y, z, shape=0, glaze=0, s=1.0):
    """A hand-thrown pot in one of four glazes (B2539: every vase in the shops was blank white)."""
    prof = [(r * s, h * s) for r, h in POTS[shape % 4]]
    lip = prof[-1]
    g.lathe((x, y, z), [(0.0, 0.0)] + prof + [(lip[0] * 0.8, lip[1]), (lip[0] * 0.7, lip[1] - 0.04 * s), (0.0, lip[1] - 0.05 * s)], g.lib.glaze_cell, sides=26,
            sub=(glaze % 4 / 4 + 0.004, 0, (glaze % 4 + 1) / 4 - 0.004, 1))


def pots(n=3):
    def f(g, p, rz, n_, hmax, u):
        for k in range(n):
            q = p + u * (0.12 + k * 0.24)
            shape = g.rnd.randrange(4)
            pot(g, q.x, q.y, q.z, shape, g.rnd.randrange(4), min(0.95, (hmax - 0.02) / POTS[shape][-1][1]))
        return n * 0.24
    return f


def grocery_boxes(n=4):
    def f(g, p, rz, n_, hmax, u):
        h = min(hmax - 0.02, 0.28)
        col = g.rnd.randrange(4)
        for k in range(n):
            q = p + u * (0.05 + k * 0.1)
            g.box((q.x, q.y, q.z + h / 2), (0.09, 0.2, h), rz, "grocery", (col / 4, 0, (col + 1) / 4, 1))
        return n * 0.1
    return f


def carrots():
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.3:
            return 0
        q = p + u * 0.2
        g.box((q.x, q.y, q.z + 0.03), (0.4, 0.3, 0.06), rz, "rack_wood")       # the crate's floor, then its four low boards
        for s_ in (-1, 1):
            g.box(Vector((q.x, q.y, q.z + 0.05)) + n_ * (s_ * 0.143), (0.4, 0.014, 0.1), rz, "rack_wood")
            g.box(Vector((q.x, q.y, q.z + 0.05)) + u * (s_ * 0.193), (0.014, 0.272, 0.1), rz, "rack_wood")
        for row, (cnt, up) in enumerate(((6, 0.085), (5, 0.118))):        # B2568: a heap of them, tips to the front
            for k in range(cnt):
                c = Vector((q.x, q.y, q.z + up)) + u * ((k - (cnt - 1) / 2) * 0.058 + g.rnd.uniform(-0.006, 0.006)) - n_ * (0.07 + g.rnd.uniform(-0.01, 0.01))
                g.carrot(c, n_ + u * g.rnd.uniform(-0.12, 0.12) + Vector((0, 0, g.rnd.uniform(-0.05, 0.03))), g.rnd.uniform(0.17, 0.2), g.rnd.uniform(0.022, 0.028))
        return 0.42
    return f


def licks():
    def f(g, p, rz, n_, hmax, u):
        for k in range(2):
            q = p + u * (0.1 + k * 0.23)
            g.salt_block((q.x, q.y, q.z), (0.2, 0.2, 0.15), rz + g.rnd.uniform(-0.06, 0.06), white=int(abs(p.x * 7 + p.z * 3)) % 2 == 0)
        return 0.44
    return f


def jewelry_tray():
    def f(g, p, rz, n_, hmax, u):
        q = p + u * 0.22
        g.box((q.x, q.y, q.z + 0.015), (0.4, 0.26, 0.03), rz, "velvet")
        for i in range(4):
            for j in range(2):
                r = Matrix.Rotation(rz, 3, 'Z') @ Vector(((i - 1.5) * 0.08, (j - 0.5) * 0.1, 0))
                g.ring(q.x + r.x, q.y + r.y, q.z + 0.03, ("gold", "silver")[(i + j) % 2], g.rnd.randrange(4) if g.rnd.random() < 0.7 else None)
        return 0.44
    return f


def lean(key):
    """A long tool (spade, sledgehammer) stood on the floor and leaned on the wall behind."""
    def f(g, p, rz, n_, hmax, u):
        g.put(key, p.x - n_.x * 0.12, p.y - n_.y * 0.12, p.z, rz, tilt=('X', -0.12))
        return 0.22
    return f


THEMES = {}


def theme(name):
    def deco(fn):
        THEMES[name] = fn
        return fn
    return deco


# --- what each kind of shop shows. Each returns (shelf picks, side-wall builder or None, floor builder, counter builder)
# ------------------------------------------------------------------ layouts (B602)
# "All the shops are generally laid out the same way. Make them more randomized." Every shop gets its own layout,
# picked from its place in the build list and its name, so it differs from the next shop but is the same every
# build. build_town_art.house() reads LAYOUT for the shell (counter, shelves, wall and floor finish, lamp shades);
# the goods read it for where the tables, counter things and corner displays go.
# The shopkeeper stands at Blender (0, 3.45) in every shop (make_world.py), so every counter keeps x = 0 covered.
COUNTERS = {            # name: (x0, x1, return side) at y = 2.3; a return is a short leg back to the wall shelves
    "full": (-2.2, 2.2, 0), "short": (-1.45, 1.45, 0), "left": (-3.1, 0.9, 0), "right": (-0.9, 3.1, 0),
    "L_left": (-2.3, 1.7, -1), "L_right": (-1.7, 2.3, 1)}
ISLANDS = [             # two display tables on the shop floor; the 1.5 m aisle from the door to the counter stays clear
    ((-1.9, -1.3), (1.9, -1.3)),      # side by side near the door
    ((-1.9, -0.2), (1.9, -0.2)),      # side by side, deeper in
    ((-1.9, -1.9), (1.9, 0.1)),       # staggered
    ((-1.9, 0.1), (1.9, -1.9)),       # staggered the other way
    ((-2.0, -2.0), (-2.0, 0.3)),      # both on the left, the right side open
    ((2.0, -2.0), (2.0, 0.3)),        # both on the right
]
WALLS = ["t_plaster", "t_wall_sage", "t_wall_butter", "t_wall_blue", "t_wall_rose", "t_plaster", "t_wall_gray"]
WAINSCOTS = ["t_wood_floor", "t_trim", "t_wood_old_floor", None, "t_wood_floor", "t_trim"]      # None = plaster to the baseboard
FLOORS = ["t_wood_floor", "t_wood_old_floor", "t_wood_floor", "t_floor_check", "t_wood_old_floor"]      # B2326: boards about 20 cm wide (t_wood draws them 45 cm)
SHADES = ["t_green", "t_red", "t_white", "t_iron", "t_blue"]
COUNTER_FRONTS = ["t_wood_old", "t_trim", "t_wood", "t_wood_old", "t_green", "t_blue"]
TILE_TRADES = ("diner", "cafe", "bakery", "grocery", "vet", "fish")                    # these lean to a tiled floor
LAYOUT = {}


WIDTHS = [9.0, 7.8, 10.2, 9.0, 8.4, 9.6, 10.2, 8.4, 9.0, 7.8, 9.6]      # B603: shop buildings come in different widths (m)


def shop_width(index, theme):
    """Outer width of shop number `index`. The depth, the door, the sign and the shopkeeper's spot stay the same, so
    the world layout needs no change; lots are at least 11 m apart. Sale barns and the hotel keep 9 m."""
    if theme in ("sales", "breeding", "hotel"):
        return 9.0
    return WIDTHS[(index * 4 + index // 3) % len(WIDTHS)]


SHOP_DEPTHS = [10.0, 11.2, 9.0, 10.0, 12.0, 9.4, 10.6]      # B603: and in different depths (m); the front wall stays put


# back yards with fences close behind (measured by the world thread): these stay at 11 m or less
SHALLOW_LOTS = {"Gary": 11.0, "Ray": 11.0, "Mary": 11.0, "Mark": 11.0, "Owen": 11.0, "Ethan": 10.6, "Elise": 10.6}


def shop_depth(index, theme, first=""):
    """Outer depth of shop number `index`. The front wall, door, porch and sign stay where they are; the back wall
    moves, and the counter, back shelves and shopkeeper move with it. Sale barns and the hotel keep 10 m."""
    if theme in ("sales", "breeding", "hotel"):
        return 10.0
    return min(SHOP_DEPTHS[(index * 5 + index // 7) % len(SHOP_DEPTHS)], SHALLOW_LOTS.get(first, 99.0))


def bk():
    """How far the back of this shop sits beyond the standard 10 m room, in the room-centered coordinates the shop is
    built in: add it to anything that goes with the back wall (counter, keeper), subtract it for the door end."""
    return LAYOUT.get("bk", 0.0)


def make_layout(index, name, theme, width=9.0):
    """The layout of shop number `index` (its place in the build list). Counter and table arrangements step through
    their lists with different strides, so neighbors never match; finishes come from a random stream of the name."""
    import random
    import zlib
    r = random.Random(zlib.crc32(name.encode()))
    ckeys = ["full", "L_right", "left", "short", "L_left", "right"]
    lay = {
        "counter": ckeys[index % len(ckeys)],
        "islands": ISLANDS[(index * 5 + index // 6) % len(ISLANDS)],
        "back": "split" if (index % 3 == 1) else "full",                 # split = two shelf units with a back-room door between
        "side": ("long", "short", "long", "one")[(index + index // 4) % 4],
        "wall": WALLS[(index * 3 + r.randrange(2)) % len(WALLS)],
        "wains": WAINSCOTS[(index * 5 + 1) % len(WAINSCOTS)],
        "floor": "t_floor_check" if (theme in TILE_TRADES and r.random() < 0.7) else FLOORS[(index * 2 + r.randrange(2)) % len(FLOORS)],
        "shade": SHADES[(index * 3) % len(SHADES)],
        "front": COUNTER_FRONTS[(index * 5 + 2) % len(COUNTER_FRONTS)],
        "swap": bool(index % 2),                                          # which side gets which corner display and table
        "one_side": -1 if r.random() < 0.5 else 1,
        "rug": r.random() < 0.45,
        "wallv": index % 3,                                               # how tack and clothing shops hang their walls
    }
    if theme == "feed" and lay["floor"] == "t_floor_check":
        lay["floor"] = "t_wood_old_floor"
    if width < 8.8 and lay["counter"] in ("left", "right"):          # a narrow shop has no room for a side counter
        lay["counter"] = "short" if index % 2 else "full"
    lay["x0"], lay["x1"], lay["ret"] = COUNTERS[lay["counter"]]
    lay["w"] = width
    # Room shape (B602): some shops have a walled-off stockroom in a rear corner, so the shop floor is L-shaped.
    # Not where the side walls carry the goods (tack, clothing, farrier). It goes on the side the counter leaves free.
    lay["nook"] = 0
    if SIDE_SHELVES.get(theme, True) and index % 5 in (2, 4) and width >= 8.8:
        lay["nook"] = 1 if lay["x0"] < -2.5 else -1 if lay["x1"] > 2.5 else (1 if r.random() < 0.5 else -1)
        if lay["side"] == "one" and lay["one_side"] == lay["nook"]:
            lay["side"] = "long"
    # A cast-iron stove on a bare stretch of side wall, in the trades that would have one.
    lay["stove"] = 0
    if lay["side"] in ("one", "short") and SIDE_SHELVES.get(theme, True) and theme not in ("grocery", "bakery", "cafe", "diner", "vet", "fish"):
        lay["stove"] = -lay["one_side"] if lay["side"] == "one" else lay["one_side"]
    return lay


NOOK_X, NOOK_Y = 2.9, 0.9          # the stockroom corner: |x| > NOOK_X, y > NOOK_Y


def set_layout(lay):
    LAYOUT.clear()
    LAYOUT.update(lay)


def counter_span():
    return LAYOUT.get("x0", -2.2), LAYOUT.get("x1", 2.2)


def _corners(hw, hd, fl):
    c = [Vector((sx * (hw - 1.1), -hd + 1.2, fl)) for sx in (-1, 1)]
    return c[::-1] if LAYOUT.get("swap") else c


def _islands(hw, fl):
    isl = list(LAYOUT.get("islands", ISLANDS[0]))
    if LAYOUT.get("isl_fixed"):
        # B1090: a big city store lays out its own display grid (build_city_shops.py), already clear of the counter
        v = [Vector((x, y, fl)) for x, y in isl]
        return v[::-1] if LAYOUT.get("swap") else v
    if LAYOUT.get("w", 9.0) >= 9.5:
        # a wide shop (B603) has floor to spare: a third display table where the layout leaves room
        for cx, cy in ((-2.1, -2.0), (2.1, -2.0), (-2.1, 0.3), (2.1, 0.3)):
            if all((cx - x) ** 2 + (cy - y) ** 2 > 1.6 ** 2 for x, y in isl):
                isl.append((cx, cy))
                break
    b = bk()        # a deep shop spreads its tables out; a shallow one pulls the rear tables forward of the counter
    isl = [(x, y + (b if b < 0 else 0.6 * b) if y > -1 else y - (0.5 * b if b > 0 else 0)) for x, y in isl]
    v = [Vector((x, y, fl)) for x, y in isl]
    return v[::-1] if LAYOUT.get("swap") else v


BOARD = (0.40, 0.757, 0.985, 0.85)         # one clean board of the rack_wood picture, so that a small part shows grain and no board joints (B2456)


def plank(g, c, size, rz=0.0, cell="rack_wood"):
    """A piece of sawn wood whose grain runs along its longest side (B2456)."""
    c, R = Vector(c), Matrix.Rotation(rz, 3, 'Z')
    L = max(range(3), key=lambda i: size[i])
    g.sub = BOARD if cell == "rack_wood" else None
    for ax in range(3):
        a, b = [i for i in range(3) if i != ax]
        if b == L:
            a, b = b, a                                                     # a: along the grain, or the face's longer side
        for s in (-1, 1):
            vs = []
            for u, v in ((-1, -1), (1, -1), (1, 1), (-1, 1)):
                q = [0.0, 0.0, 0.0]
                q[ax], q[a], q[b] = s * size[ax] / 2, u * size[a] / 2, v * size[b] / 2
                vs.append((Vector(q), ((u + 1) / 2 * min(1.0, size[a] / 1.0), (v + 1) / 2 * min(1.0, size[b] / 0.16))))
            n = (vs[1][0] - vs[0][0]).cross(vs[2][0] - vs[1][0])
            if n[ax] * s < 0:
                vs.reverse()
            g._face([g.bm.verts.new(c + R @ q) for q, _ in vs], cell, [uv for _, uv in vs])
    g.sub = None


def chair(g, c, s):
    """A country kitchen chair at floor point c, its back on the side s (-1 or 1) of x (B2456: it was a plank on four square sticks): a shaped
    seat, splayed round legs with rungs, and a raked back of two posts and three bowed slats."""
    P = lambda a, b, h: c + Vector((a * s, b, h))                           # a runs from the front edge of the seat to the back
    def ring(ins, h):
        pts = []
        for ca, cb, a0 in ((0.205 - ins, 0.20 - ins, 0), (-0.205 + ins, 0.215 - ins, 90), (-0.205 + ins, -0.215 + ins, 180), (0.205 - ins, -0.20 + ins, 270)):
            r = 0.05 - ins / 2
            sa, sb = (1 if ca > 0 else -1), (1 if cb > 0 else -1)
            for t in (0, 45, 90):
                w = math.radians(a0 + t)
                pts.append(P(ca - sa * r + r * math.cos(w), cb - sb * r + r * math.sin(w), h))
        return pts if s > 0 else pts[::-1]
    loops = [[g.bm.verts.new(p) for p in ring(i, h)] for i, h in ((0.018, 0.432), (0.0, 0.445), (0.0, 0.460), (0.012, 0.470))]
    g.sub = BOARD
    fl = lambda vs: [(0.5 + (v.co.y - c.y) * 1.2, 0.5 + (v.co.x - c.x) * 2.2) for v in vs]
    g._face(loops[0][::-1], "rack_wood", fl(loops[0][::-1]))
    g._face(loops[-1], "rack_wood", fl(loops[-1]))
    n = len(loops[0])
    for lo, hi in zip(loops, loops[1:]):
        for k in range(n):
            g._face([lo[k], lo[(k + 1) % n], hi[(k + 1) % n], hi[k]], "rack_wood", [(k / n, 0), ((k + 1) / n, 0), ((k + 1) / n, 0.2), (k / n, 0.2)], True)
    g.sub = None
    rod = lambda pts, r: g.tube(pts, r, "rack_wood", sides=7, sub=BOARD, caps=True)
    for a, top in ((-0.15, 0.435), (0.165, 0.435)):
        for b in (-0.155, 0.155):
            rod([P(a * 1.22, b * 1.2, 0.0), P(a * 1.08, b * 1.08, 0.24), P(a, b, top)], 0.0165)
    for b in (-0.18, 0.18):
        rod([P(-0.17, b, 0.17), P(0.19, b, 0.17)], 0.0105)
    rod([P(-0.168, -0.175, 0.23), P(-0.168, 0.175, 0.23)], 0.0105)
    lean = lambda h: 0.172 + 0.075 * ((h - 0.46) / 0.5) ** 1.3 if h > 0.46 else 0.172
    for b in (-0.175, 0.175):
        rod([P(lean(h), b * (1 + 0.06 * (h - 0.46)), h) for h in (0.455, 0.62, 0.80, 0.97)], 0.0155)
    for h, t in ((0.60, 0.055), (0.745, 0.06), (0.895, 0.085)):
        cols_ = []
        for i in range(7):
            b = -0.175 + 0.35 * i / 6
            bow = 0.028 * (1 - (b / 0.175) ** 2)
            cols_.append([g.bm.verts.new(P(lean(h + dz) + bow + da, b, h + dz + (0.012 * (1 - (b / 0.175) ** 2) if dz > 0 else 0)))
                          for da, dz in ((-0.007, -t / 2), (0.007, -t / 2), (0.007, t / 2), (-0.007, t / 2))])
        g.sub = BOARD
        for i in range(6):
            for k in range(4):
                q = [cols_[i][k], cols_[i][(k + 1) % 4], cols_[i + 1][(k + 1) % 4], cols_[i + 1][k]]
                uv = [(i / 6 * 0.5, k % 2 * 0.5), (i / 6 * 0.5, (k + 1) % 2 * 0.5), ((i + 1) / 6 * 0.5, (k + 1) % 2 * 0.5), ((i + 1) / 6 * 0.5, k % 2 * 0.5)]
                g._face(q if s < 0 else q[::-1], "rack_wood", uv if s < 0 else uv[::-1])
        g.sub = None


def table(g, c, rz=0.0, w=1.1, d=0.65, h=0.78, cell="rack_wood", top=None):
    """A table with a thin overhanging top, an apron under it and legs that taper (B2456: it was a slab on four sticks)."""
    R = Matrix.Rotation(rz, 3, 'Z')
    if top:
        plank(g, (c.x, c.y, c.z + h - 0.016), (w, d, 0.032), rz, top)                       # B2535: a wooden top on painted legs
    else:
        g.box((c.x, c.y, c.z + h - 0.016), (w, d, 0.032), rz, cell)
    for s in (-1, 1):
        q = c + R @ Vector((0, s * (d / 2 - 0.055), h - 0.077))
        plank(g, q, (w - 0.14, 0.02, 0.09), rz, cell)
        q = c + R @ Vector((s * (w / 2 - 0.055), 0, h - 0.077))
        plank(g, q, (0.02, d - 0.14, 0.09), rz, cell)
    g.sub = BOARD if cell == "rack_wood" else None
    for sx in (-1, 1):
        for sy in (-1, 1):
            lx, ly = sx * (w / 2 - 0.063), sy * (d / 2 - 0.063)
            rings = [[g.bm.verts.new(c + R @ Vector((lx + px * r + sx * (0.029 - r), ly + py * r + sy * (0.029 - r), z)))
                      for px, py in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for r, z in ((0.017, 0.0), (0.029, h - 0.13), (0.029, h - 0.032))]
            g._face(rings[0][::-1], cell, [(0, 0), (0.05, 0), (0.05, 0.2), (0, 0.2)])
            for (lo, hi), (v0, v1) in zip(zip(rings, rings[1:]), ((0.0, 0.8), (0.8, 1.0))):
                for k in range(4):
                    g._face([lo[k], lo[(k + 1) % 4], hi[(k + 1) % 4], hi[k]], cell, [(v0, 0.1), (v0, 0.5), (v1, 0.5), (v1, 0.1)])
    g.sub = None
    return c + Vector((0, 0, h))


def table_goods(g, top, picks, w=1.0, rz=0.0, rows=2):
    R = Matrix.Rotation(rz, 3, 'Z')
    u = R @ Vector((1, 0, 0))
    for r_ in range(rows):
        a = top + R @ Vector((-w / 2, (r_ - (rows - 1) / 2) * 0.28, 0))
        t = 0.0
        while t < w - 0.15:
            f = picks[g.rnd.randrange(len(picks))]
            used = f(g, a + u * t, rz if r_ else rz + math.pi, None or Vector((0, -1, 0)), 0.5, u)
            t += max(0.15, used) + 0.04


def counter_goods(g, picks, n=3):
    x0, x1 = counter_span()
    top = Vector(((x0 + x1) / 2, 2.3 + bk(), 0.18 + 1.02))
    a = Vector((x0 + 1.75, 2.3 + bk(), top.z))                          # right of the till, bell and ledger; short of the scale
    if x1 - x0 < 3.5:
        n = 1
    u = Vector((1, 0, 0))
    t = 0.0
    for k in range(n):
        f = picks[g.rnd.randrange(len(picks))]
        used = f(g, a + u * t, 0.0, Vector((0, -1, 0)), 0.45, u)
        t += max(0.15, used) + 0.08


def rail(g, x0, y0, x1, y1, z, cells, kinds, mshop=None):
    """A clothes rail along a wall with garments on hangers."""
    a, b = Vector((x0, y0, z)), Vector((x1, y1, z))
    g.tube([a, b], 0.014, "steel", sides=6)
    for p in (a, b):
        g.tube([p, p + Vector((0, 0, -z + 0.18))], 0.014, "steel", sides=6)
    L = (b - a).length
    u = (b - a) / L
    along = math.atan2(u.y, u.x)
    t = 0.2
    while t < L - 0.2:
        p = a + u * t
        g.garment(p.x, p.y, p.z, along, cells[g.rnd.randrange(len(cells))], kinds[g.rnd.randrange(len(kinds))], s=g.rnd.uniform(0.95, 1.05))
        t += g.rnd.uniform(0.09, 0.13)


def pegboard(g, x, y0, y1, z0, z1, face, items):
    """Tools hung on a wall board: items are (key) Poly Haven tools or 'shoe' for horseshoes."""
    d = Vector((math.cos(face), math.sin(face), 0))
    g.box((x, (y0 + y1) / 2, (z0 + z1) / 2), (0.03, y1 - y0, z1 - z0), 0.0, "rack_wood")
    y = y0 + 0.15
    while y < y1 - 0.12:
        key = items[g.rnd.randrange(len(items))]
        if key == "shoe":
            for k in range(3):
                g.horseshoe(x + d.x * 0.02, y, z1 - 0.15 - k * 0.2, face)
            y += 0.18
            continue
        dm = g.dim(key)
        h = max(dm.z, dm.y)
        zc = z0 + (z1 - z0) * 0.5 - h / 2
        tilt = ('X', 0.0)
        g.put(key, x + d.x * (0.03 + min(dm.x, dm.y) / 2), y, max(z0 + 0.02, zc), face + math.pi / 2)
        y += min(dm.x, dm.y, 0.3) + 0.12 if dm.x < 0.25 else 0.25


def dress(lib, theme_name, rows, hw, hd, seed, cols, FLOOR, WT, CEIL):
    """Build the goods object for one shop. rows: back wall shelf rows (and the side rows when the theme keeps
    side shelves). Returns (object, side-shelves-wanted)."""
    global SIGN_WALL
    g = Goods(lib, 500 + seed)
    fl = FLOOR + 0.0
    SIGN_WALL = (hd - WT, fl)
    zs = sorted({z for _, _, _, z in rows})
    def hmax_of(z):
        above = [q for q in zs if q > z + 0.01]
        return (above[0] - z - 0.06) if above else min(0.75, CEIL - 0.1 - z)
    THEMES[theme_name](g, rows, hw, hd, fl, cols, hmax_of, WT, CEIL)
    tall = [v.co for v in g.bm.verts if abs(v.co.x) < 0.95 and hd - WT - 0.8 < v.co.y and v.co.z > fl + 2.05 + 0.02 + SIGN_CLEAR + 0.04]
    if tall:
        raise SystemExit("SIGN HIDDEN: %s goods stand up to %.2f m in front of the trade board (B1829)" % (theme_name, max(c.z for c in tall) - fl))
    # the trade board over the back shelves, facing the door (clear of the shelf tops and the ceiling beams)
    g.trade_board(theme_name, 0.0, hd - WT, fl + 2.45, 1.9, 0.3, -math.pi / 2)
    extras(g, theme_name, hw, hd, fl, WT, cols)
    print("GOODS shop", theme_name, "tris", g.tris(), "placed", sorted(STATS.items(), key=lambda kv: -kv[1])[:6])
    STATS.clear()
    return g


PORCH = {   # goods out on the boardwalk in front of the shop, clear of the doorway (left end, right end)
    "feed": (["sacks"], ["bale", "bucket"]),
    "treats": (["apples"], ["sacks", "bucket"]), "tack": (["saddle"], ["bucket", "crate"]),
    "clothing": (["boots_rubber", "bucket_hat"], ["crate"]), "equipment": (["barrow", "jerry"], ["tools", "bucket"]),
    "farrier": (["bucket", "crate"], ["bale"]), "general": (["sacks"], ["crate", "apples"]),
    "sales": (["bale"], ["bucket", "crate"]), "breeding": (["bale"], ["bucket"]), "vet": (["bucket"], ["crate"]),
    "bakery": (["crate"], ["plant"]), "cafe": (["plant"], ["plant"]), "diner": (["crate"], ["plant"]),
    "grocery": (["apples", "crate"], ["apples"]), "jewelry": (["plant"], ["plant"]), "books": (["crate"], ["plant"]),
    "gifts": (["plant", "crock"], ["basket"]), "fish": (["crate", "bucket"], ["basket", "crate"]),
}


WINDOW = {   # B511: a dressed display behind each front window, so the street can see what the shop sells (left, right)
    "tack": (["horse_bust", "brass_a"], ["lamp", "bucket"]), "clothing": (["bucket_hat", "boots_rubber"], ["boots_rubber", "bucket_hat"]),
    "treats": (["basket", "crock"], ["jug", "basket"]), "feed": (["bucket", "crock"], ["gallon", "basket"]),
    "equipment": (["toolbox", "oil_can"], ["lamp", "oil_tin", "hatchet"]), "farrier": (["hammer", "toolbox"], ["lamp", "bucket"]),
    "general": (["lamp", "crock"], ["cans", "basket"]), "vet": (["medbox", "spray"], ["bleach", "medtape"]),
    "bakery": (["cake", "buns"], ["croissant", "bowl_big"]), "cafe": (["plate", "cake"], ["vase", "plant"]),
    "diner": (["plate", "jug"], ["bowl", "cake"]), "grocery": (["bananas", "basket"], ["cans", "cartons"]),
    "jewelry": (["watch", "vase"], ["brass_a", "statue"]), "books": (["binder", "clock"], ["frame", "lamp"]),
    "gifts": (["vase_old", "horse_bust"], ["photo", "crock"]), "sales": (["horse_bust"], ["photo"]),
    "breeding": (["horse_bust"], ["photo"]), "fish": (["bucket_hat", "basket"], ["lamp", "crock"]),
}


def window_displays(g, theme, hw, hd, fl, WT):
    """B511 third pass. A wood display base behind each front window (openings x 2..4 each side, sill at 1.15) with the trade's goods
    on it, spaced along the base and turned to the street."""
    left, right = WINDOW.get(theme, ([], []))
    y, top = -hd + WT + 0.17, fl + 0.94
    for side, keys in ((-1, left), (1, right)):
        if not keys:
            continue
        cx = side * (2 * hw / 3)
        g.box((cx, y, fl + 0.47), (1.8, 0.3, 0.94), 0.0, "rack_wood")
        widths = [max(g.dim(k).x, g.dim(k).y) for k in keys]
        keep = []
        for k, wd in zip(keys, widths):
            if sum(w for _, w in keep) + wd + 0.1 * len(keep) <= 1.7:
                keep.append((k, wd))
        span = sum(w for _, w in keep) + 0.12 * (len(keep) - 1)
        x = cx - span / 2
        for k, wd in keep:
            g.put(k, x + wd / 2, y, top, -math.pi / 2 + g.rnd.uniform(-0.35, 0.35))
            x += wd + 0.12


def extras(g, theme, hw, hd, fl, WT, cols=None):
    """What every real shop has besides its stock (B511 second pass): a door mat, framed pictures on
    the side walls above the shelves, a chalkboard price list on the counter front, a bell (and a scale where goods
    are weighed) on the counter, and goods out on the front porch."""
    # door mat just inside
    g.box((0.0, -hd + WT + 0.55, fl + 0.006), (1.2, 0.7, 0.012), 0.0, "hessian")
    # pictures high on the side walls (above shelves and racks, under the beams); where the layout leaves a wall
    # bare (B602: short or one-sided shelves) bigger pictures hang at eye level there
    side = LAYOUT.get("side", "long")
    for s in ((-1, 1) if wants_side_shelves(theme) else ()):      # tack, clothing, farrier: the walls carry goods
        x = s * (hw - WT)
        face = math.pi if s > 0 else 0.0
        bare = side == "one" and s != LAYOUT.get("one_side", 1)
        nook = LAYOUT.get("nook", 0) == s
        # B511 (prints read from the door): on an open stretch of wall the trade print hangs big at eye height; where
        # shelves fill the wall the pictures hang in the clear band above the top row of goods, as large as it allows
        spots = [(-1.5, 1.6, 0.8, 0.6), (0.3, 1.7, 0.5, 0.36), (2.0, 1.7, 0.62, 0.42)] if bare else \
                [(-1.2, 1.6, 0.8, 0.6), (1.9, 2.6, 0.54, 0.36)] if side == "short" else [(-1.3, 2.6, 0.54, 0.36), (1.6, 2.6, 0.54, 0.36)]
        for k, (y, z, pw, ph_) in enumerate(spots):
            if nook and y > 0.2 + bk():              # that stretch of wall is inside the stockroom
                continue
            trade = TRADE_PRINTS.get(theme)
            if trade and ((k + s) % 2 == 0 or (k == 0 and side != "long")):   # the eye-height one is always the trade print
                cell, q = "prints", trade[g.rnd.randrange(len(trade))]
            else:
                cell, q = "paintings", g.rnd.randrange(4)
            g.panel(cell, ((q % 2) / 2, 1 - (q // 2 + 1) / 2, (q % 2 + 1) / 2, 1 - (q // 2) / 2), x, y, fl + z,
                    pw, ph_, face, frame="gold" if (k + s) % 2 else "rack_wood")
    if LAYOUT.get("rug"):
        g.box((0.0, -1.1, fl + 0.013), (1.25, 2.7, 0.012), 0.0, ("plaid_red", "hessian", "plaid_green", "knit_cream")[g.rnd.randrange(4)])
    # chalkboard on the counter front, facing the door
    k = CHALK_OF.get(theme, 0)
    cx0, cx1 = counter_span()
    g.panel("chalk", ((k % 2) / 2 + 0.01, 1 - (k // 2 + 1) / 2 + 0.01, (k % 2 + 1) / 2 - 0.01, 1 - (k // 2) / 2 - 0.01),
            cx0 + 0.95, 2.3 + bk() - 0.34, fl + 0.5, 0.62, 0.62, -math.pi / 2, frame="rack_wood", depth=0.02, border=0.03)
    # bell and a ledger on the counter; a scale where goods are weighed
    top = fl + 1.02
    g.register(cx0 + 0.55, 2.3 + bk(), top)
    g.bell(cx0 + 1.05, 2.15 + bk(), top)
    g.book(cx0 + 1.4, 2.35 + bk(), top, 0.2, g.rnd.randrange(8), 0.035, 0.3, 0.22)
    if theme in ("feed", "grocery", "general", "bakery", "treats", "garden", "fish"):
        g.scale(cx1 - 0.4, 2.35 + bk(), top, 0.0)
    # ---- signage and the small things a working shop collects (B511 third pass)
    # OPEN beside the door outside, "Thank You, Come Again" over the door inside
    if LAYOUT.get("isl_fixed"):
        # a city store's is smaller and sits flat on the brick pier between the door post and the plate glass (0.89 to
        # 1.20 m): the town size hung 0.18 m out over the glass, which is set back, so it stood in the air (B1959)
        g.panel("signs", _sign_sub("open"), 1.045, -hd, fl + 1.55, 0.24, 0.16, -math.pi / 2, frame="paint_white", depth=0.012, border=0.012)
    else:
        g.panel("signs", _sign_sub("open"), 1.18, -hd - 0.03, fl + 1.55, 0.36, 0.24, -math.pi / 2, frame="paint_white", depth=0.015, border=0.015)
    # (a city store's is smaller, to sit between the doorway and the crown molding; B1829)
    if LAYOUT.get("isl_fixed"):
        g.panel("signs", _sign_sub("thanks"), 0.0, -hd + WT + 0.02, fl + 2.57, 0.33, 0.198, math.pi / 2, frame="rack_wood", depth=0.015, border=0.014)
    else:
        g.panel("signs", _sign_sub("thanks"), 0.0, -hd + WT + 0.02, fl + 2.64, 0.45, 0.27, math.pi / 2, frame="rack_wood", depth=0.015, border=0.02)
    # a sign hung from the ceiling over the display table nearest the door
    isl = [(x, y) for x, y in ((v.x, v.y) for v in _islands(hw, fl)) if y < -1.0]
    if isl:
        ix, iy = isl[0]
        food = theme in ("bakery", "cafe", "diner", "treats", "grocery", "fish")
        key = (("special", "sale") if food else ("sale", "new"))[g.rnd.randrange(2)]
        for face in (-math.pi / 2, math.pi / 2):                               # readable from the door and from the counter
            g.panel("signs", _sign_sub(key), ix, iy - 0.012 * (1 if face < 0 else -1), fl + 2.12, 0.6, 0.4, face,
                    frame="rack_wood", depth=0.01, border=0.02)
        for sx in (-0.26, 0.26):
            g.box((ix + sx, iy, fl + 2.57), (0.008, 0.008, 0.5), 0.0, "iron")
    # a wall calendar on the back wall beside the trade board (not where the back-room door is)
    g.panel("signs", _sign_sub("calendar"), -1.35 if LAYOUT.get("back") != "split" else -1.75, hd - WT - 0.01, fl + 2.44,
            0.42, 0.28, -math.pi / 2, frame=None, depth=0.008)
    # a wall clock on the back wall, on the other side of the trade board from the calendar
    if theme not in ("gifts", "jewelry"):
        g.wall_clock(1.35 if LAYOUT.get("back") != "split" else 1.75, hd - WT - 0.012, fl + 2.44, g.rnd.randrange(12), g.rnd.randrange(12))
    # a cork notice board by the door, on the wall without the stove: notices, a horse-for-sale flyer, receipts
    nside = -LAYOUT.get("stove", 0) or (1 if LAYOUT.get("swap") else -1)
    nx, ny, nz = nside * (hw - WT - 0.012), -hd + WT + 1.05, fl + 1.5
    face = 0.0 if nside < 0 else math.pi
    g.panel("hessian", (0.0, 0.0, 1.0, 1.0), nx, ny, nz, 0.8, 0.55, face, frame="rack_wood", depth=0.015, border=0.03)
    for k in range(6):
        px_ = ny - 0.3 + (k % 3) * 0.3 + g.rnd.uniform(-0.04, 0.04)
        pz_ = nz + (0.12 if k < 3 else -0.13) + g.rnd.uniform(-0.03, 0.03)
        cell = ("paint_white", "paint_white", "ceramic_white", "chalk_paper" if "chalk_paper" in g.lib.atlas.cells else "paint_white")[k % 4]
        w_, h_ = (0.16, 0.2) if k % 2 else (0.2, 0.14)
        g.box((nx - nside * 0.026, px_, pz_), (0.004, w_, h_), g.rnd.uniform(-0.08, 0.08), cell)
        g.box((nx - nside * 0.03, px_, pz_ + h_ / 2 - 0.02), (0.008, 0.012, 0.012), 0.0, ("paint_red", "plastic_blue", "gold")[k % 3])
    # the small things a working shop collects, picked per shop so no two look alike (B511 clutter variety)
    r = g.rnd
    bx, by = 1.12, -hd + WT + 0.1
    door = r.randrange(3)
    if door != 1:                                                              # a broom leaning by the door
        g.tube([Vector((bx, by + 0.22, fl + 0.06)), Vector((bx, by, fl + 1.42))], 0.014, "rack_wood")
        g.box((bx, by + 0.23, fl + 0.07), (0.3, 0.07, 0.14), 0.0, "hay")
    if door == 1:                                                              # a potted plant instead
        g.put("plant", bx + 0.05, by + 0.2, fl, r.uniform(0, 3.0), s=0.9)
    elif door == 2:                                                            # and a pair of boots left by it
        g.put("boots_rubber", bx + 0.32, by + 0.12, fl, 0.3, s=0.9)
    ret = LAYOUT.get("ret", 0)
    cy_ = 2.3 + bk()
    sx_ = cx0 + 0.45 if ret > 0 else cx1 - 0.55
    behind = r.randrange(3)
    if behind != 2:                                                            # a stool behind the counter
        sy_ = cy_ + 0.85
        g.lathe((sx_, sy_, fl + 0.6), [(0.0, 0.0), (0.155, 0.0), (0.17, 0.012), (0.17, 0.034), (0.158, 0.045), (0.0, 0.045)], "rack_wood", sides=40)
        leg = lambda a_, h_: Vector((sx_ + (0.185 - 0.085 * h_ / 0.6) * math.cos(a_), sy_ + (0.185 - 0.085 * h_ / 0.6) * math.sin(a_), fl + h_))
        for q_ in range(4):
            a_ = 0.785 + q_ * math.pi / 2
            g.tube([leg(a_, 0.605), leg(a_, 0.0)], 0.016, "rack_wood")
            h_ = 0.2 if q_ % 2 else 0.28
            g.tube([leg(a_, h_), leg(a_ + math.pi / 2, h_)], 0.01, "rack_wood", sides=5)                    # a rung to rest your feet on
        SEAT(sx_, sy_, fl + 0.645, 0.0, -1.0, 0.34, 0.34, 0.645, False)                # Sit, facing the counter (B1908)
    else:                                                                      # or a crate to sit on
        g.put("crate", sx_, cy_ + 0.85, fl, r.uniform(-0.3, 0.3), s=0.75)
    g.put(("bucket", "basket", "bucket")[behind], cx0 + 0.3 if ret <= 0 else cx1 - 0.3, cy_ + 0.62, fl, 0.4, s=0.8)
    # stock still in its crates at the end of the counter, where there is floor to spare
    nook = LAYOUT.get("nook", 0)
    for side_, edge in ((1, cx1), (-1, cx0)):
        if hw - abs(edge) > 1.95 and nook != side_ and ret != side_ and r.random() < 0.7:
            kx = edge + side_ * 0.48
            dm = g.dim("crate")
            g.put("crate", kx, cy_ - 0.05, fl, r.uniform(-0.2, 0.2))
            if r.random() < 0.6:
                g.put("crate", kx + r.uniform(-0.05, 0.05), cy_ - 0.05, fl + dm.z, r.uniform(0.3, 0.9), s=0.8)
            else:
                g.put("basket", kx, cy_ - 0.05, fl + dm.z, r.uniform(0, 3.0), s=0.8)
            break
    window_displays(g, theme, hw, hd, fl, WT)
    # the porch: deck top 0.09 below the floor's 0.18; clear of the 1.5 m doorway
    py, pz = -hd - 0.62, fl - 0.09
    left, right = PORCH.get(theme, ([], []))
    for side, keys in ((-1, left), (1, right)):
        x = side * (hw - 0.95)
        for key in keys:
            if key == "sacks":
                g.sack_pile(x, py, pz, 0.0, ["sack_oats", "sack_sweet", "sack_pellet", "sack_bran"], layers=2)
                w = 1.0
            elif key == "bale":
                g.hay_bale(x, py, pz, 0.0)
                w = 0.95
            elif key == "apples":
                in_crate_tilted("apple", 10)(g, Vector((x - 0.25 * side, py, pz)), 0.0, Vector((0, -1, 0)), 0.5, Vector((side, 0, 0)))
                w = 0.6
            elif key == "saddle":
                g.saddle_stand(x, py, pz, 0.0)
                w = 0.9
            elif key == "barrow":
                g.barrow(x - 0.1 * side, py, pz, 0.0 if side > 0 else math.pi)
                w = 1.25
            elif key == "tools":
                g.tool_bin(x, py + 0.2, pz)
                w = 0.95
            else:
                dm = g.dim(key)
                g.put(key, x, py, pz, g.rnd.uniform(-0.4, 0.4))
                w = max(dm.x, dm.y) + 0.15
            if cols is not None:                       # solid: nobody, and no dog, stands in them (B1899)
                solid_w, solid_d, solid_h = {"sacks": (1.1, 1.0, 0.56),      # the whole pallet and both layers (B1937: only its middle half was solid)
                                              "bale": (0.95, 0.5, 0.45), "apples": (0.6, 0.6, 0.4), "saddle": (0.85, 0.5, 1.2),
                                             "barrow": (1.45, 0.62, 0.64), "tools": (0.9, 0.36, 1.3)}.get(key) or (w - 0.15, w - 0.15, g.dim(key).z)
                cols.append((x - (0.1 * side if key == "barrow" else 0.0), py + (0.2 if key == "tools" else 0.0), pz + solid_h / 2, solid_w, solid_d, solid_h))
            x -= side * w


SIDE_SHELVES = {"tack": False, "clothing": False, "equipment": True, "farrier": False}


def wants_side_shelves(t):
    return SIDE_SHELVES.get(t, True)


def side_x(hw, WT):
    return hw - WT - 0.2


STOCK = None          # the garden center's plants (garden_stock.Stock), built beside the shared goods


@theme("garden")
def _garden(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    """B1508: every kind of plant Frank sells, as pots, crates and packets (garden_stock.py)."""
    global STOCK
    import garden_stock
    me = globals()
    sg = type("sg", (), {k: staticmethod(me[k]) for k in ("ph", "fill_rows", "table", "_corners", "_islands", "counter_span", "bk")})
    STOCK = garden_stock.dress(g, sg, rows, hw, hd, fl, cols, H, WT, CEIL)
    garden_stock.floor(g, sg, STOCK, hw, hd, fl, cols, WT)
    garden_stock.outside(g, sg, STOCK, hw, hd, fl, cols, WT)


@theme("feed")
def _feed(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    sacks = ["sack_oats", "sack_sweet", "sack_pellet", "sack_bran"]
    def sack_on_shelf(g_, p, rz, n_, hmax, u):
        if hmax < 0.36:
            return 0
        for k in range(2):
            q = p + u * (0.13 + k * 0.28)
            g_.lump(q, (0.26, 0.2, min(0.42, hmax - 0.02)), sacks[g_.rnd.randrange(4)], rz, top=0.03)
        return 0.56
    fill_rows(g, rows, [sack_on_shelf, sack_on_shelf, ph("bucket", s=0.6), ph("jerry"), tins("tins_care", 5), licks(),
                        tins("tins_care", 4, 0.26, 0.05, True)], H)
    c1, c2 = _corners(hw, hd, fl)
    for c in (c1, c2):
        g.hay_bale(c.x, c.y, c.z, 0.0)
        g.hay_bale(c.x, c.y + 0.46, c.z, 0.0)
        g.hay_bale(c.x, c.y + 0.2, c.z + 0.4, math.pi / 2 * 0.1)
    for c in _islands(hw, fl):
        g.sack_pile(c.x, c.y, c.z, 0.0, sacks, layers=3)
        cols.append((c.x, c.y, fl + 0.4, 1.1, 1.0, 0.8))
    counter_goods(g, [tins("tins_care", 3), licks()])


@theme("treats")
def _treats(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [jars("jars_treat", 4), jars("jars_treat", 3, 0.26, 0.065), in_basket("apple"), carrots(), licks(),
                        tins("tins_care", 4), jars("jars_treat", 5, 0.16, 0.05)], H)
    c1, c2 = _corners(hw, hd, fl)
    for c, fruit in ((c1, "apple"), (c2, "apple")):
        top = table(g, c, w=0.9, d=0.6, h=0.7)
        in_crate_tilted(fruit, 12)(g, top + Vector((-0.25, 0, 0)), 0.0, Vector((0, -1, 0)), 0.4, Vector((1, 0, 0)))
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [jars("jars_treat", 3), in_basket("apple", 6), carrots()])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [jars("jars_treat", 3), in_basket("apple", 6)])


@theme("tack")
def _tack(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [helmets("felt_black"), helmets("leather_black"), boots_pair("leather_black"), boots_pair("leather"),
                        ph("cleaner", 3), brushes(), folded_stack(["wool_red", "wool_navy", "knit_cream"]), tins("tins_care", 4)], H)
    sx = side_x(hw, WT)
    for s in (-1, 1):
        x = s * (hw - WT - 0.02)
        face = math.pi if s > 0 else 0.0
        bri = lambda y, z: g.bridle(x, y, fl + z, face, "leather" if g.rnd.random() < 0.7 else "leather_black")
        mode = (LAYOUT.get("wallv", 0) + (1 if s > 0 else 0)) % 3       # B602: the two walls differ, and so do the shops
        if mode == 0:                                                     # saddles two high, bridles over them
            for y in (-1.6, -0.2, 1.2):
                g.saddle_rack(x, y, fl + 1.05, face)
                g.saddle_rack(x, y, fl + 1.95, face)
            for y in (-2.5, -0.9, 0.5, 1.9):
                bri(y, 2.45)
        elif mode == 1:                                                   # one row of saddles at hand height, a long row of bridles
            for y in (-2.0, -0.7, 0.6, 1.9):
                g.saddle_rack(x, y, fl + 1.35, face)
            for y in (-2.6, -1.9, -1.2, -0.5, 0.2, 0.9, 1.6, 2.3):
                bri(y, 2.4)
        else:                                                             # a bridle wall, two saddles at its ends
            for y in (-1.7, -1.0, -0.3, 0.4, 1.1):
                bri(y, 2.4)
                bri(y + 0.35, 1.55)
            for y in (-2.5, 2.2):
                g.saddle_rack(x, y, fl + 1.2, face)
        cols.append((s * (hw - WT - 0.35), 0.0, fl + 1.2, 0.7, 4.6, 2.4))
    c1, c2 = _corners(hw, hd, fl)
    for c in (c1, c2):
        g.saddle_stand(c.x, c.y, c.z, 0.0)
    for i, c in enumerate(_islands(hw, fl)):
        # a blanket rack: two posts and bars with saddle pads over them
        for yy in (-0.25, 0.25):
            g.tube([c + Vector((-0.55, yy, 0.0)), c + Vector((-0.55, yy, 0.9))], 0.02, "steel")
            g.tube([c + Vector((0.55, yy, 0.0)), c + Vector((0.55, yy, 0.9))], 0.02, "steel")
            g.tube([c + Vector((-0.55, yy, 0.9)), c + Vector((0.55, yy, 0.9))], 0.016, "steel")
            g.blanket(c.x, c.y + yy, c.z + 0.92, 0.0, ("wool_red", "wool_navy", "plaid_blue", "canvas_tan")[g.rnd.randrange(4)], w=0.9, hang=0.45)
        cols.append((c.x, c.y, fl + 0.45, 1.2, 0.7, 0.9))
    counter_goods(g, [brushes(), ph("cleaner", 2), helmets("felt_black")])


@theme("clothing")
def _clothing(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [folded_stack(["denim", "denim", "canvas_tan"]), folded_stack(["plaid_red", "plaid_blue", "plaid_green"]),
                        folded_stack(["knit_cream", "knit_gray"]), hats("felt_brown"), hats("felt_black"), hats("felt_white"),
                        boots_pair("leather"), ph("bucket_hat"), ph("boots_rubber")], H)
    for s in (-1, 1):
        x = s * (hw - WT - 0.35)
        fab = ["plaid_red", "plaid_blue", "plaid_green", "denim", "knit_cream", "canvas_tan"]
        mode = (LAYOUT.get("wallv", 0) + (1 if s > 0 else 0)) % 3       # B602: the two walls differ, and so do the shops
        if mode == 0:
            rail(g, x, -2.4, x, 1.6, fl + 1.75, fab, ["shirt", "shirt", "coat"])
        elif mode == 1:                                                   # coats at the front, shirts lower at the back
            rail(g, x, -2.4, x, -0.5, fl + 1.8, fab, ["coat"])
            rail(g, x, 0.0, x, 1.6, fl + 1.5, fab, ["shirt"])
        else:                                                             # shirts, then a rail of jeans
            rail(g, x, -2.4, x, 0.0, fl + 1.7, fab, ["shirt"])
            rail(g, x, 0.5, x, 1.6, fl + 1.2, ["denim", "denim", "canvas_tan", "knit_gray"], ["jeans"])
        cols.append((x, -0.4, fl + 1.0, 0.6, 4.2, 2.0))
    c1, c2 = _corners(hw, hd, fl)
    for c in (c1, c2):
        top = table(g, c, w=0.9, d=0.6, h=0.75)
        table_goods(g, top, [hats("felt_brown"), boots_pair("leather_black")], w=0.8, rows=1)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [folded_stack(["denim", "canvas_tan"]), folded_stack(["plaid_red", "plaid_blue", "knit_cream"])])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    # a rack of jeans by the door
    # (moved off the doorway, where it blocked the way in: now along the bare stretch of the front wall)
    isx = sum(x for x, _ in LAYOUT.get("islands", ISLANDS[0]))
    jx = -2.3 if isx > 0.1 else 2.3 if isx < -0.1 else (-2.3 if LAYOUT.get("swap") else 2.3)
    jy = -3.0 - bk()
    rail(g, jx - 0.75, jy, jx + 0.75, jy, fl + 1.15, ["denim", "denim", "canvas_tan", "knit_gray"], ["jeans"])
    cols.append((jx, jy, fl + 0.6, 1.6, 0.5, 1.2))
    counter_goods(g, [hats("felt_brown"), folded_stack(["plaid_red", "denim"])])


@theme("equipment")
def _equipment(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("toolbox"), ph("oil_tin", 3), ph("oil_can", 2), ph("jerry"), ph("jerry_metal"), ph("tape", 4), ph("bucket", s=0.55),
                        ph("cleaner", 3), ph("lamp"), ph("hammer", 3), tins("tins_care", 4)], H)
    c1, c2 = _corners(hw, hd, fl)
    for c, k in ((c1, 0), (c2, 1)):
        g.put("jerry_metal", c.x - 0.3, c.y, c.z, 0.2)
        g.put("jerry", c.x + 0.25, c.y + 0.1, c.z, -0.3)
        g.put("toolbox", c.x, c.y + 0.4, c.z, 0.0)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [ph("toolbox"), ph("hatchet", 2), ph("saw"), ph("hammer", 2), ph("tape", 3), ph("crowbar", 2)])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    for k in range(3):
        g.put(("sledge", "spade", "sledge")[k], hw - WT - 0.22, -3.6 - bk() + k * 0.25, fl, -math.pi / 2, tilt=('X', 0.1))
    counter_goods(g, [ph("tape", 2), ph("oil_tin", 2), ph("hammer")])


@theme("farrier")
def _farrier(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [tins("tins_care", 4), ph("toolbox"), ph("hammer", 3), brushes(), ph("oil_tin", 2), ph("cleaner", 3),
                        ph("mallet", 2)], H)
    for s in (-1, 1):
        x = s * (hw - WT - 0.03)
        face = math.pi if s > 0 else 0.0
        pegboard(g, x, -2.6, 2.0, fl + 0.9, fl + 2.4, face, ["shoe", "shoe", "hammer", "hatchet", "saw", "crowbar", "mallet", "tape"])
        cols.append((s * (hw - WT - 0.1), -0.3, fl + 1.2, 0.2, 4.6, 2.4))
    # anvil on a stump and a forge corner
    c1, c2 = _corners(hw, hd, fl)
    g.lathe(c1, [(0.0, 0), (0.22, 0), (0.24, 0.05), (0.22, 0.55), (0.0, 0.56)], "brush_wood", sides=12)
    a = c1 + Vector((0, 0, 0.56))
    g.box(a + Vector((0, 0, 0.06)), (0.28, 0.16, 0.12), 0.0, "iron")
    g.box(a + Vector((0, 0, 0.16)), (0.12, 0.1, 0.1), 0.0, "iron")
    g.box(a + Vector((0.04, 0, 0.25)), (0.4, 0.12, 0.08), 0.0, "iron")
    g.lathe(a + Vector((0.36, 0, 0.21)), [(0.0, 0), (0.05, 0.0), (0.0, 0.08)], "iron", sides=8)
    g.put("hammer", a.x - 0.05, a.y, a.z + 0.29, 0.0, tilt=('Y', 1.5708))
    for k in range(4):
        g.horseshoe(c2.x - 0.3 + k * 0.18, c2.y, c2.z + 0.9, -math.pi / 2)
    top = table(g, c2, w=0.9, d=0.6, h=0.75)
    for c in _islands(hw, fl):
        top = table(g, c)
        for k in range(8):
            g.tube([top + Vector((-0.4 + k * 0.11 + math.sin(a_) * 0.05, math.cos(a_) * 0.055, 0.008)) for a_ in
                    [math.radians(-110 + j * 27.5) for j in range(9)]], 0.009, "iron", sides=4)
        g.put("toolbox", top.x + 0.2, top.y + 0.15, top.z, 0.0)
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [ph("hammer", 2), tins("tins_care", 3)])


@theme("general")
def _general(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("cans", 3), ph("cartons"), jars("jars_food", 4), ph("jug"), ph("enamel"), ph("lamp"), in_basket("apple"),
                        ph("bucket_hat"), ph("gloves", 2), ph("oil_tin", 2), grocery_boxes(), ph("gallon", 2)], H)
    c1, c2 = _corners(hw, hd, fl)
    g.sack_pile(c1.x, c1.y, c1.z, 0.0, ["sack_flour", "sack_oats", "sack_seed"], layers=2)
    g.put("crock", c2.x, c2.y, c2.z, 0.0)
    g.put("bucket", c2.x + 0.4, c2.y + 0.4, c2.z, 0.0)
    g.put("crate", c2.x - 0.1, c2.y + 0.55, c2.z, math.pi / 2)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [in_basket("apple", 6), jars("jars_food", 3), ph("lamp"), folded_stack(["plaid_red", "knit_cream"])])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [jars("jars_food", 3), ph("lamp")])


@theme("sales")
def _sales(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [trophies(), ph("horse_bust"), ph("photo", 2), ph("statue"), ph("binder", 2), rosettes_f(), ph("frame")], H)
    c1, c2 = _corners(hw, hd, fl)
    g.saddle_stand(c1.x, c1.y, c1.z, 0.0)
    top = table(g, c2, w=0.9, d=0.6, h=0.78)
    g.put("horse_bust", top.x, top.y, top.z, 0.0)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [ph("binder"), ph("photo", 2), trophies(), rosettes_f()])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [ph("binder"), ph("photo"), trophies()])


def rosettes_f():
    def f(g, p, rz, n_, hmax, u):
        if hmax < 0.28:
            return 0
        for k in range(3):
            q = p + u * (0.07 + k * 0.14) - n_ * 0.12
            g.rosette(q.x, q.y, q.z + 0.24, rz, g.rnd.randrange(4))
        return 0.42
    return f


@theme("breeding")
def _breeding(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("binder", 2), ph("medbox"), tins("tins_vet", 4), ph("spray", 3), ph("photo", 2), trophies(), rosettes_f(),
                        ph("horse_bust")], H)
    c1, c2 = _corners(hw, hd, fl)
    for c in (c1, c2):
        g.hay_bale(c.x, c.y, c.z, 0.0)
        g.hay_bale(c.x, c.y + 0.46, c.z, 0.0)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [ph("binder"), ph("photo"), ph("medbox")])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [ph("binder"), ph("photo")])


@theme("vet")
def _vet(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("medbox"), tins("tins_vet", 5), tins("tins_vet", 4, 0.24, 0.045, True), ph("spray", 3), ph("bleach", 2),
                        ph("medtape", 4), ph("binder"), jars("jars_treat", 3)], H)
    c1, c2 = _corners(hw, hd, fl)
    top = table(g, c1, w=1.0, d=0.6, h=0.9, cell="steel")              # exam table
    g.put("medbox", top.x, top.y, top.z, 0.0)
    g.put("bucket", c2.x, c2.y, c2.z, 0.0)
    g.sack_pile(c2.x + 0.0, c2.y + 0.6, c2.z, 0.0, ["sack_sweet", "sack_oats"], layers=2)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [tins("tins_vet", 4), ph("medbox"), ph("spray", 2)])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [ph("binder"), tins("tins_vet", 3), ph("medtape", 3)])


@theme("bakery")
def _bakery(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    def tray_of(key, n=5):
        def f(g_, p, rz, n_, hmax, u):
            q = p + u * 0.25
            g_.box((q.x, q.y, q.z + 0.01), (0.48, 0.32, 0.02), rz, "steel")
            for k in range(n):
                o = Matrix.Rotation(rz, 3, 'Z') @ Vector(((k % 3 - 1) * 0.14, (k // 3 - 0.5) * 0.12, 0))
                g_.put(key, q.x + o.x, q.y + o.y, q.z + 0.02, rz + g_.rnd.uniform(-0.3, 0.3))
            return 0.5
        return f
    def loaves(g_, p, rz, n_, hmax, u):
        for k in range(3):
            q = p + u * (0.12 + k * 0.2)
            g_.lump(q, (0.17, 0.28, 0.12), "bread", rz, noise=0.04)
        return 0.6
    fill_rows(g, rows, [tray_of("croissant"), ph("buns"), loaves, loaves, in_basket("croissant", 5), ph("cake"), jars("jars_food", 3)], H)
    c1, c2 = _corners(hw, hd, fl)
    g.sack_pile(c1.x, c1.y, c1.z, 0.0, ["sack_flour"], layers=2)
    top = table(g, c2, w=0.9, d=0.6, h=0.8)
    g.put("cake", top.x - 0.2, top.y, top.z, 0.0)
    g.put("cake", top.x + 0.2, top.y, top.z, 0.0)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [tray_of("croissant", 6), loaves, ph("buns")])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [ph("cake"), tray_of("croissant", 4), loaves])


def _dining(g, hw, fl, cols, food):
    """Café or diner tables with chairs and a meal on each."""
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c, w=0.9, d=0.9, h=0.76, cell="paint_white", top="rack_wood")
        for s in (-1, 1):
            ch = c + Vector((s * 0.7, 0, 0))
            chair(g, ch, s)
            SEAT(ch.x - s * 0.03, ch.y, fl + 0.47, -s, 0.0, 0.42, 0.42, 0.47)                # facing the table
            cols.append((ch.x, ch.y, fl + 0.235, 0.42, 0.42, 0.47))
            cols.append((ch.x + s * 0.19, ch.y, fl + 0.485, 0.05, 0.42, 0.97))
            g.put("plate", top.x + s * 0.2, top.y, top.z, 0.0)
            g.put(food[(i + s) % len(food)], top.x + s * 0.2, top.y, top.z + 0.02, g.rnd.uniform(0, 6.28))
        g.put("jug", top.x, top.y + 0.25, top.z, 0.0, s=0.7)
        cols.append((c.x, c.y, fl + 0.38, 0.9, 0.9, 0.76))


@theme("cafe")
def _cafe(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("jug"), ph("plate", 3), ph("bowl", 3), ph("enamel"), jars("jars_food", 4), ph("cans", 2), in_basket("croissant", 5),
                        ph("cake")], H)
    _dining(g, hw, fl, cols, ["croissant", "cake", "croissant"])
    c1, c2 = _corners(hw, hd, fl)
    g.put("crock", c1.x, c1.y, c1.z, 0.0)
    top = table(g, c2, w=0.9, d=0.6, h=0.8)
    g.put("cake", top.x, top.y, top.z, 0.0)
    counter_goods(g, [ph("cake"), in_basket("croissant", 5), ph("jug")])


@theme("diner")
def _diner(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("plate", 3), ph("bowl_big"), ph("enamel"), ph("jug"), ph("cans", 3), jars("jars_food", 4), ph("gallon", 2), ph("buns")], H)
    _dining(g, hw, fl, cols, ["buns", "cake", "bowl"])
    c1, c2 = _corners(hw, hd, fl)
    g.put("crock", c1.x, c1.y, c1.z, 0.0)
    g.put("enamel", c2.x, c2.y, c2.z + 0.0, 0.0)
    counter_goods(g, [ph("enamel"), ph("buns"), ph("jug")])


@theme("grocery")
def _grocery(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("cans", 3), ph("cartons"), grocery_boxes(), grocery_boxes(5), ph("gallon", 2), jars("jars_food", 4), ph("cheese", 2),
                        in_basket("lemon"), in_basket("lime"), ph("buns")], H)
    c1, c2 = _corners(hw, hd, fl)
    for c, picks in ((c1, ["apple", "pear"]), (c2, ["lemon", "yam"])):
        top = table(g, c, w=1.0, d=0.6, h=0.7)
        for k, fr in enumerate(picks):
            in_crate_tilted(fr, 12)(g, top + Vector((-0.5 + k * 0.5, 0, 0)), 0.0, Vector((0, -1, 0)), 0.4, Vector((1, 0, 0)))
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        for k, fr in enumerate((["apple", "pear"], ["lime", "yam"])[i % 2]):
            in_crate_tilted(fr, 12)(g, top + Vector((-0.5 + k * 0.5, -0.0, 0)), 0.0, Vector((0, -1, 0)), 0.4, Vector((1, 0, 0)))
        g.put("bananas", top.x, top.y + 0.2, top.z + 0.1, 0.0)
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    counter_goods(g, [in_basket("apple", 6), ph("bananas")])


@theme("jewelry")
def _jewelry(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [ph("brass_a", 2), ph("brass_b", 2), pots(2), ph("clock"), jewelry_tray(), ph("watch", 3), pots(1)], H)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c, w=1.2, d=0.6, h=0.9, cell="paint_white")
        g.box((top.x, top.y, top.z + 0.015), (1.1, 0.5, 0.03), 0.0, "velvet")
        for k in range(3):
            jewelry_tray()(g, top + Vector((-0.55 + k * 0.38, -0.05, 0.03)), 0.0, Vector((0, -1, 0)), 0.3, Vector((1, 0, 0)))
        for k in range(3):
            g.necklace(top.x - 0.4 + k * 0.4, top.y + 0.18, top.z + 0.18, -math.pi / 2, ("gold", "silver")[k % 2], k % 4)
        cols.append((c.x, c.y, fl + 0.45, 1.2, 0.6, 0.9))
    c1, c2 = _corners(hw, hd, fl)
    for c in (c1, c2):
        top = table(g, c, w=0.7, d=0.5, h=1.0, cell="paint_white")
        g.put(("statue", "vase_old")[c is c2], top.x, top.y, top.z, 0.0)
    counter_goods(g, [jewelry_tray(), ph("watch", 2)])


@theme("books")
def _books_shop(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    fill_rows(g, rows, [books_fill(), books_fill(), books_fill(), ph("photo")], H, skip_mid=False)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        for k in range(5):
            h = 0.0
            for j in range(g.rnd.randint(3, 6)):
                t = g.rnd.uniform(0.03, 0.05)
                g.box((top.x - 0.4 + k * 0.2, top.y + g.rnd.uniform(-0.05, 0.05), top.z + h + t / 2), (0.16, 0.23, t), g.rnd.uniform(-0.1, 0.1),
                      "books", (g.rnd.randrange(8) / 8, 0.3, (g.rnd.randrange(8) + 1) / 8, 0.7))
                h += t
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    c1, c2 = _corners(hw, hd, fl)
    g.put("lamp", c1.x, c1.y, c1.z + table(g, c1, w=0.6, d=0.6, h=0.75).z - c1.z, 0.0)
    g.put("clock", c2.x, c2.y + 0.0, c2.z + 1.6, 0.0)
    counter_goods(g, [books_fill(), ph("lamp")])


@theme("gifts")
def _gifts(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    def candles(g_, p, rz, n_, hmax, u):
        for k in range(3):
            q = p + u * (0.05 + k * 0.08)
            g_.candle(q.x, q.y, q.z, 0.12 + k * 0.04)
        return 0.26
    fill_rows(g, rows, [pots(3), pots(2), ph("brass_a", 2), ph("statue"), ph("photo", 2), ph("bowl_big"), ph("clock"), candles,
                        ph("basket"), ph("horse_bust"), jars("jars_food", 3)], H)
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c)
        table_goods(g, top, [pots(1), ph("photo"), candles, ph("bowl"), ph("statue")])
        cols.append((c.x, c.y, fl + 0.4, 1.1, 0.65, 0.8))
    c1, c2 = _corners(hw, hd, fl)
    g.put("crock", c1.x, c1.y, c1.z, 0.0)
    g.put("basket", c2.x, c2.y, c2.z, 0.0)
    counter_goods(g, [candles, ph("photo"), ph("brass_b")])


# ====================================================================== sea city rooms (B511 for the mer city)
# ------------------------------------------------------------------ fish market (Gull Harbor, B681/B683)
FISH_KINDS = (0.2, 1.0), (0.21, 0.8), (0.3, 0.9), (0.22, 0.7), (0.26, 0.8), (0.33, 0.9)          # (depth of body / length, tail spread): see goods_pictures.FISH
FISH_PROFILE = [(0.0, 0.08, 0.2), (0.03, 0.45, 0.45), (0.09, 0.72, 0.7), (0.18, 0.9, 0.9), (0.3, 1.0, 1.0), (0.45, 0.95, 0.92),
                (0.6, 0.78, 0.72), (0.74, 0.52, 0.48), (0.85, 0.3, 0.3), (0.9, 0.22, 0.22)]       # from the snout: (place along, depth, thickness)
FISH_REACH = 1.6


def fish(g, x, y, z, rz, L=0.34, kind=0):
    """A whole fish lying on its side on the ice: a body that is deep behind the head and narrows to the tail stalk,
    flattened side to side, with an eye, a side fin, a back fin standing off the top edge and a forked tail. Its skin is one painted
    picture seen from the side (B2532: scales, markings, gill and fin rays; it was two flat colors of cloth and paint)."""
    kind %= len(FISH_KINDS)
    deep, spread = FISH_KINDS[kind]
    R = Matrix.Rotation(rz, 3, 'Z')
    c = Vector((x, y, z))
    H, W = L * deep * 0.7, L * 0.05               # half the body depth (across y as it lies) and half its thickness (up)
    sides = 12
    cell = g.lib.fish_cell
    def skin(pts):
        g.sub = gp.fish_cell(kind)
        out = []
        for p in pts:
            q = R.transposed() @ (p.co - c)
            out.append(((0.5 - q.x / L) / 1.12, 0.5 + q.y / (2 * H * FISH_REACH)))
        return out
    rings = []
    for t, r, th in FISH_PROFILE:
        ring = []
        for k in range(sides):
            v = math.sin(2 * math.pi * k / sides)
            # a lens-shaped section: deep across y, thin vertically, its lower side flat on the ice
            ring.append(g.bm.verts.new(c + R @ Vector(((0.5 - t) * L, math.cos(2 * math.pi * k / sides) * H * r, W * th * (1 + v * (0.9 if v > 0 else 0.6))))))
        rings.append(ring)
    for lo, hi in zip(rings, rings[1:]):
        for k in range(sides):
            k2 = (k + 1) % sides
            q = [lo[k], lo[k2], hi[k2], hi[k]]
            g._face(q, cell, skin(q), smooth=True)
    g._face(rings[0][::-1], cell, skin(rings[0][::-1]))         # the snout
    def P(u, v, w):
        return c + R @ Vector(((0.5 - u) * L, v, w))
    top = W * 1.85
    e = P(0.07, H * 0.25, top * 0.62)                                # the eye, on the upturned side: a pale ring and a dark pupil
    g.sub = None
    g.lathe((e.x, e.y, e.z - 0.004), [(0.0, 0.0), (L * 0.026, 0.004), (L * 0.022, 0.0085), (0.0, 0.0095)], "steel", sides=8)
    g.lathe((e.x, e.y, e.z), [(0.0, 0.0), (L * 0.015, 0.005), (0.0, 0.0075)], "iron", sides=6)
    def flap(pts):
        # a thin fin: a face each way up, a millimeter apart, so it shows from above whichever way it was wound
        for q in ([g.bm.verts.new(p + Vector((0, 0, 0.0015))) for p in pts], [g.bm.verts.new(p) for p in pts[::-1]]):
            g._face(q, cell, skin(q))
    # side fin behind the gill, lying on the upturned flank
    flap([P(0.19, -H * 0.1, top * 0.66), P(0.33, -H * 0.05, top * 0.6), P(0.3, -H * 0.45, top * 0.58)])
    # back fin standing off the top edge (lying flat on the ice beside the body) and the belly fin opposite
    flap([P(0.3, H * 0.95, W * 0.9), P(0.38, H * 1.45, W * 0.7), P(0.6, H * 1.25, W * 0.7), P(0.64, H * 0.78, W * 0.8)])
    flap([P(0.62, -H * 0.72, W * 0.6), P(0.7, -H * 1.1, W * 0.5), P(0.78, -H * 0.5, W * 0.5)])
    # tail: two lobes of a forked fan past the stalk, lying on the ice (two convex faces, so any triangulation holds)
    sp = L * 0.14 * spread
    flap([P(0.89, 0.0, W * 0.4), P(0.89, -H * 0.22, W * 0.4), P(1.1, -sp, W * 0.35), P(1.03, -sp * 0.2, W * 0.36)])
    flap([P(0.89, H * 0.22, W * 0.4), P(0.89, 0.0, W * 0.4), P(1.03, sp * 0.2, W * 0.36), P(1.1, sp, W * 0.35)])
    g.sub = None


def ice_bed(g, c, w, d, rz=0.0, tilt=0.0):
    """A steel tray heaped with crushed ice (white lumps), its front edge low so the fish face the shopper."""
    R = Matrix.Rotation(rz, 3, 'Z')
    g.box((c.x, c.y, c.z + 0.03), (w, d, 0.06), rz, "steel")
    g.box((c.x, c.y, c.z + 0.07), (w - 0.04, d - 0.04, 0.02), rz, "ceramic_white")          # packed ice under the heap
    for k in range(int(w / 0.17) * int(max(1, d / 0.17))):
        ox, oy = g.rnd.uniform(-w / 2 + 0.08, w / 2 - 0.08), g.rnd.uniform(-d / 2 + 0.06, d / 2 - 0.06)
        q = c + R @ Vector((ox, oy, 0))
        g.lump((q.x, q.y, q.z + 0.06), (0.17, 0.15, 0.03 + tilt * 0.25 * (oy + d / 2)), "ceramic_white", rz=g.rnd.uniform(0, 3.1), noise=0.35)
    return c + Vector((0, 0, 0.085))


def fish_on_ice(g, top, w, d, rz=0.0, n=None):
    """Fish laid in rows across a bed of ice, with lemons and a parsley sprig between them."""
    R = Matrix.Rotation(rz, 3, 'Z')
    n = n or max(3, int(w / 0.18))
    rows = max(1, int(d / 0.42))
    for r_ in range(rows):
        for k in range(n):
            ox = -w / 2 + 0.12 + k * (w - 0.24) / max(1, n - 1)
            oy = (r_ - (rows - 1) / 2) * 0.4
            q = top + R @ Vector((ox, oy, 0))
            kind = (r_ * 2 + (k // 2) + g.rnd.randrange(2)) % len(FISH_KINDS)       # a few of each kind side by side
            fish(g, q.x, q.y, q.z + 0.01, rz + math.pi / 2 + g.rnd.uniform(-0.2, 0.2), g.rnd.uniform(0.3, 0.44), kind)
    for k in range(2):
        q = top + R @ Vector((g.rnd.uniform(-w / 2 + 0.1, w / 2 - 0.1), -d / 2 + 0.06, 0))
        g.put("lemon", q.x, q.y, q.z + 0.01, g.rnd.uniform(0, 6.28))
        for j in range(4):                    # a sprig of parsley: a few small leafy tufts
            g.lump((q.x + 0.05 + g.rnd.uniform(-0.02, 0.03), q.y + g.rnd.uniform(-0.025, 0.025), q.z + 0.01), (0.03, 0.03, 0.02), "leafy", noise=0.4)


def buoy(g, x, y, z, col):
    g.lathe((x, y, z), [(0.0, 0.0), (0.09, 0.04), (0.12, 0.16), (0.09, 0.28), (0.0, 0.32)], col, sides=10)
    g.box((x, y, z + 0.36), (0.012, 0.012, 0.08), 0.0, "iron")


def net_drape(g, x, y0, y1, z0, z1, face):
    """A fishing net hung on a wall: rope diamonds sagging between two nails, with cork floats along the top rope."""
    nx = math.cos(face) * 0.03
    n = 8
    def at(t, up):            # a point on the net: t along the wall (0..1), up 0 = bottom edge, 1 = top rope
        sag = 0.18 * math.sin(math.pi * t) * (0.6 + 0.4 * up)
        return (x + nx, y0 + (y1 - y0) * t, z0 + (z1 - z0) * up - sag)
    for k in range(n):
        t0, t1 = k / n, (k + 1) / n
        g.tube([at(t0, 1), at((t0 + t1) / 2, 0.5), at(t0, 0)], 0.006, "hessian", sides=4)
        g.tube([at(t1, 1), at((t0 + t1) / 2, 0.5), at(t1, 0)], 0.006, "hessian", sides=4)
        if k % 2 == 0:
            p = at(t0, 1)
            g.lump((p[0] + nx, p[1], p[2] - 0.03), (0.06, 0.05, 0.06), "felt_brown", noise=0.1)
    g.tube([at(i / n, 1) for i in range(n + 1)], 0.009, "hessian", sides=4)


def lobster_pot(g, x, y, z, rz):
    """A slatted wooden lobster trap on the floor."""
    R = Matrix.Rotation(rz, 3, 'Z')
    for sx in (-1, 1):
        for sy in (-1, 1):
            q = Vector((x, y, z)) + R @ Vector((sx * 0.36, sy * 0.24, 0))
            g.box((q.x, q.y, q.z + 0.17), (0.04, 0.04, 0.34), rz, "rack_wood")
    for k in range(6):
        q = Vector((x, y, z)) + R @ Vector((0, -0.24 + k * 0.096, 0))
        g.box((q.x, q.y, q.z + 0.34), (0.76, 0.03, 0.02), rz, "rack_wood")
    g.box((x, y, z + 0.015), (0.76, 0.52, 0.03), rz, "rack_wood")
    for sy in (-1, 1):
        q = Vector((x, y, z)) + R @ Vector((0, sy * 0.24, 0))
        g.box((q.x, q.y, q.z + 0.17), (0.72, 0.01, 0.3), rz, "hessian")


@theme("fish")
def _fish(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    # the back shelves: tinned and jarred fish, pickles, oil lamps and fishermen's hats
    fill_rows(g, rows, [ph("cans", 3), jars("jars_food", 4), tins("jars_food", 5), ph("crock"), ph("jug"), ph("lamp"),
                        in_basket("lemon"), ph("bucket_hat"), ph("gallon", 2)], H)
    # the display tables are iced fish beds; the corner displays a lobster pot and a crate of the morning's catch
    for i, c in enumerate(_islands(hw, fl)):
        top = table(g, c, w=1.2, d=0.7, h=0.72, cell="steel")
        bed = ice_bed(g, top, 1.12, 0.62, tilt=0.12)
        fish_on_ice(g, bed, 1.0, 0.56)
        cols.append((c.x, c.y, fl + 0.4, 1.2, 0.7, 0.8))
    c1, c2 = _corners(hw, hd, fl)
    lobster_pot(g, c1.x, c1.y, c1.z, 0.3)
    g.put("bucket", c1.x + 0.55, c1.y + 0.35, c1.z, 0.0)
    g.put("crate", c2.x, c2.y, c2.z, 0.2)
    d = g.dim("crate")
    bed = ice_bed(g, Vector((c2.x, c2.y, c2.z + d.z - 0.05)), d.x * 0.85, d.y * 0.8)
    fish_on_ice(g, bed, d.x * 0.75, d.y * 0.7, rz=0.2, n=4)
    buoy(g, c2.x + 0.55, c2.y + 0.3, c2.z, "paint_red")
    buoy(g, c2.x + 0.75, c2.y + 0.05, c2.z, "paint_white")
    # a net with floats and a row of buoys on the side walls, high over the shelves
    for s in (-1, 1):
        x = s * (hw - WT - 0.02)
        net_drape(g, x, -hd + 1.0, -hd + 3.0, fl + 2.15, fl + 2.65, math.pi if s > 0 else 0.0)
    for k in range(4):
        buoy(g, -hw + WT + 0.2, 0.3 + k * 0.32 + bk(), fl + 2.72, ("paint_red", "paint_white")[k % 2])
    # the counter: an iced tray of fish, a stack of wrapping paper and the scale (extras adds the scale)
    x0, x1 = counter_span()
    top = Vector((x0 + 2.0, 2.3 + bk(), fl + 1.02))
    bed = ice_bed(g, top, 0.9, 0.42)
    fish_on_ice(g, bed, 0.8, 0.36, n=4)
    g.box((x1 - 0.95, 2.35 + bk(), fl + 1.04), (0.4, 0.3, 0.04), 0.0, "paint_white")


def mer_goods(g, kind, F=0.15):
    """Goods for a round sea-city room (world thread's mer_dome; Blender model coordinates, door at -y, floor top F).
    kind: "Pearl" (the Pearl Market), "Tea" (kelp tea house) or "Home". Only undersea things: pearls, rings,
    necklaces, vases, bowls, jugs and crocks. The caller exports g.finish(name + "_Goods")."""
    def pearl(x, y, z, r=0.012):
        g.lathe((x, y, z), [(0.0, 0.0), (r * 0.7, r * 0.2), (r, r), (r * 0.7, r * 1.8), (0.0, 2 * r)], "ceramic_white", sides=6)

    def pearl_bowl(x, y, z):
        g.put("bowl", x, y, z, g.rnd.uniform(0, 3.1), s=0.9)
        for k in range(7):
            a = 2 * math.pi * k / 7
            pearl(x + math.cos(a) * 0.045, y + math.sin(a) * 0.045, z + 0.03)
        pearl(x, y, z + 0.045, 0.014)

    def shelf_rows(cx, cy, width, z0, step, n=3):
        # rows of a shelf unit opening toward -y: (start point, along, usable length, board top)
        a = Vector((cx - (width - 0.3) / 2, cy, 0))
        return [(a, Vector((1, 0, 0)), width - 0.3, F + z0 + j * step) for j in range(n)]

    def fill(rows, picks, clear):
        for a, u, L, z in rows:
            t = 0.06
            while t < L - 0.12:
                p = a + u * t
                w = picks[g.rnd.randrange(len(picks))](g, Vector((p.x, p.y - 0.02, z)), math.pi, Vector((0, -1, 0)), clear, u)
                t += max(0.12, w) + g.rnd.uniform(0.03, 0.08)

    def pearls_f(g_, p, rz, n_, hmax, u):
        pearl_bowl(p.x + 0.07, p.y, p.z)
        return 0.16

    vessels = [ph("vase", maxh=0.48), ph("vase_old"), ph("crock"), ph("jug"), ph("bowl", 2), ph("bowl_big"), ph("brass_a"), ph("brass_b")]
    if kind == "Pearl":
        top = F + 1.025
        # the counter: a velvet pad of rings, two pearl bowls, necklaces on a stand
        g.box((-0.9, 2.2, top + 0.012), (0.9, 0.5, 0.024), 0.0, "velvet")
        jewelry_tray()(g, Vector((-1.35, 2.2, top + 0.024)), 0.0, Vector((0, -1, 0)), 0.3, Vector((1, 0, 0)))
        for k in range(3):
            g.necklace(-0.75 + k * 0.32, 2.38, top + 0.2, -math.pi / 2, ("gold", "silver")[k % 2], k % 4)
            g.box((-0.75 + k * 0.32, 2.38, top + 0.1), (0.012, 0.012, 0.2), 0.0, "silver")
        pearl_bowl(0.55, 2.15, top)
        pearl_bowl(1.05, 2.25, top)
        g.put("vase", 1.5, 2.3, top, 0.4)
        rows = shelf_rows(-1.15, 3.85, 1.9, 0.145, 0.617) + shelf_rows(1.15, 3.85, 1.9, 0.145, 0.617)
        fill(rows, [pearls_f, jewelry_tray(), ph("brass_a"), ph("brass_b"), ph("vase", maxh=0.48), ph("watch", 2)], 0.5)
    elif kind == "Tea":
        for x, y in ((-2.3, 1.0), (2.3, 1.0), (0.0, 2.7)):
            z = F + 0.42
            g.put("jug", x - 0.15, y + 0.1, z, g.rnd.uniform(0, 6.2), s=0.8)
            for k in range(3):
                a = 2 * math.pi * k / 3 + 0.4
                g.put("bowl", x + math.cos(a) * 0.38, y + math.sin(a) * 0.38, z, a, s=0.75)
        fill(shelf_rows(2.3, 3.45, 1.5, 0.145, 0.483), [ph("crock"), ph("jug"), ph("bowl", 2), ph("enamel"), ph("vase_old")], 0.42)
    elif kind == "Home":
        fill(shelf_rows(0.0, 3.8, 1.9, 0.145, 0.617), vessels + [pearls_f], 0.5)
    print("GOODS mer", kind, "tris", g.tris())
    STATS.clear()
    return g
