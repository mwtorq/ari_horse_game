"""Hair and horn in the horse's relief picture (B1984). Up close the coat was as smooth as plastic and the hooves were plain
cones. This adds to horse_coat_nor.jpg, which every coat shares: short hair along the lie of the coat (nose to tail over the
body, down the legs and the face), lying in small locks, and on the hoof walls the rings they grow in and fine lines
from the coronet down. The smaller copies of the picture even it out, so nothing glitters farther off.
A finished picture carries the note "grain" and is skipped. From unity/: python3 Tools/blender/coat_grain.py [out.jpg]"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from coat_socks import A, BOX, C, D
PICTURE = "Assets/Ranch/Art/Textures/horse_coat_nor.jpg"
HAIR, RINGS, LINES = .028, .16, .07                      # how steep each is, as a slope


def field(rng, n, sy, sx):
    q = nd.gaussian_filter(rng.normal(0, 1, (n, n)).astype(np.float32), (sy, sx), mode="wrap"); return q / q.std()


def slopes(h):
    gy, gx = np.gradient(h); k = np.sqrt((gx ** 2 + gy ** 2).mean()); return gx / k, gy / k


def main(out):
    im = Image.open(PICTURE)
    if b"grain" in im.info.get("comment", b""): print("already done"); return
    a = np.asarray(im.convert("RGB"), np.float32) / 127.5 - 1; n = a.shape[0]; rng = np.random.default_rng(1984); s = n / 2048
    yy, xx = np.mgrid[0:n, 0:n]; u, v = (xx + .5) / n, (yy + .5) / n; px, py = u * 1000, v * 1000
    # The hoof walls, and how far each place is from the coronet.
    hoof, far, round_ = np.zeros((n, n), bool), np.zeros((n, n), np.float32), np.zeros((n, n), np.float32)
    for g, (x0, y0, x1, y1) in enumerate(BOX, 1):
        box = (px >= x0 / 1.024) & (px < x1 / 1.024) & (py >= y0 / 1.024) & (py < y1 / 1.024)
        d = px - np.interp(py, A[:, 1], A[:, 0]) if g == 1 else px - np.interp(py - 13, A[:, 1], A[:, 0]) - 335 if g == 2 else \
            np.interp(px, *C.T) - py if g == 3 else py - np.interp(px, *D.T)
        at = box & (d > 0) & (d < 62); hoof |= at; far = np.where(at, d, far); round_ = np.where(at, py if g < 3 else px, round_)
    sole = (px < 80) & (py > 757); mouth = (px > 855) & (py > 255) & (py < 393); lids = (np.abs(px - 530) < 46) & (np.abs(py - 211) < 32)
    bald = nd.binary_dilation(sole | mouth | lids | hoof, iterations=int(4 * s))
    # Hair: strokes across the picture, or down it on the face and the front legs, wandering a little.
    wave = field(rng, n, n / 26, n / 26) * n / 130
    along = field(rng, n, .75 * s, 3.5 * s)          # only fine strokes: broad ones looked like carved wood
    flow, down = nd.map_coordinates(along, (yy + wave, xx), order=1, mode="wrap"), nd.map_coordinates(along.T, (yy, xx + wave), order=1, mode="wrap")
    turn = nd.gaussian_filter((((u > .68) & (v < .31)) | ((u > .845) & (v >= .31))).astype(np.float32), n / 120)
    (fx, fy), (dx, dy) = slopes(flow), slopes(down); gx, gy = fx * (1 - turn) + dx * turn, fy * (1 - turn) + dy * turn
    nose = np.exp(-(((u - .84) / .09) ** 2 + ((v - .03) / .05) ** 2))                     # fine, short hair at the muzzle
    k = HAIR * (1 - nd.gaussian_filter(bald.astype(np.float32), 2 * s)) * (1 - .6 * nose)
    gx, gy = gx * k, gy * k
    # Horn: uneven rings, and lines from the coronet down.
    wander = 1.6 * np.sin(round_ / 17) + field(rng, n, 30 * s, 30 * s)
    t = np.arange(0, 80, .05); ring = np.interp(far + wander, t, nd.gaussian_filter1d(rng.normal(0, 1, len(t)), 32) * 6)
    line = np.interp(round_, np.arange(0, 1000, .5), nd.gaussian_filter1d(rng.normal(0, 1, 2000), 1.1) * 2) * (1 + .3 * field(rng, n, 9 * s, 9 * s))
    m = nd.gaussian_filter(nd.binary_erosion(hoof, iterations=max(1, int(2 * s))).astype(np.float32), 1.2 * s)
    for h, much in ((ring, RINGS), (line, LINES)):
        y, x = np.gradient(nd.gaussian_filter(h, .6 * s)); q = np.sqrt((x ** 2 + y ** 2)[m > .9].mean()); gx, gy = gx + np.clip(x / q, -3, 3) * much * m, gy + np.clip(y / q, -3, 3) * much * m
    z = np.maximum(a[..., 2], .2); a[..., 0] -= gx * z; a[..., 1] += gy * z
    a /= np.linalg.norm(a, axis=2, keepdims=True)
    Image.fromarray(((a + 1) * 127.5 + .5).clip(0, 255).astype(np.uint8)).save(out, quality=92, subsampling=0, comment=b"grain"); print(out, "hoof wall %.1f%%" % (100 * hoof.mean()))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else PICTURE)
