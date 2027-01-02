"""Trees that stand on or right in front of a still camera step aside (B1984: a tree filled the whole picture at the homestead and
Heather's Farm, and one stood on the dark forest's camera, so nobody could judge those places). Each moves to the nearest free
spot beside its view. A second run finds none: python3 -I clear_views.py <Assets/World/Data>"""
import json, math, os, re, sys, zlib
import numpy as np

at = lambda n: os.path.join(sys.argv[1], n)
text = open(os.path.join(sys.argv[1], "..", "Editor", "WorldBuilder.cs"), encoding="utf-8").read()
data = json.load(open(at("props.json"), encoding="utf-8"))
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
P = np.array([(p["x"], p["z"]) for p in data["props"]])
ways = np.array([(f[k], f[k + 1]) for key in ("roads", "lanes") for rd in data.get(key) or [] for f in [rd["flat"]] for k in range(0, len(f) - 1, 2)], float)
OPEN = ("world-farm-heather", "world-homestead")                     # a house to look at, far off: no crown over half the picture
cams = []
for m in re.finditer(r'"(world-[\w-]+)", new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\), new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\), (-?[\d.]+)f', text):
    x, z, a, b, e = map(float, m.groups()[1:])
    L = math.hypot(a - x, b - z)
    if e < 12 and L > 4:
        cams.append((m.group(1), x, z, (a - x) / L, (b - z) / L, L))


def blocks(x, z, cam):
    _, cx, cz, dx, dz, L = cam
    rx, rz = x - cx, z - cz
    f, sd = rx * dx + rz * dz, rx * dz - rz * dx
    pond = cam[0].startswith("world-water")                                      # these cameras stand 3.4 m up, in among the crowns
    return (f > (-5.5 if pond else -2.5)) & (f < min(L - 4, 18)) & (np.abs(sd) < (9.0 if cam[0] in OPEN else 6.0 if pond else 2.6) + 0.14 * np.maximum(f, 0))


moved = []
for cam in cams:
    for i in np.nonzero(blocks(T[:, 0], T[:, 1], cam) & (T[:, 3] > 0.6))[0]:
        spots = [(r, t) for r in np.arange(4, 26, 1.0) for t in np.arange(0, 2 * math.pi, 0.4)]
        for r, t in spots:
            x, z = T[i, 0] + r * math.cos(t), T[i, 1] + r * math.sin(t)
            if any(blocks(x, z, c) for c in cams if abs(c[1] - x) + abs(c[2] - z) < 60) or np.hypot(P[:, 0] - x, P[:, 1] - z).min() < 6 or np.hypot(ways[:, 0] - x, ways[:, 1] - z).min() < 8:
                continue
            d = np.hypot(T[:, 0] - x, T[:, 1] - z)
            d[i] = 99
            if d.min() < 4:
                continue
            T[i, 0], T[i, 1] = x, z
            moved.append((cam[0], int(i), round(float(r))))
            break
if moved:
    open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("clear views:", moved or "nothing in the way")
