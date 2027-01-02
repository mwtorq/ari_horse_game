"""The dry country's grass (B1984, build 3770: bright green lawn tufts stood far apart on the dull olive ground of Red Bluffs, Juniper
Junction and the line camp). The lawn's own painted blades (ground_tuft_atlas.png) in that ground's colors, olive to straw, a few
blades bleached; the blades' light and dark stay. WorldGrass.cs grows it where grass paint is mixed with dirt, straw and sand.
Run from unity/: python3 -I Tools/world/make_dry_tufts.py Assets"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

A = sys.argv[1]
im = np.asarray(Image.open(os.path.join(A, "Ranch/Art/Textures/ground_tuft_atlas.png")).convert("RGBA")).astype(float)
H, W = im.shape[:2]
# each picture's own mean: olive, straw, gray olive, pale straw; the lower row (flowers) is not grown, and is straw too
TONES = [(152, 146, 80), (176, 156, 94), (146, 146, 80), (168, 157, 95)]
lum = im[..., :3] @ (0.3, 0.59, 0.11)
out = im.copy()
rng = np.random.default_rng(3770)
for k in range(8):
    y, x = (k // 4) * H // 2, (k % 4) * W // 4
    at = (slice(y, y + H // 2), slice(x, x + W // 4))
    solid = im[at][..., 3] > 128
    own = lum[at] / lum[at][solid].mean()
    # a blade is a few pixels wide and runs up: a noise drawn out upward takes whole blades to straw or to olive
    blade = ndimage.gaussian_filter(rng.standard_normal(own.shape), (38, 1.6)); blade /= blade.std()
    foot = np.linspace(0.06, -0.10, own.shape[0])[:, None]                    # drier at the tips, greener near the root
    warm = np.clip(blade * 0.055 + foot, -0.16, 0.16)
    tone = np.array(TONES[k % 4], float)
    out[at][..., :3] = (tone * own[..., None] ** 1.05) * (1 + np.stack([warm, warm * 0.3, warm * 0.3], -1))
Image.fromarray(np.clip(out + 0.5, 0, 255).astype(np.uint8)).save(os.path.join(A, "World/Art/Textures/world_dry_tuft_atlas.png"), optimize=True)
