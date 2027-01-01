"""Ragged feet for the grass tufts (B1984, build 3765: style-fall-lane, season-horse-summer).

Every tuft picture was filled solid along its bottom from one side to the other, so a tuft stood on the ground as a little
board with a ruler-straight edge: beside a path the lawn ended in steps like the edge of a doormat. Each tuft's foot now
rises toward its two ends and every few blades start at their own height, so the edge is broken like real grass.

  python3 -I Tools/ranch/tuft_feet.py            from unity/; every tuft picture of both looks, each only once (marked in the file)
Run again after a script that draws one of these pictures anew.
"""
import os

import numpy as np
from PIL import Image, PngImagePlugin

DIRS = ["Assets/Ranch/Art/Textures", "Assets/Rider/Resources/Seasons", "Assets/Style/Resources/Style/Tex"]
COLS, ROWS = 4, 2


def steps(rng, width, n):
    """A random height for each of n bundles of blades across a tuft, with narrow slopes between them."""
    at = np.sort(rng.uniform(0, width, n))
    return rng.uniform(0, 1, n + 1)[np.searchsorted(at, np.arange(width))]


for folder in DIRS:
    for name in sorted(os.listdir(folder)):
        if not (name.startswith("ground_tuft") and name.endswith("_atlas.png")):
            continue
        path = os.path.join(folder, name)
        im = Image.open(path)
        if im.text.get("feet"):
            continue
        a = np.asarray(im.convert("RGBA")).copy()
        h, w = a.shape[0] // ROWS, a.shape[1] // COLS
        for row in range(ROWS):
            for col in range(COLS):
                rng = np.random.default_rng(row * 7 + col + 3)                # the same feet in every season
                x = np.abs(np.linspace(-1, 1, w))
                foot = 0.16 * steps(rng, w, 9) + 0.10 * steps(rng, w, 34) + 0.34 * np.clip((x - 0.45) / 0.55, 0, 1) ** 2
                up = (h - 1 - np.arange(h))[:, None] / h
                tile = a[row * h:(row + 1) * h, col * w:(col + 1) * w]
                tile[..., 3] = np.where(up < foot[None], 0, tile[..., 3])
        note = PngImagePlugin.PngInfo()
        for k, v in im.text.items():
            note.add_text(k, v)
        note.add_text("feet", "ragged")
        Image.fromarray(a, "RGBA").save(path, pnginfo=note, optimize=True)
        print(path)
