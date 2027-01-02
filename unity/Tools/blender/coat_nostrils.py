"""Dark nostrils (B1984). Pale horses and white faces had the inside of the nostrils painted as white as the nose, so up
close they read as pearls set in the muzzle. A nostril is a hole lined with dark skin, whatever the coat. The shape comes from
the model: data/paint_coat_nostrils.png holds how deep the dent is, for the part of the picture given by BOX (of 4096).
Pictures whose nostrils are dark already are left alone. A finished picture carries "+nose" in its note and is skipped.
Run after coat_white.py and before coat_blaze.py, from unity/:
python3 Tools/blender/coat_nostrils.py"""
import glob, os, sys
import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
BOX = (3200, 60, 3640, 310)
DARK = np.array([40, 27, 25], np.float32)                   # the lining, in shade
RIM = np.array([.66, .54, .52], np.float32)                 # bare skin at the edge of a white nose: thin hair, pink under it
PALE = 48                                                   # of 255: a nostril lighter than this is repainted


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def main(only):
    deep = Image.open(os.path.join(HERE, "data", "paint_coat_nostrils.png"))
    full = Image.new("L", (4096, 4096)); full.paste(deep, BOX[:2])
    done = 0
    for p in sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg") + ["Assets/Ranch/Art/Textures/horse_coat_diff.jpg"]):
        if only and os.path.basename(p) not in only: continue
        im = Image.open(p); note = im.info.get("comment", b"")
        if b"+nose" in note: continue
        a = np.asarray(im.convert("RGB"), np.float32); n = a.shape[0]
        d = np.asarray(full.resize((n, n), Image.BOX), np.float32) / 255
        inner = d > .45
        half = np.arange(n) < n * (BOX[0] + BOX[2]) / 8192
        was = max(a[inner & half].mean(), a[inner & ~half].mean())      # many coats had one dark and one pale
        if was < PALE: continue
        hole, rim = step(d, .18, .5)[..., None], step(d, .02, .2)[..., None]
        out = a * (1 - rim * (1 - RIM))
        out = np.minimum(out, out * (1 - hole) + DARK * (1.15 - .4 * d[..., None]) * hole)
        Image.fromarray((out + .5).clip(0, 255).astype(np.uint8)).save("/tmp/fo/" + os.path.basename(p) if "--try" in sys.argv else p, quality=93, comment=note + b"+nose")
        print(os.path.basename(p), "nostrils %.0f -> %.0f of 255" % (was, out[inner].mean())); done += 1
    print(done, "pictures")


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if x != "--try"])
