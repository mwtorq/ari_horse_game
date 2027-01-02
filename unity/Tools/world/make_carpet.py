"""Tileable carpets. town_carpet_weave_diff.png (B1460) is a neutral tone-on-tone damask weave that the t_weave_red,
t_weave_blue and t_weave_green materials tint, for the runners' fields. Also a tileable picture-palace carpet (B1398): deep red wool with a gold and navy art-deco motif, fan shells on a
diagonal lattice, fine pile noise and slight wear, written to Textures/Town/town_carpet_cinema_diff.png.
The landmark builder maps it at 1.6 m a tile (UVS), so the lobby reads as a woven carpet instead of a flat red sheet.
Run: python3 -I Tools/world/make_carpet.py (from unity/; needs numpy and pillow)."""
import os
import numpy as np
from PIL import Image

N = 512
OUT = os.path.join(os.path.dirname(__file__), "..", "..", "Assets", "World", "Art", "Textures", "Town",
                   "town_carpet_cinema_diff.png")


def tile_noise(seed, base, oct=4):
    r = np.random.default_rng(seed)
    out = np.zeros((N, N), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(oct):
        k = base * 2 ** o
        g = r.random((k, k)).astype(np.float32)
        img = Image.fromarray((g * 255).astype(np.uint8)).resize((N, N), Image.BICUBIC, reducing_gap=None)
        # wrap: a cubic resize of a small grid tiled 3x3 and cropped keeps the edges seamless
        big = Image.fromarray((np.tile(g, (3, 3)) * 255).astype(np.uint8)).resize((3 * N, 3 * N), Image.BICUBIC)
        a = np.asarray(big, np.float32)[N:2 * N, N:2 * N] / 255.0
        out += a * amp
        tot += amp
        amp *= 0.5
    return out / tot


def main():
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N            # one tile = 0..1
    red = np.array((0.44, 0.13, 0.125), np.float32)
    dark = np.array((0.28, 0.075, 0.08), np.float32)
    gold = np.array((0.70, 0.56, 0.32), np.float32)
    navy = np.array((0.13, 0.165, 0.28), np.float32)
    img = np.empty((N, N, 3), np.float32)
    img[:] = red
    # a diagonal lattice of thin gold lines (two per tile, wrapping)
    d1 = np.abs(((x + y) * 2) % 1.0 - 0.5)
    d2 = np.abs(((x - y) * 2) % 1.0 - 0.5)
    lat = np.minimum(d1, d2)
    # a darker red ground inside each diamond, framed by the lattice
    img = np.where((lat > 0.42)[..., None], dark, img)
    # fan shells at the lattice crossings: concentric gold rings cut to a half disc, navy centres
    for cx, cy in ((0.0, 0.0), (0.5, 0.5), (1.0, 0.0), (0.0, 1.0), (1.0, 1.0), (0.5, -0.5), (0.5, 1.5), (-0.5, 0.5), (1.5, 0.5)):
        dx, dy = x - cx, y - cy
        r = np.sqrt(dx * dx + dy * dy)
        fan = (r < 0.17) & (dy < 0.02)                      # opens upward in the image
        rings = (np.abs((r * 38) % 2.0 - 1.0) > 0.55) & fan
        img = np.where(fan[..., None], navy, img)
        img = np.where(rings[..., None], gold, img)
        img = np.where((r < 0.045)[..., None], gold, img)
        # rays of the fan
        ang = np.arctan2(dy, dx)
        rays = fan & (r > 0.06) & (np.abs((ang * 7 / np.pi) % 1.0 - 0.5) < 0.06)
        img = np.where(rays[..., None], gold, img)
    img = np.where((lat < 0.012)[..., None], gold, img)
    # small navy dots in the middle of the diamonds' sides
    for cx, cy in ((0.25, 0.25), (0.75, 0.25), (0.25, 0.75), (0.75, 0.75)):
        r = np.hypot(x - cx, y - cy)
        img = np.where((r < 0.03)[..., None], navy, img)
        img = np.where(((r > 0.03) & (r < 0.042))[..., None], gold, img)
    # wool: fine pile noise, a softer mottle and slight wear in the middle of the field
    pile = tile_noise(11, 64, 2)
    mott = tile_noise(23, 4, 4)
    img *= (0.86 + 0.22 * pile)[..., None] * (0.92 + 0.14 * mott)[..., None]
    img = np.clip(img, 0, 1)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    Image.fromarray((img * 255 + 0.5).astype(np.uint8)).save(OUT)
    print("wrote", os.path.normpath(OUT))
    weave()


def weave():
    """A damask runner field: quatrefoils on a half-drop grid, a little lighter than the ground, a fine twill, and
    pile noise; gray so each material's color tints it (one tile = 0.6 m)."""
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    v = np.full((N, N), 0.74, np.float32)
    for cx, cy in ((0.25, 0.25), (0.75, 0.75), (0.25, 1.25), (0.75, -0.25), (-0.25, 0.75), (1.25, 0.25), (0.75, 1.75)):
        dx, dy = x - cx, y - cy
        for ox, oy in ((0.07, 0), (-0.07, 0), (0, 0.07), (0, -0.07)):              # four lobes
            r = np.hypot(dx - ox, dy - oy)
            v = np.where(r < 0.075, 0.9, v)
        v = np.where(np.hypot(dx, dy) < 0.035, 0.66, v)                           # a darker eye in the middle
    d1 = np.abs(((x + y) * 2) % 1.0 - 0.5)                                         # faint diagonal trellis
    d2 = np.abs(((x - y) * 2) % 1.0 - 0.5)
    v = np.where(np.minimum(d1, d2) < 0.01, 0.86, v)
    twill = 0.5 + 0.5 * np.sin((x * 3 + y) * 2 * np.pi * 96)
    v *= 0.94 + 0.08 * twill
    v *= 0.88 + 0.2 * tile_noise(31, 64, 2)
    v *= 0.94 + 0.1 * tile_noise(47, 4, 4)
    out = os.path.join(os.path.dirname(OUT), "town_carpet_weave_diff.png")
    g = (np.clip(v, 0, 1) * 255 + 0.5).astype(np.uint8)
    Image.fromarray(np.stack([g, g, g], -1)).save(out)
    print("wrote", os.path.normpath(out))


if __name__ == "__main__":
    main()
