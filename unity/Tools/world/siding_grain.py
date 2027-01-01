"""Painted lap siding with real wood grain (B2145): town_siding_diff.jpg and town_siding_nor.jpg.

The siding was drawn with square blocks for grain, which read as a digital pattern on every town house. The boards here
come from Poly Haven's weathered_plank_siding photo (CC0), with paint over them: only the light and dark of the wood is
kept, faintly, so each house's own color still paints the picture. Same layout as before: eight boards a tile, average
near white, each board leaning out toward its bottom edge. Tiles both ways.
Run from unity/:  python3 -I Tools/world/siding_grain.py <folder with weathered_plank_siding_diff.jpg and _nor_gl.jpg>
Then the bright look's copy:  python3 -I Tools/style/real_grain.py town_siding_diff.jpg
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter, gaussian_filter1d

PH = sys.argv[1]
OUT = "Assets/World/Art/Textures/Town/town_siding_"
S, N = 1024, 8
H = S // N
MEAN = np.array((235, 234, 229), float)
rng = np.random.default_rng(2145)

photo = np.asarray(Image.open(os.path.join(PH, "weathered_plank_siding_diff.jpg")).convert("L"), float)
bump = np.asarray(Image.open(os.path.join(PH, "weathered_plank_siding_nor_gl.jpg")).convert("RGB"), float) / 127.5 - 1

# The photo's boards: the dark seams between them are the lows of the row averages.
rows = gaussian_filter1d(photo.mean(1), 1.5, mode="wrap")
seams = [y for y in range(20, 1004) if rows[y] == rows[y - 20:y + 21].min()]
boards = [(a + 9, b - 9) for a, b in zip(seams, seams[1:]) if 55 < b - a < 95]


def stretch(part):
    return np.asarray(Image.fromarray(part.astype(np.float32)).resize((S, H), Image.BICUBIC), float)


def plank(i, slide):
    """One board of the photo, H tall: its light and dark without its broad shade, and its slopes."""
    a, b = boards[i % len(boards)]
    g = stretch(photo[a:b])
    g = g / gaussian_filter(g, (14, 34), mode=("nearest", "wrap")) - 1
    return [np.roll(k, slide, 1) for k in (g, stretch(bump[a:b, :, 0]), stretch(bump[a:b, :, 1]))]


f = (np.arange(H) + 0.5) / H                                             # 0 at a board's top, 1 at its bottom edge
lap = 1 - 0.20 * np.exp(-f / 0.045) - 0.06 * np.exp(-f / 0.2)            # the shadow of the board above, soft
lap *= 1 + 0.035 * np.exp(-((f - 0.93) / 0.02) ** 2)                     # its rounded bottom edge catches light
lap = np.where(f > 0.968, 0.60 + 0.25 * np.clip((0.985 - f) / 0.017, 0, 1), lap)
shade, nx, ny = np.zeros((S, S)), np.zeros((S, S)), np.zeros((S, S))
order = rng.permutation(len(boards))
for b in range(N):
    top = slice(b * H, (b + 1) * H)
    one, two = plank(order[b], int(rng.integers(S))), plank(order[(b + N) % len(boards)], int(rng.integers(S)))
    x0 = int(rng.integers(S))
    x1 = (x0 + int(rng.integers(380, 640))) % S
    along = (np.arange(S) - x0) % S < (x1 - x0) % S                       # which of the two boards is here
    g, sx, sy = (np.where(along, p, q) for p, q in zip(one, two))
    tone = np.where(along, rng.uniform(-.018, .018), rng.uniform(-.018, .018))
    row = lap[:, None] * (1 + np.clip(g, -.45, .25) * 0.27 + tone)
    for x in (x0, x1):                                                    # butt joints, caulked and painted over
        d = (np.arange(S) - x + S // 2) % S - S // 2
        row *= 1 - 0.20 * np.exp(-(d / 1.1) ** 2) - 0.03 * np.exp(-np.abs(d) / 9)
        sx = sx + 0.5 * np.exp(-((d - 1.5) / 1.5) ** 2) - 0.5 * np.exp(-((d + 1.5) / 1.5) ** 2)
        for side in (-13, 13):                                            # two nail heads a side, under the paint
            for h in (0.30, 0.80):
                yy, r = np.arange(H) - h * H, 2.3
                disc = np.exp(-((((d - side)[None] ** 2 + yy[:, None] ** 2) / r ** 2) ** 2))
                row *= 1 - 0.13 * disc
    shade[top], nx[top] = row, sx * 0.40
    ny[top] = sy * 0.40 + np.where(f > 0.965, -0.75, 0.10)[:, None]
dust = gaussian_filter(rng.normal(size=(S, S)), (70, 26), mode="wrap")
shade *= 1 + 0.014 * dust / dust.std()                                    # rain and dust, uneven down the wall

shade /= shade.mean()
tint = np.clip((1 - shade) * 1.2, 0, .35)[..., None] * np.array((0., .012, .045))      # the dark parts a little warmer
rgb = MEAN * shade[..., None] * (1 - tint)
for _ in range(4):
    rgb = np.clip(rgb, 0, 252) * (MEAN / np.clip(rgb, 0, 252).reshape(-1, 3).mean(0))
Image.fromarray(np.clip(rgb + .5, 0, 255).astype(np.uint8)).save(OUT + "diff.jpg", quality=92)
n = np.dstack([nx, ny, np.ones((S, S))])
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray(((n * .5 + .5) * 255).astype(np.uint8)).save(OUT + "nor.jpg", quality=92)
print("town_siding: %d photo boards, average %s, spread %.1f" % (len(boards), rgb.reshape(-1, 3).mean(0).round(), rgb.std()))
