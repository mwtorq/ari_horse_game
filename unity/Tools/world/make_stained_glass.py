"""Hillside Chapel's window glass (B1021, B2435): one whole window, 1 m wide and 3 m to its point: pale "cathedral glass"
diamonds in lead cames, a ruby and blue border, and three roundels (a vine leaf, a cross, a star). The glass is streaky and
each pane its own tone, brighter in the middle where the sky stands behind it.
Writes Assets/World/Art/Textures/Town/stained_glass.png. Run from unity/: python3 -I Tools/world/make_stained_glass.py"""
import math
import random
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

W, H, K = 512, 1536, 2
rng, nr = random.Random(1021), np.random.default_rng(1021)
im = Image.new("RGB", (W * K, H * K), (30, 28, 27))
d = ImageDraw.Draw(im)
pale = [(226, 206, 150), (212, 212, 176), (230, 196, 140), (196, 208, 196), (220, 214, 190)]
deep = [(206, 128, 34), (158, 44, 46), (48, 78, 148), (70, 122, 74)]
LEAD = (30, 28, 27)
w = W * K / 1.0                                                        # pixels to a meter
P = lambda x, z: (x * w, (3.0 - z) * w)                                # meters from the window's lower left corner
top = lambda x: 2.5 + 0.5 - abs(x - 0.5)                               # the pointed head


def tone(c, k=12):
    j = rng.randint(-k, k)
    return tuple(max(0, min(255, v + j + rng.randint(-5, 5))) for v in c)


S, B, L = 0.095, 0.085, 0.011                                          # half a diamond, the border's width, the lead's
for j in range(-1, 34):
    for i in range(-1, 8):
        cx, cz = 0.5 + (i - 3) * 2 * S * 0.72 + (S * 0.72 if j % 2 else 0), j * S
        c = tone(rng.choice(deep)) if rng.random() < 0.07 else tone(rng.choice(pale))
        d.polygon([P(cx, cz - S), P(cx + S * 0.72, cz), P(cx, cz + S), P(cx - S * 0.72, cz)], fill=c, outline=LEAD, width=int(L * w))
# border: short pieces, ruby and blue by turns with an amber corner now and then
edge = [(0.0, 0.0), (1.0, 0.0), (1.0, 2.5), (0.5, 3.0), (0.0, 2.5)]
inner = [(B, B), (1 - B, B), (1 - B, 2.5 - B * 0.41), (0.5, 3.0 - B * 1.414), (B, 2.5 - B * 0.41)]
for k in range(5):
    a, b, c_, e = edge[k], edge[(k + 1) % 5], inner[(k + 1) % 5], inner[k]
    n = max(3, round(math.dist(a, b) / 0.17))
    for q in range(n):
        t0, t1 = q / n, (q + 1) / n
        m = lambda p, r, t: (p[0] + (r[0] - p[0]) * t, p[1] + (r[1] - p[1]) * t)
        col = deep[0] if q in (0, n - 1) else deep[1 + (q % 2)]
        d.polygon([P(*m(a, b, t0)), P(*m(a, b, t1)), P(*m(e, c_, t1)), P(*m(e, c_, t0))], fill=tone(col), outline=LEAD, width=int(L * w))


def disc(x, z, r, c, lead=True):
    (x0, y0), (x1, y1) = P(x - r, z + r), P(x + r, z - r)
    d.ellipse([x0, y0, x1, y1], fill=c, outline=LEAD if lead else None, width=int(L * w))


for n, zc in enumerate((0.72, 1.55, 2.42)):                            # the roundels
    R = (0.24, 0.29, 0.2)[n]
    disc(0.5, zc, R, tone(deep[2]))
    for q in range(12):                                                # the ring's pieces
        a = q * math.pi / 6
        d.line([P(0.5 + R * math.cos(a), zc + R * math.sin(a)), P(0.5 + R * 0.76 * math.cos(a), zc + R * 0.76 * math.sin(a))], fill=LEAD, width=int(L * 0.8 * w))
    disc(0.5, zc, R * 0.76, tone((224, 190, 120)))
    if n == 1:                                                         # the cross
        for s in ((0.5 - 0.032, zc - 0.17, 0.5 + 0.032, zc + 0.17), (0.5 - 0.12, zc + 0.02, 0.5 + 0.12, zc + 0.084)):
            d.rectangle([*P(s[0], s[3]), *P(s[2], s[1])], fill=LEAD)
        for s in ((0.5 - 0.023, zc - 0.161, 0.5 + 0.023, zc + 0.161), (0.5 - 0.111, zc + 0.029, 0.5 + 0.111, zc + 0.075)):
            d.rectangle([*P(s[0], s[3]), *P(s[2], s[1])], fill=(150, 36, 40))
    else:
        pts = []
        for q in range(40):
            a = q * math.pi / 20 + math.pi / 2
            k = (0.55 + 0.45 * abs(math.cos(2.5 * (a - math.pi / 2))) ** 1.5) if n == 0 else (1.0 if q % 8 == 0 else 0.45 if q % 4 == 0 else None)
            if k:
                pts.append(P(0.5 + R * 0.62 * k * math.cos(a), zc + R * 0.62 * k * math.sin(a)))
        d.polygon(pts, fill=(74, 120, 66) if n == 0 else (232, 214, 160), outline=LEAD, width=int(L * 0.7 * w))
im = im.resize((W, H), Image.LANCZOS)
a = np.asarray(im).astype(np.float32)


def soft(h, w_, sx, sy):
    """Smooth noise about 0, its spots sx by sy pixels."""
    n = nr.standard_normal((max(2, h // sy + 2), max(2, w_ // sx + 2))).astype(np.float32)
    return np.asarray(Image.fromarray(n).resize((w_, h), Image.BICUBIC))


glass = (a.max(2) > 60)[..., None]
streak = 1 + 0.07 * soft(H, W, 24, 90) + 0.05 * soft(H, W, 7, 40) + 0.03 * soft(H, W, 3, 3)
yy, xx = np.mgrid[0:H, 0:W]
sky = 1.06 - 0.20 * np.abs(xx / W - 0.5) * 2 - 0.16 * (yy / H) ** 2       # dimmer low down, where trees and hills stand behind the glass
a = np.where(glass, a * (streak * sky)[..., None], a)
Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.5)).save("Assets/World/Art/Textures/Town/stained_glass.png")
print("stained_glass.png", W, H)
