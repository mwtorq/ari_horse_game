"""Paints the police horse's saddle cloth (B2147): navy quilting, a yellow stripe set in from the edge, and POLICE in the
back corner of each side. It was the plain white cloth in one color.

    python3 -I Tools/city/make_police_cloth.py          (from unity/)

Writes Assets/CityLife/Resources/CityLife/police_cloth.jpg. The cloth's own texture layout (Tools/blender/build_tack.py) is 16
repeats a meter, along the horse and across its back, so one picture over the span below lies once on the whole cloth;
CityLife.Police sets that span as the material's scale and offset (ClothSpan: keep the two the same).
"""
import json

import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy.ndimage import distance_transform_edt, gaussian_filter

U0, U1, V0, V1 = -7.70, 3.34, -7.74, 7.74                    # ClothSpan in CityLife.cs
W, H = 736, 1024
PX = W / (U1 - U0) * 16                                      # pixels a meter along the horse
S = 3

tack = json.load(open("Assets/Ranch/Data/tack_sets.json"))
pad = next(m for m in tack["meshes"] if m["name"] == "Pad")
uv = np.array(pad["uv"]).reshape(-1, 2)
v = np.array(pad["v"]).reshape(-1, 3)
faces = np.array(next(s for s in pad["subs"] if s["mat"] == "tack_pad")["t"]).reshape(-1, 3)
mask = Image.new("L", (W, H), 0)
d = ImageDraw.Draw(mask)
at = np.c_[(uv[:, 0] - U0) / (U1 - U0) * W, (1 - (uv[:, 1] - V0) / (V1 - V0)) * H]
for f in faces:
    d.polygon([tuple(at[i]) for i in f], fill=255, outline=255)
on = np.asarray(mask) > 0
edge = distance_transform_edt(on) / PX                       # meters in from the cloth's edge

rng = np.random.default_rng(2147)
y, x = np.mgrid[0:H, 0:W]
q = 0.036 * PX                                               # quilted diamonds, 3.6 cm
a, b = ((x + y) / q) % 1, ((x - y) / q) % 1
seam = np.minimum(np.minimum(a, 1 - a), np.minimum(b, 1 - b)) * q / np.sqrt(2)
stitch = np.where(((x / 3.2).astype(int)) % 2 == 0, 1.0, 0.75)
puff = 1 - 0.34 * np.exp(-(seam / 2.0) ** 2) * stitch - 0.10 * np.exp(-seam / 5)
weave = gaussian_filter(rng.normal(size=(H, W)), 0.6)
weave /= weave.std()
broad = gaussian_filter(rng.normal(size=(H, W)), 30)
broad /= broad.std()
cloth = np.array((34, 42, 70.0)) * (puff * (1 + 0.05 * weave + 0.04 * broad))[..., None]


def lay(col, over, amount):
    return col * (1 - amount[..., None]) + over * amount[..., None]


def band(lo, hi):
    return np.clip((edge - lo) * PX + .5, 0, 1) * np.clip((hi - edge) * PX + .5, 0, 1)


# A woven stripe, two rows of stitches along it, and a thin silver line that shines in headlights.
woven = 1 + 0.06 * weave + 0.04 * np.sin(x * 2.2) * np.sin(y * 2.2)
cloth = lay(cloth, np.array((206, 182, 44.0)) * woven[..., None], band(0.022, 0.050))
cloth = lay(cloth, np.array((178, 180, 182.0)) * woven[..., None], band(0.033, 0.039))
for e in (0.0245, 0.0475):
    cloth *= (1 - 0.30 * np.exp(-((edge - e) * PX / 0.9) ** 2) * stitch)[..., None]

# The word on each side, in the back corner: u runs toward the tail, and the back's middle is v = 0.
left = uv[:, 1][v[:, 0] > 0.15].mean() > 0                   # is the horse's left (+x, facing -y) at v > 0?
font = ImageFont.truetype("Assets/Fonts/Resources/GameFont/Signika-Bold.ttf", int(0.034 * PX * S * 1.35))
box = font.getbbox("POLICE")
word = Image.new("L", (box[2] - box[0] + 8, box[3] - box[1] + 8), 0)
ImageDraw.Draw(word).text((4 - box[0], 4 - box[1]), "POLICE", font=font, fill=255)
word = word.resize((word.width // S, word.height // S), Image.LANCZOS)
ink = np.zeros((H, W))
for side in (1, -1):                                         # 1: the horse's left, head at the viewer's left
    w = np.asarray(word, float) / 255
    if side < 0:
        w = w[:, ::-1]                                       # seen from the right the tail is at the left
    at_v = (1 if left else -1) * side                        # which end of v this side hangs at
    if at_v < 0:                                             # the picture's row grows as v falls, so here down is down
        rows = w
    else:
        rows = w[::-1]
    cu = W * (0.62 - U0) / (U1 - U0)                         # just inside the stripe at the back
    hang = 6.22 * at_v
    cv = (1 - (hang - V0) / (V1 - V0)) * H
    x0, y0 = int(cu - rows.shape[1] / 2), int(cv - rows.shape[0] / 2)
    ink[y0:y0 + rows.shape[0], x0:x0 + rows.shape[1]] = rows
cloth = lay(cloth, np.array((214, 214, 208.0)) * (1 + 0.04 * weave)[..., None], ink)

near = distance_transform_edt(~on, return_distances=False, return_indices=True)
cloth = cloth[near[0], near[1]]                              # the cloth's colors run on past its outline
Image.fromarray(np.clip(cloth, 0, 255).astype(np.uint8)).save("Assets/CityLife/Resources/CityLife/police_cloth.jpg", quality=92)
print("police_cloth.jpg", W, H, "left at v>0:", left)
