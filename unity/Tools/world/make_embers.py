"""Paints the campfire's bed of coals (B1101): Assets/World/Art/Textures/Town/embers_diff.png (charcoal lumps, gray-black
with ash, glowing orange in the cracks between them) and embers_glow.png (the glow alone, black elsewhere), both
seamless. WorldTown uses them for the g_embers material: the picture as the base map and the glow as the emission map,
so the coals glow only in their cracks and in a few hot lumps, not as one flat orange plate.
Run from unity/: python3 -I Tools/world/make_embers.py
"""
import numpy as np
from PIL import Image

N = 256
rng = np.random.default_rng(21)
pts = rng.random((70, 2)) * N
heat = rng.random(70) ** 2.2                            # a few lumps glow hot right through
y, x = np.mgrid[0:N, 0:N].astype(np.float32)
d1 = np.full((N, N), 1e9, np.float32)
d2 = np.full((N, N), 1e9, np.float32)
own = np.zeros((N, N), np.int32)
for i, (px, py) in enumerate(pts):
    dx = np.abs(x - px)
    dy = np.abs(y - py)
    dx = np.minimum(dx, N - dx)                          # wrap, so the texture tiles
    dy = np.minimum(dy, N - dy)
    d = np.sqrt(dx * dx + dy * dy)
    closer = d < d1
    d2 = np.where(closer, d1, np.minimum(d2, d))
    own = np.where(closer, i, own)
    d1 = np.where(closer, d, d1)
gap = d2 - d1                                            # small along the cracks between lumps
crack = np.exp(-gap / 2.2)
lump = 1 - np.clip(d1 / 22.0, 0, 1)                      # rounded lumps, lighter on top
f = np.fft.fft2(rng.standard_normal((N, N)))
k2 = np.fft.fftfreq(N)[:, None] ** 2 + np.fft.fftfreq(N)[None, :] ** 2
grain = np.real(np.fft.ifft2(f * np.exp(-k2 * 30 ** 2)))
grain = (grain - grain.mean()) / grain.std()
glow = np.clip(crack * 0.9 + heat[own] * (0.25 + 0.5 * lump) - 0.05, 0, 1) * np.clip(0.8 + 0.25 * grain, 0, 1)
ash = np.clip(0.5 + 0.3 * grain, 0, 1) * lump * (1 - heat[own])          # pale ash on the cooler lumps
base = np.stack([0.07 + 0.25 * ash, 0.065 + 0.24 * ash, 0.06 + 0.23 * ash], -1)
col = np.stack([np.ones_like(glow), 0.33 + 0.4 * glow ** 2, 0.06 + 0.15 * glow ** 3], -1)
diff = base * (1 - glow[..., None]) + col * glow[..., None]
Image.fromarray((np.clip(diff, 0, 1) * 255).astype(np.uint8), "RGB").save("Assets/World/Art/Textures/Town/embers_diff.png")
Image.fromarray((np.clip(col * glow[..., None] ** 1.3, 0, 1) * 255).astype(np.uint8), "RGB").save(
    "Assets/World/Art/Textures/Town/embers_glow.png")
