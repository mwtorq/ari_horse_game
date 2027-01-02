"""Solid coats with the life of real hair (B1984). Seen side by side, the bays, chestnuts, duns, palominos and grays were
one even tone with no hair in it, like a molded toy; every one had the same dark smudge on the gaskin and hock, left
from the pinto picture they were all colored from, and a hard line where the leg joins the body. This repaints them in
place:
- legs: the color at each height is the same all the way around, and runs into the body's color at the top, so the
  smudges and the joining line go; black points and white socks stay
- the picture's padding beside each piece takes the piece's own edge color, so no dark line follows a seam
- shape: a little deeper in the hollows and creases, lighter on each muscle, paler and duller underneath
- fine strokes along the lie of the coat (black_coat_form.hair), fainter on pale coats
- very strong orange and red calmed to the brown-red of real chestnuts and bays
Black coats have their own script (black_coat_form.py). The leopard spots, the two soft pintos and the black pinto get only padding, shape, strokes and even joins.
A finished picture carries the note "life" and is skipped, so run this after any script that writes a coat picture,
then paint_hooves.py and coat_lift.py.   python3 Tools/blender/coat_life.py [picture ...]   (run from unity/)"""
import json, glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from black_coat_form import COATS, hair, step

BLACK = {os.path.basename(c[0]) for c in COATS}
MARKED = ("piebald", "coat_diff", "leopard", "arabian_gray", "pinto_icelandic")
SMUDGES = ((.125, .45, .085), (.14, .735, .085), (.57, .43, .06), (.56, .745, .06))      # x, y, size in the picture
MAPS, STROKES, JOINS = {}, {}, {}


def maps(n):
    if n not in MAPS:
        get = lambda k: np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_%s.png" % k)).convert("L").resize((n, n), Image.BILINEAR), np.float32) / 255
        up, hg, ao, cu = get("up"), get("height"), get("ao"), get("curve")
        cov = nd.binary_erosion((cu > .04) | (hg > .02), iterations=max(1, n // 200))
        iy, ix = nd.distance_transform_edt(~cov, return_indices=True)[1]
        # The model's own pieces in the picture (paint_coat_seams.png, white inside a piece): how far each point is from
        # the edge of its piece, and which piece is the head. The head and the body nearly touch there.
        inside = np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).resize((n, n), Image.BILINEAR)) > 200
        far = (nd.distance_transform_edt(inside) / n).astype(np.float32)
        lab = nd.label(inside)[0]; head = nd.binary_dilation(lab == lab[int(.15 * n), int(.84 * n)], iterations=3)
        MAPS[n] = [nd.gaussian_filter(m[iy, ix], n / 340) for m in (up, hg, ao, cu)] + [cov, iy, ix, far, head]
        JOINS[n] = lab, np.array(json.load(open(os.path.join(HERE, "data", "paint_coat_joins.json"))))
    return MAPS[n]


def even_joins(a, white, skip):
    """Two pieces that meet on the horse get the same color where they meet: each takes half of the difference, fading out
    over a tenth of the picture. Joins between a white marking and the coat are left alone,
    and so are those in `skip` (the legs, which are matched by height)."""
    n = a.shape[0]; lab, P = JOINS[n]
    near = np.dstack([nd.gaussian_filter(a[..., c], n / 200) for c in range(3)])
    q = np.clip((P * n).astype(int), 0, n - 1); ax, ay, bx, by = q.T
    for (sx, sy), (tx, ty) in (((ax, ay), (bx, by)), ((bx, by), (ax, ay))):
        d = np.log(np.maximum(near[ty, tx], .02)) - np.log(np.maximum(near[sy, sx], .02))
        ok = (np.abs(white[sy, sx] - white[ty, tx]) < .15) & (np.abs(d).max(1) < .9) & ~skip[sy, sx] & ~skip[ty, tx]
        if (sx is ax): D = np.zeros((n, n, 3), np.float32); H = np.zeros((n, n), np.float32)
        np.add.at(D, (sy[ok], sx[ok]), d[ok] / 2); np.add.at(H, (sy[ok], sx[ok]), 1)
    out = a.copy(); piece = nd.grey_dilation(lab, size=(9, 9))
    for i in range(1, lab.max() + 1):
        m = piece == i; h = np.where(m, H, 0)
        if h.sum() < 4: continue
        w = nd.gaussian_filter(h, n / 50) + 1e-9; fade = np.exp(-(nd.distance_transform_edt(h == 0) / (.07 * n)) ** 2)
        add = np.dstack([nd.gaussian_filter(np.where(m, D[..., c], 0), n / 50) / w for c in range(3)])
        out = np.where(m[..., None], a * np.exp(add * fade[..., None]), out)
    return np.clip(out, 0, 1)


def life(path):
    im = Image.open(path).convert("RGB"); name = os.path.basename(path); n = im.size[0]
    if im.info.get("comment", b"").split(b"+")[0] == b"life" or name in BLACK: return False
    marked = any(w in name for w in MARKED)
    a = np.asarray(im, np.float32) / 255
    up, hg, ao, cu, cov, iy, ix, far, head = maps(n)
    a = a[iy, ix]
    if not marked:                                         # some pictures have a thin dark line along every piece edge
        jy, jx = nd.distance_transform_edt(far < .0045, return_indices=True)[1]; a = a[jy, jx]
    y, x = np.mgrid[0:n, 0:n] / n
    body = cov & (y > .2) & (y < .9) & (x < .8) & (hg > .55)
    base = np.median(a[body], axis=0); sat = (base.max() - base.min()) / base.max(); lum = a @ np.array([.30, .59, .11], np.float32)
    lo = a.min(-1); chroma = (a.max(-1) - lo) / np.maximum(a.max(-1), .02)
    # White markings: pale and colorless on a horse that is neither.
    white = step(lum, .50, .64) * (1 - step(chroma, .16, .30)) if sat > .22 else np.zeros((n, n), np.float32)
    white = nd.gaussian_filter(white.astype(np.float32), n / 700)
    if not marked:
        # The hind legs are the two pieces at the top left, the front legs the column on the right. Each leg meets the
        # body at a height of about 0.46 (of 1, the withers' top); the body's own ends there are beside them on the horse.
        fore, hind = (x > .852) & (y > .385), (y < .2) & (x < .69)
        legs = fore | hind
        near_fore, near_hind = ~legs & ~head & (x < .42), ~legs & ~head & (x >= .42)
        own = (1 - white) * cov
        def soften(s):
            den = np.maximum(nd.gaussian_filter(own, s), 1e-3)
            return np.dstack([nd.gaussian_filter(a[..., c] * own, s) / den for c in range(3)])
        low, close = soften(n / 60), soften(n / 220)
        W = np.array([.30, .59, .11]); bins = np.linspace(0, 1, 52); target = low.copy()
        for leg, body_end in ((fore, near_fore), (hind, near_hind)):
            join = body_end & cov & (hg > .50) & (hg < .66) & (ao > .5) & (white < .1)
            top = np.median(low[join], axis=0) if join.sum() > 50 else base
            m = leg & cov & (white < .2) & (hg > .035) & (hg < .44); idx = np.digitize(hg, bins)
            col = np.full((len(bins) + 1, 3), np.nan)
            for b in range(len(bins) + 1):
                k = m & (idx == b)
                if k.sum() > 30: col[b] = np.median(low[k], axis=0)
            ok = np.flatnonzero(~np.isnan(col[:, 0]))
            if len(ok) < 4: continue
            col = np.stack([np.interp(np.arange(len(col)), ok, col[ok, c]) for c in range(3)], 1)
            L = col @ W; foot = np.median(col[3:9], axis=0)
            if foot @ W > .5 * (top @ W):                  # a leg of the body's color: one even run from fetlock to body
                col = np.stack([np.interp(np.linspace(0, 1, len(col)), [.08, .42], [foot[c], top[c]]) for c in range(3)], 1)
            else:                                          # black points: dark to the knee or hock, then up into the body
                knee = .30 if leg is fore else .33
                f = step(np.linspace(0, 1, len(col)), knee - .10, knee + .11)[:, None]
                col = np.minimum(col[3:9].mean(0), col[6:14].mean(0)) * (1 - f) + top * f
            want = np.stack([np.interp(hg, np.linspace(0, 1, len(col)), col[:, c]) for c in range(3)], -1)
            want = want * (1 - step(hg, .40, .45))[..., None] + top * step(hg, .40, .45)[..., None]
            target = np.where((leg | body_end)[..., None], want, target)
        # Dark smudges at the base of the neck and on the hip, left from the pinto's own shading: the body around
        # them is carried across. (Not on dappled coats, whose dapples would go with them.)
        if "dapple" not in name:
            spot = sum(np.exp(-((((x - cx) / r) ** 2 + ((y - cy) / r) ** 2) ** 2)) for cx, cy, r in SMUDGES)
            spot = np.clip(spot, 0, 1).astype(np.float32); keep = own * (1 - spot) ** 3
            den = np.maximum(nd.gaussian_filter(keep, n / 16), 1e-3)
            across = np.dstack([nd.gaussian_filter(a[..., c] * keep, n / 16) / den for c in range(3)])
            k = (spot * (1 - white) * ~legs)[..., None]
            a = a * (1 - k) + np.clip(a * np.clip(across / np.maximum(close, .03), .5, 2.5), 0, 1) * k
        w = np.where(legs, 1.0, (~head) * (1 - step(hg, .50, .66)))
        edge = step(far, .003, .02)
        grain = (1 + np.clip(lum / np.maximum(close @ W, .02) - 1, -.045, .045) * edge)[..., None]
        k = (w * (1 - white))[..., None]; a = a * (1 - k) + target * grain * k
    if "leopard" in name:                                  # the same gray smudge, between the spots of a white coat
        own = ((lum > .42) & cov).astype(np.float32); own = nd.binary_erosion(own > 0, iterations=max(1, n // 300)).astype(np.float32)
        den = np.maximum(nd.gaussian_filter(own, n / 50), 1e-3); pale = np.median(a[body & (own > 0)], axis=0)
        low = np.dstack([nd.gaussian_filter(a[..., c] * own, n / 50) / den for c in range(3)])
        k = (step(lum, .36, .50) * np.clip(den * 4, 0, 1))[..., None]
        a = a * (1 - k) + np.clip(a * np.clip(pale / np.maximum(low, .1), 1, 1.8), 0, 1) * k
    a = even_joins(a, white, np.zeros_like(cov) if marked else legs)
    shape = np.clip(1 + .9 * (cu - .65), .84, 1.12) * (.80 + .20 * np.clip(ao / .88, 0, 1) ** .8)
    rest = np.median(shape[cov & (hg > .36) & (hg < .5)])
    shape = rest + (shape - rest) * step(far, .004, .05)     # no edge where two pieces meet
    under = (1 - step(up, .15, .48)) * step(hg, .30, .55)
    pale = step(base @ (.30, .59, .11), .42, .70)
    st = STROKES.setdefault(n, hair(n)) - 1
    drift = nd.gaussian_filter(np.random.default_rng(len(name)).standard_normal((n, n)), n / 14, mode="wrap"); drift /= drift.std()
    tone = shape * (1 + .07 * under - .05 * step(up, .6, .95) + .022 * drift) * (1 + st * (.25 - .13 * pale))
    # Near the edge of each piece the tone runs to one value, so the head and neck agree where they meet.
    edge = step(far, .004, .05); tone = rest * (1 - edge) + tone * edge
    k = (1 - .6 * white)[..., None]; a = a * (1 - k) + a * tone[..., None] * k
    g = (a @ np.array([.30, .59, .11], np.float32))[..., None]; c = (a.max(-1) - a.min(-1)) / np.maximum(a.max(-1), .02)
    calm = (.24 * step(c, .52, .85) + .05 * under)[..., None]
    a = a * (1 - calm) + g * calm
    Image.fromarray((np.clip(a, 0, 1) * 255 + .5).astype(np.uint8)).save(path, quality=92, comment=b"life")
    return True


if __name__ == "__main__":
    todo = sys.argv[1:] or sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg") + glob.glob("Assets/Ranch/Art/Textures/horse_coat_*.jpg"))
    todo = [p for p in todo if not p.endswith(("_nor.jpg", "_ms.jpg", "_ao.jpg"))]
    done = [os.path.basename(p) for p in todo if life(p)]
    print("RESULT", len(done), "of", len(todo), "coat pictures repainted")
