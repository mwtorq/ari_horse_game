"""The Observatory's star floor, night panorama, moon and star charts (B1709), all original:
Assets/World/Art/Textures/Town/town_sky_diff.jpg   2048 x 2048
  0, 0        1024 x 1024  the round star map laid into the entrance hall's floor
  1024, 0     460 x 460    the full moon (a round picture)
  1500, 0     540 x 460    a spiral galaxy
  1024, 480   1024 x 220   the moon's phases
  1024, 712   1024 x 300   comet, ringed planet and nebula, three pictures of 336 x 300
  0, 1024     2048 x 560   the night all round: hills, trees, horses and the Milky Way, for the planetarium's walls (its ends meet)
  0, 1592     3 x 680 x 452  star charts: the Winged Horse, the Hunter and the Big Dipper

Run: python3 -I unity/Tools/world/make_observatory.py   (needs numpy and pillow; deterministic)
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
GOLD, NAVY = (226, 188, 104), (18, 30, 66)
# stars (x right, y up, size 1 to 3) and the lines between them, drawn from the real shapes
SHAPES = {
    "PEGASUS": ([(0.2, 0.2, 3), (0.2, -0.32, 2.6), (-0.34, -0.3, 2.8), (-0.32, 0.24, 2.8), (-0.52, 0.5, 1.6), (-0.72, 0.62, 1.8), (-0.55, -0.42, 1.6), (-0.78, -0.3, 1.6), (-0.98, -0.12, 2.6), (0.5, 0.36, 2.4), (0.78, 0.6, 2.4)],
                [(0, 1), (1, 2), (2, 3), (3, 0), (3, 4), (4, 5), (2, 6), (6, 7), (7, 8), (0, 9), (9, 10)]),
    "ORION": ([(-0.32, 0.6, 3), (0.3, 0.54, 2.6), (-0.1, 0.02, 2.4), (0.0, 0.06, 2.4), (0.1, 0.1, 2.4), (-0.26, -0.6, 2.4), (0.36, -0.54, 3), (-0.02, 0.84, 1.8), (0.0, -0.24, 1.6), (0.68, 0.66, 1.6), (0.74, 0.42, 1.6), (0.7, 0.16, 1.6), (-0.5, 0.92, 1.6), (-0.4, 1.0, 1.4)],
              [(0, 7), (7, 1), (0, 2), (1, 4), (2, 3), (3, 4), (2, 5), (4, 6), (5, 6), (3, 8), (1, 10), (9, 10), (10, 11), (0, 12), (12, 13)]),
    "THE BIG DIPPER": ([(0.62, 0.34, 2.8), (0.6, -0.04, 2.6), (0.2, -0.14, 2.4), (0.1, 0.18, 2.0), (-0.22, 0.24, 2.6), (-0.5, 0.28, 2.6), (-0.86, 0.08, 2.6)], [(0, 1), (1, 2), (2, 3), (3, 0), (3, 4), (4, 5), (5, 6)]),
    "CASSIOPEIA": ([(-0.8, 0.3, 2.2), (-0.36, -0.2, 2.4), (0.0, 0.2, 2.6), (0.4, -0.26, 2.6), (0.8, 0.24, 2.4)], [(0, 1), (1, 2), (2, 3), (3, 4)]),
    "LEO": ([(0.6, -0.3, 3), (0.56, 0.02, 2), (0.36, 0.22, 2.4), (0.46, 0.5, 1.8), (0.7, 0.58, 1.8), (-0.4, 0.1, 2.2), (-0.84, -0.1, 2.6), (-0.36, -0.2, 2)], [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6), (6, 7), (7, 0)]),
    "CYGNUS": ([(-0.7, 0.5, 3), (-0.24, 0.16, 2.4), (0.24, -0.2, 1.8), (0.74, -0.6, 2.4), (-0.56, -0.42, 2.2), (0.2, 0.62, 2.2)], [(0, 1), (1, 2), (2, 3), (4, 1), (1, 5)]),
    "SCORPIUS": ([(0.7, 0.6, 2.2), (0.76, 0.34, 2.2), (0.68, 0.1, 2.0), (0.34, 0.2, 3), (0.12, 0.0, 2), (-0.02, -0.4, 2), (-0.1, -0.7, 2), (-0.5, -0.76, 2), (-0.76, -0.5, 2), (-0.6, -0.28, 2.4)],
                 [(0, 3), (1, 3), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 8), (8, 9)]),
    "TAURUS": ([(-0.8, 0.6, 2.4), (-0.7, 0.16, 2), (0.0, -0.06, 3), (0.14, -0.2, 1.8), (0.22, 0.0, 1.8), (0.5, -0.3, 1.8), (0.84, -0.5, 1.6)], [(0, 2), (1, 3), (2, 3), (3, 4), (4, 2), (3, 5), (5, 6)])}


def star(d, x, y, r, col=(255, 248, 224)):
    d.polygon([(x + (r if q % 2 == 0 else r * 0.38) * math.sin(math.pi * q / 4), y - (r if q % 2 == 0 else r * 0.38) * math.cos(math.pi * q / 4)) for q in range(8)], fill=col)


def shape(d, name, cx, cy, s, line, k=1.0, turn=0.0):
    pts, lines = SHAPES[name]
    c, n = math.cos(turn), math.sin(turn)
    P = [(cx + (x * c - y * n) * s, cy - (x * n + y * c) * s) for x, y, _ in pts]
    for a, b in lines:
        d.line((P[a], P[b]), fill=line, width=max(2, int(2.4 * k)))
    for (x, y), (_, _, m) in zip(P, pts):
        star(d, x, y, (2.6 + 3.2 * m) * k)


def floor():
    n = 2048
    im = Image.fromarray(np.clip(np.array(NAVY, np.float32) + C.noise(n, n, 21, 9)[..., None] * 6 + C.noise(n, n, 22, 60)[..., None] * 4, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    c = n / 2
    ring = lambda r, w, col: d.ellipse((c - r, c - r, c + r, c + r), outline=col, width=w)
    ring(1022, 128, (232, 222, 198))                                            # a pale stone rim with the months in it
    for r, w in ((1022, 12), (898, 12), (872, 4), (640, 4), (392, 8)):
        ring(r, w, GOLD)
    for q in range(144):
        a = 2 * math.pi * q / 144
        r0 = 872 - (30 if q % 12 == 0 else 14)
        d.line((c + 872 * math.cos(a), c + 872 * math.sin(a), c + r0 * math.cos(a), c + r0 * math.sin(a)), fill=GOLD, width=4)
    for q in range(12):
        a = 2 * math.pi * q / 12
        d.line((c + 392 * math.cos(a), c + 392 * math.sin(a), c + 872 * math.cos(a), c + 872 * math.sin(a)), fill=(70, 84, 124), width=3)
        t = Image.new("L", (420, 110), 0)
        ImageDraw.Draw(t).text((210, 55), ("JANUARY", "FEBRUARY", "MARCH", "APRIL", "MAY", "JUNE", "JULY", "AUGUST", "SEPTEMBER", "OCTOBER", "NOVEMBER", "DECEMBER")[q], font=T.font(66), fill=255, anchor="mm")
        a += math.pi / 12
        t = t.rotate(-math.degrees(a) - 90 + (180 if math.sin(a) > 0 else 0), expand=True, resample=Image.BICUBIC)
        im.paste(NAVY, (int(c + 958 * math.cos(a) - t.width / 2), int(c + 958 * math.sin(a) - t.height / 2)), t)
    d = ImageDraw.Draw(im)
    rng = np.random.default_rng(4)
    for _ in range(420):
        a, r = rng.random() * 2 * math.pi, 400 + 460 * math.sqrt(rng.random())
        s = 2 + 3 * rng.random()
        d.ellipse((c + r * math.cos(a) - s, c + r * math.sin(a) - s, c + r * math.cos(a) + s, c + r * math.sin(a) + s), fill=(206, 208, 214))
    for q, name in enumerate(SHAPES):
        a = 2 * math.pi * (q + 0.5) / 8
        shape(d, name, c + 640 * math.cos(a), c + 640 * math.sin(a), 176, GOLD, 2.4, -a - math.pi / 2)
    for q in range(16):                                                         # a compass star round the drum
        a, b = math.pi * q / 8, math.pi / 16
        r = 384 if q % 2 == 0 else 300
        d.polygon([(c + r * math.cos(a), c + r * math.sin(a)), (c + 150 * math.cos(a + b), c + 150 * math.sin(a + b)), (c, c)], fill=GOLD)
        d.polygon([(c + r * math.cos(a), c + r * math.sin(a)), (c + 150 * math.cos(a - b), c + 150 * math.sin(a - b)), (c, c)], fill=(168, 122, 62))
    return im.resize((1024, 1024), Image.LANCZOS)


def sky(w, h, seed, tilt=0.0, wrap=False):
    """A night sky from violet-blue to a paler horizon, with the Milky Way and stars."""
    x, y = np.meshgrid(np.linspace(0, 1, w, dtype=np.float32), np.linspace(0, 1, h, dtype=np.float32))
    a, b = C.noise(w, h, seed, 6), C.noise(w, h, seed + 1, 18)
    if wrap:                                                                    # both ends of the picture meet
        f = np.clip((x - 0.82) / 0.18, 0, 1)
        a, b = (q * (1 - f) + np.roll(q, w, 1)[:, ::-1] * 0 * f + q[:, :1] * f for q in (a, b))
    img = C.ramp(y, ((0, (10, 16, 46)), (0.6, (28, 46, 98)), (1, (84, 104, 148))))
    mid = 0.36 + (0.2 * np.sin(2 * math.pi * x) if wrap else tilt * (x - 0.5)) + 0.05 * a
    band = np.exp(-((y - mid) / 0.17) ** 2) * (0.62 + 0.38 * b)
    img = img + band[..., None] * np.array((92, 78, 116), np.float32) - (np.exp(-((y - mid - 0.02 * b) / 0.035) ** 2) * np.clip(a + 0.4, 0, 1) * 34)[..., None]
    im = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    rng = np.random.default_rng(seed)
    for _ in range(int(w * h / 780)):
        px, py, s = rng.random() * w, rng.random() ** 1.2 * h, rng.random() ** 8
        r = 0.55 + 1.9 * s
        v = int(150 + 105 * rng.random())
        d.ellipse((px - r, py - r, px + r, py + r), fill=(v, v, min(255, v + 12)))
    return im


def panorama():
    w, h = 2048, 560
    im = sky(w, h, 31, wrap=True)
    d = ImageDraw.Draw(im)
    for q, (name, x, y, s) in enumerate((("PEGASUS", 220, 170, 96), ("CASSIOPEIA", 560, 96, 66), ("THE BIG DIPPER", 860, 190, 92), ("LEO", 1200, 150, 84), ("ORION", 1530, 210, 100), ("TAURUS", 1840, 130, 78))):
        shape(d, name, x, y, s, (124, 146, 196), 1.0)
        d.text((x, y + s * (0.95 if name != "CASSIOPEIA" else 0.7) + 16), name, font=T.font(19), fill=(170, 188, 226), anchor="mm")
    x = np.arange(0, w + 1, 8)
    th = 2 * math.pi * x / w                                                    # hills made of whole waves, so the ends meet
    for base, col, W in ((452, (40, 54, 92), ((2, 26, 0.3), (5, 14, 1.0), (11, 6, 2.0))), (486, (26, 38, 66), ((3, 18, 2.0), (7, 12, 0.4), (16, 4, 1.0))), (522, (14, 22, 38), ((2, 10, 1.1), (5, 9, 2.6), (13, 3, 0.2)))):
        yy = base - sum(a * np.sin(k * th + f) for k, a, f in W)
        d.polygon(list(zip(x.tolist(), yy.tolist())) + [(w, h), (0, h)], fill=col)
    ground = lambda px: 522 - sum(a * math.sin(k * 2 * math.pi * px / w + f) for k, a, f in ((2, 10, 1.1), (5, 9, 2.6), (13, 3, 0.2)))
    for k in range(46):
        px = 20 + k * 44 + 12 * math.sin(k * 2.2)
        if 560 < px < 720 or 1290 < px < 1480:
            continue
        T.tree(d, px, ground(px) + 10, 42 + 30 * abs(math.sin(k * 1.9)), (12, 20, 32))
    gx, gy = 640, ground(640) + 6                                               # an observatory on its hill, its slit lit
    d.rectangle((gx - 26, gy - 40, gx + 26, gy), fill=(16, 24, 40))
    d.pieslice((gx - 32, gy - 74, gx + 32, gy - 10), 180, 360, fill=(22, 32, 54))
    d.polygon([(gx + 4, gy - 72), (gx + 14, gy - 69), (gx + 20, gy - 44), (gx + 8, gy - 44)], fill=(255, 214, 130))
    d.rectangle((gx - 5, gy - 18, gx + 5, gy), fill=(255, 206, 120))
    for px, s, f in ((1330, 0.34, 1), (1384, 0.31, -1), (1430, 0.24, 1)):
        M.S.horse(d, px, ground(px) + 6, s, (10, 16, 28), f)
    return im


def ball(n, kind="moon", phase=None):
    """The moon as a lit ball on the night, whole or at a phase from 0 (new) to 1 (full) and on to 2 (new again)."""
    v = np.linspace(-1.06, 1.06, n, dtype=np.float32)
    x, y = np.meshgrid(v, v)
    q = np.sqrt(x * x + y * y)
    z = np.sqrt(np.clip(1 - q * q, 0, 1))
    lit = 0.72 + 0.34 * z
    if phase is not None:
        a = math.pi * phase
        lit = np.clip((x * math.sin(a) - z * math.cos(a)) * 5, 0.05, 1) * lit
    a = np.clip((1 - q) * n / 3, 0, 1)
    return C.globe(kind, n) * lit[..., None], a[..., None]


def moon_map():
    n = 460
    img, a = ball(n)
    dark = np.clip(C.noise(n, n, 77, 3) - 0.1, 0, 1)[..., None]                   # the great dark plains
    img = img * (1.12 - 0.5 * dark)
    return Image.fromarray(np.clip(img * a + np.array(NAVY, np.float32) * (1 - a), 0, 255).astype(np.uint8))


def phases():
    w, h = 1024, 220
    im = Image.new("RGB", (w, h), (16, 24, 52))
    d = ImageDraw.Draw(im)
    for q in range(8):
        n = 104
        img, a = ball(n, phase=q / 4)
        x = 12 + q * 126
        bg = np.array((16, 24, 52), np.float32)
        im.paste(Image.fromarray(np.clip(img * a + bg * (1 - a), 0, 255).astype(np.uint8)), (x, 62))
        d.text((x + 52, 192), ("NEW", "CRESCENT", "HALF", "GIBBOUS", "FULL", "GIBBOUS", "HALF", "CRESCENT")[q], font=T.font(20), fill=(214, 222, 240), anchor="mm")
    d.text((w / 2, 32), "THE MOON THROUGH THE MONTH", font=T.font(36), fill=GOLD, anchor="mm")
    return im


def galaxy():
    w, h = 540, 460
    x, y = np.meshgrid(np.linspace(-1.17, 1.17, w, dtype=np.float32), np.linspace(-1, 1, h, dtype=np.float32))
    u, v = x * 0.9 + y * 0.45, (-x * 0.45 + y * 0.9) * 1.7
    r = np.sqrt(u * u + v * v) + 1e-3
    arm = np.cos(2 * np.arctan2(v, u) - 7.5 * np.log(r + 0.08)) * 0.5 + 0.5
    b = C.noise(w, h, 91, 12)
    glow = np.exp(-r * 2.6) * (0.35 + 0.95 * arm ** 1.6 * (0.8 + 0.5 * b))
    img = np.array((8, 12, 32), np.float32) + glow[..., None] * np.array((150, 176, 255), np.float32) * 1.5 + np.exp(-(r / 0.17) ** 2)[..., None] * np.array((255, 226, 170), np.float32)
    im = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    rng = np.random.default_rng(8)
    for _ in range(260):
        px, py, s = rng.random() * w, rng.random() * h, 0.6 + 1.5 * rng.random() ** 5
        d.ellipse((px - s, py - s, px + s, py + s), fill=(236, 238, 250))
    return im


def trio():
    im = Image.new("RGB", (1024, 300), (8, 12, 30))
    a = sky(336, 300, 61, 0.5)                                                   # a comet over the hills
    g = Image.new("L", a.size, 0)
    gd = ImageDraw.Draw(g)
    for q in range(60):
        f = q / 60
        r = 9 + 30 * f
        gd.ellipse((92 + 200 * f - r, 190 - 140 * f - r, 92 + 200 * f + r, 190 - 140 * f + r), fill=int(210 * (1 - f) ** 1.6 + 6))
    a.paste(Image.new("RGB", a.size, (214, 232, 255)), (0, 0), g.filter(ImageFilter.GaussianBlur(7)))
    d = ImageDraw.Draw(a)
    d.ellipse((82, 180, 102, 200), fill=(255, 255, 250))
    M.T.ridge(d, 336, 300, 270, 40, 9, (10, 16, 28), 50)
    im.paste(a, (0, 0))
    s = Image.fromarray(np.asarray(C.space().crop((1180, 330, 1620, 670)).resize((388, 300), Image.LANCZOS))).crop((20, 0, 356, 300))      # the ringed planet
    im.paste(s, (344, 0))
    n1, n2 = C.noise(336, 300, 45, 5), C.noise(336, 300, 46, 10)                 # a nebula where stars are born
    x, y = np.meshgrid(np.linspace(-1, 1, 336), np.linspace(-1, 1, 300))
    f = np.exp(-(x * x + y * y) * 1.5)
    img = np.array((10, 10, 28), np.float32) + (f * np.clip(0.6 + n1, 0, 2))[..., None] * np.array((190, 70, 110), np.float32) + (f * f * np.clip(0.4 + n2, 0, 2))[..., None] * np.array((90, 150, 200), np.float32)
    b = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(b)
    rng = np.random.default_rng(18)
    for _ in range(120):
        px, py = rng.random() * 336, rng.random() * 300
        star(d, px, py, 1.2 + 5 * rng.random() ** 7, (255, 250, 240))
    im.paste(b, (688, 0))
    return im


def chart(name, title, seed):
    w, h = 680, 452
    im = Image.fromarray(np.clip(np.array((22, 36, 78), np.float32) + C.noise(w, h, seed, 7)[..., None] * 9, 0, 255).astype(np.uint8))
    d = ImageDraw.Draw(im)
    rng = np.random.default_rng(seed)
    for r in (120, 220, 320, 420):
        d.ellipse((340 - r, 640 - r * 1.5, 340 + r, 640 + r * 1.5), outline=(56, 76, 126), width=2)
    for q in range(-4, 5):
        d.line((340 + q * 26, 452, 340 + q * 120, 0), fill=(56, 76, 126), width=2)
    for _ in range(150):
        px, py, r = rng.random() * w, rng.random() * h, 1 + 1.4 * rng.random()
        d.ellipse((px - r, py - r, px + r, py + r), fill=(196, 206, 230))
    if name == "PEGASUS":                                                        # the horse the old sky-watchers saw, with a wing
        lay = Image.new("RGB", im.size, (22, 36, 78))
        ld = ImageDraw.Draw(lay)
        M.S.horse(ld, 330, 384, 1.75, (92, 116, 172), -1)
        for q in range(7):
            ld.polygon(M.curve([(330 - q * 4, 246), (400 + q * 16, 160 - q * 6 + q * q * 3), (470 + q * 14, 82 + q * 20), (410 + q * 10, 184 + q * 10), (352, 262)], 8), fill=(104 + q * 5, 130 + q * 5, 186 + q * 4))
        m = Image.eval(Image.fromarray((np.abs(np.asarray(lay, np.int16) - np.array((22, 36, 78))).sum(-1) > 6).astype(np.uint8) * 255), lambda v: int(v * 0.5))
        im.paste(lay, (0, 0), m)
        d = ImageDraw.Draw(im)
    shape(d, name, 340, 236, 178 if name != "THE BIG DIPPER" else 260, GOLD, 2.0)
    d.rectangle((6, 6, w - 7, h - 7), outline=GOLD, width=4)
    d.rounded_rectangle((150, h - 62, w - 150, h - 16), 12, fill=(16, 26, 58), outline=GOLD, width=3)
    d.text((w / 2, h - 38), title, font=T.font(31), fill=(255, 240, 206), anchor="mm")
    return im


def main():
    im = Image.new("RGB", (2048, 2048), NAVY)
    im.paste(floor(), (0, 0))
    im.paste(moon_map(), (1024, 0))
    im.paste(galaxy(), (1500, 0))
    im.paste(phases(), (1024, 480))
    im.paste(trio(), (1024, 712))
    im.paste(panorama(), (0, 1024))
    for k, (a, b) in enumerate((("PEGASUS", "THE WINGED HORSE"), ("ORION", "THE HUNTER"), ("THE BIG DIPPER", "THE BIG DIPPER"))):
        im.paste(chart(a, b, 400 + k), (k * 684, 1592))
    im.save(os.path.join(T.OUT, "town_sky_diff.jpg"), quality=91)


if __name__ == "__main__":
    main()
