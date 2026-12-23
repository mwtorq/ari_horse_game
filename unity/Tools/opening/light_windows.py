"""Dusk window lights for the opening's city view (B587 follow-up): finds window panes in the backplate's
building fronts (small dark rectangles under the skyline) and lights about a fifth of them warm, as offices
and flats would be at dusk. Run on composite_city.py's output (make_backplate.py, then the water towers; not on an already lit copy):

  python3 -I light_windows.py <in.jpg> <out.jpg> [fraction=0.22] [seed=7]

Needs numpy, scipy, Pillow.
"""
import sys
import numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage

src, dst = sys.argv[1], sys.argv[2]
frac = float(sys.argv[3]) if len(sys.argv) > 3 else 0.36
rng = np.random.default_rng(int(sys.argv[4]) if len(sys.argv) > 4 else 7)

img = Image.open(src).convert('RGB')
a = np.asarray(img).astype(np.float32) / 255.0
H, W = a.shape[:2]
lum = a @ np.array([0.2126, 0.7152, 0.0722], np.float32)

# Sky: bright and smooth, connected to the top edge. Everything else is buildings.
smooth = np.asarray(Image.fromarray((lum * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(6))).astype(np.float32) / 255.0
var = np.abs(lum - smooth)
skyish = (lum > 0.42) & (np.asarray(Image.fromarray((var * 255).clip(0, 255).astype(np.uint8)).filter(ImageFilter.MaxFilter(9))) < 18)
lab, _ = ndimage.label(skyish)
top = set(np.unique(lab[0])) - {0}
sky = np.isin(lab, list(top))
sky = ndimage.binary_dilation(sky, iterations=6)

# Window panes: clearly darker than their surroundings, in building areas, window-sized blobs.
local = np.asarray(Image.fromarray((lum * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(10))).astype(np.float32) / 255.0
dark = (lum < local * 0.78) & ~sky
dark = ndimage.binary_opening(dark, iterations=1)
lab, n = ndimage.label(dark)
objs = ndimage.find_objects(lab)
lit = np.zeros((H, W), np.float32)
chosen = 0
for i, sl in enumerate(objs, start=1):
    if sl is None:
        continue
    h = sl[0].stop - sl[0].start
    w = sl[1].stop - sl[1].start
    area = int((lab[sl] == i).sum())
    if not (7 <= h <= 46 and 5 <= w <= 40 and 40 <= area <= 1400):
        continue
    if area < 0.65 * h * w or h > 4.5 * w or w > 4.5 * h:       # roughly rectangular, not a long seam
        continue
    if rng.random() > frac:
        continue
    m = (lab[sl] == i).astype(np.float32)
    lit[sl] = np.maximum(lit[sl], m * rng.uniform(0.55, 1.0))
    chosen += 1

# Soft edges and a faint glow, then a warm light blended in (keeps the pane's own texture).
core = np.asarray(Image.fromarray((lit * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8))).astype(np.float32) / 255.0
glow = np.asarray(Image.fromarray((lit * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(5))).astype(np.float32) / 255.0
warm = np.array([1.0, 0.74, 0.42], np.float32)
tone = rng.uniform(0.9, 1.1)
light = core[..., None] * warm * 0.95 * tone + glow[..., None] * warm * 0.22
out = 1.0 - (1.0 - a) * (1.0 - light)              # screen blend
Image.fromarray((out.clip(0, 1) * 255 + 0.5).astype(np.uint8)).save(dst, quality=92)
print(f'lit {chosen} window panes of {n} dark blobs; sky {sky.mean():.0%} of the frame')
