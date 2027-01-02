"""Willow twigs for the bushes along the water (B1984): willow_twig_atlas.png, four hanging twigs side by side, cut out.

Each twig runs from the top of its quarter to the bottom, with narrow leaves in pairs along it, lit a little differently
leaf by leaf, each with a pale midrib and a paler underside showing here and there. Own work, drawn here at four times
the size. Run from unity/: python -I Tools/world/make_willow_tex.py
"""
import math, random
import numpy as np
from PIL import Image, ImageDraw

S, N, K = 512, 4, 4                                                       # picture size, twigs, drawn K times larger
rnd = random.Random(1986)
im = Image.new("RGBA", (S * K, S * K), (0, 0, 0, 0))
d = ImageDraw.Draw(im)
W = S * K / N


def leaf(x, y, a, ln, wd, c):
    """A narrow leaf from (x, y) in the direction a, widest a third of the way out and drawn to a point, bent a little."""
    bend, up, lo, mid = rnd.uniform(-0.35, 0.35), [], [], []
    for k in range(13):
        t = k / 12
        b = a + bend * t
        px, py = x + math.cos(b) * ln * t, y + math.sin(b) * ln * t
        w = wd * math.sin(math.pi * min(1.0, t ** 0.72)) * 0.5
        up.append((px - math.sin(b) * w, py + math.cos(b) * w)); lo.append((px + math.sin(b) * w, py - math.cos(b) * w)); mid.append((px, py))
    shade = tuple(int(v * 0.86) for v in c[:3]) + (255,)
    d.polygon(up + lo[::-1], fill=c)
    d.polygon(up + mid[::-1], fill=shade)                                 # one half in a little shade, so the fold shows
    d.line(mid[:-2], fill=tuple(min(255, int(v * 1.22 + 10)) for v in c[:3]) + (255,), width=max(2, int(wd * 0.09)))


for q in range(N):
    cx = W * (q + 0.5)
    sway = rnd.uniform(-0.05, 0.05) * W
    stem = [(cx + sway * math.sin(t * 2.6 + q), t * S * K * 0.93 + 4) for t in [k / 40 for k in range(41)]]
    n = 32
    for back in (True, False):                                            # the far leaves first, then the twig, then the near ones
        for k in range(n):
            t = 0.02 + 0.95 * (k + rnd.uniform(-0.3, 0.3)) / (n - 1)
            x, y = stem[max(0, min(40, int(t * 40)))]
            for side in (-1, 1):
                if (rnd.random() < 0.5) != back:
                    continue
                a = math.pi / 2 - side * rnd.uniform(0.35, 1.05) * (1 - 0.35 * t)
                ln = W * rnd.uniform(0.40, 0.56) * (0.72 + 0.5 * math.sin(math.pi * min(1, t + 0.15)))
                ln = min(ln, (W * 0.47) / max(0.25, abs(math.cos(a))), S * K - y - 6)
                if ln < W * 0.12:
                    continue
                tone = rnd.uniform(0.78, 1.12) * (0.82 if back else 1.0)
                base = (158, 170, 120) if rnd.random() < 0.16 else (116, 140, 66) if rnd.random() < 0.7 else (134, 152, 72)
                leaf(x, y, a, ln, W * rnd.uniform(0.066, 0.09), tuple(int(v * tone) for v in base) + (255,))
        if back:
            d.line(stem, fill=(112, 92, 52, 255), width=int(W * 0.022))
im = im.resize((S, S), Image.LANCZOS)
a = np.asarray(im).astype(np.float32)
rgb, al = a[..., :3], a[..., 3:]
on = al > 128
fill, seen = rgb * on, on.astype(np.float32)
for _ in range(40):                                                       # leaf color runs on under the cut, so no dark rim shows from afar
    f, w = np.zeros_like(fill), np.zeros_like(seen)
    for dx, dy in ((0, 1), (0, -1), (1, 0), (-1, 0)):
        f += np.roll(fill * seen, (dy, dx), (0, 1)); w += np.roll(seen, (dy, dx), (0, 1))
    fill = np.where(seen > 0, fill, f / np.maximum(w, 1e-3))
    seen = np.where((seen > 0) | (w > 0), 1.0, 0.0)
fill = np.where(seen > 0, fill, rgb[on[..., 0]].mean(0))
out = np.concatenate([np.where(on, rgb, fill), np.clip(al, 0, 255)], -1)
Image.fromarray(np.clip(out, 0, 255).astype(np.uint8), "RGBA").save("Assets/World/Art/Textures/Town/willow_twig_atlas.png", optimize=True)
print("RESULT cover", float((al > 115).mean().round(3)), "mean", rgb[al[..., 0] > 128].mean(0).round())
