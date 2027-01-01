"""The sawn timber of posts, beams and sheds: Textures/Town/town_timber_diff.jpg and town_timber_nor.jpg (B1984).

They were a photo of boards with peeling green and white paint, tinted brown, so every beam and post showed green and white
flecks. Now they are Poly Haven's rough_wood (CC0), one old squared timber with its checks and knots, grain running up the
picture, brought to the color the old picture had on average so every tint laid over it stays right.

Run from unity/: python3 -I Tools/world/make_timber.py [folder for downloads]   then: python3 -I Tools/style/real_grain.py (its town_timber line)
"""
import os, sys, urllib.request
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town")
MEAN = (112.0, 104.0, 93.0)
CACHE = sys.argv[1] if len(sys.argv) > 1 else "/tmp/ph"


def get(kind):
    path = os.path.join(CACHE, "rough_wood_%s_1k.jpg" % kind)
    if not os.path.exists(path):
        os.makedirs(CACHE, exist_ok=True)
        req = urllib.request.Request("https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rough_wood/rough_wood_%s_1k.jpg" % kind, headers={"User-Agent": "asset-fetch"})
        open(path, "wb").write(urllib.request.urlopen(req, timeout=60).read())
    return Image.open(path).convert("RGB")


a = np.asarray(get("diff"), float)
light = np.maximum(a @ (.3, .59, .11), 6.0)
broad = gaussian_filter(light, 90, mode="wrap")                          # the big light and dark patches would repeat along a beam
step = (light / broad) ** 0.95
own = a / light[..., None]
out = np.array(MEAN) * step[..., None] * (own / own.reshape(-1, 3).mean(0)) ** 0.8
for _ in range(4):
    out = np.clip(out, 4, 250)
    out *= np.array(MEAN) / out.reshape(-1, 3).mean(0)
Image.fromarray(np.clip(out + .5, 0, 255).astype(np.uint8)).save(os.path.join(OUT, "town_timber_diff.jpg"), quality=88)
get("nor_gl").save(os.path.join(OUT, "town_timber_nor.jpg"), quality=88)
print("town_timber", out.reshape(-1, 3).mean(0).round(), out.std().round(1))
