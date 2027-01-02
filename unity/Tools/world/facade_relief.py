"""The four wall pictures of the city's plain buildings, with windows set into the wall (B2117).

Same layout as build_town_art.py facade_textures (4 bays x 4 floors, 13.6 m square, every window in the same place), so no model
or UV changes and World/CityNight still finds the windows. Writes city_facade_<wall>.jpg (2048), _nor.jpg (1024) and _mask.png
(512: R metal, A smoothness).

Usage: python3 facade_relief.py <folder with the Poly Haven photos> <out folder>
Photos (CC0, polyhaven.com, 1k jpg): brick_wall_006, concrete_wall_004, rectangular_facade_tiles, each _diff and _nor_gl.
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as ndi

S, G = 2048, 4
C = S // G                      # one bay, 3.4 m: 150 px to a meter
M = C / 3.4
rng = np.random.default_rng(2117)
Y, X = np.mgrid[0:S, 0:S].astype(np.float32)


def photo(folder, name, reps):
    im = Image.open(os.path.join(folder, name)).convert("RGB").resize((S // reps, S // reps), Image.LANCZOS)
    return np.tile(np.asarray(im, np.float32), (reps, reps, 1))


def masonry(folder, name):
    """Brick laid by a mason (B2197): 45 courses to a floor (7.5 cm each with its joint), 16 bricks to a bay, a course of headers
    every sixth, and a flush pale joint. The photo of an old wall gave broken bricks of 9 cm that read as rough stone from the
    sidewalk; now only its colors and grain are taken from it. Returns the color and the relief, twice as fine as the sheet and
    brought down to it."""
    r = np.random.default_rng(2197); K = 2; n = S * K; im = np.asarray(Image.open(os.path.join(folder, name + "_diff.jpg")).convert("RGB"), np.float32)
    soft = ndi.gaussian_filter(im, (5, 9, 0), mode="wrap"); sat = soft[..., 0] - soft[..., 2]; pal = soft[sat > np.percentile(sat, 45)]; mid = np.median(pal, axis=0)
    rows = 45 * G; y = np.arange(n); row = np.minimum((y * rows / n).astype(int), rows - 1); top = np.round(row * n / rows); dy = y - top; high = np.round((row + 1) * n / rows) - top
    col = np.empty((n, n, 3), np.float32); H2 = np.zeros((n, n), np.float32); x = np.arange(n); joint = 1.9 * K / 2
    for c in range(rows):
        ys = np.where(row == c)[0]; head = c % 6 == 5; wide = n / (16 * G * (2 if head else 1)); off = wide * (0.5 if c % 2 else 0.0) + (wide * .25 if head else 0)
        k = np.floor((x + off) / wide).astype(int); cnt = int(round(n / wide)); k %= cnt; dx = (x + off) % wide
        tone = pal[r.integers(0, len(pal), cnt)] * .62 + mid * .38; tone *= r.normal(1, .06, cnt)[:, None]; dark = r.random(cnt) < .05; tone[dark] *= .76
        ex = np.minimum(dx, wide - dx)[None]; ey = np.minimum(dy[ys], high[ys] - dy[ys] - 0.0)[:, None]; e = np.minimum(ex - joint * .5, ey - joint * .5 + .6)
        on = np.clip(e / 1.2, 0, 1); lean = r.normal(0, .35, cnt)[k][None]
        mortar = np.array([176, 167, 152], np.float32)
        col[ys] = mortar * (1 - on[..., None]) + tone[k][None] * on[..., None]; H2[ys] = np.minimum(on * 1.6, 1.6) + on * lean
    grain = im.mean(2); grain = np.tile(grain / ndi.gaussian_filter(grain, 14, mode="wrap"), (4, 4)); grain = np.asarray(Image.fromarray(grain).resize((n, n), Image.BICUBIC)); col *= (1 + np.clip(grain - 1, -.3, .3) * .15)[..., None]
    col *= (1 + .05 * noise(3, 2, 71, n) * (H2 > .8))[..., None]; H2 += .22 * noise(2.2, 1.6, 72, n) * (H2 > .8)
    gy, gx = np.gradient(ndi.gaussian_filter(H2, .8, mode="wrap")); nor = np.dstack([-gx * .55, gy * .55, np.zeros_like(gx)])
    small = lambda a: a.reshape(S, K, S, K, -1).mean((1, 3))
    return small(col), small(nor)


def noise(sx, sy, seed, size=S):
    n = np.random.default_rng(seed).standard_normal((size, size)).astype(np.float32)
    n = ndi.gaussian_filter(n, (sy, sx), mode="wrap")
    return (n - n.mean()) / (n.std() + 1e-6)


CLOUD = noise(150, 95, 3) * 0.72 + noise(44, 24, 4) * 0.22 + noise(14, 9, 8) * 0.08


def scene(h, w, kind, seed):
    """What is seen in a pane: a dim room with curtains, a blind or ceiling lights, and the street and sky mirrored over it.
    Also how much of each spot a curtain or blind covers (0 to 1)."""
    r = np.random.default_rng(seed); cover = np.zeros((h, w), np.float32)
    v, u = np.mgrid[0:h, 0:w].astype(np.float32); v /= h; u /= w
    deep = np.array([[[30, 32, 33]]], np.float32) * r.uniform(0.8, 1.25)
    img = np.broadcast_to(deep, (h, w, 3)).copy()
    img *= (1.25 - 0.55 * v)[..., None]
    if kind == "office":
        for k in range(3):                                                   # rows of ceiling lights, smaller with depth
            y, hh, half = 0.07 + 0.065 * k, 0.018 - 0.004 * k, 0.40 - 0.07 * k
            img[(np.abs(v - y) < hh) & (np.abs(u - 0.5) < half)] += np.array([74, 76, 70]) * (r.random() * 0.5 + 0.5)
        img[v > 0.80] *= 0.72                                                # desks and a cabinet
        cx = r.uniform(0.2, 0.8); img[(v > 0.62) & (np.abs(u - cx) < 0.10)] *= 0.66
    else:
        img[(np.abs(u - r.uniform(0.3, 0.7)) < 0.13) & (np.abs(v - 0.42) < 0.09)] += 5         # a picture on the back wall
        img[v > 0.78 + 0.05 * r.random()] *= 0.7
    t = r.random()
    if kind == "home" and t < 0.55:                                          # curtains drawn to the sides
        wide = r.uniform(0.15, 0.30); edge = np.minimum(u, 1 - u) + 0.015 * np.sin(v * 7 + seed)
        fold = 0.88 + 0.12 * np.sin(u * w * 0.42 + 1.5 * np.sin(v * 3)); tone = np.array(r.choice([[214, 208, 194], [186, 168, 142], [170, 180, 184]]))
        m = np.clip((wide - edge) * w / 3, 0, 1)[..., None]
        img = img * (1 - m) + (fold[..., None] * tone * (0.98 - 0.16 * v[..., None])) * m; cover = np.maximum(cover, m[..., 0])
    if (kind == "home" and 0.45 < t < 0.85) or (kind == "office" and t < 0.5):   # a blind part of the way down
        drop = r.uniform(0.16, 0.92); pitch = 7.5; tone = np.array(r.choice([[214, 208, 194], [206, 194, 170], [222, 222, 217]]))
        slat = 0.91 + 0.09 * np.clip(np.sin(v * h * 2 * np.pi / pitch) * 1.5, -1, 1)
        m = np.clip((drop - v) * h / 2, 0, 1)[..., None]
        img = img * (1 - m) + (slat[..., None] * tone * (0.88 + 0.10 * u[..., None])) * m; cover = np.maximum(cover, m[..., 0])
        img[(v > drop) & (v < drop + 5 / h)] *= 0.72
    if kind == "home" and r.random() < 0.35:                                 # a plant on the inside sill
        px = r.uniform(0.25, 0.75)
        for _ in range(26):
            a, l = r.uniform(-1.3, 1.3), r.uniform(0.05, 0.17)
            d = np.hypot((u - px - np.sin(a) * l * h / w * 0.7), (v - 0.90 + np.cos(a) * l)) * h
            img[d < r.uniform(3, 6)] = np.array([44, 62, 36]) * r.uniform(0.7, 1.3)
        img[(np.abs(u - px) < 0.07) & (v > 0.91)] = (118, 74, 52)
    return img, cover


def opposite():
    """The houses across the street as a window mirrors them (B2543): S wide without a seam, two to three floors to a pane. Before, each
    pane had its own little skyline of gray blocks with square holes. Returns the picture and where it is house and not sky."""
    r = np.random.default_rng(2543); hh = 820
    img = np.zeros((hh, S, 3), np.float32); roof = np.zeros((hh, S), np.float32)
    fronts = [(132, 84, 66), (158, 138, 110), (154, 150, 140), (176, 168, 152), (104, 78, 62), (146, 108, 84)]
    x = 0; last = -1
    while x < S:
        wide = int(r.integers(290, 470)); wide = S - x if S - x - wide < 260 else wide
        k = int(r.integers(0, len(fronts))); k = (k + 1) % len(fronts) if k == last else k; last = k
        top = int(r.integers(90, 400)); tone = np.array(fronts[k], np.float32) * r.uniform(0.70, 1.02)
        g = np.linspace(1.06, 0.80, hh - top)[:, None, None]
        img[top:, x:x + wide] = tone * g * (1 + 0.03 * r.standard_normal((hh - top, wide, 1)))
        roof[top:, x:x + wide] = 1
        bays = max(3, round(wide / 92)); bay = wide / bays; floor = 104; ww, wh = int(bay * r.uniform(0.40, 0.56)), int(floor * r.uniform(0.52, 0.64))
        for f in range((hh - top) // floor + 1):
            y = top + 44 + f * floor
            for b in range(bays):
                a = int(x + bay * (b + 0.5) - ww / 2)
                t = r.random()
                pane = np.array([46, 54, 62]) if t < 0.5 else np.array([112, 126, 140]) if t < 0.75 else np.array([168, 162, 148])
                img[y - 5:y, a - 3:a + ww + 3] = tone * 1.18                                  # lintel, glass with a shadow at its head, bar, sill
                img[y:y + wh, a:a + ww] = pane; img[y:y + 9, a:a + ww] = pane * 0.55
                if t >= 0.75: img[y + int(wh * 0.6):y + wh, a:a + ww] = (50, 58, 66)
                img[y:y + wh, a + ww // 2 - 2:a + ww // 2 + 2] = tone * 0.7
                img[y + wh:y + wh + 6, a - 5:a + ww + 5] = tone * 1.3; img[y + wh + 6:y + wh + 11, a - 5:a + ww + 5] *= 0.66
        img[top:top + 15, x:x + wide] = tone * 1.28; img[top + 15:top + 24, x:x + wide] = tone * 0.52      # the cornice and its shade
        img[top:, x:x + 5] *= 0.7
        x += wide
    soft = lambda a: ndi.gaussian_filter1d(ndi.gaussian_filter1d(a, 2.0, axis=0), 2.0, axis=1, mode="wrap")      # noqa: E731
    return soft(img), soft(roof)


STREET, ROOFS = opposite()


def mirror(h, w, y0, x0, seed, skyline=0.55, strength=1.0, sashes=1):
    """The street mirrored in a pane: pale sky with cloud over the houses across the street, a little askew from sash to sash
    and bent as window glass bends it. skyline above 1: only sky."""
    r = np.random.default_rng(seed)
    v, u = np.mgrid[0:h, 0:w].astype(np.float32)
    dy, dx = (r.integers(-12, 12), r.integers(-26, 26)) if skyline > 1 else (r.integers(-22, 22), r.integers(-400, 400))
    yy = ((y0 + v + dy + 0.02 * (u - w / 2) * r.uniform(-1, 1)).astype(int)) % S
    xx = ((x0 + u + dx).astype(int)) % S
    cloud = CLOUD[yy, xx]
    sky = np.array([104, 124, 146]) + np.clip(cloud, -1, 1.6)[..., None] * np.array([34, 30, 24])
    f = v / h
    sky = sky * (1.08 - 0.25 * f)[..., None]
    if skyline > 1:
        return sky * strength
    px = x0 + u + r.uniform(-30, 30); py = v + r.uniform(0, 300)
    for q in range(sashes):                                                  # each sash hangs a little differently in its frame
        on = (u >= q * w / sashes) & (u < (q + 1) * w / sashes)
        px[on] += r.uniform(-16, 16) + 0.05 * r.uniform(-1, 1) * (v[on] - h / 2); py[on] += r.uniform(-14, 14) + 0.05 * r.uniform(-1, 1) * (u[on] - w / 2)
        a = r.uniform(0, 6.28, 4); c = (q + 0.5) * w / sashes
        px[on] += 3.2 * np.sin(v[on] / 34 + a[0]) + 1.8 * np.sin(v[on] / 15 + a[1]) + 0.10 * (u[on] - c)
        py[on] += 2.6 * np.sin(u[on] / 30 + a[2]) + 2.0 * np.sin((u[on] + v[on]) / 41 + a[3])
    at = [np.clip(py, 0, STREET.shape[0] - 1), px % S]
    town = np.dstack([ndi.map_coordinates(STREET[..., k], at, order=1, mode="grid-wrap") for k in range(3)])
    roof = ndi.map_coordinates(ROOFS, at, order=1, mode="grid-wrap")[..., None]
    return (sky * (1 - roof) + town * 1.02) * strength


def rect(a, x0, y0, x1, y1, val):
    a[int(round(y0)):int(round(y1)), int(round(x0)):int(round(x1))] = val


HANG = {}                       # how each sash leans, as slopes across and up, by wall


def hang(name, y0, x0, h, w, sashes, seed, lean=0.014):
    """No two sashes hang quite plumb (B2543): the sky and the street break from pane to pane. Flat in themselves: a bow is less
    than the picture's steps and came out as patches."""
    r = np.random.default_rng(seed + 2543); a = HANG.setdefault(name, np.zeros((S, S, 2), np.float32))
    k = np.minimum((np.arange(w) * sashes / w).astype(int), sashes - 1)
    a[y0:y0 + h, x0:x0 + w] = np.dstack([r.uniform(-lean, lean, sashes)[k], r.uniform(-lean, lean, sashes)[k]])


DRAPE = {}                      # where curtains and blinds hang right behind the glass, by wall


def wall(src, name, photo_name, reps, tint, bright, wfrac, hfrac, frame, bars, kind, seed):
    col = photo(src, photo_name + "_diff.jpg", reps) * bright * np.array(tint, np.float32)
    nor = photo(src, photo_name + "_nor_gl.jpg", reps) / 127.5 - 1
    if name == "brick": col, nor = masonry(src, photo_name); col *= bright
    # weather: broad tone changes that hide the photo's repeat, and grime washed down from the sills
    col *= (1 + 0.016 * noise(110, 110, seed) + (0.016 if name == "brick" else 0.007) * noise(18, 60, seed + 1))[..., None]
    H = np.zeros((S, S), np.float32); gloss = np.full((S, S), 0.14, np.float32); glass = np.zeros((S, S), bool)
    shade = np.ones((S, S), np.float32); DRAPE[name] = np.zeros((S, S), np.float32)
    if name == "concrete":                                                   # cast panels: a joint at each floor and each bay, four tie holes
        for k in range(G):
            for a, b in (((k * C) % S, 0), (0, (k * C) % S)):
                if b == 0: H[:, max(0, a - 2):a + 3] -= 5; shade[:, max(0, a - 3):a + 4] *= 0.66
                else: H[max(0, b - 2):b + 3, :] -= 5; shade[max(0, b - 3):b + 4, :] *= 0.66
    if name == "brick":                                                      # a course of stone every fourth floor
        for j in (0,):
            y = j * C; rect(H, 0, y, S, y + 16, 5)
            col[y:y + 16] = np.array([188, 178, 160]) * (1 + 0.05 * noise(6, 6, seed + 9)[y:y + 16])[..., None]
            shade[y + 16:y + 24] *= np.linspace(0.62, 1, 8)[:, None]
    for i in range(G):
        for j in range(G):
            x0, y0 = i * C + C * (1 - wfrac) / 2, j * C + C * (1 - hfrac) * 0.42
            x1, y1 = x0 + C * wfrac, y0 + C * hfrac
            s = seed * 100 + i * 7 + j * 31
            if name == "brick":                                              # a lintel of bricks on end over each window
                ya, yb = int(y0 - 46), int(y0 - 12)
                band = np.median(col, axis=(0, 1)) * 0.97 * (1 + 0.10 * noise(5, 7, seed + 5)[ya:yb, int(x0 - 24):int(x1 + 24)])[..., None]
                xs = np.arange(band.shape[1]); joint = (xs % 11) < 1.5
                band[:, joint] = (150, 136, 116); band *= np.where((xs // 11) % 3 == 1, 0.92, 1.03)[None, :, None]
                col[ya:yb, int(x0 - 24):int(x1 + 24)] = band
                H[ya:yb, int(x0 - 24):int(x1 + 24)] = 1.5
            rv = 11                                                          # the frame sits back in the opening
            rect(H, x0 - rv, y0 - rv, x1 + rv, y1 + rv, -16)
            rect(shade, x0 - rv, y0 - rv, x1 + rv, y1 + rv, 0.80)
            fr = np.array(frame, np.float32)
            bx = (slice(int(y0 - rv) + 4, int(y1 + rv)), slice(int(x0 - rv) + 4, int(x1 + rv) - 3))
            col[bx] = fr; gloss[bx] = 0.42; H[bx] = -14
            h, w = int(y1) - int(y0), int(x1) - int(x0)
            pane, cover = scene(h, w, kind, s)
            m = mirror(h, w, int(y0), int(x0), s + 5, sashes=bars + 1)
            pane = pane * (0.80 + 0.12 * cover[..., None]) + m * (0.52 - 0.34 * cover[..., None])
            gx = (slice(int(y0), int(y0) + h), slice(int(x0), int(x0) + w))
            col[gx] = pane; gloss[gx] = 0.90; H[gx] = -20; glass[gx] = True; DRAPE[name][gx] = cover; hang(name, int(y0), int(x0), h, w, bars + 1, s)
            for q in range(1, bars + 1):                                     # bars, lit on one edge and dark on the other
                xm = int(round(x0 + (x1 - x0) * q / (bars + 1)))
                b = (slice(int(y0), int(y0) + h), slice(xm - 4, xm + 4))
                col[b] = fr; gloss[b] = 0.42; H[b] = -15; glass[b] = False
                col[int(y0):int(y0) + h, xm + 4:xm + 7] *= 0.55
            # shade thrown by the head of the opening, and a little down both sides
            d = np.arange(h); top = 1 - 0.58 * np.exp(-(d / 30.0) ** 2)
            col[gx] *= top[:, None, None]
            e = np.arange(w); side = 1 - 0.34 * np.exp(-np.minimum(e, w - 1 - e) / 6.0)
            col[gx] *= side[None, :, None]
            col[int(y0 - rv) + 4:int(y0), int(x0 - rv) + 4:int(x1 + rv) - 3] *= 0.62
            if name != "concrete":                                           # a stone sill with a drip edge, and its shade below
                ya, yb = int(y1 + 10), int(y1 + 27); xa, xb = int(x0 - 19), int(x1 + 19)
                st = np.array([192, 185, 170]) * (1 + 0.05 * noise(5, 3, seed + 3)[ya:yb, xa:xb])[..., None]
                st[:3] *= 1.10; st[-4:] *= 0.74
                col[ya:yb, xa:xb] = st; H[ya:yb, xa:xb] = 10; shade[ya:yb, xa:xb] = 1; gloss[ya:yb, xa:xb] = 0.2
                shade[yb:yb + 16, xa + 2:xb - 2] *= np.linspace(0.42, 1, 16)[:, None]
            else:
                ya = int(y1 + rv); shade[ya - 5:ya, int(x0 - rv):int(x1 + rv)] = 1.1
            for xs in (int(x0 - 15), int(x1 + 9), int(x0 + (x1 - x0) * rng.uniform(0.2, 0.8))):       # streaks below the sill's ends
                ln = int(rng.uniform(70, 190)); ya = int(y1 + 28)
                if ya + ln >= S: ln = S - ya - 1
                if ln < 8: continue
                wd = int(rng.uniform(5, 13)); k = np.exp(-np.linspace(-1.6, 1.6, wd) ** 2)
                shade[ya:ya + ln, xs:xs + wd] *= 1 - rng.uniform(0.10, 0.24) * k[None] * np.linspace(1, 0, ln)[:, None]
    soft = ndi.gaussian_filter(shade, 0.8, mode="wrap")
    col = col * soft[..., None]
    return col, nor, H, gloss, glass


def curtain():
    """The glass towers: panes 1.7 m wide between metal bars, a dark band of glass over each floor."""
    col = np.zeros((S, S, 3), np.float32); H = np.zeros((S, S), np.float32); gloss = np.full((S, S), 0.93, np.float32)
    glass = np.ones((S, S), bool); P = C // 2
    for j in range(G):
        sh = int(C * 0.77)
        for i in range(G * 2):
            s = 9000 + i * 13 + j * 57
            x0, y0 = i * P, j * C
            pane = scene(sh, P, "office", s + j // 2)[0].clip(0, 92)                     # behind tinted glass a blind is no white card
            tint = np.array([0.72, 0.92, 1.02])
            for nm in ("glass", "mirror"): hang(nm, y0, x0, C, P, 1, s, 0.018)
            col[y0:y0 + sh, x0:x0 + P] = (pane * 0.62 + mirror(sh, P, y0, x0, s, skyline=9, strength=0.70)) * tint * rng.uniform(0.93, 1.07)
            bh = C - sh
            col[y0 + sh:y0 + C, x0:x0 + P] = (np.array([24, 30, 36]) + mirror(bh, P, y0 + sh, x0, s + 1, skyline=9, strength=0.36)) * tint
            H[y0:y0 + C, x0:x0 + P] += (X[y0:y0 + C, x0:x0 + P] - x0 - P / 2) * rng.uniform(-0.010, 0.010) + (Y[y0:y0 + C, x0:x0 + P] - y0) * rng.uniform(-0.006, 0.006)     # no two panes hang quite flat
    bar = np.array([188, 194, 198], np.float32)
    def put(ys, xs, k, h):
        col[ys, xs] = bar * k; H[ys, xs] = h; gloss[ys, xs] = 0.55; glass[ys, xs] = False
    for j in range(G):
        for off in (0, int(C * 0.77)):
            y = j * C + off
            put(slice(y, y + 7), slice(None), 0.92, 6); col[y:y + 2] *= 1.18; col[y + 7:y + 12] *= 0.62
    for i in range(G * 2):
        x = i * P
        put(slice(None), slice(x, x + 5), 1.0, 12); col[:, x:x + 2] *= 1.15; col[:, x + 5:x + 9] *= 0.66
        if x: col[:, x - 3:x] *= 0.80
    return col, None, H, gloss, glass


def coated():
    """The same wall with the coated glass of the plain glass towers (B2191, WorldTown "c_fac_mirror"): the mask makes the panes
    nearly metal, so the sky and its clouds show in them, and the picture is the coat's pale blue, a little lighter or
    darker where a blind hangs or a room is deep. The panes of "glass" mirrored 4% of the sky and stood dark navy."""
    col, nor, H, gloss, glass = curtain()
    gray = col.mean(axis=2, keepdims=True)
    gray = gray / gray[glass].mean()
    shade = 1 + 0.42 * np.tanh(0.8 * (gray - 1))
    col = np.where(glass[..., None], np.array([132, 156, 170], np.float32) * shade, col)
    return col, nor, H, gloss, glass


# the average color of the pictures these replace: the city's far copies and drawn look are set to it
MEAN = {"brick": (142.1, 106.4, 85.5), "concrete": (101.3, 103.6, 96.8), "tile": (83.6, 82.2, 76.5), "glass": (55.8, 75.9, 95.9), "mirror": (134, 157, 171), "brown": (142.1, 106.4, 85.5)}

# and the color of the wall itself (B2187): the cast panels and the glazed brick were olive, now gray-white stone and buff
WALL = {"concrete": (163, 157, 145), "tile": (166, 142, 112), "brick": (147, 95, 75), "brown": (122, 84, 65)}


def save(out, name, col, nor, H, gloss, glass):
    drape = DRAPE.get({"brown": "brick"}.get(name, name), np.zeros((S, S), np.float32))
    col = np.clip(col, 0, 255)
    col = col * (np.array(MEAN[name], np.float32) / col.mean(axis=(0, 1)))
    if name in WALL:
        on = (gloss == np.float32(0.14)) & (H < 4)                             # not the stone courses
        was = np.median(col[on], axis=0)
        col[on] *= np.array(WALL[name], np.float32) / was * (1 if name != "tile" else 1 + 0.05 * noise(3, 1.2, 77)[on][:, None])
    if name in WALL:
        # B2192: the panes take the sky. A window mirrored 4% of it, so every wall was full of dark holes; now the mask makes the
        # panes part metal and the picture has the pale blue of double glass over the room, more in some windows than in others.
        share = np.repeat(np.repeat(np.random.default_rng(2192).uniform(0.26, 0.52, (G, G)), C, 0), C, 1)[..., None].astype(np.float32)
        share = share * (1 - 0.72 * drape[..., None])
        col = np.where(glass[..., None], col * (1 - 0.55 * share) + np.array([128, 149, 166], np.float32) * share, col)
    Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).save(os.path.join(out, f"city_facade_{name}.jpg"), quality=90)
    if name == "brown":                                                        # the relief and shine are the brick's own
        return
    h = ndi.gaussian_filter(H, 0.9, mode="wrap")
    gy, gx = np.gradient(np.pad(h, 1, mode="wrap")); gy, gx = gy[1:-1, 1:-1], gx[1:-1, 1:-1]
    n = np.dstack([-gx * 0.30, gy * 0.30, np.ones_like(h)])
    if nor is not None:
        flat = (H != 0)
        w = np.where(flat, 0.0, 1.0)
        n[..., 0] += nor[..., 0] * w; n[..., 1] += nor[..., 1] * w
    if name in HANG: n[glass, :2] += HANG[name][glass]
    n /= np.linalg.norm(n, axis=2, keepdims=True)
    Image.fromarray(np.clip((n * 0.5 + 0.5) * 255, 0, 255).astype(np.uint8)).resize((1024, 1024), Image.BOX).save(os.path.join(out, f"city_facade_{name}_nor.jpg"), quality=92)
    a = np.clip(gloss * 255, 0, 255).astype(np.uint8)
    # B2269: a blind or curtain hangs right behind the glass and stays pale by day. As metal as the dark panes, it kept two fifths of
    # its light, so nearly every window in the city went the same dark blue.
    metal = np.where(glass, {"mirror": 215, "glass": 0}.get(name, 150) * (1 - 0.8 * drape), np.where(gloss > 0.5, 120, 0)).astype(np.uint8)
    Image.merge("RGBA", [Image.fromarray(metal)] + [Image.new("L", (S, S), 0)] * 2 + [Image.fromarray(a)]).resize((512, 512), Image.BOX).save(os.path.join(out, f"city_facade_{name}_mask.png"), optimize=True)


if __name__ == "__main__":
    src, out, only = sys.argv[1], sys.argv[2], sys.argv[3:]
    os.makedirs(out, exist_ok=True)
    if not only or "brick" in only:
        brick = wall(src, "brick", "brick_wall_006", 4, (1, 1, 1), 0.95, 0.42, 0.56, (244, 238, 224), 1, "home", 1)
        save(out, "brick", *brick)
        save(out, "brown", *brick)                                              # the tall brick buildings' darker brick (B2192)
    if not only or "concrete" in only: save(out, "concrete", *wall(src, "concrete", "concrete_wall_004", 2, (1, 1, 1), 1.1, 0.62, 0.5, (58, 60, 64), 2, "office", 2))
    if not only or "tile" in only: save(out, "tile", *wall(src, "tile", "rectangular_facade_tiles", 4, (1.0, 0.97, 0.9), 1.15, 0.5, 0.6, (66, 60, 54), 1, "home", 3))
    if not only or "glass" in only: save(out, "glass", *curtain())
    if not only or "mirror" in only: save(out, "mirror", *coated())
