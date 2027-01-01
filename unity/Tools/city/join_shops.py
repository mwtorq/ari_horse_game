"""Every shop behind the windows of the plain city buildings on one picture (B2230).

    python3 -I Tools/city/join_shops.py        (from unity/, a second)

A building had one kind of shop, so the same shelves stood in every window along a street. The three rooms that
render_shop_inside.py makes (Tools/city/shop_rooms) now share one sheet, and build_town_art.shop_sign_uvs gives each window its
own: pantry, clothes or home, next to one another, slid along and now and then mirrored. One material and one picture do the
work of three. From the top of the 2048 x 2048 sheet, each row of signs 86 high: six rows of two name boards (four a shop),
a row of eleven square signs, and from 608 on the rooms, 480 rows each, 0.5 m to 2.9 m over the building's foot.
Writes Assets/World/Art/Textures/Town/city_shops.jpg.
"""
from PIL import Image

HERE, OUT = "Tools/city/shop_rooms/city_shop_%s.jpg", "Assets/World/Art/Textures/Town/city_shops.jpg"
ROW, ROOMS, TALL, PZ = 86, 608, 480, 200
SQUARES = ((0, 3, 7, 6), (0, 1, 2, 3), (0, 1, 3))                       # of each shop's eleven, the ones that go on the sheet

im = Image.new("RGB", (2048, 2048), (60, 48, 38))
n = 0
for k, shop in enumerate(("inside", "clothes", "home")):
    old = Image.open(HERE % shop).convert("RGB")
    im.paste(old.crop((0, 0, 2048, 2 * ROW)), (0, 2 * k * ROW))
    for q in SQUARES[k]:
        a, b = q * 2048 // 11, (q + 1) * 2048 // 11
        im.paste(old.crop((a, 4 * ROW, b, 5 * ROW)).resize(((n + 1) * 2048 // 11 - n * 2048 // 11, ROW)), (n * 2048 // 11, 6 * ROW))
        n += 1
    top = 1024 - round(2.9 * PZ)
    im.paste(old.crop((0, top, 2048, top + TALL)), (0, ROOMS + k * TALL))
im.save(OUT, quality=90)
print("RESULT", n, "square signs")
