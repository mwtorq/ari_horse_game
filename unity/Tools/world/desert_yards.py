"""The desert village's ground and yards (B1984, build 3743): from the air the village was six houses and a street set
down on clean, even sand. A village wears the ground it stands on: trodden earth now spreads raggedly around the
houses, old adobe walls close yards behind them, a windpump with its trough stands at the edge, and date palms shade
the well. Patches splat.bin and appends to props.json; runs at the end of make_world.py:
python3 -I desert_yards.py <Assets/World/Data>
The paint only raises dirt to the worn strength and the props are placed once, so a second run changes nothing.
"""
import json, math, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
PATH, LAYERS = 2, 10
path = os.path.join(OUT, "props.json")
data = json.load(open(path, encoding="utf-8"))
cross = [p for p in data["props"] if p["m"] == "DesertStreetX"]
if len(cross) != 1:
    print("desert yards: no desert village")
    sys.exit(0)
cx, cz = cross[0]["x"], cross[0]["z"]
HALF = float(data.get("half", 4500))
Q = math.sqrt(0.5)
def at(u, v):                                                                                  # u along the street, v across it
    return cx + (u - v) * Q, cz + (u + v) * Q
# --- ground
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
g = np.random.default_rng(3748).random((S // 4 + 2, S // 4 + 2)).astype(np.float32)
noise = np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
ci, cj = int((cz + HALF) / D), int((cx + HALF) / D)
i0, i1, j0, j1 = ci - 45, ci + 46, cj - 45, cj + 46
I, J = np.mgrid[i0:i1, j0:j1]
X, Z = -HALF + (J + 0.5) * D - cx, -HALF + (I + 0.5) * D - cz
U, V = (X + Z) * Q, (Z - X) * Q
d = np.hypot((U - 3.0) / 52.0, V / 34.0)                                                       # 1 at the worn ground's edge
want = 0.5 * np.clip((1.0 - d / (0.6 + 0.8 * noise[i0:i1, j0:j1])) * 2.2, 0, 1) * (0.55 + 0.45 * noise[i0:i1, j0:j1][::-1, ::-1])
cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
add = np.clip(want - cur[..., PATH], 0, 1)
rest = 1 - cur[..., PATH]
k = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
new = cur * k[..., None]
new[..., PATH] = cur[..., PATH] + add
splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
painted = int((add > 0.02).sum())
if painted:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
# --- yards
placed = 0
if not any(p["m"] == "WindPump" and math.hypot(p["x"] - cx, p["z"] - cz) < 90 for p in data["props"]):
    hraw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
    N = int(round((len(hraw) / 2) ** 0.5))
    h = -60.0 + (np.cumsum(np.frombuffer(hraw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
    DH = 2 * HALF / (N - 1)
    def H(x, z):
        fx, fz = (x + HALF) / DH, (z + HALF) / DH
        i, j = int(fz), int(fx)
        a, b = fx - j, fz - i
        return float((h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b)
    near = [(p["x"], p["z"]) for p in data["props"] if math.hypot(p["x"] - cx, p["z"] - cz) < 120 and p["m"] != "DuneGrass"]
    plan = [("WindPump", -33.0, 31.0, 135.0, 1.0, 1, 6.0), ("WaterTrough", -33.0, 27.5, 135.0, 1.0, 1, 2.5)]
    for u in (-30.0, -22.0, -6.0, 2.0):                                                        # yard walls behind the houses, along the street
        plan.append(("AdobeWall", u, 25.0, 315.0, 1.0, 2, 3.0))
    for u in (-2.0, 6.0, 22.0, 30.0):
        plan.append(("AdobeWall", u, -25.0, 315.0, 1.0, 2, 3.0))
    plan += [("AdobeWall", -34.0, 21.0, 45.0, 1.0, 2, 3.0), ("AdobeWall", 34.0, -21.0, 45.0, 1.0, 2, 3.0)]      # and their end walls
    plan += [("Palm", 47.0, 15.0, 20.0, 1.15, 1, 4.5), ("Palm", 45.0, 2.5, 200.0, 0.95, 1, 4.5), ("Palm", 52.0, 8.0, 110.0, 1.25, 1, 4.5)]
    for m, u, v, r, sc, col, clear in plan:
        x, z = at(u, v)
        if any(math.hypot(x - px, z - pz) < clear for px, pz in near):
            continue
        data["props"].append({"m": m, "x": round(x, 2), "y": round(H(x, z) - (0.1 if m == "AdobeWall" else 0.0), 2), "z": round(z, 2), "r": r, "s": [sc, sc, sc], "col": col, "c": -1})
        near.append((x, z))
        placed += 1
    if placed:
        json.dump(data, open(path, "w", encoding="utf-8"))
        tp = os.path.join(OUT, "trees.bin")                                                   # no bush inside a wall or a trunk
        trees = np.frombuffer(zlib.decompress(open(tp, "rb").read()), "<f4").reshape(-1, 5)
        mine = np.array(near[-placed:], np.float32)
        box = (np.abs(trees[:, 0] - cx) < 130) & (np.abs(trees[:, 1] - cz) < 130)
        hit = np.zeros(len(trees), bool)
        hit[box] = (np.hypot(trees[box, 0][:, None] - mine[:, 0], trees[box, 1][:, None] - mine[:, 1]) < 4.5).any(1)
        if hit.any():
            open(tp, "wb").write(zlib.compress(trees[~hit].astype("<f4").tobytes(), 9))
            print("desert yards: %d bushes moved out of the way" % int(hit.sum()))
print("desert yards: %d cells of trodden earth, %d yard walls, palms and a windpump placed" % (painted, placed))
