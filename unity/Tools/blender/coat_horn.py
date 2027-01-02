"""Hooves up close (B1984). The horn's rings and lines were painted in color, and in so small a part of the picture they made
a checkered blur; the relief picture carries them now (coat_grain.py), so the color here is evened to soft, broad changes. Under
white legs a thin brown sliver, left from the coat below the sock, ran between hair and horn in a saw-toothed line: it is
white hair now, and the edge between the two is soft. A finished picture carries "+horn" in its note and is skipped.
Run last, from unity/: python3 Tools/blender/coat_horn.py [picture ...]"""
import glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from coat_socks import A, BOX, C, D
from paint_hooves import EDGE


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def main(only):
    done = 0
    for p in sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg") + glob.glob("Assets/Ranch/Art/Textures/horse_coat_*.jpg")):
        b = os.path.basename(p); im = Image.open(p); note = im.info.get("comment", b"")
        if only and b not in only or b"+horn" in note or b"soles" not in note or im.mode != "RGB": continue
        a = np.asarray(im, np.float32).copy(); n = a.shape[0]; k = n / 1000; rng = np.random.default_rng(5)
        ins = np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).convert("L").resize((n, n), Image.BILINEAR)) > 128
        lab = nd.label(ins)[0]; near_ = nd.distance_transform_edt(lab == 0, return_distances=False, return_indices=True); piece = lab[near_[0], near_[1]]      # each gap goes to the piece beside it
        for g, (x0, y0, x1, y1) in enumerate(BOX, 1):
            s = np.s_[int(y0 * n / 1024):int(y1 * n / 1024), int(x0 * n / 1024):int(x1 * n / 1024)]; q = a[s]
            yy, xx = np.mgrid[s]; px, py = (xx + .5) / k, (yy + .5) / k
            d = px - np.interp(py, A[:, 1], A[:, 0]) if g == 1 else px - np.interp(py - 13, A[:, 1], A[:, 0]) - 337 if g == 2 else \
                np.interp(px, *C.T) - py if g == 3 else py - np.interp(px, *D.T)
            end = (np.interp(py - (13 if g == 2 else 0), *EDGE) + (337 if g == 2 else 0) - px) if g < 3 else 60 - d      # the next piece of the coat
            wall = (d > 1.5) & (end > 1) & (d < 62)
            if wall.sum() < 200: continue
            w = wall.astype(np.float32); blur = lambda z, r: nd.gaussian_filter(z, (r * k, r * k, 0)) / (nd.gaussian_filter(w, r * k)[..., None] + 1e-6)
            soft = blur(q * w[..., None], 2.6); near = blur(q * w[..., None], .8)
            horn = soft + .45 * (near - soft)
            leg = (d < -5) & (d > -14); L = q.mean(2); pale = L[leg] > 150
            hair = q
            if leg.any() and pale.mean() > .6:
                good = (d < -1) & (L > 150) & (d > -16); i = nd.distance_transform_edt(~good, return_distances=False, return_indices=True)
                fill = nd.gaussian_filter(q[i[0], i[1]], (1.2 * k, 1.2 * k, 0))
                v = ((d > -7) & (L < 165)).astype(np.float32); v = nd.gaussian_filter(nd.binary_dilation(v, iterations=1).astype(np.float32), .6 * k) * step(d, -9, -6)
                hair = q * (1 - v[..., None]) + fill * v[..., None]
            fringe = nd.gaussian_filter(rng.normal(0, 1, d.shape), .8 * k); fringe /= fringe.std()
            m = step(d + .35 * fringe, -.2, 2.0)[..., None]                                        # hair tips over the horn
            inner = nd.distance_transform_edt(~wall, return_distances=False, return_indices=True); horn = np.where(wall[..., None], horn, horn[inner[0], inner[1]])
            out = hair * (1 - m) + horn * m
            own = piece[s]; main_ = np.bincount(own[wall & (d < 12)]).argmax()                      # the line runs on past the hoof, over the inside of the forearm: never paint there
            use = ((d > -9) & (end > .3) & (d < 62) & (own == main_)).astype(np.float32)[..., None]
            a[s] = q * (1 - use) + out * use
        Image.fromarray((a + .5).clip(0, 255).astype(np.uint8)).save(p, quality=93, comment=note + b"+horn"); done += 1
    print(done, "pictures")


if __name__ == "__main__":
    main(sys.argv[1:])
