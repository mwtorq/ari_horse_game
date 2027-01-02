"""Mane and tail picture with real strands (B1984). The model's hair picture is one even gray, so a light mane or tail
read as cut paper: no locks, no shade between them, hard pixel edges. This repaints horse_hair_cut.png from
horse_hair_diff.jpg (the model's own strands):
- locks: bands of lighter and darker hair that run along the strands, as hair clumps do
- shade in the gaps between strands, and darker hair at the edges of each card, where it lies under its neighbors
- roots a little darker, ends a little lighter and warmer, as sun-bleached hair
- color carried out past the strands' edges, so smaller copies of the picture don't get a dark outline
- a soft one-pixel edge in the alpha channel, which alpha to coverage turns into smooth strand edges
The average brightness stays the same, because every coat's hair tint is tuned to it.
Run from unity/: python3 Tools/blender/paint_horse_hair.py"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

T = "Assets/Ranch/Art/Textures/"
src = np.asarray(Image.open(T + "horse_hair_diff.jpg").convert("L")).astype(float) / 255
N = src.shape[0]
mask = nd.gaussian_filter(src, .45) > .16                     # the strands stand on black
rng = np.random.default_rng(1984)

def streaks(across, along, upright):
    """Noise drawn out along the strands: `across` is a lock's width and `along` its length, in pixels."""
    n = rng.standard_normal((N, N))
    s = (along, across) if upright else (across, along)
    n = nd.gaussian_filter(n, s, mode="wrap"); return n / n.std()

yy, xx = np.mgrid[0:N, 0:N] / N
# The loose tufts at the bottom right hang down; every other strip runs across the picture.
upright = (xx > .67) & (yy > .76)
def pick(a, l): return np.where(upright, streaks(a, l, True), streaks(a, l, False))
# The strands wander, so the streaks are bent by a slow wave instead of running ruler straight.
bend = nd.gaussian_filter(rng.standard_normal((N, N)), 42, mode="wrap"); bend = bend / bend.std() * 7
def bent(f): return nd.map_coordinates(f, [yy * N + bend * ~upright, xx * N + bend * upright], order=1, mode="wrap")
locks, fine = bent(pick(9, 120)), bent(pick(2.2, 60))

inside = src[mask].mean()
detail = nd.gaussian_filter(src, .5) / inside                  # the strands' own light and dark, a touch smoother
detail = np.clip(detail, .5, 1.5) ** 1.1
body = nd.gaussian_filter(mask.astype(float), 5)               # low at the edges of a lock and where hair is sparse
depth = .80 + .20 * np.clip((body - .35) / .5, 0, 1)
# 0 at the roots, 1 at the ends. The block at the top right is rooted on its right side, the small tufts at the top.
along = np.where(upright, (yy - .77) / .2, np.where((xx > .82) & (yy < .4), (1 - xx) / .17, xx / np.where((xx > .42) & (yy < .36) & (yy > .15), 1, .95)))
along = np.clip(along, 0, 1)
# Locks part toward the ends; at the crest the hair lies close and even.
part = .25 + .75 * np.clip(along / .35, 0, 1)
tone = detail ** part * depth * (1 + part * (.15 * locks + .09 * fine)) * (.90 + .17 * along ** .8)
tone = np.clip(tone, .18, 1.75)
# Calmer since build 3769: a white tail was a bundle of gray and white strings, twice as light in one strand as in the next.
tone = tone[mask].mean() + (tone - tone[mask].mean()) * .62
tone *= 1 / tone[mask].mean() * inside
warm = np.clip(.35 + .5 * along - .12 * locks, 0, 1)[..., None]
rgb = tone[..., None] * (1 + warm * np.array([.030, 0, -.065]) + (1 - warm) * np.array([.015, 0, -.03]))

# Carry the strands' color outward. A strand's own edge is a dark pixel in the source (black behind it), so the
# edge takes the color of the strand's nearest bright point; the dark gaps deep inside a lock stay.
core = mask & (src > .44)
edge = nd.binary_dilation(~mask, iterations=2) & ~core
_, (iy, ix) = nd.distance_transform_edt(~core, return_indices=True)
rgb = np.where(edge[..., None], rgb[iy, ix], rgb)
# Along the strand the nearest points differ from pixel to pixel, so the filled edges are smoothed a little.
soft = np.dstack([nd.gaussian_filter(rgb[..., c], .8) for c in range(3)])
rgb = np.where(edge[..., None], soft, rgb)
alpha = np.clip(nd.gaussian_filter(mask.astype(float), .62) * 1.12 - .04, 0, 1)
out = np.dstack([np.clip(rgb, 0, 1), alpha])
dst = sys.argv[1] if len(sys.argv) > 1 else T + "horse_hair_cut.png"
Image.fromarray((out * 255 + .5).astype(np.uint8), "RGBA").save(dst, optimize=True)
print("RESULT mean", (tone[mask].mean() * 255).round(1), "covered", (alpha > .4).mean().round(4), "file", os.path.getsize(dst))
