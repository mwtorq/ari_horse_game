"""A smooth waterline on the beaches (B1984). Land was kept at least 16 cm above the sea right up to its last grid point and
the sea bed began 20 cm below it, so the waterline ran in a staircase of 2.3 m steps. The sand now slopes through the water's
level evenly: points within 9 m of the waterline, and no more than 70 cm above or below it, take the mean of their
surroundings, on beach sand alone, and never under something built. Changes height.bin; safe to run twice (a smooth shore
has nothing left to even out). Runs in make_world.py last of the tools that change the ground:
python3 -I smooth_shore.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from scipy.ndimage import distance_transform_edt, gaussian_filter

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
D, FLOOR, HSCALE = 9000.0 / (N - 1), -60.0, 700.0
h = q / 65535.0 * HSCALE + FLOOR
sp = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10)
sand = np.zeros((N, N), np.float32)
sand[:-1, :-1] = (sp[..., 6].astype(np.float32) + sp[..., 5]) / 255.0
beach = gaussian_filter(sand, 2) > 0.35


def stairs(h):
    """Land points beside a sea point, the same sharp step between them everywhere."""
    out = np.zeros((N, N), bool)
    for a, b, A, B in ((h[:-1], h[1:], np.s_[:-1], np.s_[1:]), (h[:, :-1], h[:, 1:], np.s_[:, :-1], np.s_[:, 1:])):
        hit = (np.minimum(a, b) < 0) & (np.maximum(a, b) > 0.1) & (np.abs(a - b) > 0.24) & (np.abs(a - b) < 0.75)
        out[A] |= hit
        out[B] |= hit
    return out & beach


data = json.load(open(at("props.json"), encoding="utf-8"))
small = ("MarramClump", "DuneGrass", "ReedBelt", "Reeds", "SaltPatch", "Driftwood", "BeachRock", "BrookStones")
built = np.ones((N, N), bool)
for p in data["props"]:
    if p["m"] not in small:
        built[min(N - 1, max(0, int((p["z"] + 4500) / D + .5))), min(N - 1, max(0, int((p["x"] + 4500) / D + .5)))] = False
brooks = np.ones((N, N), bool)                                              # a brook's mouth keeps its bed
for line in data["rivers"]:
    pts = np.array(line["flat"], float).reshape(-1, 4)
    for (x0, _l, z0, _w), (x1, _m, z1, _v) in zip(pts, pts[1:]):
        k = max(1, int(np.hypot(x1 - x0, z1 - z0) / D))
        for t in np.linspace(0, 1, k + 1):
            i, j = int((z0 + (z1 - z0) * t + 4500) / D + .5), int((x0 + (x1 - x0) * t + 4500) / D + .5)
            if 0 <= i < N and 0 <= j < N:
                brooks[i, j] = False
clear = (distance_transform_edt(built) * D > 9) & (distance_transform_edt(brooks) * D > 16)
smooth = h.copy()
for _ in range(6):                                                         # until no stair is left
    st = stairs(smooth) & clear
    if st.sum() < 200:
        break
    w = np.clip(1.4 - np.abs(smooth) / 0.5, 0, 1) * ((distance_transform_edt(~st) * D < 9) & clear)
    for _ in range(3):
        smooth = smooth * (1 - w) + gaussian_filter(smooth, 1.3) * w
    smooth = np.clip(smooth, h - 0.4, h + 0.4)
moved = np.abs(smooth - h) > 0.01
if moved.sum() < 1:
    print("smooth shore: nothing to do (%d points)" % moved.sum())
    sys.exit(0)
q2 = np.where(moved, np.round(np.clip((smooth - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64), q)
d = q2.copy()
d[:, 1:] = np.diff(q2, axis=1)
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
lifted = 0
for key in ("props", "people", "markers"):
    for p in data.get(key) or []:
        if isinstance(p, dict) and "y" in p and "x" in p:
            i, j = int((p["z"] + 4500) / D + .5), int((p["x"] + 4500) / D + .5)
            if 0 <= i < N and 0 <= j < N and moved[i, j] and (key != "props" or p["m"] in small):
                p["y"] = round(p["y"] + float(smooth[i, j] - h[i, j]), 3)
                lifted += 1
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("smooth shore: %d points, up to %.2f m, %d small things moved with the sand" % (moved.sum(), np.abs(smooth - h).max(), lifted))
