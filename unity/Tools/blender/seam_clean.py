"""Takes the outlines of the Paint horse's patches out of the one-color coats (B1317).

The one-color coats were made from the pinto texture by evening out its brown and white patches. A thin line and a small
step in shade stayed where each patch had ended, and showed on necks, barrels and legs. This finds the patch borders in
the pinto texture, smooths the plain gray coat across them, and gives every coat the same correction, as strongly as
the coat carries the marks, so its own dapples, soot and markings stay.

    python3 Tools/blender/seam_clean.py Assets/Ranch/Art/Textures/horse_coat_diff.jpg \
        Assets/Breeds/Art/Textures/horse_coat_gray.jpg <coat.jpg> [<coat.jpg> ...] [--out folder]

Coats without the marks (the pintos, the spotted coats) are left as they are. Clean the gray itself last, in its own
run, because the others are measured against it. Needs numpy and Pillow; not part of the build.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageFilter

args = sys.argv[1:]
out = None
if "--out" in args:
    k = args.index("--out"); out = args[k + 1]; del args[k:k + 2]
S = 1024
CORE, REACH = 5, 20          # pixels: the line itself, and how far the step in shade is eased out


def blur(a, r):
    """Gaussian blur of a float image (Pillow's is 8-bit only for these sizes)."""
    n = int(r * 3) + 1
    k = np.exp(-0.5 * (np.arange(-n, n + 1) / r) ** 2); k /= k.sum()
    for ax in (0, 1):
        p = np.pad(a, [(n, n) if i == ax else (0, 0) for i in range(2)], mode="edge")
        a = np.apply_along_axis(lambda v: np.convolve(v, k, "valid"), ax, p)
    return a


def light(im): return np.asarray(im.convert("L"), float) + 1.0


pinto = np.asarray(Image.open(args[0]).convert("RGB").resize((S, S), Image.LANCZOS).filter(ImageFilter.MedianFilter(7)), float)
white = (pinto.min(2) > 95) & (pinto.max(2) - pinto.min(2) < 60)
edge = np.zeros((S, S), bool)
edge[1:] |= white[1:] != white[:-1]; edge[:, 1:] |= white[:, 1:] != white[:, :-1]
near = lambda r: np.asarray(Image.fromarray((edge * 255).astype(np.uint8)).filter(ImageFilter.MaxFilter(2 * r + 1))) > 0
core, zone = near(CORE), near(REACH)

g = np.log(light(Image.open(args[1]).convert("RGB").resize((S, S), Image.LANCZOS)))
keep = (~core).astype(float)
fill = blur(g * keep, 7) / np.maximum(blur(keep, 7), 1e-4)          # the shade on both sides, carried over the line
soft = blur(np.where(core, fill, g), 9)                              # and eased from one side to the other
grain = g - blur(np.where(core, fill, g), 2.5)
target = np.where(core, soft, soft + grain)
w = np.clip(blur(near(REACH // 2).astype(float), 5), 0, 1)
# Real edges stay: dark legs, the muzzle, and the borders between the pieces of the texture, where the shade jumps.
calm = Image.fromarray((np.clip((blur(g, 3) - 3) / 2.6, 0, 1) * 255).astype(np.uint8))
step = (np.asarray(calm.filter(ImageFilter.MaxFilter(25)), float) - np.asarray(calm.filter(ImageFilter.MinFilter(25)), float)) / 255 * 2.6
w = w * np.clip((0.42 - blur(step, 4)) / 0.14, 0, 1)
corr = (target - g) * w
print("RESULT borders", int(edge.sum()), "zone %.1f%%" % (zone.mean() * 100), "correction up to %.2f" % np.abs(corr).max())
if os.environ.get("DEBUG"): Image.fromarray((np.clip(corr + .5, 0, 1) * 255).astype(np.uint8)).save(os.environ["DEBUG"])

hp = lambda a: a - blur(a, 4)
hg = hp(g)
for path in args[2:]:
    im = Image.open(path).convert("RGB")
    if im.size != (S, S):
        print("RESULT skipped", os.path.basename(path), "size", im.size); continue
    h = hp(np.log(light(im)))
    a, b = hg[core], h[core]
    like = float(np.corrcoef(a, b)[0, 1]); much = float((a @ b) / (a @ a))
    if like < 0.45:
        print("RESULT left as is", os.path.basename(path), "%.2f" % like); continue
    px = np.asarray(im, float)
    power = np.full((S, S), min(much, 1.3))
    mark = (px.min(2) > 185) & (px.max(2) - px.min(2) < 45)          # white markings carry the marks more faintly
    if 0.02 < mark[core].mean() < 0.7:
        a, b = hg[core & mark], h[core & mark]
        faint = float(np.clip((a @ b) / (a @ a), 0, 1.3))
        m = blur(mark.astype(float), 2)
        power = power * (1 - m) + faint * m
    px = px * np.exp(corr * power)[..., None]
    dst = os.path.join(out, os.path.basename(path)) if out else path
    Image.fromarray(np.clip(px, 0, 255).astype(np.uint8)).save(dst, quality=91)
    print("RESULT cleaned", os.path.basename(path), "likeness %.2f strength %.2f" % (like, much))
