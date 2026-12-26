"""The pictures of the Sports Center's arena (B1739), all original, for the made-up home team, the City Gallopers:
Assets/World/Art/Textures/Town/town_arena_diff.jpg  1024 x 1024
  top left    640 x 384    the lit scoreboard
  top right   384 x 384    the team's crest, for the center circle and the lobby
  middle      1024 x 96    two strips of the ribbon board
  bottom      five championship banners, 200 x 420 each

Run: python3 -I unity/Tools/world/make_arena.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_station", os.path.join(HERE, "make_station.py"))
ST = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(ST)
T = ST.T
S = 3
BLUE, RED, CREAM, GOLD = (28, 62, 132), (184, 42, 38), (252, 246, 230), (244, 190, 70)


def scoreboard(w=640, h=384):
    im = Image.new("RGB", (w, h), (12, 16, 26))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, w, 58), fill=BLUE)
    d.text((w / 2, 30), "CITY GALLOPERS", font=T.font(42), fill=CREAM, anchor="mm")
    for x, name, score, col in ((130, "HOME", "68", BLUE), (510, "GUEST", "65", RED)):
        d.rounded_rectangle((x - 104, 76, x + 104, 124), 8, fill=col)
        d.text((x, 101), name, font=T.font(38), fill=CREAM, anchor="mm")
        d.text((x, 206), score, font=T.font(150), fill=(255, 214, 92), anchor="mm")
        d.text((x, 306), "FOULS", font=T.font(28), fill=(190, 204, 226), anchor="mm")
        for k in range(5):
            d.ellipse((x - 62 + k * 27, 338, x - 46 + k * 27, 354), fill=GOLD if k < 3 else (50, 56, 70))
    d.text((w / 2, 100), "4TH", font=T.font(34), fill=(190, 204, 226), anchor="mm")
    d.rounded_rectangle((w / 2 - 74, 130, w / 2 + 74, 208), 8, fill=(4, 6, 12), outline=(70, 84, 112), width=3)
    d.text((w / 2, 170), "2:36", font=T.font(62), fill=(126, 238, 140), anchor="mm")
    d.text((w / 2, 250), "SHOT", font=T.font(24), fill=(190, 204, 226), anchor="mm")
    d.text((w / 2, 292), "18", font=T.font(56), fill=(255, 120, 90), anchor="mm")
    return im


def star(d, x, y, r, col):
    d.polygon([(x + math.sin(math.pi * k / 5) * r * (1 if k % 2 == 0 else 0.42), y - math.cos(math.pi * k / 5) * r * (1 if k % 2 == 0 else 0.42)) for k in range(10)], fill=col)


def crest(q=384):
    im = Image.new("RGB", (q * S, q * S), BLUE)
    d = ImageDraw.Draw(im)
    c = q * S / 2
    for r, col in ((0.5, CREAM), (0.485, BLUE), (0.37, CREAM), (0.355, (214, 228, 240))):
        d.ellipse((c - r * q * S, c - r * q * S, c + r * q * S, c + r * q * S), fill=col)
    d.ellipse((c - 56 * S, c - 104 * S, c + 104 * S, c + 56 * S), fill=(226, 116, 42))                 # a basketball behind the horse
    for a, b in (((c + 24 * S, c - 104 * S), (c + 24 * S, c + 56 * S)), ((c - 56 * S, c - 24 * S), (c + 104 * S, c - 24 * S))):
        d.line((*a, *b), fill=(90, 40, 22), width=4 * S)
    ST.horse(d, c - 12 * S, c + 96 * S, 1.22 * S, (110, 58, 34))
    for word, base, way in (("CITY", -90, 1), ("GALLOPERS", 90, -1)):                               # lettering round the rim
        step = 13.5
        for k, ch in enumerate(word):
            a = math.radians(base + way * (k - (len(word) - 1) / 2) * step)
            t = Image.new("L", (60 * S, 60 * S), 0)
            ImageDraw.Draw(t).text((30 * S, 30 * S), ch, font=T.font(40 * S), fill=255, anchor="mm")
            t = t.rotate(-math.degrees(a) - 90 if way > 0 else -math.degrees(a) + 90, resample=Image.BICUBIC)
            r = 0.4275 * q * S
            im.paste(Image.new("RGB", t.size, CREAM), (int(c + r * math.cos(a) - 30 * S), int(c + r * math.sin(a) - 30 * S)), t)
    for s in (-1, 1):
        star(d, c + s * 0.4275 * q * S, c - 6 * S, 15 * S, GOLD)
    return im.resize((q, q), Image.LANCZOS)


def ribbon(words, col, w=1024, h=96):
    im = Image.new("RGB", (w, h), col)
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, w, 6), fill=GOLD)
    d.rectangle((0, h - 6, w, h), fill=GOLD)
    n = len(words)
    for k, t in enumerate(words):
        d.text((w * (k + 0.5) / n + 14, h / 2 + 2), t, font=T.font(42), fill=CREAM, anchor="mm")
        star(d, w * k / n + 14, h / 2, 13, GOLD)
    return im


def banner(col, year, title, w=200, h=420):
    im = Image.new("RGB", (w, h), col)
    d = ImageDraw.Draw(im)
    d.rectangle((8, 8, w - 9, h - 9), outline=CREAM, width=4)
    small = CREST.resize((150, 150), Image.LANCZOS)
    m = Image.new("L", (150, 150), 0)
    ImageDraw.Draw(m).ellipse((1, 1, 148, 148), fill=255)
    im.paste(small, (25, 26), m)
    for k, t in enumerate(title):
        d.text((w / 2, 212 + k * 38), t, font=T.font(28 if len(t) > 8 else 34), fill=CREAM, anchor="mm")
    d.text((w / 2, 322), year, font=T.font(66), fill=GOLD, anchor="mm")
    star(d, w / 2, 382, 18, GOLD)
    return im


CREST = crest()


def main():
    im = Image.new("RGB", (1024, 1024), (30, 32, 34))
    im.paste(scoreboard(), (0, 0))
    im.paste(CREST, (640, 0))
    im.paste(ribbon(("GO GALLOPERS!", "DEFENSE!", "HOME COURT"), BLUE), (0, 392))
    im.paste(ribbon(("MAKE SOME NOISE!", "CITY PROUD"), RED), (0, 492))
    for k, (col, year, title) in enumerate(((BLUE, "2009", ("CITY", "CHAMPIONS")), (RED, "2014", ("STATE", "FINALISTS")), ((34, 96, 62), "2017", ("VALLEY", "CUP")),
                                            (BLUE, "2021", ("STATE", "CHAMPIONS")), (RED, "2024", ("CITY", "CHAMPIONS")))):
        im.paste(banner(col, year, title), (2 + k * 205, 598))
    im.save(os.path.join(T.OUT, "town_arena_diff.jpg"), quality=92)


if __name__ == "__main__":
    main()
