"""The marshes' meadows stand in olive and brown, not chartreuse (B1984, build 3769): their dry sedge was painted with the
hayfields' gold, which reads as acid yellow-green between the tufts of a wet meadow. It becomes wild grass over mud and peat.
Runs near the end of make_world.py; a second run finds nothing to do.
python3 -I marsh_floor.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np

path = os.path.join(sys.argv[1], "splat.bin")
S = np.frombuffer(zlib.decompress(open(path, "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
MEADOW, PATH, FIELD, FOREST = 1, 2, 3, 4
MARSHES = [(-1530.0, 2920.0, 290.0), (-3390.0, 1440.0, 300.0)]          # Saltmarsh and Heron Marsh: middle and reach
crops = [f["flat"] for f in json.load(open(os.path.join(sys.argv[1], "props.json"), encoding="utf-8")).get("fields", [])]
c = (np.arange(3840) + 0.5) / 3840 * 9000 - 4500
done = 0
for x, z, r in MARSHES:
    i0, i1 = np.searchsorted(c, (x - r, x + r))
    j0, j1 = np.searchsorted(c, (z - r, z + r))
    part = S[j0:j1, i0:i1]
    away = np.hypot(c[i0:i1][None] - x, c[j0:j1][:, None] - z)
    on = (part[..., FIELD] > 6) & (away < r)
    for q in crops:                                                      # not a farmer's field that reaches in
        on &= np.hypot(c[i0:i1][None] - q[0], c[j0:j1][:, None] - q[1]) > np.hypot(q[2], q[3])
    w = part[on].astype(np.int32)
    gold = w[:, FIELD].copy()
    w[:, FIELD] = 0
    w[:, FOREST] += gold * 24 // 100
    w[:, PATH] += gold * 30 // 100
    w[:, MEADOW] += gold - gold * 24 // 100 - gold * 30 // 100
    part[on] = np.clip(w, 0, 255).astype(np.uint8)
    done += int(on.sum())
if done:
    open(path, "wb").write(zlib.compress(S.tobytes(), 9))
print("marsh floor: %d cells of field gold turned to wild grass over peat" % done)
