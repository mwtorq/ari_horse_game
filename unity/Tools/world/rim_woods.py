"""Trees and brush along the world's edge (B1984): past 4,250 m from the middle the plains ran bare to the horizon, and the last thing
seen was a mown-looking lawn against the sea. Loose copses, single trees and brush stand there now, of the kinds and sizes that
already grow on the same ground (pines on snow, leafy trees and brush on grass, sagebrush and junipers on sand). Done once
(flag "rimwoods"). A second turn plants the high ground of the east and north, 150 m up and more (flag "rimhigh"), where the first
stopped: pines in loose stands, as on every other mountain. python3 -I rim_woods.py <Assets/World/Data>"""
import json, math, os, re, sys, zlib
import numpy as np
from scipy import ndimage

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
if data.get("rimwoods") and data.get("rimhigh"):
    print("rim woods: already there")
    sys.exit()
high = bool(data.get("rimwoods"))
if not high:                                                                     # both turns, one after the other
    import atexit, subprocess
    atexit.register(lambda: subprocess.run([sys.executable, "-I"] + sys.argv))
N, D = 3840, 9000.0 / 3840
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N, N, 10).astype(np.int16)
h = ((np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0)[:N, :N]
gz, gx = np.gradient(h, D)
kind = np.zeros((N, N), np.int8)                                                 # 1 grass, 2 snow, 3 sand and red earth
kind[S[..., 0] + S[..., 1] + S[..., 4] > (90 if high else 190)] = 1
kind[S[..., 8] > 150] = 2
kind[S[..., 5] + S[..., 9] > 170] = 3
ok = (kind > 0) & (np.hypot(gx, gz) < (0.8 if high else 0.6)) & ((h >= 150) & (h < 330) if high else (h > 2.2) & (h < 150)) & (S[..., 2] < 90)
ok = ndimage.binary_erosion(ok, iterations=1 if high else 2)
ti, tj = ((T[:, 1] + 4500) / D).astype(int).clip(0, N - 1), ((T[:, 0] + 4500) / D).astype(int).clip(0, N - 1)
bare = np.ones((N, N), bool)
bare[ti, tj] = False
for p in data["props"]:
    i, j = int((p["z"] + 4500) / D), int((p["x"] + 4500) / D)
    if 0 <= i < N and 0 <= j < N:
        ok[max(0, i - 6):i + 7, max(0, j - 6):j + 7] = False
for key, step in (("roads", 2), ("lanes", 2), ("rivers", 4)):
    for rd in data.get(key) or []:
        f = rd["flat"]
        for k in range(0, len(f) - step + 1, step):
            i, j = int((f[k + step // 2] + 4500) / D), int((f[k] + 4500) / D)
            if 0 <= i < N and 0 <= j < N:
                ok[max(0, i - 8):i + 9, max(0, j - 8):j + 9] = False
lone = ndimage.distance_transform_edt(bare) * D
code = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/World/Editor/WorldBuilder.cs"), encoding="utf-8").read()
v = r"new Vector2\((-?[\d.]+)f, (-?[\d.]+)f\)"
cams = np.array(re.findall(v + ", " + v, code), float)
look = cams[:, 2:] - cams[:, :2]
look /= np.maximum(np.hypot(*look.T), 1e-6)[:, None]
kin = {k: T[(kind[ti, tj] == k) & ((T[:, 2] < 5) & (T[:, 3] >= 0.5) if k == 1 else (T[:, 2] >= 5) & (T[:, 2] <= 6) & (T[:, 3] > 0.4) if k == 2 else (T[:, 3] < 0.38))] for k in (1, 2, 3)}
if high:
    kin[1] = T[(T[:, 2] >= 5) & (T[:, 2] <= 6) & (T[:, 3] > 0.5) & (S[ti, tj, 8] < 60)]
rng = np.random.default_rng(4251 if high else 4250)
new = []


def plant(x, z, k, size, gap):
    i, j = int((z + 4500) / D), int((x + 4500) / D)
    if max(abs(x), abs(z)) > 4488 or not (0 <= i < N and 0 <= j < N) or not ok[i, j] or kind[i, j] != k or lone[i, j] < gap:
        return
    d = np.array((x, z)) - cams[:, :2]
    on, off = (d * look).sum(1), np.abs(d[:, 0] * look[:, 1] - d[:, 1] * look[:, 0])
    if ((np.hypot(*d.T) < 9) | ((on > 0) & (on < 42) & (off < 3 + on * 0.35))).any() or any(math.hypot(q[0] - x, q[1] - z) < gap for q in new[-60:]):
        return
    t = kin[k][rng.integers(len(kin[k]))]
    new.append((x, z, t[2], float(t[3]) * size, rng.uniform(0, 360)))


step = 44.0
for a in np.arange(-4480, 4480, step):
    for b in np.arange(-4480, 4480, step):
        x, z = a + rng.uniform(0, step), b + rng.uniform(0, step)
        if max(abs(x), abs(z)) < 4235:
            continue
        i, j = int((z + 4500) / D), int((x + 4500) / D)
        if not (0 <= i < N and 0 <= j < N) or lone[i, j] < 24 or not ok[i, j]:
            continue
        k, r = int(kind[i, j]), rng.random()
        if r < 0.22:
            plant(x, z, k, rng.uniform(0.85, 1.1), 7)
        elif r < 0.60:                                                              # a copse, big in the middle, brush at its edge
            wide, long, turn = rng.uniform(6, 17), rng.uniform(1.1, 2.2), rng.uniform(0, math.pi)
            for _ in range(int(wide * 1.3)):
                u, w = rng.normal(0, 0.55), rng.normal(0, 0.55)
                far = math.hypot(u, w)
                u, w = u * wide * long, w * wide
                plant(x + u * math.cos(turn) - w * math.sin(turn), z + u * math.sin(turn) + w * math.cos(turn), k, max(0.35 if k == 1 else 0.55, 1.05 - 0.45 * far) * rng.uniform(0.85, 1.1), 3.4)
T = np.concatenate([T, np.array(new, np.float32)])
data["rimhigh" if high else "rimwoods"] = len(new)
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("rim woods: %d plants" % len(new))
