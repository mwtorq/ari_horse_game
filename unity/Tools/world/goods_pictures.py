"""Printed labels, fish skin and bread crust for the shops' goods (B2532, B2533, B2534), drawn here so nothing is copied from a real brand.
shop_goods.py lays them into the goods picture. Each jar, tin and bottle wears one strip of a cell all the way around it, so a strip
holds two narrow labels, one for each side, and the words on them are squeezed to come out in true proportion on the round shape.
"""
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

S = 512


def _arr(im):
    return np.asarray(im.convert("RGB"), np.float32)


def _img(a):
    return Image.fromarray((np.clip(a, 0, 255) + 0.5).astype(np.uint8))


def calm(im, least=0.30):
    """A picture with its pure paints made duller (B2566): true color draws a very low channel as nothing, so tomatoes, lemons and
    signs came out neon. Lifts the lowest channel to at least this share of the highest, keeping the brightness and the hue."""
    a = np.asarray(im.convert("RGB"), np.float32)
    hi, lo = a.max(-1, keepdims=True), a.min(-1, keepdims=True)
    t = np.maximum(lo, least * hi * np.clip((hi - 60) / 60, 0, 1))
    return _img(hi - (hi - a) * (hi - t) / np.maximum(hi - lo, 1e-3))


def dull_reds(im):
    """B2568: the enamel pot's scarlet pattern turned to old brick. Across a shop it glowed like embers under the pot."""
    a = _arr(im.convert("RGB"))
    red = np.clip((a[..., 0] - np.maximum(a[..., 1], a[..., 2]) - 28) / 45, 0, 1)[..., None]
    return _img(a * (1 - red) + (a.mean(axis=2, keepdims=True) * 0.35 + np.array((62, 40, 30), np.float32)) * red)


def _cloud(w, h, blur, seed):
    n = Image.fromarray((np.random.default_rng(seed).random((h, w)) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(blur))
    a = np.asarray(n, np.float32)
    return (a - a.mean()) / max(a.std(), 1e-3)


def _fit(d, text, font, wide, high):
    """The largest size of a font at which a word fits its space."""
    for s in range(int(high * 1.3), 8, -2):
        f = ImageFont.truetype(font, s)
        a = d.textbbox((0, 0), text, font=f)
        if a[2] - a[0] <= wide and a[3] - a[1] <= high:
            return f, a
    return f, a


def _word(d, text, font, cx, cy, wide, high, ink):
    f, a = _fit(d, text, font, wide, high)
    d.text((cx - (a[0] + a[2]) / 2, cy - (a[1] + a[3]) / 2), text, font=f, fill=ink)


def _motif(d, kind, cx, cy, r, col):
    dark = tuple(int(v * 0.6) for v in col)
    if kind == "fruit":
        for dx, dy in ((-0.62, 0.15), (0.62, 0.15), (0, -0.28)):
            d.ellipse([cx + (dx - 0.55) * r, cy + (dy - 0.55) * r, cx + (dx + 0.55) * r, cy + (dy + 0.55) * r], fill=col, outline=dark, width=3)
        d.polygon([(cx, cy - 0.8 * r), (cx + 0.7 * r, cy - 1.15 * r), (cx + 0.35 * r, cy - 0.6 * r)], fill=(72, 98, 58))
    elif kind == "horse":                                                           # a horseshoe
        d.arc([cx - r, cy - r, cx + r, cy + r], 130, 410, fill=col, width=int(r * 0.42))
    elif kind == "leaf":
        for s in (-1, 1):
            d.polygon([(cx, cy + r), (cx + s * 0.9 * r, cy + 0.1 * r), (cx + s * 0.75 * r, cy - 0.8 * r), (cx, cy - 0.1 * r)], fill=col, outline=dark)
    elif kind == "wheat":
        d.line([(cx, cy + r), (cx, cy - r)], fill=dark, width=4)
        for k in range(5):
            for s in (-1, 1):
                x, y = cx + s * 0.3 * r, cy - 0.8 * r + k * 0.36 * r
                d.ellipse([x - 0.24 * r, y - 0.2 * r, x + 0.24 * r, y + 0.2 * r], fill=col, outline=dark)
    else:
        d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=col)
        d.ellipse([cx - 0.6 * r, cy - 0.6 * r, cx + 0.6 * r, cy + 0.6 * r], outline=(240, 232, 212), width=4)


def _paper(w, h, name, sub, ink, kind, font, seed):
    """One printed label: cream stock, a colored band with the name, a small picture and a line of small print."""
    im = Image.new("RGB", (w, h), (226, 215, 190))
    d = ImageDraw.Draw(im)
    d.rectangle([7, 7, w - 8, h - 8], outline=ink, width=5)
    _motif(d, kind, w / 2, h * 0.245, h * 0.125, tuple(int(v * 0.85 + 30) for v in ink))
    d.rectangle([7, h * 0.43, w - 8, h * 0.76], fill=ink)
    _word(d, name, font, w / 2, h * 0.595, w * 0.84, h * 0.22, (238, 229, 208))
    _word(d, sub, font, w / 2, h * 0.855, w * 0.66, h * 0.085, ink)
    a = _arr(im) * (1 + 0.02 * _cloud(w, h, 1, seed) + 0.03 * _cloud(w, h, 24, seed + 1))[..., None]
    return _img(a)


def strips(items, font, seed, lid=(128, 122, 112)):
    """Four jars, tins or bottles to a cell. items: (name, small print, ink, picture, what shows through the glass or the can's paint, lumps)."""
    im = Image.new("RGB", (S, S))
    w = S // len(items)
    for i, (name, sub, ink, kind, body, lumps) in enumerate(items):
        rng = np.random.default_rng(seed + i)
        fill = Image.new("RGB", (w, S), body)
        d = ImageDraw.Draw(fill)
        for _ in range(520 if lumps else 0):                                           # candies, oats, fruit halves behind the glass
            x, y, r = rng.uniform(0, w), rng.uniform(60, S), rng.uniform(5, 11)
            t = rng.uniform(0.62, 1.14)
            d.ellipse([x - r * 0.7, y - r, x + r * 0.7, y + r], fill=tuple(int(min(255, c * t)) for c in body), outline=tuple(int(c * 0.5) for c in body))
        a = _arr(fill.filter(ImageFilter.GaussianBlur(0.8)))
        y = np.arange(S, dtype=np.float32)[:, None]
        a *= (1 - 0.28 * np.clip((y - 400) / 112, 0, 1) - 0.25 * np.exp(-((y - 96) / 16) ** 2) + 0.02 * _cloud(w, S, 3, seed + 9 * i))[..., None]
        top = y[:, 0] < 92                                                               # the lid: pressed tin with a rolled edge
        a[top] = np.array(lid, np.float32) * (1 + 0.16 * np.sin(y[top] / 3.2) + 0.05 * _cloud(w, S, 2, seed + 5)[top])[..., None]
        strip = _img(a)
        lab = _paper(330, 250, name, sub, ink, kind, font, seed + 20 * i).resize((int(w * 0.43), 212), Image.LANCZOS)
        for k in (0.035, 0.535):
            strip.paste(lab, (int(w * k), 176))
        im.paste(strip, (i * w, 0))
    return im


def cartons(font, seed):
    """Four kitchen cartons: printed board with the name on a band, a picture in an oval and a seal at the foot."""
    im = Image.new("RGB", (S, S))
    for i, (name, sub, ink, board, kind) in enumerate((("OATS", "ROLLED", (92, 52, 34), (196, 162, 98), "wheat"), ("FLOUR", "STONE GROUND", (58, 78, 108), (222, 212, 190), "wheat"),
                                                       ("SUGAR", "PURE CANE", (226, 216, 194), (66, 92, 122), "seal"), ("CRACKERS", "SALTED", (228, 212, 180), (138, 56, 46), "seal"))):
        w, h = 200, 620                                                                 # a carton's true front; squeezed to its strip after
        c = Image.new("RGB", (w, h), board)
        d = ImageDraw.Draw(c)
        d.rectangle([0, 0, w, 34], fill=tuple(int(v * 0.8) for v in board))
        d.rectangle([12, 48, w - 13, h - 20], outline=ink, width=4)
        _word(d, name, font, w / 2, 124, w * 0.78, 62, ink)
        _word(d, sub, font, w / 2, 190, w * 0.62, 24, ink)
        d.ellipse([28, 240, w - 29, 450], fill=(228, 217, 192), outline=ink, width=4)
        _motif(d, kind, w / 2, 345, 62, (172, 128, 62) if kind == "wheat" else (150, 62, 50) if i == 3 else (70, 98, 130))
        for k in range(4):
            d.line([(46, 490 + k * 20), (w - 46 - (k == 3) * 40, 490 + k * 20)], fill=ink, width=4)
        a = _arr(c) * (1 + 0.025 * _cloud(w, h, 1, seed + i) + 0.04 * _cloud(w, h, 30, seed + 7 + i))[..., None]
        im.paste(_img(a).resize((S // 4, S), Image.LANCZOS), (i * S // 4, 0))
    return im


def crust(seed):
    """Baked bread: golden to deep brown in soft patches, blistered, with a little flour. It lies on every side of a loaf, each side with the
    whole picture, so it must have no top or bottom and no lines (slashes came out as bricks)."""
    big, mid, fine = _cloud(S, S, 60, seed), _cloud(S, S, 9, seed + 1), _cloud(S, S, 1.5, seed + 2)
    t = np.clip(0.52 + 0.17 * big + 0.07 * mid, 0, 1)[..., None]
    a = np.array((200, 152, 92), np.float32) * (1 - t) + np.array((122, 72, 38), np.float32) * t
    flour = 0.3 * np.clip(0.6 * mid + 0.4 * big - 0.9, 0, 1)[..., None]
    return _img((a * (1 - flour) + np.array((228, 214, 190), np.float32) * flour) * (1 + 0.04 * fine)[..., None])


def carrot_skin(seed):
    """B2568: a carrot's skin. v runs from the crown (0) to the tip (1): darker and greener at the crown, with the fine rings round it."""
    fine, mid = _cloud(S, S, 1.5, seed), _cloud(S, S, 10, seed + 1)
    v = 1 - np.linspace(0, 1, S, dtype=np.float32)[:, None]                       # the picture's top row is v = 1
    rng = np.random.default_rng(seed)
    rings = np.zeros((S, S), np.float32)
    for _ in range(46):
        y, x, w = rng.integers(S), rng.integers(S), rng.integers(S // 8, S // 2)
        rings[max(0, y - 1):y + 1, x:x + w] -= rng.uniform(0.08, 0.24)
    t = np.clip(0.5 + 0.2 * mid, 0, 1)[..., None]
    a = np.array((206, 118, 58), np.float32) * (1 - t) + np.array((184, 96, 46), np.float32) * t
    crown = np.clip((0.10 - v) / 0.10, 0, 1)[..., None] * np.ones((S, S, 1), np.float32)
    a = a * (1 - 0.75 * crown) + np.array((104, 96, 52), np.float32) * 0.75 * crown
    return _img(a * (1 + 0.035 * fine + 0.5 * rings)[..., None])


def salt_blocks(seed):
    """B2568: pressed salt for livestock. Left half: red trace-mineral salt, right half: white salt. Grainy, chipped and rubbed pale at the rims."""
    fine, mid, big = _cloud(S, S, 1.0, seed), _cloud(S, S, 5, seed + 1), _cloud(S, S, 30, seed + 2)
    a = np.zeros((S, S, 3), np.float32)
    h = S // 2
    a[:, :h], a[:, h:] = (150, 104, 84), (208, 204, 196)
    a *= (1 + 0.05 * fine + 0.05 * mid + 0.05 * big)[..., None]
    chip = np.clip(mid - 1.5, 0, 1)[..., None] * 0.35
    a = a * (1 - chip) + np.array((216, 204, 194), np.float32) * chip
    pit = np.clip(-mid - 1.6, 0, 1)[..., None] * 0.2
    return _img(a * (1 - pit))


# back, flank, belly, fin, markings: mackerel, trout, red snapper, cod, striped bass, sea bream
FISH = (((44, 70, 78), (128, 144, 144), (208, 208, 200), (92, 104, 104), "waves"), ((92, 88, 58), (160, 142, 100), (214, 202, 178), (128, 108, 72), "spots"),
        ((150, 72, 62), (188, 112, 98), (222, 192, 176), (158, 78, 66), "plain"), ((98, 88, 62), (146, 130, 96), (214, 206, 188), (112, 98, 70), "mottle"),
        ((70, 82, 74), (146, 152, 142), (212, 210, 198), (90, 96, 86), "lines"), ((104, 112, 116), (166, 170, 168), (216, 214, 206), (158, 140, 92), "plain"))
FISH_ROWS = 3


def fish_cell(kind):
    """Where a fish lies in the picture: (u0, v0, u1, v1), its snout at u0 and its back at v1."""
    c, r = kind % 2, kind // 2
    return (c / 2 + 0.006, 1 - (r + 1) / FISH_ROWS + 0.006, (c + 1) / 2 - 0.006, 1 - r / FISH_ROWS - 0.006)


def fish_skin(profile, reach, seed):
    """Six fish seen from the side, two to a row. profile: (place along, depth) of the body; reach: how many body depths the picture covers
    from the middle line to its edge, so the fins are in it too. Everything outside the body is fin."""
    im = Image.new("RGB", (S * 2, S * 2))
    W, H = S, S * 2 // FISH_ROWS
    for k, (back, flank, belly, fin, mark) in enumerate(FISH):
        u = ((np.arange(W) + 0.5) / W * 1.12)[None, :]                                    # the tail runs past the body to 1.12
        v = (1 - 2 * (np.arange(H) + 0.5) / H)[:, None] * reach
        deep = np.interp(u[0], [p[0] for p in profile] + [1.12], [p[1] for p in profile] + [0.2])[None, :]
        t = np.clip(v / np.maximum(deep, 0.1), -1, 1)
        up, dn = np.clip((t - 0.12) / 0.62, 0, 1)[..., None], np.clip((-t - 0.02) / 0.6, 0, 1)[..., None]
        B, F, L, N = (np.array(c, np.float32) for c in (back, flank, belly, fin))
        a = F * (1 - up) * (1 - dn) + B * up + L * dn
        y_, x_ = np.mgrid[0:H, 0:W].astype(np.float32)
        scale = np.cos(2 * np.pi * (x_ / 11 + 0.5 * (np.floor(y_ / 7) % 2))) * np.cos(np.pi * (y_ % 7) / 7)
        body = np.clip((u - 0.19) / 0.05, 0, 1)
        a = a * (1 + 0.075 * scale * body + 0.05 * _cloud(W, H, 14, seed + k))[..., None]
        dark = np.zeros((H, W), np.float32)
        if mark == "waves":
            dark = np.clip(np.sin(u * 95 + 2.2 * np.sin(v * 7)) * 1.6, 0, 1) * np.clip((t - 0.25) * 4, 0, 1) * 0.62
        elif mark == "lines":
            dark = np.clip(np.cos(t * 19) * 2 - 0.7, 0, 1) * np.clip((t + 0.35) * 4, 0, 1) * 0.5
        elif mark == "spots":
            dark = np.clip(_cloud(W, H, 4, seed + 31) * 1.8 - 2.2, 0, 1) * np.clip((t + 0.25) * 3, 0, 1) * 0.7
            a = a * (1 - 0.35 * np.exp(-((t + 0.02) / 0.16) ** 2))[..., None] + np.array((186, 112, 100), np.float32) * (0.35 * np.exp(-((t + 0.02) / 0.16) ** 2))[..., None]
        elif mark == "mottle":
            dark = np.clip(_cloud(W, H, 7, seed + 37) * 0.8 - 0.2, 0, 1) * np.clip((t + 0.3) * 3, 0, 1) * 0.42
        a = a * (1 - dark * body)[..., None]
        line = np.exp(-((t - 0.16 + 0.1 * np.cos(u * 3)) / 0.03) ** 2) * body                   # the line along its side
        a = a * (1 - 0.22 * line)[..., None]
        gill = np.exp(-((u - 0.2 + 0.05 * t ** 2) / 0.008) ** 2) * (np.abs(t) < 0.85)
        a = a * (1 - 0.55 * gill)[..., None]
        head = np.clip((0.19 - u) / 0.05, 0, 1)[..., None]
        a = a * (1 - 0.14 * head)
        mouth = np.exp(-((v + 0.12 - u) / 0.03) ** 2) * (u < 0.07)
        a = a * (1 - 0.5 * mouth)[..., None]
        out = np.clip((np.abs(v) - np.maximum(deep, 0.1)) / 0.05, 0, 1)
        out = np.maximum(out, np.clip((u - 0.9) / 0.02, 0, 1))[..., None]
        rays = 0.84 + 0.2 * np.cos(2 * np.pi * np.where(u > 0.9, v * 9, u * 46 + v * 2))
        a = a * (1 - out) + N * rays[..., None] * out
        im.paste(_img(a), ((k % 2) * W, (k // 2) * H))
    return im


def shoe_cartons(font, seed):
    """Four shipping cartons of horseshoes (B2538): corrugated board, paper tape over the lid and a printed label with the size. Two rows of two."""
    im = Image.new("RGB", (S, S))
    for k, size in enumerate(("SIZE 0", "SIZE 1", "SIZE 2", "SIZE 3")):
        w, h = S // 2, S // 2
        c = Image.new("RGB", (w, h), (158, 122, 80))
        d = ImageDraw.Draw(c)
        d.rectangle([w * 0.42, 0, w * 0.58, h * 0.3], fill=(184, 156, 112))                     # the tape
        d.line([(0, 9), (w, 9)], fill=(104, 76, 46), width=4)                                 # the lid's edge
        d.rectangle([w * 0.14, h * 0.36, w * 0.86, h * 0.86], fill=(224, 214, 192))
        ink = ((120, 46, 38), (54, 78, 108), (66, 88, 54), (70, 56, 44))[k]
        d.rectangle([w * 0.14, h * 0.36, w * 0.86, h * 0.44], fill=ink)
        _motif(d, "horse", w * 0.28, h * 0.655, h * 0.1, (70, 66, 62))
        _word(d, "SHOES", font, w * 0.62, h * 0.57, w * 0.4, h * 0.14, (52, 42, 34))
        _word(d, size, font, w * 0.62, h * 0.75, w * 0.38, h * 0.1, ink)
        a = _arr(c)
        y_, x_ = np.mgrid[0:h, 0:w].astype(np.float32)
        edge = np.minimum(np.minimum(x_, w - 1 - x_), np.minimum(y_, h - 1 - y_))
        a *= (1 - 0.2 * np.exp(-edge / 7) + 0.02 * np.sin(x_ * 1.1) + 0.04 * _cloud(w, h, 18, seed + k) + 0.02 * _cloud(w, h, 1, seed + 9 + k))[..., None]
        im.paste(_img(a), ((k % 2) * w, (k // 2) * h))
    return im


def glazes(seed):
    """Four potter's glazes (B2539), a strip each, foot at the bottom: crackled celadon, blue brushwork on cream, oxblood over iron, and ochre
    with a white glaze run down from the lip."""
    y_, x_ = np.mgrid[0:S, 0:S // 4].astype(np.float32)
    v, u = 1 - y_ / S, x_ / (S // 4)                                                        # v up the pot, u around it
    w = S // 4
    im = Image.new("RGB", (S, S))
    C = lambda *c: np.array(c, np.float32)
    for k in range(4):
        big, mid, fine = _cloud(w, S, 30, seed + k), _cloud(w, S, 6, seed + 10 + k), _cloud(w, S, 1.2, seed + 20 + k)
        if k == 0:
            a = C(126, 152, 132) * (1 + 0.06 * big + 0.03 * mid)[..., None]
            a *= (1 - 0.16 * (np.abs(_cloud(w, S, 8, seed + 50)) < 0.06))[..., None]
        elif k == 1:
            a = C(218, 208, 186) * (1 + 0.02 * big)[..., None]
            leaf = np.sin(2 * np.pi * (u * 3 + 0.16 * np.sin(v * 26))) * np.sin(v * 30)
            band = (np.abs(v - 0.36) < 0.008) | (np.abs(v - 0.72) < 0.008) | (np.abs(v - 0.34) < 0.004) | (np.abs(v - 0.74) < 0.004)
            ink = np.clip((leaf - 0.35) * 4, 0, 1) * ((v > 0.38) & (v < 0.7)) + band
            ink = np.clip(ink, 0, 1) * (0.78 + 0.1 * mid)
            a = a * (1 - np.clip(ink, 0, 1)[..., None]) + C(50, 72, 118) * np.clip(ink, 0, 1)[..., None]
        else:
            lip, body = ((92, 72, 54), (112, 44, 38)) if k == 2 else ((214, 204, 184), (160, 112, 56))
            run = np.clip((v - 0.66 - 0.07 * np.interp(u, np.linspace(0, 1, 9), (0, 1, -0.6, 0.8, -1, 0.5, -0.3, 1, 0)) - 0.01 * mid) * 30, 0, 1)[..., None]
            a = C(*body) * (1 + 0.1 * big + 0.05 * mid)[..., None] * (1 - run) + C(*lip) * (1 + 0.03 * mid)[..., None] * run
        foot = np.clip((0.2 - v) * 40, 0, 1)[..., None]                                     # bare clay at the foot
        a = a * (1 - foot) + C(148, 112, 82) * foot
        im.paste(_img(a * (1 + 0.02 * fine)[..., None]), (k * w, 0))
    return im
