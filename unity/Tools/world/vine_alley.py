"""The ground of an alley between two vine rows (B1984): Textures/Town/vine_alley_atlas.png, 1.12 m across x 4 m along.

It was two plain ribbons, one green and one brown, whose edges were straight painted lines up close (build 3757, the grape
harvest). Here the wheel rut and the mowed strip are cut out with ragged edges: blades and clods stray out of them, and
bare spots show the soil. Tiles along its length. Across, it starts 0.50 m from the row (ridge_art._vine_row_alley).
Run from unity/:  python3 -I Tools/world/vine_alley.py
"""
import numpy as np
from PIL import Image

W, H, X0, WIDE, LONG = 512, 2048, 0.50, 1.12, 4.0
rng = np.random.default_rng(31)


def noise(cm, seed_long=1.0):
    """Smooth noise about `cm` across that tiles along the strip, mean 0, spread 1; seed_long stretches it along."""
    fy, fx = np.fft.fftfreq(H)[:, None] * H / (LONG * 100), np.fft.fftfreq(W * 2)[None, :] * W * 2 / (WIDE * 200)
    f = np.exp(-((fx * cm) ** 2 + (fy * cm * seed_long) ** 2) * 2.0)
    n = np.real(np.fft.ifft2(np.fft.fft2(rng.normal(size=(H, W * 2))) * f))[:, :W]
    return (n - n.mean()) / n.std()


def photo(path, metres):
    """A tiling ground photo laid at its real size (its picture is `metres` across)."""
    im = Image.open(path).convert("RGB")
    a = np.asarray(im, np.float32)
    y = (np.arange(H) * LONG / H / metres * a.shape[0]).astype(int) % a.shape[0]
    x = (np.arange(W) * WIDE / W / metres * a.shape[1]).astype(int) % a.shape[1]
    return a[y][:, x]


x = X0 + (np.arange(W)[None, :] + 0.5) * WIDE / W
fine, mid, wide, blade = noise(0.7), noise(5), noise(32), noise(0.9, 4.0)


def band(a, b, wander, rag):
    """How far inside a..b (m) each pixel is, with an edge that wanders and is torn."""
    return np.minimum(x - a, b - x) + wander * wide + rag * (0.6 * mid + 0.5 * blade + 0.3 * fine)


grass = band(1.05, 1.54, 0.035, 0.030)
grass = np.where((mid + 0.5 * fine + 0.6 * wide) > 2.1, -1.0, grass)                # worn spots
rut = band(0.60, 0.89, 0.022, 0.022)

lawn = photo("Assets/World/Art/Textures/Town/town_lawn_diff.jpg", 2.0)            # the photo's 2 m; the town lays it at 3 m
lawn *= np.array([106., 109., 60.]) / lawn.reshape(-1, 3).mean(0)
dry = np.clip(0.35 + 0.28 * mid + 0.3 * wide, 0, 1)[..., None]                       # straw where the mower cut low
lawn *= (1 - dry) + dry * np.array([1.30, 1.17, 1.20])
lawn *= (1 + 0.10 * blade + 0.07 * fine)[..., None]
lawn *= (0.80 + 0.20 * np.clip(grass / 0.05, 0, 1))[..., None]                        # its own shade at the edge
dirt = photo("Assets/Ranch/Art/Textures/terrain_path_diff.jpg", 2.2)
dirt *= np.array([142., 116., 82.]) / dirt.reshape(-1, 3).mean(0)
along = np.arange(H)[:, None] * LONG / H
lug = np.sin(2 * np.pi * (along + 0.35 * np.abs(x - 0.745)) / 0.125)                 # a tractor tire's bars, half worn away
worn = np.clip(0.5 + 0.5 * mid, 0, 1)
dirt *= (1 - 0.10 * worn * (lug > 0.25) + 0.05 * worn * (lug < -0.6) + 0.06 * mid)[..., None]
dirt *= (0.86 + 0.14 * np.clip((0.15 - np.abs(x - 0.745)) / 0.10, 0, 1))[..., None] * 1.06

on = grass > rut
rgb = np.where(on[..., None], lawn, dirt)
depth = np.maximum(grass, rut)
alpha = np.clip(0.4 + depth / 0.006 * 0.5, 0, 1)                                     # the edge lies at the cut-out's 0.4
out = np.dstack([np.clip(rgb, 0, 255), alpha * 255]).astype(np.uint8)
Image.fromarray(out[::-1], "RGBA").save("Assets/World/Art/Textures/Town/vine_alley_atlas.png", optimize=True)
solid = alpha > 0.4
print("vine alley: cover %.2f" % solid.mean(), "grass", rgb[solid & on].mean(0).round(), "rut", rgb[solid & ~on].mean(0).round())
