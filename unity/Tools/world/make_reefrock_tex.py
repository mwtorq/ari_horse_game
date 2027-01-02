"""The skin of the reef rocks (dive_reefrock_diff/nor.jpg), one tile to about 1.5 m, from two scanned rocks (B1984: the one
painted from noise before read as airbrushed spots): python3 -I make_reefrock_tex.py SRC ASSETS

SRC holds the 1k diff, nor_gl and disp pictures of Poly Haven's rock_wall_02 and coast_land_rocks_01 (CC0).
Old weathered rock with olive turf comes from the first; where the second shows bare pale stone, pink crust algae has grown,
with the scan's own ragged edges, and an orange crust sponge in the thickest of it. The mean color stays what it was."""
import sys
import numpy as np
from PIL import Image

SRC, ASSETS = sys.argv[1:3]
TEX = ASSETS + "/Economy/Art/Textures/dive_reefrock_"
MEAN = np.array([0.432, 0.384, 0.325])                                     # of the picture this one replaced
pic = lambda n, k="RGB": np.asarray(Image.open(f"{SRC}/{n}_1k.jpg" if "1k" not in n else n).convert(k).resize((1024, 1024), Image.LANCZOS), float) / 255
lum = lambda a: a @ np.array([0.30, 0.59, 0.11])


def blur(a, r):                                                            # a tiling blur, r pixels wide
    f = np.exp(-2 * (np.pi * r) ** 2 * (np.fft.fftfreq(1024)[:, None] ** 2 + np.fft.rfftfreq(1024)[None] ** 2))
    return np.fft.irfft2(np.fft.rfft2(a) * f, s=a.shape)


step = lambda a, lo, hi: (lambda t: t * t * (3 - 2 * t))(np.clip((a - lo) / (hi - lo), 0, 1))
rock, crust = pic("rock_wall_02_diff"), pic("coast_land_rocks_01_diff")
hr, hc = pic("rock_wall_02_disp", "L"), pic("coast_land_rocks_01_disp", "L")
L, C = lum(rock), lum(crust)
even = L / (blur(L, 90) + 0.02) * 0.33                                      # the rock without the scan's broad light and dark
tone = rock / (L[..., None] + 0.02)
tone = 1 + (tone - 1) * 0.75
base = even[..., None] * tone * np.array([1.06, 1.02, 0.92])
warm = crust.max(2) - crust.min(2)
pale = step(C - 0.9 * warm + 0.35 * (blur(C, 5) - blur(C, 60)), np.percentile(C - 0.9 * warm, 60), np.percentile(C - 0.9 * warm, 74))
fine = C / (blur(C, 24) + 0.03)
pink = np.array([0.60, 0.42, 0.44]) * (0.55 + 0.45 * fine)[..., None] * (0.72 + 0.28 * step(hr, 0.2, 0.7))[..., None]
deep = np.array([0.43, 0.285, 0.325]) * (0.55 + 0.45 * fine)[..., None]
patch = blur(np.roll(C, (311, 157), (0, 1)), 26)
pink = pink + (deep - pink) * step(patch, np.percentile(patch, 50), np.percentile(patch, 75))[..., None] * 0.8
col = base + (pink - base) * (0.86 * pale)[..., None]
green = crust[..., 1] - 0.5 * (crust[..., 0] + crust[..., 2])
spot = np.roll(step(blur(green, 1.5), np.percentile(green, 93), np.percentile(green, 98)), (430, 610), (0, 1))
spot = spot * step(blur(spot, 9), 0.10, 0.34)
orange = np.array([0.62, 0.40, 0.20]) * (0.5 + 0.5 * np.roll(fine, (430, 610), (0, 1)))[..., None]
col += (orange - col) * (0.85 * spot)[..., None]
edge = np.clip(blur(pale, 2.5) - pale, 0, 1)                                # a crust stands a little proud: a dark line round it
col *= (1 - 0.55 * edge)[..., None]
h = blur(hr, 1) + 0.25 * blur(hc, 1)
col *= np.clip(1 + 1.6 * (h - blur(h, 14)), 0.45, 1.3)[..., None]           # hollows are dark
col *= MEAN / col.mean((0, 1))
col = np.clip(col, 0, 1)
n = (pic("rock_wall_02_nor_gl") * 2 - 1) * [1.1, 1.1, 1] + (pic("coast_land_rocks_01_nor_gl") * 2 - 1) * [0.9, 0.9, 0]
n[..., 0] -= 1.6 * (np.roll(pale, -1, 1) - np.roll(pale, 1, 1)) / 2
n[..., 1] += 1.6 * (np.roll(pale, -1, 0) - np.roll(pale, 1, 0)) / 2
n /= np.linalg.norm(n, axis=2, keepdims=True)
Image.fromarray((col * 255 + 0.5).astype(np.uint8)).save(TEX + "diff.jpg", quality=90)
Image.fromarray(((n * 0.5 + 0.5) * 255 + 0.5).astype(np.uint8)).save(TEX + "nor.jpg", quality=90)
