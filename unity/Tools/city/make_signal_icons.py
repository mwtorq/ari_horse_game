"""The two pictures a walk/don't-walk head shows (B2056): an upraised hand (don't walk) and a walking person (walk),
white on black, side by side in one 256 x 128 picture. The CityLife/Signal shader tints them (orange hand, white
person) and lights the one the crossing's light cycle calls for. Also the street name blades on the signals' mast
arms: white names on street-sign green, as the town's blades (B521), in one 512 x 1024 sheet of 2 x 16 cells.

    python3 -I unity/Tools/city/make_signal_icons.py        (writes unity/Assets/CityLife/Art/Signal_Icons.png,
                                                          Street_Names.png and unity/Assets/CityLife/Data/street_names.json)

Street names follow the ones already on the world's signs at Main Street (make_world.py, B521): Main St is the
east-west street at grid row -2, and the avenues at columns -3, -2 and -1 are 2nd, 3rd and 4th Ave, so the avenues
count up eastward from 1st Ave at column -4. Columns and rows are CityLife's crossing grid (world = center + (i + 0.5,
j + 0.5) * 74 m).
"""
import json
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(HERE + '/../../Assets/CityLife/Art/Signal_Icons.png')
S = 4                                   # drawn at 4x, then scaled down for soft edges
W = 128 * S
im = Image.new('L', (2 * W, W), 0)
d = ImageDraw.Draw(im)


def rr(x0, y0, x1, y1, r):
    d.rounded_rectangle([x0 * S, y0 * S, x1 * S, y1 * S], radius=r * S, fill=255)


# the hand: a palm, four fingers and a thumb, upright, in the left half
rr(38, 62, 90, 112, 14)
for k, (x, top) in enumerate(((39, 22), (52, 14), (65, 16), (78, 26))):
    rr(x, top, x + 11, 80, 5.5)
pts = [(38, 86), (22, 64), (20, 56), (26, 52), (46, 70)]
d.line([(x * S, y * S) for x, y in pts], fill=255, width=11 * S, joint='curve')
for x, y in (pts[0], pts[-1], pts[1]):
    d.ellipse([(x - 5.5) * S, (y - 5.5) * S, (x + 5.5) * S, (y + 5.5) * S], fill=255)


# the walking person, in the right half, mid stride
def limb(pts, w):
    q = [((x + 128) * S, y * S) for x, y in pts]
    d.line(q, fill=255, width=int(w * S), joint='curve')
    for x, y in q:
        d.ellipse([x - w * S / 2, y - w * S / 2, x + w * S / 2, y + w * S / 2], fill=255)


d.ellipse([(128 + 56) * S, 8 * S, (128 + 74) * S, 26 * S], fill=255)             # head
limb([(64, 34), (60, 70)], 17)                                                  # body
limb([(62, 38), (48, 54), (40, 68)], 8)                                         # back arm
limb([(64, 38), (76, 52), (88, 60)], 8)                                         # front arm
limb([(60, 68), (50, 90), (36, 112)], 10)                                       # back leg
limb([(61, 68), (74, 90), (80, 114)], 10)                                       # front leg
limb([(80, 114), (88, 114)], 7)
limb([(36, 112), (30, 118)], 7)
im = im.filter(ImageFilter.GaussianBlur(S * 0.6)).resize((256, 128), Image.LANCZOS)
Image.merge('RGB', (im, im, im)).save(OUT)
print('made', OUT)


# ------------------------------------------------------------------ street name blades
def nth(n):
    return str(n) + ("th" if 10 <= n % 100 <= 20 else {1: "st", 2: "nd", 3: "rd"}.get(n % 10, "th"))


AVE_FROM, ST_FROM = -8, -8
AVENUES = ["Harbor Ave", "Riverside Ave", "Park Ave", "West End Ave"] + [nth(k) + " Ave" for k in range(1, 13)]   # columns -8 .. 7
STREETS = ["River St", "Bridge St", "Canal St", "Spring St", "Mill St", "Water St", "Main St", "Market St", "Union St",
           "Church St", "Oak St", "Maple St", "Cedar St", "Pine St", "Walnut St", "Chestnut St"]                  # rows -8 .. 7
assert AVENUES[-3 - AVE_FROM] == "2nd Ave" and AVENUES[-1 - AVE_FROM] == "4th Ave" and STREETS[-2 - ST_FROM] == "Main St"
FONT = os.path.normpath(HERE + '/../../Assets/Fonts/Resources/GameFont/Signika-Bold.ttf')
CW, CH = 256, 64
sheet = Image.new('RGB', (2 * CW, 16 * CH), (18, 104, 62))
names = AVENUES + STREETS
rng = np.random.default_rng(2056)
for k, name in enumerate(names):
    x0, y0 = (k % 2) * CW, (k // 2) * CH
    S2 = 4
    cell = Image.new('RGB', (CW * S2, CH * S2), (18, 104, 62))
    d = ImageDraw.Draw(cell)
    d.rounded_rectangle((5 * S2, 5 * S2, (CW - 6) * S2, (CH - 6) * S2), radius=5 * S2, outline=(246, 246, 242), width=2 * S2)
    # the number part and the word before the street kind in one size, the "St"/"Ave" a little smaller, as blades are lettered
    head, _, kind = name.rpartition(' ')
    size = 38 * S2
    while True:
        f, fk = ImageFont.truetype(FONT, size), ImageFont.truetype(FONT, int(size * 0.72))
        w1 = d.textlength(head + ' ', font=f); w2 = d.textlength(kind, font=fk)
        if w1 + w2 <= (CW - 26) * S2 or size <= 20 * S2:
            break
        size -= S2
    x = (CW * S2 - w1 - w2) / 2
    l, t, r, b = d.textbbox((0, 0), 'Hg', font=f)
    base = (CH * S2) / 2 + (b - t) * 0.32
    d.text((x, base), head + ' ', font=f, fill=(246, 246, 242), anchor='ls')
    d.text((x + w1, base), kind, font=fk, fill=(246, 246, 242), anchor='ls')
    cell = cell.resize((CW, CH), Image.LANCZOS)
    a = np.asarray(cell, np.float32)
    a *= 1 + rng.normal(0, 0.012, (CH, CW, 1))                  # a whisper of sheeting texture
    sheet.paste(Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)), (x0, y0))
sheet.save(os.path.normpath(HERE + '/../../Assets/CityLife/Art/Street_Names.png'))
with open(os.path.normpath(HERE + '/../../Assets/CityLife/Data/street_names.json'), 'w') as fh:
    json.dump({'avenueFrom': AVE_FROM, 'avenues': AVENUES, 'streetFrom': ST_FROM, 'streets': STREETS, 'columns': 2, 'rows': 16}, fh, indent=1)
print('made street names', len(names))
