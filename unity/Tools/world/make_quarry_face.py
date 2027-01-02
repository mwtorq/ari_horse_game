"""The Old Quarry's cut stone (B1984): town_quarry_diff.jpg, town_quarry_old_diff.jpg and town_quarry_nor.jpg from Poly Haven's Quarry Wall 02 (CC0),
its brown turned to the gray of the quarry's own ground and lightened. By hand, with the folder of downloads:
python3 -I make_quarry_face.py <downloads> <Assets/World/Art/Textures/Town>
"""
import os, sys
import numpy as np
from PIL import Image, ImageFilter

SRC, OUT = sys.argv[1:3]
im = Image.open(os.path.join(SRC, "quarry_wall_02_diff.jpg")).convert("RGB")
a = np.asarray(im).astype(float)
wide = np.asarray(im.resize((64, 64), Image.BOX).filter(ImageFilter.GaussianBlur(6)).resize(im.size, Image.BICUBIC)).astype(float)
a = a * (0.72 + 0.28 * a.mean((0, 1)) / np.maximum(wide, 1))                # no broad light and dark fields: they would show as a pattern
gray = a.mean(2, keepdims=True)
a = gray + (a - gray) * 0.5                                                 # iron stain stays, as a tint
a = a / a.mean((0, 1)) * np.array((172.0, 168.0, 158.0))
m = a.mean()
a = m + (a - m) * 0.62                                                       # (B2454) at 1.15 its grain was salt and pepper from across the pit, and the walls read as pebbled concrete


def waves(n, across, down, rng):
    """Smooth noise that tiles, its patches `across` by `down` parts of the picture, mean 0 and spread 1."""
    fy, fx = np.fft.fftfreq(n)[:, None] * n, np.fft.rfftfreq(n)[None, :] * n
    f = np.fft.irfft2(np.fft.rfft2(rng.normal(size=(n, n))) * np.exp(-((fx * across) ** 2 + (fy * down) ** 2) * 2.2), (n, n))
    return (f - f.mean()) / f.std()


def split(n, rng):
    """What a split face shows from far (B2454): broad planes of a slightly different tone with crisp edges where the stone broke, beds
    lying level, stretches of fine upright drill lines, and a few dark cracks. Around 1."""
    sway = waves(n, 0.10, 0.06, rng) * 0.10
    tone = np.zeros((n, n))
    for across, down, steps, deep in ((0.34, 0.13, 3, 0.085), (0.13, 0.055, 4, 0.05)):
        q = waves(n, across, down, rng) + sway
        tone += deep * (np.floor(q * steps / 2.2) / steps * 2.2)
    tone += 0.05 * waves(n, 0.9, 0.022, rng) + 0.03 * waves(n, 0.03, 0.02, rng)
    x = np.arange(n)[None, :] / n
    lines = np.exp(-(((x * 30 + 0.02 * waves(n, 0.2, 0.3, rng)) % 1 - 0.5) / 0.09) ** 2)     # 33 cm apart on a 10 m picture
    tone -= 0.15 * lines * np.clip(waves(n, 0.16, 0.10, rng) - 0.25, 0, 1)
    for _ in range(3):
        c = np.abs(waves(n, 0.22, 0.09, rng))
        slope = np.hypot(np.roll(c, 1, 0) - c, np.roll(c, 1, 1) - c) + 1e-6
        tone -= 0.22 * np.exp(-(c / slope / 1.3) ** 2) * np.clip(waves(n, 0.10, 0.10, rng) - 0.1, 0, 1)
    return 1 + np.clip(tone - tone.mean(), -0.42, 0.30)


a = a * split(a.shape[0], np.random.default_rng(2453))[..., None]


def lay(a, name):
    Image.fromarray(np.clip(a, 24, 245).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(os.path.join(OUT, name), quality=88)


lay(a, "town_quarry_diff.jpg")
# the faces cut long ago: dark seepage runs down from the top in streaks of many widths, with pale lime beside some of them
n = a.shape[0]
rng = np.random.default_rng(1984)
x, y = np.meshgrid(np.arange(n) / n, np.arange(n) / n)
run = np.zeros((n, n))
for k in range(46):
    at, wide, deep = rng.random(), rng.choice((0.006, 0.012, 0.03, 0.07)) * rng.uniform(0.7, 1.4), rng.uniform(0.06, 0.24)
    sway = at + 0.006 * np.sin(2 * np.pi * (y * rng.integers(1, 4) + rng.random()))
    d = (x - sway + 0.5) % 1 - 0.5
    fade = 0.55 + 0.45 * np.sin(2 * np.pi * (y + rng.random()))
    run += (deep if rng.random() < 0.8 else -0.6 * deep) * np.exp(-(d / wide) ** 2) * fade
run = np.clip(run - run.mean(), -0.12, 0.18)[..., None]                                   # any stronger and a stained face stood beside a clean one like another stone
old = a * (1 - run * np.array((0.86, 0.90, 0.96))) * np.array((1.0, 0.99, 0.97))
lay(old, "town_quarry_old_diff.jpg")
# the benches' tops: the same dust and chips that WorldQuarryStone (WorldTerrainFar.hlsl) makes of the rock picture on the floors, so
# that a block's top and the ground behind it are one
g = np.asarray(Image.open(os.path.join(OUT, "..", "world_rock_diff.png")).convert("RGB")) / 255.0
g = np.where(g <= 0.04045, g / 12.92, ((g + 0.055) / 1.055) ** 2.4) @ np.array((0.3, 0.59, 0.11))
g = (0.42 * (np.maximum(g, 0.0065) / 0.325) ** 0.4)[..., None] * np.array((1.12, 1.0, 0.82))
lay((1.055 * np.clip(g, 0.0031308, 1) ** (1 / 2.4) - 0.055) * 255.0, "town_quarry_top_diff.jpg")
Image.open(os.path.join(SRC, "quarry_wall_02_nor.jpg")).convert("RGB").resize((1024, 1024), Image.LANCZOS).save(os.path.join(OUT, "town_quarry_nor.jpg"), quality=92)
