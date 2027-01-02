"""Real moss for the wet rock at the Hidden Falls, old headstones and fallen logs (B1984): it was one flat green.

Takes the crack-free strip of Poly Haven's moss_wood (CC0), blends its borders so it repeats without a seam, evens out its
big light and dark areas, and sets its average to the olive the game already used.  Writes town_moss_diff.jpg (512).
Run from unity/:  python3 -I Tools/world/make_moss.py <moss_wood diffuse .jpg, 1k>
"""
import sys
import numpy as np
from PIL import Image, ImageFilter

N, B = 236, 52
im = Image.open(sys.argv[1]).convert("RGB")
a = np.asarray(im.crop((336, 400, 336 + N + B, 400 + N + B)), np.float32)
low = np.asarray(im.filter(ImageFilter.GaussianBlur(40)).crop((336, 400, 336 + N + B, 400 + N + B)), np.float32)
a = a - low * 0.85
w = np.linspace(0, 1, B, dtype=np.float32)
a[:, :B] = a[:, :B] * w[None, :, None] + a[:, N:] * (1 - w)[None, :, None]    # the left border runs on from the right one
a = a[:, :N]
a[:B] = a[:B] * w[:, None, None] + a[N:] * (1 - w)[:, None, None]
a = a[:N]
a = (a - a.mean((0, 1))) * 1.25 + np.array([80, 97, 44], np.float32)
out = Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))
wide = Image.new("RGB", (N * 3, N * 3))
for i in range(9):
    wide.paste(out, (i % 3 * N, i // 3 * N))
k = 512 / N
wide.resize((1536, 1536), Image.LANCZOS).crop((512, 512, 1024, 1024)).save("Assets/World/Art/Textures/Town/town_moss_diff.jpg", quality=90)
