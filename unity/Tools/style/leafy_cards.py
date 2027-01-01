"""The bright look's summer leaf cards (B1984): real leaves, as its fall crowns already had.

Each card was a painted green puff, so a tree up close was a head of lettuce (build 3756, style-streets-gull and
style-yard). Now each cell holds the everyday look's own leaf sprays, several deep: shaded sprays turned at the back, a
lit one in front, so a crown is as full as before. The average color stays what it was, so the light needs no change.
Run from unity/:  python3 -I Tools/style/leafy_cards.py
"""
import numpy as np
from PIL import Image

SRC = "Assets/Ranch/Art/Textures/foliage_leaf_atlas.png"
OUT = "Assets/Style/Resources/Style/Tex/foliage_leaf_atlas.png"
MEAN = np.array([79., 110., 52.])

src = Image.open(SRC).convert("RGBA")
S = src.size[0] // 2
cells = [src.crop((x * S, y * S, x * S + S, y * S + S)) for y in (0, 1) for x in (0, 1)]


def spray(k, turn, scale, shade, tint):
    """One spray, turned about its own middle, smaller and darker the farther back it is."""
    im = cells[k % 4]
    size = int(S * scale)
    im = im.resize((size, size), Image.LANCZOS).rotate(turn, Image.BICUBIC)
    a = np.asarray(im, float)
    rgb = a[..., :3] * shade * np.array(tint)
    layer = np.zeros((S, S, 4))
    o = (S - size) // 2
    layer[o:o + size, o:o + size] = np.dstack([rgb, a[..., 3]])
    return layer


sheet = np.zeros((2 * S, 2 * S, 4))
for c in range(4):
    out = np.zeros((S, S, 4))
    for k, turn, scale, shade, tint in (
            (c + 1, 23 + 40 * c, 0.84, 0.46, (0.90, 1.0, 1.05)), (c + 2, 157 + 31 * c, 0.90, 0.60, (0.94, 1.0, 1.02)),
            (c + 3, 75 + 53 * c, 0.94, 0.80, (1.0, 1.0, 1.0)), (c, 0, 1.0, 1.06, (1.02, 1.0, 0.98))):
        top = spray(k, turn, scale, shade, tint)
        t = top[..., 3:] / 255
        out[..., :3] = top[..., :3] * t + out[..., :3] * (1 - t)
        out[..., 3:] = 255 * (t + out[..., 3:] / 255 * (1 - t))
    y, x = divmod(c, 2)
    sheet[y * S:y * S + S, x * S:x * S + S] = out
solid = sheet[..., 3] > 128
gain = MEAN / sheet[solid][:, :3].mean(0)
sheet[..., :3] *= gain
sheet[..., 2] = np.minimum(sheet[..., 2], 0.62 * sheet[..., 1])        # the sky on a shiny leaf: pale, not blue
# under the clear parts: the average leaf color, so the small pictures far off get no dark rim
far = sheet[..., 3] < 8
sheet[far, :3] = MEAN
Image.fromarray(np.clip(sheet + .5, 0, 255).astype(np.uint8), "RGBA").save(OUT, optimize=True)
print("leaf cards: cover %.2f, gain %s" % (solid.mean(), gain.round(2)))
