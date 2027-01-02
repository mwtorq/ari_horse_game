"""The round dark hollow on each shoulder (B1984). Low sun turned a dip in the horse's relief picture, behind the top of the
shoulder blade, into a dark spot the size of a hand on every coat. This fills most of the dip on both sides and keeps
the hair over it. horse_coat_nor.jpg then carries the note "grain+hollow" and is skipped.
From unity/, after coat_grain.py: python3 Tools/blender/coat_hollow.py [out.jpg]"""
import sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

PICTURE = "Assets/Ranch/Art/Textures/horse_coat_nor.jpg"
SPOTS, WIDE, MUCH = ((.298, .712), (.298, .468)), .046, .9       # where, in parts of the picture; how wide; how much goes


def main(out):
    im = Image.open(PICTURE); note = im.info.get("comment", b"")
    if b"+hollow" in note: print("already done"); return
    a = np.asarray(im.convert("RGB"), np.float32) / 127.5 - 1; n = a.shape[0]; yy, xx = (np.mgrid[0:n, 0:n] + .5) / n
    form = nd.gaussian_filter(a, (n * .004, n * .004, 0)); wide = nd.gaussian_filter(a, (n * .03, n * .03, 0))
    m = sum(np.exp(-(((xx - x) ** 2 + (yy - y) ** 2) / WIDE ** 2) ** 2) for x, y in SPOTS) * MUCH
    a[..., :2] -= ((form - wide)[..., :2] + .5 * wide[..., :2]) * m[..., None]
    a[..., 2] = np.sqrt(np.maximum(.04, 1 - (a[..., :2] ** 2).sum(2))); a /= np.linalg.norm(a, axis=2, keepdims=True)
    b = np.asarray(im.convert("RGB")); new = ((a + 1) * 127.5 + .5).clip(0, 255).astype(np.uint8)
    Image.fromarray(np.where(m[..., None] > .004, new, b)).save(out, quality=92, subsampling=0, comment=note + b"+hollow"); print(out)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else PICTURE)
