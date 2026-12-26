"""Printed boards and painted walls of the Bus Terminal (B1693), all original: Assets/World/Art/Textures/Town/
  town_transit_diff.jpg  2048 x 1088: the split-flap departures board (top, 2048 x 460), the route map (900 x 600 under it),
                         the timetable (460 x 600) and four newspaper and magazine fronts (each 150 x 200 or so)
  town_mural_diff.jpg    2048 x 1366: two wide 1930s style murals, "city" over "coast"

Run: python3 -I unity/Tools/world/make_transit.py   (needs numpy and pillow; deterministic)
"""
import math
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town"))
FONTS = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "Fonts", "Resources", "GameFont"))
CREAM = (240, 230, 206)


def font(size, bold=True):
    return ImageFont.truetype(os.path.join(FONTS, "Signika-Bold.ttf" if bold else "Signika-Regular.ttf"), size)      # SIL OFL


def deco(size, name="Limelight-Regular"):
    return ImageFont.truetype(os.path.join(HERE, "art", "fonts", name + ".ttf"), size)


ROWS = (("8:15", "WESTPORT", "12", "BAY 1", "ON TIME"), ("8:40", "GULL HARBOR", "7", "BAY 4", "BOARDING"),
        ("9:05", "OLD MISSION", "31", "BAY 6", "ON TIME"), ("9:30", "WINTER VILLAGE", "4", "BAY 9", "SNOW"),
        ("9:50", "SHOWGROUNDS", "22", "BAY 2", "ON TIME"), ("10:20", "MIRROR LAKE", "15", "BAY 11", "ON TIME"))


def departures():
    im = Image.new("RGB", (2048, 460), (16, 17, 20))
    d = ImageDraw.Draw(im)
    cols = ((40, 5), (330, 14), (1085, 2), (1235, 6), (1590, 8))                          # x and number of flaps
    cw, ch = 48, 56
    for (x, n), t in zip(cols, ("TIME", "TO", "BUS", "PLATFORM", "")):
        d.text((x, 12), t, font=font(30), fill=(222, 186, 92))
    for r, row in enumerate(ROWS):
        y = 54 + r * 66
        for (x, n), word in zip(cols, row):
            if word.count(":"):
                word = word.rjust(5)
            for k in range(n):
                bx = x + k * (cw + 3)
                d.rounded_rectangle((bx, y, bx + cw, y + ch), 5, fill=(36, 38, 43))
                c = word[k] if k < len(word) else " "
                ink = (244, 240, 226)
                if x == cols[-1][0]:
                    ink = {"BOARDING": (120, 226, 130), "SNOW": (150, 206, 250)}.get(word, (244, 214, 120))
                if c != " ":
                    d.text((bx + cw / 2, y + ch / 2 + 1), c, font=font(46), fill=ink, anchor="mm")
                d.line((bx, y + ch / 2, bx + cw, y + ch / 2), fill=(12, 12, 14), width=2)             # the fold of each flap
    return im


STOPS = {"CITY": (560, 300), "RANCH": (370, 300), "TOWN": (250, 300), "WESTPORT": (90, 300), "SHOWGROUNDS": (370, 180), "MIRROR LAKE": (250, 120),
         "WINTER VILLAGE": (110, 120), "GULL HARBOR": (760, 180), "LIGHTHOUSE": (830, 110), "OLD MISSION": (250, 430), "DESERT": (110, 500),
         "RACETRACK": (560, 430), "ZOO": (660, 480), "BEACH": (820, 480)}
LINES = (((206, 52, 44), ("WESTPORT", "TOWN", "RANCH", "CITY")), ((32, 96, 176), ("WINTER VILLAGE", "MIRROR LAKE", "SHOWGROUNDS", "CITY")),
         ((36, 140, 84), ("DESERT", "OLD MISSION", "RACETRACK", "CITY")), ((236, 140, 34), ("CITY", "GULL HARBOR", "LIGHTHOUSE")),
         ((128, 72, 160), ("CITY", "RACETRACK", "ZOO", "BEACH")))


def route_map():
    s = 2
    im = Image.new("RGB", (900 * s, 600 * s), (246, 243, 232))
    d = ImageDraw.Draw(im)
    d.polygon([(690 * s, 0), (900 * s, 0), (900 * s, 70 * s), (770 * s, 50 * s)], fill=(186, 216, 230))
    d.polygon([(900 * s, 300 * s), (840 * s, 360 * s), (870 * s, 600 * s), (900 * s, 600 * s)], fill=(186, 216, 230))
    d.ellipse((210 * s, 44 * s, 292 * s, 84 * s), fill=(186, 216, 230))
    d.rectangle((0, 0, 900 * s, 62 * s), fill=(22, 74, 128))
    d.text((24 * s, 31 * s), "WHERE OUR BUSES GO", font=font(38 * s), fill=(255, 255, 255), anchor="lm")
    for k, (col, names) in enumerate(LINES):
        off = (0, 0, -5, 0, 5)[k]                                          # green and purple share a street
        pts = []
        for n in names:
            x, y = STOPS[n]
            if pts:                                                      # straight runs with one 45 degree bend
                px, py = pts[-1]
                run = min(abs(x - px), abs(y - py))
                pts.append((x - math.copysign(run, x - px), py) if abs(x - px) >= abs(y - py) else (px, y - math.copysign(run, y - py)))
            pts.append((x, y))
        q = [((x + off) * s, (y + off) * s) for x, y in pts]
        d.line(q, fill=col, width=9 * s, joint="curve")
    for n, (x, y) in STOPS.items():
        r = 15 if n == "CITY" else 9
        d.ellipse(((x - r) * s, (y - r) * s, (x + r) * s, (y + r) * s), fill=(255, 255, 255), outline=(24, 26, 30), width=4 * s)
        up = n in ("RACETRACK", "RANCH")
        d.text((x * s, (y + (-(r + 8) if up else r + 7)) * s), n, font=font((26 if n == "CITY" else 19) * s), fill=(24, 26, 30), anchor="mb" if up else "mt",
               stroke_width=4 * s, stroke_fill=(246, 243, 232))
    return im.resize((900, 600), Image.LANCZOS)


def timetable():
    im = Image.new("RGB", (460, 600), (248, 246, 238))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, 460, 74), fill=(178, 40, 36))
    d.text((230, 37), "TIMETABLE", font=font(46), fill=(255, 255, 255), anchor="mm")
    y = 92
    for num, to, times in (("12", "Westport", "8:15  11:15  2:15  5:15"), ("7", "Gull Harbor", "8:40  12:40  4:40"), ("31", "Old Mission", "9:05  1:05  5:05"),
                           ("4", "Winter Village", "9:30  3:30"), ("22", "Showgrounds", "9:50  1:50  5:50")):
        d.rounded_rectangle((22, y + 6, 92, y + 66), 8, fill=(22, 74, 128))
        d.text((57, y + 36), num, font=font(40), fill=(255, 255, 255), anchor="mm")
        d.text((110, y + 2), to, font=font(36), fill=(26, 28, 34))
        d.text((110, y + 46), times, font=font(28, False), fill=(70, 72, 80))
        d.line((22, y + 90, 438, y + 90), fill=(196, 192, 180), width=2)
        y += 100
    return im


def fronts():
    out = []
    for k, (title, face, big, paper, ink) in enumerate((("The Daily Rider", "MarcellusSC-Regular", "Gray mare wins the City Cup", (240, 234, 216), (30, 28, 28)),
                                                        ("SADDLE", "Limelight-Regular", "Ten trails for fall", (170, 44, 40), (250, 236, 206)),
                                                        ("Harbor News", "YesevaOne-Regular", "Seals return to the bay", (238, 236, 226), (24, 36, 60)),
                                                        ("GALLOP", "Shrikhand-Regular", "Meet the foals", (32, 98, 120), (252, 240, 200)))):
        im = Image.new("RGB", (320, 280), paper)
        d = ImageDraw.Draw(im)
        size = 60
        while deco(size, face).getlength(title) > 290:
            size -= 2
        d.text((160, 40), title, font=deco(size, face), fill=ink, anchor="mm")
        d.line((14, 74, 306, 74), fill=ink, width=3)
        d.text((160, 94), big, font=font(23), fill=ink, anchor="mm")
        sky, land = ((186, 206, 214), (120, 140, 90)) if k % 2 == 0 else ((250, 206, 130), (96, 60, 60))
        d.rectangle((16, 114, 200, 262), fill=sky)
        d.polygon([(16, 220), (70, 170), (120, 214), (160, 184), (200, 226), (200, 262), (16, 262)], fill=land)
        d.ellipse((140, 126, 172, 158), fill=(255, 246, 210))
        for q in range(9):
            d.line((212, 122 + q * 16, 300 - 22 * (q % 3 == 2), 122 + q * 16), fill=ink, width=4)
        out.append(im)
    return out


def rays(im, cx, cy, a, b, n=26):
    d = ImageDraw.Draw(im)
    for k in range(n):
        t0, t1 = 2 * math.pi * k / n, 2 * math.pi * (k + 0.5) / n
        d.polygon([(cx, cy), (cx + 5000 * math.cos(t0), cy + 5000 * math.sin(t0)), (cx + 5000 * math.cos(t1), cy + 5000 * math.sin(t1))], fill=a)
    return d


def ridge(d, w, h, base, amp, seed, col, step=80, sharp=False):
    r = np.random.default_rng(seed)
    n = w // step + 3
    y = base - amp * r.random(n)
    xs = np.arange(n) * step
    if sharp:
        pts = list(zip(xs, y))
    else:
        x = np.arange(0, w + 8, 8)
        k = np.convolve(np.interp(x, xs, y), np.hanning(41) / np.hanning(41).sum(), mode="same")
        k[:24], k[-24:] = k[24], k[-25]
        pts = list(zip(x, k))
    d.polygon(pts + [(w + 200, h), (0, h)], fill=col)
    return pts


def coach(d, x, y, s, body, dark):
    """A streamlined coach seen from the side, its wheels on y, facing right."""
    R = lambda a, b, c, e, r, f: d.rounded_rectangle((x + a * s, y + b * s, x + c * s, y + e * s), r * s, fill=f)
    R(0, -92, 330, -14, 26, body)
    R(8, -88, 322, -76, 6, (246, 236, 208))
    R(0, -42, 330, -34, 0, (246, 236, 208))
    for k in range(6):
        R(18 + k * 44, -72, 54 + k * 44, -48, 5, (150, 196, 206))
    R(286, -72, 322, -46, 8, (176, 214, 220))
    R(318, -34, 330, -24, 4, (255, 226, 140))
    for cx in (62, 262):
        d.pieslice((x + (cx - 24) * s, y - 40 * s, x + (cx + 24) * s, y + 8 * s), 180, 360, fill=dark)
        d.ellipse((x + (cx - 17) * s, y - 32 * s, x + (cx + 17) * s, y + 2 * s), fill=(28, 26, 30))
        d.ellipse((x + (cx - 7) * s, y - 22 * s, x + (cx + 7) * s, y - 8 * s), fill=(214, 206, 190))


def tree(d, x, y, h, col):
    for k in range(3):
        t = y - h * (0.25 + 0.25 * k)
        w = h * (0.3 - 0.075 * k)
        d.polygon([(x - w, t), (x + w, t), (x, t - h * 0.42)], fill=col)
    d.rectangle((x - h * 0.03, y - h * 0.26, x + h * 0.03, y), fill=(70, 44, 36))


def mural_city():
    w, h = 4096, 1366
    im = Image.new("RGB", (w, h), (244, 190, 104))
    d = rays(im, 2450, 780, (250, 212, 138), None)
    d.ellipse((2450 - 230, 780 - 230, 2450 + 230, 780 + 230), fill=(255, 240, 190))
    ridge(d, w, h, 880, 330, 4, (206, 128, 92), 230, True)
    ridge(d, w, h, 940, 170, 5, (166, 92, 80), 150)
    r = np.random.default_rng(8)
    x = 1750                                                               # the city on the horizon
    while x < 3250:
        bw = int(r.integers(60, 120))
        bh = int(150 + 420 * math.exp(-((x - 2450) / 420) ** 2) * (0.6 + 0.5 * r.random()))
        lit = r.random() < 0.5
        d.rectangle((x, 1000 - bh, x + bw, 1010), fill=(66, 66, 98) if lit else (50, 50, 82))
        d.rectangle((x, 1000 - bh, x + bw * 0.3, 1010), fill=(104, 88, 112))
        if r.random() < 0.45:
            d.rectangle((x + bw * 0.25, 1000 - bh - 46, x + bw * 0.75, 1000 - bh), fill=(66, 66, 98))
            d.rectangle((x + bw * 0.47, 1000 - bh - 130, x + bw * 0.53, 1000 - bh - 46), fill=(66, 66, 98))
        for a in range(int(bw // 20) - 1):
            for b in range(int(bh // 30) - 1):
                if r.random() < 0.55:
                    d.rectangle((x + 14 + a * 20, 1016 - bh + b * 30, x + 22 + a * 20, 1030 - bh + b * 30), fill=(252, 214, 128))
        x += bw + int(r.integers(2, 14))
    ridge(d, w, h, 1040, 60, 9, (126, 138, 72), 260)
    ridge(d, w, h, 1130, 70, 10, (88, 112, 62), 300)
    for k in range(26):                                                    # plowed rows and orchards
        tx = 90 + k * 66 + (0 if k < 13 else 1550)
        tree(d, tx, 1130 + 18 * math.sin(k), 150 + 60 * (k % 3), (44, 78, 62))
    d.polygon([(0, 1190), (w, 1160), (w, 1290), (0, 1320)], fill=(92, 84, 92))                      # the road
    for k in range(24):
        a = k * 180
        d.polygon([(a, 1256 - a * 0.0073), (a + 90, 1255 - a * 0.0073), (a + 90, 1266 - a * 0.0073), (a, 1267 - a * 0.0073)], fill=(246, 220, 150))
    coach(d, 1250, 1262, 2.4, (172, 44, 40), (90, 20, 22))
    coach(d, 3050, 1218, 1.5, (30, 92, 128), (14, 44, 66))
    d.polygon([(0, 1320), (w, 1290), (w, h), (0, h)], fill=(58, 84, 52))
    return im


def mural_coast():
    w, h = 4096, 1366
    im = Image.new("RGB", (w, h), (150, 202, 208))
    d = rays(im, 900, 700, (176, 216, 216), None)
    d.ellipse((900 - 170, 700 - 170, 900 + 170, 700 + 170), fill=(255, 244, 208))
    for cx, cy, s in ((1700, 300, 1.2), (2500, 220, 0.9), (420, 240, 0.8), (3650, 330, 1.0)):              # flat-bottomed clouds
        for dx, dy, r in ((-150, 0, 70), (-60, -50, 100), (60, -30, 90), (160, 0, 60)):
            a = math.asin(min(1, max(-1, (14 - dy) / r)))                         # the part of each puff above the flat base
            d.chord((cx + (dx - r) * s, cy + (dy - r) * s, cx + (dx + r) * s, cy + (dy + r) * s), 180 - math.degrees(a), 360 + math.degrees(a), fill=(248, 240, 222))
    ridge(d, w, h, 800, 260, 21, (112, 150, 168), 260, True)
    d.rectangle((0, 780, w, h), fill=(40, 110, 134))
    for k in range(60):
        r = np.random.default_rng(k)
        x, y = r.integers(0, 2700), r.integers(800, 1200)
        d.line((x, y, x + 60 + (y - 780) * 0.4, y), fill=(120, 182, 190), width=4)
    for x, y, s in ((560, 900, 1.0), (1350, 860, 0.7), (1800, 980, 1.3)):                             # sailboats
        d.polygon([(x - 70 * s, y), (x + 80 * s, y), (x + 50 * s, y + 26 * s), (x - 50 * s, y + 26 * s)], fill=(150, 52, 40))
        d.polygon([(x + 4 * s, y - 8 * s), (x + 4 * s, y - 190 * s), (x + 76 * s, y - 8 * s)], fill=(250, 242, 220))
        d.polygon([(x - 6 * s, y - 8 * s), (x - 6 * s, y - 160 * s), (x - 62 * s, y - 8 * s)], fill=(236, 206, 146))
    d.polygon([(2300, h), (2420, 1080), (2700, 960), (2900, 760), (3300, 700), (w, 640), (w, h)], fill=(176, 116, 84))        # the headland
    d.polygon([(2900, 760), (3300, 700), (w, 640), (w, 760), (3300, 800), (2960, 850), (2700, 1010), (2420, 1130), (2420, 1080), (2700, 960)], fill=(112, 134, 70))
    x, y = 3060, 750                                                        # the lighthouse
    d.polygon([(x - 62, y), (x + 62, y), (x + 40, y - 400), (x - 40, y - 400)], fill=(250, 244, 228))
    for k in (0, 2):
        a, b = 62 - 5.5 * (k + 1), 62 - 5.5 * (k + 2)
        d.polygon([(x - a, y - 100 * (k + 1)), (x + a, y - 100 * (k + 1)), (x + b, y - 100 * (k + 2)), (x - b, y - 100 * (k + 2))], fill=(186, 52, 42))
    d.rectangle((x - 58, y - 416, x + 58, y - 398), fill=(60, 46, 50))
    d.rectangle((x - 30, y - 480, x + 30, y - 416), fill=(255, 226, 140))
    d.pieslice((x - 44, y - 524, x + 44, y - 436), 180, 360, fill=(60, 46, 50))
    d.polygon([(2300, h), (2560, 1180), (3100, 1010), (w, 960), (w, 1090), (3200, 1140), (2760, 1290), (2700, h)], fill=(96, 88, 94))        # the coast road
    for k in range(8):
        a = 3180 + k * 120
        d.line((a, 1073 - k * 6, a + 60, 1070 - k * 6), fill=(246, 220, 150), width=8)
    coach(d, 3300, 1052, 1.9, (28, 104, 96), (12, 52, 48))
    d.polygon([(2700, h), (2760, 1290), (3200, 1140), (w, 1090), (w, h)], fill=(74, 100, 58))
    for k in range(12):
        tree(d, 3000 + k * 95, 1310 + 24 * (k % 2), 190 + 50 * (k % 3), (36, 72, 60))
    d.polygon([(0, h), (0, 1180), (700, 1230), (1500, 1290), (2100, h)], fill=(236, 206, 150))                 # the beach
    for k in range(5):
        x = 160 + k * 230
        d.pieslice((x - 70, 1200 + k * 10, x + 70, 1340 + k * 10), 180, 360, fill=((186, 52, 42), (250, 244, 228), (28, 104, 96))[k % 3])
        d.line((x, 1200 + k * 10, x, 1350 + k * 10), fill=(90, 60, 46), width=6)
    return im


def paint(im, seed):
    """Reduce, then dry-brush grain and faint plaster cracks of tone, so it reads as paint on a wall."""
    im = im.resize((2048, 683), Image.LANCZOS)
    r = np.random.default_rng(seed)
    a = np.asarray(im, np.float32)
    fine = r.random((683, 2048))
    streak = np.asarray(Image.fromarray((r.random((683, 128)) * 255).astype(np.uint8)).resize((2048, 683), Image.BICUBIC), np.float32) / 255
    wide = np.asarray(Image.fromarray((r.random((9, 26)) * 255).astype(np.uint8)).resize((2048, 683), Image.BICUBIC), np.float32) / 255
    a *= (0.93 + 0.05 * fine + 0.07 * streak + 0.06 * wide)[..., None]
    return Image.fromarray(np.clip(a * 0.95 + np.float32(CREAM) * 0.03, 0, 255).astype(np.uint8))


def main():
    im = Image.new("RGB", (2048, 1088), (40, 42, 48))
    im.paste(departures(), (0, 0))
    im.paste(route_map(), (0, 474))
    im.paste(timetable(), (914, 474))
    for k, f in enumerate(fronts()):
        im.paste(f, (1388 + (k % 2) * 330, 474 + (k // 2) * 292))
    im.save(os.path.join(OUT, "town_transit_diff.jpg"), quality=92)
    both = Image.new("RGB", (2048, 1366))
    both.paste(paint(mural_city(), 1), (0, 0))
    both.paste(paint(mural_coast(), 2), (0, 683))
    both.save(os.path.join(OUT, "town_mural_diff.jpg"), quality=90)


if __name__ == "__main__":
    main()
