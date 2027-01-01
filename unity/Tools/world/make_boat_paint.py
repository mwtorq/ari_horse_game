"""Old paint on a beach boat's planks: Textures/Town/boat_paint_diff.jpg (B1984; the rowboats were one flat bright blue).

One tile is 1.6 m along a plank and four planks high: brushed marine blue gone chalky, each plank a little different, rubbed
to the gray wood along its lower edge and where the boat is dragged, with scratches. Drawn here, no source picture.

Run from unity/: python3 -I Tools/world/make_boat_paint.py
"""
import os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town", "boat_paint_diff.jpg")
W, H, P = 1024, 512, 4
rng = np.random.default_rng(3157)


def noise(sy, sx):
    g = gaussian_filter(rng.standard_normal((H, W)), (sy, sx), mode="wrap")
    return g / g.std()


v = (np.arange(H) % (H // P)) / (H // P)                                        # 0 at a plank's top edge, 1 at its lower edge (rows run down)
v = v[:, None]
plank = np.repeat(rng.normal(0, 1, P), H // P)[:, None]
blue = np.array((58.0, 88.0, 118.0))
chalk = np.array((112.0, 134.0, 150.0))
wood = np.array((128.0, 117.0, 102.0))
fade = np.clip(0.28 + 0.10 * noise(40, 110) + 0.05 * noise(2, 50) + 0.05 * plank, 0, 0.8)[..., None]
paint = (blue * (1 - fade) + chalk * fade) * (1 + 0.035 * noise(0.7, 22) + 0.02 * noise(1, 1))[..., None]
grain = (wood * (1 + 0.13 * noise(0.8, 30) + 0.05 * noise(1, 2))[..., None])
wear = 0.75 * noise(7, 26) + 0.65 * noise(2, 9) + 0.35 * noise(0.8, 12) + 3.2 * np.clip(v - 0.86, 0, 1) / 0.14 * 0.5 + 0.8 * np.clip(0.06 - v, 0, 1) / 0.06
bare = np.clip((wear - 2.05) / 0.25, 0, 1)
for _ in range(46):                                                            # scratches from stones, mostly along the boat
    x0, y0, L, d = rng.integers(W), rng.integers(H), rng.integers(30, 190), rng.normal(0, 0.10)
    t = np.arange(L)
    bare[(y0 + d * t).astype(int) % H, (x0 + t) % W] = np.maximum(bare[(y0 + d * t).astype(int) % H, (x0 + t) % W], 0.7)
bare = gaussian_filter(bare, 0.5, mode="wrap")[..., None]
edge = np.clip(gaussian_filter(bare[..., 0], 2.0, mode="wrap") - bare[..., 0], 0, 1)[..., None]     # the paint's broken lip is darker
out = (paint * (1 - 0.35 * edge)) * (1 - bare) + grain * bare
out *= (1 - 0.35 * np.exp(-((v - 0.0) / 0.03) ** 2))[..., None]                 # the shadow under the plank above
Image.fromarray(np.clip(out + .5, 0, 255).astype(np.uint8)).save(OUT, quality=90)
print("boat_paint_diff.jpg", out.reshape(-1, 3).mean(0).round())
