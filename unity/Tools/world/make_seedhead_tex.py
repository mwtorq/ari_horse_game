"""The velvet of a cattail's seed head (B1984): town_seedhead_diff.jpg, wrapped once around the head, its foot at the bottom.

Packed brown nap in fine vertical flecks, darker toward the foot, a few worn buff patches where the down has started to
open. Own work, drawn here. Run from unity/: python -I Tools/world/make_seedhead_tex.py
"""
import numpy as np
from PIL import Image

W, H = 128, 256
rng = np.random.default_rng(1984)


def noise(cx, cy):
    """Smooth noise with cx by cy cells that closes around the head."""
    g = rng.random((cy + 1, cx)); g = np.concatenate([g, g[:, :1]], 1)
    x, y = np.linspace(0, cx, W, endpoint=False), np.linspace(0, cy, H, endpoint=False)
    xi, yi = x.astype(int), y.astype(int)
    fx, fy = x - xi, (y - yi)[:, None]
    fx, fy = fx * fx * (3 - 2 * fx), fy * fy * (3 - 2 * fy)
    a = g[yi][:, xi] * (1 - fx) + g[yi][:, xi + 1] * fx
    b = g[yi + 1][:, xi] * (1 - fx) + g[yi + 1][:, xi + 1] * fx
    return a * (1 - fy) + b * fy


nap = 0.5 * noise(64, 64) + 0.3 * noise(32, 24) + 0.2 * noise(8, 6)
v = 1 - np.linspace(0, 1, H)[:, None]                         # 1 at the top of the head
brown = np.array([104, 71, 45.0])
c = brown * (0.62 + 0.62 * nap + 0.10 * v)[..., None]
worn = np.clip((noise(5, 7) * 0.7 + noise(20, 26) * 0.3 - 0.67) / 0.08, 0, 1)[..., None] * 0.6
c = c * (1 - worn) + np.array([176, 142, 98.0]) * (0.8 + 0.4 * nap)[..., None] * worn
ends = np.clip(1 - v / 0.05, 0, 1) * 0.45                     # shade where the head meets its stalk
c *= (1 - ends)[..., None]
Image.fromarray(np.clip(c, 0, 255).astype(np.uint8)).save("Assets/World/Art/Textures/Town/town_seedhead_diff.jpg", quality=90)
print("RESULT mean", c.mean((0, 1)).round(1))
