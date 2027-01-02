"""The last touch on a horse's coat picture (B1984, build 3769: a pale line ran round a white neck behind the ears). The
steps before it even the color where two pieces of the picture meet on the horse, and then add shape, strokes and light, which
bring back a small step of 2 to 5% there. On a white coat that step shows. This evens it once more, measured inside the
pieces only. A finished picture carries "+even" in its note and is skipped. Run after coat_lift.py and before coat_white.py, from unity/:
python3 Tools/blender/coat_joins.py [picture ...]"""
import glob, json, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
P = np.array(json.load(open(os.path.join(HERE, "data", "paint_coat_joins.json"))))
SEAMS = Image.open(os.path.join(HERE, "data", "paint_coat_seams.png"))


def near(a, ins):
    """Each place's color just inside its own piece."""
    n = a.shape[0]; w = nd.gaussian_filter(ins, n / 250) + 1e-6
    return np.dstack([nd.gaussian_filter(a[..., c] * ins, n / 250) / w for c in range(3)])


def even(a, ins, piece):
    n = a.shape[0]; q = np.clip((P * n).astype(int), 0, n - 1); ax, ay, bx, by = q.T
    c = np.log(np.maximum(near(a, ins), .02)); D = np.zeros((n, n, 3), np.float32); H = np.zeros((n, n), np.float32)
    step = c[by, bx] - c[ay, ax]
    ok = np.abs(step).max(1) < .16                      # a bigger one is the edge of a marking, or a leg
    for x, y, s in ((ax, ay, 1), (bx, by, -1)):
        np.add.at(D, (y[ok], x[ok]), s * step[ok] / 2); np.add.at(H, (y[ok], x[ok]), 1)
    out = a.copy()
    for i in range(1, piece.max() + 1):
        m = piece == i; h = np.where(m, H, 0)
        if h.sum() < 4: continue
        w = nd.gaussian_filter(h, n / 90) + 1e-9; fade = np.exp(-(nd.distance_transform_edt(h == 0) / (.05 * n)) ** 2)
        add = np.dstack([nd.gaussian_filter(np.where(m, D[..., k], 0), n / 90) / w for k in range(3)])
        out = np.where(m[..., None], a * np.exp(add * fade[..., None]), out)
    return np.clip(out, 0, 1), float(np.abs(step[ok]).mean())


def main(paths):
    for p in paths:
        im = Image.open(p); note = im.info.get("comment", b"")
        if note.split(b"+")[0] not in (b"life", b"hair", b"hair2") or b"+even" in note: continue
        a = np.asarray(im.convert("RGB"), np.float32) / 255; n = a.shape[0]
        ins = (np.asarray(SEAMS.resize((n, n), Image.BILINEAR)) > 200).astype(np.float32)
        # Only pale hair shows so small a step; the other pictures stay as they are.
        q = np.clip((P * n).astype(int), 0, n - 1); pale = near(a, ins).mean(2)
        if ((pale[q[:, 1], q[:, 0]] > .5) & (pale[q[:, 3], q[:, 2]] > .5)).sum() < 15: continue
        piece = nd.grey_dilation(nd.label(ins > 0)[0], size=(9, 9))
        out, was = even(a, ins, piece); out, _ = even(out, ins, piece); now = even(out, ins, piece)[1]
        if was - now < .006: continue                   # nothing to gain; leave the picture as it is
        Image.fromarray((out * 255 + .5).astype(np.uint8)).save(p, quality=93, comment=note + b"+even")
        print(os.path.basename(p), "step at the joins %.1f%% -> %.1f%%" % (was * 100, now * 100))


if __name__ == "__main__":
    main(sys.argv[1:] or sorted(glob.glob("Assets/*/Art/Textures/horse_coat_*.jpg")))
