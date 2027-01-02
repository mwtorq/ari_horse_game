"""Rocks and low willows over the tundra (B1984: the snow country ran smooth and white from hill to hill, with pines and nothing
lower than a pine). Gray rocks stand out of the snow in loose trains, as a glacier leaves them, with snow on their tops; knee-high
bare willows grow in thickets along the thawed patches and in the hollows between. Nothing stands on a road, a lane, ice, water or
in front of a still camera. Adds rows with "c": -31, which a second run finds: python3 -I tundra_cover.py <Assets/World/Data>"""
import json, math, os, re, sys, zlib
import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == -31 for p in data["props"]):
    print("tundra cover: already there")
    sys.exit()
N, D = 3840, 9000.0 / 3840
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).astype(np.float32)
h = ((np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0)
gz, gx = np.gradient(h, D)
slope = np.hypot(gx, gz)
hollow = ndimage.gaussian_filter(h, 14) - h                                      # over 0: lower than the land around it
snow = S[..., 8]
thaw = ndimage.gaussian_filter(((S[..., 0] + S[..., 1] + S[..., 2] + S[..., 4] > 120) & (snow < 130)).astype(np.float32), 2.0)


def H(x, z):
    u, v = (x + 4500) / D, (z + 4500) / D
    i, j = int(v), int(u)
    f, g = u - j, v - i
    return float((h[i, j] * (1 - f) + h[i, j + 1] * f) * (1 - g) + (h[i + 1, j] * (1 - f) + h[i + 1, j + 1] * f) * g)


keep = [(p["x"], p["z"], 108 if p["m"] == "FrozenLake" else 30 if p["m"] == "SnowmeltIce" else 9 if p.get("c") in (-15, -17) or p["m"] in ("BankGravel", "BankWillow", "ReedBed", "SnowFence") else 17) for p in data["props"]]
keep += [(q["x"], q["z"], 12) for key in ("people", "markers", "portals", "inns") for q in data.get(key) or [] if "x" in q and "z" in q]
for key, step, r in (("roads", 2, 9), ("lanes", 2, 7), ("rivers", 4, 0)):
    for rd in data.get(key) or []:
        f = np.array(rd["flat"], float).reshape(-1, step)
        for a, b in zip(f, f[1:]):
            n = max(1, int(math.hypot(b[0] - a[0], b[-1 if step == 2 else 2] - a[-1 if step == 2 else 2]) / 3))
            keep += [(a[0] + (b[0] - a[0]) * t / n, a[1 if step == 2 else 2] + (b[1 if step == 2 else 2] - a[1 if step == 2 else 2]) * t / n, r or a[3] + 5) for t in range(n)]
keep = np.array(keep)
keeps, trees = cKDTree(keep[:, :2]), cKDTree(T[:, :2])
code = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/World/Editor/WorldBuilder.cs"), encoding="utf-8").read()
v = r"new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\)"
cams = np.array(re.findall(v + ", " + v, code), float)
look = cams[:, 2:] - cams[:, :2]
look /= np.maximum(np.hypot(*look.T), 1e-6)[:, None]
rng = np.random.default_rng(3131)
new, done = [], {"SnowRocks": 0, "BankWillowBare": 0}


def put(m, x, z, s, gap, sink, steep):
    i, j = int((z + 4500) / D), int((x + 4500) / D)
    if not (1320 < x < 4440 and -4440 < z < -1320) or slope[i, j] > steep or S[i, j, 7] + S[i, j, 9] + S[i, j, 5] > 60:
        return False
    for k in keeps.query_ball_point((x, z), 108):
        if math.hypot(keep[k, 0] - x, keep[k, 1] - z) < keep[k, 2] + s:
            return False
    if trees.query((x, z))[0] < 1.6 + s or any(math.hypot(p["x"] - x, p["z"] - z) < gap + 0.6 * (s + p["s"][0]) for p in new[-90:]):
        return False
    d = np.array((x, z)) - cams[:, :2]
    on, off = (d * look).sum(1), np.abs(d[:, 0] * look[:, 1] - d[:, 1] * look[:, 0])
    if ((np.hypot(*d.T) < 8) | ((on > 0) & (on < 16) & (off < 2 + on * 0.3))).any():
        return False
    r = float(rng.uniform(0, 360))
    low = min(H(x + 1.1 * s * math.cos(a), z + 1.1 * s * math.sin(a)) for a in np.arange(0, 6.28, 0.785))   # its lowest side is in the ground
    new.append({"m": m, "x": round(x, 2), "y": round(min(low + 0.12 * s, H(x, z)) - sink * s, 3), "z": round(z, 2), "r": round(r, 1), "s": [round(s, 3)] * 3, "col": 1 if m == "SnowRocks" and s > 0.7 else 0, "c": -31})
    done[m] += 1
    return True


ways = [k for k in keep if k[2] in (7, 9) and 1320 < k[0] < 4440 and -4440 < k[1] < -1320]


def somewhere():
    """Two in three within sight of a road, the rest anywhere."""
    if rng.random() < 0.67:
        w, a, far = ways[rng.integers(len(ways))], rng.uniform(0, 2 * math.pi), rng.uniform(11, 70)
        return float(np.clip(w[0] + far * math.cos(a), -4480, 4420)), float(np.clip(w[1] + far * math.sin(a), -4420, 4480))
    return rng.uniform(1340, 4420), rng.uniform(-4420, -1340)


for _ in range(4000):                                                           # trains of rock, all lying the way the ice went
    if done["SnowRocks"] >= 480:
        break
    x, z = somewhere()
    i, j = int((z + 4500) / D), int((x + 4500) / D)
    if snow[i, j] < 130:
        continue
    for k in range(rng.integers(1, 7)):
        t = k * rng.uniform(5, 13)
        put("SnowRocks", x + t * 0.83 + rng.normal(0, 3.5), z + t * 0.55 + rng.normal(0, 3.5), float(np.clip(rng.lognormal(-0.25, 0.5), 0.35, 2.3)), 0.5, 0.04, 0.55)
for _ in range(60000):                                                          # willows: thaw edges and hollows
    if done["BankWillowBare"] >= 1000:
        break
    x, z = somewhere()
    i, j = int((z + 4500) / D), int((x + 4500) / D)
    near_thaw = thaw[max(0, i - 2):i + 3, max(0, j - 2):j + 3].max()
    if snow[i, j] < 60 and near_thaw < 0.2 or not (near_thaw > 0.12 and snow[max(0, i - 8):i + 9, max(0, j - 8):j + 9].max() > 200 or hollow[i, j] > 1.6 and rng.random() < 0.25):
        continue
    for k in range(rng.integers(3, 9)):
        put("BankWillowBare", x + rng.normal(0, 3.2), z + rng.normal(0, 3.2), float(rng.uniform(0.28, 0.62)), 0.35, 0.02, 0.5)
data["props"] += new
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("tundra cover:", done)
