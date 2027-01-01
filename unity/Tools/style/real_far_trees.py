"""RETIRED for leafy trees: Tools/world/bake_far_trees.py makes these pictures from the tree models now (B2160).
The bright look's far-tree pictures with real leaves (B1984): the painted patches of four greens are softened to broad
light and shade, and the everyday look's own pictures of the same trees give the leaves, gaps and trunks.
Run once from unity/ right after paint_far_trees.py --far-only (a second run would soften it again):
python3 -I Tools/style/real_far_trees.py
"""
import numpy as np
from PIL import Image, PngImagePlugin

NAME = "world_impostor_atlas.png"
REAL, BRIGHT = "Assets/World/Art/Textures/" + NAME, "Assets/Style/Resources/Style/Tex/" + NAME


def soft(value, solid, r):
    """A blur that reads only the tree, not the clear part round it."""
    k = np.exp(-.5 * (np.arange(-3 * r, 3 * r + 1) / r) ** 2)
    k /= k.sum()

    def f(v):
        v = np.apply_along_axis(np.convolve, 0, v, k, "same")
        return np.apply_along_axis(np.convolve, 1, v, k, "same")
    return f(value * solid) / np.maximum(f(solid), 1e-3)


old = Image.open(BRIGHT)
assert "leaves" not in old.info, "already done"
old, real = np.asarray(old.convert("RGBA"), float), np.asarray(Image.open(REAL).convert("RGBA"), float)
n, c = old.shape[0], old.shape[0] // 4
out = old.copy()
for y in range(4):
    for x in range(4):
        cut = (slice(y * c, y * c + c), slice(x * c, x * c + c))
        o, r = old[cut], real[cut]
        solid = (o[..., 3] > 100).astype(float)
        pine = y % 2 == 1 and x in (1, 2)
        light = r[..., :3] @ np.array([.3, .59, .11]) + 6
        grain = (light / np.maximum(soft(light, solid, 16 if pine else 22), 1)) ** (0.9 if pine else 0.62)
        tint = (r[..., :3] + 6) / light[..., None]
        color = np.dstack([soft(o[..., k], solid, 9 if pine else 20) for k in range(3)])
        trunk = (o[..., 0] > o[..., 1] * 1.02) & (solid > 0)
        if pine and y < 2:                                   # a pine's bare lower trunk, brown in the everyday picture
            trunk |= (r[..., 0] > r[..., 1] * 1.05) & (solid > 0)
        color[trunk] = (96, 82, 68)
        made = color * np.clip(grain, .3, 1.9)[..., None]
        made[~trunk] *= ((tint / tint[solid > 0].mean(0)) ** .5)[~trunk]
        made *= o[solid > 0][:, :3].mean(0) / made[solid > 0].mean(0)
        far = solid == 0                                     # under the clear part: the nearest tone, so edges keep no rim
        made[far] = color[far]
        out[cut][..., :3] = made
note = PngImagePlugin.PngInfo()
note.add_text("leaves", "1")
Image.fromarray(np.clip(out + .5, 0, 255).astype(np.uint8), "RGBA").save(BRIGHT, pnginfo=note, optimize=True)
