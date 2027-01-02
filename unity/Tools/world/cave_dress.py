"""The ground around the caves' mouths (B1984): each was a rock set down on a mown lawn. Mossy Cave had no hill at all: a wooded knoll
now rises behind it, from the back of the rock on. Ferns, brush and young trees grow along the foot of the green ones and fallen
blocks lie among them; Frost Cave gets the model with snow on its ledges and small pines beside it. The way in stays open. Rows
have "c": -29, which a second run finds. Changes props.json, height.bin and trees.bin, after cave_hills.py:
python3 -I cave_dress.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p.get("c") == -29 for p in props):
    print("cave dress: already there")
    sys.exit()
N, D = 3841, 9000.0 / 3840
q = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
h = q / 65535.0 * 700.0 - 60.0
step = lambda a, b, t: np.clip((t - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((t - a) / (b - a), 0, 1))


def H(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    j, i = int(fx), int(fz)
    a, b = fx - j, fz - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


rng = np.random.default_rng(2902)
new, plants, risen = [], [], 0
for c in [p for p in props if p["m"].startswith("CaveMouth") and p["y"] > 0]:
    if c["m"] == "CaveMouthOpenPale" or math.hypot(c["x"] - 2702.3, c["z"] - 2688.3) < 20:      # the desert's; the gem mine's yard is worked ground
        continue
    r = math.radians(c["r"])
    fx, fz = math.sin(r), math.cos(r)                                          # the way the mouth looks; to its side is (fz, -fx)
    i, j = int((c["z"] + fz * 9 + 4500) / D), int((c["x"] + fx * 9 + 4500) / D)
    snowy = S[i - 3:i + 4, j - 3:j + 4, 8].mean() > 90
    if snowy:
        c["m"] = "CaveMouthOpenSnow"
    if c["m"] == "CaveMouth":                                                  # the one without a hill
        i0, j0 = int((c["z"] + 4500) / D), int((c["x"] + 4500) / D)
        Z, X = np.mgrid[i0 - 28:i0 + 29, j0 - 28:j0 + 29]
        dx, dz = X * D - 4500 - c["x"], Z * D - 4500 - c["z"]
        back, side = -(dx * fx + dz * fz), dx * fz - dz * fx
        wave = np.sin(X * 0.61 + 1.3) * np.sin(Z * 0.47) + 0.6 * np.sin(X * 1.13 + Z * 0.83)
        up = (12.6 + 1.3 * wave) * step(9.5, 15.5, back) * step(60, 18, back) * np.exp(-(side / (15.0 + 0.16 * back)) ** 2)
        up[up < 0.05] = 0
        for p in props:
            if p is not c and not p["m"].startswith(("CaveMouth", "MerLamp", "Coral")) and abs(p["x"] - c["x"]) < 66 and abs(p["z"] - c["z"]) < 66:
                a, b = int(round((p["z"] + 4500) / D)) - i0 + 28, int(round((p["x"] + 4500) / D)) - j0 + 28
                if 0 <= a < 57 and 0 <= b < 57 and up[a, b] > 0:
                    p["y"] = round(p["y"] + float(up[a, b]), 3)
        h[i0 - 28:i0 + 29, j0 - 28:j0 + 29] += up
        risen = int((up > 0).sum())
        for _ in range(46):                                                    # trees and brush over it
            b_, s_ = rng.uniform(13, 46), rng.normal(0, 13)
            x, z = c["x"] - fx * b_ + fz * s_, c["z"] - fz * b_ - fx * s_
            big = rng.random() < 0.45
            if all(math.hypot(x - a[0], z - a[1]) > (4.2 if big else 2.4) for a in plants) and np.hypot(T[:, 0] - x, T[:, 1] - z).min() > 4:
                plants.append((x, z, int(rng.integers(0, 3)), rng.uniform(0.7, 1.15) if big else rng.uniform(0.24, 0.42), rng.uniform(0, 360)))
    near = [p for p in props if p is not c and abs(p["x"] - c["x"]) < 24 and abs(p["z"] - c["z"]) < 24 and not p["m"].startswith("CaveSystem")]
    taken = [(p["x"], p["z"], 1.8) for p in near]
    for kind, count in (("rock", 7), ("brush", 7), ("fern", 15)):
        for _ in range(count * 6):
            if count == 0:
                break
            s_ = rng.choice((-1, 1)) * rng.uniform(5.4, 14.0)
            face = 0.4 - 5.6 * min(1.0, abs(s_) / 13.2) ** 2.6                   # where the rock's front stands there
            o_ = face + (rng.uniform(1.0, 4.2) if kind != "fern" else rng.uniform(0.7, 2.6))
            x, z = c["x"] + fx * o_ + fz * s_, c["z"] + fz * o_ - fx * s_
            i, j = int((z + 4500) / D), int((x + 4500) / D)
            size = {"rock": 1.3, "brush": 1.5, "fern": 0.9}[kind]
            if S[i, j, 2] > 170 or any(math.hypot(x - a, z - b) < size + e * 0.6 for a, b, e in taken):
                continue
            g = [H(x + 0.6 * a, z + 0.6 * b) for a, b in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1))]
            if max(g) - min(g) > 0.9:
                continue
            if kind == "rock":
                k = round(float(rng.uniform(0.25, 0.62)), 3)
                new.append({"m": "BeachRock", "x": round(x, 3), "y": round(min(g) - 0.12 * k, 3), "z": round(z, 3), "r": round(float(rng.uniform(0, 360)), 2),
                            "s": [k, round(k * float(rng.uniform(0.7, 1.0)), 3), round(k * float(rng.uniform(0.8, 1.1)), 3)], "col": 2 if k > 0.4 else 0, "c": -29})
            elif snowy:
                if kind == "fern":
                    break
                plants.append((x, z, int(rng.integers(5, 7)), rng.uniform(0.40, 0.62), rng.uniform(0, 360)))
            elif kind == "brush":
                plants.append((x, z, int(rng.integers(0, 3)), rng.uniform(0.22, 0.34), rng.uniform(0, 360)))
            else:
                k = round(float(rng.uniform(0.7, 1.35)), 3)
                new.append({"m": "FernPatch", "x": round(x, 2), "y": round(min(g) - 0.03, 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1), "s": [k] * 3, "col": 0, "c": -29})
            taken.append((x, z, size))
            count -= 1
data["props"] = props + new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if risen:
    q = np.round((h + 60.0) / 700.0 * 65535.0).astype(np.int64)
    d = np.diff(q, axis=1, prepend=0)
    open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
open(at("trees.bin"), "wb").write(zlib.compress(np.concatenate([T, np.array(plants, "<f4").reshape(-1, 5)]).astype("<f4").tobytes(), 9))
print("cave dress: %d cells of knoll, %d ferns and blocks, %d plants" % (risen, len(new), len(plants)))
