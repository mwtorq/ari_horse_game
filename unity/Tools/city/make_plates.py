"""License plates for the city's cars (B2049): four made-up plates in one 512 x 256 atlas (2 x 2), pale with dark
letters in the game font, a thin border, bolt holes and a little road grime at the bottom.

    python3 -I unity/Tools/city/make_plates.py        (from the repository root; a second)

Writes unity/Assets/CityLife/Art/Car_Plates.png. The numbers are invented, with no real state's name or design.
"""
import os
import random
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.normpath(HERE + "/../../Assets")
font = ImageFont.truetype(ASSETS + "/Fonts/Resources/GameFont/Signika-Bold.ttf", 48)
small = ImageFont.truetype(ASSETS + "/Fonts/Resources/GameFont/Signika-Regular.ttf", 18)
W, H = 256, 128
atlas = Image.new("RGB", (W * 2, H * 2))
rnd = random.Random(2049)
looks = [((236, 234, 226), (28, 44, 96)), ((240, 238, 228), (120, 24, 20)), ((226, 232, 236), (20, 40, 70)), ((242, 236, 210), (30, 30, 34))]
for k, (paper, ink) in enumerate(looks):
    p = Image.new("RGB", (W, H), paper)
    d = ImageDraw.Draw(p)
    d.rounded_rectangle((3, 3, W - 4, H - 4), 10, outline=ink, width=4)
    text = "".join(rnd.choice("ABCDEFGHJKLMNPRSTUVWXYZ") for _ in range(3)) + " " + "".join(rnd.choice("0123456789") for _ in range(4))
    d.text((W / 2, H / 2 + 6), text, font=font, fill=ink, anchor="mm")
    d.text((W / 2, 18), "HORSE COUNTRY", font=small, fill=ink, anchor="mm")
    for x in (40, W - 40):
        d.ellipse((x - 5, 12, x + 5, 22), fill=(120, 120, 118))
    # road grime, heaviest along the bottom edge
    g = Image.new("L", (W, H), 0)
    gd = ImageDraw.Draw(g)
    for y in range(H):
        gd.line((0, y, W, y), fill=int(70 * max(0.0, (y - H * 0.55) / (H * 0.45)) ** 1.5))
    noise = Image.effect_noise((W, H), 60).filter(ImageFilter.GaussianBlur(2))
    g = Image.composite(g, Image.new("L", (W, H), 0), noise.point(lambda v: 255 if v > 110 else 120))
    p = Image.composite(Image.new("RGB", (W, H), (70, 64, 56)), p, g.filter(ImageFilter.GaussianBlur(1.5)))
    atlas.paste(p, ((k % 2) * W, (k // 2) * H))
atlas.save(ASSETS + "/CityLife/Art/Car_Plates.png")
print("RESULT", atlas.size)
