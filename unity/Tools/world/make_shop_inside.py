"""The picture of a lit shop behind the windows of the plain city buildings (B2088).

The street floor of CityLow, CityMid and CityTower had a flat cream panel and one long colored slab behind each
shop window; from the sidewalk it read as a blank wall. This draws one strip of shop interior, 5.12 m long and
seamless end to end: shelving bays stocked with goods, a counter, display tables, pendant lamps, a wood floor.
build_town_art._shopfronts maps it by position (UVS c_shopinside 5.12), so every window shows a different part.

The room below the signs is now rendered from real models by Tools/city/render_shop_inside.py (B2176), which keeps the sign
rows this script draws: after changing a sign here, run that one too.

Run from unity/:  python3 -I Tools/world/make_shop_inside.py
                  python3 -I Tools/world/make_shop_inside.py --signs=clothes     (or home: after render_shop_inside.py --shop=clothes)
Run Tools/city/join_shops.py after it. Writes Tools/city/shop_rooms/city_shop_inside.jpg (2048 x 1024; the rows for 0.4 m to 2.9 m hold the room).
"""
import os
import random
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

W, H, SPAN = 2048, 1024, 5.12
PX, PZ = W / SPAN, H / SPAN                      # pixels per meter along and up
Z0, Z1 = 0.4, 2.9                                # the window panel's foot and head in the model


# The rows over the room (nobody sees that high through the glass) hold the street signs, so the signs cost no extra
# draw call: eight name boards, two a row, and a row of eleven square hanging signs. build_town_art.shop_sign_uvs
# lays them on the boards: keep SIGN_H, the order and the counts the same there.
SIGN_H = 86
BOARDS = (("GENERAL STORE", "AbrilFatface-Regular.ttf", (34, 62, 46), (236, 214, 160)), ("Books & Paper", "BerkshireSwash-Regular.ttf", (74, 34, 30), (240, 226, 196)),
          ("CORNER MARKET", "GermaniaOne-Regular.ttf", (150, 42, 34), (246, 236, 212)), ("Gifts & Home", "Lobster-Regular.ttf", (34, 58, 92), (240, 226, 196)),
          ("HARDWARE", "GermaniaOne-Regular.ttf", (42, 42, 44), (232, 178, 70)), ("FABRIC & THREAD", "MarcellusSC-Regular.ttf", (222, 210, 184), (70, 44, 34)),
          ("PANTRY GOODS", "AbrilFatface-Regular.ttf", (96, 62, 36), (244, 226, 184)), ("Paper & Ink", "BerkshireSwash-Regular.ttf", (226, 220, 204), (36, 60, 84)))
HANGING = ("BOOKS", "HATS", "GIFTS", "TEA", "TOOLS", "YARN", "SOAP", "JAM", "PENS", "TOYS", "MAPS")


# The signs of the other two shops (B2193, city_shop_clothes.jpg and city_shop_home.jpg), in the same places and faces.
MORE = {
    "clothes": (("DRESS SHOP", "Shoes & Boots", "TAILOR", "Coats & Hats", "WORK WEAR", "WOOL & LINEN", "MENSWEAR", "Ribbon & Lace"),
                ("HATS", "BOOTS", "COATS", "SHIRTS", "TAILOR", "YARN", "GLOVES", "SOCKS", "TIES", "SHOES", "BELTS"),
                ((74, 34, 30), (34, 58, 92), (40, 40, 40), (34, 62, 46), (96, 62, 36), (222, 210, 184), (52, 66, 74), (232, 226, 212))),
    "home": (("HOMEWARES", "Lamps & Shades", "ANTIQUES", "China & Glass", "PICTURE FRAMES", "PLANTS & POTS", "FURNITURE", "Tea & Table"),
             ("LAMPS", "POTS", "CLOCKS", "CHINA", "FRAMES", "PLANTS", "RUGS", "VASES", "CHESS", "TEA", "CHAIRS"),
             ((34, 58, 92), (34, 62, 46), (74, 34, 30), (150, 42, 34), (46, 40, 36), (222, 210, 184), (96, 62, 36), (232, 226, 212))),
}


def signs(im, shop=None):
    d = ImageDraw.Draw(im)
    boards, hanging = BOARDS, HANGING
    if shop:
        names, hanging, backs = MORE[shop]
        boards = [(t, b[1], c, (240, 226, 196) if sum(c) < 450 else (54, 40, 34)) for t, b, c in zip(names, BOARDS, backs)]
    fonts = os.path.join(os.path.dirname(os.path.abspath(__file__)), "art", "fonts")

    def words(x0, y0, x1, y1, text, face, ink, tall):
        size = tall
        while True:
            f = ImageFont.truetype(os.path.join(fonts, face), size)
            l, t, r, b = d.textbbox((0, 0), text, font=f)
            if r - l <= (x1 - x0) * 0.84 or size < 12:
                break
            size -= 1
        d.text(((x0 + x1 - (r - l)) / 2 - l, (y0 + y1 - (b - t)) / 2 - t), text, font=f, fill=ink)

    for k, (text, face, back, ink) in enumerate(boards):
        x0, y0 = (k % 2) * W // 2, (k // 2) * SIGN_H
        x1, y1 = x0 + W // 2 - 1, y0 + SIGN_H - 1
        d.rectangle([x0, y0, x1, y1], fill=back)
        d.rectangle([x0 + 10, y0 + 8, x1 - 10, y1 - 8], outline=ink, width=2)
        words(x0, y0, x1, y1, text, face, ink, 54)
    for k, text in enumerate(hanging):
        back, ink = (boards[k % 8][2], boards[k % 8][3])
        x0, y0 = k * W // 11, 4 * SIGN_H
        x1, y1 = (k + 1) * W // 11 - 1, y0 + SIGN_H - 1
        d.rectangle([x0, y0, x1, y1], fill=back)
        d.rectangle([x0 + 8, y0 + 5, x1 - 8, y1 - 5], outline=ink, width=2)
        words(x0, y0, x1, y1, text, "GermaniaOne-Regular.ttf", ink, 50)


def main():
    shop = next((a[8:] for a in sys.argv if a.startswith("--signs=")), None)
    if shop:                                                           # only the sign rows of one of the other two shops
        path = "Tools/city/shop_rooms/city_shop_%s.jpg" % shop
        im = Image.open(path).convert("RGB")
        signs(im, shop)
        im.save(path, quality=90)
        return
    root = sys.argv[1] if len(sys.argv) > 1 else "."
    rnd = random.Random(2086)
    im = Image.new("RGB", (W, H), (150, 132, 104))
    d = ImageDraw.Draw(im)

    def R(x0, z0, x1, z1, col):
        """A rectangle in meters, wrapped round the ends of the strip."""
        for o in (-SPAN, 0.0, SPAN):
            d.rectangle([(x0 + o) * PX, H - z1 * PZ, (x1 + o) * PX - 1, H - z0 * PZ - 1], fill=col)

    def E(x, z, rx, rz, col):
        for o in (-SPAN, 0.0, SPAN):
            d.ellipse([(x + o - rx) * PX, H - (z + rz) * PZ, (x + o + rx) * PX, H - (z - rz) * PZ], fill=col)

    def shade(c, f):
        return tuple(max(0, min(255, int(v * f))) for v in c)

    # the back wall, lighter toward the lamps, and the ceiling and floor
    for k in range(60):
        z = 0.85 + (2.65 - 0.85) * k / 60
        R(0, z, SPAN, z + 0.031, shade((214, 196, 160), 0.78 + 0.3 * k / 60))
    R(0, 2.65, SPAN, Z1 + 0.05, (236, 226, 204))                       # ceiling
    R(0, 2.62, SPAN, 2.66, (120, 100, 76))                             # a picture rail under it
    for k in range(24):                                                # wood floor, darker toward the glass
        z = Z0 - 0.05 + (0.85 - Z0 + 0.05) * k / 24
        R(0, z, SPAN, z + 0.021, shade((128, 92, 60), 0.55 + 0.5 * k / 24))
    for k in range(36):                                                # board joints running back
        x = SPAN * k / 36
        R(x, Z0 - 0.05, x + 0.006, 0.85, (70, 50, 34))
    R(0, 0.85, SPAN, 0.93, (92, 70, 50))                               # baseboard

    # four shelving bays along the back wall, each with its own kind of goods
    palettes = [
        [(186, 52, 44), (226, 178, 60), (60, 120, 72), (52, 88, 150), (232, 226, 210), (214, 120, 48)],   # cans and boxes
        [(58, 96, 62), (138, 84, 40), (196, 206, 196), (92, 44, 36), (170, 150, 88)],                     # bottles and jars
        [(88, 112, 150), (222, 208, 180), (160, 82, 56), (108, 128, 100), (190, 170, 150)],               # folded cloth
        [(120, 50, 46), (50, 70, 100), (196, 170, 110), (70, 96, 78), (150, 110, 70), (214, 206, 190)],   # books and cartons
    ]
    bay = SPAN / 4
    for b in range(4):
        x0 = b * bay
        R(x0 + 0.04, 0.93, x0 + bay - 0.04, 2.36, (86, 64, 44))        # the case's shadowed back
        for s in range(5):
            zs = 0.93 + s * 0.29
            R(x0 + 0.02, zs, x0 + bay - 0.02, zs + 0.035, (150, 114, 76))      # shelf board
            R(x0 + 0.04, zs - 0.03, x0 + bay - 0.04, zs, (60, 44, 30))         # its shadow on the goods below
            if s == 4:
                break
            x = x0 + 0.07 + rnd.uniform(0, 0.03)
            while x < x0 + bay - 0.12:
                c = rnd.choice(palettes[b])
                c = shade(c, rnd.uniform(0.82, 1.08))
                if b == 1:                                             # a bottle: body, shoulder, neck, cap
                    w, h = rnd.uniform(0.06, 0.085), rnd.uniform(0.17, 0.235)
                    R(x, zs + 0.035, x + w, zs + 0.035 + h * 0.68, c)
                    R(x + w * 0.3, zs + 0.035 + h * 0.68, x + w * 0.7, zs + 0.035 + h, c)
                    R(x + w * 0.3, zs + 0.035 + h - 0.015, x + w * 0.7, zs + 0.035 + h, shade(c, 0.5))
                    R(x + 0.006, zs + 0.035 + h * 0.2, x + w - 0.006, zs + 0.035 + h * 0.45, (226, 216, 190))
                    R(x + 0.008, zs + 0.05, x + 0.018, zs + 0.035 + h * 0.6, shade(c, 1.35))
                elif b == 2:                                           # a pile of folded cloth
                    w, n = rnd.uniform(0.2, 0.3), rnd.randint(3, 6)
                    for q in range(n):
                        cq = shade(rnd.choice(palettes[b]), rnd.uniform(0.85, 1.05))
                        R(x, zs + 0.035 + q * 0.036, x + w, zs + 0.035 + q * 0.036 + 0.031, cq)
                        R(x, zs + 0.035 + q * 0.036, x + w, zs + 0.035 + q * 0.036 + 0.006, shade(cq, 0.7))
                elif b == 3 and rnd.random() < 0.75:                   # a run of book spines
                    w = 0.0
                    for q in range(rnd.randint(4, 9)):
                        bw, bh = rnd.uniform(0.022, 0.05), rnd.uniform(0.17, 0.235)
                        cq = shade(rnd.choice(palettes[b]), rnd.uniform(0.8, 1.1))
                        R(x + w, zs + 0.035, x + w + bw - 0.003, zs + 0.035 + bh, cq)
                        R(x + w + 0.004, zs + 0.035 + bh * 0.7, x + w + bw - 0.007, zs + 0.035 + bh * 0.8, (220, 200, 150))
                        w += bw
                else:                                                  # a can, a box or a carton with a label
                    w, h = rnd.uniform(0.07, 0.17), rnd.uniform(0.11, 0.22)
                    R(x, zs + 0.035, x + w, zs + 0.035 + h, c)
                    R(x + 0.008, zs + 0.035 + h * 0.3, x + w - 0.008, zs + 0.035 + h * 0.62, shade((236, 228, 206), rnd.uniform(0.9, 1.0)))
                    R(x, zs + 0.035, x + 0.008, zs + 0.035 + h, shade(c, 0.7))
                x += w + rnd.uniform(0.006, 0.03)
        for xx in (x0, x0 + bay):                                      # the uprights, shared with the next bay
            R(xx - 0.025, 0.93, xx + 0.025, 2.40, (124, 92, 60))
        R(x0, 2.36, x0 + bay, 2.42, (136, 102, 68))                    # the cornice board
        R(x0 + 0.3, 2.44, x0 + bay - 0.3, 2.58, (70, 84, 72) if b % 2 else (110, 56, 46))      # a small board sign over the bay
        R(x0 + 0.4, 2.495, x0 + bay - 0.4, 2.525, (226, 216, 190))

    # nearer the glass: a display table of produce, and the counter with its cash register
    R(0.55, 0.4, 2.15, 0.44, (40, 30, 22)); R(0.62, 0.44, 0.7, 1.02, (96, 70, 46)); R(2.0, 0.44, 2.08, 1.02, (96, 70, 46))
    R(0.5, 1.0, 2.2, 1.07, (168, 128, 84)); R(0.5, 0.98, 2.2, 1.0, (92, 68, 46))
    for k, cols in enumerate((((214, 120, 40), (226, 140, 52)), ((170, 44, 40), (190, 60, 48)), ((120, 150, 64), (140, 168, 80)))):
        bx = 0.66 + k * 0.5
        for q in range(16):
            E(bx + 0.06 + (q % 6) * 0.062 + (0.03 if (q // 6) % 2 else 0), 1.16 + (q // 6) * 0.05, 0.036, 0.036, cols[q % 2])
        R(bx, 1.07, bx + 0.42, 1.17, (150, 116, 70)); R(bx, 1.07, bx + 0.42, 1.085, (110, 82, 50))
        for q in range(7):
            R(bx + q * 0.06, 1.07, bx + q * 0.06 + 0.008, 1.17, (120, 90, 56))
    R(3.15, 0.4, 4.65, 1.22, (82, 58, 40)); R(3.1, 1.22, 4.7, 1.28, (150, 112, 72))
    for q in range(5):
        R(3.2 + q * 0.29, 0.5, 3.2 + q * 0.29 + 0.25, 1.14, (96, 68, 46))
    R(3.45, 1.28, 3.8, 1.5, (70, 72, 76)); R(3.5, 1.5, 3.75, 1.6, (52, 54, 58)); R(3.53, 1.52, 3.72, 1.58, (150, 190, 160))
    R(4.2, 1.28, 4.32, 1.42, (150, 84, 56)); E(4.26, 1.5, 0.1, 0.1, (64, 110, 60)); E(4.2, 1.56, 0.06, 0.07, (80, 128, 70))
    for k in range(3):                                                 # pendant lamps
        x = SPAN * (k + 0.5) / 3
        R(x - 0.004, 2.3, x + 0.004, 2.66, (40, 36, 32))
        d.polygon([((x - 0.16) * PX, H - 2.16 * PZ), ((x + 0.16) * PX, H - 2.16 * PZ), ((x + 0.06) * PX, H - 2.31 * PZ), ((x - 0.06) * PX, H - 2.31 * PZ)], fill=(54, 74, 62))
        R(x - 0.12, 2.135, x + 0.12, 2.16, (255, 240, 200))
    # seen through glass, not drawn: light pooled under each lamp and falling off between them and toward the floor,
    # colors a little grayed, a soft focus and a fine grain
    import numpy as np
    a = np.asarray(im.filter(ImageFilter.GaussianBlur(1.3)), dtype=np.float32) / 255.0
    yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
    x_m, z_m = xx / PX, (H - yy) / PZ
    light = np.zeros((H, W), dtype=np.float32)
    for k in range(3):
        lx = SPAN * (k + 0.5) / 3
        dx = np.abs(x_m - lx); dx = np.minimum(dx, SPAN - dx)          # wraps, so the strip still tiles
        light += np.exp(-(dx / 0.95) ** 2) * np.exp(-((z_m - 2.0) / 1.5) ** 2)
    light = 0.5 + 0.62 * light / light.max()
    light *= np.clip(0.72 + 0.28 * (z_m - Z0) / 0.9, 0.72, 1.0)       # the floor by the glass is in shade
    gray = a.mean(axis=2, keepdims=True)
    a = (gray + (a - gray) * 0.82) * light[..., None] * np.array([1.0, 0.96, 0.88], dtype=np.float32)
    grain = np.random.default_rng(2086).standard_normal((H, W)).astype(np.float32)
    grain = (grain + np.roll(grain, 1, 0) + np.roll(grain, 1, 1)) / 3.0
    a = np.clip(a + grain[..., None] * 0.018, 0, 1)
    im = Image.fromarray((a * 255 + 0.5).astype(np.uint8))
    signs(im)
    out = os.path.join(root, "Tools/city/shop_rooms/city_shop_inside.jpg")
    im.save(out, quality=88)
    print(out, im.size)


if __name__ == "__main__":
    main()
