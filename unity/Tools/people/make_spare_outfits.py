"""Other clothes for the background people who had none (B2313). The v1 and v2 pictures of the two boys and of four grown-ups were
copies of the first outfit, or nearly, so people in the same clothes walked and played side by side. This dyes the first outfit's cloth anew and keeps its folds,
seams and prints; skin, shoes and hair stay as they are. Run from unity/:
python3 -I Tools/people/make_spare_outfits.py Assets/People/Art/Textures
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy.ndimage import binary_dilation, gaussian_filter, median_filter

D = sys.argv[1]
OUT = sys.argv[2] if len(sys.argv) > 2 else D


def read(name):
    return np.asarray(Image.open(os.path.join(D, name)).convert("RGB"), np.float32)


def soft(a, mask, wide=1.0):
    """The cloth's mask with a soft rim, run out over the black around each piece so that no old color is left on a seam."""
    full = median_filter(mask.astype(np.uint8), 5) > 0
    rim = binary_dilation(a.max(-1) < 22, iterations=5) & (a.min(-1) < 110)          # not the white shoes
    full |= binary_dilation(full, iterations=7) & rim
    return np.clip(gaussian_filter(full.astype(np.float32), wide), 0, 1)[..., None]


def dye(a, mask, color, strength=1.0):
    """The cloth in another color: its light and dark carried over, a little of its own color left in."""
    lum = a @ np.array([0.30, 0.59, 0.11], np.float32)
    mean = lum[mask[..., 0] > 0.9].mean()
    f = np.clip(lum / mean, 0, 1.75)[..., None] ** strength
    return a * (1 - mask) + np.clip(np.array(color, np.float32) * f, 0, 245) * mask


def save(a, name):
    Image.fromarray(np.clip(a + 0.5, 0, 255).astype(np.uint8)).save(os.path.join(OUT, name), quality=93, subsampling=0)
    print("made ->", name, a.shape)


a = read("RB_cm001_body_col.jpg")                                   # blue sweater with a print, pale jeans
h, w = a.shape[:2]
y, x = np.mgrid[0:h, 0:w] / h
r, g, b = a[..., 0], a[..., 1], a[..., 2]
top = (y < 0.86) & (((x > 0.30) & (x < 0.70)) | ((y > 0.42) & (y < 0.845)))
knit = top & (b > r + 22)
legs = (y < 0.435) & ((x < 0.305) | (x > 0.685)) & (a.mean(-1) > 22)
knit, legs = soft(a, knit), soft(a, legs)
save(dye(dye(a, knit, (116, 40, 42), 1.0), legs, (128, 114, 92), 0.9), "RB_cm001_body_v1_col.jpg")
save(dye(dye(a, knit, (72, 92, 66), 1.0), legs, (64, 70, 84), 0.9), "RB_cm001_body_v2_col.jpg")

a = read("RB_cm012_body_col.jpg")                                   # orange shirt with a number, dark shorts
h, w = a.shape[:2]
y, x = np.mgrid[0:h, 0:w] / h
r, g, b = a[..., 0], a[..., 1], a[..., 2]
body = (x > 0.312) & (x < 0.685) & (y < 0.90)
sleeve = (y > 0.41) & (y < 0.63) & ~body & (((r > 78) & (r > 1.55 * g)) | ((y > 0.575) & (y < 0.618) & (r > 30)))
collar = (((x - 0.5) / 0.085) ** 2 + ((y - 0.475) / 0.075) ** 2 < 1) & ~((r > 105) & (r > 1.6 * g))
cloth = ((body & ~collar & (r > g + 14) & (r > 52)) | sleeve)
shorts = (y < 0.225) & ~body & (a.mean(-1) > 18)
cloth, shorts = soft(a, cloth), soft(a, shorts)
save(dye(dye(a, cloth, (44, 62, 96), 1.0), shorts, (112, 104, 88), 0.9), "RB_cm012_body_v1_col.jpg")
save(dye(dye(a, cloth, (74, 104, 84), 1.0), shorts, (58, 66, 80), 0.9), "RB_cm012_body_v2_col.jpg")


def sheet(name):
    """A picture, its channels, its brightness and where each pixel is, from 0 to 1."""
    a = read(f"RB_{name}_body_col.jpg")
    y, x = np.mgrid[0:a.shape[0], 0:a.shape[1]] / a.shape[0]
    return a, a[..., 0], a[..., 1], a[..., 2], a.mean(-1), x, y


def outfits(name, a, *looks):
    """looks: for v1 and v2, the (mask, color) pairs."""
    for k, look in enumerate(looks):
        out = a
        for mask, color in look:
            out = dye(out, mask, color)
        save(out, f"RB_{name}_body_v{k + 1}_col.jpg")


a, r, g, b, lum, x, y = sheet("m002")                                # striped shirt, khaki shorts
sides = (x < 0.305) | (x > 0.69)
neck = ((x - 0.5) / 0.062) ** 2 + ((y - 0.465) / 0.05) ** 2 < 1
tee = ((x > 0.322) & (x < 0.678) & (y > 0.015) & (y < 0.862) & ~(neck & (lum < 120)) & ~((y > 0.845) & (lum < 60))) | (sides & (y > 0.43) & (y < 0.62) & (r - b < 32) & (lum > 30))
shorts = sides & (y < 0.25) & (lum > 24)
shorts &= ~((y > 0.236) & (r > 1.5 * g))
tee, shorts = soft(a, tee), soft(a, shorts)
outfits("m002", a, [(tee, (122, 136, 152)), (shorts, (70, 76, 90))], [(tee, (156, 142, 108)), (shorts, (98, 100, 98))])

a, r, g, b, lum, x, y = sheet("f016")                                # brown jacket and skirt
shoes = (y < 0.215) & (((x > 0.17) & (x < 0.315)) | ((x > 0.685) & (x < 0.83)))
suit = (y < 0.82) & ~shoes & (lum > 20) & (r < 150) & (r < 1.45 * b + 4) & ~((y > 0.725) & ((x < 0.3) | (x > 0.69)))
suit = soft(a, suit)
outfits("f016", a, [(suit, (60, 67, 82))], [(suit, (90, 60, 62))])

a, r, g, b, lum, x, y = sheet("m023")                                # tan jacket, black trousers
sides = (x < 0.305) | (x > 0.69)
trousers = sides & (y > 0.04) & (y < 0.445) & (lum > 24) & ~((y > 0.415) & (lum > 72))
feet = (y > 0.70) & (((x > 0.215) & (x < 0.315)) | ((x > 0.685) & (x < 0.785)))
jacket = ~trousers & ~feet & (y < 0.885) & ~(sides & (y < 0.415)) & ~(sides & (y > 0.835) & (r > 1.35 * b)) & (lum > 48) & (r - b < 48)
trousers, jacket = soft(a, trousers), soft(a, jacket)
outfits("m023", a, [(jacket, (98, 102, 82)), (trousers, (104, 92, 74))], [(jacket, (78, 88, 104))])

a, r, g, b, lum, x, y = sheet("f012")                                # dark gray hoodie
body = ((x > 0.315) & (x < 0.685) & (y < 0.825)) | ((y > 0.27) & (y < 0.505)) | ((y > 0.825) & (x > 0.28) & (x < 0.72))
hoodie = body & (lum > 26) & (lum < 125) & (r < 1.35 * b + 6) & (b < r + 16) & ~((y < 0.285) & ((x < 0.33) | (x > 0.67)))
hoodie = soft(a, hoodie)
outfits("f012", a, [(hoodie, (92, 48, 54))], [(hoodie, (56, 82, 88))])
