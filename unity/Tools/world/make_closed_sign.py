"""The shops' CLOSED card (B1749): the OPEN card's twin (shop_goods.py), red on cream so the two tell apart from the street.

Run from unity/: python3 -I Tools/world/make_closed_sign.py
"""
import os
import sys

from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import sign_styles

W, H = 512, 350
RED, CREAM = (176, 34, 30), (245, 240, 228)

im = Image.new("RGB", (W, H), CREAM)
d = ImageDraw.Draw(im)
d.rectangle((14, 14, W - 15, H - 15), outline=RED, width=9)
size = 150
while d.textlength("CLOSED", font=sign_styles.font("bungeeinline", size)) > W - 70:
    size -= 2
d.text((W / 2, H / 2), "CLOSED", font=sign_styles.font("bungeeinline", size), fill=RED, anchor="mm")
im.save(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town", "town_closed_diff.png"))
