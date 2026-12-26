"""Painted textures of the Aquarium (B1681), all original: Assets/World/Art/Textures/Town/
  town_fish_diff.jpg   skins of eight reef fish, a shark and an eagle ray, in the cells and outlines of fish_shapes.py
  town_tank_diff.jpg   the water at the back of a lit tank: bright under the lamps, deep blue below, light shafts, far reef
  town_polar_diff.jpg  the painted ice shore behind the penguins
  town_caustic_diff.jpg  the bright rippling surface seen from under water (tiles)
  town_fishcards_diff.jpg  the printed name cards beside the tanks
  town_coral_diff.jpg, town_coral_nor.jpg  the small polyps of coral, white, tinted by each coral material (tiles)
  town_reefsand_diff.jpg  pale coral sand with ripples and shell grit (tiles)

Run: python3 -I unity/Tools/world/make_aquarium.py   (needs numpy, scipy and pillow; deterministic)
"""
import os
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy.ndimage import gaussian_filter, map_coordinates

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from fish_shapes import CELL_COLS, CELL_ROWS, FISH, RAY_BELLY, RAY_TOP, body_at  # noqa: E402

OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town"))
FONT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "Fonts", "Resources", "GameFont", "Signika-Bold.ttf"))      # SIL OFL
rng = np.random.default_rng(1681)
N = 512


def rgb(*c):
    return np.array(c, float) / 255.0


def soft(x, a, b):
    """0 below a, 1 above b, smooth between."""
    f = np.clip((x - a) / (b - a), 0, 1)
    return f * f * (3 - 2 * f)


def band(x, a, b, w=0.012):
    return soft(x, a - w, a + w) * (1 - soft(x, b - w, b + w))


def mix(a, b, f):
    return a + (b - a) * f[..., None]


def tile_noise(n, cells, seed):
    r = np.random.default_rng(seed)
    g = r.random((cells, cells))
    y, x = np.mgrid[0:n, 0:n] * cells / n
    return map_coordinates(g, [y, x], order=3, mode="grid-wrap")


def worley(n, cells, seed, second=True):
    """Tiling distance pattern: second minus first nearest point (cell walls), or the nearest distance."""
    r = np.random.default_rng(seed)
    p = (np.stack(np.meshgrid(np.arange(cells), np.arange(cells), indexing="ij"), -1).reshape(-1, 2) + r.random((cells * cells, 2))) / cells
    y, x = (np.mgrid[0:n, 0:n] + 0.5) / n
    a = np.full((n, n), 9.0)
    b = a.copy()
    for py, px in p:
        dy, dx = np.abs(y - py), np.abs(x - px)
        d = np.hypot(np.minimum(dy, 1 - dy), np.minimum(dx, 1 - dx)) * cells
        b = np.minimum(b, np.maximum(d, a))
        a = np.minimum(a, d)
    return b - a if second else a


yy, xx = np.mgrid[0:N, 0:N]
T = xx / (N - 1)                                                              # nose at the left
Hh = 0.5 - yy / (N - 1)                                                        # height, up is positive
WOB = (tile_noise(N, 9, 3) - 0.5) * 0.02                                       # so no band is ruler straight


def outline(sp):
    r = np.array([body_at(sp, t) for t in T[0]])
    return np.broadcast_to(r[:, 0], (N, N)), np.broadcast_to(r[:, 1], (N, N))


def finish(img, sp, scales=0.1, belly=0.25, back=0.3, fin_rays=0.22):
    top, bot = outline(sp)
    f = np.clip((Hh - bot) / np.maximum(top - bot, 1e-3), 0, 1)                    # 0 belly, 1 back
    on_fin = np.maximum(soft(Hh - top, 0.0, 0.012), soft(bot - Hh, 0.0, 0.012))
    on_fin = np.maximum(on_fin, soft(T, sp["tail"][0] + 0.02, sp["tail"][0] + 0.05))
    s = 0.02                                                                    # rows of overlapping scales
    row = np.floor(Hh / (s * 0.8))
    u = np.mod(T / s + 0.5 * (row % 2), 1) - 0.5
    v = np.mod(Hh / (s * 0.8), 1) - 0.5
    sc = np.clip(1 - np.hypot(u + 0.35, v) * 1.15, 0, 1)
    img = img * (1 + scales * (sc - 0.45) * (1 - on_fin))[..., None]
    img = img * (1 - back * soft(f, 0.72, 1.0) * (1 - on_fin))[..., None]
    img = mix(img, np.clip(img * 0.6 + 0.42, 0, 1), belly * (1 - soft(f, 0.0, 0.3)) * (1 - on_fin))
    lean = (T - 0.5) + 0.35 * np.abs(Hh)
    rays = np.where(T > sp["tail"][0], np.sin(np.arctan2(Hh, T - sp["tail"][0] + 0.12) * 70), np.sin(lean * 260))
    img = img * (1 - fin_rays * on_fin * (0.5 + 0.5 * rays))[..., None]
    ex, ey, er = sp["eye"]
    g = np.hypot(T - ex - 0.105, (Hh - ey + 0.03) * 0.42) - 0.07                      # the gill cover's curved edge
    img = img * (1 - 0.3 * np.exp(-(g / 0.006) ** 2) * (T > ex + 0.12) * (np.abs(Hh - ey + 0.03) < 0.11) * (1 - on_fin))[..., None]
    m = np.exp(-((Hh + 0.012 + 0.25 * T) / 0.004) ** 2) * (T < 0.045)                   # mouth
    img = img * (1 - 0.6 * m)[..., None]
    d = np.hypot(T - ex, Hh - ey)
    img = mix(img, rgb(214, 190, 120), 1 - soft(d, er * 0.95, er * 1.1))                 # eye: a gold ring, a black pupil, a glint
    img = mix(img, rgb(12, 12, 16), 1 - soft(d, er * 0.62, er * 0.75))
    img = mix(img, rgb(255, 255, 255), 1 - soft(np.hypot(T - ex + er * 0.25, Hh - ey - er * 0.3), er * 0.12, er * 0.24))
    return np.clip(img, 0, 1)


def flat(c):
    return np.broadcast_to(c, (N, N, 3)).copy()


def clown(sp):
    img = mix(flat(rgb(238, 104, 22)), rgb(250, 150, 40), 1 - soft(Hh, -0.14, 0.02))
    t = T + WOB
    for a, b, bow in ((0.2, 0.265, 0.03), (0.435, 0.51, -0.05), (0.715, 0.765, 0.0)):
        tt = t + bow * np.exp(-(Hh / 0.08) ** 2)
        img = mix(img, rgb(16, 14, 16), band(tt, a - 0.014, b + 0.014, 0.005))
        img = mix(img, rgb(246, 246, 242), band(tt, a, b, 0.004))
    top, bot = outline(sp)
    edge = np.maximum(soft(Hh - top, 0.045, 0.055), soft(bot - Hh, 0.05, 0.06))
    edge = np.maximum(edge, soft(np.hypot(T - 0.8, Hh * 0.95), 0.175, 0.185) * (T > 0.8))
    return finish(mix(img, rgb(18, 16, 18), edge), sp)


def bluetang(sp):
    img = mix(flat(rgb(24, 66, 196)), rgb(48, 120, 226), 1 - soft(Hh, -0.2, 0.05))
    mark = np.exp(-(((T - 0.52) / 0.3) ** 4)) * band(Hh + 0.35 * (T - 0.45) ** 2, 0.03, 0.15, 0.012)
    hole = 1 - soft(np.hypot((T - 0.4) / 0.12, (Hh - 0.06) / 0.05), 0.8, 1.05)
    img = mix(img, rgb(12, 14, 34), np.clip(mark * (1 - hole), 0, 1))
    img = mix(img, rgb(12, 14, 34), band(T, 0.68, 0.8, 0.02) * (np.abs(Hh) < 0.07))
    img = mix(img, rgb(252, 208, 24), soft(T - 0.8, 0.0, 0.015) * (1 - soft(np.abs(Hh) - 0.55 * (T - 0.77), 0.055, 0.07)))
    return finish(img, sp)


def yellowtang(sp):
    img = mix(flat(rgb(250, 206, 18)), rgb(255, 228, 74), 1 - soft(Hh, -0.2, 0.05))
    img = mix(img, rgb(255, 252, 232), band(T, 0.73, 0.79, 0.006) * band(Hh, -0.01, 0.01, 0.004))
    return finish(img, sp, belly=0.1, back=0.18)


def butterfly(sp):
    img = mix(flat(rgb(248, 246, 236)), rgb(252, 204, 34), soft(T + 0.35 * Hh, 0.52, 0.66))
    for k in range(6):                                                         # fine dark chevrons down the flank
        d = T - 0.3 - k * 0.055 - 0.28 * np.abs(Hh - 0.02)
        img = mix(img, rgb(96, 92, 112), 0.75 * np.exp(-(d / 0.006) ** 2) * (np.abs(Hh) < 0.2))
    img = mix(img, rgb(18, 16, 20), band(T - 0.12 * Hh, 0.155, 0.205, 0.007))
    img = mix(img, rgb(18, 16, 20), band(T, 0.755, 0.78, 0.006))
    img = mix(img, rgb(26, 22, 26), 1 - soft(np.hypot(T - 0.64, Hh - 0.2), 0.035, 0.045))
    return finish(img, sp, belly=0.1, back=0.12)


def idol(sp):
    img = mix(flat(rgb(248, 244, 226)), rgb(250, 214, 60), soft(T + 0.2 * Hh, 0.44, 0.56) * 0.85)
    t = T + 0.12 * np.abs(Hh)
    img = mix(img, rgb(14, 13, 16), band(t, 0.17, 0.305, 0.006))
    img = mix(img, rgb(14, 13, 16), band(t, 0.6, 0.75, 0.006))
    img = mix(img, rgb(14, 13, 16), soft(T, 0.835, 0.845) * (1 - soft(T, 0.95, 0.96)))
    img = mix(img, rgb(236, 128, 30), band(T, 0.045, 0.1, 0.008) * (Hh > -0.03))
    img = mix(img, rgb(250, 248, 240), soft(Hh, 0.27, 0.29))                      # the long white streamer
    return finish(img, sp, belly=0.0, back=0.0)


def jack(sp):
    img = mix(flat(rgb(196, 208, 214)), rgb(74, 110, 138), soft(Hh, 0.015, 0.075))
    img = mix(img, rgb(240, 200, 40), 0.9 * np.exp(-((Hh - 0.02) / 0.014) ** 2) * soft(T, 0.12, 0.2))
    img = mix(img, rgb(236, 196, 44), soft(T, 0.8, 0.83))
    img = img * (0.94 + 0.12 * tile_noise(N, 24, 8))[..., None]
    return finish(img, sp, scales=0.07, belly=0.5)


def parrot(sp):
    img = mix(flat(rgb(28, 164, 158)), rgb(66, 196, 132), 1 - soft(Hh, -0.12, 0.08))
    s = 0.032
    row = np.floor(Hh / (s * 0.85))
    u, v = np.mod(T / s + 0.5 * (row % 2), 1) - 0.5, np.mod(Hh / (s * 0.85), 1) - 0.5
    img = mix(img, rgb(232, 120, 150), 0.65 * soft(np.hypot(u + 0.3, v), 0.55, 0.72) * soft(T, 0.24, 0.3) * (1 - soft(T, 0.72, 0.8)))
    img = mix(img, rgb(232, 112, 140), 0.8 * np.exp(-((Hh + 0.02 - 0.3 * (T - 0.05)) / 0.012) ** 2) * (T < 0.22))
    img = mix(img, rgb(240, 214, 90), 0.7 * band(T, 0.0, 0.035, 0.006))
    top, bot = outline(sp)
    fin = np.maximum(band(Hh - top, 0.018, 0.034, 0.004), band(bot - Hh, 0.018, 0.034, 0.004))
    img = mix(img, rgb(232, 112, 140), 0.8 * fin)
    img = mix(img, rgb(240, 200, 70), 0.6 * band(T, 0.86, 0.89, 0.01))
    return finish(img, sp, scales=0.05)


def gramma(sp):
    img = mix(flat(rgb(126, 36, 172)), rgb(250, 196, 30), soft(T + WOB * 2 + 0.25 * Hh, 0.4, 0.54))
    return finish(mix(img, rgb(30, 14, 50), np.exp(-(np.hypot(T - 0.27, Hh - 0.17) / 0.02) ** 2)), sp)


def shark(sp):
    n = tile_noise(N, 40, 5) * 0.5 + tile_noise(N, 12, 6) * 0.5
    img = mix(flat(rgb(112, 118, 120)), rgb(84, 90, 94), soft(Hh, 0.02, 0.07))
    img = mix(img, rgb(222, 222, 214), 1 - soft(Hh + (n - 0.5) * 0.012, -0.034, -0.014))
    spots = worley(N, 26, 12, False)
    img = mix(img, rgb(76, 72, 66), 0.35 * (1 - soft(spots, 0.12, 0.3)) * (Hh > -0.015) * soft(T, 0.25, 0.4))
    img = img * (0.92 + 0.16 * n)[..., None]
    for k in range(5):                                                          # gill slits
        img = img * (1 - 0.6 * np.exp(-((T - 0.185 - k * 0.013 + 0.12 * Hh) / 0.0022) ** 2) * band(Hh, -0.03, 0.026, 0.006))[..., None]
    img = img * (1 - 0.75 * np.exp(-((Hh + 0.012 + 0.22 * T) / 0.0022) ** 2) * band(T, 0.04, 0.115, 0.004))[..., None]      # mouth
    ex, ey, er = sp["eye"]
    d = np.hypot(T - ex, Hh - ey)
    img = mix(img, rgb(210, 206, 170), 1 - soft(d, er, er * 1.15))
    return np.clip(mix(img, rgb(10, 10, 12), 1 - soft(d, er * 0.5, er * 0.62)), 0, 1)


def ray(belly):
    n = tile_noise(N, 16, 9)
    if belly:
        img = flat(rgb(236, 232, 222)) * (0.93 + 0.1 * n)[..., None]
        for k in range(5):
            for s in (-1, 1):
                img = img * (1 - 0.45 * np.exp(-((T - 0.27 - k * 0.022) / 0.004) ** 2) * band(s * Hh, 0.03, 0.07, 0.006))[..., None]
        return np.clip(mix(img, rgb(120, 112, 104), 0.7 * soft(np.abs(Hh), 0.4, 0.5)), 0, 1)
    img = flat(rgb(48, 60, 74)) * (0.86 + 0.25 * n)[..., None]
    spots = worley(N, 22, 31, False)
    img = mix(img, rgb(222, 224, 216), 0.9 * (1 - soft(spots, 0.2, 0.28)) * soft(T, 0.3, 0.42))
    for s in (-1, 1):
        img = mix(img, rgb(8, 8, 10), 1 - soft(np.hypot(T - 0.1, Hh - s * 0.062), 0.009, 0.013))
    return np.clip(img, 0, 1)


def atlas():
    im = np.zeros((CELL_ROWS * N, CELL_COLS * N, 3))

    def put(cell, a):
        c, r = cell
        im[r * N:(r + 1) * N, c * N:(c + 1) * N] = a
    for name, sp in FISH.items():
        put(sp["cell"], globals()[name](sp))
    put((1, 2), ray(False))
    put(RAY_TOP, ray(False))
    put(RAY_BELLY, ray(True))
    return im


def tank():
    h, w = 512, 1024
    y, x = np.mgrid[0:h, 0:w]
    u, d = x / w, y / h                                                         # d: depth from the surface
    top, mid, low = rgb(132, 212, 222), rgb(34, 132, 176), rgb(10, 52, 92)
    img = np.where((d < 0.45)[..., None], top + (mid - top) * soft(d, 0.0, 0.45)[..., None], mid + (low - mid) * soft(d, 0.45, 1.0)[..., None])
    slant = u + 0.12 * d                                                        # shafts of light that fade with depth
    s = sum(a * (0.5 + 0.5 * np.sin(2 * np.pi * (k * slant + p))) ** 3 for k, a, p in ((5, 0.35, 0.1), (9, 0.3, 0.6), (17, 0.2, 0.3), (31, 0.15, 0.8)))
    img += (0.32 * s * (1 - soft(d, 0.1, 0.85)))[..., None] * rgb(200, 245, 250)
    r = np.random.default_rng(7)
    for depth, col, amp, f in ((0.72, rgb(20, 84, 124), 0.12, 0.55), (0.83, rgb(12, 58, 92), 0.1, 0.8)):              # reefs far off in the haze
        k = 90
        g = gaussian_filter(r.random(k), 1.3, mode="wrap")
        g = (g - g.min()) / (g.max() - g.min())
        ridge = np.interp(u[0] * k, np.arange(k + 1), np.append(g, g[0]))
        line = depth - amp * ridge
        img = mix(img, col, f * soft(d - line[None, :], -0.012, 0.02))
    sp = np.zeros((h, w))
    sp[r.integers(0, h, 380), r.integers(0, w, 380)] = r.random(380)
    img += (gaussian_filter(sp, 0.9, mode="wrap") * 2.2)[..., None]
    return np.clip(img, 0, 1)


def polar():
    h, w = 512, 1024
    y, x = np.mgrid[0:h, 0:w]
    u, d = x / w, y / h
    c = sum(tile_noise(1024, k, 60 + k)[:h, :w] * g for k, g in ((4, 0.5), (9, 0.3), (21, 0.2)))
    img = mix(np.where(True, rgb(122, 170, 206), 0) + np.zeros((h, w, 3)), rgb(214, 228, 236), soft(d, 0.0, 0.55))
    img = mix(img, rgb(240, 244, 246), 0.75 * soft(c, 0.5, 0.68) * (1 - soft(d, 0.3, 0.55)))
    r = np.random.default_rng(71)
    for depth, amp, k, lit, shade in ((0.56, 0.2, 26, rgb(222, 234, 242), rgb(158, 192, 216)), (0.62, 0.1, 40, rgb(238, 244, 248), rgb(136, 178, 208))):
        g = r.random(k) ** 1.6                                                    # icebergs and far ranges: sharp facets, lit from the left
        q = u * k
        i = np.floor(q).astype(int) % k
        f = q - np.floor(q)
        ridge = g[i] + (g[(i + 1) % k] - g[i]) * f
        fine = 0.1 * (tile_noise(1024, 60, k)[0] - 0.5)
        line = depth - amp * (ridge + fine[None, :] * ridge)
        slope = (g[(i + 1) % k] - g[i])
        face = mix(np.broadcast_to(shade, (h, w, 3)), np.broadcast_to(lit, (h, w, 3)), np.clip(0.5 + 0.7 * slope + 0.5 * (c - 0.5), 0, 1))
        a = soft(d - line, -0.002, 0.004)[..., None]
        img = img + (face - img) * a
    sea = mix(np.broadcast_to(rgb(92, 142, 174), (h, w, 3)), np.broadcast_to(rgb(46, 102, 142), (h, w, 3)), soft(d, 0.62, 0.85))
    glint = 0.12 * np.sin(d * 420 + 9 * c) * soft(d, 0.62, 0.7)
    img = img + (sea + glint[..., None] - img) * soft(d, 0.618, 0.624)[..., None]
    return np.clip(img, 0, 1)


def caustic():
    n = 512
    wx, wy = (tile_noise(n, 5, 1) - 0.5) * 60, (tile_noise(n, 5, 2) - 0.5) * 60
    y, x = np.mgrid[0:n, 0:n]
    a = sum(map_coordinates(np.exp(-(worley(n, c, s) / 0.16) ** 2), [y + wy, x + wx], order=1, mode="grid-wrap") * g for c, s, g in ((6, 4, 0.75), (11, 5, 0.45)))
    a = gaussian_filter(a, 1.6, mode="wrap")
    img = mix(flat(rgb(64, 160, 192)), rgb(120, 206, 220), tile_noise(n, 4, 6))
    return np.clip(img + (0.55 * a)[..., None] * rgb(235, 255, 252), 0, 1)


def coral():
    n = 512
    d = worley(n, 26, 17, False)
    h = np.clip(1 - d * 1.35, 0, 1) - 0.75 * np.exp(-(d / 0.17) ** 2)               # each polyp: a small mound with a dimple
    h = gaussian_filter(h, 1.0, mode="wrap")
    c = np.clip(0.72 + 0.32 * h + 0.12 * (tile_noise(n, 7, 3) - 0.5), 0, 1)
    gy, gx = np.gradient(np.pad(h, 1, mode="wrap"))
    gy, gx = gy[1:-1, 1:-1] * 7, gx[1:-1, 1:-1] * 7
    nor = np.stack([-gx, gy, np.ones_like(gx)], -1)
    nor /= np.linalg.norm(nor, axis=-1, keepdims=True)
    return np.repeat(c[..., None], 3, -1), nor * 0.5 + 0.5


def sand():
    n = 512
    y = np.mgrid[0:n, 0:n][0] / n
    a = 0.5 + 0.5 * np.sin(2 * np.pi * (7 * y + 0.7 * (tile_noise(n, 4, 21) - 0.5) + 0.25 * (tile_noise(n, 9, 22) - 0.5)))
    g = rng.random((n, n))
    v = 0.86 + 0.1 * a + 0.1 * (gaussian_filter(g, 0.8, mode="wrap") - 0.5) * 2 + 0.08 * (tile_noise(n, 6, 23) - 0.5)
    img = flat(rgb(232, 216, 184)) * v[..., None]
    grit = gaussian_filter((rng.random((n, n)) > 0.9985).astype(float), 1.0, mode="wrap")
    return np.clip(mix(img, rgb(250, 240, 228), np.clip(grit * 6, 0, 1)), 0, 1)


CARDS = (("clown", "Clownfish", "Lives among the arms", "of sea anemones"), ("bluetang", "Blue Tang", "Hides in branching coral", "when it is startled"),
         ("yellowtang", "Yellow Tang", "Grazes on seaweed", "from dawn to dusk"), ("butterfly", "Butterflyfish", "Swims in pairs that", "stay together for life"),
         ("idol", "Moorish Idol", "Picks sponges out of", "cracks in the reef"), ("jack", "Yellowtail Jack", "Hunts in fast schools", "in open water"),
         ("parrot", "Parrotfish", "Bites coral with its beak", "and makes white sand"), ("gramma", "Royal Gramma", "Swims upside down", "under ledges"),
         ("jelly", "Moon Jelly", "Has no brain, no heart", "and no bones"), ("shark", "Sand Tiger Shark", "Gulps air to float", "without moving"))


def fish_mask(name):
    """The outline of a fish with its fins, as a mask of its cell."""
    sp = FISH[name]
    im = Image.new("L", (N * 2, N * 2), 0)
    d = ImageDraw.Draw(im)
    poly = lambda pts: d.polygon([(t * 2 * N, (0.5 - h) * 2 * N) for t, h in pts], fill=255)
    end = sp["body"][-1][0]
    ts = np.linspace(0, end, 60)
    poly([(t, body_at(sp, t)[0]) for t in ts] + [(t, body_at(sp, t)[1]) for t in ts[::-1]])
    if name == "shark":
        for pts in (((0.4, 0.07), (0.475, 0.155), (0.505, 0.15), (0.51, 0.055)), ((0.63, 0.04), (0.69, 0.098), (0.715, 0.094), (0.72, 0.025)),
                    ((0.7, -0.024), (0.75, -0.075), (0.77, -0.072), (0.765, -0.016)), ((0.85, 0.012), (0.975, 0.145), (1.0, 0.142), (0.905, 0.0)),
                    ((0.85, -0.01), (0.905, -0.062), (0.925, -0.06), (0.915, 0.004)), ((0.24, -0.04), (0.34, -0.11), (0.37, -0.108), (0.33, -0.04))):
            poly(pts)
    else:
        t0, half, fork = sp["tail"]
        s = np.linspace(-1, 1, 21)
        tip = 1 - abs(fork) * (1 - np.abs(s)) if fork >= 0 else 1 - abs(fork) * s * s * 1.6
        root = body_at(sp, t0)
        poly([(t0 - 0.02, root[0] * 0.8), (t0 - 0.02, root[1] * 0.8)] + [(t, half * q) for t, q in zip(tip, s)])
    for fins, up in ((sp["dorsal"], 0), (sp["anal"], 1)):
        for a, b, out, lean in fins:
            sg = -1 if up else 1
            f = np.linspace(0, 1, 20)
            rise = out * (0.35 + 0.65 * np.sin(np.pi * np.minimum(1, 0.25 + 0.72 * f))) if b - a > 0.1 else out * (1 - 0.85 * f)
            base = np.array([body_at(sp, a + (b - a) * q)[up] for q in f])
            poly([(a + (b - a) * q, h - sg * 0.02) for q, h in zip(f, base)] + [(a + (b - a) * q + lean, h + sg * r) for q, h, r in list(zip(f, base, rise))[::-1]])
    return im.resize((N, N), Image.LANCZOS)


def cards():
    w, h = 1024, 512                                                            # each card, two across and five down
    im = Image.new("RGB", (2 * w, 5 * h), (246, 247, 244))
    d = ImageDraw.Draw(im)
    f = lambda size: ImageFont.truetype(FONT, size)
    for k, (name, title, a, b) in enumerate(CARDS):
        x, y = k % 2 * w, k // 2 * h
        d.rectangle((x, y, x + w, y + 118), fill=(18, 74, 122))
        d.text((x + 40, y + 58), title, font=f(82), fill=(255, 255, 255), anchor="lm")
        d.text((x + 500, y + 250), a, font=f(43), fill=(28, 40, 54), anchor="lm")
        d.text((x + 500, y + 312), b, font=f(43), fill=(28, 40, 54), anchor="lm")
        d.rectangle((x + 500, y + 372, x + 980, y + 380), fill=(60, 160, 184))
        if name == "jelly":
            j = Image.new("RGBA", (400, 360), (0, 0, 0, 0))
            q = ImageDraw.Draw(j)
            for t in range(13):
                pts = [(60 + t * 23 + 6 * np.sin(v / 22 + t), 170 + v) for v in range(0, 130 + 12 * (t % 3), 6)]
                q.line(pts, fill=(120, 150, 196, 200), width=3)
            q.pieslice((30, 20, 370, 330), 180, 360, fill=(150, 184, 222, 235))
            for t in range(4):
                q.ellipse((95 + t * 55, 85, 140 + t * 55, 130), outline=(236, 186, 210, 255), width=9)
            im.paste(j, (x + 50, y + 135), j)
            continue
        s = 440
        art = Image.fromarray((globals()[name](FISH[name]) * 255).astype(np.uint8)).resize((s, s), Image.LANCZOS)
        im.paste(art, (x + 30, y + 98), fish_mask(name).resize((s, s), Image.LANCZOS))
    return np.asarray(im.resize((1024, 1280), Image.LANCZOS)) / 255.0


def save(a, name, q=90):
    Image.fromarray((a * 255 + 0.5).astype(np.uint8)).save(os.path.join(OUT, name), quality=q)


if __name__ == "__main__":
    save(cards(), "town_fishcards_diff.jpg", 92)
    save(atlas(), "town_fish_diff.jpg", 92)
    save(tank(), "town_tank_diff.jpg")
    save(polar(), "town_polar_diff.jpg")
    save(caustic(), "town_caustic_diff.jpg")
    c, nrm = coral()
    save(c, "town_coral_diff.jpg")
    save(nrm, "town_coral_nor.jpg", 93)
    save(sand(), "town_reefsand_diff.jpg")
