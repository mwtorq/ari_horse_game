"""Makes the show blanket's velvet maps (Assets/Theater/Resources/Theater/show_blanket_velvet{,_nor}.jpg) from the
hall's CC0 Poly Haven velour pile (theater_velvet_diff/_nor.jpg).

One map covers about 1.2 m of blanket (TheaterCostume projects UVs at that size): the pile repeats 4 x 4 inside it,
under a soft crushed-nap pattern (the lighter and darker patches real velvet shows where the pile lies different
ways) and gentle drape shading. A 0.3 m repeat of the bare pile averaged out to flat red at stage distance.
All the low-frequency patterns use whole-number frequencies, so the map still tiles.

Run from unity/: python3 -I Tools/theater/make_blanket_velvet.py
"""
import math

import numpy as np
from PIL import Image

TEX = "Assets/Theater/Art/Textures/"
OUT = "Assets/Theater/Resources/Theater/"
N, REP = 1024, 4


def tiled(path, mode):
    im = Image.open(TEX + path).convert(mode).resize((N // REP, N // REP), Image.LANCZOS)
    a = np.asarray(im)
    return np.tile(a, (REP, REP) + ((1,) if a.ndim == 3 else ()))


def crush():
    rnd = np.random.default_rng(1211)
    y, x = np.mgrid[0:N, 0:N] / N * 2 * math.pi
    f = np.zeros((N, N))
    for _ in range(14):
        kx, ky = rnd.integers(1, 5), rnd.integers(-4, 5)
        f += rnd.uniform(0.4, 1.0) * np.sin(kx * x + ky * y + rnd.uniform(0, 6.3))
    f = (f - f.min()) / (f.max() - f.min())
    g = np.zeros((N, N))                                              # smaller crush, 5 to 15 cm across
    for _ in range(18):
        kx, ky = rnd.integers(6, 18), rnd.integers(-17, 18)
        g += rnd.uniform(0.4, 1.0) * np.sin(kx * x + ky * y + rnd.uniform(0, 6.3))
    g = (g - g.min()) / (g.max() - g.min())
    f = 0.55 * f + 0.45 * g
    folds = 0.5 + 0.5 * np.sin(3 * x + 0.6 * np.sin(2 * y))          # soft drape folds running down the sides
    return 0.32 + 0.56 * f + 0.12 * folds


def main():
    pile = tiled("theater_velvet_diff.jpg", "L").astype(np.float32)
    pile = 128 + (pile - pile.mean()) * 2.2                          # more of the nap's own contrast
    v = np.clip(pile * crush() * 2.1, 0, 255).astype(np.uint8)
    Image.fromarray(v, "L").save(OUT + "show_blanket_velvet.jpg", quality=90)
    Image.fromarray(tiled("theater_velvet_nor.jpg", "RGB")).save(OUT + "show_blanket_velvet_nor.jpg", quality=92)
    print("mean", v.mean(), "std", v.std())


if __name__ == "__main__":
    main()
