"""White socks and stockings as hair (B1984). Their tops were blurred staircases, as if the leg had been dipped in paint.
This keeps each sock's height and slant, and ends it in short hairs that lie down the leg, the same all the way round.
Legs that are white to the body, grays and spotted coats are left alone. A finished picture carries "+socks" in its note
and is skipped. Run after coat_blaze.py, from unity/: python3 Tools/blender/coat_socks.py

    python3 Tools/blender/coat_socks.py --uneven        the very last painting step, after coat_horn.py (note "+uneven")
gives every leg its own edge: a little higher or lower, slanting, and on tall stockings rising to a point, where all four
had stopped in a level ring at one height."""
import glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
SKIP = ("gray", "lipizzaner", "leopard", "blanket", "white", "silverdapple")
BOX = ((0, 0, 360, 208), (348, 10, 712, 222), (862, 400, 1024, 713), (862, 711, 1024, 1024))
# The coronet on each leg (paint_hooves.py), in thousandths of the picture: everything past it is hoof.
A = np.array([(296, 8), (301, 16), (318, 33), (331.5, 70), (321.5, 115), (308, 150), (292, 172), (288, 178)], float)
C = np.array([(838, 457), (848, 450), (874, 431), (910, 416), (943, 413.6), (970, 422), (992, 438), (1000, 446)])
D = np.array([(838, 934), (854.7, 947), (877, 960.7), (904, 970.8), (942.7, 977), (973, 970), (990.7, 950), (1000, 940)])
BINS = 72


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def uneven(e, foot, rng):
    """How much higher or lower the edge goes, round the leg."""
    tall = step(float(np.median(e - foot)), .09, .30); way = np.arange(BINS) / BINS * 2 * np.pi
    off = lambda phi: np.abs((way - phi + np.pi) % (2 * np.pi) - np.pi)
    phi = rng.uniform(0, 2 * np.pi); tip = phi + rng.normal(0, .5)
    d = rng.uniform(-.25, 1) * .05 * tall + rng.uniform(.006, .010 + .026 * tall) * np.cos(way - phi)
    d += rng.uniform(.3, 1) * .085 * tall * np.exp(-(off(tip) / rng.uniform(.35, .65)) ** 2)
    d += rng.uniform(.2, 1) * .022 * tall * np.exp(-(off(tip + rng.uniform(1.8, 4.2)) / .3) ** 2)
    return np.clip(d, np.minimum(0, foot + .03 - e), .60 - e)


def main(only, tag=b"+socks"):
    m = np.load(os.path.join(HERE, "data", "paint_coat_legs.npz")); done = 0
    for p in sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg")):
        b = os.path.basename(p)
        if only and b not in only or any(k in b for k in SKIP): continue
        im = Image.open(p); note = im.info.get("comment", b"")
        if tag in note or tag == b"+uneven" and b"+socks" not in note or im.size != (1024, 1024): continue
        full = np.asarray(im.convert("RGB"), np.float32).copy(); rng = np.random.default_rng(sum(map(ord, b))); tops = []
        for g, (x0, y0, x1, y1) in enumerate(BOX, 1):
            cut = lambda q: q[y0 * 2:y1 * 2, x0 * 2:x1 * 2]
            on, h, t = cut(m["leg"]) == g, nd.gaussian_filter(cut(m["high"]).astype(np.float32), .7) / 1000, cut(m["turn"]) / 256 * BINS
            a = nd.zoom(full[y0:y1, x0:x1], (2, 2, 1), order=1, mode="nearest", grid_mode=True)
            yy, xx = (np.mgrid[y0 * 2:y1 * 2, x0 * 2:x1 * 2] + .5) / 2.048
            hoof = xx > np.interp(yy, A[:, 1], A[:, 0]) - 2 if g == 1 else xx > np.interp(yy - 13, A[:, 1], A[:, 0]) + 335 if g == 2 else \
                yy < np.interp(xx, *C.T) + 2 if g == 3 else yy > np.interp(xx, *D.T) - 2
            L = a.mean(2); sat = (a.max(2) - a.min(2)) / np.maximum(a.max(2), 1)
            raw = step(L, 95, 165) * (1 - step(sat, .30, .45)); leg = on & ~hoof
            # How high the white reaches, round the leg.
            k = t.astype(int) % BINS; top, foot = np.full(BINS, np.nan), np.full(BINS, np.nan)
            for i in range(BINS):
                q = leg & (k == i)
                if q.sum() < 30: continue
                foot[i] = h[q].min(); z = np.arange(foot[i], .8, .006)
                n = np.histogram(h[q], np.r_[z, z[-1] + .006])[0]; s = np.histogram(h[q], np.r_[z, z[-1] + .006], weights=raw[q])[0]
                f = nd.median_filter(np.where(n > 0, s / np.maximum(n, 1), 1), 5); pale = np.nonzero(f[:11] > .5)[0]     # brown showed between some socks and the hoof
                dark = np.nonzero((f < .5) & (np.arange(len(f)) > (pale[0] if len(pale) else -1)))[0]; top[i] = z[dark[0]] if len(dark) else .8
            if np.isnan(top).any():
                i = np.arange(BINS); ok = ~np.isnan(top)
                if ok.sum() < BINS / 2: continue
                top, foot = (np.interp(i, i[ok], q[ok], period=BINS) for q in (top, foot))
            if (top - foot > .012).mean() < .3: continue                       # no sock
            if (top > .62).any():                                              # white to the body, or a pinto's patch
                tops.append("-"); continue
            e = nd.gaussian_filter1d(nd.median_filter(top, 9, mode="wrap"), 4, mode="wrap"); e = np.where(nd.median_filter(top - foot, 9, mode="wrap") < .012, np.minimum(e, foot), e); e = nd.gaussian_filter1d(e, 2, mode="wrap")
            was = np.interp(t, np.arange(BINS + 1) - .0, np.r_[e, e[0]])
            if tag == b"+uneven": e = e + uneven(e, foot, rng)
            edge = np.interp(t, np.arange(BINS + 1) - .0, np.r_[e, e[0]])
            along = (lambda s, c: (c, s)) if g < 3 else (lambda s, c: (s, c))          # the leg lies across the picture, or down it
            def noise(s, c): q = nd.gaussian_filter(rng.normal(0, 1, h.shape), along(s, c), mode="wrap"); return q / q.std()
            fine, mid, slow = noise(7, .8), noise(12, 2.2), noise(16, 11)
            w = step(edge + .0034 * fine + .0024 * mid + .0035 * slow - h, -.0045, .0045)
            # Clean coat above and clean white below, carried over the old blurred edge.
            near = nd.binary_dilation((raw > .08) & (raw < .92) & leg, iterations=5) | ((raw > .5) != (w > .5)) & leg
            def fill(ok):
                i = nd.distance_transform_edt(~ok, return_distances=False, return_indices=True)
                return nd.gaussian_filter(a[i[0], i[1]], (2.5, 2.5, 0))
            brown, white = leg & (raw < .05) & ~nd.binary_dilation(raw > .12, iterations=7), leg & (raw > .95) & ~nd.binary_dilation(raw < .85, iterations=5)
            if brown.sum() < 50: continue
            pale = fill(white) if white.sum() > 400 else np.full(a.shape, (212, 206, 196), np.float32)
            out = fill(brown) * (1 + .03 * fine[..., None]) * (1 - w[..., None]) + pale * (1 + (.022 * fine + .014 * mid)[..., None]) * w[..., None]
            band = (np.abs(h - edge) < .035) | (near & (np.abs(h - edge) < .09)) | nd.binary_dilation((raw < .6) & (h < edge - .01) & leg, iterations=5)
            band |= (h > np.minimum(edge, was) - .025) & (h < np.maximum(edge, was) + .025) & (np.abs(edge - was) > .002) & leg
            mix = nd.gaussian_filter(band.astype(np.float32), 2.5) * on * (1 - nd.gaussian_filter(hoof.astype(np.float32), 1))
            a = a * (1 - mix[..., None]) + out * mix[..., None]
            n = a.reshape(y1 - y0, 2, x1 - x0, 2, 3).mean((1, 3)); u = mix.reshape(y1 - y0, 2, x1 - x0, 2).max((1, 3))[..., None] > 0
            full[y0:y1, x0:x1] = np.where(u, n, full[y0:y1, x0:x1]); tops.append("%.0f" % (100 * np.median(e)))
        if not [x for x in tops if x != "-"]: continue
        Image.fromarray((full + .5).clip(0, 255).astype(np.uint8)).save(("/tmp/bn/Breeds/Art/Textures/" if "--try" in sys.argv else os.path.dirname(p) + "/") + b, quality=93, comment=note + tag)
        print(b, "socks to", ", ".join(tops), "cm"); done += 1
    print(done, "pictures")


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if not x.startswith("--")], b"+uneven" if "--uneven" in sys.argv else b"+socks")
