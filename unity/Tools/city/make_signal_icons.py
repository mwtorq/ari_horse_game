"""The two pictures a walk/don't-walk head shows (B2056): an upraised hand (don't walk) and a walking person (walk),
white on black, side by side in one 256 x 128 picture. The CityLife/Signal shader tints them (orange hand, white
person) and lights the one the crossing's light cycle calls for.

    python3 -I unity/Tools/city/make_signal_icons.py        (writes unity/Assets/CityLife/Art/Signal_Icons.png)
"""
import os
from PIL import Image, ImageDraw, ImageFilter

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
