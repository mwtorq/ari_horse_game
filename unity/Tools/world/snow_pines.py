"""Snow on the pines of the snow country (B1984, build 3765: the pines around the igloos and the Winter Village stood bare
green on white ground). Snow lies in clumps along the boughs of the near needles and on the shelves of the far trees'
pictures. Writes world_needle_snow_atlas.png and world_impostor_snow_atlas.png (the two pines' pictures only: its columns
are the far atlas's 2 and 3, its rows the far atlas's 2, 3 and 4) from the pictures the game has; run it again when those
change: python3 -I snow_pines.py <Assets/World/Art>
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

TEX = os.path.join(sys.argv[1], "Textures")
rng = np.random.default_rng(3765)


def soft(shape, s):
    n = ndimage.gaussian_filter(rng.standard_normal(shape), s, mode="wrap")
    return (n - n.mean()) / n.std()


def step(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def snowy(a, grain, share, grow, sun=0.55, trunk=False):
    """a: a picture with alpha, float. Snow in lumps about `grain` pixels wide over `share` of it, its edges rounded and shaded."""
    al = a[..., 3] / 255.0
    body = ndimage.gaussian_filter(al, grain * 0.55)                # thick where twigs stand close: there the snow holds
    lum = a[..., :3].mean(-1) * (al > 0.3)
    lit = ndimage.gaussian_filter(lum, grain * 0.5) / np.maximum(ndimage.gaussian_filter((al > 0.3) * 1.0, grain * 0.5), 0.05)
    on = al > 0.3
    lit = (lit - lit[on].mean()) / lit[on].std()
    lump = 0.75 * soft(al.shape, grain * 0.55) + 0.35 * soft(al.shape, grain * 0.2) + sun * lit + 2.2 * (body - body[on].mean())
    cut = np.quantile(lump[on], 1 - share)
    s = step(cut - 0.18, cut + 0.22, lump) * step(0.22, 0.42, body)
    if trunk:                                                       # none on the bare trunk under the crown
        wide = on.sum(1)
        foot = np.nonzero(wide > 0.45 * wide.max())[0].max()
        s[foot:] = 0
    under = np.clip(ndimage.shift(s, (-grain * 0.28, 0), order=1, mode="nearest"), 0, 1)        # the lump just below a spot: it is the lump's top
    tone = 0.80 + 0.20 * under + 0.025 * soft(al.shape, 1.2)
    snow = np.clip(tone, 0, 1)[..., None] * np.array([236.0, 241.0, 249.0])
    out = a.copy()
    out[..., :3] = a[..., :3] * (1 - s[..., None]) + snow * s[..., None]
    out[..., 3] = np.maximum(a[..., 3], 255.0 * s * grow)
    print("snow over %.0f%% of the picture" % (100 * s[on].mean()))
    return out


def save(a, name):
    Image.fromarray(np.clip(np.round(a), 0, 255).astype(np.uint8), "RGBA").save(os.path.join(TEX, name), optimize=True)


near = np.asarray(Image.open(os.path.join(TEX, "world_needle_atlas.png")).convert("RGBA")).astype(np.float64)
save(snowy(near, 15, 0.42, 0.8), "world_needle_snow_atlas.png")
far = np.asarray(Image.open(os.path.join(TEX, "world_impostor_atlas.png")).convert("RGBA")).astype(np.float64)
c = far.shape[0] // 4
part = far[c:, c:3 * c].copy()                                      # rows 2 to 4, columns 2 and 3
part[c:2 * c] = 0                                                   # row 3 is other trees from above
done = np.zeros_like(part)
for i in (0, 2):
    for j in (0, 1):
        t = part[i * c:(i + 1) * c, j * c:(j + 1) * c]
        done[i * c:(i + 1) * c, j * c:(j + 1) * c] = snowy(t, 13, 0.42 if i == 0 else 0.58, 0.0, 0.55 if i == 0 else 0.15, i == 0)
im = Image.fromarray(np.clip(np.round(done), 0, 255).astype(np.uint8), "RGBA").resize((1024, 1024), Image.LANCZOS)
im.save(os.path.join(TEX, "world_impostor_snow_atlas.png"), optimize=True)
