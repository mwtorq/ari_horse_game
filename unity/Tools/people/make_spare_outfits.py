"""Other clothes for the background people who had none (B2313). The v1 and v2 pictures of the two boys and of four grown-ups were
copies of the first outfit, or nearly, so people in the same clothes walked and played side by side. This dyes the first outfit's cloth anew and keeps its folds,
seams and prints; skin, shoes and hair stay as they are.
B2328: make_outfit_variants.py told garments apart by color alone, which left 11 people half dyed (red blotches on a green jacket,
jeans part green, teal shoes), and four more wore the same outfit three times. Theirs are made here too. Run from unity/:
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


# ---- B2328 ----
box = lambda x0, x1, y0, y1: (x > x0) & (x < x1) & (y > y0) & (y < y1)
both = lambda x0, x1, y0, y1: box(x0, x1, y0, y1) | box(1 - x1, 1 - x0, y0, y1)          # the same piece left and right


def keep(name, a, mask):
    """Puts the first outfit's own pixels back in v1 and v2, where only a part (the shoes) was dyed by mistake."""
    for v in ("v1", "v2"):
        save(a * mask[..., None] + read(f"RB_{name}_body_{v}_col.jpg") * (1 - mask[..., None]), f"RB_{name}_body_{v}_col.jpg")


a, r, g, b, lum, x, y = sheet("f014")                                # dark suit: open shoes had turned teal and green
keep("f014", a, both(0.16, 0.315, -1, 0.31).astype(np.float32))

a, r, g, b, lum, x, y = sheet("m001")                                # dark shirt: shoes had turned blue
keep("m001", a, (both(0.20, 0.335, 0.69, 2)).astype(np.float32))

a, r, g, b, lum, x, y = sheet("m024")                                # track suit: white sneakers had turned green
keep("m024", a, (both(0.20, 0.40, 0.84, 2) & (r < 1.5 * g)).astype(np.float32))

a, r, g, b, lum, x, y = sheet("m022")                                # two-color sweatshirt: shoes had turned teal and blue
keep("m022", a, ((both(0.20, 0.335, 0.69, 2) | both(0.20, 0.44, 0.885, 2)) & (b < 1.3 * r + 8)).astype(np.float32))

a, r, g, b, lum, x, y = sheet("f015")                                # dark red wool jacket, brown trousers
jacket = (box(0.30, 0.70, -1, 0.835) | box(-1, 2, 0.27, 0.535)) & (r > 1.35 * g) & (lum > 14) & (lum < 110)
jacket = soft(a, jacket)
outfits("f015", a, [(jacket, (78, 84, 62))], [(jacket, (54, 66, 84))])

a, r, g, b, lum, x, y = sheet("f009")                                # long brown cardigan, white shirt, dark trousers
knit = (box(0.30, 0.70, -1, 0.93) | box(-1, 2, 0.28, 0.555)) & (r > b + 5) & (lum > 18) & (lum < 125) & (r < 1.62 * b + 6)
legs = both(-1, 0.30, 0.56, 2) & (lum > 14)
knit, legs = soft(a, knit), soft(a, legs)
outfits("f009", a, [(knit, (70, 80, 96))], [(knit, (104, 60, 62)), (legs, (62, 64, 72))])

a, r, g, b, lum, x, y = sheet("f006")                                # green T-shirt with a gray edge, pale jeans
tee = box(0.27, 0.73, -1, 0.90) & (g > r + 14)
jeans = both(-1, 0.335, 0.54, 2) & (lum > 30)
tee, jeans = soft(a, tee), soft(a, jeans)
outfits("f006", a, [(tee, (112, 142, 168))], [(tee, (168, 98, 98)), (jeans, (82, 98, 122))])

a, r, g, b, lum, x, y = sheet("m003")                                # ribbed tan sweater, dark trousers
knit = (box(0.31, 0.69, 0.04, 0.86) | (both(-1, 0.315, 0.43, 0.83) & ~both(0.235, 0.45, 0.69, 2))) & (lum > 52) & (r - b < 72)
knit = soft(a, knit)
outfits("m003", a, [(knit, (106, 110, 88))], [(knit, (88, 102, 126))])

a, r, g, b, lum, x, y = sheet("m009")                                # tan work vest over a green sweater
shoe = both(0.22, 0.43, 0.69, 2)
vest = box(0.265, 0.735, -1, 0.80) & ~(shoe & (y > 0.75)) & (r > g + 4) & (r > b + 18) & (lum > 42)
knit = (both(-1, 0.285, 0.43, 0.835) | box(0.30, 0.70, 0.45, 0.87)) & ~both(0.245, 0.43, 0.69, 2) & (g > r + 2) & (lum > 14)
vest, knit = soft(a, vest), soft(a, knit)
outfits("m009", a, [(vest, (118, 120, 96)), (knit, (98, 50, 46))], [(vest, (88, 98, 116)), (knit, (104, 102, 98))])

a, r, g, b, lum, x, y = sheet("m019")                                # blue T-shirt with a print, blue jeans
tee = (box(0.31, 0.69, -1, 0.90) | both(-1, 0.315, 0.43, 0.60)) & (b > r + 6) & ~((y < 0.16) & both(-1, 0.31, -1, 2))
jeans = both(-1, 0.315, -1, 0.445) & (lum > 24)
tee, jeans = soft(a, tee), soft(a, jeans)
outfits("m019", a, [(tee, (122, 60, 54)), (jeans, (70, 82, 104))], [(tee, (92, 104, 86))])

a, r, g, b, lum, x, y = sheet("f003")                                # blue-gray summer top, dark trousers
top = (y < 0.99) & (b > r + 5) & (lum > 30) & (box(0.28, 0.72, -1, 2) | box(-1, 2, 0.5, 0.56)) & ~box(0.44, 0.56, 0.37, 0.47)
top = soft(a, top)
outfits("f003", a, [(top, (152, 96, 98))], [(top, (116, 132, 106))])

a, r, g, b, lum, x, y = sheet("f005")                                # pink tweed jacket, blue shirt, jeans
jacket = (box(0.295, 0.705, -1, 0.80) | box(-1, 2, 0.265, 0.53)) & (r > b + 12) & (lum > 60)
jacket = soft(a, jacket)
outfits("f005", a, [(jacket, (104, 116, 138))], [(jacket, (158, 148, 126))])

a, r, g, b, lum, x, y = sheet("f018")                                # dark blue blouse, black skirt
blouse = (b > r + 10) & (box(0.30, 0.71, -1, 2) | box(-1, 2, 0.26, 0.51))
blouse = soft(a, blouse)
outfits("f018", a, [(blouse, (128, 66, 72))], [(blouse, (150, 146, 134))])

a, r, g, b, lum, x, y = sheet("m011")                                # red long-sleeved shirt
shirt = (box(0.31, 0.69, -1, 0.88) | both(-1, 0.32, 0.44, 0.855)) & (r > 2.0 * g) & (lum > 30)
shirt = soft(a, shirt)
outfits("m011", a, [(shirt, (98, 124, 146))], [(shirt, (108, 110, 84))])

a, r, g, b, lum, x, y = sheet("m012")                                # gray-green shirt, tan trousers
shirt = (box(0.265, 0.735, 0.13, 0.90) | both(-1, 0.32, 0.43, 0.85)) & (abs(r - b) < 24) & (lum > 34)
shirt = soft(a, shirt)
outfits("m012", a, [(shirt, (112, 84, 80))], [(shirt, (92, 110, 134))])
