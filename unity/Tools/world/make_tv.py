"""The pictures of the TV Tower's lobby (B1738), all original: Assets/World/Art/Textures/Town/town_tv_diff.jpg  2048 x 1024
  top left    1200 x 540   the news studio's backdrop: the city at dusk behind the City Six name
  top right    820 x 540   the weather map
  bottom      six 4:3 television pictures, 332 x 249 each, from the first black and white broadcast to today's race
  last row    2048 x 200   the strip over the history wall

Run: python3 -I unity/Tools/world/make_tv.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os
import random

from PIL import Image, ImageDraw, ImageOps

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_station", os.path.join(HERE, "make_station.py"))
ST = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(ST)
T = ST.T
S = 3                                                     # drawn three times too big, then shrunk


def sky(w, h, top, low):
    im = Image.new("RGB", (1, h))
    for y in range(h):
        im.putpixel((0, y), tuple(int(a + (b - a) * y / h) for a, b in zip(top, low)))
    return im.resize((w, h))


def backdrop(w=1200, h=540):
    im = sky(w * S, h * S, (22, 34, 82), (236, 138, 92))
    d = ImageDraw.Draw(im)
    r = random.Random(6)
    for layer, (base, col, win) in enumerate(((290, (92, 74, 116), None), (215, (52, 52, 96), (255, 214, 140)), (140, (26, 32, 66), (255, 224, 158)))):
        x = -20
        while x < w:
            bw = r.randint(46, 96)
            top = h - base - r.randint(-70, 60)
            d.rectangle((x * S, top * S, (x + bw) * S, h * S), fill=col)
            if r.random() < 0.35:
                d.polygon([((x + bw * 0.2) * S, top * S), ((x + bw / 2) * S, (top - 40) * S), ((x + bw * 0.8) * S, top * S)], fill=col)
            if win:
                for wy in range(top + 12, h, 17):
                    for wx in range(int(x) + 8, int(x + bw) - 10, 14):
                        if r.random() < 0.42:
                            d.rectangle((wx * S, wy * S, (wx + 7) * S, (wy + 9) * S), fill=win)
            x += bw + r.choice((0, 0, 8))
    for k in range(8):                                     # the tower itself, red and white
        y0, y1 = h - 60 - k * 40, h - 60 - (k + 1) * 40
        a, b = 40 * (1 - k / 9), 40 * (1 - (k + 1) / 9)
        col = (214, 60, 48) if k % 2 == 0 else (246, 240, 232)
        for p, q in ((-a, -b), (a, b), (-a, b), (a, -b)):
            d.line(((980 + p) * S, y0 * S, (980 + q) * S, y1 * S), fill=col, width=5 * S)
    d.rectangle((0, 34 * S, w * S, 126 * S), fill=(172, 36, 34))
    d.rectangle((0, 28 * S, w * S, 34 * S), fill=(250, 240, 220))
    d.rectangle((0, 126 * S, w * S, 132 * S), fill=(250, 240, 220))
    d.text((60 * S, 81 * S), "CITY SIX NEWS", font=T.font(76 * S), fill=(255, 250, 238), anchor="lm")
    d.text(((w - 60) * S, 81 * S), "AT SIX", font=T.font(50 * S), fill=(255, 214, 120), anchor="rm")
    return im.resize((w, h), Image.LANCZOS)


def sun(d, x, y, r):
    for k in range(12):
        a = math.pi * k / 6
        d.line(((x + math.cos(a) * r * 1.25) * S, (y + math.sin(a) * r * 1.25) * S, (x + math.cos(a) * r * 1.7) * S, (y + math.sin(a) * r * 1.7) * S),
               fill=(255, 206, 70), width=int(r * 0.22 * S))
    d.ellipse(((x - r) * S, (y - r) * S, (x + r) * S, (y + r) * S), fill=(255, 206, 70))


def cloud(d, x, y, r, drops="", col=(246, 248, 252)):
    for dx, dy, q in ((-1.0, 0.2, 0.7), (0, -0.2, 1.0), (1.0, 0.15, 0.75)):
        d.ellipse(((x + dx * r - q * r) * S, (y + dy * r - q * r) * S, (x + dx * r + q * r) * S, (y + dy * r + q * r) * S), fill=col)
    d.rounded_rectangle(((x - 1.7 * r) * S, (y + 0.1 * r) * S, (x + 1.75 * r) * S, (y + 0.9 * r) * S), int(0.4 * r * S), fill=col)
    for k, c in enumerate(drops):
        px, py = x - r + k * r, y + 1.5 * r
        if c == "r":
            d.line((px * S, py * S, (px - 0.25 * r) * S, (py + 0.6 * r) * S), fill=(96, 176, 255), width=4 * S)
        else:
            d.ellipse(((px - 4) * S, py * S, (px + 4) * S, (py + 8) * S), fill=(255, 255, 255))


def weather(w=820, h=540):
    im = sky(w * S, h * S, (38, 92, 150), (24, 60, 108))
    d = ImageDraw.Draw(im)
    land = [(90, 150), (200, 96), (360, 110), (470, 84), (640, 104), (752, 170), (770, 300), (716, 420), (560, 470), (400, 452), (250, 486), (120, 430), (64, 290)]
    d.polygon([(x * S, y * S) for x, y in land], fill=(98, 152, 86))
    d.polygon([(x * S, y * S) for x, y in ((64, 290), (250, 330), (330, 440), (250, 486), (120, 430))], fill=(214, 178, 112))        # desert, southwest
    d.polygon([(x * S, y * S) for x, y in ((770, 300), (610, 330), (560, 470), (716, 420))], fill=(226, 236, 242))                     # tundra, southeast
    d.line([(x * S, y * S) for x, y in land + land[:1]], fill=(236, 244, 236), width=4 * S)
    d.rectangle((0, 0, w * S, 62 * S), fill=(172, 36, 34))
    d.text((24 * S, 32 * S), "TODAY\u2019S WEATHER", font=T.font(40 * S), fill=(255, 250, 238), anchor="lm")
    sun(d, 190, 372, 25)
    cloud(d, 660, 360, 24, "sss", (176, 190, 208))
    cloud(d, 236, 180, 25, "rrr")
    sun(d, 420, 240, 23)
    cloud(d, 456, 262, 20)
    sun(d, 640, 168, 22)
    for x, y, t in ((120, 420, "95"), (716, 420, "22"), (330, 190, "58"), (420, 330, "72"), (716, 200, "70")):
        d.text((x * S, y * S), t + "\u00b0", font=T.font(40 * S), fill=(255, 255, 255), anchor="mm", stroke_width=4 * S, stroke_fill=(24, 40, 60))
    return im.resize((w, h), Image.LANCZOS)


def field(w, h, top=(140, 190, 230), low=(224, 236, 240), grass=(96, 142, 70), y=170):
    im = sky(w * S, h * S, top, low)
    d = ImageDraw.Draw(im)
    d.polygon([(0, (y - 16) * S), (90 * S, (y - 52) * S), (190 * S, (y - 20) * S), (270 * S, (y - 44) * S), (w * S, (y - 14) * S), (w * S, y * S), (0, y * S)], fill=tuple(int(c * 0.8) for c in low))
    d.rectangle((0, y * S, w * S, h * S), fill=grass)
    return im, d


def screens(w=332, h=249):
    out = []
    # 1: the first broadcast, black and white, a horse in the paddock
    im, d = field(w, h)
    for y in (176, 200):
        d.rectangle((0, y * S, w * S, (y + 7) * S), fill=(236, 232, 220))
    for x in range(20, w, 74):
        d.rectangle((x * S, 160 * S, (x + 9) * S, 226 * S), fill=(236, 232, 220))
    ST.horse(d, 166 * S, 232 * S, 1.02 * S, (84, 60, 48))
    im = ImageOps.colorize(ImageOps.grayscale(im), (18, 20, 24), (222, 228, 232))
    out.append(im.resize((w, h), Image.LANCZOS))
    # 2: a test card
    im = Image.new("RGB", (w * S, h * S), (120, 122, 124))
    d = ImageDraw.Draw(im)
    for k, col in enumerate(((238, 238, 236), (232, 214, 60), (70, 200, 214), (70, 180, 76), (196, 70, 180), (200, 54, 46), (52, 74, 190))):
        d.rectangle((k * w / 7 * S, 0, (k + 1) * w / 7 * S, 176 * S), fill=col)
    d.rectangle((0, 176 * S, w * S, h * S), fill=(24, 26, 32))
    d.text((w / 2 * S, 212 * S), "PLEASE STAND BY", font=T.font(30 * S), fill=(240, 238, 230), anchor="mm")
    out.append(im.resize((w, h), Image.LANCZOS))
    # 3: the western serial, a horse on a red ridge at sundown
    im = sky(w * S, h * S, (110, 50, 96), (250, 172, 84))
    d = ImageDraw.Draw(im)
    d.ellipse((196 * S, 84 * S, 292 * S, 180 * S), fill=(255, 226, 150))
    d.polygon([(0, 130 * S), (60 * S, 126 * S), (74 * S, 182 * S), (w * S, 196 * S), (w * S, h * S), (0, h * S)], fill=(120, 46, 40))
    ST.horse(d, 196 * S, 200 * S, 0.86 * S, (44, 26, 30))
    out.append(im.resize((w, h), Image.LANCZOS))
    # 4: the jumping final
    im, d = field(w, h, grass=(196, 170, 122), y=150)
    for k in range(5):
        d.rectangle((66 * S, (178 + k * 13) * S, 266 * S, (185 + k * 13) * S), fill=(212, 58, 48) if k % 2 else (250, 248, 240))
    for x in (54, 262):
        d.rectangle((x * S, 150 * S, (x + 16) * S, 244 * S), fill=(46, 84, 160))
    ST.horse(d, 160 * S, 172 * S, 0.9 * S, (150, 84, 44))
    d.rectangle((0, 0, w * S, 34 * S), fill=(26, 58, 124))
    d.text((12 * S, 18 * S), "JUMPING FINAL", font=T.font(24 * S), fill=(255, 255, 255), anchor="lm")
    d.text(((w - 12) * S, 18 * S), "61.4", font=T.font(24 * S), fill=(255, 214, 92), anchor="rm")
    out.append(im.resize((w, h), Image.LANCZOS))
    # 5: mare and foal, the nature program
    im, d = field(w, h, (120, 176, 220), (236, 240, 222), (112, 158, 74), 158)
    T.tree(d, 40 * S, 190 * S, 120 * S, (58, 104, 62))
    ST.horse(d, 142 * S, 224 * S, 1.0 * S, (206, 188, 160))
    ST.horse(d, 262 * S, 230 * S, 0.6 * S, (150, 92, 58), -1)
    out.append(im.resize((w, h), Image.LANCZOS))
    # 6: the race, live
    im, d = field(w, h, grass=(170, 128, 88), y=140)
    d.rectangle((0, 144 * S, w * S, 150 * S), fill=(250, 250, 246))
    for x, y, s, col in ((86, 196, 0.72, (72, 50, 42)), (170, 208, 0.78, (150, 84, 44)), (252, 226, 0.84, (196, 178, 150))):
        ST.horse(d, x * S, y * S, s * S, col)
    d.rounded_rectangle((10 * S, 10 * S, 76 * S, 38 * S), 6 * S, fill=(204, 40, 36))
    d.text((43 * S, 25 * S), "LIVE", font=T.font(22 * S), fill=(255, 255, 255), anchor="mm")
    out.append(im.resize((w, h), Image.LANCZOS))
    return out


def strip(w=2048, h=200):
    im = Image.new("RGB", (w, h), (172, 36, 34))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 12, w, 18), fill=(250, 240, 220))
    d.rectangle((0, h - 18, w, h - 12), fill=(250, 240, 220))
    d.text((w / 2, h / 2 + 2), "TELEVISION THROUGH THE YEARS", font=T.deco(104), fill=(255, 250, 238), anchor="mm")
    return im


def main():
    im = Image.new("RGB", (2048, 1024), (30, 32, 34))
    im.paste(backdrop(), (0, 0))
    im.paste(weather(), (1214, 0))
    for k, s in enumerate(screens()):
        im.paste(s, (4 + k * 340, 556))
    im.paste(strip(), (0, 820))
    im.save(os.path.join(T.OUT, "town_tv_diff.jpg"), quality=91)


if __name__ == "__main__":
    main()
