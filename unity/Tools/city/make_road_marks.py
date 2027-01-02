"""The painted marks of the city's curb lanes (B2423): Assets/CityLife/Art/Road_Marks.png, see-through where the paint is gone.

    python3 -I Tools/city/make_road_marks.py [out.png]      (from unity/; needs numpy, scipy and Pillow)

1024 x 1024. Top half: eight pieces of line, 4 m long and 11 cm wide in a strip of 16 cm, more worn from the bottom one up.
Bottom half: BUS on the left and STOP on the right, each 1.8 m across and 2.4 m along the street, drawn long as road lettering is,
because a driver sees it at a low angle. CityLifeBuild.LaneMarks lays them. Lettering: Signika Bold, the game's own font.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy import ndimage as ndi

HERE = os.path.dirname(os.path.abspath(__file__)); A = os.path.normpath(HERE + "/../../Assets")
N = 1024


def noise(sx, sy, seed):
    n = ndi.gaussian_filter(np.random.default_rng(seed).standard_normal((N, N)).astype(np.float32), (sy, sx), mode="wrap")
    return (n - n.mean()) / n.std()


g = np.asarray(Image.open(A + "/World/Art/Textures/Town/city_asphalt_diff.jpg").convert("L").resize((N, N), Image.LANCZOS), np.float32)
grain = g - ndi.gaussian_filter(g, 9, mode="wrap"); grain /= grain.std()
Y, X = np.mgrid[0:N, 0:N].astype(np.float32)

shape = np.zeros((N, N), np.float32); wear = np.full((N, N), 0.45, np.float32)
for k in range(8):                                                           # the lines, from the middle of the picture up
    mid = 512 - 64 * k - 32
    half = 22 + 1.2 * ndi.gaussian_filter1d(np.random.default_rng(k).standard_normal(N), 30, mode="wrap") * 5
    shape = np.maximum(shape, np.clip(half[None, :] - np.abs(Y - mid) + 0.5, 0, 1) * (np.abs(Y - mid) < 32))
    wear = np.where(np.abs(Y - mid) < 32, 0.15 + 0.085 * k, wear)
font = ImageFont.truetype(A + "/Fonts/Resources/GameFont/Signika-Bold.ttf", 400)
for i, word in enumerate(("BUS", "STOP")):
    box = font.getbbox(word); im = Image.new("L", (box[2] - box[0], box[3] - box[1]))
    ImageDraw.Draw(im).text((-box[0], -box[1]), word, font=font, fill=255)
    w = 400 if word == "BUS" else 470                                        # of 512
    im = im.resize((w, 470), Image.LANCZOS)
    x = 512 * i + (512 - w) // 2
    shape[533:533 + 470, x:x + w] = np.asarray(im, np.float32) / 255

big, mid = noise(60, 50, 1), noise(14, 12, 2)
left = 1.62 - 1.9 * wear - 0.34 * big * (0.35 + wear) - 0.30 * mid * (0.3 + wear) - 0.52 * grain * (0.45 + 0.75 * wear)
a = np.clip(left * 1.5 + 0.35, 0, 1) * shape
# dirt ground into the paint, as the crosswalks' (make_crosswalk_paint.py)
v = 0.655 + 0.035 * noise(40, 40, 5) + 0.03 * noise(3, 3, 6) - 0.10 * wear
rgb = np.clip(np.dstack((v * 1.0, v * 0.995, v * 0.95)), 0, 1)
rgb[a < 0.004] = (0.59, 0.585, 0.555)                                        # one color under the holes, for a small file
out = np.dstack((rgb, a))
path = sys.argv[1] if len(sys.argv) > 1 else A + "/CityLife/Art/Road_Marks.png"
Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGBA").save(path, optimize=True)
