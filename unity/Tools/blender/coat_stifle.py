"""White hind legs that run up into a brown thigh (B1984). On the Saddlebred's and the Tennessee Walking Horse's pinto coats the
white filled the whole hind leg's piece of the picture and stopped in a straight cut where that piece meets the thigh.
Here the thigh's brown comes down the leg to a ragged, hairy edge above the hock, and the white stays where the body beside it
is white. A finished picture carries "+stifle" in its note and is skipped. Run after coat_soles.py, from unity/:
python3 Tools/blender/coat_stifle.py"""
import json, os
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
ART = "Assets/Breeds/Art/Textures/horse_coat_"
NAMES = ("pinto_saddlebred", "pinto_tennesseewalkinghorse")
BINS, DROP = 72, .17


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def main():
    P = np.array(json.load(open(os.path.join(HERE, "data", "paint_coat_joins.json"))))
    m = np.load(os.path.join(HERE, "data", "paint_coat_legs.npz")); leg = m["leg"][::2, ::2]
    high = nd.zoom(nd.gaussian_filter(m["high"].astype(np.float32), .7), .5, order=1) / 1000; turn = m["turn"][::2, ::2] / 256 * BINS
    plain = np.asarray(Image.open(ART + "pinto_paint.jpg").convert("RGB"), np.float32); n = plain.shape[0]
    for name in NAMES:
        im = Image.open(ART + name + ".jpg"); note = im.info.get("comment", b"")
        if b"+stifle" in note: continue
        a = np.asarray(im.convert("RGB"), np.float32).copy(); rng = np.random.default_rng(11)
        # Is the body beside the joint brown or white? Read well inside the body: a sliver of white lies along some joints.
        ins = (np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).convert("L").resize((n, n), Image.BILINEAR)) > 200) & (leg == 0)
        pale = (a.mean(2) > 130).astype(np.float32); far = nd.gaussian_filter(ins.astype(np.float32), 14)
        wide = nd.gaussian_filter(pale * ins, 14) / (far + 1e-6)
        for g in (1, 2):
            on = leg == g; ends = []
            for ax, ay, bx, by in P:
                for (x, y), (u, v) in (((ax, ay), (bx, by)), ((bx, by), (ax, ay))):
                    c, r, c2, r2 = (min(int(q * n), n - 1) for q in (x, y, u, v))
                    near = on[max(r - 3, 0):r + 4, max(c - 3, 0):c + 4]
                    if near.any() and leg[r2, c2] != g:
                        i = np.argwhere(near)[0] + (max(r - 3, 0), max(c - 3, 0)); ends.append((turn[i[0], i[1]], high[i[0], i[1]], wide[r2, c2] < .55, r2, c2))
            E = np.array(ends, float); E = E[E[:, 1] > .45]
            k = np.arange(BINS); d = np.abs((k[:, None] - E[:, 0] + BINS / 2) % BINS - BINS / 2); w = np.exp(-(d / 2.5) ** 2) + 1e-9
            dark, top = (w * E[:, 2]).sum(1) / w.sum(1), (w * E[:, 1]).sum(1) / w.sum(1)
            print(name, g, len(E), "brown round the leg", np.round(dark[::8], 1), "joint at", np.round(top[::8], 2))
            e = np.where(dark > .5, top - DROP, top + .06); e = nd.gaussian_filter1d(e, 2.5, mode="wrap")
            edge = np.interp(turn, np.arange(BINS + 1), np.r_[e, e[0]])
            def noise(s, c): q = nd.gaussian_filter(rng.normal(0, 1, (n, n)), (c, s), mode="wrap"); return q / q.std()
            fine = noise(4, .6)
            white = step(edge + .004 * fine + .005 * noise(6, 1.6) + .016 * noise(9, 9) + .012 * noise(18, 18) - high, -.005, .005)
            brown = a[E[E[:, 2] > 0][:, 3].astype(int), E[E[:, 2] > 0][:, 4].astype(int)]
            brown = brown[brown.mean(1) < 120]
            at = np.ones((n, n), bool); q = E[E[:, 2] > 0][:, 3:].astype(int); at[q[:, 0], q[:, 1]] = False
            sliver = (nd.distance_transform_edt(at) < 30) & (leg == 0) & (wide < .6) & nd.binary_dilation(a.mean(2) > 95, iterations=2)
            i = nd.distance_transform_edt(sliver | (a.mean(2) > 95), return_distances=False, return_indices=True)
            mix = nd.gaussian_filter(sliver.astype(np.float32), .8)[..., None]; a = a * (1 - mix) + nd.gaussian_filter(a[i[0], i[1]], (1.5, 1.5, 0)) * mix
            tone = np.median(brown, 0) / np.median(plain[on & (high > .5)], 0)
            keep = np.where(nd.binary_dilation(on, iterations=4), nd.grey_erosion(np.where(on, white, 1), 5) * ~on + white * on, 1)[..., None]
            a = a * keep + plain * tone * (1 - keep)
        Image.fromarray((a + .5).clip(0, 255).astype(np.uint8)).save(ART + name + ".jpg", quality=93, comment=note + b"+stifle")


if __name__ == "__main__":
    main()
