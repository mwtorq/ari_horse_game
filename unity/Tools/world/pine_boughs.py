"""The everyday look's pine boughs (B1984, build 3765, Pine Hollow Cave: a bough near the eye was one flat dark shape with
a torn edge, like cut paper). The old picture's side twigs lay so close that from a few yards off they ran together. Here
each bough is a brown stem with separate side twigs that droop a little, short needles on each, new growth lighter at the
tips and shade toward the stem. Brightness and layout (2 x 2 tiles, foot at the bottom middle) are the old picture's, so the
trees' models, the far copies and the seasons fit as before. Writes Assets/World/Art/Textures/world_needle_atlas.png.
Run from unity/: python3 -I Tools/world/pine_boughs.py    (build_world_art.py calls it too)
"""
import math, os, random, sys
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

OUT = sys.argv[1] if len(sys.argv) > 1 else "Assets/World/Art/Textures/world_needle_atlas.png"
S, T, K = 1024, 512, 3
MEAN = np.array([35.0, 57.0, 35.0])               # close to the old needles' mean, a little grayer: in the game the crowns drew emerald
deep, mid, tip_ = np.array([17, 34, 22.0]), np.array([36, 66, 36.0]), np.array([84, 116, 58.0])

atlas = np.zeros((S, S, 4), np.float32)
for tile in range(4):
    r = random.Random(40 + tile)
    im = Image.new("RGBA", (T * K, T * K), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    t = T * K
    foot, top = (t * 0.5, t * 0.975), (t * r.uniform(0.46, 0.54), t * 0.05)
    bow = t * r.uniform(-0.03, 0.03)

    def stem(f):
        return (foot[0] + (top[0] - foot[0]) * f + bow * math.sin(math.pi * f), foot[1] + (top[1] - foot[1]) * f)

    # Build 3770, the Dark Forest: nine even pairs of side twigs with needles 7 cm long read as giant ferns. Now the side twigs
    # leave the stem at uneven places and angles, carry shoots of their own all the way out, and hang a little, and a needle is
    # about 2.5 cm of the real bough (a card is some 1.6 m across).
    twigs = [([stem(i / 30) for i in range(31)], 1.0, 0.0)]

    def grow(p, ang, L, w, f, sag):
        """a twig from p toward ang (0 is up the picture, clockwise) that hangs by sag toward its end"""
        pts, a = [p], ang
        bend = r.uniform(-0.25, 0.25)
        for i in range(14):
            a += (bend + sag * (1 if math.sin(a) > 0 else -1)) / 14
            pts.append((pts[-1][0] + math.sin(a) * L / 14, pts[-1][1] - math.cos(a) * L / 14))
        twigs.append((pts, w, f))
        return pts

    for side in (-1, 1):
        f = 0.07 + r.uniform(0, 0.05)
        while f < 0.95:
            L = t * (0.42 * (1 - f) ** 0.8 + 0.035) * (r.uniform(0.45, 0.7) if r.random() < 0.25 else r.uniform(0.8, 1.1))
            a0 = side * math.radians(r.uniform(38, 72))
            pts = grow(stem(f), a0, L, 0.72, f, r.uniform(-0.15, 0.45))
            s0 = r.uniform(0.16, 0.26)
            while s0 < 0.95 and L > t * 0.09:                            # shoots on both sides, shorter toward the end
                q = pts[int(14 * s0)]
                for s2 in (-1, 1):
                    if r.random() < 0.88:
                        l2 = L * (0.34 * (1 - s0) + 0.07) * r.uniform(0.7, 1.25)
                        sub = grow(q, a0 + s2 * math.radians(r.uniform(32, 62)), l2, 0.5, f, 0.2)
                        if l2 > t * 0.075:
                            for s3 in (0.4, 0.7):
                                grow(sub[int(14 * s3)], a0 + s2 * math.radians(45) + r.choice((-1, 1)) * math.radians(40), l2 * 0.4, 0.4, f, 0.1)
                s0 += t * r.uniform(0.032, 0.05) / L
            f += r.uniform(0.045, 0.095)
    for pts, w, _ in twigs:
        d.line(pts, fill=(66, 48, 32, 255), width=int(5 * w * w * K / 3 * 1.3) + 1)
    for pts, w, f in sorted(twigs, key=lambda q: q[1]):
        seg = [math.dist(a, b) for a, b in zip(pts, pts[1:])]
        total = sum(seg)
        m = int(total / (1.7 * K))
        own = r.uniform(0.66, 1.3)                                      # one twig in its neighbor's shade, the next in the light
        for i in range(m):
            s = (i + r.random()) / m
            want, j = s * total, 0
            while j < len(seg) - 1 and want > seg[j]:
                want -= seg[j]; j += 1
            g = want / max(seg[j], 1e-6)
            a, b = pts[j], pts[j + 1]
            c = (a[0] + (b[0] - a[0]) * g, a[1] + (b[1] - a[1]) * g)
            ang = math.atan2(b[1] - a[1], b[0] - a[0])
            for side in (-1, 1):
                an = ang + side * math.radians(r.uniform(28, 56))
                L = t * 0.0185 * (0.8 + 0.2 * w) * (1 - 0.3 * s) * r.uniform(0.7, 1.2)
                lit = min(1.0, max(0.0, 0.15 + 0.75 * s * (1 - w * 0.25) + r.uniform(-0.2, 0.2)))
                col = deep + (mid - deep) * min(1, lit * 2) + (tip_ - mid) * max(0, lit * 2 - 1)
                e = (c[0] + math.cos(an) * L, c[1] + math.sin(an) * L)
                d.line([c, e], fill=(*[int(v * own) for v in col], 255), width=K + 1)
        if total > t * 0.1:                                             # a bud at the end
            an = math.atan2(pts[-1][1] - pts[-2][1], pts[-1][0] - pts[-2][0])
            for q in range(7):
                a2 = an + math.radians(r.uniform(-34, 34))
                L = t * 0.015 * r.uniform(0.7, 1.1)
                d.line([pts[-1], (pts[-1][0] + math.cos(a2) * L, pts[-1][1] + math.sin(a2) * L)], fill=(*[int(v) for v in tip_], 255), width=K + 2)
    a = np.asarray(im).astype(np.float32)
    al = a[..., 3:] / 255
    pre = np.concatenate([a[..., :3] * al, al], -1).reshape(T, K, T, K, 4).mean((1, 3))
    oy, ox = (tile // 2) * T, (tile % 2) * T
    atlas[oy:oy + T, ox:ox + T] = pre
al = atlas[..., 3:]
rgb = atlas[..., :3] / np.maximum(al, 1e-4)
on = al[..., 0] > 0.5
rgb = np.where(al > 0.02, rgb, 0)
rgb *= MEAN / rgb[on].mean(0)
far = np.stack([ndimage.gaussian_filter(rgb[..., k] * al[..., 0], 6) for k in range(3)], -1) / np.maximum(ndimage.gaussian_filter(al[..., 0], 6), 1e-3)[..., None]
rgb = np.where(al > 0.3, rgb, np.where(far > 0, far, MEAN))           # the color under clear pixels: no dark or white rim in small copies
Image.fromarray(np.concatenate([rgb, al * 255], -1).clip(0, 255).round().astype(np.uint8), "RGBA").save(OUT, optimize=True)
print("pine boughs: cover %.2f, mean %s" % (on.mean(), np.round(rgb[on].mean(0))))
