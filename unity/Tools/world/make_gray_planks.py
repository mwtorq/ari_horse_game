"""Sun-silvered boards (B1984): piers, boardwalks, boats and old mine sheds drew the town's orange floor boards.

Takes Poly Haven's old_planks_02 (CC0), turns it so the boards run sideways like the town's other planks, and bleaches it
the way salt and sun do: most of the brown goes, the grain stays.  Writes town_wood_gray_diff.jpg and _nor.jpg.
Run from unity/:  python3 -I Tools/world/make_gray_planks.py <old_planks_02 diffuse .jpg> <old_planks_02 nor_gl .jpg>
"""
import sys
import numpy as np
from PIL import Image

OUT = "Assets/World/Art/Textures/Town/town_wood_gray_"
a = np.rot90(np.asarray(Image.open(sys.argv[1]).convert("RGB"), np.float32)) / 255
lum = a @ np.array([0.30, 0.59, 0.11], np.float32)
c = lum[..., None] + (a - lum[..., None]) * 0.42                          # the brown mostly gone
c = (c / lum.mean()) * np.array([0.505, 0.480, 0.445], np.float32)        # silver gray, a little warm
c = np.clip(c, 0, 1)
Image.fromarray((c * 255 + 0.5).astype(np.uint8)).save(OUT + "diff.jpg", quality=90)
n = np.rot90(np.asarray(Image.open(sys.argv[2]).convert("RGB"), np.float32)) / 127.5 - 1
n = np.stack([-n[..., 1], n[..., 0], n[..., 2]], -1)                      # a quarter turn to the left turns the slopes too
Image.fromarray(np.clip((n + 1) * 127.5 + 0.5, 0, 255).astype(np.uint8)).save(OUT + "nor.jpg", quality=90)
