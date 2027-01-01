"""Flowering bushes (both looks) and the bright look's grass and wildflower tufts (B1984).

The blossoms were plain discs and the bushes painted green puffs. Here a blossom is drawn petal by petal (five or more
petals, each darker at its foot, with veins, a cup shade and a stamen center), tilted at random, on the real leaf sprays;
the tufts are the everyday look's own fine blades in the bright look's color.
Run from unity/ after leafy_cards.py:  python3 -I Tools/style/flowers.py
Only the everyday look's wildflowers (B2185; they were flat pink and white blobs, in spring,
summer, fall and the first frost):  ... flowers.py --everyday
"""
import math
import random
import sys

import numpy as np
from PIL import Image

CLASSIC, BRIGHT = "Assets/Ranch/Art/Textures/", "Assets/Style/Resources/Style/Tex/"
SEASON = "Assets/Rider/Resources/Seasons/"
R = random.Random(41)
ROSE, PINK, WHITE, GOLD, DAISY, PURPLE = ((196, 74, 104), 5, .44), ((226, 150, 168), 5, .44), ((240, 234, 226), 5, .44), \
    ((232, 186, 52), 7, .32), ((243, 240, 232), 14, .15), ((146, 108, 178), 6, .36)
ASTER, SEED, DRY = ((134, 104, 172), 13, .16), ((98, 66, 38), 15, .22), ((128, 108, 84), 15, .22)


def flower(kind, size, squash=None):
    """A blossom size pixels across, as an RGBA array."""
    (base, petals, wide) = kind
    n = size * 4
    y, x = np.mgrid[0:n, 0:n]
    x, y = (x + .5) / n * 2 - 1, (y + .5) / n * 2 - 1
    turn, tilt = R.uniform(0, 6.28), R.uniform(0, 6.28)
    squash = squash or R.uniform(.55, 1)
    u, v = x * math.cos(tilt) + y * math.sin(tilt), (-x * math.sin(tilt) + y * math.cos(tilt)) / squash
    r, a = np.hypot(u, v), np.arctan2(v, u) + turn
    color, alpha = np.zeros((n, n, 3)), np.zeros((n, n))
    base = np.array(base, float)
    for k in range(petals):
        da = (a - k * 2 * math.pi / petals + R.uniform(-.08, .08) + math.pi) % (2 * math.pi) - math.pi
        long = R.uniform(.84, .98)
        edge = wide * np.sin(np.clip(r / long, 0, 1) ** 1.5 * math.pi) ** .5          # widest two thirds out, rounded at the tip
        across = da * np.maximum(r, .05) / np.maximum(edge, 1e-3)
        on = (np.abs(across) < 1) & (r < long)
        light = .70 + .34 * np.clip(r / long, 0, 1) ** .8 - .15 * np.abs(across) ** 2 + .03 * np.cos(across * 15)
        light *= R.uniform(.90, 1.04) * (1 + .09 * np.sin(-(a - turn)))       # lit from above
        color[on] = (base * light[..., None])[on]
        alpha[on] = 1
    eye = r < (.26 if petals > 9 else .15)
    dots = .82 + .25 * ((np.sin(u * 60) * np.sin(v * 60)) > .1)
    color[eye] = ((base * .62 if petals == 15 else np.array([214, 164, 44.])) * (dots * (1.05 - r * .9))[..., None])[eye]
    alpha[eye] = 1
    im = Image.fromarray(np.dstack([np.clip(color, 0, 255), alpha * 255]).astype(np.uint8), "RGBa").convert("RGBA")
    flat = np.dstack([color * alpha[..., None], alpha * 255]).reshape(size, 4, size, 4, 4).mean((1, 3))
    solid = np.maximum(flat[..., 3:] / 255, 1e-3)
    return np.dstack([flat[..., :3] / solid, flat[..., 3]])


def lay(sheet, patch, cx, cy, shade=1.0):
    h, w = patch.shape[:2]
    x, y = int(cx - w / 2), int(cy - h / 2)
    x0, y0, x1, y1 = max(x, 0), max(y, 0), min(x + w, sheet.shape[1]), min(y + h, sheet.shape[0])
    if x1 <= x0 or y1 <= y0:
        return
    p, s = patch[y0 - y:y1 - y, x0 - x:x1 - x], sheet[y0:y1, x0:x1]
    t = p[..., 3:] / 255
    s[..., :3] = p[..., :3] * shade * t + s[..., :3] * (1 - t)
    s[..., 3:] = 255 * (t + s[..., 3:] / 255 * (1 - t))


def save(sheet, path):
    solid = sheet[..., 3] > 128
    sheet[sheet[..., 3] < 8, :3] = sheet[solid][:, :3].mean(0)
    Image.fromarray(np.clip(sheet + .5, 0, 255).astype(np.uint8), "RGBA").save(path, optimize=True)
    print(path.split("/")[-1], "cover %.2f" % solid.mean(), sheet[solid][:, :3].mean(0).round())


def bushes(leaves, path):
    """The four cells: rose, pink and white, white, and rose and pink blossoms in loose clusters on leaf sprays."""
    sheet = np.asarray(Image.open(leaves).convert("RGBA"), float).copy()
    S = sheet.shape[0] // 2
    for c, kinds in enumerate(((ROSE, ROSE, PINK), (PINK, WHITE), (WHITE,), (ROSE, PINK, WHITE))):
        cell = sheet[c // 2 * S:c // 2 * S + S, c % 2 * S:c % 2 * S + S]
        solid = cell[..., 3] > 200
        spots = []
        while len(spots) < 8:
            x, y = R.randrange(60, S - 60), R.randrange(60, S - 60)
            if solid[y, x] and all(math.hypot(x - a, y - b) > 70 for a, b in spots):
                spots.append((x, y))
        for x, y in spots:
            kind = R.choice(kinds)
            group = [(R.gauss(0, 24), R.gauss(0, 20)) for _ in range(R.randint(3, 6))]
            for k, (dx, dy) in enumerate(group):
                px, py = int(min(max(x + dx, 24), S - 24)), int(min(max(y + dy, 24), S - 24))
                if not solid[py, px]:
                    continue
                size = R.randint(40, 58)
                was = cell[..., 3].copy()
                lay(cell, np.dstack([np.zeros((size, size, 3)) + (20, 34, 14), flower(kind, size)[..., 3] * .55]), px + 3, py + 5)
                cell[..., 3] = was                                       # its shadow falls on leaves only
                lay(cell, flower(kind, size), px, py, .84 + .16 * (k + 1) / len(group))
    save(sheet, path)


def plant(cell, pick, count, sizes, low, stem_color=(112, 142, 66.)):
    """Blossoms on stems in one tuft cell."""
    H, W = cell.shape[:2]
    for _ in range(count):
        size = R.randint(*sizes)
        x, y = R.uniform(size, W - size), R.uniform(size * .7, H * low)
        lean, n = R.uniform(-9, 9), int(H - y)
        for k in range(n):                                               # its stem, down into the grass
            t = k / n
            sx = int(x + lean * t * t)
            if 0 <= sx < W - 1:
                stem = cell[int(y) + k, sx:sx + (2 if k > n * .25 else 1)]
                stem[:, :3] = np.array(stem_color) * (1 - .2 * t)
                stem[:, 3] = 255
        lay(cell, flower(R.choice(pick), size, R.uniform(.38, .8)), x, y)


def everyday(path, kinds, stem=(.86, .95, .9)):
    """A season's four flower tufts (bottom row): the top row's own blades in the color the tuft had, with real blossoms.
    The top row, which the lawns use and the ground is matched to, stays as it is."""
    sheet = np.asarray(Image.open(path).convert("RGBA"), float).copy()
    H, W = sheet.shape[0] // 2, sheet.shape[1] // 4

    def blade(cell):                                                     # the blades' color, read below the blossoms
        low = cell[H * 6 // 10:]
        return low[low[..., 3] > 128][:, :3].mean(0)
    for c, (pick, count) in enumerate(kinds):
        lawn = blade(sheet[H:, c * W:c * W + W])
        cell = sheet[:H, (c + 1) % 4 * W:(c + 1) % 4 * W + W][:, ::-1].copy()
        cell[..., :3] *= lawn / blade(cell)
        plant(cell, pick, count, (17, 26), .5, lawn * stem)
        sheet[H:, c * W:c * W + W] = cell
    save(sheet, path)


def tufts(path, mean):
    """Top row: four grass tufts, one with daisies; bottom row: daisies and white, pink and purple, gold, mixed."""
    src = np.asarray(Image.open(CLASSIC + "ground_tuft_atlas.png").convert("RGBA"), float)
    H, W = src.shape[0] // 2, src.shape[1] // 4
    old = Image.open(path)
    sheet = np.zeros((2 * H, 4 * W, 4))
    for c in range(8):
        blades = src[:H, (c % 4) * W:(c % 4) * W + W].copy()
        if c >= 4:
            blades = blades[:, ::-1]
        sheet[c // 4 * H:c // 4 * H + H, c % 4 * W:c % 4 * W + W] = blades
    solid = sheet[..., 3] > 128
    for c in range(4):                                                   # each tuft to one family of greens, so a lawn has no patchwork
        part = sheet[:, c * W:c * W + W]
        on = part[..., 3] > 128
        part[..., :3] *= (np.array(mean) * (.97, 1.02, 1.0, 1.01)[c] / part[on][:, :3].mean(0)) ** .9
    kinds = {1: ((DAISY,), 5), 4: ((DAISY, WHITE), 9), 5: ((PINK, PURPLE), 9), 6: ((GOLD,), 9), 7: ((DAISY, ROSE, GOLD), 9)}
    for c, (pick, count) in kinds.items():
        cell = sheet[c // 4 * H:c // 4 * H + H, c % 4 * W:c % 4 * W + W]
        plant(cell, pick, count, (13, 19) if c == 1 else (17, 26), .5 if c > 1 else .42)
    save(sheet, path)
    print("tufts were", old.size, "now", sheet.shape[:2][::-1])


if "--everyday" in sys.argv:
    everyday(CLASSIC + "ground_tuft_atlas.png",
             (((PINK, PINK, WHITE), 8), ((DAISY, WHITE), 9), ((GOLD, GOLD, DAISY), 9), ((PURPLE, ROSE, DAISY), 8)))
    everyday(SEASON + "ground_tuft_fall_atlas.png",                      # asters, late daisies and seed heads
             (((ASTER, ASTER, SEED), 8), ((DAISY, SEED, SEED), 7), ((SEED,), 7), ((ASTER, DAISY, SEED), 8)), (.8, .8, .8))
    everyday(SEASON + "ground_tuft_frost_atlas.png", (((DRY,), 6), ((DRY,), 5), ((DRY,), 7), ((DRY,), 5)), (.8, .8, .8))
    sys.exit()
bushes(CLASSIC + "foliage_leaf_atlas.png", CLASSIC + "foliage_bloom_atlas.png")
bushes(BRIGHT + "foliage_leaf_atlas.png", BRIGHT + "foliage_bloom_atlas.png")
tufts(BRIGHT + "ground_tuft_atlas.png", (136., 152., 76.))
