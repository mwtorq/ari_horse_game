"""The English bridle's bit, its rings and the buckles in steel (B1984): the whole bridle had one brown leather. The loose
parts that are gray in the model's own tack picture become a second material, tack_iron, in tack_sets.json.
Called by build_tack.py; safe to run again. From unity/: python3 Tools/blender/bridle_steel.py"""
import json, sys
import numpy as np
from PIL import Image


def main(data="Assets/Ranch/Data/tack_sets.json", picture="Assets/Ranch/Art/Textures/horse_tack_diff.jpg"):
    d = json.load(open(data)); m = next(x for x in d["meshes"] if x["name"] == "BridleEnglish")
    if len(m["subs"]) > 1: print("already done"); return
    V, U, T = np.reshape(m["v"], (-1, 3)), np.reshape(m["uv"], (-1, 2)), np.reshape(m["subs"][0]["t"], (-1, 3))
    im = np.asarray(Image.open(picture).convert("RGB"), float); n = im.shape[0]; c = U[T].mean(1) % 1
    px = im[((1 - c[:, 1]) * n).astype(int).clip(0, n - 1), (c[:, 0] * n).astype(int).clip(0, n - 1)]
    gray = 1 - (px.max(1) - px.min(1)) / np.maximum(px.max(1), 1); up = list(range(len(V)))
    def f(a):
        while up[a] != a: up[a] = up[up[a]]; a = up[a]
        return a
    at = {}
    for i, p in enumerate(V): up[f(i)] = f(at.setdefault(tuple(np.round(p, 4)), i))
    for t in T: up[f(t[1])] = f(t[0]); up[f(t[2])] = f(t[0])
    part = np.array([f(t[0]) for t in T]); steel = np.zeros(len(T), bool)
    for k in np.unique(part): steel[part == k] = gray[part == k].mean() > .7
    m["subs"] = [{"mat": "bridle", "t": T[~steel].ravel().tolist()}, {"mat": "tack_iron", "t": T[steel].ravel().tolist()}]
    json.dump(d, open(data, "w"), separators=(",", ":")); print("RESULT bridle steel", int(steel.sum()), "of", len(T), "triangles")


if __name__ == "__main__": main(*sys.argv[1:])
