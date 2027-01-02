"""The cloth of the flags over some of the city's shops (B2394): the flag of the United States in sewn nylon, with its
seams, a canvas heading at the pole and a soft weave. Drawn from the flag's own public proportions; no picture is used.

    python3 -I unity/Tools/city/make_flag.py

Writes unity/Assets/CityLife/Art/Street_Flag.jpg: u along the fly from the pole, v up the pole.
"""
import math
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

S = 2                                                                  # drawn larger, then made smaller
W, H = 1000 * S, 600 * S
RED, WHITE, BLUE = (168, 30, 46), (232, 230, 224), (32, 42, 92)
im = Image.new('RGB', (W, H), WHITE)
d = ImageDraw.Draw(im)
stripe = H / 13
for k in range(0, 13, 2):
    d.rectangle((0, round(k * stripe), W, round((k + 1) * stripe) - 1), fill=RED)
cw, ch, head = W * 0.4, 7 * stripe, 0.016 * W
d.rectangle((0, 0, cw, ch - 1), fill=BLUE)
r = 0.0308 * H * 1.02
for row in range(9):
    for col in range(6 if row % 2 == 0 else 5):
        x = head + (cw - head) * (2 * col + (1 if row % 2 == 0 else 2)) / 12
        y = ch * (row + 1) / 10
        d.polygon([(x + (r if k % 2 == 0 else r * 0.382) * math.sin(math.pi * k / 5), y - (r if k % 2 == 0 else r * 0.382) * math.cos(math.pi * k / 5)) for k in range(10)], fill=(240, 239, 234))
d.rectangle((0, 0, head, H), fill=(214, 208, 194))               # the canvas heading
for y in (0.05, 0.95):
    d.ellipse((head / 2 - 7 * S, y * H - 7 * S, head / 2 + 7 * S, y * H + 7 * S), fill=(150, 120, 60))
a = np.asarray(im.resize((W // S, H // S), Image.LANCZOS), float)
h, w = a.shape[:2]
y, x = np.mgrid[0:h, 0:w]
shade = np.ones((h, w))
for k in range(1, 13):                                                 # a double row of stitches beside each seam
    s = y - k * h / 13
    shade -= 0.16 * np.exp(-(s / 0.9) ** 2) * (np.where(y < ch / S, x > cw / S, True))
    shade -= 0.07 * (np.abs(s - 4) < 0.7) * (x % 5 < 3) * (np.where(y < ch / S, x > cw / S, True))
shade -= 0.16 * np.exp(-((x - cw / S) / 0.9) ** 2) * (y < ch / S)
for off in (4, 9):                                                     # the hem at the fly end, sewn four times
    shade -= 0.10 * np.exp(-((x - (w - off)) / 0.8) ** 2)
rng = np.random.default_rng(2394)
slow = Image.fromarray((rng.random((9, 15)) * 255).astype('uint8')).resize((w, h), Image.BICUBIC)
shade *= 0.96 + 0.06 * np.asarray(slow, float) / 255                   # washed unevenly by sun and rain
shade *= 1 + 0.018 * np.sin(x * 2.4) * np.sin(y * 2.4) + rng.normal(0, 0.012, (h, w))
out = Image.fromarray(np.clip(a * shade[..., None], 0, 255).astype('uint8'))
out.save(os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../Assets/CityLife/Art/Street_Flag.jpg'), quality=90)
