"""Gannet Rock and the lighthouse cape lose their ruler-drawn outlines (B1984, build 3766, the northwest from the air: the
island was a hexagon and the cape a triangle, each with a shore of straight lines). Ground and ground paint are bent
together by soft noise, so the shores run in coves and points; the island gains a knoll of bare rock under its grass and
rocky shores. Nothing moves near the lighthouse, its lane or anything built; small things that now stand elsewhere on the
slope are set on the ground again, and grass that would stand in the water goes. It also takes the brown wash off the sea
bed by the four beaches: shore_life.py's damp sand ran on down to the bottom in half circles, seen from above as dark discs.
Changes height.bin, splat.bin and props.json once (Gannet Rock's new stones carry "c": -10); runs after marram_drifts.py:
python3 -I sea_shapes.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy.ndimage import distance_transform_edt, gaussian_filter, map_coordinates

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
D, FLOOR, HSCALE = 9000.0 / (N - 1), -60.0, 700.0
H = q / 65535.0 * HSCALE + FLOOR
sp = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
GRASS, MEADOW, PATH, FOREST, BEACH, ROCK = 0, 1, 2, 4, 6, 7
step = lambda a, b, t: np.clip((t - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((t - a) / (b - a), 0, 1))

# the brown wash on the sea bed
mid = (H[:-1, :-1] + H[1:, :-1] + H[:-1, 1:] + H[1:, 1:]) / 4
off = np.clip((-0.9 - mid) / 0.8, 0, 1) * ((sp[..., PATH] > 20) & (sp[..., BEACH] > 20))
take = np.rint(sp[..., PATH] * off).astype(np.uint8)
sp[..., PATH] -= take
sp[..., BEACH] = np.minimum(sp[..., BEACH].astype(int) + take, 255).astype(np.uint8)
washed = int((take > 8).sum())

SMALL = ("BeachRock", "DuneGrass", "MarramClump", "Driftwood")
done = any(p.get("c") == -10 for p in data["props"])
moved = gone = 0
if not done:
    ways = np.array([(a + (c - a) * t, b + (d - b) * t) for key in ("roads", "lanes") for rd in data[key]
                     for a, b, c, d in zip(rd["flat"][0::2], rd["flat"][1::2], rd["flat"][2::2], rd["flat"][3::2])
                     if min(a, c) < -2900 and max(b, d) > 2900 for t in np.linspace(0, 1, 40)])
    for name, cx, cz, reach, far in (("island", -4065.0, 2475.0, 330.0, 430.0), ("cape", -3305.0, 3270.0, 240.0, 360.0)):
        i0, i1 = max(0, int((cz - far + 4500) / D)), min(N, int((cz + far + 4500) / D))
        j0, j1 = max(0, int((cx - far + 4500) / D)), min(N, int((cx + far + 4500) / D))
        Z, X = np.mgrid[i0:i1, j0:j1]
        X, Z = X * D - 4500, Z * D - 4500

        def noise(wave, seed):
            g = gaussian_filter(np.random.default_rng(seed).standard_normal(X.shape), wave / D / 2.5)
            return g / g.std()

        w = step(far - 6, reach, np.hypot(X - cx, Z - cz)) * step(0, 60, X + 4500)
        for p in data["props"]:
            if p["m"] not in SMALL and abs(p["x"] - cx) < far and abs(p["z"] - cz) < far:
                w *= step(28, 75, np.hypot(X - p["x"], Z - p["z"]))
        for a, b in ways:
            if abs(a - cx) < far and abs(b - cz) < far:
                w *= step(16, 60, np.hypot(X - a, Z - b))
        big, fine = (38, 13) if name == "island" else (26, 9)
        dx = w * (big * noise(150, 11) + fine * noise(48, 12))
        dz = w * (big * noise(150, 13) + fine * noise(48, 14))
        r, c = (Z + dz + 4500) / D, (X + dx + 4500) / D
        h0 = H[i0:i1, j0:j1].copy()
        h1 = map_coordinates(H, [r, c], order=1, mode="nearest")
        rr, cc = np.clip(np.rint(r).astype(int), 0, N - 2), np.clip(np.rint(c).astype(int), 0, N - 2)
        cells = sp[rr, cc][: min(i1, N - 1) - i0, : min(j1, N - 1) - j0].astype(float)
        if name == "island":
            shore = distance_transform_edt(h1 > 0.2) * D
            lump = np.clip(0.5 + 0.34 * noise(70, 15) + 0.2 * noise(24, 16), 0, 1.4)
            lie = step(300, 90, np.hypot(X - cx + 40, Z - cz - 30))             # highest toward the open sea
            h1 = h1 + step(14, 75, shore) * lie * 15 * lump ** 1.5 + step(4, 20, shore) * 0.9 * noise(11, 17) * (h1 > 0.5)
            h1 = np.where(shore > 0, np.maximum(h1, 0.22), h1)
            gz, gx = np.gradient(h1, D)
            k = cells.shape[:2]
            stone = np.clip(step(0.3, 0.52, np.hypot(gx, gz) + 0.06 * noise(8, 18)) + step(16, 5, shore) * step(0.1, 0.9, noise(60, 19)), 0, 1)[: k[0], : k[1]] * (h1[: k[0], : k[1]] > -2.5)
            turf = step(16, 40, shore + 7 * noise(18, 20))[: k[0], : k[1]] * 0.94
            want = np.zeros_like(cells)
            want[..., MEADOW], want[..., GRASS] = 0.72, 0.28
            total = np.maximum(cells.sum(-1, keepdims=True), 1)
            cells = cells / total * (1 - turf[..., None]) + want * turf[..., None]
            rock = np.zeros_like(cells)
            rock[..., ROCK] = 1
            cells = (cells * (1 - stone[..., None]) + rock * stone[..., None]) * 255
        cells = cells / np.maximum(cells.sum(-1, keepdims=True), 1) * 255
        out = np.rint(cells).astype(np.int64)
        top = out.argmax(-1)[..., None]
        np.put_along_axis(out, top, np.take_along_axis(out, top, -1) + 255 - out.sum(-1, keepdims=True), -1)
        k = out.shape[:2]
        here = w[: k[0], : k[1]] > 0.003
        sp[i0:i0 + k[0], j0:j0 + k[1]][here] = np.clip(out, 0, 255).astype(np.uint8)[here]
        H[i0:i1, j0:j1] = np.where(w > 0.003, h1, h0)

        def bil(a, x, z):
            return float(map_coordinates(a, [[(z + 4500) / D - i0], [(x + 4500) / D - j0]], order=1, mode="nearest")[0])

        keep = []
        h1 = H[i0:i1, j0:j1]
        for p in data["props"]:
            if p["m"] in SMALL and math.hypot(p["x"] - cx, p["z"] - cz) < far - 4:
                up = bil(h1, p["x"], p["z"]) - bil(h0, p["x"], p["z"])
                if p["m"] != "BeachRock" and bil(h1, p["x"], p["z"]) < 0.35:
                    gone += 1
                    continue
                if abs(up) > 0.01:
                    p["y"] = round(p["y"] + up, 3)
                    moved += 1
            keep.append(p)
        data["props"] = keep
        if name == "island":                                                   # sea rocks along the shore and under the knoll
            rng = np.random.default_rng(1986)
            gz, gx = np.gradient(h1, D)
            slope, n, put = np.hypot(gx, gz), 0, []
            for _ in range(20000):
                if n >= 70:
                    break
                x, z = cx + rng.uniform(-240, 240), cz + rng.uniform(-200, 200)
                y = bil(h1, x, z)
                if x < -4470 or not -0.9 < y < 14 or bil(slope, x, z) > 0.6 or not (y < 0.9 or bil(slope, x, z) > 0.3):
                    continue
                if any(math.hypot(x - a, z - b) < (2.0 if rng.random() < 0.7 else 16) for a, b in put):
                    continue
                s = float(rng.choice((0.6, 0.9, 1.4, 2.2)))
                put.append((x, z))
                n += 1
                data["props"].append({"m": "BeachRock", "x": round(x, 3), "y": round(y - 0.16 * s, 3), "z": round(z, 3), "r": round(float(rng.uniform(0, 360)), 2),
                                      "s": [round(s * float(rng.uniform(0.85, 1.2)), 3), round(s * float(rng.uniform(0.7, 1.0)), 3), round(s, 3)], "col": 0, "c": -10})
    q = np.round(np.clip((H - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64)
    d = q.copy()
    d[:, 1:] = np.diff(q, axis=1)
    open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
if not done or washed:
    open(at("splat.bin"), "wb").write(zlib.compress(sp.tobytes(), 9))
print("sea shapes: %s, %d cells of sea bed cleaned, %d things set again, %d taken out of the water" % ("already bent" if done else "island and cape bent", washed, moved, gone))
