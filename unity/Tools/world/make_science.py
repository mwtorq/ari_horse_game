"""The Science Center's murals, planets and floor (B1708), all original:
Assets/World/Art/Textures/Town/town_science_diff.jpg   2048 x 2048
  top     2048 x 900   a mural: the Sun and its planets, in order
  middle  8 x 256 x 256  the Sun, Mercury, Venus, Earth, the Moon, Mars, Jupiter and Saturn seen straight on (for round models)
  bottom  2048 x 892   a mural: inside our planet, from the mountains and the sea down to the core
Assets/World/Art/Textures/Town/town_scifloor_diff.jpg  512 x 512  speckled slate-blue rubber floor, tiles both ways

Run: python3 -I unity/Tools/world/make_science.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_museum", os.path.join(HERE, "make_museum.py"))
M = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(M)
T = M.T
KINDS = ("sun", "mercury", "venus", "earth", "moon", "mars", "jupiter", "saturn")


def noise(w, h, seed, cells, squash=1.0):
    """Soft cloud noise from -1 to 1, in several sizes; squash > 1 stretches it sideways."""
    rng = np.random.default_rng(seed)
    a, amp, tot = np.zeros((h, w), np.float32), 1.0, 0.0
    n = cells
    for _ in range(5):
        t = rng.random((max(2, int(n * h / w * squash)), max(2, int(n)))).astype(np.float32)
        a += amp * np.asarray(Image.fromarray(t).resize((w, h), Image.BICUBIC))
        tot += amp
        amp, n = amp * 0.55, n * 2
    a = a / tot
    return (a - a.mean()) / (a.std() * 2.2)


def ramp(t, stops):
    """Colors along a line of (place, color) stops."""
    xs = [s for s, _ in stops]
    return np.stack([np.interp(t, xs, [c[k] for _, c in stops]) for k in range(3)], -1).astype(np.float32)


def globe(kind, n):
    """A planet's face, n x n, filled out to the corners, before any light and shade."""
    v = np.linspace(-1, 1, n, dtype=np.float32)
    x, y = np.meshgrid(v, v)
    lat = np.arcsin(np.clip(y, -1, 1)) / (math.pi / 2)
    k = KINDS.index(kind)
    a, b = noise(n, n, 100 + k, 4), noise(n, n, 200 + k, 7, 2.6)
    if kind == "sun":
        return ramp(a * 0.6 + b * 0.4, ((-1, (232, 108, 24)), (0, (252, 176, 44)), (1, (255, 232, 130))))
    if kind in ("jupiter", "saturn"):
        t = lat * (6.5 if kind == "jupiter" else 5) + b * (0.42 if kind == "jupiter" else 0.12)
        stripe = np.sin(t * math.pi) * 0.7 + np.sin(t * 7.3 + 1) * 0.3
        c = ((-1, (150, 88, 54)), (-0.2, (206, 150, 104)), (0.4, (240, 214, 176)), (1, (250, 238, 214))) if kind == "jupiter" else ((-1, (190, 150, 96)), (0, (222, 188, 130)), (1, (244, 222, 172)))
        img = ramp(stripe, c)
        if kind == "jupiter":                                                   # the great red storm
            d = ((x - 0.3) / 0.24) ** 2 + ((y - 0.36) / 0.13) ** 2
            m = np.clip(1.25 - d, 0, 1)[..., None]
            img = img * (1 - m) + np.array((196, 84, 50), np.float32) * m
        return img
    if kind == "earth":
        land = np.clip((a + 0.25 * b - 0.12) * 9, 0, 1)[..., None]
        green = ramp(b - 1.1 * np.abs(lat) + 0.4, ((-1, (206, 200, 190)), (-0.3, (160, 140, 90)), (0.2, (92, 132, 66)), (1, (54, 104, 52))))
        sea = ramp(a, ((-1, (12, 48, 116)), (0.1, (28, 96, 168))))
        img = sea * (1 - land) + green * land
        ice = np.clip((np.abs(lat) + 0.06 * b - 0.78) * 12, 0, 1)[..., None]
        cloud = np.clip((noise(n, n, 311, 5, 1.8) - 0.18) * 2.6, 0, 0.9)[..., None]
        img = img * (1 - ice) + 244 * ice
        return img * (1 - cloud) + 250 * cloud
    stops = {"mercury": ((-1, (104, 94, 86)), (1, (190, 178, 164))), "moon": ((-1, (112, 112, 114)), (0, (168, 168, 168)), (1, (216, 214, 208))),
             "venus": ((-1, (204, 146, 70)), (0, (234, 190, 112)), (1, (252, 232, 176))), "mars": ((-1, (112, 52, 34)), (0, (186, 92, 54)), (1, (226, 148, 96)))}[kind]
    img = ramp(a * 0.7 + b * 0.5 if kind != "venus" else b, stops)
    if kind in ("moon", "mercury"):                                             # craters, each with a lit and a dark lip
        rng = np.random.default_rng(7 + k)
        im = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
        d = ImageDraw.Draw(im)
        for _ in range(46):
            cx, cy, r = rng.random() * n, rng.random() * n, n * (0.012 + 0.07 * rng.random() ** 3)
            c = np.array(im.getpixel((int(cx), int(cy))))
            d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=tuple(int(q * 0.86) for q in c))
            d.arc((cx - r, cy - r, cx + r, cy + r), 130, 320, fill=tuple(int(q * 0.6) for q in c), width=max(1, int(r * 0.2)))
            d.arc((cx - r, cy - r, cx + r, cy + r), -40, 130, fill=tuple(min(255, int(q * 1.25)) for q in c), width=max(1, int(r * 0.2)))
        img = np.asarray(im.filter(ImageFilter.GaussianBlur(n / 420)), np.float32)
    if kind == "mars":
        ice = np.clip((-lat + 0.05 * b - 0.8) * 14, 0, 1)[..., None]
        img = img * (1 - ice) + 240 * ice
    return img


def place(im, kind, cx, cy, r, glow=None):
    """A planet painted as a lit ball, the light from the left where the Sun is."""
    n = int(2 * r)
    v = np.linspace(-1, 1, n, dtype=np.float32)
    x, y = np.meshgrid(v, v)
    q = np.sqrt(x * x + y * y)
    z = np.sqrt(np.clip(1 - q * q, 0, 1))
    img = globe(kind, n)
    if kind != "sun":
        lit = np.clip(-0.78 * x - 0.28 * y + 0.56 * z, 0, 1) ** 0.8
        img = img * (0.1 + 0.98 * lit)[..., None]
    a = Image.fromarray((np.clip((1 - q) * r / 1.5, 0, 1) * 255).astype(np.uint8))
    if glow:
        g = Image.new("L", im.size, 0)
        ImageDraw.Draw(g).ellipse((cx - r * 1.13, cy - r * 1.13, cx + r * 1.13, cy + r * 1.13), fill=130)
        im.paste(Image.new("RGB", im.size, glow), (0, 0), g.filter(ImageFilter.GaussianBlur(r * 0.13)))
    im.paste(Image.fromarray(np.clip(img, 0, 255).astype(np.uint8)), (int(cx - r), int(cy - r)), a)


def space():
    w, h = 2048, 900
    a, b = noise(w, h, 5, 6), noise(w, h, 6, 14)
    x, y = np.meshgrid(np.arange(w, dtype=np.float32), np.arange(h, dtype=np.float32))
    band = np.exp(-((y - 640 + 0.27 * x + 60 * a) / 190) ** 2)
    img = np.array((8, 12, 34), np.float32) + band[..., None] * (ramp(a + 0.5 * b, ((-1, (6, 8, 30)), (0, (44, 40, 92)), (0.7, (118, 84, 140)), (1.4, (196, 160, 176)))))
    rng = np.random.default_rng(12)
    im = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    for _ in range(1500):
        px, py, s = rng.random() * w, rng.random() * h, rng.random() ** 7
        c = tuple(int(q * (0.45 + 0.55 * rng.random())) for q in ((255, 244, 220), (220, 232, 255), (255, 255, 255))[rng.integers(3)])
        r = 0.6 + 2.1 * s
        d.ellipse((px - r, py - r, px + r, py + r), fill=c)
    lay = Image.new("RGBA", im.size, (0, 0, 0, 0))
    ld = ImageDraw.Draw(lay)
    for px in (330, 432, 560, 716, 1010, 1400, 1690, 1900):                      # the paths the planets run on, curving round the Sun
        r = px + 210
        ld.ellipse((-210 - r, 470 - r, -210 + r, 470 + r), outline=(190, 210, 255, 84), width=2)
    im = Image.alpha_composite(im.convert("RGBA"), lay).convert("RGB")
    place(im, "sun", -120, 470, 330, (255, 150, 50))
    P = (("mercury", 330, 420, 20, "MERCURY"), ("venus", 432, 520, 38, "VENUS"), ("earth", 560, 412, 46, "EARTH"), ("mars", 716, 540, 32, "MARS"), ("jupiter", 1010, 440, 168, "JUPITER"),
         ("saturn", 1400, 500, 112, "SATURN"))
    for kind, cx, cy, r, name in P:
        if kind == "saturn":                                                    # rings pass behind the ball, then in front of it
            ring = Image.new("RGBA", im.size, (0, 0, 0, 0))
            rd = ImageDraw.Draw(ring)
            for q in range(46):
                f = 1.28 + q * 0.0215
                if 27 <= q <= 29:
                    continue
                sh = 150 + int(70 * math.sin(q * 1.7) * 0.5 + 40 * (q < 27))
                rd.ellipse((cx - r * f, cy - r * f * 0.27, cx + r * f, cy + r * f * 0.27), outline=(sh, int(sh * 0.86), int(sh * 0.64), 225), width=3)
            back, front = ring.copy(), ring.copy()
            back.paste((0, 0, 0, 0), (0, cy, w, h))
            front.paste((0, 0, 0, 0), (0, 0, w, cy))
            im = Image.alpha_composite(im.convert("RGBA"), back.rotate(0)).convert("RGB")
            place(im, kind, cx, cy, r)
            im = Image.alpha_composite(im.convert("RGBA"), front).convert("RGB")
        else:
            place(im, kind, cx, cy, r, (70, 130, 220) if kind == "earth" else None)
    place(im, "moon", 626, 372, 13)
    for cx, cy, r, c0, c1, name in ((1690, 420, 62, (120, 190, 206), (200, 236, 238), "URANUS"), (1900, 540, 58, (34, 70, 170), (110, 156, 230), "NEPTUNE")):
        n = 2 * r
        v = np.linspace(-1, 1, n, dtype=np.float32)
        gx, gy = np.meshgrid(v, v)
        q = np.sqrt(gx * gx + gy * gy)
        lit = np.clip(-0.78 * gx - 0.28 * gy + 0.56 * np.sqrt(np.clip(1 - q * q, 0, 1)), 0, 1)
        img = ramp(noise(n, n, 40 + r, 4, 3), ((-1, c0), (1, c1))) * (0.12 + 0.95 * lit)[..., None]
        im.paste(Image.fromarray(np.clip(img, 0, 255).astype(np.uint8)), (cx - r, cy - r), Image.fromarray((np.clip((1 - q) * r / 1.5, 0, 1) * 255).astype(np.uint8)))
    d = ImageDraw.Draw(im)
    for _, cx, cy, r, name in P + ((0, 1690, 420, 62, "URANUS"), (0, 1900, 540, 58, "NEPTUNE")):
        d.text((cx, cy + r + (30 if name != "SATURN" else 36)), name, font=T.font(26), fill=(226, 234, 252), anchor="mm")
    d.text((1024, 78), "OUR SOLAR SYSTEM", font=T.font(74), fill=(255, 240, 206), anchor="mm")
    return im


def inside_earth():
    w, h = 2048, 892
    x, y = np.meshgrid(np.arange(w, dtype=np.float32), np.arange(h, dtype=np.float32))
    a, b = noise(w, h, 61, 8), noise(w, h, 62, 26)
    cx, cy = 1024, 2380
    deep = np.sqrt((x - cx) ** 2 + (y - cy) ** 2) + a * 14                       # how far from the middle of the Earth
    sky = ramp(y / 420, ((0, (72, 142, 206)), (1, (206, 230, 240))))
    img = sky.copy()
    lay = ((1930, (150, 118, 84), (112, 84, 60)), (1868, (116, 78, 58), (92, 60, 46)), (1800, (176, 70, 38), (140, 48, 30)), (1690, (206, 88, 36), (164, 62, 30)),
           (1610, (238, 140, 46), (212, 104, 36)), (1545, (255, 214, 96), (246, 176, 60)))
    for r, c0, c1 in lay:
        m = np.clip((r - deep) / 3, 0, 1)[..., None]
        img = img * (1 - m) + ramp(b, ((-1, c1), (1, c0))) * m
    im = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    top = lambda px, r=1930: cy - math.sqrt(max(0, r * r - (px - cx) ** 2))
    for k in range(11):                                                         # clouds
        px, py = 90 + k * 196, 70 + (k * 67) % 130
        if 480 < px < 1420:                                                     # clear of the title
            py = 176 + (k * 31) % 60
        for q in range(5):
            r = 20 + 13 * math.sin(math.pi * (q + 0.5) / 5)
            d.ellipse((px + q * 27 - r, py - r * 0.7, px + q * 27 + r, py + r * 0.7), fill=(248, 250, 252))
    M.T.ridge(d, w, h, 470, 190, 63, (134, 152, 176), 120, True)
    im2 = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    im.paste(im2, (0, 0), Image.fromarray(((deep < 1932) * 255).astype(np.uint8)))
    d = ImageDraw.Draw(im)
    sea = [(-10, top(0) - 8)] + [(px, top(px) - 8) for px in range(0, 641, 40)]
    floor = [(px, top(px) + 118 * math.sin(math.pi * min(1, (650 - px) / 520) / 2) + 9 * math.sin(px / 31)) for px in range(640, -1, -20)]
    d.polygon(sea + floor + [(-10, floor[-1][1])], fill=(32, 112, 168))          # the sea
    for k in range(7):
        fx, fy = 60 + k * 74, top(60 + k * 74) + 34 + (k * 23) % 46
        d.ellipse((fx - 15, fy - 6, fx + 12, fy + 6), fill=((250, 176, 60), (236, 236, 240), (232, 98, 66))[k % 3])
        d.polygon([(fx - 12, fy), (fx - 25, fy - 8), (fx - 25, fy + 8)], fill=((250, 176, 60), (236, 236, 240), (232, 98, 66))[k % 3])
    vx, vy = 1450, top(1450)                                                    # a volcano and its pipe from the hot rock below
    d.polygon(M.curve([(vx - 250, vy + 16), (vx - 120, vy - 90), (vx - 34, vy - 218), (vx + 34, vy - 218), (vx + 120, vy - 90), (vx + 250, vy + 30)], closed=False), fill=(112, 88, 80))
    d.polygon([(vx + 6, vy - 218), (vx + 34, vy - 218), (vx + 120, vy - 90), (vx + 250, vy + 30), (vx + 60, vy + 18)], fill=(88, 68, 66))
    d.polygon(M.curve([(vx - 16, vy - 222), (vx + 16, vy - 222), (vx + 13, vy - 30), (vx + 26, vy + 90), (vx + 78, vy + 168), (vx - 80, vy + 168), (vx - 22, vy + 90), (vx - 12, vy - 30)], 8), fill=(252, 128, 40))
    d.polygon([(vx - 24, vy - 220), (vx + 24, vy - 220), (vx + 60, vy - 120), (vx + 34, vy - 150), (vx + 10, vy - 96), (vx - 12, vy - 160), (vx - 44, vy - 132)], fill=(255, 170, 60))
    for k in range(8):
        r = 26 + 9 * k
        d.ellipse((vx + 30 * k - r * 1.2, vy - 262 - 13 * k - r, vx + 30 * k + r * 1.2, vy - 262 - 13 * k + r), fill=(198 + 4 * k, 194 + 4 * k, 196 + 4 * k))
    for px in range(690, 1190, 22):                                             # a green shore with trees and two horses
        T.tree(d, px, top(px) + 6, 66 + 30 * math.sin(px * 1.3), (52, 110 + int(14 * math.sin(px)), 70))
    d.line([(px, top(px)) for px in range(650, 2049, 20)], fill=(92, 142, 66), width=16)
    for px, s, c in ((1240, 0.5, (118, 66, 40)), (1174, 0.46, (70, 48, 40))):
        M.S.horse(d, px, top(px) - 6, s, c, 1)
    for k in range(9):                                                          # a town
        px = 1740 + k * 32
        hh = 50 + (k * 37) % 84
        d.rectangle((px, top(px) - hh, px + 26, top(px) + 4), fill=((186, 118, 92), (206, 196, 176), (120, 138, 160))[k % 3])
        for q in range(int(hh // 17)):
            for e in (6, 15):
                d.rectangle((px + e, top(px) - hh + 7 + q * 16, px + e + 5, top(px) - hh + 14 + q * 16), fill=(255, 236, 170))
    for px, r, t in ((1024, 1876, "CRUST"), (1024, 1745, "MANTLE"), (1024, 1650, "LOWER MANTLE"), (1024, 1574, "OUTER CORE"), (1024, 1513, "INNER CORE")):
        yy = top(px, r)
        d.text((px + 2, yy + 2), t, font=T.font(36), fill=(60, 26, 16), anchor="mm")
        d.text((px, yy), t, font=T.font(36), fill=(255, 246, 222), anchor="mm")
    d.text((1026, 71), "INSIDE OUR PLANET", font=T.font(74), fill=(24, 58, 96), anchor="mm")
    d.text((1024, 68), "INSIDE OUR PLANET", font=T.font(74), fill=(255, 252, 240), anchor="mm")
    return im


def floor():
    rng = np.random.default_rng(3)
    a = np.empty((512, 512, 3), np.float32)
    a[:] = (84, 102, 122)
    a += rng.normal(0, 3, (512, 512, 1))
    im = Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    for _ in range(1500):
        x, y, r = rng.random() * 512, rng.random() * 512, 0.8 + 2.2 * rng.random()
        c = ((206, 214, 222), (52, 66, 86), (132, 156, 178), (222, 190, 132))[rng.choice(4, p=(0.3, 0.38, 0.27, 0.05))]
        for ox in (-512, 0, 512):
            for oy in (-512, 0, 512):
                d.ellipse((x + ox - r, y + oy - r * 0.8, x + ox + r, y + oy + r * 0.8), fill=c)
    return im


def main():
    im = Image.new("RGB", (2048, 2048))
    im.paste(space(), (0, 0))
    for k, kind in enumerate(KINDS):
        im.paste(Image.fromarray(np.clip(globe(kind, 256), 0, 255).astype(np.uint8)), (k * 256, 900))
    im.paste(inside_earth(), (0, 1156))
    im.save(os.path.join(T.OUT, "town_science_diff.jpg"), quality=91)
    floor().save(os.path.join(T.OUT, "town_scifloor_diff.jpg"), quality=90)


if __name__ == "__main__":
    main()
