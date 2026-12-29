"""The cloth of the townsfolk's fall and winter clothes (B1914), painted for the layout of make_season_wear.py: the garment unrolled over
the top 60% (front in the middle, the seam down the back), a sleeve or trouser leg over the bottom 40%.
  Work    canvas work jacket: zip, chest yoke, slanted pockets, stitched hem and cuffs
  Puffer  quilted down coat: baffles, zip
  Wool    wool coat: one row of buttons, collar and pocket flaps, vent down the back
  Jeans   the trousers over bare shins
Light gray pictures, colored by the material. Writes Assets/People/Art/Textures/Wear_<name>_col.jpg and _nor.png.
Usage (from unity/): python3 Tools/people/make_season_cloth.py
"""
import os
import numpy as np
from PIL import Image
from scipy import ndimage as nd

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'Assets', 'People', 'Art', 'Textures')
S = 1024; CUT = 614                                   # the torso's rows
Y, X = np.mgrid[0:S, 0:S].astype(float)
rng = np.random.default_rng(1914)


def noise(sx, sy):
    n = nd.gaussian_filter(rng.standard_normal((S, S)), (sy, sx), mode='wrap'); return n / n.std()


def groove(d, w): return -np.exp(-(d / w) ** 2)


def stitch(d, along, w=1.3):                          # a sewn line: a slight valley with threads standing in it
    return groove(d, 3.0) * 0.55 + np.exp(-(d / w) ** 2) * ((along % 9) < 5.5) * 0.7


def seg(x0, y0, x1, y1):
    dx, dy = x1 - x0, y1 - y0; L = np.hypot(dx, dy); t = np.clip(((X - x0) * dx + (Y - y0) * dy) / (L * L), 0, 1)
    return np.hypot(X - x0 - t * dx, Y - y0 - t * dy), t * L


def box(x0, y0, x1, y1): return np.maximum(np.maximum(x0 - X, X - x1), np.maximum(y0 - Y, Y - y1))


torso = Y < CUT
def sleeve(name, wrinkle):
    """What makes a sleeve a sleeve and not a tube (second pass on B1914): the seam where it is set into the shoulder, folds
    that gather inside the elbow and stack above the cuff, a drape or two down the upper arm, and a cuff of the garment's kind.
    The sleeve runs from the shoulder (row CUT + 11) to the wrist (the last row); its front is the middle column."""
    r = np.random.default_rng(2914 + len(name))
    h, dark = np.zeros((S, S)), np.zeros((S, S)); arm = ~torso
    wob = noise(40, 40) * 5
    def fold(y, slope, w, amp, cx, reach):
        """One fold across the sleeve at row y, tilted, strongest at column cx and fading within reach columns (wrapping round)."""
        dx = (X - cx + S / 2) % S - S / 2
        d = Y - y - slope * dx + wob
        return amp * np.exp(-(d / w) ** 2) * np.exp(-(dx / reach) ** 2) - amp * 0.5 * np.exp(-((d - w * 1.6) / (w * 1.2)) ** 2) * np.exp(-(dx / reach) ** 2)
    soft = 0.45 if name == 'Puffer' else 1.0
    for k in range(7):                                    # inside the elbow, fanning out from the crook
        h += fold(CUT + 205 + (k - 3) * 17 + r.uniform(-4, 4), (k - 3) * 0.07 + r.uniform(-0.03, 0.03), r.uniform(5, 8), wrinkle * r.uniform(1.0, 1.7) * soft, S / 2, 230)
    for k in range(3):                                    # the point of the elbow pulls two or three long ones round the back
        h += fold(CUT + 190 + k * 26, r.uniform(-0.05, 0.05), 9, wrinkle * 0.7 * soft, 0, 170)
    for k in range(4):                                    # the cloth stacks up above the cuff
        h += fold(S - 78 - k * 24 + r.uniform(-4, 4), r.uniform(-0.06, 0.06), r.uniform(5, 7), wrinkle * r.uniform(0.7, 1.2) * soft, r.uniform(0, S), 300)
    for k in range(3):                                    # and hangs from the shoulder in long slanted drapes
        h += fold(CUT + 60 + k * 38, r.choice([-1, 1]) * r.uniform(0.25, 0.4), 11, wrinkle * 0.6 * soft, r.uniform(0, S), 260)
    h += groove(Y - (CUT + 12), 3) * 2.2 + stitch(Y - (CUT + 21), X)                                       # set-in shoulder seam
    for x in (0, S): h += groove(X - x, 2.5) * 1.6 + stitch(np.abs(X - x) - 8, Y) * 0.8                     # the seam down the back of the arm
    if name == 'Puffer':                                  # a knit cuff, ribbed, tighter than the sleeve
        cuff = np.clip((Y - (S - 46)) / 3, 0, 1)
        return h * arm, dark * arm, cuff * arm, np.sin(X * 2 * np.pi / 9) * 1.6 - 3, 0.22
    top = S - (62 if name == 'Wool' else 50)              # a band cuff with a tab and a button or a snap on it
    h += groove(Y - top, 3) * 2.4 + np.clip((Y - top) / 3, 0, 1) * 1.0
    bx, by = S * 0.68, (top + S) / 2 - 2
    tab = box(bx - 46, by - 9, bx + 8, by + 9); h += (tab < 0) * 1.3 + groove(tab, 2.5) * 1.5 + stitch(tab + 5, X + Y) * 0.6
    rr = np.hypot(X - bx + 6, Y - by); h += np.where(rr < 6.5, 3.5 - (rr / 6.5) ** 2 * 1.5, 0) + groove(rr - 7.5, 2) * 1.5
    dark = np.where(rr < 6.5, 0.45, dark) + np.exp(-(tab / 2.5) ** 2) * 0.22 + np.exp(-((Y - top) / 3) ** 2) * 0.25
    for dx in (-30, 34):                                  # two pleats let the sleeve into the cuff
        d, _ = seg(bx + dx + 70, top - 44, bx + dx + 70, top); h += groove(d, 3) * 2.2
    return h * arm, dark * arm, None, None, 0


def make(name, weave, wrinkle, parts):
    h, dark = parts()
    sh, sd, cuff, rib, cuffdark = sleeve(name, wrinkle) if name != 'Jeans' else (0, 0, None, None, 0)
    h = h + sh; dark = np.clip(dark + sd, 0, 0.8)
    if cuff is not None: h = h * (1 - cuff) + rib * cuff; dark = np.clip(dark * (1 - cuff) + cuffdark * cuff, 0, 0.8)
    big = noise(26, 9) * 0.6 + noise(9, 22) * 0.4                        # soft folds
    elbow = np.exp(-((Y - (CUT + 205)) / 60) ** 2) * ~torso
    folds = big * wrinkle * (0.5 + 1.6 * elbow)
    h = h + folds + weave
    h2 = nd.gaussian_filter(h, 0.7, mode='wrap')
    gx = (np.roll(h2, -1, 1) - np.roll(h2, 1, 1)) / 2; gy = (np.roll(h2, -1, 0) - np.roll(h2, 1, 0)) / 2
    n = np.stack([-gx, gy, np.ones_like(h)], -1); n /= np.linalg.norm(n, axis=-1, keepdims=True)
    Image.fromarray(((n * 0.5 + 0.5) * 255).round().astype(np.uint8)).save(os.path.join(OUT, f'Wear_{name}_nor.png'), optimize=True)
    hc = h - folds * 0.8 - (sh * 0.55 if name != 'Jeans' else 0)                                 # folds are for the light to find: painted in, they look like stains
    low = nd.gaussian_filter(hc, 14, mode='wrap')
    shade = np.clip(0.86 + (hc - low) * (0.012 if name == 'Puffer' else 0.03), 0.55, 1.0) * (1 - dark) * (1 + 0.035 * noise(60, 60)) * (1 + 0.03 * noise(0.8, 0.8))
    Image.fromarray((np.clip(shade, 0, 1) * 255).round().astype(np.uint8)).convert('RGB').save(os.path.join(OUT, f'Wear_{name}_col.jpg'), quality=88)
    print('RESULT', name)


def zipper(h, dark, top, bottom, w=7):
    on = (Y > top) & (Y < bottom); d = np.abs(X - S / 2)
    teeth = np.where((Y % 6) < 3, 1.0, 0.0)
    h = np.where(on & (d < w), -1.5 + 1.2 * teeth * (d < 4), h)
    dark = np.where(on & (d < w), 0.55 - 0.25 * teeth * (d < 4), dark)
    for s in (-1, 1): h = h + on * stitch(X - S / 2 - s * (w + 13), Y)
    return h, dark


def cuffs(h, at, w):
    return h + np.where(~torso, stitch(Y - at, X) + groove(Y - at - w, 3) * 1.5, 0)


def work():
    h, dark = np.zeros((S, S)), np.zeros((S, S))
    for u in (0.25, 0.75, 0.0, 1.0): h += torso * (groove(X - u * S, 2.5) * 1.6 + stitch(X - u * S - 8, Y))
    h += torso * (groove(Y - 34, 3) * 2 + stitch(Y - 44, X))                                             # collar seam
    h += torso * (groove(Y - 178, 2.5) * 1.6 + stitch(Y - 186, X))                                         # yoke
    h += torso * (groove(Y - (CUT - 38), 3) * 2 + stitch(Y - (CUT - 48), X))                               # hem band
    for s in (-1, 1):
        d, t = seg(S / 2 + s * 88, 420, S / 2 + s * 150, 540); h += groove(d, 4) * 3.2; dark += np.exp(-(d / 3) ** 2) * 0.35
        d, t = seg(S / 2 + s * 100, 414, S / 2 + s * 162, 534); h += stitch(d, t)
        b = box(S / 2 + s * 110 - 48, 214, S / 2 + s * 110 + 48, 246); h += groove(b, 2.5) * 2 + (b < 0) * 1.2 + stitch(b + 7, X + Y)   # chest flaps
    h, dark = zipper(h, dark, 8, CUT - 4)
    h = cuffs(h, S - 48, 8)
    h += ~torso * (groove(X - S * 0.03, 2.5) * 1.5)
    return h, np.clip(dark, 0, 0.8)


def puffer():
    h, dark = np.zeros((S, S)), np.zeros((S, S)); step = CUT / 9.0
    wav = 3.0 * np.sin(X * 2 * np.pi / 256) + noise(30, 30) * 1.2
    t = np.where(torso, (Y + wav), (Y - CUT + wav)) / np.where(torso, step, (S - CUT) / 7.0); f = t % 1
    pill = np.sqrt(np.clip(1 - (2 * f - 1) ** 2, 0, 1))
    h += pill * 11 + groove(np.minimum(f, 1 - f) * step, 4) * 1.5
    pucker = noise(5, 14) * np.clip(1 - np.minimum(f, 1 - f) * 3.2, 0, 1); h += pucker * 1.5
    dark += np.exp(-(np.minimum(f, 1 - f) * step / 7) ** 2) * 0.12
    for u in (0.25, 0.75): h += torso * groove(X - u * S, 3) * 3
    flat = np.clip((28 - np.abs(X - S / 2)) / 8, 0, 1) * torso; h = h * (1 - flat) + 9 * flat; dark *= 1 - flat
    h, dark = zipper(h, dark, 6, CUT - 6, 8)
    for s in (-1, 1):
        d, _ = seg(S / 2 + s * 96, 380, S / 2 + s * 140, 470); h += groove(d, 5) * 6; dark += np.exp(-(d / 3) ** 2) * 0.4
    return h, np.clip(dark, 0, 0.8)


def wool():
    h, dark = np.zeros((S, S)), np.zeros((S, S)); mid = S / 2
    for u in (0.25, 0.75, 0.0, 1.0): h += torso * groove(X - u * S, 3) * 1.8
    d, _ = seg(mid + 34, 150, mid + 34, CUT); h += torso * (np.clip((mid + 34 - X) / 4, 0, 1) * (np.abs(X - mid) < 60) * 1.5 + groove(d, 3) * 3); dark += np.exp(-(d / 2.5) ** 2) * 0.35
    for s in (-1, 1):                                                                                     # collar and lapels
        for a in ((mid + s * 6, 150, mid + s * 88, 86), (mid + s * 88, 86, mid + s * 62, 74), (mid + s * 62, 74, mid + s * 104, 26), (mid + s * 8, 150, mid + s * 40, 20)):
            d, _ = seg(*a); h += groove(d, 3) * 3; dark += np.exp(-(d / 3) ** 2) * 0.3
        b = box(mid + s * 150 - 52, 386, mid + s * 150 + 52, 418); h += (b < 0) * 1.8 + groove(b, 3) * 3; dark += np.exp(-(b / 3) ** 2) * 0.25
    for k in range(4):
        r = np.hypot(X - mid - 4, Y - (190 + k * 92)); h += np.where(r < 12, 5 - (r / 12) ** 4 * 2, 0) + groove(r - 13, 2.5) * 2
        for q in ((-3, -3), (3, -3), (-3, 3), (3, 3)): h -= np.exp(-((X - mid - 4 - q[0]) ** 2 + (Y - 190 - k * 92 - q[1]) ** 2) / 2.5) * 3
        dark = np.where(r < 12, 0.5, dark)
    for x in (0, S): d, _ = seg(x, 420, x, CUT); h += groove(d, 4) * 4; dark += np.exp(-(d / 3) ** 2) * 0.35     # vent
    h += torso * (groove(Y - (CUT - 40), 3) * 0.8)
    h = cuffs(h, S - 62, 6)
    return h, np.clip(dark, 0, 0.8)


def jeans():
    h, dark = np.zeros((S, S)), np.zeros((S, S))
    for u in (0.25, 0.75): h += groove(X - u * S, 3) * 2.2 + stitch(X - u * S - 9, Y)
    h += ~torso * (stitch(Y - (S - 26), X) + groove(Y - (S - 18), 4))
    fade = np.exp(-((X - S / 2) / 120) ** 2) * np.exp(-((Y - (CUT + 160)) / 110) ** 2)
    return h, 0.32 - fade * 0.3


weave = lambda a: a * (np.sin(X * np.pi / 1.5) * 0.5 + np.sin(Y * np.pi / 1.5) * 0.5)
make('Work', weave(0.35) + noise(0.8, 0.8) * 0.12, 3.2, work)
make('Puffer', noise(0.7, 0.7) * 0.05, 1.8, puffer)
make('Wool', noise(1.0, 1.0) * 0.42, 3.0, wool)
make('Jeans', 0.4 * np.sin((X + Y) * np.pi / 2) + noise(0.8, 0.8) * 0.15, 4.0, jeans)
