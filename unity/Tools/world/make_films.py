"""The six silly horse cartoons that play at the Majestic Cinema (B1715, B1982), all original: drawings, stories and
music. film_a "Biscuit and the Runaway Carrot", film_b "Pickle Goes to the Moon", film_c "Waffles Jumps Everything",
film_d "Nugget's Very Long Nap", film_e "Detective Pepper and the Missing Hay", film_f "Mabel Learns to Dance".
The two screens show a different pair of the six from time to time (World.CinemaScreen picks them).

Each film is a paper-puppet cartoon, not a video file, so it is small, sharp, and the same on iOS and Android:
Assets/World/Resources/Cinema/film_a.png    2048 x 2048  the puppets, scenery and lettering
Assets/World/Resources/Cinema/film_a.json   the timeline: every piece, when it is on screen and how it moves
Assets/World/Resources/Cinema/film_a_music.ogg the music and sound effects, made here from sine waves and noise
World.CinemaScreen plays them; draw() below does the same sums, so the preview film shows what the game shows.

Run: python3 -I unity/Tools/world/make_films.py [--preview OUT_DIR]     (needs numpy, pillow and ffmpeg; deterministic)
"""
import importlib.util
import json
import math
import os
import subprocess
import sys
import tempfile
import wave

import numpy as np
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Resources", "Cinema"))
_spec = importlib.util.spec_from_file_location("make_museum", os.path.join(HERE, "make_museum.py"))
M = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(M)
SS = 3                                                     # drawn three times too big, then shrunk
U = 100.0                                                  # pixels in one unit; the picture is 16 x 9 units
INK = (44, 30, 34)
SIZE = 2048


# ------------------------------------------------------------------ drawing
class Pen:
    """Draws on a sprite in its own pixels, with a thick ink outline round each shape."""
    def __init__(self, w, h):
        self.im = Image.new("RGBA", (w * SS, h * SS), INK + (0,))
        self.d = ImageDraw.Draw(self.im)

    def p(self, pts):
        return [(x * SS, y * SS) for x, y in pts]

    def shape(self, pts, fill, line=4, smooth=True, ink=INK):
        q = M.curve(pts) if smooth else list(pts)
        self.d.polygon(self.p(q), fill=fill)
        if line:
            self.line(q + [q[0], q[1]], ink, line)

    def line(self, pts, col=INK, w=4, smooth=False):
        q = M.curve(pts, closed=False) if smooth else pts
        self.d.line(self.p(q), fill=col, width=int(w * SS), joint="curve")
        r = w * SS / 2
        for x, y in self.p((q[0], q[-1])):
            self.d.ellipse((x - r, y - r, x + r, y + r), fill=col)

    def oval(self, x, y, rx, ry, fill, line=4, ink=INK):
        if line:
            self.d.ellipse(((x - rx) * SS, (y - ry) * SS, (x + rx) * SS, (y + ry) * SS), fill=ink)
            rx, ry = rx - line, ry - line
        self.d.ellipse(((x - rx) * SS, (y - ry) * SS, (x + rx) * SS, (y + ry) * SS), fill=fill)

    def text(self, s, x, y, size, col, font="Limelight-Regular", stroke=0, ink=INK, wide=None):
        path = os.path.join(HERE, "art", "fonts", font + ".ttf")
        f = ImageFont.truetype(path, size * SS)
        while wide and self.d.textlength(s, font=f) > wide * SS:
            size -= 1
            f = ImageFont.truetype(path, size * SS)
        self.d.text((x * SS, y * SS), s, font=f, fill=col, anchor="mm", stroke_width=stroke * SS, stroke_fill=ink)

    def done(self):
        return self.im.resize((self.im.width // SS, self.im.height // SS), Image.LANCZOS)


class Sheet:
    """Packs the sprites of one film on shelves in one picture."""
    def __init__(self):
        self.im = Image.new("RGBA", (SIZE, SIZE), INK + (0,))
        self.jobs, self.sprites, self.index = [], [], {}

    def add(self, name, w, h, px, py, fn):
        """px, py: the pivot, in pixels from the sprite's left and top."""
        pen = Pen(w, h)
        fn(pen)
        im = pen.done()
        x0, y0, x1, y1 = im.getchannel("A").getbbox()                            # no empty margins in the sheet
        self.jobs.append((name, im.crop((x0, y0, x1, y1)), px - x0, py - y0))

    def pack(self):
        x = y = shelf = 0
        for name, im, px, py in sorted(self.jobs, key=lambda j: -j[1].height):
            if x + im.width + 8 > SIZE:
                x, y, shelf = 0, y + shelf + 8, 0
            assert y + im.height <= SIZE, "the sheet is full"
            self.im.paste(im, (x, y))
            self.index[name] = len(self.sprites)
            self.sprites.append(dict(n=name, x=x, y=y, w=im.width, h=im.height, px=px, py=py))
            x, shelf = x + im.width + 8, max(shelf, im.height)
        return y + shelf


def horse(s, coat, dark, light, mane):
    """The parts of a pony that faces right: body, leg, tail, neck and five heads."""
    def body(p):
        p.shape([(30, 60), (90, 26), (170, 36), (250, 24), (312, 58), (322, 112), (284, 160), (200, 176), (110, 172), (44, 152), (16, 106)], coat)
        p.shape([(80, 140), (180, 150), (276, 134), (236, 164), (150, 167)], light, 0)
        p.shape([(60, 60), (110, 42), (160, 50), (110, 60)], light, 0)
    s.add("body", 340, 200, 170, 100, body)

    def leg(p):
        p.shape([(16, 12), (54, 10), (58, 60), (48, 104), (50, 142), (20, 142), (22, 100), (12, 56)], coat)
        p.shape([(16, 138), (54, 138), (60, 166), (10, 166)], (70, 52, 52), 4, False)
        p.line([(20, 126), (50, 126)], light, 7)
    s.add("leg", 70, 172, 35, 22, leg)

    def tail(p):
        p.shape([(150, 14), (96, 8), (44, 40), (22, 104), (34, 166), (52, 128), (60, 176), (82, 120), (100, 140), (106, 86), (152, 44)], mane)
        p.line([(130, 28), (84, 46), (56, 110)], dark, 3, True)
    s.add("tail", 164, 186, 146, 26, tail)

    def neck(p):
        p.shape([(26, 196), (54, 90), (84, 26), (140, 20), (152, 70), (136, 130), (136, 200), (80, 220)], coat)
        p.shape([(6, 176), (24, 130), (12, 112), (36, 88), (26, 62), (56, 48), (54, 18), (96, 6), (108, 28), (84, 70), (66, 120), (48, 180)], mane)
        p.line([(74, 34), (52, 92), (36, 156)], dark, 3, True)
    s.add("neck", 164, 230, 84, 192, neck)

    def head(kind):
        def draw(p):
            jaw = 26 if kind in ("shock", "happy", "lick") else 0
            p.shape([(66, 74), (60, 26), (74, 6), (96, 34), (102, 66)], coat)                                       # the far ear
            if jaw:                                                                                              # an open mouth
                p.shape([(120, 140), (170, 150), (226, 148 + jaw * 0.6), (214, 172 + jaw * 0.6), (150, 172 + jaw * 0.4), (106, 164)], coat)
                p.shape([(140, 138), (222, 146), (208, 160 + jaw * 0.5), (152, 158 + jaw * 0.3)], (128, 38, 46), 0)
                if kind != "shock":
                    L = 96 if kind == "lick" else 40
                    p.shape([(180, 148), (212, 146), (222, 152 + L * 0.7), (206, 156 + L), (188, 152 + L * 0.7)], (238, 130, 138), 3)
            p.shape([(48, 90), (76, 54), (124, 48), (176, 78), (232, 92), (254, 122), (238, 150), (190, 156), (130, 154), (76, 158), (46, 130)], coat)
            p.shape([(196, 90), (232, 94), (252, 122), (236, 147), (198, 152), (184, 122)], light, 0)
            p.oval(228, 112, 7, 9, INK, 0)
            if not jaw:
                p.line([(238, 138), (206, 144), (184, 136)] if kind != "sleep" else [(236, 140), (210, 142)], INK, 4, True)
            if kind == "sleep":
                p.line([(112, 96), (130, 106), (150, 98)], INK, 6, True)
            elif kind == "shock":
                p.oval(126, 78, 32, 36, (255, 255, 252)), p.oval(134, 80, 8, 9, INK, 0)
                p.oval(166, 74, 24, 30, (255, 255, 252)), p.oval(172, 78, 7, 8, INK, 0)
            else:
                p.oval(132, 88, 23, 27, (255, 255, 252)), p.oval(139, 92, 13, 16, INK, 0), p.oval(144, 85, 5, 5, (255, 255, 255), 0)
            if kind == "happy":
                p.shape([(106, 72), (134, 54), (160, 74), (134, 66)], coat, 0)
            p.shape([(30, 74), (28, 20), (44, 4), (66, 34), (72, 70)], coat)                                         # the near ear
            p.shape([(40, 62), (40, 28), (54, 44), (58, 62)], (232, 158, 150), 0)
            p.shape([(50, 40), (92, 26), (140, 44), (128, 62), (110, 52), (100, 74), (84, 56), (70, 78), (60, 60)], mane)       # the forelock
        s.add("head_" + kind, 268, 270 if kind == "lick" else 206, 74, 118, draw)
    for k in ("calm", "sleep", "shock", "happy", "lick"):
        head(k)


def cow(p):
    W, B = (250, 246, 236), (62, 50, 54)
    for x in (70, 110, 220, 258):
        p.shape([(x, 150), (x + 28, 150), (x + 26, 226), (x + 2, 226)], W if x in (110, 258) else (222, 214, 206), 4, False)
        p.shape([(x, 214), (x + 28, 214), (x + 30, 234), (x - 2, 234)], B, 0, False)
    p.line([(40, 90), (16, 120), (20, 176)], INK, 7, True), p.oval(20, 184, 9, 13, B, 0)
    p.shape([(40, 82), (120, 60), (230, 62), (290, 88), (298, 140), (250, 172), (120, 176), (48, 154)], W)
    p.shape([(90, 74), (150, 70), (160, 110), (120, 130), (84, 108)], B, 0), p.shape([(206, 104), (250, 96), (266, 134), (226, 154)], B, 0)
    p.oval(170, 178, 26, 14, (244, 170, 168))
    p.shape([(262, 60), (238, 44), (246, 72)], W), p.shape([(346, 60), (372, 42), (362, 74)], W)
    p.shape([(276, 40), (266, 10), (292, 32)], (232, 214, 170)), p.shape([(334, 40), (346, 10), (320, 32)], (232, 214, 170))
    p.shape([(268, 40), (304, 28), (342, 40), (350, 92), (336, 118), (276, 118), (260, 92)], W), p.shape([(312, 34), (342, 42), (346, 86), (316, 74)], B, 0)
    p.oval(306, 110, 42, 24, (244, 170, 168)), p.oval(292, 108, 5, 7, INK, 0), p.oval(322, 108, 5, 7, INK, 0)
    p.oval(288, 70, 13, 16, (255, 255, 255)), p.oval(291, 74, 6, 8, INK, 0), p.oval(328, 70, 13, 16, (255, 255, 255)), p.oval(325, 74, 6, 8, INK, 0)


def duck(p):
    Y, O = (252, 224, 110), (240, 140, 50)
    p.line([(70, 130), (70, 158), (86, 160)], O, 6), p.line([(92, 130), (92, 158), (108, 160)], O, 6)
    p.shape([(14, 84), (40, 96), (90, 80), (124, 92), (122, 126), (84, 142), (40, 132)], Y), p.shape([(50, 100), (96, 100), (84, 122), (56, 118)], (236, 194, 74), 3)
    p.oval(116, 62, 30, 30, Y), p.shape([(138, 58), (176, 62), (174, 74), (138, 76)], O)
    p.oval(122, 54, 8, 10, (255, 255, 255), 2), p.oval(125, 56, 4, 5, INK, 0)
    p.shape([(92, 34), (142, 34), (142, 28), (92, 28)], INK, 2, False), p.shape([(100, 30), (134, 30), (134, 4), (100, 4)], (60, 54, 74), 2, False), p.line([(101, 24), (133, 24)], (206, 70, 60), 5)


def glass(p):
    p.oval(120, 120, 116, 116, (190, 226, 244, 70), 5, (226, 244, 252)), p.line([(52, 92), (74, 52), (112, 32)], (255, 255, 255, 220), 9, True)


def lettering(s, name, lines, col=(250, 240, 214)):
    """A title card's words; the first line can be big."""
    w = 1000
    h = sum(int(z * 1.35) for _, z in lines) + 16

    def draw(p):
        y = 8
        for t, z in lines:
            y += int(z * 1.35) / 2
            p.text(t, w / 2, y, z, col, wide=w - 20)
            y += int(z * 1.35) / 2
    s.add(name, w, h, w / 2, h / 2, draw)


def gradient(s, name, sky):
    def grad(p):
        for y in range(p.im.height):
            t = y / p.im.height
            k = min(int(t * (len(sky) - 1)), len(sky) - 2)
            u = t * (len(sky) - 1) - k
            p.d.line((0, y, 99, y), fill=tuple(int(a + (b - a) * u) for a, b in zip(sky[k], sky[k + 1])) + (255,))
    s.add(name, 16, 256, 8, 256, grad)


def rolling(p, y0, waves, fill, line):
    """Ground whose left and right ends meet, so copies side by side show no seam."""
    P = [(x, y0 + sum(a * math.sin(2 * math.pi * k * x / 800 + ph) for a, k, ph in waves)) for x in range(-8, 809, 8)]
    p.d.polygon(p.p(P + [(808, 400), (-8, 400)]), fill=fill)
    if line:
        p.line(P, INK, line)


def common(s, sky, frame):
    s.add("dot", 16, 16, 8, 8, lambda p: p.d.rectangle((0, 0, 99, 99), fill=(255, 255, 255)))
    gradient(s, "sky", sky)

    def card(p):                                                                  # a picture-palace title card
        p.d.rectangle((0, 0, 9999, 9999), fill=(34, 26, 38))
        for q, (m, w, c) in enumerate(((10, 5, frame), (22, 2, (250, 240, 214)))):
            p.d.rectangle((m * SS, m * SS, (480 - m) * SS, (270 - m) * SS), outline=c, width=w * SS)
        for sx in (0, 1):
            for sy in (0, 1):
                for q in range(4):
                    r = 16 + q * 11
                    cx, cy = sx * 480 + (1 - 2 * sx) * 24, sy * 270 + (1 - 2 * sy) * 24
                    p.d.arc(((cx - r) * SS, (cy - r) * SS, (cx + r) * SS, (cy + r) * SS), 0, 360, fill=frame, width=3 * SS)
        for a, b in (((0, 0), (480, 10)), ((0, 260), (480, 270)), ((0, 0), (10, 270)), ((470, 0), (480, 270))):
            p.d.rectangle((a[0] * SS, a[1] * SS, b[0] * SS, b[1] * SS), fill=(34, 26, 38))
    s.add("card", 480, 270, 240, 135, card)

    def iris(p):
        n = 256 * SS
        y, x = np.mgrid[0:n, 0:n]
        a = np.clip((np.hypot(x - n / 2, y - n / 2) - n * 0.4), 0, 1)
        im = np.zeros((n, n, 4), np.uint8)
        im[..., :3], im[..., 3] = (16, 12, 18), (a * 255).astype(np.uint8)
        p.im = Image.fromarray(im)
    s.add("iris", 256, 256, 128, 128, iris)

    def vign(p):
        n, h = 160 * SS, 90 * SS
        y, x = np.mgrid[0:h, 0:n]
        r = np.hypot((x / n - 0.5) * 1.8, (y / h - 0.5) * 1.8)
        im = np.zeros((h, n, 4), np.uint8)
        im[..., :3], im[..., 3] = (30, 16, 10), (np.clip((r - 0.62) / 0.8, 0, 1) ** 1.4 * 190).astype(np.uint8)
        p.im = Image.fromarray(im)
    s.add("vignette", 160, 90, 80, 45, vign)
    s.add("cloud", 260, 110, 130, 55, lambda p: [p.oval(x, y, r, r * 0.8, (255, 255, 252, 235), 0) for x, y, r in ((60, 70, 44), (110, 50, 50), (160, 56, 46), (205, 74, 38), (130, 78, 50))])
    s.add("z", 60, 60, 30, 30, lambda p: p.text("Z", 30, 30, 46, (255, 255, 255), stroke=3))
    s.add("bang", 60, 110, 30, 100, lambda p: p.text("!", 30, 54, 96, (250, 210, 70), stroke=4))
    s.add("cow", 390, 244, 195, 236, cow)
    s.add("duck", 184, 168, 92, 162, duck)

    def star(p):
        P = [((70 if k % 2 == 0 else 32) * math.sin(k * math.pi / 7) + 75, 75 - (70 if k % 2 == 0 else 32) * math.cos(k * math.pi / 7)) for k in range(14)]
        p.shape(P, (252, 214, 84), 4, False)
    s.add("star", 150, 150, 75, 75, star)
    s.add("shadow", 200, 40, 100, 20, lambda p: p.oval(100, 20, 96, 17, (30, 40, 30, 90), 0))


# ------------------------------------------------------------------ the timeline
class Film:
    def __init__(self, sheet, length):
        self.s, self.length, self.nodes = sheet, length, []

    def add(self, sprite, t0, t1, keys, parent=-1, col=(1, 1, 1), ease=1, **osc):
        """One piece. keys: (t, x, y, turn, sx, sy, alpha), later values may be left out. Oscillators: ra, rf, rp swing it
        by ra degrees, rf times a second, from rp turns in; ya, yf, yp lift it by |sin|; xa, xf shake it."""
        full = []
        for k in keys:
            k = tuple(k) + (0, 0, 0, 0, 1, None, 1)[len(k):]
            full += [round(float(v), 4) for v in (k[0], k[1], k[2], k[3], k[4], k[4] if k[5] is None else k[5], k[6])]
        n = dict(s=self.s.index[sprite] if sprite else -1, p=parent, t0=t0, t1=t1, e=ease, r=col[0], g=col[1], b=col[2], k=full)
        for q in ("ra", "rf", "rp", "ya", "yf", "yp", "xa", "xf"):
            n[q] = round(float(osc.get(q, 0)), 4)
        self.nodes.append(n)
        return len(self.nodes) - 1

    def fill(self, t0, t1, x, y, w, h, col, a=1, **k):
        return self.add("dot", t0, t1, [(t0, x + w / 2, y + h / 2, 0, w / 0.16, h / 0.16, a)], col=tuple(c / 255 for c in col), **k)

    def card(self, t0, t1, words, scale=1.25):
        self.add("card", t0, t1, [(t0, 8, 4.5, 0, 16.2 / 4.8)])
        self.add(words, t0, t1, [(t0, 8, 4.5, 0, scale * 0.96, scale * 0.96, 0), (t0 + 0.35, 8, 4.5, 0, scale), (t1, 8, 4.5, 0, scale * 1.03)], ease=0)

    def scroll(self, sprite, t0, t1, y, speed, w, sx=1.0, col=(1, 1, 1), start=0.0, sy=None):
        """Copies of a strip that repeats every w units, sliding left at speed units a second."""
        d = t1 - t0
        for k in range(int((16 + abs(speed) * d) / w) + 3):
            x = start + k * w - (w if speed >= 0 else abs(speed) * d + w)
            hit = [(x - speed * d * q / 40.0) for q in range(41)]
            on = [q for q, v in enumerate(hit) if -w < v < 16 + w]
            if on:
                a, b = t0 + d * max(0, on[0] - 1) / 40.0, t0 + d * min(40, on[-1] + 1) / 40.0
                self.add(sprite, round(a, 3), round(b, 3), [(t0, x, y, 0, sx, sy), (t1, x - speed * d, y, 0, sx, sy)], ease=0, col=col)

    def pony(self, t0, t1, keys, heads, gait="stand", neck=((0, 0),), parent=-1, ease=1, tint=(1, 1, 1), legs=True, neck_len=1.0, bob=None):
        """The whole pony. keys move its feet; heads: (from, to, face); neck: (t, degrees[, length])."""
        amp, f, ph, up = {"stand": (0, 0, (0, 0, 0, 0), 0.0), "walk": (20, 1.1, (0, 0.5, 0.25, 0.75), 0.05), "tiptoe": (13, 2.2, (0, 0.5, 0.25, 0.75), 0.12),
                          "gallop": (44, 2.5, (0, 0.12, 0.5, 0.62), 0.3), "dangle": (12, 0.8, (0, 0.3, 0.5, 0.8), 0.0)}[gait]
        if bob is not None:
            up = bob
        if parent < 0 and gait in ("stand", "walk", "tiptoe") and len(keys[0]) < 5:
            self.add("shadow", t0, t1, [(k[0], k[1], k[2] + 0.03, 0, 1.9, 1.2) for k in keys], ease=ease)
        g = self.add(None, t0, t1, keys, parent, ease=ease, ya=up, yf=f)
        dim = tuple(c * 0.78 for c in tint)
        self.add("tail", t0, t1, [(t0, -1.42, 2.62, -8)], g, tint, ra=12 if gait != "gallop" else 18, rf=0.7 if gait != "gallop" else 2.5)
        for k, x in enumerate((-0.92, 1.12)):
            if legs:
                self.add("leg", t0, t1, [(t0, x + 0.12, 1.5)], g, dim, ra=amp, rf=f, rp=ph[2 + k])
        self.add("body", t0, t1, [(t0, 0, 2.1)], g, tint, ra=3 if gait == "gallop" else 0, rf=2.5)
        for k, x in enumerate((-1.18, 0.86)):
            if legs:
                self.add("leg", t0, t1, [(t0, x, 1.45)], g, tint, ra=amp, rf=f, rp=ph[k])
        n = self.add("neck", t0, t1, [(t0 + q[0], 1.18, 2.35, q[1], 1, q[2] if len(q) > 2 else neck_len) for q in neck], g, tint, ra=0 if gait == "stand" else 4, rf=f)
        for a, b, face in heads:
            self.add("head_" + face, a, b, [(t0 + q[0], 0.22, 1.52, -q[1] * 0.8, 1, 1 / (q[2] if len(q) > 2 else neck_len)) for q in neck], n, tint)
        return g, n

    def zzz(self, t0, t1, x, y):
        for k in range(int((t1 - t0) / 0.8)):
            t = t0 + k * 0.8
            self.add("z", t, min(t1, t + 2.2), [(t, x, y, -10, 0.3, None, 0), (t + 0.5, x + 0.3, y + 0.5, 10, 0.6), (t + 2.2, x + 1.0, y + 2.0, -10, 1.2, None, 0)], ease=0)

    def end(self, t, x, y):
        g = self.add("iris", t, self.length, [(t, x, y, 0, 11), (t + 1.3, x, y, 0, 1.1), (t + 1.9, x, y, 0, 1.25), (t + 2.3, x, y, 0, 0.02)])
        for dx, dy in ((-201.2, 0), (201.2, 0), (0, 201.2), (0, -201.2)):
            self.add("dot", t, self.length, [(t, dx, dy, 0, 2500)], g, (16 / 255, 12 / 255, 18 / 255))
        self.card(t + 2.5, self.length, "end", 1.5)

    def finish(self):
        self.add("vignette", 0, self.length, [(0, 8, 4.5, 0, 10.2)])
        for n in self.nodes:                                                      # a fair chance of a float the same in both players
            n["t0"], n["t1"] = round(n["t0"], 4), round(min(n["t1"], self.length), 4)
        return dict(length=self.length, size=SIZE, sprites=self.s.sprites, nodes=self.nodes)


# ------------------------------------------------------------------ Screen A: Biscuit and the Runaway Carrot
def film_a():
    s = Sheet()
    common(s, ((120, 190, 226), (186, 224, 232), (250, 236, 196)), (222, 130, 70))
    horse(s, (196, 122, 70), (150, 86, 50), (232, 178, 124), (250, 226, 164))
    O, G = (244, 138, 48), (96, 160, 74)

    def carrot(face):
        def draw(p):
            for dx, r in ((-22, -16), (0, 0), (22, 16)):
                p.shape([(80 + dx * 0.3, 66), (68 + dx + r, 30), (80 + dx * 1.5 + r, 4), (94 + dx + r, 32)], G)
            p.shape([(34, 82), (80, 58), (126, 82), (118, 150), (92, 220), (80, 236), (68, 220), (42, 150)], O)
            for y, a, b in ((106, 40, 62), (176, 90, 108), (196, 62, 76)):
                p.line([(a, y), (b, y + 3)], (206, 104, 34), 4)
            for x in (64, 98):
                if face == "love":
                    p.shape([(x, 142), (x - 14, 124), (x - 7, 114), (x, 121), (x + 7, 114), (x + 14, 124)], (222, 60, 84), 2)
                else:
                    r = 17 if face == "shock" else 13
                    p.oval(x, 126, r, r + 3, (255, 255, 255), 3), p.oval(x + (0 if face == "shock" else 3), 128, 5, 6, INK, 0)
            if face == "shock":
                p.oval(81, 168, 10, 14, (128, 38, 46), 3)
            else:
                p.line([(64, 156), (81, 168), (98, 156)], INK, 4, True)
        return draw
    for f in ("calm", "shock", "love"):
        s.add("carrot_" + f, 160, 242, 80, 236, carrot(f))
    s.add("stick", 40, 90, 12, 8, lambda p: [p.line([(12, 8), (14, 74)], INK, 7), p.line([(14, 76), (32, 78)], INK, 9)])
    s.add("arm", 24, 70, 12, 8, lambda p: [p.line([(12, 8), (12, 54)], INK, 6), p.oval(12, 58, 9, 9, (255, 255, 255), 3)])

    def hills(p):
        for k, (b, a, c) in enumerate(((120, 60, (150, 190, 170)), (190, 40, (120, 176, 110)))):
            P = [(x, b + a * math.sin(x / 800 * 2 * math.pi + k * 2) * 0.6 + a * 0.4 * math.sin(x / 800 * 6 * math.pi + k)) for x in range(0, 801, 8)]
            p.d.polygon(p.p(P + [(800, 260), (0, 260)]), fill=c)
        for x in (90, 330, 610):
            p.oval(x, 176, 34, 30, (86, 142, 84), 0), p.oval(x + 34, 184, 26, 22, (98, 154, 90), 0)
    s.add("hills", 800, 260, 0, 260, hills)
    s.add("fence", 400, 130, 0, 126, lambda p: [p.shape([(0, y), (400, y), (400, y + 16), (0, y + 16)], (244, 238, 222), 3, False) for y in (34, 74)]
          + [p.shape([(x, 12), (x + 20, 12), (x + 20, 128), (x, 128)], (250, 246, 232), 3, False) for x in (60, 260)])
    s.add("jump", 180, 170, 90, 166, lambda p: [p.shape([(x, 6), (x + 20, 6), (x + 20, 164), (x, 164)], (250, 246, 232), 4, False) for x in (6, 154)]
          + [p.shape([(20 + q * 20, y), (40 + q * 20, y), (40 + q * 20, y + 18), (20 + q * 20, y + 18)], ((222, 70, 60), (250, 246, 232))[(q + r) % 2], 2, False) for r, y in enumerate((36, 84, 126)) for q in range(7)])
    s.add("tuft", 60, 40, 30, 38, lambda p: p.shape([(6, 38), (10, 12), (20, 28), (30, 4), (38, 28), (52, 12), (54, 38)], (92, 146, 70), 0, False))
    s.add("skate", 100, 50, 50, 14, lambda p: [p.shape([(8, 4), (92, 4), (92, 20), (8, 20)], (206, 70, 60), 4, False), p.oval(26, 34, 13, 13, (250, 214, 90)), p.oval(74, 34, 13, 13, (250, 214, 90))])
    s.add("leaves", 200, 170, 100, 160, lambda p: [p.shape([(100 + dx * 0.25, 166), (82 + dx, 90), (100 + dx * 1.5, 8 + abs(dx) * 0.6), (122 + dx, 92)], G) for dx in (-44, 44, -20, 20, 0)])
    s.add("suit", 330, 196, 165, 98, lambda p: [p.shape([(22, 100), (70, 30), (180, 18), (290, 40), (318, 100), (290, 158), (180, 180), (70, 166)], O)]
          + [p.line([(x, y), (x + 34, y + 4)], (206, 104, 34), 5) for x, y in ((80, 66), (150, 130), (220, 62), (110, 110), (236, 116))])
    s.add("heart", 90, 84, 45, 42, lambda p: p.shape([(45, 78), (8, 38), (14, 12), (34, 10), (45, 26), (56, 10), (76, 12), (82, 38)], (226, 66, 90)))
    s.add("apple", 110, 116, 55, 110, lambda p: [p.line([(56, 30), (60, 8)], INK, 6), p.shape([(60, 18), (84, 4), (92, 16), (72, 28)], G, 3), p.shape([(54, 32), (82, 24), (102, 52), (90, 96), (56, 106), (22, 96), (8, 52), (28, 24)], (212, 50, 52)),
                                                p.shape([(26, 44), (36, 36), (30, 62)], (250, 170, 160), 0)])
    gradient(s, "dusk", ((106, 92, 150), (222, 130, 128), (255, 196, 124)))
    s.add("sun", 260, 260, 130, 130, lambda p: [p.oval(130, 130, 126, 126, (255, 222, 130, 90), 0), p.oval(130, 130, 92, 92, (255, 206, 96), 0)])
    lettering(s, "title", (("BISCUIT", 104), ("and the", 40), ("RUNAWAY CARROT", 78), ("A Majestic Moving Picture", 30)))
    for n, t in (("c1", (("Biscuit loved breakfast.", 62),)), ("c2", (("Breakfast did not", 62), ("love Biscuit.", 62))), ("c3", (("He tried wheels.", 66),)), ("c4", (("He tried a very", 60), ("clever disguise.", 60))),
                 ("c5", (("And so they became", 56), ("best friends.", 56))), ("end", (("THE END", 100),))):
        lettering(s, n, t)
    used = s.pack()
    f = Film(s, 68.0)

    def pasture(t0, t1, speed=0.0, warm=1.0):
        w = (1.0, 0.55 + 0.45 * warm, 0.4 + 0.6 * warm)
        f.add("sky" if warm == 1 else "dusk", t0, t1, [(t0, 8, 0, 0, 105, 3.6)])
        for k in range(3):
            f.add("cloud", t0, t1, [(t0, 2.5 + k * 6, 7.4 - (k % 2) * 0.9, 0, 1.0 + 0.2 * k), (t1, 2.5 + k * 6 - (0.4 + speed * 0.08) * (t1 - t0) * 0.6, 7.4 - (k % 2) * 0.9, 0, 1.0 + 0.2 * k)], ease=0, col=w)
        f.scroll("hills", t0, t1, 2.3, speed * 0.25, 7.98, col=w)
        if warm == 1:
            f.scroll("fence", t0, t1, 2.2, speed * 0.8, 3.99, col=w)
        f.fill(t0, t1, -0.5, -0.5, 17, 3.0, tuple(int(a * b) for a, b in zip((126, 178, 86), w)))
        f.fill(t0, t1, -0.5, -0.5, 17, 1.2, tuple(int(a * b) for a, b in zip((108, 160, 74), w)))
        f.scroll("tuft", t0, t1, 1.5, speed * 1.1, 3.1, col=w)
        f.scroll("tuft", t0, t1, 0.3, speed * 1.5, 4.3, 1.4, col=w, start=1.0)

    def carrot_man(t0, t1, keys, faces, run=False, wave=False, parent=-1, ease=1, still=False):
        a, q = (0, 0) if still else (50, 3.2) if run else (26, 1.8)
        g = f.add(None, t0, t1, keys, parent, ease=ease, ya=0 if still else 0.22 if run else 0.1, yf=q)
        for k, x in enumerate((-0.2, 0.2)):
            f.add("stick", t0, t1, [(t0, x, 0.68)], g, ra=a, rf=q, rp=0.5 * k)
        f.add("arm", t0, t1, [(t0, -0.38, 1.75, -30)], g, ra=a or 5, rf=q or 0.6)
        for x, y, face in faces:
            f.add("carrot_" + face, x, y, [(t0, 0, 0.55)], g, ra=4, rf=q or 0.5)
        f.add("arm", t0, t1, [(t0, 0.38, 1.75, 150 if wave else 30)], g, ra=30 if wave else a or 5, rf=2.0 if wave else q or 0.6, rp=0.5)
        return g

    f.card(0, 4.2, "title")
    # asleep, and breakfast walks in
    pasture(4.2, 11.4)
    f.pony(4.2, 11.4, [(4.2, 4.4, 0.9)], ((4.2, 8.7, "sleep"), (8.7, 9.6, "shock"), (9.6, 11.4, "lick")), neck=((0, -14), (4.3, -14), (4.6, 12), (5.2, 6), (7.2, -8)))
    f.zzz(4.6, 8.6, 6.9, 4.6)
    carrot_man(4.2, 11.4, [(4.2, 17.2, 0.9, 0, -1, 1), (8.4, 10.6, 0.9, 0, -1, 1), (11.4, 10.6, 0.9, 0, -1, 1)], ((4.2, 11.4, "calm"),), wave=False, ease=0)
    f.add("bang", 8.7, 9.6, [(8.7, 6.4, 5.9, 0, 0.2), (8.9, 6.4, 5.9, 0, 1.3), (9.6, 6.4, 5.9, 0, 1.0)])
    f.card(11.4, 13.8, "c1")
    # tiptoe, tiptoe, SNAP
    pasture(13.8, 20.4)
    f.pony(13.8, 18.2, [(13.8, 1.5, 0.9), (18.2, 7.6, 0.9)], ((13.8, 18.2, "calm"),), "tiptoe", ((0, -26), (4.4, -26)), ease=0)
    f.pony(18.2, 20.4, [(18.2, 7.6, 0.9), (18.45, 8.5, 0.9), (20.4, 8.4, 0.9)], ((18.2, 18.6, "happy"), (18.6, 20.4, "shock")), neck=((0, -26), (0.22, -58, 1.35), (0.7, -58, 1.35), (1.1, 6, 1.0)))
    carrot_man(13.8, 18.2, [(13.8, 11.6, 0.9)], ((13.8, 18.2, "calm"),), still=True)
    carrot_man(18.2, 20.4, [(18.2, 11.6, 0.9), (18.4, 11.9, 3.6), (18.9, 12.6, 0.9), (20.0, 18.5, 0.9), (20.4, 19, 0.9)], ((18.2, 20.4, "shock"),), run=True, ease=0)
    f.card(20.4, 23.0, "c2")
    # the chase, over a jump, with a cow and a duck
    pasture(23.0, 33.2, 7.0)
    f.add("cow", 24.5, 28.0, [(24.5, 18.5, 1.9), (28.0, 18.5 - 7.0 * 3.5, 1.9)], ease=0, ra=2, rf=1)
    for t in (28.6, 31.2):
        f.add("jump", t, t + 2.6, [(t, 17.5, 0.8), (t + 2.6, 17.5 - 7.7 * 2.6, 0.8)], ease=0)

    def hop(t0, t1, x, base, times, high=2.5, dx=0.0):
        K = [(t0, x, base)]
        for c in times:
            K += [(c - 0.42, x, base, 0), (c - 0.2, x, base + high * 0.75, 16), (c, x, base + high, 0), (c + 0.2, x, base + high * 0.75, -16), (c + 0.42, x, base, 0)]
        return K + [(t1, x + dx, base)]
    carrot_man(23.0, 33.2, hop(23.0, 33.2, 11.9, 0.9, (29.33, 31.93), 2.7), ((23.0, 33.2, "shock"),), run=True, ease=0)
    f.pony(23.0, 33.2, hop(23.0, 33.2, 5.6, 0.7, (30.15, 32.75)), ((23.0, 26.6, "happy"), (26.6, 27.6, "shock"), (27.6, 33.2, "lick")), "gallop", ((0, -22), (10, -22)), ease=0)
    f.add("duck", 27.0, 33.2, [(27.0, -1.5, 0.7), (28.4, 1.6, 0.7)] + hop(28.6, 33.2, 1.6, 0.7, (30.7,), 2.8)[1:], ease=0, ya=0.3, yf=4, ra=8, rf=4)
    f.card(33.2, 35.4, "c3")
    # roller skates
    pasture(35.4, 42.6, 0.0)
    carrot_man(35.4, 39.2, [(35.4, 3.0, 0.9), (39.2, 12.0, 0.9)], ((35.4, 39.2, "calm"),), run=True, ease=0)
    carrot_man(39.2, 42.6, [(39.2, 12.0, 0.9)], ((39.2, 40.4, "shock"), (40.4, 42.6, "calm")), still=True, wave=True)
    g, _ = f.pony(36.4, 40.2, [(36.4, -3.5, 1.05), (38.2, 4.0, 1.05, 3), (39.2, 10.0, 1.05, -6), (40.2, 20.0, 1.05, -8)], ((36.4, 38.4, "happy"), (38.4, 40.2, "shock")), neck=((0, -10), (1.9, -10), (2.3, 14)), ease=0, bob=0)
    for x in (-1.18, -0.8, 0.86, 1.24):
        f.add("skate", 36.4, 40.2, [(36.4, x, 0.02)], g, xa=0.04, xf=9)
    for k in range(6):
        f.add("cloud", 37.2 + k * 0.4, 38.2 + k * 0.4, [(37.2 + k * 0.4, -1.5 + k * 2.4, 1.2, 0, 0.25), (38.2 + k * 0.4, -2.2 + k * 2.4, 1.6, 0, 0.6, None, 0)], ease=0)
    f.add("star", 40.4, 41.5, [(40.4, 15.2, 2.6, 0, 0.3), (40.6, 15.2, 2.6, 30, 3.4), (41.5, 15.2, 2.6, 60, 2.6, None, 0)])
    for k in range(4):
        f.add("star", 40.5, 42.2, [(40.5, 15.2, 2.6, 0, 0.3), (41.2, 13.4 - k * 0.7, 6.4 - k * 0.9, 200, 0.6), (42.2, 12.4 - k, 0.8, 400, 0.4)], ease=0)
    f.card(42.6, 45.0, "c4")
    # the disguise
    pasture(45.0, 54.0)
    carrot_man(45.0, 54.0, [(45.0, 11.6, 0.9, 0, -1, 1), (50.6, 11.6, 0.9, 0, -1, 1), (51.4, 10.6, 0.9, 0, -1, 1), (54.0, 10.6, 0.9, 0, -1, 1)], ((45.0, 48.6, "calm"), (48.6, 54.0, "love")), still=True)
    for a, b, K, H, gait in ((45.0, 48.4, [(45.0, -3.0, 0.9), (48.4, 5.6, 0.9)], ((45.0, 48.4, "calm"),), "walk"), (48.4, 54.0, [(48.4, 5.6, 0.9)], ((48.4, 50.0, "happy"), (50.0, 54.0, "shock")), "stand")):
        g, n = f.pony(a, b, K, H, gait, neck=((0, 0), (2.9, 0), (3.2, -10)), ease=0)
        f.add("suit", a, b, [(a, 0, 2.1)], g)
        f.add("leaves", a, b, [(a, 0.1, 2.15, 14, 0.9)], n, ra=5, rf=1.1)
    for k in range(9):
        t = 48.7 + k * 0.55
        f.add("heart", t, t + 1.9, [(t, 10.6 + (k % 3) * 0.6, 3.6, -10, 0.2), (t + 0.4, 10.4 + (k % 3) * 0.7, 4.4, 12, 0.8 + 0.2 * (k % 2)), (t + 1.9, 10.2 + (k % 3) * 0.9, 7.4, -12, 0.7, None, 0)], ease=0)
    f.card(54.0, 56.4, "c5")
    # a picnic at sunset, and an apple with other plans
    pasture(56.4, 68.0, 0, 0.35)
    f.add("sun", 56.4, 68.0, [(56.4, 11.5, 4.4, 0, 1.3), (66, 11.5, 3.3, 0, 1.3)])
    f.scroll("hills", 56.4, 68.0, 2.0, 0, 7.98, col=(1.0, 0.68, 0.6))
    f.fill(56.4, 68.0, -0.5, -0.5, 17, 2.8, (150, 128, 66))
    f.pony(56.4, 68.0, [(56.4, 4.6, 0.8)], ((56.4, 59.0, "happy"), (59.0, 60.6, "lick"), (60.6, 68.0, "shock")), neck=((0, 0), (2.4, 0), (3.0, -30), (4.1, -30), (4.4, 10)))
    carrot_man(56.4, 68.0, [(56.4, 8.9, 0.8, 0, -1, 1)], ((56.4, 60.4, "calm"), (60.4, 68.0, "shock")), still=True)
    ag = f.add(None, 56.4, 68.0, [(56.4, 7.4, 0.6), (60.3, 7.4, 0.6), (60.5, 7.4, 1.3), (61.0, 7.4, 1.0), (61.4, 7.4, 1.0), (63.4, 17.5, 1.0)], ease=0)
    for k in range(2):
        f.add("stick", 60.4, 64.0, [(60.4, -0.15 + 0.3 * k, 0.3, 0, 0.8, 0.1), (60.6, -0.15 + 0.3 * k, 0.3, 0, 0.8)], ag, ra=50, rf=3.4, rp=0.5 * k)
    f.add("apple", 56.4, 64.0, [(56.4, 0, 0.1)], ag, ra=5, rf=3)
    f.end(62.6, 6.6, 5.2)
    return "film_a", f, used


# ------------------------------------------------------------------ Screen B: Pickle Goes to the Moon
def film_b():
    s = Sheet()
    common(s, ((22, 24, 62), (46, 52, 110), (112, 98, 150)), (120, 170, 214))
    horse(s, (214, 212, 220), (120, 104, 160), (246, 244, 248), (134, 112, 182))

    def moon(bite):
        def draw(p):
            n = 420 * SS
            y, x = np.mgrid[0:n, 0:n] / SS
            r = np.hypot(x - 210, y - 210)
            a = np.clip((200 - r) * SS, 0, 1)
            shade = 1 - 0.16 * np.clip((x - y + 60) / 320, 0, 1)
            rgb = np.array((252, 240, 196), np.float32) * shade[..., None]
            for cx, cy, cr in ((140, 130, 34), (260, 110, 24), (286, 230, 44), (170, 260, 28), (110, 220, 18), (230, 330, 30), (220, 184, 14), (330, 150, 16)):
                q = np.hypot(x - cx, y - cy)
                rgb = np.where((q < cr)[..., None], np.array((228, 208, 156), np.float32), rgb)
            if bite:                                                            # a wavy bite from the right
                ang = np.arctan2(y - 170, x - 210 - bite)
                a = a * np.clip((np.hypot(x - 210 - bite, y - 170) - 190 - 7 * np.sin(ang * 26)) * SS, 0, 1)
            p.im = Image.fromarray(np.dstack([np.clip(rgb, 0, 255), a * 255]).astype(np.uint8))
        return draw
    for k, b in ((0, 0), (1, 290), (2, 190), (3, 100)):
        s.add(f"moon{k}", 420, 420, 210, 210, moon(b))

    def ground(p):
        rolling(p, 42, ((14, 2, 0.6), (8, 3, 2.0)), (232, 214, 166), 5)
        for x, y, r in ((120, 90, 40), (330, 110, 54), (560, 84, 36), (700, 130, 48), (210, 160, 30), (470, 170, 34)):
            p.oval(x, y, r, r * 0.42, (206, 184, 134), 3, (176, 152, 108))
    s.add("moonland", 800, 230, 400, 60, ground)
    s.add("barrel", 230, 300, 115, 292, lambda p: [p.shape([(40, 14), (115, 4), (190, 14), (214, 150), (190, 288), (40, 288), (16, 150)], (188, 124, 74))]
          + [p.line([(x, 20), (x + (x - 115) * 0.16, 150), (x, 282)], (138, 86, 50), 4, True) for x in (74, 115, 156)]
          + [p.shape([(a, y), (230 - a, y), (230 - a, y + 20), (a, y + 20)], (150, 156, 168), 3, False) for a, y in ((26, 56), (26, 218))] + [p.oval(115, 138, 40, 40, (178, 222, 240)), p.line([(92, 128), (106, 114)], (255, 255, 255), 6)])
    s.add("cone", 210, 150, 105, 146, lambda p: [p.shape([(8, 144), (60, 60), (105, 6), (150, 60), (202, 144)], (222, 74, 64), 4), p.oval(105, 14, 11, 11, (252, 214, 84))])
    s.add("fin", 100, 150, 92, 20, lambda p: p.shape([(94, 10), (46, 44), (8, 142), (94, 116)], (222, 74, 64), 4, False))
    s.add("flame", 130, 200, 65, 6, lambda p: [p.shape([(18, 8), (112, 8), (106, 90), (65, 192), (24, 90)], (250, 150, 50), 0), p.shape([(38, 8), (92, 8), (86, 66), (65, 128), (44, 66)], (255, 232, 130), 0)])
    s.add("glass", 240, 240, 120, 120, glass)
    s.add("spark", 40, 40, 20, 20, lambda p: p.shape([(20, 0), (24, 16), (40, 20), (24, 24), (20, 40), (16, 24), (0, 20), (16, 16)], (255, 250, 224), 0, False))
    s.add("bubble", 330, 260, 60, 250, lambda p: [p.oval(x, y, r, r * 0.86, (250, 250, 255), 0) for x, y, r in ((110, 90, 70), (180, 74, 74), (250, 100, 64), (170, 130, 76), (62, 214, 18), (36, 242, 9))]
          + [p.shape([(130, 84), (190, 66), (238, 88), (178, 108)], (255, 255, 255), 4, False), p.shape([(130, 84), (178, 108), (178, 158), (130, 134)], (226, 230, 240), 4, False), p.shape([(178, 108), (238, 88), (238, 138), (178, 158)], (206, 212, 226), 4, False)])
    s.add("barn", 360, 320, 180, 316, lambda p: [p.shape([(20, 130), (70, 50), (180, 10), (290, 50), (340, 130), (340, 316), (20, 316)], (150, 54, 60), 5, False), p.shape([(110, 170), (250, 170), (250, 316), (110, 316)], (112, 38, 48), 4, False),
                                                p.line([(112, 172), (248, 314)], (236, 226, 214), 8), p.line([(248, 172), (112, 314)], (236, 226, 214), 8), p.oval(180, 96, 26, 26, (252, 220, 130))])
    s.add("hill", 800, 180, 400, 176, lambda p: rolling(p, 66, ((22, 1, 2.6), (12, 3, 0.4)), (46, 74, 78), 0))
    s.add("salt", 560, 240, 280, 120, lambda p: [p.shape([(280 + (270 if k % 2 == 0 else 190) * math.cos(k * math.pi / 13), 120 + (114 if k % 2 == 0 else 78) * math.sin(k * math.pi / 13)) for k in range(26)], (252, 214, 84), 5, False),
                                                p.text("SALT!", 280, 118, 104, (206, 54, 52), stroke=4, ink=(255, 250, 236))])
    lettering(s, "title", (("PICKLE", 110), ("goes to the", 40), ("MOON", 110), ("A Majestic Moving Picture", 30)))
    for n, t in (("c1", (("Pickle heard the moon", 58), ("was made of sugar.", 58))), ("c2", (("So he built a rocket.", 62),)), ("c3", (("Three... two... one...", 56), ("NEIGH!", 100))), ("c4", (("He took one", 60), ("little lick.", 60))),
                 ("c5", (("It was not sugar.", 58), ("It was even better.", 58))), ("c6", (("And that is why the", 54), ("moon changes shape.", 54))), ("end", (("THE END", 100),))):
        lettering(s, n, t)
    used = s.pack()
    f = Film(s, 72.0)
    rng = np.random.default_rng(5)

    def stars(t0, t1, vx=0.0, vy=0.0, n=34, low=0.0):
        for k in range(n):
            x, y, z = 16 * rng.random(), low + (9 - low) * rng.random(), 0.25 + 0.5 * rng.random()
            d = t1 - t0
            if vx or vy:                                                        # each star crosses once and a new one follows
                x, y = x + max(0, vx) * d * rng.random(), y + max(0, vy) * d * rng.random()
            f.add("spark", t0, t1, [(t0, x, y, 0, z), (t1, x - vx * d, y - vy * d, 0, z)], ease=0, ra=20, rf=0.3 + 0.5 * rng.random(), rp=rng.random())

    def ranch(t0, t1, moon=0, mx=12.2, my=6.7, sc=0.75, barn=True):
        f.add("sky", t0, t1, [(t0, 8, 0, 0, 105, 3.6)])
        stars(t0, t1, low=3.4, n=22)
        for a, b, k in (moon if isinstance(moon, tuple) else ((t0, t1, moon),)):
            f.add(f"moon{k}", a, b, [(a, mx, my, 0, sc * 1.12), (a + 0.25, mx, my, 0, sc), (b, mx, my, 0, sc)])
        f.scroll("hill", t0, t1, 1.7, 0, 7.98)
        if barn:
            f.add("barn", t0, t1, [(t0, 2.0, 1.9, 0, 0.95)])
        f.fill(t0, t1, -0.5, -0.5, 17, 2.6, (52, 92, 74))
        f.fill(t0, t1, -0.5, -0.5, 17, 1.0, (42, 78, 66))

    def rocket(t0, t1, keys, fire=True, rider=None, ease=1, parent=-1, shake=0.0):
        g = f.add(None, t0, t1, keys, parent, ease=ease, xa=shake, xf=11)
        if fire:
            f.add("flame", t0, t1, [(t0, 0, 0.12, 0, 1.2, 1.1)], g, ra=4, rf=9, ya=0.12, yf=8)
        f.add("fin", t0, t1, [(t0, -0.8, 1.2)], g)
        f.add("fin", t0, t1, [(t0, 0.8, 1.2, 0, -1, 1)], g)
        if rider:
            n = f.add("neck", t0, t1, [(t0, -0.1, 2.5, 0, 0.8)], g, ra=5, rf=1.2)
            for a, b, face in rider:
                f.add("head_" + face, a, b, [(a, 0.22, 1.52)], n)
            f.add("glass", t0, t1, [(t0, 0.75, 1.5, 0, 1.45)], n)
        f.add("barrel", t0, t1, [(t0, 0, 0)], g)
        return g

    f.card(0, 4.2, "title")
    ranch(4.2, 11.0, 0, 12.4, 6.4, 0.85)
    f.pony(4.2, 11.0, [(4.2, 6.2, 0.9)], ((4.2, 7.0, "calm"), (7.0, 9.4, "happy"), (9.4, 11.0, "lick")), neck=((0, -10), (1.6, 14), (6.8, 14)))
    f.add("bubble", 6.6, 11.0, [(6.6, 6.0, 5.4, 0, 0.1), (7.0, 6.0, 5.4, 0, 1.05), (11.0, 6.0, 5.5, 0, 1.05)], ra=2, rf=0.4)
    f.card(11.0, 13.8, "c1")
    f.card(13.8, 15.8, "c2")
    ranch(15.8, 23.2, 0, 13.6, 7.0, 0.55, barn=False)
    f.pony(15.8, 23.2, [(15.8, 4.2, 0.9)], ((15.8, 19.4, "calm"), (19.4, 21.6, "happy"), (21.6, 23.2, "calm")), neck=((0, 0), (0.9, 12), (1.6, -6), (2.3, 12), (3.0, -6), (3.6, 10), (7.0, 4)))

    def drop(sprite, t, x, y, **k):
        f.add(sprite, t, 23.2, [(t, x, 11), (t + 0.45, x, y), (t + 0.6, x, y + 0.7), (t + 0.8, x, y), (23.2, x, y)], ease=0, **k)
    drop("barrel", 16.4, 10.8, 1.2)
    for sx in (-1, 1):
        f.add("fin", 17.9, 23.2, [(17.9, 10.8 + sx * 6, 2.4, 0, sx, 1) if sx > 0 else (17.9, 4.8, 2.4), (18.3, 10.8 + sx * 0.8, 2.4, 0, -sx, 1), (23.2, 10.8 + sx * 0.8, 2.4, 0, -sx, 1)], ease=0)
    drop("cone", 19.2, 10.8, 4.05)
    f.add("duck", 20.4, 23.2, [(20.4, 17.2, 0.8, 0, -1, 1), (22.2, 13.6, 0.8, 0, -1, 1), (23.2, 13.6, 0.8, 0, -1, 1)], ease=0, ya=0.12, yf=3)
    f.card(23.2, 26.6, "c3")
    # lift off
    f.add("sky", 26.6, 33.4, [(26.6, 8, 0, 0, 105, 3.6), (28.4, 8, 0, 0, 105, 3.6), (33.4, 8, -22, 0, 105, 14)], ease=0)
    stars(28.6, 33.4, 0, 5.0, 40)
    land = f.add(None, 26.6, 33.4, [(26.6, 0, 0), (28.4, 0, 0), (30.2, 0, -7), (33.4, 0, -30)], ease=0)
    f.add("hill", 26.6, 33.4, [(26.6, 4, 1.7)], land), f.add("hill", 26.6, 33.4, [(26.6, 11.9, 1.7)], land)
    f.add("barn", 26.6, 33.4, [(26.6, 2.6, 1.9)], land)
    f.fill(26.6, 33.4, -0.5, -0.5, 17, 2.6, (52, 92, 74), parent=land)
    f.add("cow", 26.6, 33.4, [(26.6, 13.6, 0.7, 0, -1, 1)], land)
    for k in range(10):
        t = 26.8 + 0.17 * k
        f.add("cloud", t, t + 1.7, [(t, 8, 1.1, 0, 0.3), (t + 1.7, 8 + (k - 4.5) * 1.3, 1.0 + 0.3 * (k % 3), 0, 1.5, None, 0)], land, ease=0)
    rocket(26.6, 33.4, [(26.6, 8, 1.2), (28.2, 8, 1.2), (30.0, 8, 3.2), (33.4, 8, 3.0)], True, ((26.6, 28.4, "calm"), (28.4, 33.4, "shock")), shake=0.05)
    # space, and the cow is already there
    f.fill(33.4, 40.0, -0.5, -0.5, 17, 10, (18, 18, 48))
    stars(33.4, 40.0, 1.6, 0.4, 46)
    f.add("moon0", 33.4, 40.0, [(33.4, 14.2, 7.4, 0, 0.5), (40.0, 13.2, 6.6, 0, 1.0)])
    rocket(33.4, 40.0, [(33.4, -2.5, 1.0, -58), (36.6, 5.0, 3.0, -62), (40.0, 9.0, 4.0, -54)], True, ((33.4, 36.4, "happy"), (36.4, 38.2, "shock"), (38.2, 40.0, "happy")), ease=0)
    cg = f.add(None, 34.8, 40.0, [(34.8, 18, 4.4, 10), (37.2, 10.6, 6.5, -14), (40.0, 1.0, 7.0, -60)], ease=0)
    f.add("cow", 34.8, 40.0, [(34.8, 0, -1.2, 0, 1)], cg), f.add("glass", 34.8, 40.0, [(34.8, 1.1, 0.4, 0, 0.95)], cg)
    # one small hop for a pony
    def moonscape(t0, t1):
        f.fill(t0, t1, -0.5, -0.5, 17, 10, (18, 18, 48))
        stars(t0, t1, 0, 0, 30, 3)
        for x in (4, 12):
            f.add("moonland", t0, t1, [(t0, x, 2.4, 0, 1.0, 1.5)])
    moonscape(40.0, 47.4)
    rocket(40.0, 41.8, [(40.0, 4.0, 9.5), (41.8, 4.0, 2.0)], True, ((40.0, 41.8, "happy"),))
    rocket(41.8, 47.4, [(41.8, 4.0, 2.0)], False)
    hops = [(41.8, 4.6, 1.9), (42.5, 5.6, 2.9), (43.3, 6.6, 1.1), (44.05, 7.8, 2.8), (44.8, 9.0, 1.1), (45.5, 10.0, 2.4), (46.2, 11.0, 1.1), (47.4, 11.0, 1.1)]
    g, n = f.pony(41.8, 47.4, hops, ((41.8, 47.4, "happy"),), "dangle", ((0, 0), (4.6, 0), (5.2, -34)))
    f.add("glass", 41.8, 47.4, [(41.8, 0.8, 1.5, 0, 1.45)], n)
    f.card(47.4, 49.8, "c4")
    # the lick, close up
    moonscape(49.8, 55.4)
    g = f.add(None, 49.8, 55.4, [(49.8, 3.6, 0.4, 0, 2.3)])
    n = f.add("neck", 49.8, 55.4, [(49.8, 0, 0.6, -10), (50.8, 0.3, 0.6, -34), (52.2, 0.3, 0.6, -34), (52.5, 0, 0.6, 8), (55.4, 0, 0.6, 0)], g)
    for a, b, face in ((49.8, 50.6, "calm"), (50.6, 52.3, "lick"), (52.3, 53.6, "shock"), (53.6, 55.4, "happy")):
        f.add("head_" + face, a, b, [(a, 0.22, 1.52, 0 if face != "lick" else 10)], n, ra=6 if face == "lick" else 0, rf=2.4)
    f.add("salt", 52.4, 55.4, [(52.4, 11.8, 6.6, -20, 0.2), (52.65, 11.8, 6.6, 8, 1.35), (52.9, 11.8, 6.6, 4, 1.15), (55.4, 11.8, 6.6, 4, 1.15)])
    f.card(55.4, 58.0, "c5")
    # back at the ranch: chomp, chomp, chomp
    ranch(58.0, 64.4, ((58.0, 59.4, 0), (59.4, 60.8, 1), (60.8, 62.2, 2), (62.2, 64.4, 3)), 8.0, 6.3, 1.0, barn=True)
    f.add("cow", 58.0, 64.4, [(58.0, 5.2, 0.8)], ra=2, rf=0.7)
    f.add("duck", 58.0, 64.4, [(58.0, 11.4, 0.8, 0, -1.3, 1.3)], ya=0.12, yf=1.4)
    for t in (59.4, 60.8, 62.2):
        for k in range(5):
            f.add("spark", t, t + 0.9, [(t, 9.2, 6.6, 0, 0.4), (t + 0.9, 9.6 + 0.5 * k, 7.6 - 0.9 * k, 90, 0.9, None, 0)], ease=0)
        f.add("bang", t + 0.1, t + 0.8, [(t + 0.1, 11.6, 2.6, 0, 0.3), (t + 0.25, 11.6, 2.6, 0, 0.9), (t + 0.8, 11.6, 2.6, 0, 0.8)])
    f.card(64.4, 66.8, "c6")
    f.fill(66.8, 72.0, -0.5, -0.5, 17, 10, (18, 18, 48))
    stars(66.8, 72.0, 0, 0, 40)
    f.add("moon3", 66.8, 72.0, [(66.8, 8, 4.4, 0, 1.75)])
    f.pony(66.8, 72.0, [(66.8, 6.6, 2.1, -4, 0.62)], ((66.8, 72.0, "sleep"),), neck=((0, -30), (6, -30)))
    f.zzz(66.9, 69.8, 8.3, 4.6)
    f.end(68.0, 8.1, 4.2)
    return "film_b", f, used


# ------------------------------------------------------------------ music and sound effects
RATE = 32000


class Tape:
    def __init__(self, seconds):
        self.a = np.zeros(int(seconds * RATE) + RATE, np.float32)
        self.rng = np.random.default_rng(3)

    def put(self, t, w, v=1.0):
        i = int(t * RATE)
        w = w[:max(0, len(self.a) - i)]
        self.a[i:i + len(w)] += w * v

    def tone(self, t, midi, d, v=0.2, kind="piano"):
        f = 440 * 2 ** ((midi - 69) / 12)
        n = int((d + (0.5 if kind == "piano" else 0.08)) * RATE)
        x = np.arange(n) / RATE
        if kind == "piano":                                                       # a slightly out-of-tune picture-house upright
            w = sum(np.sin(2 * np.pi * f * h * x * (1 + det)) * a * np.exp(-x * (2.2 + h * 1.1)) for h, a in ((1, 1), (2, 0.55), (3, 0.3), (4, 0.18), (6, 0.08)) for det in (-0.0014, 0.0016)) * 0.5
            w *= np.minimum(1, x / 0.004) * np.clip((d + 0.45 - x) / 0.4, 0, 1)
        elif kind == "flute":
            w = np.sin(2 * np.pi * f * x + 0.16 * np.sin(2 * np.pi * 5.2 * x)) + 0.2 * np.sin(4 * np.pi * f * x)
            w *= np.minimum(1, x / 0.05) * np.clip((d + 0.08 - x) / 0.08, 0, 1)
        else:                                                                     # plucked bass
            w = (np.sin(2 * np.pi * f * x) + 0.4 * np.sin(4 * np.pi * f * x)) * np.exp(-x * 5) * np.minimum(1, x / 0.004)
        self.put(t, w.astype(np.float32), v)

    def slide(self, t, f0, f1, d, v=0.22, wob=0.0):
        x = np.arange(int(d * RATE)) / RATE
        f = f0 * (f1 / f0) ** (x / d) * (1 + wob * np.sin(2 * np.pi * 14 * x))
        self.put(t, (np.sin(2 * np.pi * np.cumsum(f) / RATE) * np.minimum(1, x / 0.02) * np.clip((d - x) / 0.05, 0, 1)).astype(np.float32), v)

    def boing(self, t, v=0.3):
        x = np.arange(int(0.7 * RATE)) / RATE
        f = 150 + 120 * np.exp(-x * 4) * np.sin(2 * np.pi * 11 * x) + 60 * x
        ph = 2 * np.pi * np.cumsum(f) / RATE
        self.put(t, ((np.sin(ph) + 0.4 * np.sin(3 * ph)) * np.exp(-x * 5)).astype(np.float32), v)

    def noise(self, t, d, v=0.2, low=0.2, decay=6.0):
        n = int(d * RATE)
        w = self.rng.normal(0, 1, n).astype(np.float32)
        k = max(1, int(1 / low))
        w = np.convolve(w, np.ones(k, np.float32) / math.sqrt(k), mode="same")
        x = np.arange(n) / RATE
        self.put(t, w * np.exp(-x * decay) * np.minimum(1, x / 0.003), v)

    def clop(self, t, v=0.2, hi=1.0):
        x = np.arange(int(0.09 * RATE)) / RATE
        self.put(t, (np.sin(2 * np.pi * 820 * hi * x) * np.exp(-x * 60) + 0.5 * np.sin(2 * np.pi * 1450 * hi * x) * np.exp(-x * 90)).astype(np.float32), v)

    def neigh(self, t, v=0.26):
        x = np.arange(int(1.15 * RATE)) / RATE
        f = 620 + 520 * np.exp(-((x - 0.22) / 0.16) ** 2) - 260 * x
        f = f * (1 + 0.1 * np.sin(2 * np.pi * 12 * x) * np.clip(x * 4, 0, 1))
        ph = 2 * np.pi * np.cumsum(f) / RATE
        w = np.sin(ph) + 0.6 * np.sin(2 * ph) + 0.35 * np.sin(3 * ph) + 0.12 * self.rng.normal(0, 1, len(x))
        self.put(t, (w * np.minimum(1, x / 0.05) * np.clip((1.15 - x) / 0.35, 0, 1) * (0.8 + 0.2 * np.sin(2 * np.pi * 12 * x))).astype(np.float32), v * 0.6)

    def moo(self, t, v=0.25):
        x = np.arange(int(1.2 * RATE)) / RATE
        ph = 2 * np.pi * np.cumsum(150 + 26 * np.sin(np.pi * np.clip(x / 1.2, 0, 1))) / RATE
        w = sum(np.sin(h * ph) / h for h in range(1, 7))
        self.put(t, (w * np.minimum(1, x / 0.15) * np.clip((1.2 - x) / 0.3, 0, 1)).astype(np.float32), v * 0.6)

    def quack(self, t, v=0.2):
        for k in range(2):
            x = np.arange(int(0.16 * RATE)) / RATE
            ph = 2 * np.pi * np.cumsum(420 - 900 * x) / RATE
            self.put(t + 0.22 * k, (np.sign(np.sin(ph)) * np.exp(-x * 14) * np.minimum(1, x / 0.01)).astype(np.float32), v * 0.45)

    def save(self, path, seconds):
        a = self.a[:int(seconds * RATE)]
        a[-RATE:] *= np.linspace(1, 0, RATE)
        a = np.tanh(a / (np.sqrt(np.mean(a * a)) + 1e-6) * 0.16) * 0.86          # both films equally loud
        with tempfile.TemporaryDirectory() as tmp:
            w = os.path.join(tmp, "a.wav")
            with wave.open(w, "wb") as f:
                f.setnchannels(1), f.setsampwidth(2), f.setframerate(RATE)
                f.writeframes((a * 32767).astype("<i2").tobytes())
            subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", w, "-c:a", "libvorbis", "-q:a", "3", "-map_metadata", "-1", "-fflags", "+bitexact", "-flags:a", "+bitexact", path], check=True)


def rag(tp, t0, t1, beat=0.27, key=60, v=1.0, seed=1):
    """A stride-piano rag: low note and chord by turns, and a syncopated tune over it."""
    prog = ((0, 4, 7), (0, 4, 7), (9, 13, 16), (9, 13, 16), (2, 6, 9), (2, 6, 9), (7, 11, 14), (7, 11, 14))
    tune = ((12, 1), (16, 2), (12, 1), (19, 2), (16, 1), (14, 1), (13, 1), (16, 2), (21, 1), (19, 2), (16, 2), (14, 1), (18, 2), (21, 1), (18, 2), (14, 2), (11, 1), (14, 2), (17, 1), (19, 3), (None, 1))
    n = int((t1 - t0) / beat)
    for b in range(n):
        c = prog[(b // 4) % 8]
        if b % 2 == 0:
            tp.tone(t0 + b * beat, key + c[0 if b % 4 == 0 else 2] - 24, beat * 0.9, 0.24 * v)
        else:
            for q in c:
                tp.tone(t0 + b * beat, key + q - 12 + (12 if q < 5 else 0), beat * 0.5, 0.09 * v)
    t, k = 0.0, seed % 3
    while t < (t1 - t0) - beat:
        m, d = tune[k % len(tune)]
        if m is not None:
            tp.tone(t0 + t, key + m, d * beat * 0.5, 0.22 * v)
        t += d * beat
        k += 1


def waltz(tp, t0, t1, beat=0.36, key=57, v=1.0, lead="flute"):
    prog = ((0, 3, 7), (5, 8, 12), (0, 3, 7), (7, 11, 14), (0, 3, 7), (8, 12, 15), (3, 7, 10), (7, 11, 14))
    tune = ((12, 2), (15, 1), (19, 3), (17, 2), (15, 1), (12, 3), (12, 2), (15, 1), (14, 2), (11, 1), (7, 3), (12, 2), (19, 1), (20, 3), (19, 2), (15, 1), (14, 3))
    for b in range(int((t1 - t0) / beat)):
        c = prog[(b // 3) % 8]
        if b % 3 == 0:
            tp.tone(t0 + b * beat, key + c[0] - 12, beat, 0.26 * v, "bass")
        else:
            for q in c:
                tp.tone(t0 + b * beat, key + q, beat * 0.5, 0.07 * v)
    t, k = 0.0, 0
    while t < (t1 - t0) - beat:
        m, d = tune[k % len(tune)]
        tp.tone(t0 + t, key + m + 12, min(d * beat * 0.95, t1 - t0 - t), 0.12 * v, lead)
        t += d * beat
        k += 1


def fanfare(tp, t, key=60):
    for k, (m, d) in enumerate(((0, 0.18), (4, 0.18), (7, 0.18), (12, 0.6))):
        for q in (0, 4, 7):
            tp.tone(t + 0.2 * k, key + m + q, d, 0.12)


def sound_a(path):
    tp = Tape(68)
    fanfare(tp, 0.2), rag(tp, 1.3, 4.1, 0.27)
    waltz(tp, 4.3, 8.5, 0.34, 60, 0.8)                                            # drowsy morning
    for k in range(4):
        tp.noise(4.8 + k * 1.0, 0.7, 0.05, 0.03, 3)                              # snores
    for k in range(14):
        tp.clop(5.0 + k * 0.28, 0.05, 1.8)
    tp.slide(8.7, 500, 1500, 0.35), tp.neigh(9.7, 0.2), rag(tp, 9.7, 13.6, 0.27)
    for k in range(18):                                                          # tiptoe: single plucked notes
        tp.tone(13.9 + k * 0.23, 48 + (0, 3, 7, 6)[k % 4] + 12 * (k // 9), 0.12, 0.26, "bass")
    tp.noise(18.4, 0.12, 0.4, 0.5, 30), tp.boing(18.3), tp.slide(18.9, 700, 2200, 0.6, 0.16, 0.05), rag(tp, 20.5, 22.9, 0.25)
    rag(tp, 23.0, 33.0, 0.2, 62, 0.9)                                             # the chase
    for k in range(100):
        tp.clop(23.1 + k * 0.1, 0.1 if k % 4 < 3 else 0.0, 0.9 + 0.1 * (k % 3))
    tp.moo(25.9), tp.quack(28.2), tp.quack(31.4)
    for t in (28.95, 29.8, 31.55, 32.35):
        tp.slide(t, 400, 1100, 0.3, 0.13)
    rag(tp, 33.3, 36.3, 0.27)
    tp.slide(36.4, 300, 1700, 2.7, 0.12, 0.03), rag(tp, 36.4, 39.9, 0.16, 64, 0.7)
    tp.noise(40.4, 1.0, 0.7, 0.08, 5), tp.noise(40.4, 0.5, 0.4, 0.6, 9), tp.tone(40.5, 36, 0.8, 0.5), tp.boing(40.9)
    for k in range(5):
        tp.tone(41.3 + k * 0.16, 84 + (0, 4, 7, 4, 12)[k], 0.1, 0.12, "flute")
    rag(tp, 42.7, 48.4, 0.27, 58)
    waltz(tp, 48.7, 53.9, 0.38, 60, 1.0)                                          # love
    for k in range(6):
        tp.slide(48.8 + k * 0.8, 900, 1300, 0.12, 0.07)
    rag(tp, 54.1, 56.3, 0.25), waltz(tp, 56.5, 60.2, 0.4, 60, 0.8)
    tp.boing(60.4), tp.slide(61.3, 600, 2400, 0.9, 0.13, 0.05), tp.neigh(60.9, 0.2)
    for k in range(12):
        tp.clop(61.4 + k * 0.14, 0.09, 1.9)
    rag(tp, 62.6, 66.4, 0.2, 60), fanfare(tp, 66.5)
    tp.save(path, 68)


def sound_b(path):
    tp = Tape(72)
    fanfare(tp, 0.2, 57), waltz(tp, 1.3, 11.0, 0.36, 57)
    for k in range(6):
        tp.tone(6.7 + 0.08 * k, 84 + 2 * k, 0.1, 0.1, "flute")
    waltz(tp, 11.1, 15.7, 0.33, 57)
    rag(tp, 15.9, 23.0, 0.25, 60, 0.75)                                           # building
    for t, v in ((16.85, 0.5), (18.3, 0.35), (19.65, 0.4)):
        tp.noise(t, 0.4, v, 0.1, 12), tp.boing(t + 0.05, 0.2)
    tp.quack(21.8)
    for k, t in enumerate((23.6, 24.3, 25.0)):
        tp.tone(t, 72, 0.25, 0.3)
    tp.neigh(25.6, 0.42)
    tp.noise(26.6, 6.6, 0.34, 0.03, 0.35), tp.noise(28.2, 3.0, 0.2, 0.2, 0.9), tp.slide(28.2, 200, 1600, 4.6, 0.12), tp.moo(27.0)
    waltz(tp, 33.5, 47.2, 0.4, 60)                                                # adrift
    tp.moo(36.8, 0.3)
    tp.noise(41.6, 0.7, 0.3, 0.05, 6)
    for a, b in ((41.9, 0), (43.3, 1), (44.8, 2), (46.2, 3)):
        tp.boing(a, 0.18), tp.slide(a, 300, 700, 0.7, 0.07)
    waltz(tp, 47.5, 50.4, 0.4, 57, 0.8)
    for t in (50.9, 51.4, 51.9):
        tp.slide(t, 260, 620, 0.32, 0.2, 0.08)                                    # sluuurp
    tp.noise(52.4, 0.3, 0.4, 0.4, 14), fanfare(tp, 52.5, 64), tp.neigh(53.6, 0.3)
    rag(tp, 55.5, 58.0, 0.25, 60), waltz(tp, 58.1, 64.3, 0.36, 60, 0.7)
    for t in (59.4, 60.8, 62.2):
        for q in range(3):
            tp.noise(t + 0.09 * q, 0.08, 0.5, 0.35, 30)                             # chomp
        tp.slide(t + 0.2, 900, 500, 0.25, 0.1)
    tp.quack(62.8), tp.moo(63.0, 0.18)
    waltz(tp, 64.5, 70.2, 0.4, 57), fanfare(tp, 70.3, 57)
    tp.save(path, 72)


# ------------------------------------------------------------------ the player's sums, for the preview
def pose(film, n, t):
    """(a, b, c, d, x, y, alpha) of a node in the picture, or None when it is off."""
    if t < n["t0"] or t >= n["t1"]:
        return None
    k, m = n["k"], len(n["k"]) // 7
    i = 0
    while i < m - 1 and t >= k[(i + 1) * 7]:
        i += 1
    v = k[i * 7 + 1:i * 7 + 7]
    if i < m - 1 and t > k[i * 7]:
        u = (t - k[i * 7]) / max(1e-5, k[(i + 1) * 7] - k[i * 7])
        if n["e"]:
            u = u * u * (3 - 2 * u)
        v = [p + (q - p) * u for p, q in zip(v, k[(i + 1) * 7 + 1:(i + 1) * 7 + 7])]
    w = 2 * math.pi
    x = v[0] + n["xa"] * math.sin(w * n["xf"] * t)
    y = v[1] + n["ya"] * abs(math.sin(math.pi * (n["yf"] * t + n["yp"])))
    r = math.radians(v[2] + n["ra"] * math.sin(w * (n["rf"] * t + n["rp"])))
    c, s = math.cos(r), math.sin(r)
    me = (c * v[3], -s * v[4], s * v[3], c * v[4], x, y, v[5])
    if n["p"] < 0:
        return me
    up = pose(film, film["nodes"][n["p"]], t)
    if up is None:
        return None
    a, b, c, d, e, f, g = up
    p, q, r, s, x, y, h = me
    return (a * p + b * r, a * q + b * s, c * p + d * r, c * q + d * s, a * x + b * y + e, c * x + d * y + f, g * h)


def draw(film, sheet, t, w=960):
    h = w * 9 // 16
    k = w / 16.0
    im = Image.new("RGB", (w, h), (16, 12, 18))
    for n in film["nodes"]:
        if n["s"] < 0:
            continue
        m = pose(film, n, t)
        if m is None or m[6] <= 0.003:
            continue
        a, b, c, d, x, y, al = m
        s = film["sprites"][n["s"]]
        X = [(px - s["px"]) / U for px in (0, s["w"])]
        Y = [(s["py"] - py) / U for py in (0, s["h"])]
        C = [((a * u + b * v + x) * k, h - (c * u + d * v + y) * k) for u in X for v in Y]
        x0, x1 = max(0, int(min(p[0] for p in C))), min(w, int(max(p[0] for p in C)) + 2)
        y0, y1 = max(0, int(min(p[1] for p in C))), min(h, int(max(p[1] for p in C)) + 2)
        det = a * d - b * c
        if x1 <= x0 or y1 <= y0 or abs(det) < 1e-7:
            continue
        # picture pixel -> units -> sprite pixel
        A, B, D, E = d / det, -b / det, -c / det, a / det
        ux, uy = 1 / k, -1 / k
        ox, oy = x0 / k - x, (h - y0) / k - y
        co = (A * ux * U, B * uy * U, (A * ox + B * oy) * U + s["px"], -D * ux * U, -E * uy * U, -(D * ox + E * oy) * U + s["py"])
        tile = sheet.crop((s["x"], s["y"], s["x"] + s["w"], s["y"] + s["h"])).transform((x1 - x0, y1 - y0), Image.AFFINE, co, Image.BILINEAR, fillcolor=INK + (0,))
        if (n["r"], n["g"], n["b"]) != (1, 1, 1) or al < 1:
            ch = tile.split()
            tile = Image.merge("RGBA", [q.point(lambda v, z=z: int(v * z)) for q, z in zip(ch, (n["r"], n["g"], n["b"], al))])
        im.paste(tile, (x0, y0), tile)
    return im


# ------------------------------------------------------------------ four more films (B1982)
# User, Dec 30, 2026: "Create 4 more 1-2 min silly movies, and randomly rotate which 2 of the 6 total show at the
# Majestic Cinema at any given time", "Silly horse movies". All original, made from the same paper puppets.
def hop(t0, t1, x, base, times, high=2.5, dx=0.0):
    K = [(t0, x, base)]
    for c in times:
        K += [(c - 0.42, x, base, 0), (c - 0.2, x, base + high * 0.75, 16), (c, x, base + high, 0), (c + 0.2, x, base + high * 0.75, -16), (c + 0.42, x, base, 0)]
    return K + [(t1, x + dx, base)]


def scenery(s):
    """The meadow the four later films share: hills, a fence, tufts, a show jump, a heart, a low sun, an evening sky, a
    twinkle, a red barn, a pond, a water drop, a leaf, a snowflake, a flower and a question mark."""
    def hills(p):
        for k, (b, a, c) in enumerate(((120, 60, (150, 190, 170)), (190, 40, (120, 176, 110)))):
            P = [(x, b + a * math.sin(x / 800 * 2 * math.pi + k * 2) * 0.6 + a * 0.4 * math.sin(x / 800 * 6 * math.pi + k)) for x in range(0, 801, 8)]
            p.d.polygon(p.p(P + [(800, 260), (0, 260)]), fill=c)
        for x in (150, 420, 690):
            p.oval(x, 180, 30, 28, (86, 142, 84), 0), p.oval(x - 30, 188, 24, 20, (98, 154, 90), 0)
    s.add("hills", 800, 260, 0, 260, hills)
    s.add("fence", 400, 130, 0, 126, lambda p: [p.shape([(0, y), (400, y), (400, y + 16), (0, y + 16)], (244, 238, 222), 3, False) for y in (34, 74)]
          + [p.shape([(x, 12), (x + 20, 12), (x + 20, 128), (x, 128)], (250, 246, 232), 3, False) for x in (60, 260)])
    s.add("jump", 180, 170, 90, 166, lambda p: [p.shape([(x, 6), (x + 20, 6), (x + 20, 164), (x, 164)], (250, 246, 232), 4, False) for x in (6, 154)]
          + [p.shape([(20 + q * 20, y), (40 + q * 20, y), (40 + q * 20, y + 18), (20 + q * 20, y + 18)], ((60, 110, 200), (250, 246, 232))[(q + r) % 2], 2, False) for r, y in enumerate((36, 84, 126)) for q in range(7)])
    s.add("tuft", 60, 40, 30, 38, lambda p: p.shape([(6, 38), (10, 12), (20, 28), (30, 4), (38, 28), (52, 12), (54, 38)], (92, 146, 70), 0, False))
    s.add("heart", 90, 84, 45, 42, lambda p: p.shape([(45, 78), (8, 38), (14, 12), (34, 10), (45, 26), (56, 10), (76, 12), (82, 38)], (226, 66, 90)))
    gradient(s, "dusk", ((106, 92, 150), (222, 130, 128), (255, 196, 124)))
    gradient(s, "night", ((14, 16, 44), (30, 34, 84), (70, 66, 120)))
    s.add("sun", 260, 260, 130, 130, lambda p: [p.oval(130, 130, 126, 126, (255, 222, 130, 90), 0), p.oval(130, 130, 92, 92, (255, 206, 96), 0)])
    s.add("spark", 40, 40, 20, 20, lambda p: p.shape([(20, 0), (24, 16), (40, 20), (24, 24), (20, 40), (16, 24), (0, 20), (16, 16)], (255, 250, 224), 0, False))
    s.add("barn", 360, 320, 180, 316, lambda p: [p.shape([(20, 130), (70, 50), (180, 10), (290, 50), (340, 130), (340, 316), (20, 316)], (176, 60, 54), 5, False), p.shape([(110, 170), (250, 170), (250, 316), (110, 316)], (128, 42, 44), 4, False),
                                                p.line([(112, 172), (248, 314)], (236, 226, 214), 8), p.line([(248, 172), (112, 314)], (236, 226, 214), 8), p.oval(180, 96, 26, 26, (60, 44, 48))])
    s.add("pond", 520, 120, 260, 60, lambda p: [p.oval(260, 60, 256, 56, (96, 170, 214), 5), p.line([(120, 50), (190, 46)], (214, 238, 250), 6), p.line([(300, 78), (400, 74)], (214, 238, 250), 6)])
    s.add("drop", 40, 56, 20, 28, lambda p: p.shape([(20, 2), (34, 34), (20, 54), (6, 34)], (130, 196, 232), 3))
    s.add("leaf", 50, 34, 25, 17, lambda p: [p.shape([(2, 17), (22, 3), (48, 15), (24, 31)], (222, 130, 50), 3), p.line([(6, 17), (44, 16)], (150, 80, 30), 2)])
    s.add("flake", 30, 30, 15, 15, lambda p: p.oval(15, 15, 12, 12, (255, 255, 255), 0))
    s.add("flower", 50, 70, 25, 68, lambda p: [p.line([(25, 68), (25, 26)], (70, 130, 60), 5)] + [p.oval(25 + 12 * math.cos(a), 20 + 12 * math.sin(a), 9, 9, (250, 150, 190), 2) for a in (0, 1.26, 2.51, 3.77, 5.03)] + [p.oval(25, 20, 7, 7, (252, 220, 100), 2)])
    s.add("what", 70, 110, 35, 100, lambda p: p.text("?", 35, 54, 96, (120, 200, 250), stroke=4))
    s.add("moon", 300, 300, 150, 150, lambda p: [p.oval(150, 150, 146, 146, (252, 240, 196), 5)] + [p.oval(x, y, r, r, (228, 208, 156), 0) for x, y, r in ((100, 100, 30), (200, 90, 20), (210, 200, 36), (120, 210, 22), (160, 150, 12))])


def meadow(f, t0, t1, speed=0.0, sky="sky", tint=(1, 1, 1), ground=((126, 178, 86), (108, 160, 74)), fence=True, clouds=True):
    f.add(sky, t0, t1, [(t0, 8, 0, 0, 105, 3.6)])
    if clouds:
        for k in range(3):
            f.add("cloud", t0, t1, [(t0, 2.5 + k * 6, 7.4 - (k % 2) * 0.9, 0, 1.0 + 0.2 * k), (t1, 2.5 + k * 6 - (0.4 + speed * 0.08) * (t1 - t0) * 0.6, 7.4 - (k % 2) * 0.9, 0, 1.0 + 0.2 * k)], ease=0, col=tint)
    f.scroll("hills", t0, t1, 2.3, speed * 0.25, 7.98, col=tint)
    if fence:
        f.scroll("fence", t0, t1, 2.2, speed * 0.8, 3.99, col=tint)
    f.fill(t0, t1, -0.5, -0.5, 17, 3.0, tuple(int(a * b) for a, b in zip(ground[0], tint)))
    f.fill(t0, t1, -0.5, -0.5, 17, 1.2, tuple(int(a * b) for a, b in zip(ground[1], tint)))
    f.scroll("tuft", t0, t1, 1.5, speed * 1.1, 3.1, col=tint)
    f.scroll("tuft", t0, t1, 0.3, speed * 1.5, 4.3, 1.4, col=tint, start=1.0)


def fall(f, sprite, t0, t1, n, seed, speed=1.6, sway=0.5, size=1.0, spin=40):
    """Leaves, snow or petals drifting down for the whole scene."""
    rng = np.random.default_rng(seed)
    d = t1 - t0
    for k in range(n):
        x, y0, z = 16 * rng.random(), 9.5 + (speed * d) * rng.random(), size * (0.6 + 0.6 * rng.random())
        f.add(sprite, t0, t1, [(t0, x, y0, 0, z), (t1, x - sway * d * 0.2, y0 - speed * d, spin * d * 0.2, z)], ease=0, xa=sway * 0.3, xf=0.3 + 0.4 * rng.random(), ra=25, rf=0.5)


def twinkle(f, t0, t1, n, seed, low=3.2):
    rng = np.random.default_rng(seed)
    for k in range(n):
        f.add("spark", t0, t1, [(t0, 16 * rng.random(), low + (9 - low) * rng.random(), 0, 0.25 + 0.5 * rng.random())], ra=20, rf=0.3 + 0.5 * rng.random(), rp=rng.random())


def burst(f, sprite, t, x, y, n=8, reach=3.0, life=1.1, size=0.9):
    for k in range(n):
        a = math.pi * (0.12 + 0.76 * k / (n - 1))
        f.add(sprite, t, t + life, [(t, x, y, 0, size * 0.4), (t + life * 0.45, x + reach * math.cos(a), y + reach * math.sin(a), 90, size), (t + life, x + reach * 1.25 * math.cos(a), y + reach * 0.3 * math.sin(a), 200, size * 0.8, None, 0)], ease=0)


def cards(s, title, lines):
    lettering(s, "title", title + (("A Majestic Moving Picture", 30),))
    for k, t in enumerate(lines):
        lettering(s, f"c{k + 1}", t)
    lettering(s, "end", (("THE END", 100),))


# ------------------------------------------------------------------ Film C: Waffles Jumps Everything
def film_c():
    s = Sheet()
    common(s, ((110, 180, 230), (180, 220, 236), (248, 238, 200)), (90, 150, 214))
    horse(s, (236, 200, 120), (176, 136, 70), (250, 232, 180), (250, 246, 236))
    scenery(s)
    for name, words, col in (("ten", "10", (60, 150, 80)), ("nine", "9.5", (60, 110, 200))):
        s.add(name, 150, 120, 75, 116, lambda p, words=words, col=col: [p.shape([(6, 6), (144, 6), (144, 92), (6, 92)], (252, 250, 240), 4, False), p.line([(75, 92), (75, 116)], INK, 7), p.text(words, 75, 48, 64, col)])
    cards(s, (("WAFFLES", 104), ("jumps", 44), ("EVERYTHING", 92)),
          ((("Waffles could jump", 60), ("anything.", 60)), (("A cow.", 86),), (("A barn.", 86),), (("The moon?", 86),), (("He forgot about", 60), ("the landing.", 60)), (("A perfect ten.", 70),)))
    used = s.pack()
    f = Film(s, 66.0)
    f.card(0, 4.2, "title")
    f.card(4.2, 6.8, "c1")
    meadow(f, 6.8, 13.0, 7.0)                                                     # two show jumps
    for t in (7.6, 10.2):
        f.add("jump", t, t + 2.6, [(t, 17.5, 0.8), (t + 2.6, 17.5 - 7.7 * 2.6, 0.8)], ease=0)
    f.pony(6.8, 13.0, hop(6.8, 13.0, 5.6, 0.7, (9.15, 11.75)), ((6.8, 13.0, "happy"),), "gallop", ((0, -22), (7, -22)), ease=0)
    f.card(13.0, 15.2, "c2")
    meadow(f, 15.2, 20.4, 7.0)                                                    # a cow
    f.add("cow", 16.0, 20.4, [(16.0, 18.5, 1.9), (20.4, 18.5 - 7.0 * 4.4, 1.9)], ease=0, ra=2, rf=1)
    f.pony(15.2, 20.4, hop(15.2, 20.4, 5.6, 0.7, (17.84,), 3.4), ((15.2, 20.4, "happy"),), "gallop", ((0, -22), (6, -22)), ease=0)
    f.add("bang", 18.1, 19.2, [(18.1, 4.0, 4.2, 0, 0.3), (18.3, 3.2, 4.4, 0, 1.2), (19.2, -2.5, 4.4, 0, 1.0)], ease=0)
    f.card(20.4, 22.6, "c3")
    meadow(f, 22.6, 28.4, 7.0)                                                    # a barn
    f.add("barn", 23.4, 28.4, [(23.4, 19.5, 0.9, 0, 1.05), (28.4, 19.5 - 7.3 * 5.0, 0.9, 0, 1.05)], ease=0)
    f.pony(22.6, 28.4, hop(22.6, 28.4, 5.6, 0.7, (25.3,), 5.6), ((22.6, 24.7, "happy"), (24.7, 25.9, "shock"), (25.9, 28.4, "happy")), "gallop", ((0, -22), (6, -22)), ease=0)
    f.card(28.4, 30.8, "c4")
    f.add("night", 30.8, 39.0, [(30.8, 8, 0, 0, 105, 3.6)])                        # the moon
    twinkle(f, 30.8, 39.0, 30, 11)
    f.add("moon", 30.8, 39.0, [(30.8, 11.6, 6.3, 0, 0.8)], ra=2, rf=0.3)
    f.scroll("hills", 30.8, 39.0, 2.3, 0, 7.98, col=(0.3, 0.42, 0.55))
    f.fill(30.8, 39.0, -0.5, -0.5, 17, 3.0, (40, 78, 70))
    f.pony(30.8, 33.4, [(30.8, -3.0, 0.7), (33.4, 4.6, 0.7)], ((30.8, 33.4, "happy"),), "gallop", ((0, -22), (3, -22)), ease=0)
    f.pony(33.4, 37.0, [(33.4, 4.6, 0.7, 0, 1), (34.2, 7.0, 4.6, 24, 0.9), (35.3, 11.4, 7.4, 0, 0.75), (36.2, 15.0, 8.4, -10, 0.6), (37.0, 19.0, 10.5, -10, 0.5)], ((33.4, 37.0, "happy"),), "gallop", ((0, -22), (4, -22)), ease=0)
    f.add("bang", 35.4, 36.6, [(35.4, 13.4, 7.6, 0, 0.3), (35.6, 13.4, 7.6, 0, 1.2), (36.6, 13.4, 7.6, 0, 1.0)])
    f.card(39.0, 41.4, "c5")
    meadow(f, 41.4, 52.0)                                                         # the pond
    f.add("pond", 41.4, 52.0, [(41.4, 9.4, 0.9, 0, 1.25)])
    f.add("cow", 41.4, 52.0, [(41.4, 2.6, 1.4)], ra=2, rf=0.7)
    f.add("duck", 41.4, 52.0, [(41.4, 14.4, 1.2, 0, -1.2, 1.2)], ya=0.1, yf=1.3)
    f.pony(42.6, 43.5, [(42.6, 9.2, 12.0, -160, 0.9), (43.5, 9.2, 0.3, -360, 0.9)], ((42.6, 43.5, "shock"),), "dangle", ((0, 20), (1, 20)), ease=0)
    f.pony(43.5, 52.0, [(43.5, 9.2, -0.75, 0, 0.9), (43.8, 9.2, -0.45, 0, 0.9), (52.0, 9.2, -0.45, 0, 0.9)], ((43.5, 46.0, "shock"), (46.0, 52.0, "happy")), neck=((0, -10), (2.5, -10), (3.0, 10)), legs=False)
    f.add("pond", 43.5, 52.0, [(43.5, 9.4, 0.42, 0, 1.25, 0.62)])                  # the water in front of him
    burst(f, "drop", 43.5, 9.3, 1.0, 10, 4.2, 1.3, 1.3)
    burst(f, "drop", 43.7, 9.3, 1.0, 7, 2.6, 1.0, 0.9)
    f.add("ten", 46.4, 52.0, [(46.4, 13.6, 1.6, 0, 0.1), (46.7, 13.6, 2.3, 0, 1.2), (52.0, 13.6, 2.3, 0, 1.2)], ra=5, rf=1.2)
    f.add("nine", 47.2, 52.0, [(47.2, 3.4, 2.4, 0, 0.1), (47.5, 3.4, 3.3, 0, 1.2), (52.0, 3.4, 3.3, 0, 1.2)], ra=4, rf=0.9)
    f.card(52.0, 54.4, "c6")
    meadow(f, 54.4, 66.0, 0, "dusk", (1.0, 0.72, 0.62))                           # home at sunset, the duck riding
    f.add("sun", 54.4, 66.0, [(54.4, 11.5, 4.4, 0, 1.3), (64, 11.5, 3.3, 0, 1.3)])
    g, _ = f.pony(54.4, 66.0, [(54.4, -3.0, 0.8), (60.0, 6.4, 0.8), (66.0, 6.4, 0.8)], ((54.4, 66.0, "happy"),), "walk", ((0, -6), (5, -6)), ease=0)
    f.add("duck", 54.4, 66.0, [(54.4, -0.2, 2.75, 0, 0.9)], g, ya=0.1, yf=1.1)
    for k in range(6):
        t = 55.0 + k * 0.9
        f.add("drop", t, t + 0.8, [(t, -0.6 + 0.4 * (k % 3), 1.6, 0, 0.6), (t + 0.8, -0.8 + 0.4 * (k % 3), 0.1, 0, 0.6, None, 0)], g, ease=0)
    f.end(60.6, 8.3, 4.3)
    return "film_c", f, used


# ------------------------------------------------------------------ Film D: Nugget's Very Long Nap
def film_d():
    s = Sheet()
    common(s, ((130, 196, 232), (196, 228, 236), (250, 240, 204)), (120, 170, 110))
    horse(s, (120, 96, 88), (78, 60, 58), (176, 150, 136), (48, 40, 46))
    scenery(s)
    s.add("snowcap", 300, 90, 150, 80, lambda p: p.shape([(10, 80), (30, 36), (90, 14), (160, 8), (230, 18), (286, 44), (292, 80)], (255, 255, 255), 4))
    s.add("nest", 120, 70, 60, 62, lambda p: [p.shape([(6, 30), (114, 30), (96, 66), (24, 66)], (150, 110, 70), 4)] + [p.oval(x, 26, 13, 16, (236, 240, 250), 3) for x in (42, 62, 82)])
    cards(s, (("NUGGET'S", 104), ("very long", 44), ("NAP", 120)),
          ((("Nugget lay down for", 56), ("a very quick nap.", 56)), (("Summer went by.", 68),), (("Then fall.", 80),), (("Then winter.", 80),), (("In spring, he woke up.", 58),), (("Just in time", 60), ("for a nap.", 60))))
    used = s.pack()
    f = Film(s, 64.0)

    def nap(t0, t1, heads=None, neck=((0, -34), (60, -34)), tint=(1, 1, 1)):
        return f.pony(t0, t1, [(t0, 6.0, 0.25, 0, 1.0)], heads or ((t0, t1, "sleep"),), neck=neck, legs=False, tint=tint)

    f.card(0, 4.2, "title")
    f.card(4.2, 6.8, "c1")
    meadow(f, 6.8, 14.0)                                                          # yawn, lie down, snore
    f.add("sun", 6.8, 14.0, [(6.8, 3.0, 6.0, 0, 0.9), (14.0, 13.0, 7.2, 0, 0.9)], ease=0)
    f.pony(6.8, 9.6, [(6.8, 6.0, 0.9)], ((6.8, 8.2, "calm"), (8.2, 9.6, "happy")), neck=((0, 0), (1.4, 0), (1.8, 18), (2.8, 18)))
    nap(9.6, 14.0)
    f.zzz(10.0, 13.8, 8.4, 3.2)
    f.card(14.0, 16.2, "c2")
    meadow(f, 16.2, 23.0)                                                         # summer: a duck moves in
    f.add("sun", 16.2, 23.0, [(16.2, 12.0, 7.0, 0, 1.2)])
    g, n = nap(16.2, 23.0)
    f.add("duck", 16.2, 19.0, [(16.2, 17.0, 0.9, 0, -1, 1), (19.0, 8.6, 0.9, 0, -1, 1)], ease=0, ya=0.12, yf=3)
    f.add("duck", 19.0, 23.0, [(19.0, 8.6, 0.9, 0, -1, 1), (19.5, 6.4, 3.2, 0, -1, 1), (19.9, 6.0, 2.55, 0, -1, 1), (23.0, 6.0, 2.55, 0, -1, 1)], ease=0)
    f.zzz(16.4, 22.8, 8.4, 3.2)
    f.card(23.0, 25.2, "c3")
    meadow(f, 25.2, 32.0, 0, "dusk", (1.0, 0.8, 0.6), ((176, 150, 80), (150, 124, 66)))   # fall: leaves pile up
    nap(25.2, 32.0)
    f.add("nest", 25.2, 32.0, [(25.2, 6.0, 2.5)])
    f.add("duck", 25.2, 32.0, [(25.2, 6.0, 2.75, 0, -0.9, 0.9)], ya=0.05, yf=0.6)
    fall(f, "leaf", 25.2, 32.0, 38, 4, 1.7, 1.2)
    for k in range(9):
        f.add("leaf", 26.0 + k * 0.6, 32.0, [(26.0 + k * 0.6, 4.2 + k * 0.45, 9.5, 0, 1.3), (27.2 + k * 0.6, 4.2 + k * 0.45, 0.5 + 0.12 * (k % 3), 200, 1.3), (32.0, 4.2 + k * 0.45, 0.5 + 0.12 * (k % 3), 200, 1.3)], ease=0)
    f.zzz(25.4, 31.8, 8.4, 3.2)
    f.card(32.0, 34.2, "c4")
    meadow(f, 34.2, 41.0, 0, "sky", (0.86, 0.9, 1.0), ((236, 240, 248), (214, 222, 236)), clouds=False)    # winter: a snowdrift
    nap(34.2, 41.0, tint=(0.86, 0.9, 1.0))
    f.add("snowcap", 34.2, 41.0, [(34.2, 6.0, 2.2, 0, 1.15, 0.2), (39.0, 6.0, 2.2, 0, 1.15, 1.5), (41.0, 6.0, 2.2, 0, 1.15, 1.7)], ease=0)
    f.add("duck", 34.2, 41.0, [(34.2, 6.0, 2.6, 0, -0.9, 0.9), (39.0, 6.0, 3.5, 0, -0.9, 0.9), (41.0, 6.0, 3.65, 0, -0.9, 0.9)], ease=0, xa=0.05, xf=9)
    fall(f, "flake", 34.2, 41.0, 60, 6, 1.3, 0.6, 0.9, 0)
    f.zzz(34.4, 40.8, 8.4, 3.4)
    f.card(41.0, 43.2, "c5")
    meadow(f, 43.2, 52.0)                                                         # spring: flowers, and he wakes
    for k in range(9):
        f.add("flower", 43.2, 52.0, [(43.2 + 0.2 * k, 0.9 + k * 1.8, 0.5 + 0.5 * (k % 2), 0, 0.1), (44.0 + 0.2 * k, 0.9 + k * 1.8, 0.5 + 0.5 * (k % 2), 0, 1.1), (52.0, 0.9 + k * 1.8, 0.5 + 0.5 * (k % 2), 0, 1.1)], ra=6, rf=0.6, rp=k * 0.13)
    nap(43.2, 46.4)
    f.zzz(43.4, 46.0, 8.4, 3.2)
    f.add("duck", 43.2, 46.4, [(43.2, 6.0, 2.55, 0, -0.9, 0.9)], ya=0.3, yf=2.6)
    f.add("duck", 46.4, 48.0, [(46.4, 6.0, 2.55, 0, -0.9, 0.9), (46.9, 3.0, 5.6, 80, -0.9, 0.9), (48.0, -2.0, 1.0, 200, -0.9, 0.9)], ease=0)
    f.pony(46.4, 52.0, [(46.4, 6.0, 0.25), (46.8, 6.0, 0.9), (52.0, 6.0, 0.9)], ((46.4, 48.2, "shock"), (48.2, 50.2, "calm"), (50.2, 52.0, "happy")), neck=((0, -34), (0.4, 14), (1.8, 4), (3.8, 4), (4.2, 18)))
    f.add("bang", 46.4, 47.6, [(46.4, 8.2, 5.4, 0, 0.2), (46.6, 8.2, 5.4, 0, 1.3), (47.6, 8.2, 5.4, 0, 1.0)])
    f.card(52.0, 54.4, "c6")
    meadow(f, 54.4, 64.0)
    for k in range(9):
        f.add("flower", 54.4, 64.0, [(54.4, 0.9 + k * 1.8, 0.5 + 0.5 * (k % 2), 0, 1.1)], ra=6, rf=0.6, rp=k * 0.13)
    nap(54.4, 64.0)
    f.add("duck", 54.4, 64.0, [(54.4, -2.0, 0.9), (57.4, 4.2, 0.9), (57.9, 6.0, 3.2), (58.3, 6.0, 2.55), (64.0, 6.0, 2.55)], ease=0, ya=0.08, yf=2)
    f.zzz(54.8, 61.0, 8.4, 3.2)
    f.end(59.4, 7.4, 2.6)
    return "film_d", f, used


# ------------------------------------------------------------------ Film E: Detective Pepper and the Missing Hay
def film_e():
    s = Sheet()
    common(s, ((150, 170, 210), (206, 210, 226), (244, 232, 206)), (200, 160, 90))
    horse(s, (70, 66, 80), (40, 38, 50), (150, 146, 160), (236, 236, 244))
    scenery(s)
    s.add("glass", 240, 240, 120, 120, glass)
    s.add("hay", 300, 200, 150, 196, lambda p: [p.shape([(10, 196), (30, 90), (90, 30), (170, 16), (240, 50), (286, 120), (292, 196)], (236, 200, 96), 5)] + [p.line([(x, y), (x + 26, y - 30)], (190, 150, 60), 4) for x, y in ((60, 150), (120, 110), (180, 160), (210, 100), (100, 70), (160, 60))])
    s.add("wisp", 120, 70, 60, 60, lambda p: [p.line([(60, 60), (60 + dx, 10 + abs(dx) * 0.3)], (236, 200, 96), 6) for dx in (-44, -22, 0, 22, 44)])
    s.add("print", 50, 40, 25, 20, lambda p: [p.oval(25, 20, 20, 16, (90, 70, 56, 200), 0), p.oval(25, 26, 10, 9, (150, 128, 96), 0)])
    s.add("no", 110, 110, 55, 55, lambda p: [p.line([(16, 16), (94, 94)], (214, 60, 56), 14), p.line([(94, 16), (16, 94)], (214, 60, 56), 14)])
    s.add("hat", 190, 110, 95, 104, lambda p: [p.shape([(6, 96), (184, 96), (184, 106), (6, 106)], (150, 110, 70), 4, False), p.shape([(40, 96), (48, 28), (95, 8), (142, 28), (150, 96)], (176, 132, 84), 4), p.line([(46, 80), (144, 80)], (90, 60, 40), 9)])
    cards(s, (("DETECTIVE", 80), ("PEPPER", 110), ("and the Missing Hay", 46)),
          ((("Somebody ate", 62), ("ALL the hay.", 70)), (("Detective Pepper", 60), ("took the case.", 60)), (("Was it the cow?", 68),), (("Was it the duck?", 68),), (("The tracks went", 60), ("around in a circle.", 60)), (("Case closed.", 76),)))
    used = s.pack()
    f = Film(s, 70.0)

    def yard(t0, t1, hay=False, barn_x=3.0, speed=0.0):
        meadow(f, t0, t1, speed)
        if barn_x is not None:
            f.add("barn", t0, t1, [(t0, barn_x, 2.0, 0, 0.9)])
        if hay:
            f.add("hay", t0, t1, [(t0, 6.6, 1.2, 0, 0.9)])

    def sleuth(t0, t1, keys, heads, gait="stand", neck=((0, 0),), glass_on=True, ease=1):
        g, n = f.pony(t0, t1, keys, heads, gait, neck, ease=ease)
        f.add("hat", t0, t1, [(t0, 0.52, 2.32, -8, 0.8)], n)
        if glass_on:
            f.add("glass", t0, t1, [(t0, 1.65, 1.2, 0, 0.75)], n, ra=6, rf=0.8)
        return g, n

    f.card(0, 4.2, "title")
    yard(4.2, 10.0, True)                                                         # the hay, then no hay
    f.add("night", 6.4, 7.6, [(6.4, 8, 0, 0, 105, 3.6, 0), (6.7, 8, 0, 0, 105, 3.6, 1), (7.3, 8, 0, 0, 105, 3.6, 1), (7.6, 8, 0, 0, 105, 3.6, 0)], ease=0)
    f.fill(6.4, 7.6, -0.5, -0.5, 17, 10, (14, 16, 44), 0.0)
    yard(7.0, 10.0, False)
    f.add("wisp", 7.0, 10.0, [(7.0, 6.6, 1.25)], ra=5, rf=0.8)
    f.pony(7.6, 10.0, [(7.6, 17.5, 0.9, 0, -1, 1), (8.8, 11.0, 0.9, 0, -1, 1), (10.0, 11.0, 0.9, 0, -1, 1)], ((7.6, 8.8, "calm"), (8.8, 10.0, "shock")), "walk", ((0, -6), (2, -6)), ease=0)
    f.add("bang", 8.8, 10.0, [(8.8, 9.0, 5.6, 0, 0.2), (9.0, 9.0, 5.6, 0, 1.3), (10.0, 9.0, 5.6, 0, 1.0)])
    f.card(10.0, 12.4, "c1")
    f.card(12.4, 14.8, "c2")
    yard(14.8, 22.0, False, None, 2.2)                                            # following the tracks
    f.scroll("print", 14.8, 22.0, 0.55, 2.2 * 1.3, 1.3)
    sleuth(14.8, 22.0, [(14.8, 5.2, 0.9)], ((14.8, 22.0, "calm"),), "tiptoe", ((0, -40), (3.4, -40), (3.8, -20), (5.0, -40), (7.2, -40)), ease=0)
    f.card(22.0, 24.2, "c3")
    yard(24.2, 31.0, False, 13.0)                                                 # the cow
    f.add("cow", 24.2, 31.0, [(24.2, 10.6, 1.0)], ra=6, rf=1.6)
    sleuth(24.2, 31.0, [(24.2, 2.0, 0.9), (26.4, 5.4, 0.9), (31.0, 5.4, 0.9)], ((24.2, 31.0, "calm"),), "walk", ((0, -10), (2.2, -10), (2.6, 8), (6.8, 8)), ease=0)
    f.add("what", 26.6, 28.4, [(26.6, 10.9, 4.0, 0, 0.2), (26.9, 10.9, 4.0, 0, 1.2), (28.4, 10.9, 4.0, 0, 1.1)], ra=8, rf=1)
    f.add("no", 28.4, 31.0, [(28.4, 10.9, 4.6, 0, 0.2), (28.7, 10.9, 4.6, 0, 1.3), (31.0, 10.9, 4.6, 0, 1.2)])
    f.card(31.0, 33.2, "c4")
    yard(33.2, 40.0, False, None)                                                 # the duck
    f.add("pond", 33.2, 40.0, [(33.2, 11.2, 1.0, 0, 1.0)])
    f.add("duck", 33.2, 40.0, [(33.2, 11.2, 1.05, 0, -1.2, 1.2)], ya=0.25, yf=2.4, ra=8, rf=2.4)
    sleuth(33.2, 40.0, [(33.2, 2.0, 0.9), (35.4, 5.4, 0.9), (40.0, 5.4, 0.9)], ((33.2, 40.0, "calm"),), "walk", ((0, -10), (2.2, -10), (2.6, -24), (6.8, -24)), ease=0)
    f.add("what", 35.6, 37.4, [(35.6, 11.0, 3.6, 0, 0.2), (35.9, 11.0, 3.6, 0, 1.2), (37.4, 11.0, 3.6, 0, 1.1)], ra=8, rf=1)
    f.add("no", 37.4, 40.0, [(37.4, 11.0, 4.0, 0, 0.2), (37.7, 11.0, 4.0, 0, 1.3), (40.0, 11.0, 4.0, 0, 1.2)])
    f.card(40.0, 42.4, "c5")
    yard(42.4, 52.0, False, None)                                                 # around and around, to his own feet
    for k in range(14):
        a = 2 * math.pi * k / 14
        f.add("print", 42.4, 52.0, [(42.4, 8.0 + 4.6 * math.cos(a), 0.8 + 0.42 * math.sin(a))])
    sleuth(42.4, 46.6, [(42.4, 3.4, 0.9), (44.4, 12.2, 0.9), (44.6, 12.2, 0.9, 0, -1, 1), (46.6, 3.6, 0.9, 0, -1, 1)], ((42.4, 46.6, "calm"),), "walk", ((0, -40), (5, -40)), ease=0)
    sleuth(46.6, 52.0, [(46.6, 3.6, 0.9), (48.6, 8.0, 0.9), (52.0, 8.0, 0.9)], ((46.6, 49.4, "calm"), (49.4, 52.0, "shock")), "walk", ((0, -40), (2.4, -40), (2.8, -62, 1.2), (3.6, -62, 1.2), (4.0, 6)), ease=0)
    f.add("bang", 49.4, 52.0, [(49.4, 10.2, 5.6, 0, 0.2), (49.6, 10.2, 5.6, 0, 1.3), (52.0, 10.2, 5.6, 0, 1.0)])
    f.card(52.0, 54.4, "c6")
    yard(54.4, 70.0, False, 3.0)                                                  # the culprit, with hay in his forelock
    f.add("cow", 54.4, 70.0, [(54.4, 12.6, 1.0, 0, -1, 1)], ra=2, rf=0.7)
    f.add("duck", 54.4, 70.0, [(54.4, 10.2, 0.9, 0, -1.1, 1.1)], ya=0.1, yf=1.4)
    g, n = sleuth(54.4, 70.0, [(54.4, 6.4, 0.9)], ((54.4, 57.0, "calm"), (57.0, 59.0, "happy"), (59.0, 70.0, "lick")), neck=((0, 0), (2.4, 0), (2.8, 12), (9, 12)), glass_on=False)
    f.add("wisp", 54.4, 70.0, [(54.4, 2.1, 1.1, 60, 0.7)], n, ra=6, rf=1.2)
    f.add("what", 55.0, 57.0, [(55.0, 11.4, 3.8, 0, 0.2), (55.3, 11.4, 3.8, 0, 1.2), (57.0, 11.4, 3.8, 0, 1.1)], ra=8, rf=1)
    for k in range(5):
        t = 59.4 + k * 0.5
        f.add("star", t, t + 1.4, [(t, 8.6, 4.6, 0, 0.1), (t + 0.4, 9.2 + 0.5 * k, 5.6 + 0.3 * (k % 2), 40, 0.35), (t + 1.4, 10.0 + 0.6 * k, 7.6, 120, 0.3, None, 0)], ease=0)
    f.end(64.6, 8.2, 4.6)
    return "film_e", f, used


# ------------------------------------------------------------------ Film F: Mabel Learns to Dance
def film_f():
    s = Sheet()
    common(s, ((232, 170, 190), (246, 214, 206), (252, 240, 210)), (214, 110, 150))
    horse(s, (250, 246, 240), (190, 180, 186), (255, 255, 255), (240, 150, 180))
    scenery(s)
    s.add("note", 70, 110, 22, 92, lambda p: [p.oval(22, 90, 18, 14, INK, 0), p.line([(38, 90), (38, 14)], INK, 6), p.shape([(38, 14), (64, 28), (62, 52), (38, 36)], INK, 0, False)])
    s.add("tutu", 380, 120, 190, 40, lambda p: [p.shape([(20, 30), (190, 10), (360, 30), (372, 96), (300, 112), (190, 100), (80, 112), (8, 96)], (250, 170, 200), 4)] + [p.line([(x, 30), (x + (x - 190) * 0.16, 100)], (232, 120, 164), 3) for x in range(50, 340, 36)])
    s.add("stage", 800, 90, 400, 86, lambda p: [p.shape([(0, 10), (800, 10), (800, 90), (0, 90)], (150, 96, 60), 4, False)] + [p.line([(x, 12), (x - 20, 88)], (112, 70, 44), 3) for x in range(40, 800, 80)])
    s.add("curtain", 260, 520, 0, 0, lambda p: [p.shape([(0, 0), (260, 0), (230, 120), (250, 300), (200, 420), (220, 520), (0, 520)], (170, 40, 56), 5, False)] + [p.line([(x, 6), (x - 16, 500)], (126, 26, 42), 4) for x in (50, 110, 170)])
    cards(s, (("MABEL", 120), ("learns to", 44), ("DANCE", 120)),
          ((("Mabel wanted to dance", 56), ("like the duck.", 56)), (("First, the tiptoe.", 66),), (("Then, the twirl.", 66),), (("Then, the big leap.", 62),), (("Opening night.", 70),), (("Everybody dance!", 68),)))
    used = s.pack()
    f = Film(s, 68.0)

    def notes(t0, t1, x, y, every=0.6):
        for k in range(int((t1 - t0 - 1.6) / every)):
            t = t0 + k * every
            f.add("note", t, t + 1.6, [(t, x + (k % 3) * 0.5, y, -10, 0.3), (t + 0.5, x + (k % 3) * 0.7, y + 0.9, 12, 0.7), (t + 1.6, x + (k % 3) * 0.9 + 0.6, y + 2.6, -12, 0.6, None, 0)], ease=0)

    def dancer(t0, t1, keys, heads, gait="stand", neck=((0, 0),), ease=1, **k):
        g, n = f.pony(t0, t1, keys, heads, gait, neck, ease=ease, **k)
        f.add("tutu", t0, t1, [(t0, -0.05, 1.75, 0, 0.92)], g, ra=4, rf=2)
        return g, n

    def theater(t0, t1):
        f.fill(t0, t1, -0.5, -0.5, 17, 10, (58, 30, 54))
        twinkle(f, t0, t1, 16, 21, 4.5)
        f.add("stage", t0, t1, [(t0, 8, 1.1, 0, 2.1, 1.4)])
        f.add("curtain", t0, t1, [(t0, -0.2, 9.2, 0, 1.0, 1.75)])
        f.add("curtain", t0, t1, [(t0, 16.2, 9.2, 0, -1.0, 1.75)])

    f.card(0, 4.2, "title")
    meadow(f, 4.2, 11.0)                                                          # the duck dances
    f.add("duck", 4.2, 11.0, [(4.2, 10.4, 0.9, 0, -1.3, 1.3), (6.0, 11.6, 0.9, 0, -1.3, 1.3), (6.1, 11.6, 0.9, 0, 1.3, 1.3), (8.0, 9.6, 0.9, 0, 1.3, 1.3), (8.1, 9.6, 0.9, 0, -1.3, 1.3), (11.0, 11.0, 0.9, 0, -1.3, 1.3)], ease=0, ya=0.7, yf=2.2, ra=10, rf=2.2)
    notes(4.4, 11.0, 11.2, 3.0)
    f.pony(4.2, 11.0, [(4.2, 4.2, 0.9)], ((4.2, 7.6, "calm"), (7.6, 11.0, "happy")), neck=((0, 0), (1.0, 8), (2.0, -4), (3.0, 8), (4.0, -4), (5.0, 8), (6.8, 0)))
    f.card(11.0, 13.4, "c1")
    f.card(13.4, 15.6, "c2")
    meadow(f, 15.6, 22.0)                                                         # the tiptoe
    dancer(15.6, 18.6, [(15.6, 2.6, 0.9), (18.6, 11.0, 0.9)], ((15.6, 18.6, "calm"),), "tiptoe", ((0, 14), (3, 14)), ease=0)
    dancer(18.6, 22.0, [(18.6, 11.0, 0.9, 0, -1, 1), (21.4, 3.4, 0.9, 0, -1, 1), (22.0, 3.4, 0.9, 0, -1, 1)], ((18.6, 22.0, "happy"),), "tiptoe", ((0, 14), (3.4, 14)), ease=0)
    f.add("duck", 15.6, 22.0, [(15.6, 14.0, 0.9, 0, -1.1, 1.1)], ya=0.2, yf=2.2)
    f.card(22.0, 24.2, "c3")
    meadow(f, 24.2, 31.0)                                                         # the twirl
    dancer(24.2, 28.6, [(24.2, 7.0, 0.9, 0, 1.0), (24.8, 7.0, 0.9, 0, 1.0), (25.3, 7.0, 0.9, 0, -1.0, 1.0), (25.8, 7.0, 0.9, 0, 1.0), (26.3, 7.0, 0.9, 0, -1.0, 1.0), (26.8, 7.0, 0.9, 0, 1.0), (27.3, 7.0, 0.9, 0, -1.0, 1.0), (27.8, 7.0, 0.9, 0, 1.0), (28.6, 7.0, 0.9, 0, 1.0)],
           ((24.2, 28.6, "happy"),), "tiptoe", ((0, 10), (4.4, 10)), ease=0)
    dancer(28.6, 31.0, [(28.6, 7.0, 0.9, 0, 1.0), (29.0, 7.3, 0.9, 8, 1.0), (29.4, 6.7, 0.9, -8, 1.0), (29.8, 7.2, 0.9, 6, 1.0), (31.0, 7.0, 0.9, 0, 1.0)], ((28.6, 31.0, "shock"),), neck=((0, 10), (0.6, -14), (1.2, 12), (1.8, -8), (2.4, 0)), ease=0)
    for k in range(4):
        f.add("star", 28.6, 31.0, [(28.6, 8.8 + 1.1 * math.cos(k * 1.57), 5.2 + 0.4 * math.sin(k * 1.57), 0, 0.3), (29.8, 8.8 + 1.1 * math.cos(k * 1.57 + 3.14), 5.2 + 0.4 * math.sin(k * 1.57 + 3.14), 180, 0.3), (31.0, 8.8 + 1.1 * math.cos(k * 1.57), 5.2 + 0.4 * math.sin(k * 1.57), 360, 0.3)], ease=0)
    f.add("duck", 24.2, 31.0, [(24.2, 13.6, 0.9, 0, -1.1, 1.1)], ya=0.2, yf=2.2)
    f.card(31.0, 33.2, "c4")
    meadow(f, 33.2, 41.0)                                                         # the big leap, onto the cow
    f.add("cow", 33.2, 37.9, [(33.2, 12.0, 1.0, 0, -1, 1)], ra=2, rf=0.7)
    dancer(33.2, 36.2, [(33.2, -3.0, 0.7), (36.2, 4.4, 0.7)], ((33.2, 36.2, "happy"),), "gallop", ((0, -14), (3, -14)), ease=0)
    dancer(36.2, 37.9, [(36.2, 4.4, 0.7, 0, 1), (36.9, 8.0, 5.4, 20, 1), (37.5, 10.6, 5.0, -10, 1), (37.9, 11.8, 2.2, -20, 1)], ((36.2, 37.9, "happy"),), "dangle", ((0, 12), (2, 12)), ease=0)
    g = f.add(None, 37.9, 41.0, [(37.9, 12.0, 1.0), (38.1, 12.0, 0.7), (38.4, 12.0, 1.1), (41.0, 12.0, 1.0)], ease=0)
    f.add("cow", 37.9, 41.0, [(37.9, 0, 0, 0, -1, 0.8), (38.2, 0, 0, 0, -1.08, 0.72), (38.6, 0, 0, 0, -1, 1), (41.0, 0, 0, 0, -1, 1)], g, ease=0)
    dancer(37.9, 41.0, [(37.9, -0.2, 1.3, 0, 0.9), (38.2, -0.2, 1.05, 0, 0.9), (38.6, -0.2, 1.5, 0, 0.9), (41.0, -0.2, 1.5, 0, 0.9)], ((37.9, 39.2, "shock"), (39.2, 41.0, "happy")), "dangle", ((0, 0), (1.2, 0), (1.6, 14)), parent=g, ease=0)
    f.add("bang", 37.9, 39.2, [(37.9, 9.6, 4.8, 0, 0.2), (38.1, 9.6, 4.8, 0, 1.3), (39.2, 9.6, 4.8, 0, 1.0)])
    burst(f, "star", 37.9, 12.0, 1.4, 6, 3.0, 1.0, 0.35)
    f.card(41.0, 43.2, "c5")
    theater(43.2, 54.0)                                                           # opening night
    notes(43.4, 54.0, 2.0, 4.6, 0.7)
    dancer(43.2, 46.2, [(43.2, -3.0, 1.9), (46.2, 5.0, 1.9)], ((43.2, 46.2, "calm"),), "tiptoe", ((0, 14), (3, 14)), ease=0)
    dancer(46.2, 50.2, [(46.2, 5.0, 1.9, 0, 1.0), (46.8, 5.6, 1.9, 0, -1.0, 1.0), (47.4, 6.2, 1.9, 0, 1.0), (48.0, 6.8, 1.9, 0, -1.0, 1.0), (48.6, 7.4, 1.9, 0, 1.0), (50.2, 7.4, 1.9, 0, 1.0)], ((46.2, 50.2, "happy"),), "tiptoe", ((0, 10), (4, 10)), ease=0)
    dancer(50.2, 54.0, hop(50.2, 54.0, 7.4, 1.9, (51.4, 52.8), 2.6), ((50.2, 54.0, "happy"),), "dangle", ((0, 14), (3.8, 14)), ease=0)
    for k in range(12):
        t = 51.0 + k * 0.22
        f.add("flower", t, t + 1.5, [(t, 1.0 + k * 1.25, -0.6, 0, 0.9), (t + 0.7, 2.6 + k * 1.0, 4.6 - 0.2 * (k % 4), 140, 0.9), (t + 1.5, 4.0 + k * 0.7, 1.9, 300, 0.9)], ease=0)
    f.card(54.0, 56.2, "c6")
    theater(56.2, 68.0)                                                           # everybody dance
    notes(56.4, 64.0, 1.6, 4.6, 0.5)
    f.add("cow", 56.2, 68.0, [(56.2, 3.4, 1.9)], ya=0.5, yf=2.0, ra=6, rf=1.0)
    f.add("duck", 56.2, 68.0, [(56.2, 13.4, 1.9, 0, -1.3, 1.3)], ya=0.8, yf=2.0, ra=10, rf=2.0)
    dancer(56.2, 68.0, [(56.2, 8.2, 1.9)], ((56.2, 68.0, "happy"),), "tiptoe", ((0, 12), (1, -4), (2, 12), (3, -4), (4, 12), (5, -4), (6, 12), (11, 6)), bob=0.5)
    for k in range(8):
        t = 57.0 + k * 0.6
        f.add("heart", t, t + 1.9, [(t, 6.0 + (k % 4) * 1.6, 5.0, -10, 0.2), (t + 0.4, 6.0 + (k % 4) * 1.6, 5.8, 12, 0.7), (t + 1.9, 6.2 + (k % 4) * 1.6, 8.6, -12, 0.6, None, 0)], ease=0)
    f.end(62.6, 10.1, 5.5)
    return "film_f", f, used


def score(path, length, parts, cues):
    """Music and noises for one of the later films. parts: (kind, from, to, beat, key); cues: (noise, time)."""
    tp = Tape(length)
    for kind, a, b, beat, key in parts:
        if kind == "rag":
            rag(tp, a, b, beat, key)
        elif kind == "waltz":
            waltz(tp, a, b, beat, key)
        elif kind == "fanfare":
            fanfare(tp, a, key)
        elif kind == "tiptoe":
            for k in range(int((b - a) / beat)):
                tp.tone(a + k * beat, key - 12 + (0, 3, 7, 6)[k % 4] + 12 * ((k // 8) % 2), 0.12, 0.26, "bass")
        elif kind == "gallop":
            for k in range(int((b - a) / 0.1)):
                tp.clop(a + k * 0.1, 0.1 if k % 4 < 3 else 0.0, 0.9 + 0.1 * (k % 3))
        elif kind == "snore":
            for k in range(int((b - a) / 1.0)):
                tp.noise(a + k * 1.0, 0.7, 0.05, 0.03, 3)
    for kind, t in cues:
        if kind == "boing":
            tp.boing(t)
        elif kind == "up":
            tp.slide(t, 400, 1500, 0.4, 0.14)
        elif kind == "down":
            tp.slide(t, 1800, 300, 0.9, 0.13, 0.03)
        elif kind == "far":
            tp.slide(t, 300, 2400, 2.2, 0.12, 0.03)
        elif kind == "splash":
            tp.noise(t, 1.0, 0.7, 0.08, 5), tp.noise(t, 0.5, 0.4, 0.6, 9)
        elif kind == "thud":
            tp.noise(t, 0.3, 0.6, 0.1, 12), tp.tone(t, 36, 0.5, 0.5)
        elif kind == "ding":
            for k in range(3):
                tp.tone(t + k * 0.14, 84 + (0, 4, 7)[k], 0.1, 0.14, "flute")
        else:
            getattr(tp, kind)(t)
    tp.save(path, length)


def sound_c(path):
    score(path, 66, (("fanfare", 0.2, 0, 0, 60), ("rag", 1.3, 4.1, 0.27, 60), ("rag", 4.3, 6.7, 0.25, 62), ("rag", 6.8, 13.0, 0.2, 62), ("gallop", 6.8, 13.0, 0, 0), ("rag", 13.1, 15.1, 0.27, 60),
                      ("rag", 15.2, 20.4, 0.2, 64), ("gallop", 15.2, 20.4, 0, 0), ("rag", 20.5, 22.5, 0.27, 60), ("rag", 22.6, 28.4, 0.19, 65), ("gallop", 22.6, 28.4, 0, 0), ("waltz", 28.5, 30.7, 0.34, 57),
                      ("waltz", 30.8, 38.9, 0.36, 57), ("gallop", 30.8, 33.4, 0, 0), ("rag", 39.1, 41.3, 0.27, 58), ("rag", 44.6, 51.9, 0.24, 60), ("rag", 52.1, 54.3, 0.25, 60), ("waltz", 54.5, 61.0, 0.4, 60),
                      ("fanfare", 63.2, 0, 0, 60)),
          (("up", 8.75), ("up", 11.35), ("up", 17.4), ("moo", 18.1), ("up", 24.8), ("neigh", 25.4), ("far", 33.4), ("ding", 35.4), ("down", 42.5), ("splash", 43.5), ("quack", 44.4), ("ding", 46.5), ("moo", 47.3), ("quack", 56.0), ("neigh", 59.0)))


def sound_d(path):
    score(path, 64, (("fanfare", 0.2, 0, 0, 58), ("waltz", 1.3, 4.1, 0.36, 60), ("waltz", 4.3, 13.9, 0.4, 60), ("snore", 10.0, 13.8, 0, 0), ("waltz", 14.1, 22.9, 0.38, 62), ("snore", 16.4, 22.8, 0, 0),
                      ("waltz", 23.1, 31.9, 0.42, 57), ("snore", 25.4, 31.8, 0, 0), ("waltz", 32.1, 40.9, 0.46, 55), ("snore", 34.4, 40.8, 0, 0), ("rag", 41.1, 43.1, 0.27, 60), ("waltz", 43.2, 46.3, 0.38, 60),
                      ("snore", 43.4, 46.2, 0, 0), ("rag", 46.5, 51.9, 0.24, 62), ("waltz", 52.1, 61.0, 0.42, 60), ("snore", 55.0, 61.0, 0, 0), ("fanfare", 61.4, 0, 0, 58)),
          (("neigh", 8.3), ("quack", 17.0), ("boing", 19.5), ("quack", 20.2), ("quack", 36.0), ("up", 46.4), ("quack", 46.5), ("neigh", 46.9), ("boing", 57.9), ("quack", 58.5)))


def sound_e(path):
    score(path, 70, (("fanfare", 0.2, 0, 0, 57), ("tiptoe", 1.3, 4.1, 0.23, 57), ("waltz", 4.3, 6.3, 0.34, 57), ("tiptoe", 10.1, 14.7, 0.23, 57), ("tiptoe", 14.8, 22.0, 0.23, 60), ("tiptoe", 22.1, 26.5, 0.25, 57),
                      ("tiptoe", 31.1, 35.5, 0.25, 59), ("tiptoe", 40.1, 49.3, 0.21, 57), ("rag", 52.1, 54.3, 0.27, 60), ("tiptoe", 54.5, 57.0, 0.25, 57), ("rag", 59.2, 66.0, 0.22, 62), ("fanfare", 67.0, 0, 0, 60)),
          (("down", 6.4), ("up", 8.8), ("neigh", 9.0), ("up", 18.3), ("moo", 26.7), ("thud", 28.4), ("moo", 29.2), ("quack", 35.7), ("thud", 37.4), ("quack", 38.2), ("boing", 49.4), ("neigh", 49.8), ("ding", 57.0), ("moo", 57.6), ("quack", 58.4)))


def sound_f(path):
    score(path, 68, (("fanfare", 0.2, 0, 0, 62), ("rag", 1.3, 4.1, 0.27, 62), ("rag", 4.3, 10.9, 0.23, 62), ("waltz", 11.1, 15.5, 0.34, 60), ("tiptoe", 15.6, 22.0, 0.22, 60), ("waltz", 22.1, 28.5, 0.3, 62),
                      ("rag", 31.1, 33.1, 0.27, 60), ("rag", 33.2, 37.8, 0.2, 64), ("gallop", 33.2, 36.2, 0, 0), ("rag", 41.1, 43.1, 0.27, 60), ("waltz", 43.2, 50.1, 0.32, 62), ("rag", 50.2, 53.9, 0.21, 64),
                      ("rag", 54.1, 56.1, 0.25, 62), ("rag", 56.2, 64.6, 0.2, 65), ("fanfare", 65.2, 0, 0, 62)),
          (("quack", 5.0), ("quack", 8.2), ("neigh", 21.0), ("up", 25.0), ("up", 26.0), ("up", 27.0), ("down", 28.6), ("boing", 29.4), ("far", 36.2), ("thud", 37.9), ("moo", 38.1), ("boing", 38.3), ("ding", 39.3),
           ("up", 51.0), ("up", 52.4), ("ding", 53.4), ("moo", 57.4), ("quack", 58.2), ("neigh", 60.0)))


def _frames(job):
    film, png, out, idx, fps, w = job
    sheet = Image.open(png).convert("RGBA")
    for i in idx:
        draw(film, sheet, i / fps, w).save(os.path.join(out, f"f{i:05d}.jpg"), quality=90)


# The two lines of each film's name, in Films order (World.CinemaScreen.Films), for the board over its hall's door.
TITLES = (("BISCUIT AND THE", "RUNAWAY CARROT"), ("PICKLE GOES", "TO THE MOON"), ("WAFFLES JUMPS", "EVERYTHING"),
          ("NUGGET'S VERY", "LONG NAP"), ("DETECTIVE PEPPER", "AND THE MISSING HAY"), ("MABEL LEARNS", "TO DANCE"))


def titles():
    """The boards over the screen doors (user, Dec 31, 2026: "Doesn't reflect randomized movies showing"): one row a
    film, cream Limelight capitals on black, six rows of 6:1; CinemaScreen shows its film's row."""
    W, R = 1536, 256
    im = Image.new("RGB", (W, R * len(TITLES)), (8, 8, 8))
    d = ImageDraw.Draw(im)
    path = os.path.join(HERE, "art", "fonts", "Limelight-Regular.ttf")
    for k, lines in enumerate(TITLES):
        size = 96
        while True:
            f = ImageFont.truetype(path, size)
            if max(d.textlength(t, font=f) for t in lines) <= W * 0.92 or size < 40:
                break
            size -= 4
        for q, t in enumerate(lines):
            d.text((W / 2, k * R + R * (0.3 + 0.42 * q)), t, font=f, fill=(226, 214, 186), anchor="mm")
    im.save(os.path.join(OUT, "..", "..", "Art", "Textures", "Town", "town_filmtitles_diff.jpg"), quality=95)


def posters(shots):
    """The two posters by the hall doors, side by side: Art/Textures/Town/town_filmposter_diff.jpg. The halls show a
    different pair of the six films from time to time (B1982), so each poster is a playbill of three of them."""
    W, H = 512, 725
    sheet = Image.new("RGB", (W * 2, H))
    names = ("BISCUIT AND THE RUNAWAY CARROT", "PICKLE GOES TO THE MOON", "WAFFLES JUMPS EVERYTHING", "NUGGET'S VERY LONG NAP", "DETECTIVE PEPPER", "MABEL LEARNS TO DANCE")
    for k, (paper, ink, head) in enumerate((((250, 226, 170), (196, 62, 44), "NOW PLAYING"), ((24, 26, 66), (250, 214, 110), "SILLY HORSE PICTURES"))):
        p = Pen(W, H)
        p.d.rectangle((0, 0, W * SS, H * SS), fill=paper)
        p.text(head, W / 2, 44, 60, ink, wide=W - 50)
        p.d.rectangle((0, 84 * SS, W * SS, 90 * SS), fill=ink)
        for q in range(3):
            film, im, t = shots[k * 3 + q]
            y0 = 102 + q * 200
            big = draw(film, im, t, 960)                                          # a frame of the film
            fw, fh = W - 72, int((W - 72) * 9 / 16 * 0.62)
            cut = big.crop((0, int(540 * 0.19), 960, int(540 * 0.81))).resize((fw * SS, fh * SS), Image.LANCZOS)
            p.d.rectangle(((36 - 4) * SS, (y0 - 4) * SS, (36 + fw + 4) * SS, (y0 + fh + 4) * SS), fill=ink)
            p.im.paste(cut, (36 * SS, y0 * SS))
            p.text(names[k * 3 + q], W / 2, y0 + fh + 24, 26, ink, wide=W - 50)
        p.text("TWO AT A TIME, A NEW PAIR EVERY FEW MINUTES", W / 2, 712, 14, ink, wide=W - 50)
        sheet.paste(p.done().convert("RGB"), (k * W, 0))
    sheet.save(os.path.join(OUT, "..", "..", "Art", "Textures", "Town", "town_filmposter_diff.jpg"), quality=92)


def main():
    os.makedirs(OUT, exist_ok=True)
    shots = []
    prev = sys.argv[sys.argv.index("--preview") + 1] if "--preview" in sys.argv else None
    only = [q for q in sys.argv[1:] if q.startswith("film_")]                     # film names to make; none = all six
    for make, sound in ((film_a, sound_a), (film_b, sound_b), (film_c, sound_c), (film_d, sound_d), (film_e, sound_e), (film_f, sound_f)):
        if only and make.__name__ not in only:
            continue
        name, f, used = make()
        film = f.finish()
        png = os.path.join(OUT, name + ".png")
        f.s.im.save(png)
        json.dump(film, open(os.path.join(OUT, name + ".json"), "w"), separators=(",", ":"))
        sound(os.path.join(OUT, name + "_music.ogg"))
        print(name, len(film["nodes"]), "pieces,", film["length"], "s, sheet used to", used)
        shots.append((film, f.s.im, {"film_a": 24.4, "film_b": 37.4, "film_c": 9.7, "film_d": 38.0, "film_e": 18.6, "film_f": 46.7}[name]))
        if prev:
            from multiprocessing import Pool
            fps, w, n = 15, 960, int(film["length"] * 15)
            with tempfile.TemporaryDirectory() as tmp:
                with Pool(4) as p:
                    p.map(_frames, [(film, png, tmp, list(range(q, n, 8)), fps, w) for q in range(8)])
                subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-framerate", str(fps), "-i", os.path.join(tmp, "f%05d.jpg"), "-i", os.path.join(OUT, name + "_music.ogg"),
                                "-c:v", "libx264", "-pix_fmt", "yuv420p", "-crf", "21", "-c:a", "aac", "-shortest", os.path.join(prev, name + ".mp4")], check=True)
    if len(shots) == 6:
        posters(shots)
        titles()
    if "--stills" in sys.argv:                                                  # a few moments of each film, to look at
        out = sys.argv[sys.argv.index("--stills") + 1]
        for (film, im, t), name in zip(shots, only or ["film_" + c for c in "abcdef"]):
            for q in range(8):
                draw(film, im, film["length"] * (q + 0.5) / 8, 640).save(os.path.join(out, f"{name}_{q}.jpg"), quality=88)


if __name__ == "__main__":
    main()
