"""Opens the bright look's pine sprays into separate side twigs (B2160): each spray was one full fan with a round edge, so a
pine read as fish scales from a few yards off. Cuts ragged gaps between the side twigs that widen toward the tips; the
needles that stay are as they were. Marks the picture (PNG text boughs=1) and does nothing on a second run.
Run from unity/:  python3 -I Tools/style/open_boughs.py    then Tools/world/bake_far_trees.py PineA PineB
"""
import numpy as np
from PIL import Image, PngImagePlugin
from scipy import ndimage

P = "Assets/Style/Resources/Style/Tex/world_needle_atlas.png"
im = Image.open(P)
if im.text.get("boughs") == "1":
    raise SystemExit("already open")
a = np.array(im.convert("RGBA")).astype(np.float32)
T = 512
rng = np.random.default_rng(7)
y, x = np.mgrid[0:T, 0:T].astype(np.float32)
for r in range(2):
    for c in range(2):
        t = a[r * T:r * T + T, c * T:c * T + T]
        solid = t[..., 3] > 110
        rows = np.where(solid.any(1))[0]
        stem = np.median([np.where(solid[k])[0].mean() for k in rows[:60]])
        wob = ndimage.gaussian_filter(rng.standard_normal((T, T)), 7) * 7 * 7
        cut = np.zeros((T, T), np.float32)
        for side in (-1, 1):
            out = (x - stem) * side
            reach = np.array([max((np.where(solid[k])[0] - stem).max() if side > 0 else (stem - np.where(solid[k])[0]).max(), 1) if solid[k].any() else 1 for k in range(T)], np.float32)
            reach = ndimage.gaussian_filter1d(reach, 20)[:, None]
            f = np.clip(out / reach, 0, 1.3)                                  # 0 at the stem, 1 at the spray's edge
            q = y + 0.62 * out + wob * (0.3 + f)                              # twigs leave the stem rising toward the tip
            n, span = 7, rows[-1] + 0.62 * reach.max() * .8 - rows[0]
            marks = rows[0] + (np.arange(n) + rng.uniform(.25, .75, n)) * span / n
            for m in marks:
                wide = np.clip((f - .22) / .78, 0, 1.2) * span / n * rng.uniform(.62, .95)
                cut = np.maximum(cut, np.where((out > 0) & (np.abs(q - m) < wide / 2), 1, 0))
        # ragged edges: whole little twig ends stay or go
        grit = ndimage.gaussian_filter(rng.standard_normal((T, T)), 2.2)
        cut = (ndimage.gaussian_filter(cut, 3) + grit * 1.1) > .5
        t[..., 3] = np.where(cut & (np.abs(x - stem) > 7), 0, t[..., 3])
        lab, n = ndimage.label(t[..., 3] > 60, np.ones((3, 3)))               # no crumbs hanging in the air
        size = ndimage.sum_labels(np.ones_like(lab), lab, np.arange(n + 1))
        t[..., 3][(lab > 0) & (size[lab] < 260)] = 0
        print("cover %.2f -> %.2f" % (solid.mean(), (t[..., 3] > 110).mean()))
note = PngImagePlugin.PngInfo()
for k, v in im.text.items():
    note.add_text(k, v)
note.add_text("boughs", "1")
Image.fromarray(a.astype(np.uint8), "RGBA").save(P, pnginfo=note, optimize=True)
