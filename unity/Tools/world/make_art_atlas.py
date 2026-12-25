"""Paintings and a globe map for the city landmarks (B1452): Assets/World/Art/Textures/Town/town_art_diff.png.

The user's device photo (Dec 25, 2026, City Museum) showed the gallery paintings as flat color blocks and the
globe as a blue ball with green boxes. This draws real-looking oil paintings instead, procedurally (nothing is
copied from any artwork): landscapes, portraits, seascapes and still lifes, with soft light, atmospheric depth,
brush texture, canvas weave and a warm varnish; plus an antique globe map with continents and a graticule.

Atlas 2048 x 2048: rows 0-2 hold twelve 512 px paintings (tile = row * 4 + col; see TILES in build_landmarks.py),
row 3 holds the globe map at x 0-1023 (equirectangular, with 64 px of wrap after it) and plain dark canvas after.

Run: python3 -I unity/Tools/world/make_art_atlas.py   (needs numpy and pillow; deterministic)
"""
import os
import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town", "town_art_diff.png"))
T = 512


def fbm(h, w, seed, oct=5, base=4, aniso=1.0):
    """Smooth value noise, 0..1, with octaves; aniso > 1 stretches it along x (brush strokes)."""
    rng = np.random.default_rng(seed)
    out = np.zeros((h, w), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(oct):
        gy, gx = base * 2 ** o + 1, int(base * 2 ** o / aniso) + 2
        g = rng.random((gy + 1, gx + 1)).astype(np.float32)
        ys = np.linspace(0, gy - 1, h, dtype=np.float32)
        xs = np.linspace(0, gx - 1, w, dtype=np.float32)
        y0, x0 = ys.astype(int), xs.astype(int)
        fy, fx = ys - y0, xs - x0
        fy, fx = fy * fy * (3 - 2 * fy), fx * fx * (3 - 2 * fx)
        a = g[y0][:, x0] * (1 - fx) + g[y0][:, x0 + 1] * fx
        b = g[y0 + 1][:, x0] * (1 - fx) + g[y0 + 1][:, x0 + 1] * fx
        out += amp * (a * (1 - fy[:, None]) + b * fy[:, None])
        tot += amp
        amp *= 0.5
    return out / tot


def ridge(w, seed, base=6, oct=4):
    return fbm(2, w, seed, oct=oct, base=base)[0]


def C(*rgb):
    return np.array(rgb, np.float32) / 255.0


def lerp(a, b, t):
    t = np.asarray(t, np.float32)[..., None] if np.ndim(t) else t
    return a * (1 - t) + b * t


def soft(x, edge=0.01):
    return np.clip(0.5 + x / (2 * edge), 0, 1)


def grid():
    yy, xx = np.mgrid[0:T, 0:T].astype(np.float32) / T
    return yy, xx


def finish(img, seed, warm=1.0):
    """Brush texture, canvas weave, varnish and a slight vignette."""
    yy, xx = grid()
    st = fbm(T, T, seed + 7, oct=4, base=24, aniso=3.0) - 0.5
    st2 = fbm(T, T, seed + 8, oct=3, base=48, aniso=0.4) - 0.5
    img = img * (1 + 0.10 * st[..., None] + 0.05 * st2[..., None])
    weave = (np.sin(xx * T * 1.6) * np.sin(yy * T * 1.6)) * 0.015
    img = img * (1 + weave[..., None])
    img = img * np.array([1.0, 0.97, 0.88 - 0.04 * warm], np.float32)        # aged varnish
    v = ((xx - 0.5) ** 2 + (yy - 0.5) ** 2)
    img = img * (1 - 0.35 * v)[..., None]
    return np.clip(img, 0, 1)


def landscape(seed):
    rng = np.random.default_rng(seed)
    yy, xx = grid()
    hz = 0.52 + rng.uniform(-0.06, 0.06)
    dusk = rng.random() < 0.35
    top = C(70, 105, 160) if not dusk else C(80, 90, 140)
    low = C(232, 220, 190) if not dusk else C(240, 180, 120)
    img = lerp(top, low, np.clip(yy / hz, 0, 1) ** 1.6)
    cl = fbm(T, T, seed, oct=5, base=3, aniso=2.2)
    cm = soft(cl - 0.55 + 0.25 * (yy / hz), 0.08) * (yy < hz)
    lit = np.clip(1.05 - 0.25 * (cl - 0.5), 0.8, 1.1)
    ccol = lerp(C(250, 245, 232) if not dusk else C(250, 205, 160), C(150, 150, 165), np.clip(cl - 0.5, 0, 1) * 2)
    img = lerp(img, ccol * lit[..., None], cm * 0.85)
    xs = np.arange(T) / T
    layers = [(hz - 0.10, 0.10, C(120, 135, 160), 0.6), (hz - 0.02, 0.08, C(95, 115, 110), 0.3),
              (hz + 0.06, 0.07, C(80, 105, 60), 0.12), (hz + 0.16, 0.06, C(105, 120, 55), 0.0)]
    for k, (h0, amp, col, haze) in enumerate(layers):
        r = h0 + amp * (ridge(T, seed + 11 + k, base=4 + 2 * k) - 0.5) * 2
        mask = soft(yy - r[None, :], 0.004)
        shade = 0.85 + 0.3 * fbm(T, T, seed + 21 + k, oct=4, base=8)[..., None]
        c = lerp(col, low, haze) * shade
        img = lerp(img, c, mask)
    # a river or path winding to the horizon
    if rng.random() < 0.6:
        cx = 0.5 + 0.25 * np.sin((yy - hz) * 9 + seed)
        wdt = np.clip((yy - hz - 0.06) * 0.35, 0, 0.12)
        m = soft(wdt - np.abs(xx - cx), 0.006) * (yy > hz + 0.06)
        img = lerp(img, lerp(low, top, 0.35) * 1.05, m * 0.9)
    # trees: dark rounded crowns with a lit side and trunks
    for q in range(rng.integers(3, 8)):
        tx, ty = rng.uniform(0.05, 0.95), rng.uniform(hz + 0.08, 0.9)
        s = 0.04 + 0.12 * (ty - hz)
        n = fbm(T, T, seed + 40 + q, oct=4, base=10)
        d = np.sqrt(((xx - tx) / s) ** 2 + ((yy - (ty - s * 1.3)) / (s * 1.3)) ** 2)
        crown = soft(1.0 - d + 0.35 * (n - 0.5), 0.05)
        light = np.clip(0.6 + 0.8 * ((tx - xx) / s * 0.3 + (ty - s * 1.3 - yy) / s * 0.3), 0.4, 1.2)
        img = lerp(img, C(45, 65, 35) * light[..., None], crown)
        trunk = soft(s * 0.12 - np.abs(xx - tx), 0.002) * (yy > ty - s * 0.6) * (yy < ty)
        img = lerp(img, C(55, 42, 30), trunk)
    return finish(img, seed)


def seascape(seed):
    rng = np.random.default_rng(seed)
    yy, xx = grid()
    hz = 0.5 + rng.uniform(-0.04, 0.05)
    img = lerp(C(95, 125, 165), C(225, 215, 195), np.clip(yy / hz, 0, 1) ** 1.4)
    cl = fbm(T, T, seed, oct=5, base=3, aniso=2.5)
    img = lerp(img, C(245, 240, 228), soft(cl - 0.56, 0.1) * (yy < hz) * 0.8)
    sea = lerp(C(110, 135, 140), C(35, 60, 75), np.clip((yy - hz) / (1 - hz), 0, 1))
    wav = fbm(T, T, seed + 3, oct=5, base=10, aniso=6.0)
    sea = sea * (0.85 + 0.35 * wav[..., None])
    crest = soft(wav - 0.72, 0.03) * (yy > hz)
    sea = lerp(sea, C(230, 230, 222), crest * 0.7)
    img = np.where((yy > hz)[..., None], sea, img)
    # a headland on one side
    side = 1 if rng.random() < 0.5 else -1
    r = hz - 0.12 * np.clip((xx - 0.5) * side * 2.2 - 0.2, 0, 1) - 0.03 * (ridge(T, seed + 5)[None, :] - 0.5)
    land = soft(yy - r, 0.004) * (yy < hz + 0.004) * (((xx - 0.5) * side) > 0.05)
    img = lerp(img, C(95, 100, 85) * (0.8 + 0.4 * fbm(T, T, seed + 6, base=12))[..., None], land)
    # a sailing ship
    sx, sy, s = rng.uniform(0.25, 0.7), hz + rng.uniform(0.03, 0.08), rng.uniform(0.06, 0.1)
    hull = soft(s * 0.9 - np.abs(xx - sx), 0.003) * soft(s * 0.12 - np.abs(yy - sy), 0.003)
    img = lerp(img, C(50, 38, 30), hull)
    for k, (ox, hh) in enumerate(((-0.35, 1.6), (0.25, 2.0))):
        mx = sx + ox * s
        tri = (yy < sy - s * 0.12) & (yy > sy - s * hh) & (np.abs(xx - mx - s * 0.05) < (sy - yy) / (s * hh) * s * 0.0 + s * 0.42 * (1 - (sy - s * 0.12 - yy) / (s * hh)))
        img = lerp(img, C(238, 230, 210) * 0.95, tri.astype(np.float32) * 0.95)
        mast = soft(0.0016 - np.abs(xx - mx), 0.001) * (yy < sy) * (yy > sy - s * hh * 1.05)
        img = lerp(img, C(50, 38, 30), mast)
    return finish(img, seed)


def portrait(seed):
    rng = np.random.default_rng(seed)
    yy, xx = grid()
    bg = lerp(C(70, 55, 40), C(25, 20, 16), np.clip(np.sqrt((xx - 0.4) ** 2 + (yy - 0.35) ** 2) * 1.6, 0, 1))
    img = bg * (0.9 + 0.2 * fbm(T, T, seed, base=5))[..., None]
    coat = [C(30, 30, 35), C(70, 25, 25), C(30, 45, 60), C(55, 45, 30)][seed % 4]
    sh = soft(0.42 - np.sqrt(((xx - 0.5) / 1.0) ** 2 + ((yy - 1.05) / 0.62) ** 2) * 0.42 / 0.42 * 1.0 + 0.0, 0.01)
    shoulders = soft(1.0 - np.sqrt(((xx - 0.5) / 0.46) ** 2 + ((yy - 1.02) / 0.42) ** 2), 0.02)
    lit = np.clip(1.1 - (xx - 0.3) * 0.8, 0.5, 1.2)
    img = lerp(img, coat * lit[..., None] * (0.85 + 0.3 * fbm(T, T, seed + 2, base=14, aniso=0.5))[..., None], shoulders)
    collar = soft(1.0 - np.sqrt(((xx - 0.5) / 0.12) ** 2 + ((yy - 0.66) / 0.05) ** 2), 0.05)
    img = lerp(img, C(225, 218, 200) * lit[..., None], collar * (seed % 3 != 2))
    neck = soft(0.055 - np.abs(xx - 0.5), 0.01) * (yy > 0.5) * (yy < 0.66)
    skin = [C(225, 185, 150), C(205, 160, 125), C(180, 130, 95), C(150, 105, 75)][(seed // 2) % 4]
    img = lerp(img, skin * 0.75, neck)
    fx, fy, fw, fh = 0.5, 0.40, 0.13, 0.17
    nx, ny = (xx - fx) / fw, (yy - fy) / fh
    d2 = nx * nx + ny * ny
    face = soft(1 - d2, 0.06)
    nz = np.sqrt(np.clip(1 - d2, 0, 1))
    light = np.clip(0.35 + 0.75 * (-nx * 0.55 - ny * 0.35 + nz * 0.75), 0.25, 1.15)
    fc = skin * light[..., None]
    for ex in (-0.38, 0.38):                                                 # eye sockets, eyes, brows
        e = np.exp(-(((nx - ex) / 0.16) ** 2 + ((ny + 0.12) / 0.07) ** 2))
        fc = fc * (1 - 0.35 * e[..., None])
        pe = np.exp(-(((nx - ex) / 0.06) ** 2 + ((ny + 0.12) / 0.04) ** 2))
        fc = lerp(fc, C(40, 30, 25), pe * 0.8)
        br = np.exp(-(((nx - ex) / 0.2) ** 2 + ((ny + 0.32) / 0.04) ** 2))
        fc = lerp(fc, C(60, 45, 35), br * 0.5)
    nose = np.exp(-(((nx + 0.07) / 0.06) ** 2 + ((ny - 0.18) / 0.16) ** 2))
    fc = fc * (1 - 0.25 * nose[..., None])
    mouth = np.exp(-((nx / 0.25) ** 2 + ((ny - 0.5) / 0.035) ** 2))
    fc = lerp(fc, C(140, 70, 60) * light[..., None], mouth * 0.6)
    img = lerp(img, fc, face)
    hair = [C(40, 28, 20), C(90, 60, 35), C(150, 140, 130), C(20, 18, 16)][(seed // 3) % 4]
    hn = fbm(T, T, seed + 9, oct=4, base=16, aniso=0.3)
    hm = soft(1 - np.sqrt((nx / 1.12) ** 2 + ((ny + 0.18) / 0.95) ** 2) + 0.15 * (hn - 0.5), 0.05)
    hm = hm * np.clip(1 - face * soft(ny + 0.42, 0.05), 0, 1)
    img = lerp(img, hair * (0.8 + 0.5 * hn)[..., None] * light.clip(0.6, 1.1)[..., None], hm)
    return finish(img, seed, warm=1.5)


def still_life(seed):
    rng = np.random.default_rng(seed)
    yy, xx = grid()
    img = lerp(C(60, 50, 38), C(20, 17, 14), np.clip(np.sqrt((xx - 0.3) ** 2 + (yy - 0.3) ** 2) * 1.4, 0, 1))
    tab = 0.66
    tcol = C(95, 60, 35) * (0.8 + 0.4 * fbm(T, T, seed, base=6, aniso=5))[..., None]
    img = np.where((yy > tab)[..., None], tcol * np.clip(1.2 - (yy - tab), 0.6, 1.2)[..., None], img)
    cloth = soft(0.25 - np.abs(xx - 0.35 - 0.1 * (yy - tab)), 0.02) * (yy > tab - 0.02)
    folds = 0.9 + 0.12 * np.sin(xx * 40 + fbm(T, T, seed + 1, base=6) * 6)
    img = lerp(img, C(225, 220, 205) * folds[..., None], cloth)
    # a vase: lathe profile, lit from the left
    vx, vb, vh = 0.62, tab + 0.02, 0.42
    t = np.clip((vb - yy) / vh, 0, 1)
    prof = 0.06 + 0.07 * np.clip(np.sin(t * np.pi * 1.1), 0, 1) ** 1.5 - 0.03 * t
    inside = (np.abs(xx - vx) < prof) & (yy < vb) & (yy > vb - vh)
    nxx = np.clip((xx - vx) / np.maximum(prof, 1e-3), -1, 1)
    vl = np.clip(0.3 + 0.9 * (-nxx * 0.6 + np.sqrt(1 - nxx ** 2) * 0.8), 0.2, 1.3)
    vcol = [C(60, 90, 120), C(150, 80, 40), C(200, 190, 170)][seed % 3]
    img = np.where(inside[..., None], vcol * vl[..., None], img)
    spec = np.exp(-(((nxx + 0.45) / 0.12) ** 2)) * inside
    img = lerp(img, C(255, 250, 240), spec * 0.6)
    for q in range(rng.integers(4, 7)):                                     # fruit
        fx_, r = rng.uniform(0.2, 0.5), rng.uniform(0.035, 0.06)
        fy_ = tab + rng.uniform(0.01, 0.12) - r * 0.6
        dx, dy = (xx - fx_) / r, (yy - fy_) / r
        d2 = dx * dx + dy * dy
        m = soft(1 - d2, 0.08)
        nz = np.sqrt(np.clip(1 - d2, 0, 1))
        l = np.clip(0.25 + 0.9 * (-dx * 0.5 - dy * 0.5 + nz * 0.7), 0.15, 1.3)
        col = [C(170, 40, 30), C(220, 140, 40), C(130, 150, 50), C(90, 40, 80)][int(rng.integers(0, 4))]
        img = lerp(img, col * l[..., None], m)
        img = lerp(img, C(255, 245, 230), np.exp(-(((dx + 0.35) / 0.18) ** 2 + ((dy + 0.4) / 0.18) ** 2)) * m * 0.5)
    return finish(img, seed, warm=1.3)


def globe_map(w=1024, h=512, seed=1398):
    lat = (0.5 - (np.arange(h) + 0.5) / h)[:, None] * np.pi
    lon = ((np.arange(w) + 0.5) / w)[None, :] * 2 * np.pi
    x, y, z = np.cos(lat) * np.cos(lon), np.cos(lat) * np.sin(lon), np.sin(lat) * np.ones_like(lon)
    rng = np.random.default_rng(seed)
    n = np.zeros((h, w), np.float32)
    for k in range(5):                                                       # noise on the sphere: no seam
        f = 1.6 * 2 ** k
        ph = rng.uniform(0, 6.3, 3)
        n += (np.sin(x * f + ph[0]) * np.sin(y * f * 1.3 + ph[1]) * np.sin(z * f * 0.9 + ph[2])
              + np.sin((x + y) * f * 0.7 + ph[1]) * 0.5) / 2 ** k
    land = n > 0.55
    ocean = lerp(C(140, 175, 185), C(100, 140, 160), np.clip(np.abs(lat) / 1.2, 0, 1))
    lc = lerp(C(185, 170, 115), C(120, 135, 80), np.clip((n - 0.55) * 2.5, 0, 1))
    img = np.where(land[..., None], lc, ocean)
    coast = (n > 0.50) & (n < 0.55)
    img = np.where(coast[..., None], img * 0.82, img)
    ice = np.abs(lat) > 1.32
    img = np.where(ice[..., None], C(235, 232, 220), img)
    gl = (np.abs(((lon / (np.pi / 6)) + 0.5) % 1 - 0.5) < 0.012) | (np.abs(((lat / (np.pi / 12)) + 0.5) % 1 - 0.5) < 0.016)
    img = np.where(gl[..., None], img * 0.72, img)
    img = img * np.array([1.0, 0.95, 0.80], np.float32)                     # aged paper and varnish
    return np.clip(img, 0, 1)


TILES = [("land", 3), ("land", 17), ("land", 29), ("land", 41), ("land", 53),
         ("port", 2), ("port", 5), ("port", 11),
         ("sea", 7), ("sea", 19),
         ("still", 4), ("still", 9)]


def main():
    atlas = np.zeros((2048, 2048, 3), np.float32)
    atlas[:] = C(40, 33, 26)
    fns = {"land": landscape, "sea": seascape, "port": portrait, "still": still_life}
    for i, (k, s) in enumerate(TILES):
        r, c = divmod(i, 4)
        atlas[r * T:(r + 1) * T, c * T:(c + 1) * T] = fns[k](s)
    g = np.roll(globe_map(), 665, axis=1)                                  # a continent toward the visitor
    atlas[1536:2048, 0:1024] = g
    atlas[1536:2048, 1024:1088] = g[:, :64]
    Image.fromarray((atlas * 255 + 0.5).astype(np.uint8)).save(OUT)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
