"""Black legs and muzzles with shape (B1984). The black points of the bays, buckskins and duns were one flat tone, 1.6% of the
light, so beside a lit horse they were black cut-outs without tendon, joint or hair (build 3770's foal stills). This brings
them up to a little over 2%, still clearly black, and gives them the form of the leg and fine hairs that lie down it. The
brown above, and horses black all over, are left alone. A finished picture carries "+points" in its note and is skipped.
Run last, after coat_socks.py, from unity/: python3 Tools/blender/coat_points.py [--try]"""
import glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__)); N = 1024


def grid(name):
    return np.asarray(Image.open(os.path.join(HERE, "data", name)).convert("L").resize((N, N), Image.BICUBIC), np.float32) / 255


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def main(only):
    bend, up, leg = grid("paint_coat_curve.png"), grid("paint_coat_up.png"), np.load(os.path.join(HERE, "data", "paint_coat_legs.npz"))["leg"][::2, ::2]
    bend = nd.gaussian_filter(bend, 1.2); bend = np.clip((bend - nd.gaussian_filter(bend, 40)) / .12, -1, 1)
    rng = np.random.default_rng(5); done = 0
    def strokes(s, c):
        across, down = (nd.gaussian_filter(rng.normal(0, 1, (N, N)), q, mode="wrap") for q in ((c, s), (s, c)))     # the hind legs lie across the picture, the front ones down it
        q = np.where(leg < 3, across / across.std(), down / down.std()); return q
    hair = .6 * strokes(6, .7) + .5 * strokes(11, 1.8); cloud = nd.gaussian_filter(rng.normal(0, 1, (N, N)), 14, mode="wrap"); cloud /= cloud.std()
    for p in sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg") + glob.glob("Assets/Ranch/Art/Textures/horse_coat_*.jpg")):
        b = os.path.basename(p); im = Image.open(p); note = im.info.get("comment", b"")
        if only and b not in only or not note.startswith(b"life") or b"+points" in note or im.size != (N, N): continue
        a = np.asarray(im.convert("RGB"), np.float32); v = nd.gaussian_filter(a.max(2), 1)
        dark = 1 - step(v, 40, 62); share = dark[leg > 0].mean()
        if share < .12 or np.median(a.max(2)) < 60: continue
        form = 1 + .22 * bend + .12 * (up - .5) + .09 * hair + .05 * cloud
        k = 1 + dark * (1.2 * form - 1); gray = a.mean(2, keepdims=True) * np.array([1.05, 1, .95], np.float32)      # black hair is hardly brown
        out = (a + (gray - a) * .5 * dark[..., None]) * k[..., None]
        Image.fromarray((out + .5).clip(0, 255).astype(np.uint8)).save("/tmp/bn/" + p[7:] if "--try" in sys.argv else p, quality=93, comment=note + b"+points")
        m = (leg > 0) & (dark > .5); print(b, "%.0f%% of the legs," % (100 * share), "%.0f to %.0f of 255" % (np.median(a[m].mean(1)), np.median(out[m].mean(1)))); done += 1
    print(done, "pictures")


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if x != "--try"])
