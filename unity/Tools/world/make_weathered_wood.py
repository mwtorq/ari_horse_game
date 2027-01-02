"""Boards left unpainted in sun and rain for years (B2442): the town's own wood picture with its brown washed out to silver
gray, a little brown left in the joints, and darker streaks along the grain.
Writes Assets/World/Art/Textures/Town/town_wood_weathered_diff.jpg. Run from unity/: python3 -I Tools/world/make_weathered_wood.py"""
import numpy as np
from PIL import Image, ImageFilter

T = "Assets/World/Art/Textures/Town/"
src = Image.open(T + "town_wood_diff.jpg").convert("RGB")
a = np.asarray(src).astype(np.float32)
g = a @ np.array([0.5, 0.4, 0.1], np.float32)
base = np.asarray(Image.fromarray(np.clip(g, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(40))).astype(np.float32)
d = g - base                                                              # the grain and the joints, without the broad brown stains
t = 138 + 0.35 * (base - base.mean()) + 1.25 * d
r = np.random.default_rng(2438)
n = r.standard_normal((g.shape[0], g.shape[1] // 64))                       # streaks along the boards
n = np.asarray(Image.fromarray(n.astype(np.float32)).resize((g.shape[1], g.shape[0]), Image.BICUBIC)).copy()
n = (n + np.roll(n, 1, 0) + np.roll(n, 2, 0)) / 1.7
n[:, -32:] = n[:, -32:] * np.linspace(1, 0, 32) + n[:, :1] * np.linspace(0, 1, 32)
t = t + 7 * n
warm = np.clip((base.mean() + 12 - g) / 70, 0, 1)[..., None]              # brown stays where it is dark
out = t[..., None] * ((1 - warm) * np.array([1.03, 1.0, 0.94]) + warm * np.array([1.12, 0.98, 0.82]))
Image.fromarray(np.clip(out, 0, 255).astype(np.uint8)).save(T + "town_wood_weathered_diff.jpg", quality=90)
print("weathered", out.mean((0, 1)))
