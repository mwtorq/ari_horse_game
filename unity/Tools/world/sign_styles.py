"""Shop and business sign looks (B1190): every shop's name board, outside and in, gets its own lettering and paint.

User, Dec 24 2026: "Vary font and design of all shop and business signs", "Outside and inside signs". This replaces
the one dark-green board with cream Signika letters that every shop had (B700 kept Signika for menus, buttons and
other game text; signs are now the exception). Each trade draws from looks that suit it: western slabs on weathered
boards for tack and feed, gold leaf on black for the jeweler and the hotel, scripts on pastel paint for bakeries
and cafes, inline enamel for the vet, old storefront display faces for general stores. assign() hands out the looks so
that no two shops share a font and paint, and the same font comes up as rarely as it can.

Pure PIL (no Blender), so it is used both by build_town_art.sign_atlas (the outside boards) and by shop_goods
(the painted trade boards, cards and chalkboards inside). Fonts are free: SIL OFL 1.1 (Ultra: Apache 2.0), files
and licenses in Tools/world/art/fonts (they are only used to paint textures, so they are not in Assets).
"""
import re
import hashlib
import os
import random

from PIL import Image, ImageDraw, ImageFilter, ImageFont, ImageChops

FONT_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "art", "fonts")
FONTS = {         # display faces only (user, Dec 24: "should not be things like Courier, should be more unique fonts only")
    # western and horse trades
    "rye": "Rye-Regular.ttf", "sancreek": "Sancreek-Regular.ttf",
    "ranchers": "Ranchers-Regular.ttf", "peralta": "Peralta-Regular.ttf",
    # old storefront and general store faces
    "berkshire": "BerkshireSwash-Regular.ttf",
    "fontdiner": "FontdinerSwanky-Regular.ttf", "emblema": "EmblemaOne-Regular.ttf", "chango": "Chango-Regular.ttf",
    "germania": "GermaniaOne-Regular.ttf", "fascinate": "Fascinate-Regular.ttf",
    # scripts
    "lobster": "Lobster-Regular.ttf", "pacifico": "Pacifico-Regular.ttf", "oleo": "OleoScript-Bold.ttf",
    "shrikhand": "Shrikhand-Regular.ttf", "yellowtail": "Yellowtail-Regular.ttf", "kaushan": "KaushanScript-Regular.ttf",
    "playball": "Playball-Regular.ttf", "greatvibes": "GreatVibes-Regular.ttf",
    # fine trades, deco and enamel
    "abril": "AbrilFatface-Regular.ttf", "yeseva": "YesevaOne-Regular.ttf", "cinzel": "CinzelDecorative-Bold.ttf",
    "marcellus": "MarcellusSC-Regular.ttf", "limelight": "Limelight-Regular.ttf",
    "monoton": "Monoton-Regular.ttf", "bungeeshade": "BungeeShade-Regular.ttf", "bungeeinline": "BungeeInline-Regular.ttf",
    # chalk
    "fredericka": "FrederickatheGreat-Regular.ttf", "kalam": "Kalam-Bold.ttf",
}
UPPER = {"rye", "sancreek", "limelight", "monoton", "bungeeshade", "bungeeinline", "cinzel", "marcellus"}   # set in capitals


# Faces that misread on a sign, and the face lettered in their place. Fascinate draws its S as one slanted stroke, so
# GROCERIES read as "GROCERIEJ" over the grocery counter (user, Dec 30, 2026: "Sign", B1960). The key stays in the looks,
# so no other shop's board changes; only the letters drawn for it do. sign_check.py fails a look that names one directly.
RETIRED = {"fascinate": "chango"}


def font_path(key):
    return os.path.join(FONT_DIR, FONTS[RETIRED.get(key, key)])


def font(key, size):
    return ImageFont.truetype(font_path(key), int(size))


# ---------------------------------------------------------------------- paint
PAINT = {
    "forest": (28, 62, 42), "hunter": (20, 48, 34), "barn": (122, 32, 28), "oxblood": (84, 22, 26),
    "navy": (24, 36, 66), "black": (20, 19, 20), "saddle": (92, 54, 30), "mustard": (196, 148, 46),
    "teal": (34, 92, 96), "plum": (70, 34, 60), "slate": (58, 66, 72), "cream": (238, 228, 200),
    "enamel": (240, 238, 230), "robin": (150, 204, 200), "blush": (232, 182, 176), "butter": (240, 214, 140),
    "mint": (176, 214, 182), "sky": (120, 168, 196), "brick": (150, 62, 40), "sage": (120, 140, 104),
}
INK = {
    "cream": (246, 236, 208), "white": (250, 248, 242), "gold": None, "brass": None, "black": (24, 22, 20),
    "brown": (40, 22, 10), "red": (168, 32, 28), "navy": (24, 40, 80), "green": (24, 82, 52), "teal": (20, 80, 88),
    "plum": (96, 34, 70), "choc": (74, 42, 26), "mustard": (220, 170, 60),
}


def _rng(*keys):
    return random.Random(int(hashlib.md5("|".join(map(str, keys)).encode()).hexdigest()[:8], 16))


def painted(w, h, col, rng, wear=1.0):
    """Sign-painter's enamel on a board: flat color, faint horizontal brush marks, a little sun fade at the top
    and a few chips at the edges where the gray wood shows."""
    im = Image.new("RGB", (w, h), col)
    d = ImageDraw.Draw(im)
    for _ in range(int(w * h / 900)):
        y = rng.randrange(h)
        x = rng.randrange(-40, w)
        k = rng.uniform(-6, 6)
        c = tuple(max(0, min(255, int(v + k))) for v in col)
        d.line([(x, y), (x + rng.randint(30, 160), y + rng.choice((0, 0, 1)))], fill=c, width=1)
    fade = Image.linear_gradient("L").resize((w, h)).point(lambda v: int((255 - v) * 0.10 * wear))
    im = Image.composite(Image.new("RGB", (w, h), (255, 250, 236)), im, fade)
    d = ImageDraw.Draw(im)
    for _ in range(int(6 * wear)):
        side = rng.randrange(4)
        r = rng.randint(2, 5)
        x = rng.randrange(w) if side < 2 else (rng.randint(0, 6) if side == 2 else w - rng.randint(1, 7))
        y = (rng.randint(0, 6) if side == 0 else h - rng.randint(1, 7)) if side < 2 else rng.randrange(h)
        d.ellipse([x - r, y - r * 0.6, x + r, y + r * 0.6], fill=(118, 108, 94))
    return im.filter(ImageFilter.GaussianBlur(0.35))


def planks(w, h, tone, rng, n=None):
    """Weathered horizontal boards: grain streaks, plank seams and a few knots."""
    n = n or max(2, round(h / 46))
    im = Image.new("RGB", (w, h), tone)
    d = ImageDraw.Draw(im)
    ph = h / n
    for p in range(n):
        y0 = int(p * ph)
        shade = rng.uniform(-14, 10)
        base = tuple(max(0, min(255, int(v + shade))) for v in tone)
        d.rectangle([0, y0, w, int((p + 1) * ph)], fill=base)
        for _ in range(int(w * ph / 260)):
            y = y0 + rng.uniform(1, ph - 1)
            x = rng.uniform(-60, w)
            k = rng.uniform(-26, 16)
            c = tuple(max(0, min(255, int(v + k))) for v in base)
            d.line([(x, y), (x + rng.uniform(40, 220), y + rng.uniform(-0.6, 0.6))], fill=c, width=1)
        for _ in range(rng.randint(0, 1)):
            x, y = rng.uniform(20, w - 20), y0 + rng.uniform(ph * 0.3, ph * 0.7)
            d.ellipse([x - 5, y - 3, x + 5, y + 3], fill=tuple(int(v * 0.55) for v in base))
        d.line([(0, y0), (w, y0)], fill=tuple(int(v * 0.45) for v in tone), width=2)
    return im.filter(ImageFilter.GaussianBlur(0.4))


# ---------------------------------------------------------------------- letters
def spell(text):
    """The words as they are painted (B1925, user: "Proper apostrophes", "Alexis\u2019 Farm, for example"): a curly
    apostrophe always, and a name that ends in s takes only the apostrophe. Data names (cell keys, places, shops) keep
    the straight one, so nothing that looks a name up changes."""
    text = re.sub(r"(?<=[sS])['\u2019][sS]\b", "\u2019", text)
    return text.replace("'", "\u2019")


def text_mask(text, key, maxw, maxh, size=None, squeeze=0.74):
    """The text as an L mask that fits maxw x maxh: long names are narrowed (to `squeeze` at most) before they
    are made smaller, the way sign painters condense letters."""
    text = spell(text)
    size = size or int(maxh * 1.25)
    while True:
        f = font(key, size)
        l, t, r, b = f.getbbox(text)
        w, hh = r - l, b - t
        if (w * squeeze <= maxw and hh <= maxh) or size <= 10:
            break
        size -= 2
    pad = 4
    m = Image.new("L", (w + 2 * pad, hh + 2 * pad), 0)
    ImageDraw.Draw(m).text((pad - l, pad - t), text, font=f, fill=255)
    if w > maxw:
        m = m.resize((int(maxw) + 2 * pad, m.height), Image.LANCZOS)
    return m


def _grow(mask, px):
    return mask.filter(ImageFilter.MaxFilter(px * 2 + 1)) if px > 0 else mask


def gold_fill(size, metal="gold"):
    """Gold or brass leaf: a vertical sweep from a bright edge to deep amber, with a band of light across."""
    w, h = size
    top, mid, low = ((255, 236, 160), (214, 160, 58), (132, 84, 26)) if metal == "gold" else \
        ((236, 214, 160), (176, 136, 70), (98, 70, 34))
    g = Image.new("RGB", (1, 256))
    for y in range(256):
        t = y / 255
        a, b, u = (top, mid, t / 0.45) if t < 0.45 else (mid, low, (t - 0.45) / 0.55)
        c = tuple(int(a[i] + (b[i] - a[i]) * u) for i in range(3))
        if 0.30 < t < 0.38:
            c = tuple(min(255, int(v * 1.25)) for v in c)
        g.putpixel((0, y), c)
    return g.resize((w, h))


def letter(img, mask, cx, cy, ink, outline=None, out_px=0, shadow=None, shadow_off=(0, 0), shadow_px=0):
    """Paint letters centred at (cx, cy): an optional shadow (shadow_px > 0: a soft offset copy; 0: a sign
    painter's block shadow, the letter dragged down to shadow_off), an outline, then the face."""
    M = abs(shadow_off[0]) + abs(shadow_off[1]) + out_px + shadow_px + 3
    big = Image.new("L", (mask.width + 2 * M, mask.height + 2 * M), 0)
    big.paste(mask, (M, M))
    x, y = int(cx - big.width / 2), int(cy - big.height / 2)
    if shadow is not None:
        if shadow_px:
            sm = ImageChops.offset(_grow(big, shadow_px), shadow_off[0], shadow_off[1]).filter(ImageFilter.GaussianBlur(shadow_px))
        else:
            sm = big.copy()
            n = max(abs(shadow_off[0]), abs(shadow_off[1]), 1)
            for k in range(1, n + 1):
                sm = ImageChops.lighter(sm, ImageChops.offset(big, round(shadow_off[0] * k / n), round(shadow_off[1] * k / n)))
        img.paste(Image.new("RGB", sm.size, shadow), (x, y), sm)
    if outline is not None and out_px:
        om = _grow(big, out_px)
        img.paste(Image.new("RGB", om.size, outline), (x, y), om)
    face = gold_fill(big.size, ink) if ink in ("gold", "brass") else Image.new("RGB", big.size, ink)
    img.paste(face, (x, y), big)


# ---------------------------------------------------------------------- borders and ornaments
def border_line(d, w, h, inset, col, width=3, notch=0):
    if not notch:
        d.rectangle([inset, inset, w - 1 - inset, h - 1 - inset], outline=col, width=width)
        return
    n, i = notch, inset
    pts = [(i + n, i), (w - 1 - i - n, i), (w - 1 - i, i + n), (w - 1 - i, h - 1 - i - n), (w - 1 - i - n, h - 1 - i),
           (i + n, h - 1 - i), (i, h - 1 - i - n), (i, i + n), (i + n, i)]
    d.line(pts, fill=col, width=width, joint="curve")


def border_round(d, w, h, inset, col, width=4, r=None):
    d.rounded_rectangle([inset, inset, w - 1 - inset, h - 1 - inset], radius=r or (h - 2 * inset) // 4, outline=col, width=width)


def border_dots(d, w, h, inset, col, r=2.2, step=13):
    x = inset
    while x <= w - inset:
        for y in (inset, h - 1 - inset):
            d.ellipse([x - r, y - r, x + r, y + r], fill=col)
        x += step
    y = inset + step
    while y < h - inset:
        for x in (inset, w - 1 - inset):
            d.ellipse([x - r, y - r, x + r, y + r], fill=col)
        y += step


def diamond(d, cx, cy, r, col):
    d.polygon([(cx - r, cy), (cx, cy - r * 0.7), (cx + r, cy), (cx, cy + r * 0.7)], fill=col)


def star(d, cx, cy, r, col):
    import math
    pts = []
    for k in range(10):
        a = -math.pi / 2 + k * math.pi / 5
        rr = r if k % 2 == 0 else r * 0.42
        pts.append((cx + rr * math.cos(a), cy + rr * math.sin(a)))
    d.polygon(pts, fill=col)


def sunburst(d, cx, cy, r, col, left):
    import math
    for k in range(7):
        a = math.radians(-60 + k * 20) + (math.pi if left else 0)
        d.line([(cx, cy), (cx + r * math.cos(a), cy + r * math.sin(a))], fill=col, width=2)


def nails(d, w, h, inset, col=(40, 36, 32)):
    for x in (inset, w - 1 - inset):
        for y in (inset, h - 1 - inset):
            d.ellipse([x - 3, y - 3, x + 3, y + 3], fill=col)
            d.ellipse([x - 1, y - 2, x + 1, y], fill=(150, 146, 140))


def _ink(key):
    return INK.get(key, key) if isinstance(key, str) else key


def _flank(d, kind, w, cy, tw, h, col):
    """Small ornaments either side of the name (only where there is room)."""
    if not kind:
        return
    gap = (w - tw) / 2
    if gap < h * 0.32:
        return
    r = min(h * 0.11, gap * 0.28)
    for s in (-1, 1):
        cx = w / 2 + s * (tw / 2 + gap * 0.45)
        if kind == "star":
            star(d, cx, cy, r, col)
        elif kind == "diamond":
            diamond(d, cx, cy, r * 1.2, col)
        elif kind == "dot":
            d.ellipse([cx - r * 0.55, cy - r * 0.55, cx + r * 0.55, cy + r * 0.55], fill=col)
        elif kind == "sun":
            sunburst(d, cx + s * -r * 0.6, cy, r * 1.6, col, s < 0)


# ---------------------------------------------------------------------- the looks
def draw(text, look, w, h, seed="", small=None):
    """One sign face, w x h px. look = dict(style, font, paint, ink, ...); small = an optional second line
    ("EST. 1951", "FRESH DAILY") in a smaller size under the name."""
    rng = _rng(text, look["style"], look["font"], seed)
    st, fk = look["style"], look["font"]
    words = text.upper() if fk in UPPER or look.get("caps") else text
    ink = _ink(look.get("ink", "cream"))
    edge = _ink(look.get("edge", look.get("ink", "cream")))
    if edge in (None, "gold", "brass") or isinstance(edge, str):
        edge = (214, 168, 70) if look.get("ink") == "gold" else (186, 150, 90) if look.get("ink") == "brass" else edge
    if st == "western":
        img = planks(w, h, PAINT.get(look["paint"], look["paint"]) if isinstance(look["paint"], str) else look["paint"], rng)
    else:
        img = painted(w, h, PAINT[look["paint"]], rng, wear=look.get("wear", 1.0))
    d = ImageDraw.Draw(img)
    s = h / 128.0                                    # sizes below are for a 128 px tall board
    two = small and h >= 60
    name_h = h * (0.50 if two else 0.62) * look.get("scale", 1.0)
    cy = h * (0.42 if two else 0.5)
    maxw = w - h * (0.62 if st != "western" else 0.40)
    mask = text_mask(words, fk, maxw, name_h, squeeze=0.70)
    # board furniture
    if st == "gilt":
        border_line(d, w, h, int(7 * s), edge, max(1, int(3 * s)))
        border_line(d, w, h, int(14 * s), edge, max(1, int(1.5 * s)), notch=int(10 * s))
    elif st == "slab":
        border_line(d, w, h, int(9 * s), edge, max(1, int(4 * s)), notch=int(14 * s))
    elif st == "script":
        border_dots(d, w, h, int(10 * s), edge, r=max(1, 2.4 * s), step=max(6, int(13 * s)))
        border_round(d, w, h, int(17 * s), edge, max(1, int(2 * s)))
    elif st == "enamel":
        border_round(d, w, h, int(4 * s), (40, 38, 36), max(1, int(3 * s)), r=int(18 * s))
        border_round(d, w, h, int(11 * s), ink, max(1, int(5 * s)), r=int(14 * s))
    elif st == "deco":
        for k, wd in ((6, 3), (13, 1)):
            border_line(d, w, h, int(k * s), edge, max(1, int(wd * s)))
        for x in (int(13 * s), w - 1 - int(13 * s)):
            for y in (int(13 * s), h - 1 - int(13 * s)):
                d.rectangle([x - 5 * s, y - 5 * s, x + 5 * s, y + 5 * s], outline=edge, width=max(1, int(s)))
    elif st == "western":
        nails(d, w, h, int(9 * s))
    elif st == "plain":
        border_line(d, w, h, int(5 * s), edge, max(1, int(4 * s)))
    _flank(d, look.get("flank"), w, cy, mask.width, h, edge if look.get("ink") not in ("gold", "brass") else (214, 168, 70))
    # the name
    if st == "gilt" or st == "deco":
        letter(img, mask, w / 2, cy, look.get("ink", "gold"), outline=(16, 12, 8), out_px=max(1, int(1.5 * s)),
               shadow=(6, 5, 4), shadow_off=(int(2 * s), int(3 * s)), shadow_px=max(1, int(1.5 * s)))
    elif st == "slab":
        letter(img, mask, w / 2, cy, ink, shadow=_ink(look.get("shadow", "black")), shadow_off=(0, max(2, int(5 * s))))
    elif st == "script":
        letter(img, mask, w / 2, cy, ink, outline=_ink(look.get("outline", "white")), out_px=max(1, int(3 * s)),
               shadow=(40, 30, 24), shadow_off=(int(2 * s), int(3 * s)), shadow_px=max(1, int(3 * s)))
    elif st == "western":
        if look.get("outline"):
            letter(img, mask, w / 2, cy, ink, outline=_ink(look["outline"]), out_px=max(1, int(2.5 * s)))
        else:                                        # burnt or painted straight on the wood, a touch worn
            worn = mask.copy()
            ImageDraw.Draw(worn)
            px = worn.load()
            for _ in range(worn.width * worn.height // 40):
                x, y = rng.randrange(worn.width), rng.randrange(worn.height)
                px[x, y] = int(px[x, y] * 0.55)
            letter(img, worn, w / 2, cy, ink)
    else:
        letter(img, mask, w / 2, cy, ink, outline=_ink(look["outline"]) if look.get("outline") else None, out_px=max(1, int(2 * s)))
    if two:
        sm = text_mask(small, look.get("small_font", "cinzel" if st in ("gilt", "deco") else "shrikhand" if st == "script" else fk),
                       w * 0.5, h * 0.15, squeeze=0.9)
        yy = h * 0.79
        sink = (214, 168, 70) if look.get("ink") in ("gold", "brass") else ink
        letter(img, sm, w / 2, yy, sink)
        lw = sm.width / 2 + h * 0.12
        for sgn in (-1, 1):
            d.line([(w / 2 + sgn * lw, yy), (w / 2 + sgn * (lw + h * 0.45), yy)], fill=sink, width=max(1, int(2 * s)))
    return img.filter(ImageFilter.GaussianBlur(0.45 * s))


# ---------------------------------------------------------------------- which shop gets which look
TRADES = [            # (words in the name, trade)
    (("tack", "farrier", "equipment", "horse sales", "breeding", "horse market", "horse feed", "feed and seed",
      "trading post"), "horse"),
    (("bakery", "treats"), "bakery"), (("cafe", "café"), "cafe"), (("diner",), "diner"),
    (("jewel",), "jewelry"), (("hotel",), "hotel"), (("books",), "books"), (("gifts",), "gifts"),
    (("clothing",), "clothing"), (("vet",), "vet"), (("fish",), "fish"), (("grocery",), "grocery"),
    (("garden",), "garden"),
]


def trade_of(name):
    n = name.lower()
    for words, tr in TRADES:
        if any(wd in n for wd in words):
            return tr
    return "general"


def _looks(trade):
    """Every look that suits a trade, as (style, font, paint, ink, extras)."""
    L = []
    def add(style, fonts, paints, ink, **kw):
        for f in fonts:
            for p in paints:
                L.append(dict(style=style, font=f, paint=p, ink=ink, **kw))
    if trade == "horse":
        add("western", ["rye", "sancreek", "ranchers"], [(190, 160, 120), (172, 140, 104)], "brown")   # pale boards: dark letters need light wood
        add("western", ["sancreek", "peralta"], [(96, 70, 50)], "cream", shadow="black")
        add("slab", ["peralta", "ranchers", "rye", "germania"], ["barn", "saddle", "oxblood", "hunter"], "cream", shadow="black", flank="star")
    elif trade in ("bakery", "cafe", "treats"):
        add("script", ["pacifico", "lobster", "oleo", "shrikhand", "yellowtail", "kaushan", "playball", "berkshire"],
            ["robin", "blush", "butter", "mint", "cream"], "choc" if trade != "cafe" else "teal", outline="white", flank="dot")
        add("script", ["lobster", "shrikhand", "yellowtail"], ["teal", "plum", "barn"], "cream", outline="black", edge="cream")
    elif trade == "diner":
        add("enamel", ["bungeeshade", "fascinate", "fontdiner"], ["enamel", "cream"], "red", flank="star")
        add("script", ["shrikhand", "yellowtail"], ["barn", "teal"], "white", outline="black", edge="white")
    elif trade in ("jewelry", "hotel", "books", "gifts", "clothing"):
        fonts = {"hotel": ["limelight", "monoton", "cinzel"], "jewelry": ["greatvibes", "cinzel", "yeseva"],
                 "books": ["yeseva", "berkshire", "marcellus"], "gifts": ["playball", "berkshire", "yeseva"],
                 "clothing": ["abril", "marcellus", "cinzel"]}[trade]
        if trade == "hotel":
            add("deco", fonts, ["black", "navy"], "gold", flank="sun")
        add("gilt", fonts, ["black", "oxblood", "navy", "hunter", "plum"], "gold", flank="diamond")
        if trade == "gifts":
            add("script", ["lobster", "kaushan"], ["blush", "robin"], "plum", outline="white", flank="dot")
    elif trade == "vet":
        add("enamel", ["bungeeinline", "fascinate"], ["enamel"], "navy")
        add("enamel", ["bungeeinline"], ["enamel"], "green")
    elif trade == "fish":
        add("enamel", ["bungeeshade", "chango"], ["enamel", "cream"], "navy", flank="diamond")
        add("slab", ["ranchers", "chango"], ["navy", "teal"], "white", shadow="black")
    else:                                 # general stores, groceries, garden centers
        paints = ["forest", "barn", "navy", "mustard", "saddle", "brick", "slate", "teal"]   # no sage: cream letters on sage paint read faint in the street
        add("slab", ["berkshire", "fontdiner", "emblema", "chango", "germania", "peralta"], paints,
            "cream", shadow="black", flank="star" if trade == "general" else "diamond")
        add("western", ["sancreek"], [(158, 124, 90)], "black")
        add("western", ["rye"], [(90, 66, 46)], "white", shadow="black")
        add("gilt", ["cinzel", "abril"], ["forest", "black", "oxblood"], "gold", flank="diamond")
        add("plain", ["fascinate", "bungeeinline"], ["cream", "enamel"], "green" if trade != "general" else "red")
        for lk in L:
            if lk["style"] == "slab" and lk["paint"] == "mustard":
                lk["ink"], lk["shadow"], lk["edge"] = "brown", (128, 86, 22), "brown"
    return L


# Shops added later pick last, so no board already in the world is repainted in another look.
LATE = ("Elise's Bakery", "Ethan's Farrier Shop")


def assign(names):
    """name -> look for every shop name. Greedy, in a fixed order: each shop takes the look of its trade whose font,
    style and paint have been used least so far (ties broken by the name), and never a font + paint pair that is
    already taken, so boards side by side always differ."""
    used_f, used_s, used_p, used_sf, taken, out = {}, {}, {}, {}, set(), {}
    for n in sorted(set(names), key=lambda s: (s in LATE, trade_of(s), s)):
        looks = _looks(trade_of(n))
        r = _rng(n)
        best = min(looks, key=lambda lk: ((lk["font"], str(lk["paint"])) in taken,
                                          3 * used_sf.get((lk["style"], lk["font"]), 0) +
                                          2 * used_f.get(lk["font"], 0) + used_s.get(lk["style"], 0) +
                                          used_p.get(str(lk["paint"]), 0), r.random()))
        out[n] = best
        taken.add((best["font"], str(best["paint"])))
        used_sf[(best["style"], best["font"])] = used_sf.get((best["style"], best["font"]), 0) + 1
        used_f[best["font"]] = used_f.get(best["font"], 0) + 1
        used_s[best["style"]] = used_s.get(best["style"], 0) + 1
        used_p[str(best["paint"])] = used_p.get(str(best["paint"]), 0) + 1
    return out


SMALL = {"horse": None, "bakery": "FRESH DAILY", "cafe": None, "diner": "OPEN LATE", "jewelry": "FINE JEWELRY",
         "hotel": None, "books": None, "gifts": None, "clothing": None, "vet": "HORSES · LIVESTOCK",
         "fish": "DAILY CATCH", "grocery": None, "garden": "PLANTS · SEED", "general": None}


def small_line(name):
    """The little second line on a board: what it sells, or the year the shop opened for some general stores."""
    tr = trade_of(name)
    s = SMALL.get(tr)
    if s is None and tr in ("general", "horse", "clothing", "books") and _rng(name, "est").random() < 0.5:
        s = "EST. %d" % _rng(name, "year").randint(1898, 1972)
    return s


def business_board(name, w, h, look):
    return draw(name, look, w, h, small=small_line(name))
