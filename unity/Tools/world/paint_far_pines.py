"""RETIRED: Tools/world/bake_far_trees.py makes the far pines from the pine models now (B2160).
Far pines in the color of the pines up close (B1984, build 3748).

The far-tree pictures are rendered from the tree models, so the game lights a picture that already holds the render's
own shade: the two pine pictures came out near black and gray (mean 22, 30, 21 against 33, 59, 30 for the needles
themselves), and the picture of a pine from above was one dark blot. A pine forest seen from a ridge is made almost
wholly of these pictures, so it read as a near-black slab with a few green pines (the full models) standing in it.

This sets the tones of the pine tiles of world_impostor_atlas.png in place, for the side views and the views from above:
the rendered needles, boughs and gaps stay as they are, and their light and dark is spread over the greens the needles
have up close. (An earlier version drew tiers of boughs inside the outline; they read as a screw thread.)

build_world_art.py runs it after rendering. By hand, from unity/:
    python3 -I Tools/world/paint_far_pines.py Assets/World/Art/Textures/world_impostor_atlas.png
Then the bright look's copy: python3 -I Tools/style/paint_far_trees.py Assets/World/Art/Textures Assets/Style/Resources/Style/Tex --far-only
Only the order of light and dark is read from the tiles, so running it twice changes nothing.
The spring, fall and winter copies (Assets/Rider/Resources/Seasons/world_impostor_<season>_atlas.png, made by
Tools/seasons/make_season_trees.py) hold the same four pine tiles unchanged: rerun that script, or copy the tiles across.
"""
import sys

import numpy as np
from PIL import Image

COLS, ROWS = 4, 2                      # as in build_world_art.py: side views in the top half, views from above below
PINES = (5, 6)                         # PineA, PineB in its KINDS list
# The needles' own greens (world_needle_atlas.png: 10th percentile, mean, 90th percentile), from deep shade to lit tips.
RAMP = np.array([(12, 24, 13), (20, 38, 20), (30, 55, 28), (44, 72, 36), (62, 92, 46)], np.float32)
FILL = (26, 47, 25)                    # the color clear texels carry, so small mip levels show no dark fringe


def ramp(t):
    """0..1 onto the needle greens, smoothly."""
    x = np.clip(t, 0, 1) * (len(RAMP) - 1)
    i = np.minimum(x.astype(int), len(RAMP) - 2)
    f = (x - i)[..., None]
    return RAMP[i] * (1 - f) + RAMP[i + 1] * f


def toned(tile):
    """The rendered picture with its own needles kept and its tones spread evenly over the needle greens, darkest needle to
    deep shade, brightest to lit tip. Only the order of the tones is used, so running it again gives the same picture."""
    a = np.asarray(tile, np.float32)
    al = a[..., 3]
    m = al > 128
    if not m.any():
        return tile
    lum = a[..., :3] @ np.array([0.30, 0.59, 0.11], np.float32)
    bark = (a[..., 0] > a[..., 1] * 1.05) & m
    crown = m & ~bark
    order = np.sort(lum[crown])
    out = ramp(np.searchsorted(order, lum, side="right") / len(order))
    if bark.any():                                                # the trunk: its own bark, as bright as bark in open shade
        tone = lum / max(float(np.median(lum[bark])), 1.0)
        out = np.where(bark[..., None], np.array((66, 56, 46), np.float32) * np.clip(tone, 0.45, 1.7)[..., None], out)
    out[~m] = FILL
    return Image.fromarray(np.dstack([out, al[..., None]]).clip(0, 255).astype(np.uint8), "RGBA")


def paint(path):
    atlas = Image.open(path).convert("RGBA")
    n = atlas.size[0] // COLS
    for i in PINES:
        c, r_ = i % COLS, i // COLS
        box = (c * n, r_ * n, (c + 1) * n, (r_ + 1) * n)
        atlas.paste(toned(atlas.crop(box)), box)
        box = (c * n, (ROWS + r_) * n, (c + 1) * n, (ROWS + r_ + 1) * n)
        atlas.paste(toned(atlas.crop(box)), box)
    atlas.save(path)
    print("far pines painted ->", path)


if __name__ == "__main__":
    paint(sys.argv[1])
