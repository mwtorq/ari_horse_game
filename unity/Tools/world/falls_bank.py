"""The bank of Hidden Falls' pool (B1984, build 3756: the water ended on bare red rock, and on its north side the ground
lay lower than the water). A spring in red rock country has a green rim: this lifts the low side into a bank that holds
the water, greens the damp ground, and sets reeds and cattails in the shallows, grass and fallen stones along the edge.
A gap stays open where riders arrive. Changes height.bin, splat.bin and props.json once; runs after canyon_plants.py:
python3 -I falls_bank.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
fall = next(p for p in props if p["m"] == "Waterfall")
CX, CZ, AX, AZ, LEVEL = 1130.0, -3965.0, 15.0, 12.0, fall["y"]
GATE = math.atan2((-3953.0 - CZ) / AZ, (1120.0 - CX) / AX)                     # where the trail comes down to the water


def wet_ground():
    """No lawn under the water (build 3765: tufts of grass stood on the pool's bed, green squares through the water)."""
    z = zlib.decompress(open(at("height.bin"), "rb").read())
    n = int(round((len(z) / 2) ** 0.5))
    t = (np.cumsum(np.frombuffer(z, "<u2").reshape(n, n).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
    d = 9000.0 / (n - 1)
    a, b, c = int((CZ - 30 + 4500) / d), int((CX - 30 + 4500) / d), int(60 / d)
    paint = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(n - 1, n - 1, 10).copy()
    v = paint[a:a + c, b:b + c].astype(np.int64)
    zz, xx = np.mgrid[a:a + c, b:b + c] * d - 4500 + d / 2
    low = np.minimum.reduce([t[a:a + c, b:b + c], t[a + 1:a + c + 1, b:b + c], t[a:a + c, b + 1:b + c + 1], t[a + 1:a + c + 1, b + 1:b + c + 1]])
    under = (low < LEVEL + 0.02) & (((xx - CX) / (AX + 2)) ** 2 + ((zz - CZ) / (AZ + 2)) ** 2 < 1)
    lawn = v[..., 0] + v[..., 1] + v[..., 3] + v[..., 4]
    under &= lawn > 4
    for k in (0, 1, 3, 4):
        v[..., k] = np.where(under, 0, v[..., k])
    v[..., 2] += np.where(under, lawn // 2, 0)                            # wet earth and red rock
    v[..., 9] += np.where(under, lawn - lawn // 2, 0)
    if under.any():
        paint[a:a + c, b:b + c] = np.clip(v, 0, 255).astype(np.uint8)
        open(at("splat.bin"), "wb").write(zlib.compress(paint.tobytes(), 9))
    print("falls bank: lawn cleared from %d cells under the water" % under.sum())


if any(p["m"] == "Cattails" and math.hypot(p["x"] - CX, p["z"] - CZ) < 30 for p in props):
    wet_ground()
    print("falls bank: already planted")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = q / 65535.0 * 700.0 - 60.0
D = 9000.0 / (N - 1)
i0, j0, K = int((CZ - 45 + 4500) / D), int((CX - 45 + 4500) / D), int(90 / D)
ii, jj = np.mgrid[i0:i0 + K, j0:j0 + K]
X, Z = jj * D - 4500, ii * D - 4500
e = np.sqrt(((X - CX) / AX) ** 2 + ((Z - CZ) / AZ) ** 2)
ring = np.clip((e - 0.9) / 0.15, 0, 1) * np.clip((2.3 - e) / 0.8, 0, 1)            # full from the edge to 1.5 pools out, then falling away
low = LEVEL + 0.45 - h[i0:i0 + K, j0:j0 + K]
lift = np.where(low > 0, low * ring, 0.0)
h[i0:i0 + K, j0:j0 + K] += lift
q2 = np.rint((h + 60.0) / 700.0 * 65535.0).astype(np.int64)
open(at("height.bin"), "wb").write(zlib.compress((np.diff(q2, axis=1, prepend=0) & 0xFFFF).astype("<u2").tobytes(), 9))


def H(x, z):
    fc, fr = (x + 4500) / D, (z + 4500) / D
    j, i = int(fc), int(fr)
    a, b = fc - j, fr - i
    return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)


steep = lambda x, z: math.hypot(H(x + 1.5, z) - H(x - 1.5, z), H(x, z + 1.5) - H(x, z - 1.5)) / 3.0
# ---- damp green ground around the water
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
w = S[i0:i0 + K, j0:j0 + K].astype(np.float64)
gz, gx = np.gradient(h[i0:i0 + K, j0:j0 + K], D)
rough = np.random.default_rng(3764).random((K, K))
green = np.clip((1.75 - e) / 0.55, 0, 1) * np.clip((e - 0.8) / 0.2, 0, 1) * np.clip((0.75 - np.hypot(gx, gz)) / 0.35, 0, 1) * (0.55 + 0.45 * rough)
total = w.sum(-1, keepdims=True)
w *= (1 - 0.8 * green)[..., None]
w[..., 1] += 0.55 * green * total[..., 0]                                    # meadow, with a little dark earth
w[..., 4] += 0.25 * green * total[..., 0]
w = np.rint(w)
k = w.argmax(-1)
np.put_along_axis(w, k[..., None], np.take_along_axis(w, k[..., None], -1) + total - w.sum(-1, keepdims=True), -1)
S[i0:i0 + K, j0:j0 + K] = np.clip(w, 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
# ---- what grows and lies there
near = [p for p in props if math.hypot(p["x"] - CX, p["z"] - CZ) < 60 and p["m"] not in ("CanyonWall",)]
for p in near:                                                            # what stood on the low side rises with the ground
    if p["m"] in ("CanyonGrass", "Yucca", "RedBoulders", "RedSlab"):
        p["y"] = round(max(p["y"], H(p["x"], p["z"]) - 0.12 * p["s"][0]), 2) if p["y"] < H(p["x"], p["z"]) - 0.4 * p["s"][0] else p["y"]
rng = np.random.default_rng(3765)
new = []
for model, count, lo, hi, s0, s1, gap in (("RedBoulders", 13, 0.98, 1.22, 0.32, 0.62, 3.0), ("Reeds", 26, 0.93, 1.05, 0.6, 1.0, 1.3),
                                          ("Cattails", 12, 0.92, 1.03, 0.7, 1.0, 1.6), ("DuneGrass", 90, 1.03, 1.55, 0.55, 1.05, 0.7),
                                          ("CanyonGrass", 46, 1.3, 2.1, 0.7, 1.15, 0.8)):
    got = tries = 0
    while got < count and tries < count * 60:
        tries += 1
        a, r = rng.uniform(-math.pi, math.pi), rng.uniform(lo, hi)
        x, z = CX + AX * r * math.cos(a), CZ + AZ * r * math.sin(a)
        off = abs((a - GATE + math.pi) % (2 * math.pi) - math.pi)
        if off < (0.26 if model in ("DuneGrass", "CanyonGrass") else 0.40) or math.hypot(x - fall["x"], z - fall["z"]) < 9.5:
            continue
        y, sl = H(x, z), steep(x, z)
        if y < LEVEL - 0.45 or y > LEVEL + 2.2 or sl > 0.55 or any(p["m"] == model and math.hypot(x - p["x"], z - p["z"]) < gap for p in new):
            continue
        if any(p["m"] == "RedBoulders" and math.hypot(x - p["x"], z - p["z"]) < 1.5 * p["s"][0] + 0.3 for p in new):
            continue
        s = round(float(rng.uniform(s0, s1)), 3)
        new.append({"m": model, "x": round(x, 2), "y": round(y - (0.04 + 0.3 * sl) * s, 2), "z": round(z, 2), "r": round(float(rng.uniform(0, 360)), 1),
                    "s": [s] * 3, "col": 0, "c": -1})
        got += 1
props += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("falls bank: lifted %.2f m at most; " % float(lift.max()) + ", ".join("%d %s" % (sum(p["m"] == m for p in new), m) for m in ("RedBoulders", "Reeds", "Cattails", "DuneGrass", "CanyonGrass")))
wet_ground()
