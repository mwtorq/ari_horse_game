"""Rock in the hills over the cave mouths (B1984, build 3766: the Desert Village from the air, the caves' own stills). Each
mouth was cut in a horseshoe into a smooth dome of sand, lawn or snow, so the cave stood in a hill that had no stone in it.
The steep back of the cut is bare rock now, and ledges of the same stone stand out of the hill over it, with loose blocks
below them. The ground is only ever raised, so every passage stays covered, and it stays as it was at the mouths, on paths,
over the openings and around anything that stands there. Changes height.bin, splat.bin, trees.bin (trees off the ledges) and
props.json; runs in make_world.py after the cave tools. A second run changes nothing:
python3 -I cave_hills.py <Assets/World/Data>
"""
import json, math, os, random, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
world = json.load(open(at("world.json"), encoding="utf-8"))
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
D, FLOOR, HSCALE = 9000.0 / (N - 1), -60.0, 700.0
sp = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
PATH, ROCK = 2, 7
REACH = 92.0
SMALL = ("CanyonGrass", "DuneGrass", "FernPatch", "ReedBelt", "Reeds", "Yucca", "RedBoulders", "BeachRock", "BrookStones")
step = lambda a, b, t: np.clip((t - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((t - a) / (b - a), 0, 1))
mouths = [p for p in data["props"] if p["m"].startswith("CaveMouthOpen")]
holes = np.array(world["holes"]).reshape(-1, 2)
done = 0
trees = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), np.float32).reshape(-1, 5)
gone = np.zeros(len(trees), bool)
for c in mouths:
    seed = int(abs(c["x"]) * 7 + abs(c["z"])) % 100000
    stone = "BeachRock"                                                       # gray, as the mouths are, in the desert too
    if any(p.get("m") == stone and p.get("c") == -7 for p in data["props"] if math.hypot(p["x"] - c["x"], p["z"] - c["z"]) < REACH):
        continue
    i0, j0, K = int((c["z"] - 110 + 4500) / D), int((c["x"] - 110 + 4500) / D), int(220 / D) + 1
    h = q[i0:i0 + K, j0:j0 + K] / 65535.0 * HSCALE + FLOOR
    old = h.copy()
    Z, X = np.mgrid[i0:i0 + K, j0:j0 + K]
    X, Z = X * D - 4500, Z * D - 4500

    def noise(wave, s):
        g = np.random.RandomState(seed + s).uniform(-1, 1, (int(K * D / wave) + 4,) * 2)
        u, v = (X - X[0, 0]) / wave + 1, (Z - Z[0, 0]) / wave + 1
        a, b = np.floor(v).astype(int), np.floor(u).astype(int)
        fv, fu = (t * t * (3 - 2 * t) for t in (v - a, u - b))
        return (g[a, b] * (1 - fu) + g[a, b + 1] * fu) * (1 - fv) + (g[a + 1, b] * (1 - fu) + g[a + 1, b + 1] * fu) * fv

    def bil(a, x, z):
        fx, fz = (x - X[0, 0]) / D, (z - Z[0, 0]) / D
        i, j = int(fz), int(fx)
        u, v = fx - j, fz - i
        return float((a[i, j] * (1 - u) + a[i, j + 1] * u) * (1 - v) + (a[i + 1, j] * (1 - u) + a[i + 1, j + 1] * u) * v)

    R = np.hypot(X - c["x"], Z - c["z"])
    free = step(13, 20, R) * step(REACH, REACH - 22, R)                       # 1 where a ledge may stand
    for p in data["props"]:
        if p["m"] in SMALL or p["m"].startswith("CaveSystem") or p is c or abs(p["x"] - c["x"]) > 125 or abs(p["z"] - c["z"]) > 125:
            continue
        free *= step(6, 12, np.hypot(X - p["x"], Z - p["z"]))
    for key in ("people", "markers", "inns"):
        for p in data.get(key) or []:
            if isinstance(p, dict) and "x" in p and abs(p["x"] - c["x"]) < 125 and abs(p["z"] - c["z"]) < 125:
                free *= step(6, 12, np.hypot(X - p["x"], Z - p["z"]))
    for i, j in holes:
        if abs(i - i0 - K / 2) < K and abs(j - j0 - K / 2) < K:
            free *= step(4.5, 9, np.hypot(X - (j + 0.5) * D + 4500, Z - (i + 0.5) * D + 4500))
    cells = sp[i0:i0 + K, j0:j0 + K].astype(float)
    cells /= np.maximum(cells.sum(-1, keepdims=True), 1)
    lane = cells[..., PATH] > 0.25
    for a, b in np.argwhere(lane):
        free *= step(4, 9, np.hypot(X - X[a, b], Z - Z[a, b]))
    gz, gx = np.gradient(h, D)
    slope = np.hypot(gx, gz)
    high = step(3.0, 9.0, h - c["y"])                                          # on the hill, not on the flat before it
    # Ledges: bands of stone across the slope, each broken where the noise is low, steep below and level on top.
    bed = (h + 1.6 * noise(26, 3)) / 5.2
    lip = bed % 1.0
    where = step(0.05, 0.45, 0.75 * noise(30, 1) + 0.45 * noise(11, 2) + 0.25 * step(0.25, 0.6, slope))
    rise = (1.0 - step(0.55, 1.0, lip)) * step(0.0, 0.16, lip) * (1.5 + 0.9 * noise(9, 4))
    add = np.maximum(0, where * high * free * (rise + 0.35 * noise(5, 5)))
    new = h + add
    q[i0:i0 + K, j0:j0 + K] = np.round(np.clip((new - FLOOR) / HSCALE, 0, 1) * 65535).astype(np.int64)
    gz, gx = np.gradient(new, D)
    s2 = np.hypot(gx, gz)
    open_ = step(5.5, 9, np.min([np.hypot(X - X[a, b], Z - Z[a, b]) for a, b in np.argwhere(lane)], axis=0)) if lane.any() else 1.0
    bare = np.maximum(step(0.55, 0.85, s2 + 0.16 * noise(8, 6)) * step(REACH, REACH - 16, R), step(0.35, 1.0, add + 0.3 * noise(4.7, 7)) * (add > 0.05))
    bare = (bare * (1 - step(0.1, 0.25, cells[..., PATH])))[..., None]
    want = np.zeros_like(cells)
    want[..., ROCK] = 1
    out = np.round((cells * (1 - bare) + want * bare) * 255).astype(np.int64)
    top = out.argmax(-1)[..., None]
    np.put_along_axis(out, top, np.take_along_axis(out, top, -1) + 255 - out.sum(-1, keepdims=True), -1)
    changed = bare[..., 0] > 0.02
    sp[i0:i0 + K, j0:j0 + K][changed] = np.clip(out, 0, 255).astype(np.uint8)[changed]
    # What stands on the hill goes up with it.
    for key in ("props", "people", "markers"):
        for p in data.get(key) or []:
            if isinstance(p, dict) and "y" in p and "x" in p and abs(p["x"] - c["x"]) < 105 and abs(p["z"] - c["z"]) < 105 and not p.get("m", "").startswith("Cave"):
                up = bil(new, p["x"], p["z"]) - bil(old, p["x"], p["z"])
                if up > 0.02:
                    p["y"] = round(p["y"] + up, 3)
    near = np.where(np.hypot(trees[:, 0] - c["x"], trees[:, 1] - c["z"]) < 100)[0]
    for t in near:
        if bil(s2, trees[t, 0], trees[t, 1]) > 0.95 and bil(bare[..., 0], trees[t, 0], trees[t, 1]) > 0.5:
            gone[t] = True
    # Blocks that came down from the ledges: in small heaps at their feet.
    rng, set_, tries = random.Random(seed), [], 0
    score = np.maximum(add, 1.2 * step(0.7, 1.1, s2)) * free
    while len(set_) < 26 and tries < 6000:
        tries += 1
        x, z = c["x"] + rng.uniform(-88, 88), c["z"] + rng.uniform(-88, 88)
        if bil(free, x, z) < 0.7 or bil(high, x, z) < 0.3 or bil(s2, x, z) > 0.62:
            continue
        gx_, gz_ = bil(gx, x, z), bil(gz, x, z)
        g = math.hypot(gx_, gz_) + 1e-6
        up = max(bil(add, x + gx_ / g * d_, z + gz_ / g * d_) for d_ in (3.0, 5.0))
        if up < 0.9 or any(math.hypot(x - a, z - b) < (1.1 if rng.random() < 0.5 else 7) for a, b in set_):
            continue
        set_.append((x, z))
        s = rng.choice((0.35, 0.5, 0.7, 1.0, 1.3)) * 0.75
        data["props"].append({"m": stone, "x": round(x, 3), "y": round(bil(new, x, z) - 0.12 * s, 3), "z": round(z, 3), "r": round(rng.uniform(0, 360), 2),
                              "s": [round(s * rng.uniform(0.85, 1.2), 3), round(s * rng.uniform(0.75, 1.05), 3), round(s, 3)], "col": 0, "c": -7})
    done += 1
    print("cave hills: %s at %.0f, %.0f: ground up to %.1f m higher, %d cells of bare rock, %d blocks" % (c["m"], c["x"], c["z"], add.max(), int((bare > 0.5).sum()), len(set_)))
if done:
    d = q.copy()
    d[:, 1:] = np.diff(q, axis=1)
    open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
    open(at("splat.bin"), "wb").write(zlib.compress(sp.tobytes(), 9))
    if gone.any():
        world["treeCount"] = int((~gone).sum())
        json.dump(world, open(at("world.json"), "w", encoding="utf-8"), indent=1)
        open(at("trees.bin"), "wb").write(zlib.compress(np.ascontiguousarray(trees[~gone].astype("<f4")).tobytes(), 9))
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("cave hills: %d hills changed, %d trees off the ledges" % (done, int(gone.sum())))
