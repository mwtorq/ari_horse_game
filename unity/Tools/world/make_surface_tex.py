"""Fine surfaces for what used to be one flat color: paint and cloth, leather, still water, and the City Stadium's seats.

B2096: the landmark rooms' painted walls, cushions, booths and fountains were a single color each, so they read as
plastic toys in the stills. These are 1 m tiles (materials with no entry in UVS map 1 m to a tile), seamless, and
even in every direction, so no seam shows where a round or turned face starts a new mapping. They are nearly white:
the color stays the material's tint in WorldTown.Specs, divided by the tile's mean (printed below).

B2097: stadium_seats_diff.jpg holds the stands' folding seats (three colors, eight seats across 4.4 m) and eight painted
advertising boards; build_landmarks.stadium_uvs lays them on.

Run from unity/:  python3 -I Tools/world/make_surface_tex.py
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
TEX = "Assets/World/Art/Textures/Town/"
N = 512


def noise(cycles, rng, width=0.5):
    """Seamless noise with its strength around so many cycles to the tile; mean 0, deviation 1."""
    k = np.fft.fftfreq(N) * N
    r = np.hypot(k[:, None], k[None, :])
    f = np.exp(-((r - cycles) / (cycles * width)) ** 2)
    f[0, 0] = 0
    out = np.real(np.fft.ifft2(np.fft.fft2(rng.standard_normal((N, N))) * f))
    return (out - out.mean()) / out.std()


def save_gray(name, g, tint=(1, 1, 1)):
    im = np.clip(g[..., None] * np.array(tint)[None, None], 0, 1)
    Image.fromarray((im * 255 + 0.5).astype(np.uint8)).save(TEX + name, quality=92)
    print(name, "mean", np.round(im.mean((0, 1)), 3))


def save_normal(name, h, depth):
    """h: height in tiles of 1 m, depth scales it."""
    dx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * depth
    dy = (np.roll(h, 1, 0) - np.roll(h, -1, 0)) * depth           # the picture's rows run down, the normal's green runs up
    n = np.stack([-dx, -dy, np.ones_like(h)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    Image.fromarray(((n * 0.5 + 0.5) * 255 + 0.5).astype(np.uint8)).save(TEX + name)


def paint():
    rng = np.random.default_rng(2096)
    g = 0.93 + 0.005 * noise(5, rng) + 0.005 * noise(14, rng) + 0.008 * noise(60, rng) + 0.012 * noise(150, rng)      # any stronger and a white wall reads as stucco
    scuff = np.clip(noise(26, rng) - 1.9, 0, 1) * np.clip(noise(7, rng), 0, 1)           # a few rubbed spots
    save_gray("town_paint_diff.jpg", g - 0.05 * scuff)


def wall():
    """Rolled wall paint over plaster (B2150), 3 m to a tile: soft uneven patches a hand wide to a meter wide, the roller's
    fine stipple, a few filled cracks and rubbed spots. The old picture had upright joints every 75 cm and nothing else."""
    global N
    N = 1024
    rng = np.random.default_rng(2150)
    patch = 0.008 * noise(2.5, rng) + 0.006 * noise(6, rng) + 0.004 * noise(15, rng)
    grain = 0.007 * noise(110, rng) + 0.009 * noise(260, rng)
    crack = np.clip(1 - np.abs(noise(5, rng, 0.45)) / 0.018, 0, 1) * np.clip(noise(3, rng) - 1.1, 0, 1)
    rub = np.clip(noise(34, rng) - 2.1, 0, 1) * np.clip(noise(8, rng), 0, 1)
    save_gray("town_wall_diff.jpg", 1.0 + patch + grain - 0.05 * crack - 0.05 * rub, (0.7315, 0.6946, 0.6408))
    save_normal("town_wall_nor.png", 0.10 * noise(190, rng) + 0.35 * noise(5, rng) - 0.5 * crack, 0.5)
    N = 512


def corner():
    """The shade in a room's corners (B2150): black, darkest along the bottom edge and gone at the top, with a grain too
    fine to see that keeps the fade from showing steps. build_landmarks.edge_shade lays it along every edge."""
    rng = np.random.default_rng(2151)
    v = np.linspace(1, 0, 256)[:, None]                                                    # 0 at the picture's bottom row
    a = 0.34 * (1 - v) ** 2.6 + 0.10 * np.exp(-v / 0.05)
    a = np.clip(a * 255 + rng.uniform(-0.5, 0.5, (256, 64)), 0, 255) * (v < 0.97)
    im = np.zeros((256, 256, 4), np.uint8)
    im[..., :3] = (20, 15, 10)
    im[:, :112, 3] = np.repeat(a + 0.5, 2, 1)[:, :112]
    # the right half (B2199): a soft round spot, dark in the middle and gone at its rim, that build_landmarks.floor_shade
    # lays on the floor under whatever stands there
    y, x = np.mgrid[-1:1:256j, -1:1:128j]
    r = np.clip(np.hypot(x, y) / 0.97, 0, 1)
    spot = 0.62 * (1 - r * r * (3 - 2 * r)) * 255
    im[:, 128:, 3] = np.clip(spot + rng.uniform(-0.5, 0.5, spot.shape), 0, 255) * (r < 1) + 0.5
    Image.fromarray(im).save(TEX + "town_corner_diff.png")


def palm_leaf():
    """A long house-plant leaf laid flat (B2150): midrib up the middle, veins leaning out from it, a drier tip."""
    rng = np.random.default_rng(2152)
    H, W = 512, 128
    v, u = np.mgrid[1:0:H * 1j, -1:1:W * 1j]
    wave = np.sin((v * 46 - np.abs(u) * 5) * 2 * np.pi)
    low = np.array(Image.fromarray((rng.uniform(0, 255, (12, 4))).astype(np.uint8)).resize((W, H), Image.BICUBIC)) / 255.0 - 0.5
    g = 1 + 0.06 * wave + 0.25 * low - 0.14 * np.abs(u) + 0.02 * rng.standard_normal((H, W))
    col = np.stack([0.17 * g, 0.34 * g, 0.12 * g], -1)
    rib = np.exp(-(u / 0.07) ** 2)[..., None]
    col = col * (1 - 0.55 * rib) + np.array([0.42, 0.52, 0.26]) * 0.55 * rib
    dry = (np.clip((v - 0.9) / 0.1, 0, 1) ** 2)[..., None]
    col = col * (1 - 0.6 * dry) + np.array([0.48, 0.42, 0.2]) * 0.6 * dry
    Image.fromarray((np.clip(col, 0, 1) * 255).astype(np.uint8)).save(TEX + "town_palmleaf_diff.jpg", quality=92)


def damask():
    """Woven silk for the opera house walls (B2150): leaf shapes in an ogee net, a shade lighter than the cloth, 0.7 m to a tile."""
    S = 1024
    im = Image.new("L", (S, S), 0)
    d = ImageDraw.Draw(im)
    def leaf(cx, cy, a, L, w, f=255):
        p = []
        for side in (1, -1):
            for k in range(13):
                t = k / 12 if side > 0 else 1 - k / 12
                r, o = L * t, side * w * np.sin(np.pi * t ** 0.8)
                p.append((cx + r * np.sin(a) + o * np.cos(a), cy - r * np.cos(a) + o * np.sin(a)))
        d.polygon(p, fill=f)
    for ox in (-1, 0, 1):
        for oy in (-1, 0, 1):
            for cx, cy in ((S / 4, S / 4), (3 * S / 4, 3 * S / 4)):
                cx, cy = cx + ox * S, cy + oy * S
                for sg in (1, -1):                                                          # a tulip: two outer petals, a heart, a stem and two long leaves
                    leaf(cx + sg * 14, cy + 40, sg * 0.42, 190, 52)
                    leaf(cx + sg * 14, cy + 34, sg * 0.42, 150, 26, 0)
                    leaf(cx, cy + 205, sg * 0.75, 170, 24)
                leaf(cx, cy + 44, 0, 205, 44)
                leaf(cx, cy + 30, 0, 150, 20, 0)
                leaf(cx, cy + 20, 0, 110, 9)
                d.line((cx, cy + 40, cx, cy + 215), fill=255, width=9)
                for sg in (1, -1):                                                          # the net's curved stems, in pairs
                    for off in (0, 20):
                        q = [(cx + sg * ((S / 4 - off) * np.sin(np.pi * t / 40) ** 0.9), cy - S / 2 + S * t / 40) for t in range(41)]
                        d.line(q, fill=255, width=9 if off == 0 else 4, joint="curve")
    a = np.asarray(im.filter(ImageFilter.GaussianBlur(2)).resize((N * 2, N * 2))) / 255.0
    rng = np.random.default_rng(2153)
    yy, xx = np.mgrid[0:S, 0:S]
    weave = 0.03 * np.sin(xx * np.pi / 2) * (1 - a) + 0.03 * np.sin(yy * np.pi / 2) * a + 0.015 * rng.standard_normal((S, S))
    shade = np.kron(0.012 * noise(3, rng), np.ones((2, 2)))
    for name, back, print_ in (("town_paper_gold_diff", (0.735, 0.645, 0.47), (0.79, 0.71, 0.55)), ("town_paper_blue_diff", (0.42, 0.51, 0.555), (0.50, 0.585, 0.625))):
        # B2169: the same pattern as wallpaper, in quiet colors over a fine stripe, for the hotel and the apartments
        stripe = 0.012 * np.sign(np.sin(xx * 2 * np.pi / 64))
        pap = np.array(back) * (1 - a[..., None]) + np.array(print_) * a[..., None]
        Image.fromarray((np.clip(pap * (1 + 0.4 * weave + shade + stripe)[..., None], 0, 1) * 255).astype(np.uint8)).save(TEX + name + ".jpg", quality=92)
    col = np.array([0.50, 0.235, 0.225]) * (1 - a[..., None]) + np.array([0.62, 0.34, 0.31]) * a[..., None]
    Image.fromarray((np.clip(col * (1 + weave + shade)[..., None], 0, 1) * 255).astype(np.uint8)).save(TEX + "town_damask_diff.jpg", quality=92)


def acoustic():
    """Mineral-fiber ceiling tiles (B2169): off-white with worm-track pits and pinholes, 1.2 m to the picture."""
    rng = np.random.default_rng(2169)
    S = 1024
    im = Image.new("L", (S, S), 255)
    d = ImageDraw.Draw(im)
    for _ in range(5200):
        x, y, a, ln = rng.uniform(0, S), rng.uniform(0, S), rng.uniform(0, 6.28), rng.choice([1.5, 2.5, 5, 9], p=[0.4, 0.3, 0.2, 0.1])
        for ox in (-S, 0, S):
            for oy in (-S, 0, S):
                if -20 < x + ox < S + 20 and -20 < y + oy < S + 20:
                    d.line((x + ox, y + oy, x + ox + ln * np.cos(a), y + oy + ln * np.sin(a)), fill=int(rng.uniform(70, 170)), width=2)
    a = np.asarray(im.filter(ImageFilter.GaussianBlur(0.8))) / 255.0
    g = (0.86 + 0.14 * a) * (1 + 0.012 * rng.standard_normal((S, S))) * (1 + np.kron(0.012 * noise(4, rng), np.ones((S // N, S // N))))
    Image.fromarray((np.clip(g[..., None] * np.array([0.93, 0.92, 0.89]), 0, 1) * 255).astype(np.uint8)).save(TEX + "town_acoustic_diff.jpg", quality=92)


def leather():
    rng = np.random.default_rng(2097)
    pits = np.abs(noise(70, rng, 0.35))                                                   # a net of fine creases between the grains
    crease = np.clip(1 - pits / 0.35, 0, 1)
    fold = np.clip(1 - np.abs(noise(9, rng, 0.5)) / 0.07, 0, 1) * np.clip(noise(4, rng), 0, 1)
    worn = np.clip(noise(5, rng), -2, 2)
    save_gray("town_leather_diff.jpg", 0.86 + 0.02 * worn - 0.13 * crease - 0.16 * fold, (1.0, 0.985, 0.97))
    save_normal("town_leather_nor.png", -0.6 * crease - 0.6 * fold, 0.7)


def water():
    rng = np.random.default_rng(2098)
    h = noise(4, rng) + 0.55 * noise(8, rng) + 0.28 * noise(17, rng)
    lit = np.clip(noise(6, rng) + 0.5 * noise(13, rng) - 0.6, 0, 2)                       # patches of light from the ripples
    save_gray("town_water_diff.jpg", 0.74 + 0.04 * noise(5, rng) + 0.09 * lit, (0.96, 1.0, 1.0))
    save_normal("town_water_nor.png", h, 0.32)


def granite():
    """Polished bar-top granite (B2110): dark and light grains a few millimeters across in a warm gray, with soft clouds."""
    rng = np.random.default_rng(2110)
    g = 0.50 + 0.035 * noise(3, rng) + 0.03 * noise(9, rng)
    im = np.stack([g * 1.03, g, g * 0.95], -1)
    for cyc, cut, col in ((48, 0.75, (0.16, 0.15, 0.15)), (62, 0.95, (0.74, 0.70, 0.64)), (80, 1.05, (0.44, 0.27, 0.20)), (110, 1.15, (0.10, 0.10, 0.10))):
        a = np.clip((noise(cyc, rng, 0.3) - cut) * 2.5, 0, 0.9)[..., None]
        im = im * (1 - a) + np.array(col) * a
    Image.fromarray((np.clip(im, 0, 1) * 255 + 0.5).astype(np.uint8)).save(TEX + "town_granite_diff.jpg", quality=92)
    print("town_granite_diff.jpg mean", np.round(im.mean((0, 1)), 3))


def limestone():
    """Honed limestone floor tiles (B2114): 4 x 4 tiles of 0.8 m, each cut from another part of the stone, with soft beds,
    small fossils and pits, and a thin worn joint. Laid at 3.2 m to the picture."""
    rng = np.random.default_rng(2114)
    bed = noise(6, rng)
    for _ in range(3):                                                                   # the beds run one way across each tile
        bed = (bed + np.roll(bed, 9, 1) + np.roll(bed, -9, 1) + np.roll(bed, 21, 1) + np.roll(bed, -21, 1)) / 5
    bed = bed / bed.std()
    g = 1 + 0.030 * bed + 0.022 * noise(5, rng) + 0.014 * noise(40, rng) + 0.014 * noise(120, rng)
    fossil = np.clip(noise(55, rng, 0.25) - 1.9, 0, 1)
    pit = np.clip(noise(95, rng, 0.3) - 2.0, 0, 1)
    g = g + 0.10 * fossil - 0.22 * pit
    K = N // 4 * 2
    big = np.kron(g, np.ones((2, 2)))
    big = sum(np.roll(big, (a, b), (0, 1)) for a in (0, 1) for b in (0, 1)) / 4
    out = np.empty((2 * N, 2 * N, 3))
    for i in range(4):
        for j in range(4):
            u, v = rng.integers(0, 2 * N - K, 2)
            cut = big[u:u + K, v:v + K]
            cut = np.rot90(cut, 2 * rng.integers(2) + (i + j) % 2)
            warm = rng.uniform(-0.008, 0.008)
            out[i * K:(i + 1) * K, j * K:(j + 1) * K] = (cut * rng.uniform(0.97, 1.03))[..., None] * np.array((0.775 + warm, 0.725, 0.635 - warm))
    d = np.minimum(np.arange(2 * N) % K, K - 1 - np.arange(2 * N) % K).astype(float)
    d = np.minimum(d[:, None], d[None, :])
    wob = np.kron(noise(50, rng), np.ones((2, 2)))
    line = np.clip(1.5 + 0.2 * wob - d, 0, 1)[..., None]
    edge = np.exp(-d / 9.0)[..., None] * 0.05                                            # dirt gathers along the joints
    out = out * (1 - edge) * (1 - line) + np.array((0.40, 0.36, 0.30)) * line
    Image.fromarray((np.clip(out, 0, 1) * 255 + 0.5).astype(np.uint8)).save(TEX + "town_limestone_diff.jpg", quality=90)
    print("town_limestone_diff.jpg mean", np.round(out.mean((0, 1)), 3))


def concrete_floor():
    """A polished concrete hall floor (B2114): slow clouds from the trowel, fine sand, hairline cracks and saw cuts 3 m
    apart. Laid at 6 m to the picture."""
    rng = np.random.default_rng(2115)
    two = lambda a: np.asarray(Image.fromarray(np.pad(a, 8, mode="wrap").astype(np.float32)).resize((2 * N + 32, 2 * N + 32), Image.BICUBIC))[16:-16, 16:-16]
    g = 1 + 0.03 * two(noise(3, rng)) + 0.022 * two(noise(9, rng)) + 0.018 * two(noise(30, rng))
    g += 0.022 * rng.standard_normal(g.shape)
    swirl = np.abs(np.sin(6.0 * two(noise(5, rng, 0.35))))                                # the power trowel's arcs
    g += 0.018 * (swirl - 0.64)
    crack = np.clip(1 - np.abs(two(noise(3, rng, 0.8))) / 0.012, 0, 1) * np.clip(two(noise(4, rng)) - 0.9, 0, 1)
    g -= 0.22 * np.clip(crack, 0, 1)
    d = np.minimum(np.arange(2 * N) % N, N - 1 - np.arange(2 * N) % N).astype(float)
    d = np.minimum(d[:, None], d[None, :])
    g = g * (1 - 0.55 * np.clip(2.0 - d, 0, 1)) * (1 - 0.05 * np.exp(-d / 14))
    out = g[..., None] * np.array((0.63, 0.61, 0.575))
    Image.fromarray((np.clip(out, 0, 1) * 255 + 0.5).astype(np.uint8)).save(TEX + "town_concrete_floor_diff.jpg", quality=88)
    print("town_concrete_floor_diff.jpg mean", np.round(out.mean((0, 1)), 3))


def brass():
    """Handled brass (B2114): a fine rub in every direction with duller clouds; the color stays in the tint."""
    rng = np.random.default_rng(2116)
    g = 0.88 + 0.022 * noise(4, rng) + 0.014 * noise(12, rng) + 0.02 * noise(90, rng)
    save_gray("town_brass_diff.jpg", g, (1.0, 0.985, 0.95))


def glazed_tile():
    """Glazed wall tiles (B2115): 8 x 16 tiles of 20 x 10 cm in running bond, each its own shade of glaze with a soft
    pool of light, and a gray joint. Nearly white; the glaze's color is the tint. Laid at 1.6 m to the picture."""
    rng = np.random.default_rng(2117)
    W, H = 2 * N // 8, 2 * N // 16
    y, x = np.mgrid[0:2 * N, 0:2 * N]
    row = y // H
    xs = (x + (row % 2) * (W // 2)) % (2 * N)
    col = xs // W
    shade = rng.uniform(0.84, 0.97, (16, 8))[row, col]
    u, v = (xs % W) / W - 0.5, (y % H) / H - 0.5
    glaze = 0.035 * np.exp(-((u + 0.15) ** 2 / 0.05 + (v + 0.2) ** 2 / 0.05)) - 0.05 * np.clip(np.maximum(np.abs(u) * 1.0, np.abs(v)) - 0.40, 0, 1) * 10
    g = shade + glaze + 0.012 * np.kron(noise(20, rng), np.ones((2, 2)))
    d = np.minimum(np.minimum(xs % W, W - 1 - xs % W), np.minimum(y % H, H - 1 - y % H))
    joint = np.clip(2.2 - d, 0, 1)
    save_gray("town_tile_glazed_diff.jpg", g * (1 - joint) + 0.62 * joint)


BOARDS = (("MAJESTIC CINEMA", "Limelight-Regular.ttf", (116, 30, 28), (238, 212, 150)), ("GO GALLOPERS", "GermaniaOne-Regular.ttf", (28, 54, 104), (240, 236, 224)),
          ("Crown Hotel", "AbrilFatface-Regular.ttf", (226, 220, 204), (96, 34, 36)), ("WESTGATE MALL", "GermaniaOne-Regular.ttf", (34, 74, 52), (240, 232, 206)),
          ("City Six News", "AbrilFatface-Regular.ttf", (222, 222, 220), (28, 54, 104)), ("HORSE EXPO", "GermaniaOne-Regular.ttf", (176, 102, 34), (250, 240, 214)),
          ("Park Cafe", "Lobster-Regular.ttf", (62, 44, 34), (238, 218, 178)), ("HAY & GRAIN", "AbrilFatface-Regular.ttf", (206, 178, 112), (52, 42, 30)))


def seats():
    """1024 x 1024: three rows of eight folded seats (170 px each), then eight boards, two a row, 512 x 128."""
    S = 2
    im = Image.new("RGB", (1024 * S, 1024 * S), (116, 113, 106))
    d = ImageDraw.Draw(im)
    for row, col in enumerate(((38, 66, 122), (134, 34, 32), (206, 204, 196))):
        shade = lambda f: tuple(int(min(255, c * f)) for c in col)
        y0 = row * 170 * S
        d.rectangle([0, y0, 1024 * S, y0 + 170 * S - 1], fill=(112, 109, 102))
        d.rectangle([0, y0 + 148 * S, 1024 * S, y0 + 170 * S - 1], fill=(74, 72, 68))                     # the shade on the step
        for k in range(8):
            x = (k * 128 + 64) * S
            f = (1.0, 0.95, 1.04, 0.9, 1.0, 0.97, 1.05, 0.93)[(k * 3 + row) % 8]                           # no two the same age
            d.rectangle([x - 5 * S, y0 + 96 * S, x + 5 * S, y0 + 170 * S], fill=(52, 52, 54))              # the post it folds on
            d.rounded_rectangle([x - 54 * S, y0 + 8 * S, x + 54 * S, y0 + 112 * S], 20 * S, fill=shade(0.62 * f))      # the back's rim
            d.rounded_rectangle([x - 50 * S, y0 + 11 * S, x + 50 * S, y0 + 108 * S], 17 * S, fill=shade(0.98 * f))
            d.rounded_rectangle([x - 14 * S, y0 + 20 * S, x + 14 * S, y0 + 30 * S], 5 * S, fill=shade(0.45 * f))      # the hand hole
            d.rounded_rectangle([x - 48 * S, y0 + 62 * S, x + 48 * S, y0 + 146 * S], 14 * S, fill=shade(0.5 * f))      # the folded pan
            d.rounded_rectangle([x - 46 * S, y0 + 66 * S, x + 46 * S, y0 + 143 * S], 13 * S, fill=shade(0.86 * f))
            d.line([x - 34 * S, y0 + 74 * S, x + 34 * S, y0 + 74 * S], fill=shade(1.15 * f), width=3 * S)
    fonts = os.path.join(HERE, "art", "fonts")
    for k, (text, face, back, ink) in enumerate(BOARDS):
        x0, y0 = (k % 2) * 512 * S, (512 + (k // 2) * 128) * S
        d.rectangle([x0, y0, x0 + 512 * S - 1, y0 + 128 * S - 1], fill=back)
        size = 86 * S
        while True:
            f = ImageFont.truetype(os.path.join(fonts, face), size)
            l, t, r, b = d.textbbox((0, 0), text, font=f)
            if r - l < 430 * S:
                break
            size -= 2
        d.text((x0 + (512 * S - (r - l)) / 2 - l, y0 + (128 * S - (b - t)) / 2 - t), text, font=f, fill=ink)
        d.rectangle([x0, y0 + 116 * S, x0 + 512 * S - 1, y0 + 128 * S - 1], fill=tuple(int(c * 0.72) for c in back))   # kicked-up dirt along the foot
    im = im.filter(ImageFilter.GaussianBlur(1.2)).resize((1024, 1024), Image.LANCZOS)
    a = np.asarray(im).astype(float)
    rng = np.random.default_rng(97)
    g = 1 + 0.02 * np.kron(noise(60, rng), np.ones((2, 2))) + 0.03 * np.kron(noise(9, rng), np.ones((2, 2)))
    Image.fromarray(np.clip(a * g[..., None], 0, 255).astype(np.uint8)).save(TEX + "stadium_seats_diff.jpg", quality=92)


if __name__ == "__main__":
    if len(sys.argv) > 1:
        os.chdir(sys.argv[1])
    paint()
    wall()
    corner()
    palm_leaf()
    damask()
    acoustic()
    leather()
    water()
    granite()
    limestone()
    concrete_floor()
    brass()
    glazed_tile()
    seats()
