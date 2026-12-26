"""Printed and painted boards of Union Station and the City Stadium (B1695, B1696), all original:
Assets/World/Art/Textures/Town/town_station_diff.jpg  2048 x 1536
  top     2048 x 460   the train departures board (split flaps)
  middle  1040 x 446   the stadium's lit scoreboard, and beside it, 984 x 446, the railroad's map
  bottom  2048 x 600   a mural: the morning express crossing the valley

Run: python3 -I unity/Tools/world/make_station.py   (needs numpy and pillow; deterministic)
"""
import importlib.util
import math
import os

from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("make_transit", os.path.join(HERE, "make_transit.py"))
T = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(T)

ROWS = (("7:45", "WEST RANGE", "MORNING STAR", "1", "DEPARTED"), ("8:30", "LAKE COUNTRY", "NORTH WIND", "2", "BOARDING"),
        ("9:15", "DESERT", "RED BLUFFS", "1", "ON TIME"), ("10:00", "GULL HARBOR", "SEA BREEZE", "2", "ON TIME"),
        ("11:20", "HIGH COUNTRY", "PINE RIDGE", "1", "LATE"), ("12:05", "RANCH TOWN", "NOON MAIL", "2", "ON TIME"))


def departures():
    im = Image.new("RGB", (2048, 460), (20, 30, 26))
    d = ImageDraw.Draw(im)
    cols = ((36, 5), (300, 12), (890, 12), (1482, 1), (1610, 8))                     # x and number of flaps
    cw, ch = 45, 56
    for (x, _), t in zip(cols, ("TIME", "TO", "TRAIN", "TRACK", "")):
        d.text((x, 12), t, font=T.font(30), fill=(222, 186, 92))
    for r, row in enumerate(ROWS):
        y = 54 + r * 66
        for (x, n), word in zip(cols, row):
            word = word.rjust(5) if ":" in word else word
            for k in range(n):
                bx = x + k * (cw + 3) + (26 if n == 1 else 0)
                d.rounded_rectangle((bx, y, bx + cw, y + ch), 5, fill=(34, 40, 38))
                c = word[k] if k < len(word) else " "
                ink = (246, 240, 222)
                if x == cols[-1][0]:
                    ink = {"BOARDING": (120, 226, 130), "LATE": (244, 128, 100), "DEPARTED": (150, 156, 150)}.get(word, (244, 214, 120))
                if c != " ":
                    d.text((bx + cw / 2, y + ch / 2 + 1), c, font=T.font(44), fill=ink, anchor="mm")
                d.line((bx, y + ch / 2, bx + cw, y + ch / 2), fill=(12, 14, 13), width=2)                     # the fold of each flap
    return im


def scoreboard():
    im = Image.new("RGB", (1040, 446), (12, 16, 26))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, 1040, 84), fill=(26, 58, 124))
    d.text((520, 43), "CITY STADIUM", font=T.font(58), fill=(255, 255, 255), anchor="mm")
    for x, name, score, col in ((230, "CITY", "2", (52, 104, 206)), (810, "HARBOR", "1", (204, 52, 46))):
        d.rounded_rectangle((x - 190, 108, x + 190, 178), 10, fill=col)
        d.text((x, 144), name, font=T.font(56), fill=(255, 255, 255), anchor="mm")
        d.text((x, 292), score, font=T.font(214), fill=(255, 214, 92), anchor="mm")
    d.text((520, 200), "2ND HALF", font=T.font(38), fill=(190, 204, 226), anchor="mm")
    d.rounded_rectangle((424, 236, 616, 326), 10, fill=(4, 6, 12), outline=(70, 84, 112), width=4)
    d.text((520, 282), "72:14", font=T.font(72), fill=(126, 238, 140), anchor="mm")
    d.rectangle((0, 392, 1040, 446), fill=(26, 58, 124))
    d.text((520, 419), "GOAL!  MORALES 31'  ADEBAYO 58'", font=T.font(34), fill=(255, 236, 176), anchor="mm")
    return im


STOPS = {"UNION STATION": (560, 250), "RANCH TOWN": (380, 250), "WEST RANGE": (110, 250), "LAKE COUNTRY": (300, 140), "HIGH COUNTRY": (120, 112),
         "GULL HARBOR": (800, 160), "DESERT": (170, 370), "RACETRACK": (560, 370), "SHORE": (840, 370)}
LINES = (((176, 44, 38), ("WEST RANGE", "RANCH TOWN", "UNION STATION")), ((34, 92, 150), ("HIGH COUNTRY", "LAKE COUNTRY", "UNION STATION", "GULL HARBOR")),
         ((40, 118, 78), ("DESERT", "RACETRACK", "SHORE")), ((60, 58, 60), ("UNION STATION", "RACETRACK")))


def rail_map():
    s = 2
    im = Image.new("RGB", (984 * s, 446 * s), (240, 230, 204))
    d = ImageDraw.Draw(im)
    d.polygon([(900 * s, 60 * s), (984 * s, 60 * s), (984 * s, 446 * s), (930 * s, 446 * s), (880 * s, 280 * s)], fill=(178, 206, 208))
    d.ellipse((330 * s, 84 * s, 430 * s, 116 * s), fill=(178, 206, 208))
    for x, y in ((40, 190), (78, 178), (214, 196), (660, 100), (700, 112)):                                    # hills
        d.polygon([(x * s, y * s), ((x + 24) * s, (y - 30) * s), ((x + 48) * s, y * s)], fill=(196, 178, 138))
    d.rectangle((0, 0, 984 * s, 56 * s), fill=(24, 62, 48))
    d.text((22 * s, 29 * s), "WHERE OUR TRAINS GO", font=T.font(34 * s), fill=(240, 214, 140), anchor="lm")
    for col, names in LINES:
        q = [(STOPS[n][0] * s, STOPS[n][1] * s) for n in names]
        d.line(q, fill=col, width=8 * s, joint="curve")
        for (ax, ay), (bx, by) in zip(q, q[1:]):                                                               # ties across the rails
            n = int(math.hypot(bx - ax, by - ay) / (16 * s))
            ux, uy = (bx - ax) / math.hypot(bx - ax, by - ay), (by - ay) / math.hypot(bx - ax, by - ay)
            for k in range(1, n):
                px, py = ax + (bx - ax) * k / n, ay + (by - ay) * k / n
                d.line((px - uy * 8 * s, py + ux * 8 * s, px + uy * 8 * s, py - ux * 8 * s), fill=col, width=3 * s)
    for n, (x, y) in STOPS.items():
        r = 13 if n == "UNION STATION" else 8
        d.ellipse(((x - r) * s, (y - r) * s, (x + r) * s, (y + r) * s), fill=(255, 252, 240), outline=(30, 28, 26), width=4 * s)
        up = n in ("RANCH TOWN", "UNION STATION", "GULL HARBOR")
        d.text((x * s, (y + (-(r + 6) if up else r + 6)) * s), n, font=T.font((25 if n == "UNION STATION" else 19) * s), fill=(34, 30, 28),
               anchor="mb" if up else "mt", stroke_width=4 * s, stroke_fill=(240, 230, 204))
    return im.resize((984, 446), Image.LANCZOS)


def horse(d, x, y, s, col, face=1):
    """A standing horse in flat paint, its hooves on y."""
    P = lambda pts: [(x + face * a * s, y - b * s) for a, b in pts]
    body = [(-62, 84), (-40, 94), (0, 88), (36, 96), (58, 128), (72, 150), (76, 162), (82, 152), (108, 128), (110, 118), (102, 114), (82, 122),
            (72, 108), (62, 74), (52, 58), (54, 34), (50, 0), (41, 0), (42, 34), (36, 52), (0, 50), (-32, 54), (-36, 36), (-40, 0), (-50, 0), (-48, 34),
            (-58, 54), (-66, 70)]
    d.polygon(P(body), fill=col)
    dark = tuple(int(c * 0.45) for c in col)
    d.polygon(P([(-62, 84), (-72, 74), (-76, 34), (-68, 26), (-62, 62)]), fill=dark)
    d.polygon(P([(36, 96), (58, 132), (72, 154), (60, 146), (44, 122), (28, 98)]), fill=dark)
    d.polygon(P([(24, 52), (18, 30), (22, 0), (31, 0), (28, 30), (36, 52)]), fill=dark)
    d.polygon(P([(-22, 54), (-28, 30), (-24, 0), (-33, 0), (-37, 30), (-34, 54)]), fill=dark)


def mural():
    w, h = 4096, 1200
    im = Image.new("RGB", (w, h), (242, 196, 128))
    d = T.rays(im, 3100, 640, (249, 214, 152), None)
    d.ellipse((2920, 460, 3280, 820), fill=(255, 238, 190))
    T.ridge(d, w, h, 660, 330, 31, (150, 122, 140), 300, True)
    T.ridge(d, w, h, 730, 220, 32, (112, 106, 122), 220, True)
    T.ridge(d, w, h, 800, 90, 33, (134, 142, 88), 260)
    d.polygon([(0, 900), (900, 860), (1900, 890), (3000, 850), (w, 880), (w, h), (0, h)], fill=(104, 126, 70))
    d.polygon([(1750, 1200), (1900, 1040), (2150, 960), (2230, 890), (2330, 890), (2290, 980), (2130, 1060), (2130, 1200)], fill=(92, 150, 164))       # river
    top = 700                                                                                            # the stone viaduct
    d.rectangle((0, top, w, top + 46), fill=(196, 168, 128))
    d.rectangle((0, top - 14, w, top), fill=(222, 198, 156))
    for k in range(19):
        x = -40 + k * 230
        d.rectangle((x, top + 46, x + 58, 960 + 30 * math.sin(k)), fill=(196, 168, 128))
        d.rectangle((x, top + 46, x + 18, 960 + 30 * math.sin(k)), fill=(164, 134, 102))
        d.polygon([(x + 58, top + 46), (x + 230, top + 46), (x + 230, top + 116)]
                  + [(x + 144 + 86 * math.cos(math.pi * q / 14), top + 116 - 62 * math.sin(math.pi * q / 14)) for q in range(15)] + [(x + 58, top + 46)], fill=(196, 168, 128))
    y = top - 14
    for k, col in enumerate(((150, 40, 36), (150, 40, 36), (150, 40, 36), (150, 40, 36))):                 # four coaches
        x = 440 + k * 440
        d.rounded_rectangle((x, y - 156, x + 420, y - 26), 12, fill=col)
        d.rounded_rectangle((x - 6, y - 176, x + 426, y - 146), 12, fill=(64, 50, 48))
        d.rectangle((x, y - 62, x + 420, y - 50), fill=(236, 200, 120))
        for q in range(8):
            d.rounded_rectangle((x + 22 + q * 49, y - 132, x + 54 + q * 49, y - 84), 5, fill=(255, 232, 170))
        for q in (50, 100, 320, 370):
            d.ellipse((x + q - 20, y - 40, x + q + 20, y), fill=(44, 40, 42))
    x = 2210                                                                                             # tender and engine
    d.rounded_rectangle((x, y - 140, x + 220, y - 26), 8, fill=(30, 74, 56))
    d.polygon([(x + 10, y - 140), (x + 60, y - 168), (x + 160, y - 172), (x + 210, y - 140)], fill=(40, 38, 40))
    for q in (46, 110, 174):
        d.ellipse((x + q - 24, y - 46, x + q + 24, y + 2), fill=(44, 40, 42))
    x += 236
    d.rectangle((x, y - 210, x + 120, y - 30), fill=(30, 74, 56))
    d.rounded_rectangle((x - 16, y - 226, x + 136, y - 204), 8, fill=(40, 38, 40))
    d.rounded_rectangle((x + 34, y - 186, x + 96, y - 130), 5, fill=(255, 232, 170))
    d.rounded_rectangle((x + 110, y - 178, x + 500, y - 64), 26, fill=(38, 92, 70))
    d.rectangle((x + 110, y - 178, x + 500, y - 164), fill=(76, 132, 104))
    for q in (200, 300, 400):
        d.rectangle((x + q, y - 178, x + q + 9, y - 64), fill=(226, 184, 92))
    d.rounded_rectangle((x + 470, y - 186, x + 540, y - 58), 14, fill=(48, 46, 50))
    d.polygon([(x + 486, y - 186), (x + 474, y - 262), (x + 536, y - 262), (x + 524, y - 186)], fill=(48, 46, 50))
    d.pieslice((x + 230, y - 216, x + 290, y - 150), 180, 360, fill=(226, 184, 92))
    d.ellipse((x + 528, y - 214, x + 566, y - 176), fill=(255, 244, 196))
    d.polygon([(x + 530, y - 46), (x + 610, y), (x + 520, y)], fill=(150, 40, 36))
    d.rectangle((x, y - 66, x + 530, y - 46), fill=(150, 40, 36))
    for q, r in ((60, 40), (150, 40), (240, 40), (340, 24), (420, 24), (490, 24)):
        d.ellipse((x + q - r, y - 2 * r, x + q + r, y), fill=(44, 40, 42))
        d.ellipse((x + q - r * 0.72, y - 1.72 * r, x + q + r * 0.72, y - 0.28 * r), outline=(150, 40, 36), width=6)
    d.line((x + 60, y - 34, x + 340, y - 30), fill=(222, 214, 200), width=9)
    for k in range(15):                                                                                  # steam streaming back
        r = 34 + k * 7
        cx, cy = x + 500 - k * 120, y - 300 - k * 13 + 16 * math.sin(k * 1.7)
        d.ellipse((cx - r * 1.5, cy - r, cx + r * 1.5, cy + r), fill=(250, 240, 222))
        d.ellipse((cx - r * 1.4, cy - r * 0.1, cx + r * 1.2, cy + r), fill=(238, 220, 196))
    for k in range(24):
        if not 11 <= k <= 14:
            T.tree(d, 60 + k * 172 + 40 * math.sin(k * 2.3), 1020 + 40 * (k % 2), 150 + 50 * (k % 3), (50, 88, 66))
    d.polygon([(0, 1110), (1300, 1070), (1760, 1130), (1740, h), (0, h)], fill=(76, 104, 56))
    d.polygon([(2160, h), (2260, 1100), (3100, 1070), (w, 1110), (w, h)], fill=(76, 104, 56))
    for x, y_, s, col, f in ((620, 1150, 1.5, (128, 68, 40), 1), (900, 1138, 1.35, (206, 188, 160), 1), (1220, 1150, 1.45, (72, 50, 42), -1),
                             (2760, 1148, 1.5, (150, 84, 44), -1), (3140, 1140, 1.35, (96, 60, 46), 1), (3240, 1150, 0.95, (150, 92, 58), 1)):
        horse(d, x, y_, s, col, f)
    im = im.resize((2048, 600), Image.LANCZOS)
    big = Image.new("RGB", (2048, 683))                                                                  # paint() works on a 3:1 wall
    big.paste(im, (0, 0))
    return T.paint(big, 5).crop((0, 0, 2048, 600))


def main():
    im = Image.new("RGB", (2048, 1536), (30, 32, 34))
    im.paste(departures(), (0, 0))
    im.paste(scoreboard(), (0, 474))
    im.paste(rail_map(), (1056, 474))
    im.paste(mural(), (0, 936))
    im.save(os.path.join(T.OUT, "town_station_diff.jpg"), quality=91)


if __name__ == "__main__":
    main()
