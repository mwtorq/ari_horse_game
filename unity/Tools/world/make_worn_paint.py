"""Painted boards that have stood outdoors (B2473, B2475): track rails, arena boards and show jumps drew one clean flat white,
red or blue, which read as plastic. This lays paint over the gray boards of town_wood_gray_diff.jpg (make_gray_planks.py, CC0), so
knots and grain still show under it, and lets it crack and flake off along the grain down to the gray wood. Writes
town_paint_worn_diff.jpg (all white) and town_paint_bands_diff.jpg (the same boards, from the top: 2 red, 2 blue, 2 green, 1 white).
Both use town_wood_gray_nor.jpg for their relief. Run from unity/:  python3 -I Tools/world/make_worn_paint.py
"""
import numpy as np
from PIL import Image

T = "Assets/World/Art/Textures/Town/"
wood = np.asarray(Image.open(T + "town_wood_gray_diff.jpg").convert("RGB"), np.float32) / 255
N = wood.shape[0]
rng = np.random.default_rng(2473)
fy, fx = np.meshgrid(np.fft.fftfreq(N) * N, np.fft.fftfreq(N) * N, indexing="ij")


def noise(along, across, power=1.0):
    """Seamless noise with features about N / along wide and N / across high, from 0 to 1."""
    k = np.sqrt((fx / along) ** 2 + (fy / across) ** 2)
    v = np.fft.ifft2(np.fft.fft2(rng.standard_normal((N, N))) * np.exp(-0.5 * k ** 2) * (k + 0.05) ** -power).real
    r = np.argsort(np.argsort(v.ravel())).reshape(N, N) / (N * N - 1.0)
    return r.astype(np.float32)


def soft(v, s):
    return np.fft.ifft2(np.fft.fft2(v) * np.exp(-0.5 * (2 * np.pi * s / N) ** 2 * (fx ** 2 + fy ** 2))).real.astype(np.float32)


lum = wood.mean(2)
grain = (lum - soft(lum, 14)) / lum.std()                          # fine lines and knots against the board around them
low = (soft(lum, 5) - soft(lum, 60)) / lum.std()
worn = 0.42 * noise(6, 24) + 0.58 * noise(28, 140) - 0.055 * np.clip(grain, -3, 3) - 0.03 * np.clip(low, -3, 3)
edge = np.quantile(worn, 0.975)
bare = np.clip((worn - edge) / 0.012, 0, 1)                         # about 3% of it is down to the wood
lip = np.clip((worn - edge + 0.030) / 0.03, 0, 1) * (1 - bare)      # paint about to go: thin and dirty along the flake's rim
crack = np.clip((noise(3, 260) - 0.965) / 0.02, 0, 1) * np.clip((noise(7, 9) - 0.35) * 3, 0, 1) * (1 - bare)
dirt = noise(4, 7)[..., None]


def paint(color, fade):
    c = np.array(color, np.float32) * (1.0 + 0.055 * np.clip(grain, -3, 2) + 0.05 * np.clip(low, -3, 2))[..., None]
    c = c * (1 - fade * 0.10 * dirt) + np.array([0.55, 0.50, 0.42]) * fade * 0.05 * dirt
    c = c * (1 - 0.26 * lip[..., None]) * (1 - 0.42 * crack[..., None])
    under = wood * 0.86
    return c * (1 - bare[..., None]) + under * bare[..., None]


def save(a, name):
    Image.fromarray((np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)).save(T + name, quality=90)
    print(name, (a.reshape(-1, 3).mean(0) * 255).round())


white = paint((0.885, 0.875, 0.835), 1.0)
save(white, "town_paint_worn_diff.jpg")
bands = white.copy()
v = 1 - (np.arange(N) + 0.5) / N
for lo, hi, col in ((0.740, 1.01, (0.50, 0.165, 0.135)), (0.457, 0.740, (0.170, 0.245, 0.385)), (0.167, 0.457, (0.160, 0.280, 0.190))):
    bands[(v > lo) & (v <= hi)] = paint(col, 0.8)[(v > lo) & (v <= hi)]
save(bands, "town_paint_bands_diff.jpg")
