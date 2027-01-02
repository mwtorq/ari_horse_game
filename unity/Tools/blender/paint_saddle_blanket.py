"""Paints the Western saddle blanket (B1984): a hand-woven wool blanket, its color and its weave.

    python3 Tools/blender/paint_saddle_blanket.py Assets/Ranch/Art/Textures

x runs along the horse (0.91 m, one repeat), y down the side (0.25 m a repeat). The weft runs down the sides over warp
cords 5 mm apart and covers them, as in a tapestry weave, so the cloth has ribs, every pick of yarn has its own dye and
the pattern steps by whole yarns. The pattern and colors are our own.
"""
import math, os, sys
import numpy as np
from PIL import Image, ImageFilter

TEX = sys.argv[1]
W, H, PICKS, CORDS = 1024, 512, 340, 48
rng = np.random.default_rng(1984)
C = {"rust": (116, 46, 32), "cream": (199, 181, 148), "coal": (43, 38, 37), "gold": (160, 114, 58), "sage": (82, 95, 80)}
half = [("coal", .03), ("cream", .012), ("rust", .06), ("cream", .012), ("coal", .022), ("Z", .085), ("coal", .022), ("gold", .03), ("cream", .012), ("sage", .05), ("cream", .012)]
half.append(("D", .5 - sum(w for _, w in half)))

# One cell for each pick of weft and warp cord: which yarn shows there.
yarn = np.zeros((CORDS, PICKS, 3))
pick = (np.arange(PICKS) + .5) / PICKS
v = (np.arange(CORDS) + .5) / CORDS
x0 = 0.0
for name, w in half:
    for side in (0, 1):
        u = pick if side == 0 else 1 - pick
        sel = np.where((u >= x0) & (u < x0 + w))[0]
        f = (u[sel] - x0) / w
        if name == "Z":
            tri = np.abs((v * 2) % 1 - .5) * 2
            on = np.abs(f[None] - (.2 + .6 * np.round(tri * 6)[:, None] / 6)) < .17
            yarn[:, sel] = np.where(on[..., None], C["rust"], C["cream"])
        elif name == "D":
            tri = np.abs((v * 3) % 1 - .5) * 2
            on = f[None] > 1 - np.round(tri * 8)[:, None] / 8 * .9
            yarn[:, sel] = np.where(on[..., None], C["cream"], C["rust"])
        else: yarn[:, sel] = C[name]
    x0 += w
# Hand-dyed wool: the tone wanders from yarn to yarn in slow bands, and a few yarns stand out.
slow = np.convolve(rng.normal(0, 1, PICKS + 40), np.ones(21) / 21 ** .5, "same")[20:-20]
tone = 1 + .05 * slow + .045 * rng.normal(0, 1, PICKS)
warm = .018 * np.convolve(rng.normal(0, 1, PICKS + 40), np.ones(13) / 13 ** .5, "same")[20:-20]
yarn = yarn * tone[None, :, None] * (1 + warm[None, :, None] * np.array([1, 0, -1.4]))

# To pixels: each cord's weft leans a little, as packed yarn does, and wanders by less than a yarn.
px, py = np.meshgrid((np.arange(W) + .5) / W * PICKS, (np.arange(H) + .5) / H * CORDS)
ci = np.floor(py).astype(int) % CORDS
fy = py - np.floor(py)
wander = .35 * np.sin(2 * math.pi * (py / CORDS * 3 + px / PICKS * 5)) + .25 * np.sin(2 * math.pi * (py / CORDS * 7 - px / PICKS * 11))
q = px + wander + (ci % 2) * .5
pi = np.floor(q).astype(int) % PICKS
fx = q - np.floor(q)
bead = np.sin(math.pi * fx) ** .6 * np.sin(math.pi * np.clip(fy, 0, 1)) ** .5      # a yarn going over one cord
im = yarn[ci, pi]
noise = rng.normal(0, 1, (H, W))
fuzz = np.asarray(Image.fromarray((np.clip(noise * 40 + 128, 0, 255)).astype(np.uint8)).filter(ImageFilter.GaussianBlur(.8)), float) / 128 - 1


def soft(cells_y, cells_x):
    g = rng.normal(0, 1, (cells_y, cells_x))
    y, x = np.arange(H) * cells_y / H, np.arange(W) * cells_x / W
    i, j = y.astype(int), x.astype(int)
    a, b = (y - i)[:, None], (x - j)[None]
    a, b = a * a * (3 - 2 * a), b * b * (3 - 2 * b)
    G = lambda p, r: g[np.ix_(p % cells_y, r % cells_x)]
    return (G(i, j) * (1 - b) + G(i, j + 1) * b) * (1 - a) + (G(i + 1, j) * (1 - b) + G(i + 1, j + 1) * b) * a


worn = .035 * soft(4, 14) + .025 * soft(9, 33)
im = im * ((.74 + .30 * bead) * (1 + .5 * fuzz) * (1 + worn))[..., None]
im = im * .93 + np.array([120, 106, 88]) * .07                                     # dust in the wool
edge = np.minimum(np.arange(W), np.arange(W)[::-1]) / W
im *= (1 - .18 * np.exp(-edge / .03))[None, :, None]                               # the front and back hems are rubbed dark
Image.fromarray(np.clip(im, 0, 255).astype(np.uint8)).save(os.path.join(TEX, "tack_blanket_diff.png"))

h = bead + .25 * fuzz + .35 * soft(6, 22)
k = 1.1
dx, dy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * k, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * k
n = np.dstack([-dx, dy, np.ones_like(h)])
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray(((n * .5 + .5) * 255).astype(np.uint8)).save(os.path.join(TEX, "tack_blanket_nor.png"))
print("saddle blanket painted", im.reshape(-1, 3).mean(0).round())
