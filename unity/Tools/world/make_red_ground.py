"""The red rock country's ground picture (B1984, build 3766: the old one was a cliff of long upright slabs, so the canyon floors
looked brushed in one direction). Poly Haven's rocks_ground_05 (CC0), worn slabs with rubble between, which lies the same every way,
in the old picture's own reds: tone for tone, so walls, spires and arches still match. Writes world_redrock_diff.png and
world_redrock_nor.jpg; then run Tools/style/real_grain.py world_redrock_diff.png for the bright look:
python3 -I make_red_ground.py <folder with rocks_ground_05_diff_2k.jpg and rocks_ground_05_nor_gl_2k.jpg> <Assets/World/Art/Textures> [<old picture>]
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

SRC, TEX = sys.argv[1], sys.argv[2]
old = np.asarray(Image.open(sys.argv[3] if len(sys.argv) > 3 else os.path.join(TEX, "world_redrock_diff.png")).convert("RGB")).astype(float)
N = old.shape[0]
new = np.asarray(Image.open(os.path.join(SRC, "rocks_ground_05_diff_2k.jpg")).convert("RGB").resize((N, N), Image.LANCZOS)).astype(float)
g = new @ (0.3, 0.55, 0.15)
g = g - 0.75 * (ndimage.gaussian_filter(g, N / 9, mode="wrap") - g.mean())              # no large pale or dark places: the tile repeats 16 m apart
blur = ndimage.gaussian_filter(g, 1.2, mode="wrap")
g = blur + (g - blur) * 0.8                                                            # the rubble is softer than gray gravel
rank = np.empty(g.size); rank[np.argsort(g.ravel(), kind="stable")] = np.arange(g.size)
lum = (old @ (0.3, 0.55, 0.15)).ravel()
tones = old.reshape(-1, 3)[np.argsort(lum, kind="stable")]                                 # the old reds from dark to light
tones = ndimage.uniform_filter1d(tones, g.size // 60, axis=0, mode="nearest")
mid = tones.mean(0)
tones = mid + (tones - mid) * 0.9
out = tones[rank.astype(int)].reshape(N, N, 3)
rnd = np.random.default_rng(3766).standard_normal((N, N))
hue = ndimage.gaussian_filter(rnd, N / 40, mode="wrap"); hue /= hue.std()
out *= 1 + np.stack([0.010 * hue, 0.030 * hue, 0.040 * hue], -1)                            # iron runs stronger in some places
# The pale slabs lay on the dark rubble like the spots of an army jacket, on every slope of the red country (build 3770, Mesa Tank and
# the slope beside Hidden Falls): most of the difference between slab and rubble goes, the grit and the cracks stay.
def even_out(rgb, share=0.64):
    l = rgb @ (0.3, 0.55, 0.15)
    spot = ndimage.gaussian_filter(l, N / 110, mode="wrap")
    return rgb * (l.mean() / spot)[..., None] ** share


out = even_out(out)
made = Image.fromarray(np.clip(out + 0.5, 0, 255).astype(np.uint8))
made.putalpha(8)                                                                          # URP reads a ground picture's alpha as its shine: without one the rock drew as wet glass (build 3769)
made.save(os.path.join(TEX, "world_redrock_diff.png"), optimize=True)
n = np.asarray(Image.open(os.path.join(SRC, "rocks_ground_05_nor_gl_2k.jpg")).convert("RGB").resize((N, N), Image.LANCZOS))
Image.fromarray(n).save(os.path.join(TEX, "world_redrock_nor.jpg"), quality=90)
print("red ground: mean", old.mean((0, 1)).round(1), "->", out.mean((0, 1)).round(1))
