"""White face markings as hair (B1984). The blazes and bald faces were soft-edged shapes with saw teeth and a crack down the
middle, so up close they looked sprayed on. This keeps each marking's shape, takes out the teeth and the crack, ends it in
short hairs that lie down the face, fills it with fine white hair and lets the pink skin of the nose show through.
A finished picture carries "+blaze" in its note and is skipped. Pintos, grays and spotted coats are left alone. Run after
coat_nostrils.py, from unity/:
python3 Tools/blender/coat_blaze.py"""
import glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
X0, Y0, N, K = 744, 8, 232, 4                               # the face in a 1024 picture, and how much finer it is painted
HAIR, PINK = np.array([197, 190, 178], np.float32), np.array([172, 128, 118], np.float32)
SKIP = ("pinto", "gray", "lipizzaner", "leopard", "blanket", "white", "silverdapple", "fjord")      # the Fjord has a pale nose, not a marking


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def noise(rng, sy, sx):
    g = nd.gaussian_filter(rng.normal(0, 1, (N * K, N * K)), (sy, sx), mode="wrap"); return g / g.std()


def main(only):
    deep = Image.new("L", (4096, 4096)); deep.paste(Image.open(os.path.join(HERE, "data", "paint_coat_nostrils.png")), (3200, 60))
    nose = nd.gaussian_filter(np.asarray(deep.crop((X0 * 4, Y0 * 4, (X0 + N) * 4, (Y0 + N) * 4)), np.float32) / 255, 1)
    ins = np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).resize((1024, 1024), Image.BILINEAR))[Y0:Y0 + N, X0:X0 + N] > 128
    done = 0
    for p in sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg")):
        b = os.path.basename(p)
        if only and b not in only or any(k in b for k in SKIP): continue
        im = Image.open(p); note = im.info.get("comment", b"")
        if b"+blaze" in note or im.size != (1024, 1024): continue
        full = np.asarray(im.convert("RGB"), np.float32).copy(); a = full[Y0:Y0 + N, X0:X0 + N]
        L = a.mean(2); sat = (a.max(2) - a.min(2)) / np.maximum(a.max(2), 1)
        raw = step(L, 95, 170) * (1 - step(sat, .28, .42)) * ins
        holes = nose[::K, ::K] > .01
        raw = np.where(nd.binary_dilation(holes, iterations=2), 0, raw)
        lab, _ = nd.label(raw > .4); c = np.bincount(lab[(raw > .4) & (np.add.outer(np.arange(N), 0 * np.arange(N)) > 50)], minlength=2); c[0] = 0
        if c.max() < .035 * ins.sum(): continue                          # no marking down the face
        m = raw * nd.binary_dilation(lab == c.argmax(), iterations=4)
        m = np.maximum(m, nd.binary_closing(np.pad(m > .5, 12), iterations=9)[12:-12, 12:-12])   # the nostrils and the crack
        rng = np.random.default_rng(sum(map(ord, b)))
        up = lambda q: nd.zoom(q.astype(np.float32), (K, K) + (1,) * (q.ndim - 2), order=1, mode="nearest", grid_mode=True)
        # The coat itself under the marking and its blurred edge: the nearest clean coat.
        clean = nd.binary_erosion((raw < .03) & ins & ~nd.binary_dilation(raw > .1, iterations=6) & ~nd.binary_dilation(holes, iterations=3), iterations=1)
        i = nd.distance_transform_edt(~clean, return_distances=False, return_indices=True)
        coat = a[i[0], i[1]]; far = np.clip(nd.gaussian_filter((~clean).astype(np.float32), 1), 0, 1)[..., None]
        coat = coat * far + a * (1 - far); coat = np.where(clean[..., None], a, nd.gaussian_filter(coat, (1.5, 1.5, 0)))
        fine = noise(rng, 9, 1.1); mid = noise(rng, 22, 3.2); slow = noise(rng, 40, 30)
        edge = nd.gaussian_filter(up(m), 3.2 * K)
        w = step(edge + .085 * fine + .07 * mid + .05 * slow, .44, .56)
        stroke = 1 + .022 * fine + .014 * mid + .02 * slow
        yy = (np.arange(N * K) + .5)[:, None] / K + Y0
        bare = np.clip((1 - step(yy, 34, 78)) * (.42 + .22 * slow) + .5 * step(nose, .01, .1), 0, .75)
        white = (HAIR * (1 - bare[..., None]) + PINK * bare[..., None]) * stroke[..., None]
        out = up(coat) * (1 + .03 * fine[..., None]) * (1 - w[..., None]) + white * w[..., None]
        out = out.reshape(N, K, N, K, 3).mean((1, 3))
        # Nostrils as they were, and nothing outside the face.
        near = nd.gaussian_filter(nd.binary_dilation(m > .05, iterations=10).astype(np.float32), 1.5) * ins * (1 - step(nose, .12, .35).reshape(N, K, N, K).mean((1, 3)))
        full[Y0:Y0 + N, X0:X0 + N] = a * (1 - near[..., None]) + out * near[..., None]
        Image.fromarray((full + .5).clip(0, 255).astype(np.uint8)).save("/tmp/fo/" + b if "--try" in sys.argv else p, quality=93, comment=note + b"+blaze")
        print(b, "marking %.0f%% of the face" % (100 * (m > .5)[ins].mean())); done += 1
    print(done, "pictures")


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if x != "--try"])
