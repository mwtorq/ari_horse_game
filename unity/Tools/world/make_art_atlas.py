"""Paintings and a globe map for the city landmarks (B1452): Assets/World/Art/Textures/Town/town_art_diff.png.

The user's device photo (Dec 25, 2026, City Museum) showed the gallery paintings as flat color blocks and the
globe as a blue ball with green boxes. B1652: the drawn portraits and
lollipop trees still looked like cartoons, so the paintings are now painted from scenes of the game itself. The
twelve pictures in art_sources/ are crops of the build's own stills (our horses, fields, coast and townspeople;
no outside artwork). Each is painted over: flat strokes that follow the forms (a Kuwahara filter), brush ridges lit
from the upper left, a dark studio backdrop behind the portraits, canvas weave and a warm varnish.

Atlas 2048 x 2048: rows 0-2 hold twelve 512 px paintings (tile = row * 4 + col; see TILES in build_landmarks.py),
row 3 holds the globe map at x 0-1023 (equirectangular, with 64 px of wrap after it) and plain dark canvas after.

Run: python3 -I unity/Tools/world/make_art_atlas.py   (needs numpy, scipy and pillow; deterministic)
"""
import os
import numpy as np
from scipy import ndimage as nd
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


def C(*rgb):
    return np.array(rgb, np.float32) / 255.0


def lerp(a, b, t):
    t = np.asarray(t, np.float32)[..., None] if np.ndim(t) else t
    return a * (1 - t) + b * t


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


def paint(img, seed, r=4, ridge_k=0.16):
    """Oil paint over a picture: each pixel takes the calmest neighboring patch (flat dabs with firm edges), then
    bristle ridges run along the forms and catch the light."""
    lum = img @ np.float32([0.3, 0.59, 0.11])
    best, out = np.full(lum.shape, 1e9, np.float32), img.copy()
    n = 2 * r + 1
    mean = [nd.uniform_filter(img[..., c], n) for c in range(3)]
    var = np.maximum(nd.uniform_filter(lum * lum, n) - nd.uniform_filter(lum, n) ** 2, 0)
    for dy, dx in ((-r, -r), (-r, r), (r, -r), (r, r), (0, 0)):              # four patches with the pixel in a corner, one around it
        v = nd.shift(var, (dy, dx), order=0, mode="nearest") + (1e-4 if (dy, dx) == (0, 0) else 0)
        m = v < best
        best = np.where(m, v, best)
        for c in range(3):
            out[..., c] = np.where(m, nd.shift(mean[c], (dy, dx), order=0, mode="nearest"), out[..., c])
    # the direction of the forms, smoothed; bristle noise is dragged along it
    l = nd.gaussian_filter(lum, 1.5)
    gy, gx = np.gradient(l)
    a, b, c = (nd.gaussian_filter(q, 7) for q in (gx * gx, gy * gy, gx * gy))
    th = 0.5 * np.arctan2(2 * c, a - b) + np.pi / 2
    vx, vy = np.cos(th), np.sin(th)
    rng = np.random.default_rng(seed)
    noise = nd.gaussian_filter(rng.random(lum.shape).astype(np.float32), 0.7)
    yy, xx = np.mgrid[0:lum.shape[0], 0:lum.shape[1]].astype(np.float32)
    acc = np.zeros_like(noise)
    for t in range(-10, 11, 2):
        acc += nd.map_coordinates(noise, [yy + vy * t, xx + vx * t], order=1, mode="reflect")
    acc = (acc - acc.mean()) / acc.std()
    lit = nd.sobel(acc, 0) + nd.sobel(acc, 1)
    return np.clip(out * (1 + ridge_k * 0.35 * np.clip(lit / lit.std(), -2.5, 2.5)[..., None]), 0, 1)


def source(name):
    im = Image.open(os.path.join(HERE, "art_sources", name + ".jpg")).convert("RGB").resize((T, T), Image.LANCZOS)
    return np.asarray(im, np.float32) / 255.0


def scene(name, seed):
    """An outdoor painting: the greens calmed to earth colors, a warm sky and a gentle fall of light."""
    img = source(name)
    yy, xx = grid()
    lum = (img @ np.float32([0.3, 0.59, 0.11]))[..., None]
    green = np.clip((img[..., 1:2] - np.maximum(img[..., 0:1], img[..., 2:3])) * 5, 0, 1)
    img = img * (1 - 0.42 * green) + lum * np.float32([0.98, 0.94, 0.62]) * 0.42 * green
    blue = np.clip((img[..., 2:3] - img[..., 0:1]) * 3, 0, 1)
    img = img * (1 - 0.45 * blue) + lum * np.float32([0.96, 0.99, 1.02]) * 0.45 * blue
    img = lerp(img, C(250, 214, 158), 0.30 * np.clip(1 - yy * 1.7, 0, 1) * np.clip(lum[..., 0] * 1.3 - 0.35, 0, 1))
    img = np.clip(img, 0, 1)
    shade = nd.gaussian_filter(img @ np.float32([0.3, 0.59, 0.11]), 14)[..., None]
    img = img * (1 + 0.9 * np.clip(0.32 - shade, 0, 1) / 0.32)                 # open up deep shade, as a painter would
    img = np.clip(img, 0, 1) ** 1.08 * 0.95
    return finish(paint(img, seed, r=2), seed)


def portrait(name, seed):
    """A sitter against a dark studio backdrop, lit from the upper left."""
    img = source(name)
    yy, xx = grid()
    edge = np.median(source("06_scholar")[:, :10], axis=1)                  # the studio wall and floor, where no shoulder covers them
    d = np.abs(img - edge[:, None, :]).max(axis=2)
    sat = np.abs(img - np.median(edge[:150], axis=0)).max(axis=2)
    mask = nd.binary_opening((d > 0.085) & (sat > 0.07), iterations=2)
    lab, n = nd.label(mask)
    if n > 1:
        mask = lab == 1 + np.argmax(nd.sum(mask, lab, range(1, n + 1)))
    pad = np.pad(mask, ((0, 1), (0, 0)), constant_values=True)
    mask = nd.binary_fill_holes(nd.binary_closing(pad, iterations=3, border_value=0) | pad)[:-1]
    soft_m = nd.gaussian_filter(mask.astype(np.float32), 1.6)
    soft_m = np.clip(soft_m * 2 - 1, 0, 1)
    glow = np.exp(-(((xx - 0.42) / 0.42) ** 2 + ((yy - 0.42) / 0.45) ** 2))
    back = lerp(C(24, 18, 13), C(112, 84, 54), glow * 0.75) * (0.8 + 0.4 * fbm(T, T, seed + 3, oct=4, base=5))[..., None]
    light = np.clip(1.16 - 0.55 * np.clip((xx - 0.40) * 1.7, 0, 1) - 0.65 * np.clip(yy - 0.62, 0, 1) * 1.5, 0.3, 1.2)
    fig = np.clip(img, 0, 1) ** 1.12 * light[..., None] * np.float32([1.04, 0.97, 0.86])
    return finish(paint(lerp(back, fig, soft_m), seed, r=2, ridge_k=0.12), seed, warm=1.2)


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


TILES = [("land", "00_gray_horse"), ("land", "01_paint_rider"), ("land", "02_autumn"), ("land", "03_wild_herd"),
         ("land", "04_chestnut"), ("port", "05_dean"), ("port", "06_scholar"), ("port", "07_founder"),
         ("land", "08_coast"), ("land", "09_mountain"), ("land", "10_cabin"), ("land", "11_halter")]


def main():
    atlas = np.zeros((2048, 2048, 3), np.float32)
    atlas[:] = C(40, 33, 26)
    fns = {"land": scene, "port": portrait}
    for i, (k, name) in enumerate(TILES):
        r, c = divmod(i, 4)
        atlas[r * T:(r + 1) * T, c * T:(c + 1) * T] = fns[k](name, 11 + i)
    g = np.roll(globe_map(), 665, axis=1)                                  # a continent toward the visitor
    atlas[1536:2048, 0:1024] = g
    atlas[1536:2048, 1024:1088] = g[:, :64]
    Image.fromarray((atlas * 255 + 0.5).astype(np.uint8)).save(OUT)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
