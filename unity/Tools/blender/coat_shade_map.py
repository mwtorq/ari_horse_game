"""The hollows of a horse as a shade map for its coat material (B1984). In open shade URP Lit lays the same flat sky color
over every slanting edge, so the folds of a brown horse's flank, chest and elbow showed a gray film (build 3770's farrier
still). With this map the folds stay dark. Only real hollows darken; open hide stays as it is. From unity/:
python3 Tools/blender/coat_shade_map.py   (reads the bakes of bake_coat_shape.py in Tools/blender/data)"""
import json, os
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
JOINS = np.array(json.load(open(os.path.join(HERE, "data", "paint_coat_joins.json"))))
PIECE = nd.label(np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).resize((1024, 1024), Image.BILINEAR)) > 128)[0]


def ends(a):
    n = a.shape[0]; q = np.clip((JOINS * n).astype(int), 0, n - 1)
    lab = PIECE if n == 1024 else np.asarray(Image.fromarray(PIECE.astype(np.uint8)).resize((n, n), Image.NEAREST))
    i = nd.distance_transform_edt(lab == 0, return_distances=False, return_indices=True); lab = lab[i[0], i[1]]      # the gaps go with the nearest piece
    return n, lab, q[:, 0], q[:, 1], q[:, 2], q[:, 3]


def step(a):
    n, lab, ax, ay, bx, by = ends(a)
    return float(np.abs(a[by, bx] - a[ay, ax]).mean())


def level(a):
    """The chest had a straight line down its middle and the left forearm a dark band with a hard edge: the hollow was baked up
    to the edge of one piece and the next piece began light."""
    n, lab, ax, ay, bx, by = ends(a); out = a.copy(); D = np.zeros_like(a); H = np.zeros_like(a); d = (a[by, bx] - a[ay, ax]) / 2
    for x, y, s in ((ax, ay, 1), (bx, by, -1)): np.add.at(D, (y, x), s * d); np.add.at(H, (y, x), 1)
    for i in range(1, lab.max() + 1):
        m = lab == i; h = np.where(m, H, 0)
        if h.sum() < 4: continue
        w = nd.gaussian_filter(h, n / 170) + 1e-9; fade = np.exp(-(nd.distance_transform_edt(h == 0) / (.035 * n)) ** 2)
        out = np.where(m, a + nd.gaussian_filter(np.where(m, D, 0), n / 170) / w * fade, out)
    return np.clip(out, 0, 1)


for model, name in (("paint", "horse_coat_ao"), ("akhal", "akhal_coat_ao")):
    a = np.asarray(Image.open(os.path.join(HERE, "data", model + "_coat_ao.png")).convert("L"), np.float32)
    i = nd.distance_transform_edt(nd.binary_dilation(a < 6, iterations=1), return_distances=False, return_indices=True)      # no texel baked there
    a = nd.gaussian_filter(a[i[0], i[1]], 2.5)
    t = np.clip((a - 25) / 110, 0, 1); a = .42 + .58 * t * t * (3 - 2 * t)
    if model == "paint":                                    # the inside of a nostril sees no sky, and the lashes take their color there
        deep = Image.open(os.path.join(HERE, "data", "paint_coat_nostrils.png")).convert("L"); full = Image.new("L", (4096, 4096)); full.paste(deep, (3200, 60))
        d = nd.maximum_filter(np.asarray(full.resize(a.shape[::-1], Image.BOX), np.float32), 3) / 183; d = np.clip((d - .25) / .5, 0, 1); a = a * (1 - .92 * d)
    if model == "paint":                                    # where two pieces of the picture meet on the horse, both sides are as dark
        print("steps at the joins: %.3f before," % step(a), end=" ")
        for _ in range(4): a = level(a)
        print("%.3f after" % step(a))
    p = "Assets/Ranch/Art/Textures/%s.png" % name
    Image.fromarray((a * 255 + .5).astype(np.uint8)).save(p, optimize=True); print(p, "mean %.2f" % a.mean(), "below .6: %.0f%%" % (100 * (a < .6).mean()))
