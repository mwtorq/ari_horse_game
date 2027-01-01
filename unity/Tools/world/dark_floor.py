"""The floor of the dark forest (B1984, build 3756: lush lawn grass grew under trees that let no light through). Under the
closed pines lie needles and bare earth; ferns stand in drifts where a little light falls, and old trunks lie where they
fell, sinking into the moss. Changes splat.bin and props.json; the paint only ever goes up to its mark, and the ferns are
placed once. Runs after wood_shade.py in make_world.py:
python3 -I dark_floor.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
GRASS, MEADOW, FOREST = 0, 1, 4
xs = np.arange(N - 1) * D - 4500.0 + D / 2


def soft(a, cells):
    for axis in (0, 1):
        for _ in range(2):
            p = np.pad(a, [(cells + 1, cells) if k == axis else (0, 0) for k in (0, 1)], mode="edge").cumsum(axis)
            a = ((p[2 * cells + 1:] - p[:-2 * cells - 1]) if axis == 0 else (p[:, 2 * cells + 1:] - p[:, :-2 * cells - 1])) / (2 * cells + 1)
    return a


crown = np.zeros((N - 1, N - 1))
ti, tj = ((T[:, 1] + 4500) / D).astype(int).clip(0, N - 2), ((T[:, 0] + 4500) / D).astype(int).clip(0, N - 2)
np.add.at(crown, (ti, tj), 26.0 * T[:, 3] ** 2 / D ** 2)
done = 0
shade = {}
for n, g in enumerate(data["gloom"]):
    i0, i1 = np.searchsorted(xs, [g["z"] - g["r"], g["z"] + g["r"]])
    j0, j1 = np.searchsorted(xs, [g["x"] - g["r"], g["x"] + g["r"]])
    X, Z = np.meshgrid(xs[j0:j1], xs[i0:i1])
    cover = soft(crown[i0:i1, j0:j1], 3)
    lump = soft(np.random.default_rng(3769 + n).random(X.shape), 4)
    lump = (lump - lump.min()) / (lump.max() - lump.min())
    dark = np.clip((g["r"] - np.hypot(X - g["x"], Z - g["z"])) / 90.0, 0, 1) * np.clip((cover - 0.30) / 0.45, 0, 1)
    shade[n] = (i0, j0, dark, lump)
    w = S[i0:i1, j0:j1].astype(np.int64)
    green = w[..., GRASS] + w[..., MEADOW]
    want = np.rint(255 * dark * (0.62 + 0.30 * lump)).astype(np.int64)
    add = np.minimum(np.maximum(want - w[..., FOREST], 0), green)
    add[add < 4] = 0
    fromg = np.rint(add * w[..., GRASS] / np.maximum(green, 1)).astype(np.int64)
    w[..., GRASS] -= fromg
    w[..., MEADOW] -= add - fromg
    w[..., FOREST] += add
    S[i0:i1, j0:j1] = w.clip(0, 255).astype(np.uint8)
    done += int((add > 0).sum())
if done:
    open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
new = []
if not any(p["m"] == "FernPatch" for p in props):
    rng = np.random.default_rng(3770)
    segs = np.array([s for key in ("roads", "lanes") for rd in data[key] for s in zip(rd["flat"][0::2], rd["flat"][1::2], rd["flat"][2::2], rd["flat"][3::2])])
    wet = np.array([(f[k], f[k + 2], f[k + 3]) for rd in data["rivers"] for f in (rd["flat"],) for k in range(0, len(f) - 3, 4)])
    busy = np.array([(p["x"], p["z"]) for p in props])

    def H(x, z):
        fc, fr = (x + 4500) / D, (z + 4500) / D
        j, i = int(fc), int(fr)
        a, b = fc - j, fr - i
        return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)

    def clear(x, z, room, road):                                     # no prop within `room`, no road within `road`
        if float(np.hypot(busy[:, 0] - x, busy[:, 1] - z).min()) < room or float((np.hypot(wet[:, 0] - x, wet[:, 1] - z) - wet[:, 2]).min()) < 12:
            return False
        dx, dz = segs[:, 2] - segs[:, 0], segs[:, 3] - segs[:, 1]
        t = np.clip(((x - segs[:, 0]) * dx + (z - segs[:, 1]) * dz) / np.maximum(dx * dx + dz * dz, 1e-6), 0, 1)
        return float(np.hypot(x - segs[:, 0] - t * dx, z - segs[:, 1] - t * dz).min()) > road

    for n, g in enumerate(data["gloom"]):
        i0, j0, dark, lump = shade[n]
        near = T[np.hypot(T[:, 0] - g["x"], T[:, 1] - g["z"]) < g["r"] + 20]
        area = float((dark > 0.5).sum()) * D * D
        logs, ferns = int(area / 8000), int(area / 1700)
        for want, room, kind in ((logs, 7.0, "DeadFall"), (ferns, 3.0, "FernPatch")):
            tries = 0
            while want > 0 and tries < 60000:
                tries += 1
                a, d = rng.uniform(0, math.tau), g["r"] * math.sqrt(rng.random())
                x, z = g["x"] + d * math.cos(a), g["z"] + d * math.sin(a)
                i, j = int((z + 4500) / D) - i0, int((x + 4500) / D) - j0
                if not (0 <= i < dark.shape[0] and 0 <= j < dark.shape[1]) or dark[i, j] < 0.5 or (kind == "FernPatch" and lump[i, j] > 0.52):
                    continue
                if not clear(x, z, room, 7.0) or (rng.random() > 0.12 and clear(x, z, 0.0, 110.0)):       # most of it where people ride: near a road, a lane or the forest's places
                    continue
                if kind == "DeadFall":
                    turn, s = rng.uniform(0, 180), float(rng.uniform(0.8, 1.15))
                    c, q = math.cos(math.radians(turn)), math.sin(math.radians(turn))
                    line = [(x + c * u * s, z - q * u * s) for u in (-3.5, -1.8, 0, 1.8, 3.5)]
                    hs = [H(*p) for p in line]
                    if max(hs) - min(hs) > 0.35 or min(float(np.hypot(near[:, 0] - px, near[:, 1] - pz).min()) for px, pz in line) < 1.1:
                        continue
                    new.append({"m": kind, "x": round(x, 2), "y": round(float(np.mean(hs)) - 0.06, 2), "z": round(z, 2), "r": round(float(turn), 1), "s": [round(s, 3)] * 3, "col": 1, "c": -1})
                else:
                    if float(np.hypot(near[:, 0] - x, near[:, 1] - z).min()) < 1.5:
                        continue
                    hs = [H(x + 1.2, z), H(x - 1.2, z), H(x, z + 1.2), H(x, z - 1.2)]
                    if max(hs) - min(hs) > 0.3:
                        continue
                    s = float(rng.uniform(1.1, 1.7))
                    new.append({"m": kind, "x": round(x, 2), "y": round(float(np.mean(hs)) - 0.02, 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [round(s, 3)] * 3, "col": 0, "c": -1})
                    busy = np.vstack([busy, [[x, z]]])
                want -= 1
    props += new
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("dark floor: %d cells of needles and earth under the trees, %d ferns, %d fallen trunks" % (done, sum(p["m"] == "FernPatch" for p in new), sum(p["m"] == "DeadFall" for p in new)))
