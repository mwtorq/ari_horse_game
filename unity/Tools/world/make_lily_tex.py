"""The water lilies' picture (B1984: the ponds' open water was bare): town_lily_diff.jpg, 1024 x 1024.
Four squares: a young green pad, an old one going bronze at the rim and eaten by beetles, a yellowing one, and a white
petal strip with the yellow heart of the flower. c_lilypads() in build_town_art.py lays its pads and flowers on them.
Drawn here from nothing. python3 -I Tools/world/make_lily_tex.py   (run from unity/)"""
import numpy as np
from PIL import Image

OUT = "Assets/World/Art/Textures/Town/town_lily_diff.jpg"
rng = np.random.default_rng(1985)
N = 512


def noise(cells):
    g = rng.normal(size=(cells + 1, cells + 1)).astype(np.float32)
    return np.asarray(Image.fromarray(g).resize((N, N), Image.BICUBIC))


y, x = np.mgrid[:N, :N]
u, v = (x + 0.5) / N * 2 - 1, 1 - (y + 0.5) / N * 2
r, a = np.hypot(u, v) / 0.97, np.arctan2(v, u)


def pad(base, rim, rimmed, spots):
    """Veins run out from the stalk and fork near the rim; the skin between them is waxy and mottled."""
    vein = np.zeros((N, N))
    for k in range(17):
        a0 = np.radians(16 + 328 * k / 16.0) + rng.normal(0, 0.02)
        for sp in (-0.075, 0.075):
            bend = a0 + sp * np.clip((r - 0.45) / 0.55, 0, 1) ** 1.2 + 0.02 * noise(6)
            d = np.abs(np.angle(np.exp(1j * (a - bend)))) * r
            vein = np.maximum(vein, np.exp(-(d / (0.011 * (1.25 - 0.8 * np.clip(r, 0, 1)))) ** 2))
    tone = 1 + 0.07 * noise(5) + 0.05 * noise(18) + 0.04 * noise(90)
    col = np.array(base)[None, None] * tone[..., None]
    col = col * (1 - 0.30 * vein[..., None]) + np.array([150, 166, 92.0]) * 0.30 * vein[..., None]
    edge = np.clip((r - 0.80 + 0.06 * noise(9)) / 0.2, 0, 1)[..., None] * rimmed
    col = col * (1 - edge) + np.array(rim) * edge * tone[..., None]
    eaten = np.clip((noise(40) + 0.5 * noise(14) - spots) * 4, 0, 1)[..., None]
    col = col * (1 - eaten) + np.array([88, 66, 36.0]) * eaten
    heart = np.exp(-(r / 0.06) ** 2)[..., None]
    return col * (1 - 0.6 * heart) + np.array([156, 168, 104.0]) * 0.6 * heart


young = pad((72, 104, 44.0), (96, 116, 56.0), 0.5, 2.9)
old = pad((66, 88, 42.0), (122, 76, 46.0), 0.85, 1.9)
yellow = pad((132, 128, 52.0), (136, 92, 44.0), 0.8, 1.7)
# the petal: white with faint ribs, a little green at the root (bottom), and its lower right corner the yellow heart
t = (v + 1) / 2
ribs = 1 - 0.05 * np.clip(np.sin(u * 34 + 0.5 * noise(4)), 0, 1)
pet = np.stack([238 - 30 * (1 - t) ** 2, 236 - 12 * (1 - t) ** 2, 226 - 70 * (1 - t) ** 2], -1) * ribs[..., None] * (1 + 0.02 * noise(20))[..., None]
q = (u > 0.5) & (v < -0.5)
pet[q] = (np.array([226, 168, 40.0]) * (1 + 0.14 * noise(120))[..., None])[q]
im = np.vstack([np.hstack([young, old]), np.hstack([yellow, pet])])
Image.fromarray(np.clip(im, 2, 250).astype(np.uint8)).save(OUT, quality=90)
print("wrote", OUT, im.reshape(-1, 3).mean(0).round())
