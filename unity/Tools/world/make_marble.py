"""Marble floors and modern paintings for the city's tower lobbies (B1712), all original, in Assets/World/Art/Textures/Town:
town_marble_green_diff.jpg  1024  cream and deep green squares          (Liberty Tower)
town_marble_rose_diff.jpg   1024  cream squares with russet diamonds    (Crown Hotel)
town_marble_slate_diff.jpg  1024  gray squares in thin brass lines      (Downtown Office Tower)
town_marble_cream_diff.jpg  1024  big cream slabs with soft veins        (City Hall, Department Store)
town_marble_blue_diff.jpg   1024  white and blue-gray slate squares           (Courthouse)
town_marble_bank_diff.jpg   1024  cream squares with green diamonds      (City Bank)
town_modern_diff.jpg        2048 x 1280  2 x 2 paintings: blue horses, circles, a city and hills

Run: python3 -I unity/Tools/world/make_marble.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_science", os.path.join(HERE, "make_science.py"))
C = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(C)
M, T = C.M, C.T
N = 1024


def marble(base, vein, seed, strength=0.8):
    """A slab of polished stone: slow clouds of tone and thin wandering veins."""
    unit = lambda a: (a - a.mean()) / (a.std() + 1e-6)
    cloud, bend, fine = unit(C.noise(N, N, seed, 5)), unit(C.noise(N, N, seed + 1, 4)), unit(C.noise(N, N, seed + 2, 14))
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    out = np.array(base, np.float32)[None, None] * (1 + 0.035 * cloud + 0.012 * fine)[..., None]
    for k, (fx, fy, width, a) in enumerate(((2.2, 1.4, 0.05, 1.0), (-1.7, 2.9, 0.03, 0.6), (4.3, 3.1, 0.035, 0.4))):
        s = np.abs(np.sin(math.pi * (fx * x + fy * y + 0.34 * bend + 0.09 * fine + 0.3 * k)))
        t = np.clip(1 - s / width / (1 + 0.5 * cloud.clip(-1, 1)), 0, 1)[..., None] * a * strength
        out = out * (1 - t) + np.array(vein, np.float32) * t
    return out


def joints(a, s, col, w=3):
    for q in range(0, N, s):
        for o in range(-(w // 2), w - w // 2):
            a[(q + o) % N, :] = col
            a[:, (q + o) % N] = col


def checker(pale, dark, seed, s=256):
    """Squares of two marbles, each cut from another part of its slab."""
    slabs = [marble(pale[0], pale[1], seed), marble(dark[0], dark[1], seed + 9, 0.55)]
    rng = np.random.default_rng(seed)
    a = np.empty((N, N, 3), np.float32)
    for i in range(N // s):
        for j in range(N // s):
            u, v = rng.integers(0, N - s, 2)
            cut = slabs[(i + j) % 2][u:u + s, v:v + s]
            a[i * s:(i + 1) * s, j * s:(j + 1) * s] = np.rot90(cut, rng.integers(4)) * (0.97 + 0.06 * rng.random())
    return a


def green():
    a = checker(((228, 220, 202), (168, 152, 128)), ((52, 84, 70), (142, 170, 150)), 3)
    joints(a, 256, (120, 112, 98))
    return a


def inlaid(color, vein, seed):
    """Cream squares with a small diamond of colored marble at every corner."""
    a = checker(((232, 222, 204), (190, 164, 140)), ((226, 212, 192), (184, 156, 130)), seed)
    joints(a, 256, (166, 148, 126))
    gem = marble(color, vein, seed + 19, 0.6)
    mask = Image.new("L", (N, N), 0)
    d = ImageDraw.Draw(mask)
    for i in range(5):
        for j in range(5):
            x, y, r = j * 256, i * 256, 62
            d.polygon([(x, y - r), (x + r, y), (x, y + r), (x - r, y)], fill=255)
    t = np.asarray(mask.filter(ImageFilter.GaussianBlur(0.8)), np.float32)[..., None] / 255
    return a * (1 - t) + gem * t


def rose():
    return inlaid((150, 82, 62), (214, 164, 140), 21)


def bank():
    return inlaid((56, 92, 76), (142, 170, 150), 90)


def cream():
    a = checker(((226, 216, 196), (184, 160, 132)), ((220, 208, 186), (178, 152, 124)), 120, 512)
    joints(a, 512, (170, 152, 128), 4)
    return a


def blue():
    a = checker(((226, 224, 216), (166, 168, 170)), ((98, 105, 114), (172, 180, 188)), 150)        # B2376: (92, 112, 138) turned bright blue in linear light
    joints(a, 256, (136, 140, 144))
    return a


def slate():
    a = checker(((158, 160, 162), (214, 214, 212)), ((142, 146, 150), (204, 206, 206)), 60, 512)
    joints(a, 512, (176, 142, 78), 9)
    return a


W, H = 1024, 640


def paper(col, seed):
    im = np.full((H, W, 3), col, np.float32) + C.noise(W, H, seed, 60)[..., None] * 6
    return Image.fromarray(np.clip(im, 0, 255).astype(np.uint8))


def horses():
    """A horse in blues and ochres, from our own still of one (B2574: three flat blue cut-outs)."""
    im = Image.open(os.path.join(HERE, "art_sources", "04_chestnut.jpg")).convert("RGB")
    w = im.width
    im = im.crop((0, int(w * 0.12), w, int(w * 0.12) + int(w * H / W))).resize((W, H), Image.LANCZOS).filter(ImageFilter.MedianFilter(7))
    a = np.asarray(im, np.float32) / 255
    lum, leaf = a @ np.float32([0.3, 0.59, 0.11]), np.clip((a[..., 1] - np.maximum(a[..., 0], a[..., 2])) * 7, 0, 1)[..., None]
    lum = np.clip((lum - np.percentile(lum, 2)) / (np.percentile(lum, 98) - np.percentile(lum, 2)), 0, 1)
    tone = lambda cols: np.stack([np.interp(lum, np.linspace(0, 1, len(cols)), [c[q] for c in cols]) for q in range(3)], -1)
    body = tone(((30, 38, 66), (54, 84, 130), (112, 146, 178), (206, 208, 200), (242, 234, 212)))
    ground = tone(((62, 46, 48), (150, 78, 50), (206, 142, 70), (226, 184, 110), (238, 214, 160)))
    return Image.fromarray((body * (1 - leaf) + ground * leaf).astype(np.uint8))


def circles():
    im = paper((238, 230, 212), 2)
    for x, y, r, c in ((300, 300, 220, (204, 74, 58)), (520, 360, 190, (38, 78, 128)), (700, 230, 150, (236, 176, 66)), (820, 430, 130, (76, 142, 126)), (150, 500, 90, (40, 44, 58)), (900, 130, 60, (204, 74, 58))):
        lay, k = Image.new("RGB", (W, H), "white"), Image.new("L", (W, H), 0)
        ImageDraw.Draw(lay).ellipse((x - r, y - r, x + r, y + r), fill=c)
        im = Image.fromarray((np.asarray(im, np.float32) * (np.asarray(lay, np.float32) / 255 * 0.86 + 0.14)).astype(np.uint8))
    d = ImageDraw.Draw(im)
    for q in range(6):
        d.arc((300 - 60 - q * 34, 300 - 60 - q * 34, 300 + 60 + q * 34, 300 + 60 + q * 34), 200, 340, fill=(246, 238, 222), width=5)
    d.line((60, 600, 980, 70), fill=(40, 44, 58), width=7)
    return im


def city():
    im = paper((250, 214, 160), 3)
    d = ImageDraw.Draw(im)
    d.ellipse((640, 70, 860, 290), fill=(226, 96, 64))
    rng = np.random.default_rng(8)
    for row, cols in enumerate((((186, 172, 176), (170, 158, 170)), ((92, 116, 148), (120, 136, 158), (206, 132, 96)), ((36, 50, 84), (52, 78, 112), (168, 76, 62), (222, 168, 82)))):
        x = -20
        while x < W:
            w, h = int(56 + 70 * rng.random()), int((420, 330, 210)[row] * (0.6 + 0.5 * rng.random()))
            c = cols[rng.integers(len(cols))]
            d.rectangle((x, H - h, x + w, H), fill=c)
            d.polygon([(x, H - h), (x + w, H - h - int(26 * rng.random())), (x + w, H - h)], fill=c)
            if row:
                for u in range(x + 9, x + w - 12, 18):
                    for v in range(H - h + 14, H, 26):
                        if rng.random() < 0.55:
                            d.rectangle((u, v, u + 8, v + 13), fill=(252, 224, 150) if rng.random() < 0.6 else tuple(int(q * 0.8) for q in c))
            x += w + 5
    return im


def hills():
    im = paper((206, 226, 228), 4)
    d = ImageDraw.Draw(im)
    d.ellipse((160, 70, 290, 200), fill=(250, 240, 214))
    for k, c in enumerate(((146, 178, 190), (94, 142, 158), (70, 118, 116), (196, 160, 84), (206, 112, 66), (128, 62, 56))):
        y = 230 + k * 68
        P = [(x, y + (60 - 5 * k) * math.sin(x / (170 + 23 * k) + k * 1.9) + 18 * math.sin(x / 71 + k)) for x in range(-20, W + 40, 16)]
        d.polygon(P + [(W + 20, H), (-20, H)], fill=c)
        d.line(P, fill=tuple(min(255, int(q * 1.18 + 10)) for q in c), width=6)
    return im


def modern():
    """The four paintings in the office towers and the apartment lobby, gone over with a brush (B2574: they were flat shapes with hard edges)."""
    import sys
    sys.path.insert(0, HERE)
    import make_art_atlas as art
    from scipy import ndimage as nd
    im = Image.new("RGB", (2 * W, 2 * H))
    for k, f in enumerate((horses, circles, city, hills)):
        a = np.asarray(f().convert("RGB"), np.float32) / 255
        rng = np.random.default_rng(30 + k)
        unit = lambda q: (q - q.mean()) / q.std()
        # edges wander as a hand does; every shape gets lighter and darker strokes, and the ground shows through thin paint
        dy, dx = (unit(nd.gaussian_filter(rng.standard_normal((H, W)), 9)) * 3.0 for _ in range(2))
        yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
        a = np.stack([nd.map_coordinates(a[..., c], [yy + dy, xx + dx], order=1, mode="nearest") for c in range(3)], -1)
        strokes = unit(nd.gaussian_filter(rng.standard_normal((H, W)), (2.2, 26))) * 0.6 + unit(nd.gaussian_filter(rng.standard_normal((H, W)), (30, 60)))
        dry = np.clip(unit(nd.gaussian_filter(rng.standard_normal((H, W)), (1.2, 16))) - 1.35, 0, 1)[..., None] * 0.35
        a = a * (1 + 0.085 * strokes)[..., None]
        a = a * (1 - dry) + np.float32([0.80, 0.74, 0.62]) * dry
        lum = a.mean(-1, keepdims=True)
        a = np.clip(lum + (a - lum) * 0.82, 0, 1) * np.float32([0.95, 0.93, 0.87])        # aged a little
        a = art.paint(a.astype(np.float32), 40 + k, r=3, ridge_k=0.17)
        im.paste(Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)), (k % 2 * W, k // 2 * H))
    im.save(os.path.join(T.OUT, "town_modern_diff.jpg"), quality=90)


def main():
    for name, f in (("green", green), ("rose", rose), ("slate", slate), ("cream", cream), ("blue", blue), ("bank", bank)):
        Image.fromarray(np.clip(f(), 0, 255).astype(np.uint8)).save(os.path.join(T.OUT, f"town_marble_{name}_diff.jpg"), quality=89)
    modern()


if __name__ == "__main__":
    main()
