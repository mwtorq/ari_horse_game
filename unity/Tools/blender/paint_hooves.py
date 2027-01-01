"""Hooves of horn on every coat picture (B1984). The coat painters colored the whole lower leg, hoof included, so a
chestnut's hooves were chestnut hair and a black horse's legs ran into the ground without a hoof. This paints the four
hoof walls (and soles) of each picture with the PaintHorse layout, in place:
- color from the leg above it, as in life: pale horn under a white leg, slate brown under a dark one, between under
  red or dun hair; striped on spotted horses
- growth rings along the coronet, fine grain down the wall, a scuffed paler edge at the ground
- the soft pale band and the thin dark line where hair meets horn
The wall's own relief is already in horse_coat_nor.jpg, which is where the coronet lines below were read from.
Each hoof is painted afresh from the leg's color, so running it again changes almost nothing.
Run from unity/: python3 -I Tools/blender/paint_hooves.py [picture ...]     after any script that writes a coat picture."""
import glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

# The coronet on each hoof, in thousandths of the picture from its top left, and the side its wall lies on.
A = [(296, 8), (301, 16), (318, 33), (331.5, 70), (321.5, 115), (308, 150), (292, 172), (288, 178)]
HOOVES = [
    (A, (1, 0), (292, 0, 352, 183)),
    ([(x + 337, y + 13) for x, y in A], (1, 0), (628, 12, 690, 186)),
    ([(838, 457), (848, 450), (874, 431), (910, 416), (943, 413.6), (970, 422), (992, 438), (1000, 446)], (0, -1), (838, 393, 1000, 460)),
    ([(838, 934), (854.7, 947), (877, 960.7), (904, 970.8), (942.7, 977), (973, 970), (990.7, 950), (1000, 940)], (0, 1), (838, 934, 1000, 1000)),
]
# The next piece of the coat begins here beside the first two hooves: x of the border at some heights.
EDGE = ([0, 24, 70, 81, 129, 153, 185], [341, 341, 350, 350, 345, 336, 325])
SOLES = [(41, 792, 31, 28), (53, 845, 30, 28), (39, 904, 30, 32), (40, 965, 30, 32)]
HEIGHT = 24.0                                            # coronet to ground, in the same thousandths
PALE, MID, DARK = np.array([.60, .52, .42]), np.array([.37, .315, .26]), np.array([.210, .186, .168])
SPOTTED = ("appaloosa", "knabstrupper", "leopard")


def smooth(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def line(pts):
    """The coronet as evenly spaced points, rounded at its corners."""
    p = np.array(pts, float); s = np.r_[0, np.cumsum(np.hypot(*np.diff(p, axis=0).T))]
    q = np.arange(0, s[-1], .5); c = np.stack([np.interp(q, s, p[:, k]) for k in (0, 1)], 1)
    return nd.gaussian_filter1d(c, 5, axis=0, mode="nearest"), q


def paint(path):
    im = Image.open(path).convert("RGB"); N = im.size[0]
    a = np.asarray(im).astype(float) / 255; out = a.copy(); rng = np.random.default_rng(len(os.path.basename(path)) * 7)
    k = N / 1000; tones = []
    spotted = any(w in path for w in SPOTTED)
    for pts, (dx, dy), (x0, y0, x1, y1) in HOOVES:
        c, q = line(pts)
        ix0, iy0, ix1, iy1 = [int(v * k) for v in (x0, y0, x1, y1)]
        yy, xx = np.mgrid[iy0:min(iy1, N), ix0:min(ix1, N)]; P = np.stack([(xx + .5) / k, (yy + .5) / k], -1)
        d2 = ((P[:, :, None, :] - c[None, None, ::4]) ** 2).sum(-1); near = d2.argmin(-1) * 4
        d = np.sqrt(d2.min(-1)); s = q[near]
        # Which side of the coronet: along its own normal, turned toward the wall.
        t = np.gradient(c, axis=0); n = np.stack([-t[:, 1], t[:, 0]], 1); n /= np.linalg.norm(n, axis=1, keepdims=True)
        if n[len(n) // 2] @ (dx, dy) < 0: n = -n
        side = ((P - c[near]) * n[near]).sum(-1); d = np.where(side >= 0, d, -d)
        # The leg's own color just above the coronet.
        up = (d < -3) & (d > -9); leg = np.median(a[iy0:iy1, ix0:ix1][up], axis=0) if up.any() else np.array([.2] * 3)
        lum = leg @ (.30, .59, .11); sat = leg.max() - leg.min()
        white = smooth(lum - .6 * sat, .40, .60); mid = smooth(lum, .16, .36)
        horn = DARK * (1 - mid) + MID * mid; horn = horn * (1 - white) + PALE * white; tones.append(horn)
        h = np.clip(d / HEIGHT, 0, 1)
        wander = nd.gaussian_filter1d(rng.standard_normal(len(q) + 8), 14)[near]; wander = wander / (wander.std() + 1e-6) * .5
        rings = sum(w * np.sin(f * (d + wander) + ph) for f, w, ph in ((1.05, .5, .3), (1.9, .3, 2.1), (.55, .5, 1.2)))
        g1 = rng.standard_normal(len(q) + 8); grain = (nd.gaussian_filter1d(g1, 1.0) * 1.6 + nd.gaussian_filter1d(g1[::-1], 4) * 2.2)[near]
        blot = nd.gaussian_filter(rng.standard_normal(d.shape), 5 * k); blot /= blot.std()
        fine = nd.gaussian_filter(rng.standard_normal(d.shape), .6); fine /= fine.std()
        tone = 1 + .050 * rings + .055 * grain + .05 * blot + .035 * fine
        tone *= 1.05 - .10 * smooth(h, .1, .6) + .16 * smooth(h, .72, 1.0)
        col = horn[None, None] * tone[..., None]
        if spotted:                                       # spotted horses have striped hooves
            st = nd.gaussian_filter1d(rng.standard_normal(len(q) + 8), 7); st = smooth(st / st.std(), -.1, .5)[near][..., None]
            col = col * (1 - st) + (PALE * .95 * tone[..., None]) * st
        dust = smooth(h + .12 * blot, .55, 1.05)[..., None] * .30
        col = col * (1 - dust) + np.array([.50, .43, .34]) * dust
        band = np.exp(-((d - 2.0) / 1.5) ** 2)[..., None] * .28   # the soft new horn under the hair
        col = col * (1 - band) + (horn * .55 + PALE * .45) * band
        col *= (1 - .38 * np.exp(-((d - .1) / .75) ** 2))[..., None]
        m = smooth(d + .5 * fine, -.5, .7)[..., None]           # hair tips break the edge
        if dx: m = m * (P[..., 0] < np.interp(P[..., 1] - (13 if x0 > 500 else 0), *EDGE) + (337 if x0 > 500 else 0))[..., None]
        box = out[iy0:iy0 + d.shape[0], ix0:ix0 + d.shape[1]]; box[:] = box * (1 - m) + np.clip(col, 0, 1) * m
    yy, xx = np.mgrid[0:N, 0:int(90 * k)]
    for (cx, cy, rx, ry), horn in zip(SOLES, tones):
        r = np.hypot((xx / k - cx) / rx, (yy / k - cy) / ry); m = (1 - smooth(r, 1.0, 1.08))[..., None]
        b = out[:, :xx.shape[1]]; b[:] = b * (1 - m) + np.clip(horn * .72 * (1 + .25 * smooth(r, .75, 1)[..., None]), 0, 1) * m
    Image.fromarray((np.clip(out, 0, 1) * 255 + .5).astype(np.uint8)).save(path, quality=92, comment=im.info.get("comment", b""))
    return [np.round(t, 2).tolist() for t in tones]


if __name__ == "__main__":
    todo = sys.argv[1:] or sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg") + glob.glob("Assets/Ranch/Art/Textures/horse_coat_*.jpg"))
    todo = [p for p in todo if not p.endswith(("_nor.jpg", "_ms.jpg", "_ao.jpg"))]
    for p in todo: print(os.path.basename(p), paint(p)[0])
    print("RESULT", len(todo), "coat pictures")
