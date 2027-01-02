"""Golden coats without a green cast (B1984). Under the blue light of the sky the yellowest palominos, duns and buckskins looked
greenish; real ones are the color of a gold coin. This turns their yellow a few degrees toward orange, as on the Paso Fino's
palomino, which looked right, and leaves white hair, black points, hooves and every other coat alone. A finished picture carries
"+warm" in its note and is skipped. Run last, from unity/: python3 Tools/blender/coat_warm.py [--try]"""
import glob, os, sys
import numpy as np
from PIL import Image

SKIP, MOST = ("gray", "pinto", "piebald", "diff", "leopard", "blanket", "white", "lipizzaner", "silverdapple", "grulla", "black"), 33.5


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def hue(a):
    hi, lo = a.max(2), a.min(2); d = np.maximum(hi - lo, 1e-3)                 # only red over green over blue matters here
    return np.where((a[..., 0] >= a[..., 1]) & (a[..., 1] >= a[..., 2]), 60 * (a[..., 1] - lo) / d, -1), d / np.maximum(hi, 1)


def main():
    for p in sorted(glob.glob("Assets/*/Art/Textures/horse_coat_*.jpg")):
        b = os.path.basename(p)
        if any(k in b for k in SKIP): continue
        im = Image.open(p); note = im.info.get("comment", b"")
        if b"+warm" in note or im.mode != "RGB": continue
        a = np.asarray(im, np.float32); n = a.shape[0]; h, s = hue(a)
        y0, y1, x0, x1 = (int(q * n) for q in (.29, .74, .04, .64)); body = (s > .25) & (h > 0); body[:y0] = body[y1:] = False; body[:, :x0] = body[:, x1:] = False
        if body.mean() < .1: continue
        was = float(np.median(h[body]))
        if was < MOST: continue
        aim = 31 if np.median(s[body]) > .48 else 33                          # a pale one turned pinkish at 31
        w = step(s, .12, .28) * step(a.max(2), 60, 100) * (h > 24); yy, xx = np.mgrid[0:n, 0:n] / n
        w[(xx < .08) & (yy > .757)] = 0                                         # soles
        to = h - (was - aim) * w * step(h, 24, 30); hi, lo = a.max(2), a.min(2); out = a.copy()
        out[..., 1] = np.where(w > 0, lo + (hi - lo) * to / 60, a[..., 1])
        gain = (a @ (.3, .59, .11)) / np.maximum(out @ (.3, .59, .11), 1); out *= gain[..., None]      # as bright as before
        Image.fromarray((out + .5).clip(0, 255).astype(np.uint8)).save("/tmp/bn/" + p[7:] if "--try" in sys.argv else p, quality=93, comment=note + b"+warm")
        print(b, "hue %.0f -> %.0f" % (was, np.median(hue(out)[0][body])))


if __name__ == "__main__":
    main()
