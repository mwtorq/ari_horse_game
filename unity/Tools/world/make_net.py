"""Fishing net lying in a heap (B1984): town_net_diff.jpg, layer on layer of knotted twine, drawn here. Repeats in both directions.
python3 -I make_net.py <Assets/World/Art/Textures/Town>"""
import math, os, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

S = 1024
rng = np.random.default_rng(1984)
im = Image.new("RGB", (S, S), (34, 36, 32))
for layer in range(7):
    k = 0.42 + 0.58 * layer / 6
    tone = np.array([(96, 104, 84), (112, 104, 78), (84, 104, 98)][layer % 3]) * k * 1.7
    d = ImageDraw.Draw(im)
    n = int(rng.integers(13, 20))                                          # meshes across
    ph = rng.uniform(0, 6.28, 4)
    def bend(x, y):                                                        # the net's folds, whole waves so that it repeats
        u, v = x / S * 2 * math.pi, y / S * 2 * math.pi
        return (x + 46 * math.sin(v + ph[0]) + 22 * math.sin(2 * v + u + ph[1]), y + 46 * math.sin(u + ph[2]) + 20 * math.sin(3 * u - v + ph[3]))
    for s in (-1, 1):
        for a in range(-n, 2 * n):
            pts = [bend(a * S / n + s * t * S / 48, t * S / 48) for t in range(-6, 55)]
            for ox in (-S, 0, S):
                for oy in (-S, 0, S):
                    q = [(x + ox, y + oy) for x, y in pts]
                    d.line([(x + 2, y + 3) for x, y in q], fill=tuple(int(c) for c in tone * 0.3), width=5)
                    d.line(q, fill=tuple(int(c) for c in tone * rng.uniform(0.9, 1.1)), width=4)
    im = im.filter(ImageFilter.GaussianBlur(0.7))
a = np.asarray(im).astype(float) * rng.normal(1, 0.07, (S, S, 1))
Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS).save(os.path.join(sys.argv[1], "town_net_diff.jpg"), quality=88)
