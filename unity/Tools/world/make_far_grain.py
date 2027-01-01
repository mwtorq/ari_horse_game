"""The grain of the land far off (B1984; Assets/World/Resources/Ground/far_grain.png, read by WorldTerrainFar.hlsl).
Past a few dozen meters Unity draws the ground from one small picture a tile, 5 m to a dot, so mountainsides went
smooth as putty along a straight line. This packs the grain of the game's own ground pictures (Poly Haven, CC0) into
one 512 picture, every channel around its middle gray: r rock light and dark, g turf light and dark, b and a the
rock's slopes. From unity/: python3 -I Tools/world/make_far_grain.py
"""
import numpy as np
from PIL import Image

T = "Assets/World/Art/Textures/"
S = 512


def load(name):
    return np.asarray(Image.open(T + name).convert("RGB").resize((S, S), Image.LANCZOS), np.float64) / 255.0


def blur(a, sigma):
    """Wrap-around Gaussian, so the picture still tiles."""
    f = np.fft.fftfreq(S)
    g = np.exp(-2 * (np.pi * sigma) ** 2 * (f[:, None] ** 2 + f[None, :] ** 2))
    return np.fft.ifft2(np.fft.fft2(a) * g).real


def grain(name, spread):
    """Light and dark about the mean, its broad patches taken out, scaled so one standard deviation is `spread`."""
    lum = (load(name) ** 2.2) @ np.array([0.2126, 0.7152, 0.0722])
    lum = lum / np.maximum(blur(lum, 70), 1e-4) - 1.0
    lum += 1.1 * blur(lum, 2.2) * lum.std() / max(blur(lum, 2.2).std(), 1e-6)        # the larger breaks count for more: the small ones are gone at this distance
    return 0.5 + 0.5 * np.clip(lum * spread / lum.std(), -1, 1)


nor = load("world_rock_nor.jpg") * 2 - 1
slope = [blur(nor[..., k], 1.2) for k in (0, 1)]
slope = [s - blur(s, 70) for s in slope]
slope = [0.5 + 0.5 * np.clip(s * 0.34 / s.std(), -1, 1) for s in slope]
out = np.stack([grain("world_rock_diff.png", 0.30), grain("world_meadow_diff.png", 0.20)] + slope, axis=-1)
Image.fromarray(np.round(out * 255).astype(np.uint8), "RGBA").save("Assets/World/Resources/Ground/far_grain.png", optimize=True)
print("far grain:", [(round(float(out[..., k].mean()), 3), round(float(out[..., k].std()), 3)) for k in range(4)])
