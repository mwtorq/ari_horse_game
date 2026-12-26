"""Printed posters for the city landmarks (B1657): Assets/World/Art/Textures/Town/town_posters_diff.jpg.

The frames in the opera house, theater, concert hall, bus terminal and Ferris wheel booth held blank paint. These are
original playbills and travel posters: flat vintage shapes, or the painted scenes of make_art_atlas.py under a color
wash, with lettering in the free sign fonts of art/fonts (SIL OFL) and a printed border on cream stock.

Atlas 2048 x 2048: 5 x 3 posters of 409 x 614 px (tile = row * 5 + col; POSTERS in build_landmarks.py names the rows).

Run: python3 -I unity/Tools/world/make_posters.py   (needs numpy, scipy and pillow; deterministic)
"""
import math
import os
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont, ImageOps

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import make_art_atlas as art  # noqa: E402

OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town", "town_posters_diff.jpg"))
W, H, S = 409, 614, 2                                                          # drawn at twice the size, then reduced
CREAM, INK = (236, 224, 196), (34, 28, 30)


def font(name, size):
    return ImageFont.truetype(os.path.join(HERE, "art", "fonts", name + ".ttf"), size)


def line(d, s, y, name, width, col, most=150, shadow=None):
    """One centered line of lettering, as large as fits the width; returns the y under it."""
    size = most
    while font(name, size).getlength(s) > width:
        size -= 2
    f = font(name, size)
    a, b = f.getbbox(s)[1], f.getbbox(s)[3]
    x = W * S / 2 - f.getlength(s) / 2
    if shadow:
        d.text((x + 4, y - a + 5), s, font=f, fill=shadow)
    d.text((x, y - a), s, font=f, fill=col)
    return y + b - a


def sky(top, low):
    t = np.linspace(0, 1, H * S)[:, None, None]
    a = np.float32(top) * (1 - t) + np.float32(low) * t
    return Image.fromarray(np.repeat(a, W * S, 1).astype(np.uint8))


def print_scene(name, dark, light, mid=None, box=None, strength=0.75, size=None):
    """A painted scene as a two- or three-ink print."""
    a = art.paint(art.source(name), 3, r=2, ridge_k=0.05)
    im = Image.fromarray((a * 255).astype(np.uint8))
    if box:
        im = im.crop(tuple(int(q * 512) for q in box))
    im = ImageOps.fit(im, size or (W * S, H * S), Image.LANCZOS)
    duo = ImageOps.colorize(ImageOps.autocontrast(im.convert("L"), cutoff=1), dark, light, mid=mid)
    return Image.blend(im, duo, strength)


def stage(im, d):                                                              # red curtains either side
    for e in (0, 1):
        for k in range(6):
            x0 = k * 22 if not e else W * S - k * 22 - 22
            sh = 0.62 + 0.38 * abs(math.sin(k * 1.4))
            d.rectangle([x0, 0, x0 + 22, H * S], fill=(int(150 * sh), int(24 * sh), int(26 * sh)))


def symphony():
    im = sky((18, 28, 58), (52, 40, 74))
    d = ImageDraw.Draw(im)
    for k in range(13):
        r = 640 - k * 46
        d.ellipse([W - r, 760 - r, W + r, 760 + r], outline=(214, 170, 84) if k % 2 else (176, 92, 60), width=11)
    d.rectangle([0, 770, W * S, H * S], fill=(18, 20, 40))
    for k in range(16):
        d.ellipse([20 + k * 50, 735 + 20 * (k % 2), 62 + k * 50, 780 + 20 * (k % 2)], fill=(18, 20, 40))
    y = line(d, "City Symphony", 880, "AbrilFatface-Regular", 680, CREAM)
    line(d, "EVENINGS AT EIGHT", y + 34, "MarcellusSC-Regular", 560, (214, 170, 84), 60)
    return im


def piano():
    im = Image.new("RGB", (W * S, H * S), (196, 62, 44))
    d = ImageDraw.Draw(im)
    for k in range(9):
        a = math.radians(-24 + 6 * k)
        p = lambda r, w: (W + math.sin(a + w) * r, 1500 - math.cos(a + w) * r)
        d.polygon([p(700, -0.05), p(1240, -0.05), p(1240, 0.05), p(700, 0.05)], fill=CREAM, outline=INK)
    for k in range(8):
        if k % 7 in (2, 6):
            continue
        a = math.radians(-21 + 6 * k)
        p = lambda r, w: (W + math.sin(a + w) * r, 1500 - math.cos(a + w) * r)
        d.polygon([p(920, -0.028), p(1245, -0.03), p(1245, 0.03), p(920, 0.028)], fill=INK)
    y = line(d, "GRAND", 60, "Limelight-Regular", 520, INK, 110)
    line(d, "PIANO", y + 18, "Limelight-Regular", 520, INK, 110)
    d.rectangle([0, 990, W * S, H * S], fill=INK)
    line(d, "Sunday Recitals", 1050, "Playball-Regular", 620, CREAM, 110)
    return im


def strings():
    im = sky((226, 178, 88), (206, 128, 60))
    d = ImageDraw.Draw(im)
    cx, b = W, (92, 38, 24)
    d.ellipse([cx - 190, 640, cx + 190, 1000], fill=b)
    d.ellipse([cx - 150, 430, cx + 150, 730], fill=b)
    d.ellipse([cx - 235, 590, cx - 120, 720], fill=(214, 148, 70))
    d.ellipse([cx + 120, 590, cx + 235, 720], fill=(214, 148, 70))
    d.rectangle([cx - 22, 120, cx + 22, 640], fill=INK)
    d.ellipse([cx - 40, 80, cx + 40, 160], fill=INK)
    for e in (-1, 1):
        d.arc([cx + e * 95 - 26, 650, cx + e * 95 + 26, 800], 90 if e > 0 else -90, 270 if e > 0 else 90, fill=INK, width=10)
    d.rectangle([cx - 60, 800, cx + 60, 818], fill=(226, 178, 88))
    for k in range(4):
        d.line([cx - 15 + k * 10, 130, cx - 24 + k * 16, 900], fill=CREAM, width=2)
    d.line([90, 300, 750, 860], fill=INK, width=10)
    line(d, "A Night of Strings", 1050, "OleoScript-Bold", 720, INK, 120)
    return im


def wheel():
    im = sky((38, 62, 108), (238, 150, 92))
    d = ImageDraw.Draw(im)
    cx, cy, r = W, 560, 330
    for e in (-1, 1):
        d.line([cx, cy, cx + e * 190, 1010], fill=INK, width=18)
    for rr, w in ((r, 14), (r - 44, 6)):
        d.ellipse([cx - rr, cy - rr, cx + rr, cy + rr], outline=CREAM, width=w)
    for k in range(12):
        a = k * math.pi / 6
        x, y = cx + math.cos(a) * r, cy + math.sin(a) * r
        d.line([cx, cy, x, y], fill=CREAM, width=5)
        d.pieslice([x - 34, y - 14, x + 34, y + 54], 0, 180, fill=((200, 50, 40), (240, 190, 70), (50, 130, 130))[k % 3])
        d.pieslice([x - 34, y - 26, x + 34, y + 42], 180, 360, fill=(CREAM))
    d.rectangle([0, 985, W * S, H * S], fill=INK)
    y = line(d, "RIDE THE WHEEL", 1010, "Ranchers-Regular", 700, (240, 190, 70), 120)
    line(d, "see the whole city", y + 14, "Yellowtail-Regular", 420, CREAM, 60)
    return im


def fair():
    im = Image.new("RGB", (W * S, H * S), CREAM)
    d = ImageDraw.Draw(im)
    for k in range(24):
        a, b = math.radians(k * 15), math.radians(k * 15 + 7.5)
        d.polygon([(W, 700), (W + 1500 * math.cos(a), 700 + 1500 * math.sin(a)), (W + 1500 * math.cos(b), 700 + 1500 * math.sin(b))], fill=(206, 62, 44))
    d.polygon([(W, 380), (W - 300, 720), (W + 300, 720)], fill=(38, 74, 110))      # the big top
    for k in (-2, 0, 2):
        d.polygon([(W, 380), (W + k * 100 - 50, 720), (W + k * 100 + 50, 720)], fill=CREAM)
    for k in range(6):
        d.rectangle([W - 260 + k * 87, 720, W - 260 + k * 87 + 87, 950], fill=(38, 74, 110) if k % 2 else CREAM)
        d.pieslice([W - 300 + k * 100, 690, W - 200 + k * 100, 770], 0, 180, fill=(236, 180, 60))
    d.line([W, 380, W, 300], fill=INK, width=8)
    d.polygon([(W, 300), (W + 90, 325), (W, 350)], fill=(236, 180, 60))
    d.rectangle([0, 90, W * S, 260], fill=INK)
    line(d, "CITY FAIR", 118, "Rye-Regular", 700, (236, 180, 60), 120)
    d.rectangle([0, 1000, W * S, 1130], fill=INK)
    line(d, "Games  -  Music  -  Ponies", 1035, "Ranchers-Regular", 700, CREAM, 80)
    return im


def lanterns():
    im = sky((20, 24, 56), (96, 40, 62))
    glow = Image.new("RGB", im.size)
    g, d = ImageDraw.Draw(glow), ImageDraw.Draw(im)
    spots = ((200, 330, 90), (560, 250, 110), (400, 560, 130), (150, 700, 70), (670, 640, 80), (300, 840, 60), (580, 860, 66))
    for x, y, r in spots:
        g.ellipse([x - 2 * r, y - 2 * r, x + 2 * r, y + 2 * r], fill=(150, 70, 24))
    im.paste(Image.fromarray(np.clip(np.asarray(im, np.int16) + np.asarray(glow.filter(ImageFilter.GaussianBlur(60)), np.int16), 0, 255).astype(np.uint8)))
    for x, y, r in spots:
        d.line([x, 0, x, y], fill=(60, 40, 40), width=3)
        d.ellipse([x - r, y - 0.8 * r, x + r, y + 0.8 * r], fill=(214, 60, 36))
        for q in (0.7, 0.35):
            d.ellipse([x - r * q, y - 0.8 * r, x + r * q, y + 0.8 * r], outline=(246, 160, 72), width=4)
        for e in (-1, 1):
            d.rectangle([x - 0.4 * r, y + e * 0.8 * r - 8, x + 0.4 * r, y + e * 0.8 * r + 8], fill=(240, 190, 80))
        d.line([x, y + 0.8 * r, x, y + 1.4 * r], fill=(240, 190, 80), width=5)
    y = line(d, "Lantern", 960, "BerkshireSwash-Regular", 560, (246, 206, 110), 130)
    line(d, "NIGHT MARKET", y + 26, "MarcellusSC-Regular", 560, CREAM, 80)
    return im


def travel(scene, title, sub, face, dark, light, mid, box=None):
    im = print_scene(scene, dark, light, mid, box)
    d = ImageDraw.Draw(im)
    d.rectangle([0, 960, W * S, H * S], fill=dark)
    d.rectangle([0, 950, W * S, 960], fill=light)
    y = line(d, title, 1000, face, 700, light, 120)
    line(d, sub, y + 28, "MarcellusSC-Regular", 560, mid, 54)
    return im


def opera(scene, title, sub, face, dark, light, mid):
    im = print_scene(scene, dark, light, mid, (0.14, 0.1, 0.86, 1.0), 0.85)
    d = ImageDraw.Draw(im)
    d.rectangle([0, 0, W * S, 210], fill=dark)
    line(d, title, 60, face, 690, light, 130)
    d.rectangle([0, 1070, W * S, H * S], fill=dark)
    line(d, sub, 1110, "MarcellusSC-Regular", 620, light, 60)
    return im


def ride(scene, title, sub, face, dark, light, mid, box):
    pic = print_scene(scene, dark, light, mid, box, 0.6, (W * S - 250, 820))
    im = Image.new("RGB", (W * S, H * S), dark)
    im.paste(pic, (125, 225))
    d = ImageDraw.Draw(im)
    stage(im, d)
    d.rectangle([0, 0, W * S, 230], fill=(92, 14, 18))
    for k in range(20):
        d.pieslice([k * 42 - 4, 205, k * 42 + 42, 265], 0, 180, fill=(214, 164, 70))
    line(d, title, 60, face, 680, (246, 214, 130), 130, shadow=(30, 6, 8))
    d.rectangle([0, 1040, W * S, H * S], fill=(92, 14, 18))
    line(d, sub, 1085, "Ranchers-Regular", 640, CREAM, 80)
    return im


def sheets():
    return [
        symphony(), piano(), strings(),
        wheel(), fair(), lanterns(),
        travel("08_coast", "The Coast", "BY MORNING COACH", "Lobster-Regular", (20, 52, 74), (244, 228, 190), (92, 164, 172)),
        travel("10_cabin", "HIGH COUNTRY", "PINES AND QUIET", "Rye-Regular", (40, 34, 30), (242, 220, 176), (126, 140, 92)),
        travel("02_autumn", "Fall Fields", "ORCHARDS IN COLOR", "OleoScript-Bold", (64, 30, 20), (250, 226, 170), (208, 116, 46)),
        opera("06_scholar", "Aida", "A GRAND OPERA IN FOUR ACTS", "CinzelDecorative-Bold", (34, 22, 44), (240, 208, 140), (168, 88, 60)),
        opera("07_founder", "Rigoletto", "THE CITY OPERA", "AbrilFatface-Regular", (20, 34, 34), (232, 222, 190), (96, 128, 110)),
        opera("05_dean", "Don Pasquale", "A COMEDY IN THREE ACTS", "Limelight-Regular", (70, 20, 24), (246, 220, 176), (190, 96, 66)),
        ride("00_gray_horse", "The Gray", "DANCING HORSES NIGHTLY", "Shrikhand-Regular", (30, 34, 62), (250, 240, 214), (120, 140, 160), (0.44, 0.1, 0.98, 0.88)),
        ride("01_paint_rider", "MOONLIGHT RIDERS", "THE GRAND THEATER", "Sancreek-Regular", (18, 24, 54), (226, 226, 210), (84, 108, 146), (0.38, 0.13, 0.98, 1.0)),
        ride("04_chestnut", "Copper", "THE HORSE WHO COULD WALTZ", "Pacifico-Regular", (58, 24, 16), (252, 226, 164), (206, 108, 48), (0.44, 0.12, 0.98, 0.9)),
    ]


def main():
    atlas = Image.new("RGB", (2048, 2048), CREAM)
    rng = np.random.default_rng(7)
    for i, im in enumerate(sheets()):
        d = ImageDraw.Draw(im)
        d.rectangle([0, 0, W * S - 1, H * S - 1], outline=CREAM, width=26)        # the unprinted edge
        im = im.resize((W, H), Image.LANCZOS)
        a = np.asarray(im, np.float32) * (1 + 0.05 * (rng.random((H, W, 1)) - 0.5) * 2)   # paper grain, a little fading
        a = a * 0.93 + np.float32(CREAM) * 0.05
        r, c = divmod(i, 5)
        atlas.paste(Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)), (c * W, r * H))
    atlas.save(OUT, quality=90)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
