"""Printed pictures for Westgate Mall's phone and sports shops (B1699), all original:
Assets/World/Art/Textures/Town/town_mallprints_diff.jpg  2048 x 2048
  y 0      three phone advertisements, 682 x 455 each
  y 455    three sports pictures, 682 x 455 each
  y 910    four balls seen from the side (basketball, soccer, volleyball, tennis), 256 x 256 each, and the wide phone banner, 1024 x 480
  y 1166   four phone screens and a tablet screen (128 x 256 and 384 x 256)
  y 1390   the food court's three menu boards, 341 x 146 each, from x 1024
  y 1424   sixteen phone cases, 56 x 112 each
  y 1536   three food pictures, 384 x 512 each, and the mall's map, 768 x 512

Run: python3 -I unity/Tools/world/make_mall_prints.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_transit", os.path.join(HERE, "make_transit.py"))
T = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(T)
CASES = (("dots", (28, 62, 120), (240, 240, 236)), ("waves", (224, 238, 238), (36, 120, 140)), ("plaid", (150, 36, 38), (240, 214, 170)), ("bloom", (246, 226, 214), (212, 92, 110)),
         ("plain", (36, 38, 42), (90, 92, 98)), ("shoe", (74, 48, 34), (226, 184, 104)), ("stripe", (246, 244, 236), (40, 92, 160)), ("peaks", (120, 170, 190), (40, 64, 84)))


def grad(w, h, a, b, tilt=0.0):
    y, x = np.mgrid[0:h, 0:w].astype(np.float32)
    t = np.clip(y / h * (1 - tilt) + x / w * tilt, 0, 1)[..., None]
    return Image.fromarray((np.float32(a) * (1 - t) + np.float32(b) * t).astype(np.uint8))


def scene(w, h, kind):
    """The picture on a phone: hills at sunset, a night sky over a barn, or the shore."""
    sky = (((250, 206, 130), (236, 120, 92)), ((14, 22, 56), (60, 74, 130)), ((132, 196, 226), (226, 240, 236)))[kind]
    im = grad(w, h, *sky)
    d = ImageDraw.Draw(im)
    r = np.random.default_rng(kind)
    if kind == 1:
        for _ in range(70):
            x, y = r.integers(0, w), r.integers(0, int(h * 0.6))
            d.point((int(x), int(y)), fill=(250, 246, 226))
        d.ellipse((w * 0.72, h * 0.18, w * 0.9, h * 0.18 + w * 0.18), fill=(250, 244, 214))
    else:
        d.ellipse((w * 0.3, h * 0.3, w * 0.62, h * 0.3 + w * 0.32), fill=(255, 240, 196))
    cols = (((150, 84, 92), (104, 58, 76), (60, 44, 62)), ((40, 48, 84), (26, 32, 58), (14, 18, 34)), ((60, 140, 168), (38, 110, 142), (232, 206, 156)))[kind]
    for k, c in enumerate(cols):
        x = np.linspace(0, w, 40)
        y = h * (0.6 + 0.13 * k) - h * 0.05 * np.sin(x / w * (5 + 2 * k) + k * 2 + kind)
        d.polygon([*zip(x, y), (w, h), (0, h)], fill=c)
    if kind == 1:
        d.polygon([(w * .2, h * .84), (w * .2, h * .74), (w * .32, h * .66), (w * .44, h * .74), (w * .44, h * .84)], fill=(120, 36, 34))
        d.rectangle((w * .28, h * .77, w * .36, h * .84), fill=(255, 214, 120))
    return im


def screen(w, h, kind, s=4):
    """A phone's home screen: the clock over a picture, rows of round-cornered icons and a dock."""
    W, H = w * s, h * s
    im = scene(W, H, kind)
    d = ImageDraw.Draw(im)
    d.text((W / 2, H * 0.12), ("7:42", "10:08", "12:30")[kind], font=T.font(int(min(W, H) * 0.26)), fill=(255, 255, 255), anchor="mm")
    r = np.random.default_rng(20 + kind)
    n = 4 if h > w else 7
    c = W / (n + 0.8)
    hues = ((232, 72, 62), (52, 128, 226), (64, 176, 96), (246, 178, 48), (142, 92, 200), (250, 250, 250), (36, 40, 48), (240, 128, 170))
    for row in range(5 if h > w else 3):
        y = H * (0.3 if h > w else 0.34) + row * c * (1.12 if h > w else 1.05)
        if row == (4 if h > w else 2):
            y = H - c * 1.0
            d.rounded_rectangle((c * 0.2, y - c * 0.12, W - c * 0.2, y + c * 0.84), c * 0.3, fill=(236, 238, 242))
        for k in range(n):
            if row and row < 4 and r.random() < 0.18:
                continue
            x = c * 0.52 + k * c
            col = hues[int(r.integers(0, 8))]
            d.rounded_rectangle((x, y, x + c * 0.72, y + c * 0.72), c * 0.17, fill=col)
            ink = (60, 90, 150) if sum(col) > 700 else (255, 255, 255)
            m, q = (x + c * 0.36, y + c * 0.36), c * 0.18
            g = int(r.integers(0, 5))
            if g == 0:
                d.ellipse((m[0] - q, m[1] - q, m[0] + q, m[1] + q), outline=ink, width=int(c * 0.07))
            elif g == 1:
                d.polygon([(m[0] - q * 0.7, m[1] - q), (m[0] + q, m[1]), (m[0] - q * 0.7, m[1] + q)], fill=ink)
            elif g == 2:
                for e in range(3):
                    d.rectangle((m[0] - q + e * q * 0.8, m[1] + q - (e + 1) * q * 0.6, m[0] - q + e * q * 0.8 + q * 0.5, m[1] + q), fill=ink)
            elif g == 3:
                d.rounded_rectangle((m[0] - q, m[1] - q * 0.7, m[0] + q, m[1] + q * 0.6), q * 0.3, fill=ink)
                d.polygon([(m[0] - q * 0.6, m[1] + q * 0.4), (m[0], m[1] + q * 0.4), (m[0] - q * 0.7, m[1] + q * 1.2)], fill=ink)
            else:
                d.polygon([(m[0] + q * 1.1 * (1 if e % 2 == 0 else 0.45) * math.sin(math.pi * e / 5), m[1] - q * 1.1 * (1 if e % 2 == 0 else 0.45) * math.cos(math.pi * e / 5)) for e in range(10)], fill=ink)
    return im.resize((w, h), Image.LANCZOS)


def phone(h, kind, turn, body=(28, 30, 34)):
    """A phone standing in a picture, its corners round, turned a little, on a clear ground."""
    w = h // 2
    im = Image.new("RGBA", (w * 2, h * 2), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle((8, 8, w * 2 - 8, h * 2 - 8), w * 0.24, fill=body + (255,), outline=(150, 154, 160, 255), width=6)
    face = screen(w * 2 - 48, h * 2 - 48, kind, 1)
    mask = Image.new("L", face.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, face.size[0] - 1, face.size[1] - 1), w * 0.18, fill=255)
    im.paste(face, (24, 24), mask)
    d.rounded_rectangle((w - 40, 38, w + 40, 58), 10, fill=(10, 10, 12, 255))
    return im.rotate(turn, Image.BICUBIC, expand=True).resize((int(w * 1.3), int(h * 1.12)), Image.LANCZOS)


def drop(im, top, at):
    """Pastes top with a soft shadow under it."""
    sh = Image.new("RGBA", im.size, (0, 0, 0, 0))
    sh.paste((10, 12, 20, 150), (at[0] + 14, at[1] + 20), top.getchannel("A"))
    im.paste(Image.new("RGB", im.size, (10, 12, 20)), (0, 0), sh.filter(ImageFilter.GaussianBlur(14)).getchannel("A"))
    im.paste(top, at, top)


def phone_ads():
    out = []
    for k, (name, line, sub, a, b, ink) in enumerate((("MEADOW 9", "Every sunset, saved.", "New this fall", (250, 236, 214), (240, 196, 150), (74, 40, 40)),
                                                     ("MEADOW 9 NIGHT", "Sees in the dark.", "Four cameras", (22, 30, 66), (66, 52, 110), (244, 240, 226)),
                                                     ("PEBBLE", "Small. Tough. Yours.", "In six colors", (214, 236, 236), (130, 190, 200), (20, 62, 78)))):
        W, H = 1364, 910
        im = grad(W, H, a, b, 0.3)
        d = ImageDraw.Draw(im)
        for q in range(5):
            r = 260 + q * 90
            d.ellipse((980 - r, 470 - r, 980 + r, 470 + r), outline=tuple(int(x + (255 - x) * 0.22) for x in b), width=4)
        drop(im, phone(700, (k + 1) % 3, 13, (190, 194, 200)), (1010 - 180, 40))
        drop(im, phone(730, k, -9), (700 - 100, 60))
        d = ImageDraw.Draw(im)
        size = 96
        while T.font(size).getlength(name) > 520:
            size -= 4
        d.text((56, 300), name, font=T.font(size), fill=ink, anchor="lm")
        d.text((58, 400), line, font=T.font(50, False), fill=ink, anchor="lm")
        d.rounded_rectangle((58, 470, 330, 538), 34, fill=ink)
        d.text((194, 504), sub, font=T.font(36), fill=a, anchor="mm")
        out.append(im.resize((682, 455), Image.LANCZOS))
    return out


def banner():
    im = grad(2048, 960, (24, 92, 150), (12, 40, 84), 0.4)
    d = ImageDraw.Draw(im)
    for q in range(9):
        r = 200 + q * 120
        d.arc((1540 - r, 900 - r, 1540 + r, 900 + r), 180, 360, fill=(52, 124, 184), width=10)
    for k, x in enumerate((1080, 1390, 1700)):
        drop(im, phone(640 + 60 * (k == 1), k, 8 - 8 * k), (x - 150, 150 - 40 * (k == 1)))
    d = ImageDraw.Draw(im)
    d.text((90, 330), "CITY", font=T.font(190), fill=(255, 255, 255), anchor="lm")
    d.text((90, 500), "PHONES", font=T.font(190), fill=(255, 255, 255), anchor="lm")
    d.text((96, 660), "Talk from the trail.", font=T.font(82, False), fill=(190, 222, 246), anchor="lm")
    return im.resize((1024, 480), Image.LANCZOS)


def ball(kind, n=1024):
    """A ball seen from the side, shaded softly at its rim."""
    y, x = np.mgrid[0:n, 0:n].astype(np.float32)
    x, y = (x - n / 2 + 0.5) / (n / 2 * 0.97), (y - n / 2 + 0.5) / (n / 2 * 0.97)
    rr = np.sqrt(x * x + y * y)
    z = np.sqrt(np.clip(1 - np.minimum(rr, 0.999) ** 2, 0, 1))
    P = np.stack([np.where(rr > 0.999, x / np.maximum(rr, 1e-3), x), np.where(rr > 0.999, y / np.maximum(rr, 1e-3), y), z], -1)
    r = np.random.default_rng(kind)
    grain = np.asarray(Image.fromarray((r.random((n // 6, n // 6)) * 255).astype(np.uint8)).resize((n, n), Image.BICUBIC), np.float32) / 255
    if kind == 0:                                                        # basketball: two great circles and two side arcs
        col = np.float32((214, 106, 40)) * (0.86 + 0.24 * grain[..., None])
        seam = np.minimum(np.abs(P[..., 0]), np.abs(P[..., 1]))
        for s in (-1, 1):
            seam = np.minimum(seam, np.abs(np.hypot(P[..., 0] - s * 1.25, P[..., 1]) - 0.8))
        col[seam < 0.022] = (34, 26, 24)
    elif kind == 1:                                                      # soccer ball: dark pentagons at the corners of an icosahedron
        g = (1 + 5 ** 0.5) / 2
        V = np.array([v for a in (-1, 1) for b in (-g, g) for v in ((0, a, b), (a, b, 0), (b, 0, a))], np.float32) / math.hypot(1, g)
        c, s = math.cos(0.5), math.sin(0.5)
        V = V @ np.float32([[c, 0, s], [0, 1, 0], [-s, 0, c]]) @ np.float32([[1, 0, 0], [0, c, -s], [0, s, c]])
        D = P @ V.T
        near = np.sort(D, -1)
        col = np.full(P.shape, 240, np.float32) * (0.97 + 0.05 * grain[..., None])
        third = near[..., -1] - near[..., -3]
        gap = np.where(near[..., -1] > 0.945, 9, near[..., -1] - near[..., -2])
        col[(gap < 0.012) & (third < 9)] = (150, 152, 156)
        col[near[..., -1] > 0.94] = (26, 28, 34)
    elif kind == 2:                                                      # volleyball: three bands of panels
        k = np.floor((np.arctan2(P[..., 1], P[..., 0]) + 0.35 * rr) / (2 * math.pi / 3)) % 3
        col = np.stack([np.choose(k.astype(int), c) for c in ((246, 40, 244), (244, 92, 196), (236, 170, 60))], -1).astype(np.float32)
        a = (np.arctan2(P[..., 1], P[..., 0]) + 0.35 * rr) % (2 * math.pi / 3)
        col[(np.abs(a - 0.02) * np.maximum(rr, 0.05) < 0.014) | (np.abs(a - 1.05) * np.maximum(rr, 0.05) < 0.009)] = (120, 120, 124)
    else:                                                                # tennis ball
        col = np.float32((206, 222, 62)) * (0.84 + 0.3 * grain[..., None])
        for s in (-1, 1):
            col[np.abs(np.hypot(P[..., 0] - s * 1.15, P[..., 1]) - 0.72) < 0.035] = (246, 246, 238)
    col *= (0.72 + 0.28 * z)[..., None]
    return Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).resize((256, 256), Image.LANCZOS)


def sports():
    W, H = 1364, 910
    a = grad(W, H, (250, 188, 98), (222, 92, 70))                        # the running track at dawn
    d = ImageDraw.Draw(a)
    d.ellipse((560, 190, 820, 450), fill=(255, 236, 180))
    T.ridge(d, W, H, 440, 110, 41, (156, 70, 84), 170, True)
    d.rectangle((0, 420, W, H), fill=(168, 58, 44))
    for k in range(-7, 8):
        d.line((682 + k * 26, 420, 682 + k * 330, H), fill=(252, 238, 220), width=8)
    for k in range(-3, 3):
        d.text((682 + (k + 0.5) * 262, 800), str(k + 4), font=T.font(150), fill=(252, 238, 220), anchor="mm")
    d.text((682, 128), "RUN YOUR RACE", font=T.font(140), fill=(255, 255, 255), anchor="mm", stroke_width=6, stroke_fill=(120, 40, 44))
    b = grad(W, H, (10, 18, 44), (28, 54, 96))                           # night game: the ball on the spot under the lights
    lights = Image.new("RGB", (W, H))
    dl = ImageDraw.Draw(lights)
    for x in (200, 520, 840, 1160):
        dl.polygon([(x - 20, 150), (x + 20, 150), (x + 280, H), (x - 280, H)], fill=(34, 44, 58))
    b = Image.fromarray(np.clip(np.asarray(b, np.int32) + np.asarray(lights.filter(ImageFilter.GaussianBlur(30)), np.int32), 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(b)
    for x in (200, 520, 840, 1160):
        for i in range(3):
            for j in range(5):
                d.ellipse((x - 62 + j * 26, 70 + i * 28, x - 40 + j * 26, 92 + i * 28), fill=(255, 252, 232))
    d.rectangle((0, 560, W, H), fill=(44, 116, 54))
    for k in range(0, 8, 2):
        d.polygon([(k * 170, 560), (k * 170 + 170, 560), (k * 210 - 40, H), (k * 210 - 250, H)], fill=(54, 132, 62))
    d.line((0, 640, W, 640), fill=(240, 244, 238), width=10)
    disc = ball(1).resize((300, 300), Image.LANCZOS)
    m = Image.new("L", (300, 300), 0)
    ImageDraw.Draw(m).ellipse((5, 5, 295, 295), fill=255)
    d.ellipse((840, 830, 1160, 880), fill=(24, 66, 32))
    b.paste(disc, (850, 560), m)
    d.text((70, 330), "HOME", font=T.font(170), fill=(255, 255, 255), anchor="lm")
    d.text((70, 480), "GAME", font=T.font(170), fill=(255, 208, 84), anchor="lm")
    c = grad(W, H, (150, 206, 220), (238, 236, 208))                     # camping: a tent under the peaks
    d = ImageDraw.Draw(c)
    T.ridge(d, W, H, 520, 330, 44, (108, 140, 158), 230, True)
    T.ridge(d, W, H, 600, 190, 45, (72, 108, 116), 190, True)
    d.rectangle((0, 640, W, H), fill=(92, 128, 70))
    for k in range(17):
        T.tree(d, 40 + k * 84, 690 + 30 * (k % 2), 190 + 60 * (k % 3), (36, 82, 62))
    d.rectangle((0, 760, W, H), fill=(112, 146, 78))
    d.polygon([(780, 840), (980, 590), (1230, 840)], fill=(226, 122, 44))
    d.polygon([(980, 590), (1230, 840), (1300, 800), (1040, 590)], fill=(186, 88, 34))
    d.polygon([(930, 840), (980, 640), (1040, 840)], fill=(66, 40, 34))
    d.text((60, 120), "GET OUTSIDE", font=T.font(150), fill=(24, 62, 74), anchor="lm")
    return [q.resize((682, 455), Image.LANCZOS) for q in (a, b, c)]


def case(k):
    kind, a, b = CASES[k % 8]
    if k >= 8:
        a, b = b, a
    s = 4
    im = Image.new("RGB", (56 * s, 112 * s), a)
    d = ImageDraw.Draw(im)
    if kind == "dots":
        for y in range(8):
            for x in range(5):
                d.ellipse((x * 52 + 26 * (y % 2) - 10, y * 58, x * 52 + 26 * (y % 2) + 14, y * 58 + 24), fill=b)
    elif kind in ("waves", "peaks"):
        for y in range(9):
            pts = [(x, y * 54 + (16 * math.sin(x / 18) if kind == "waves" else 26 * abs((x / 56) % 2 - 1))) for x in range(0, 232, 4)]
            d.line(pts, fill=b, width=10)
    elif kind == "plaid":
        for q in range(0, 460, 64):
            d.rectangle((0, q, 224, q + 20), fill=b)
            d.rectangle((q, 0, q + 12, 448), fill=b)
    elif kind == "bloom":
        r = np.random.default_rng(k)
        for _ in range(11):
            x, y = r.integers(10, 214), r.integers(90, 440)
            for q in range(5):
                u, v = x + 17 * math.cos(q * 1.257), y + 17 * math.sin(q * 1.257)
                d.ellipse((u - 13, v - 13, u + 13, v + 13), fill=b)
            d.ellipse((x - 8, y - 8, x + 8, y + 8), fill=(250, 214, 110))
    elif kind == "shoe":                                                  # a horseshoe
        d.arc((42, 170, 182, 330), 125, 415, fill=b, width=26)
    elif kind == "stripe":
        for q in range(-3, 9):
            d.polygon([(0, q * 74), (224, q * 74 + 130), (224, q * 74 + 166), (0, q * 74 + 36)], fill=b)
    d.rounded_rectangle((20, 20, 98, 112), 20, fill=(24, 26, 30))
    for x, y in ((40, 44), (78, 44), (40, 84)):
        d.ellipse((x - 15, y - 15, x + 15, y + 15), fill=(62, 68, 80))
        d.ellipse((x - 7, y - 7, x + 7, y + 7), fill=(12, 14, 20))
    return im.resize((56, 112), Image.LANCZOS)


FOOD = (("PIZZA", (176, 40, 34), (250, 226, 180), (("Cheese pie", "3"), ("Garden pie", "4"), ("Meadow pie", "5"), ("Lemonade", "2"))),
        ("TACOS", (34, 104, 62), (250, 214, 120), (("Bean taco", "2"), ("Fish taco", "3"), ("Rancher plate", "6"), ("Lime soda", "2"))),
        ("NOODLES", (214, 112, 34), (44, 36, 40), (("Miso bowl", "4"), ("Egg noodles", "4"), ("Chili broth", "5"), ("Green tea", "1"))))


def menu(k):
    name, a, _, rows = FOOD[k]
    im = Image.new("RGB", (1364, 584), (28, 30, 32))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, 1364, 150), fill=a)
    d.text((682, 78), name, font=T.font(120), fill=(255, 250, 236), anchor="mm")
    for q, (dish, price) in enumerate(rows):
        x, y = 40 + 670 * (q % 2), 260 + 180 * (q // 2)
        d.text((x, y), dish, font=T.font(78), fill=(248, 242, 226), anchor="lm")
        d.text((x + 590, y), price, font=T.font(92), fill=(255, 208, 92), anchor="rm")
    return im.resize((341, 146), Image.LANCZOS)


def food(k):
    """A stall's big picture: a pizza with a slice drawn out, three tacos on a board, or a bowl of noodles."""
    name, a, b, _ = FOOD[k]
    W, H = 1152, 1536
    im = grad(W, H, tuple(min(255, int(c * 1.12)) for c in a), tuple(int(c * 0.72) for c in a))
    d = ImageDraw.Draw(im)
    r = np.random.default_rng(60 + k)
    sh = Image.new("L", (W, H), 0)
    ds = ImageDraw.Draw(sh)
    if k == 0:
        ds.ellipse((130, 560, 1050, 1480), fill=150)
        im.paste((40, 10, 8), (0, 0), sh.filter(ImageFilter.GaussianBlur(26)))
        d.ellipse((96, 500, 1056, 1460), fill=(150, 104, 62))
        d.ellipse((116, 520, 1036, 1440), fill=(120, 80, 46))
        for sx, sy, t0, t1 in ((576, 980, 22, 337), (640, 980, 337, 382)):                                      # the pie and its slice
            d.pieslice((sx - 420, sy - 420, sx + 420, sy + 420), t0, t1, fill=(206, 140, 68))
            d.pieslice((sx - 372, sy - 372, sx + 372, sy + 372), t0, t1, fill=(196, 62, 34))
            d.pieslice((sx - 356, sy - 356, sx + 356, sy + 356), t0, t1, fill=(248, 206, 110))
        for _ in range(70):
            t, q = r.uniform(0, 6.28), 330 * math.sqrt(r.random())
            x, y, e = 576 + q * math.cos(t) + (64 if math.cos(t) > 0.927 else 0), 980 + q * math.sin(t), r.uniform(10, 30)
            d.ellipse((x - e, y - e * 0.8, x + e, y + e * 0.8), fill=((252, 226, 150), (238, 180, 84))[int(r.integers(0, 2))])
        for q, t in [(280, 45 + v * 45) for v in range(7)] + [(130, 90 + v * 72) for v in range(4)] + [(250, 0)]:
            x, y = 576 + q * math.cos(math.radians(t)) + (64 if t == 0 else 0), 980 + q * math.sin(math.radians(t))
            d.ellipse((x - 48, y - 48, x + 48, y + 48), fill=(150, 34, 26))
            d.ellipse((x - 42, y - 44, x + 40, y + 38), fill=(200, 58, 40))
        for q in range(14):
            t, e = r.uniform(0.6, 5.7), r.uniform(60, 320)
            x, y = 576 + e * math.cos(t), 980 + e * math.sin(t)
            d.ellipse((x - 26, y - 11, x + 26, y + 11), fill=(58, 128, 52))
    elif k == 1:
        ds.rounded_rectangle((90, 1130, 1090, 1350), 40, fill=160)
        im.paste((8, 30, 18), (0, 0), sh.filter(ImageFilter.GaussianBlur(26)))
        d.rounded_rectangle((70, 1090, 1082, 1300), 44, fill=(166, 112, 66))
        d.rounded_rectangle((70, 1090, 1082, 1150), 30, fill=(194, 138, 86))
        for q in range(3):
            x, y = 300 + q * 276, 1130
            for e in range(34):                                                                                  # lettuce, tomato and cheese over the shell
                t = math.pi * (0.04 + 0.92 * r.random())
                u, v = x - 196 * math.cos(t), y - 212 * math.sin(t) + 6
                c = ((96, 170, 66), (128, 196, 84), (206, 56, 42), (250, 206, 90))[int(r.integers(0, 4))]
                s_ = r.uniform(22, 40)
                d.ellipse((u - s_, v - s_, u + s_, v + s_), fill=c)
            d.pieslice((x - 200, y - 206, x + 200, y + 206), 180, 360, fill=(222, 160, 70))
            d.pieslice((x - 186, y - 188, x + 186, y + 188), 180, 360, fill=(240, 188, 96))
            for _ in range(26):
                t, e = math.pi * r.random(), 170 * math.sqrt(r.random())
                u, v = x - e * math.cos(t), y - 6 - e * math.sin(t) * 0.94
                d.ellipse((u - 7, v - 7, u + 7, v + 7), fill=(214, 150, 66))
        for x in (190, 950):                                                                                     # lime halves
            d.ellipse((x - 74, 1200, x + 74, 1348), fill=(92, 156, 50))
            d.ellipse((x - 62, 1212, x + 62, 1336), fill=(212, 232, 140))
            for q in range(8):
                t = q * math.pi / 4
                d.line((x, 1274, x + 60 * math.cos(t), 1274 + 60 * math.sin(t)), fill=(244, 248, 214), width=7)
    else:
        ds.ellipse((180, 1300, 980, 1440), fill=160)
        im.paste((60, 24, 6), (0, 0), sh.filter(ImageFilter.GaussianBlur(26)))
        d.pieslice((116, 560, 1036, 1400), 0, 180, fill=(44, 62, 96))
        d.rectangle((396, 1380, 756, 1420), fill=(34, 48, 78))
        for q in range(12):
            d.arc((116 + 14, 560 + 14, 1036 - 14, 1400 - 14), 12 + q * 13, 19 + q * 13, fill=(236, 230, 214), width=16)
        d.ellipse((116, 830, 1036, 1130), fill=(236, 230, 214))
        d.ellipse((146, 848, 1006, 1112), fill=(196, 112, 44))
        for q in range(46):                                                                                      # loops of noodles
            x, y = 300 + r.uniform(0, 470), 940 + r.uniform(0, 90)
            w, h = r.uniform(70, 170), r.uniform(24, 60)
            d.arc((x - w, y - h, x + w, y + h), int(r.integers(0, 360)), int(r.integers(380, 660)), fill=((250, 222, 150), (238, 198, 116))[q % 2], width=13)
        for x, y in ((420, 950), (560, 1010)):                                                                   # halves of egg
            d.ellipse((x - 84, y - 52, x + 84, y + 52), fill=(252, 248, 238))
            d.ellipse((x - 42, y - 28, x + 46, y + 30), fill=(246, 164, 44))
        for _ in range(26):
            x, y = r.uniform(650, 900), r.uniform(930, 1040)
            d.ellipse((x - 17, y - 11, x + 17, y + 11), outline=(74, 146, 60), width=8)
        d.polygon([(700, 960), (1090, 560), (1112, 578), (728, 978)], fill=(112, 40, 30))
        d.polygon([(770, 980), (1126, 640), (1144, 660), (794, 998)], fill=(134, 52, 38))
        for q in range(3):                                                                                       # steam
            pts = [(360 + q * 170 + 26 * math.sin(e / 5 + q), 800 - e * 9) for e in range(26)]
            d.line(pts, fill=tuple(int(c + (255 - c) * 0.45) for c in a), width=22, joint="curve")
    size = 250
    while T.font(size).getlength(name) > 1010:
        size -= 6
    d.text((576, 210), name, font=T.font(size), fill=(255, 250, 236), anchor="mm")
    d.text((576, 372), ("Baked while you wait", "Folded fresh all day", "Hot bowls, long noodles")[k], font=T.font(84), fill=b if k != 2 else (255, 232, 190), anchor="mm")
    return im.resize((384, 512), Image.LANCZOS)


LEFT, RIGHT = ("SHIRTS", "BOOKS", "SADDLERY", "TOYS", "BOOTS"), ("HATS", "SPORTS", "PHONES", "GIFTS", "JEANS")       # from the food court to the doors
UP_LEFT, UP_RIGHT = ("TREATS", "ART", "PHOTO", "TEA", "CANDLES"), ("CARDS", "SWEETS", "OPTICS", "MUSIC", "CAFE")


def mall_map():
    s = 2
    im = Image.new("RGB", (768 * s, 512 * s), (246, 243, 234))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, 768 * s, 62 * s), fill=(26, 58, 110))
    d.text((24 * s, 32 * s), "WESTGATE MALL", font=T.font(40 * s), fill=(255, 255, 255), anchor="lm")
    d.text((744 * s, 32 * s), "MAP", font=T.font(40 * s), fill=(250, 208, 96), anchor="rm")
    hues = ((222, 120, 90), (240, 190, 90), (124, 176, 116), (110, 164, 206), (182, 138, 194))
    for f, (x0, title, L, R) in enumerate(((22, "STREET LEVEL", LEFT, RIGHT), (400, "UPPER LEVEL", UP_LEFT, UP_RIGHT))):
        X = lambda v: (x0 + v) * s
        d.text((X(173), 84 * s), title, font=T.font(24 * s), fill=(26, 58, 110), anchor="mm")
        d.rounded_rectangle((X(0), 102 * s, X(346), 490 * s), 8 * s, fill=(228, 222, 206), outline=(70, 74, 82), width=3 * s)
        if f == 0:
            d.rounded_rectangle((X(8), 110 * s, X(338), 162 * s), 6 * s, fill=(250, 214, 140))
            d.text((X(173), 137 * s), "PIZZA   TACOS   NOODLES", font=T.font(23 * s), fill=(90, 50, 30), anchor="mm")
            d.ellipse((X(151), 286 * s, X(195), 330 * s), fill=(120, 180, 206), outline=(80, 120, 150), width=3 * s)
        else:
            d.rounded_rectangle((X(124), 114 * s, X(222), 440 * s), 6 * s, fill=(204, 214, 220))
            d.text((X(173), 277 * s), "OPEN\nBELOW", font=T.font(20 * s), fill=(96, 108, 120), anchor="mm", align="center")
        for k in range(5):
            y = (172 + k * 54) if f == 0 else (114 + k * 66)
            h = 48 if f == 0 else 60
            for a, name, c in ((8, L[k], hues[k]), (228, R[k], hues[(k + 2) % 5])):
                d.rounded_rectangle((X(a), y * s, X(a + 110), (y + h) * s), 5 * s, fill=c)
                d.text((X(a + 55), (y + h / 2) * s), name, font=T.font(20 * s), fill=(30, 28, 32), anchor="mm")
        for a in (134, 176):                                                                                     # the escalators by the doors
            for q in range(5):
                d.line((X(a), (446 + q * 7) * s, X(a + 36), (446 + q * 7) * s), fill=(110, 116, 126), width=3 * s)
        d.text((X(173), 484 * s), "DOORS" if f == 0 else "DOWN", font=T.font(15 * s), fill=(90, 96, 106), anchor="mm")
    return im.resize((768, 512), Image.LANCZOS)


def main():
    im = Image.new("RGB", (2048, 2048), (40, 42, 46))
    for k, q in enumerate(phone_ads()):
        im.paste(q, (k * 683, 0))
    for k, q in enumerate(sports()):
        im.paste(q, (k * 683, 455))
    for k in range(4):
        im.paste(ball(k), (k * 256, 910))
        if k < 3:
            im.paste(screen(128, 256, k), (k * 128, 1166))
    im.paste(screen(384, 256, 2), (384, 1166))
    im.paste(banner(), (1024, 910))
    for k in range(16):
        im.paste(case(k), (k * 64, 1424))
    for k in range(3):
        im.paste(menu(k), (1024 + k * 341, 1390))
        im.paste(food(k), (k * 384, 1536))
    im.paste(mall_map(), (1152, 1536))
    im.save(os.path.join(T.OUT, "town_mallprints_diff.jpg"), quality=91)


if __name__ == "__main__":
    main()
