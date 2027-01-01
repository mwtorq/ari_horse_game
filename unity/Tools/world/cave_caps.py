"""The hill over each cave's mouth (B1984, build 3765): the ground is opened where a passage runs through it, and the last
of those openings lay on the steep slope above the mouth, so a white patch of sky showed in the hillside over seven caves
and the quarry's tunnel stood out of it. Where the slope already climbs well over the passage's roof, the low corners of
the cell are lifted over the roof and the ground is closed again. Changes height.bin and world.json once, after the caves
are placed: python3 -I cave_caps.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cave_layout

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
q = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = q / 65535.0 * 700.0 - 60.0
D = 9000.0 / (N - 1)
world = json.load(open(at("world.json"), encoding="utf-8"))
cells = [tuple(c) for c in np.array(world["holes"]).reshape(-1, 2).tolist()]
props = json.load(open(at("props.json"), encoding="utf-8"))["props"]
closed, most = set(), 0.0
for p in props:
    if not p["m"].startswith("CaveSystem") or p["m"] == "CaveSystem8":      # the quarry's tunnel has a rock lid of its own
        continue
    st = np.array(cave_layout.all_stations(cave_layout.layout(int(p["m"][10:]))))
    fx, fz = math.sin(math.radians(p["r"])), math.cos(math.radians(p["r"]))

    def roof(x, z):
        """The passage's highest roof within 4 m of this spot."""
        by, bx = -((x - p["x"]) * fx + (z - p["z"]) * fz), -(x - p["x"]) * fz + (z - p["z"]) * fx
        d = np.hypot(st[:, 0] - bx, st[:, 1] - by)
        near = d < max(4.0, d.min() + 0.1)
        return p["y"] + float((st[near, 2] + st[near, 4]).max())

    for i, j in cells:
        x, z = (j + 0.5) * D - 4500, (i + 0.5) * D - 4500
        if math.hypot(x - p["x"], z - p["z"]) > 130:
            continue
        top = roof(x, z)
        four = h[i:i + 2, j:j + 2]
        if four.max() < top + 2.6:
            continue
        lift = np.maximum(four, top + 1.1)
        most = max(most, float((lift - four).max()))
        h[i:i + 2, j:j + 2] = lift
        closed.add((i, j))
if closed:
    world["holes"] = [v for c in cells if c not in closed for v in c]
    text = open(at("world.json"), encoding="utf-8").read()
    json.dump(world, open(at("world.json"), "w", encoding="utf-8"), **({"indent": 1} if text[1:2] == "\n" else {}))
    q2 = np.rint((h + 60.0) / 700.0 * 65535.0).astype(np.int64)
    open(at("height.bin"), "wb").write(zlib.compress((np.diff(q2, axis=1, prepend=0) & 0xFFFF).astype("<u2").tobytes(), 9))
print("cave caps: %d of %d openings in the hills closed, ground lifted %.1f m at most" % (len(closed), len(cells), most))
