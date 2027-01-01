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
    leather()
    water()
    granite()
    limestone()
    concrete_floor()
    brass()
    glazed_tile()
    seats()
