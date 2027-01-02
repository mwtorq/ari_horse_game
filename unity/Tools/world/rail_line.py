"""The railroad at Juniper Junction (B1984). Its 17 straight lengths ran through two houses and the town's street at one end and
stepped down a hillside in a stair at the other. The line now ends at a bumping post past the depot; the other way it runs level
on a low bank, a boxcar standing on it, to where the old line was torn up and grass has taken the bed.
Runs near the end of make_world.py; a second run finds the boxcar and leaves everything as it is.
python3 -I rail_line.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
D, HALF, N, M = 9000.0 / 3840, 4500.0, 3841, 3840
GRASS, MEADOW, PATH = 0, 1, 2
data = json.load(open(at("props.json"), encoding="utf-8"))
props = data["props"]
if any(p["m"] == "Boxcar" for p in props):
    print("rail line: already laid")
    sys.exit(0)
depot = next(p for p in props if p["m"] == "RailStation")
row = [p for p in props if p["m"] == "RailTrack" and math.hypot(p["x"] - depot["x"], p["z"] - depot["z"]) < 130]
mid = min(row, key=lambda p: math.hypot(p["x"] - depot["x"], p["z"] - depot["z"]))                       # the length along the platform
yaw = math.radians(mid["r"])
U, V = np.array((math.sin(yaw), math.cos(yaw))), np.array((math.cos(yaw), -math.sin(yaw)))               # along the line toward the town; across it
q0 = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF)
h = q0 / 65535 * 700.0 - 60
level = mid["y"] - 0.02
spot = lambda s, w=0.0: (float(mid["x"] + s * U[0] + w * V[0]), float(mid["z"] + s * U[1] + w * V[1]))
LAST = -36.0                                                                                             # the middle of the length that gives out

props[:] = [p for p in props if not any(p is q for q in row)]
put = lambda m, s, r=0.0, col=0, dy=0.02: props.append({"m": m, "x": round(spot(s)[0], 3), "y": round(level + dy, 3), "z": round(spot(s)[1], 3),
                                                        "r": round((mid["r"] + r) % 360, 2), "s": [1.0, 1.0, 1.0], "col": col, "c": -1})
for s in (-24, -12, 0, 12):
    put("RailTrack", s)
put("RailTrackOld", LAST)
put("RailBuffer", 17.6, 180, 1, 0.03)
put("Boxcar", -20.5, 0, 2, 0.02)

# the bank under the line: level and as wide as the bed, its sides falling away softly, its end run down into the field
i0, i1, j0, j1 = (int(v) for v in ((mid["z"] - 110 + HALF) / D, (mid["z"] + 110 + HALF) / D, (mid["x"] - 110 + HALF) / D, (mid["x"] + 110 + HALF) / D))
X, Z = np.meshgrid(np.arange(j0, j1) * D - HALF, np.arange(i0, i1) * D - HALF)
s, w = (X - mid["x"]) * U[0] + (Z - mid["z"]) * U[1], (X - mid["x"]) * V[0] + (Z - mid["z"]) * V[1]
rng = np.random.default_rng(1871)
rag = ni.gaussian_filter(rng.normal(size=X.shape), 2.0)
rag /= rag.std()
past = np.maximum(0.0, LAST - 5.0 - s)
top = level - np.maximum(0.0, np.abs(w) - 3.6) / (2.6 + 0.4 * rag) - past / (6.0 + rag) - 0.02
lift = np.where((s < 4) & (s > LAST - 45), np.maximum(0.0, top - h[i0:i1, j0:j1]), 0.0)
lift = np.maximum(lift, 0)
new = h[i0:i1, j0:j1] + lift
bed = (np.abs(w) < 3.4) & (s < 4) & (s > LAST - 6)
new = np.where(bed, np.minimum(new, level - 0.02), new)
q1 = q0.copy()
q1[i0:i1, j0:j1] = np.where(np.abs(new - h[i0:i1, j0:j1]) > 0.005, np.round((new + 60) / 700.0 * 65535).astype(np.int64), q0[i0:i1, j0:j1])
dq = q1.copy()
dq[:, 1:] = np.diff(q1, axis=1)
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((dq & 0xFFFF).astype("<u2")).tobytes(), 9))

# grit and thin grass along the bed, fading where the line is gone
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(M, M, 10).copy()
X, Z = np.meshgrid((np.arange(j0, j1) + 0.5) * D - HALF, (np.arange(i0, i1) + 0.5) * D - HALF)
s, w = (X - mid["x"]) * U[0] + (Z - mid["z"]) * U[1], (X - mid["x"]) * V[0] + (Z - mid["z"]) * V[1]
want = 0.6 * np.clip((3.8 + 0.7 * rag - np.abs(w)) / 2.2, 0, 1) * np.clip((s - LAST + 22) / 24, 0, 1) * np.clip((21 - s) / 3, 0, 1) * (1 + 0.2 * rag)
cur = S[i0:i1, j0:j1].astype(float)
green = cur[..., GRASS] + cur[..., MEADOW]
add = np.minimum(np.clip(np.clip(want, 0, 0.75) * 255 - cur[..., PATH], 0, None), green)
keep = np.where(green > 0, (green - add) / np.maximum(green, 1e-6), 1)
cur[..., GRASS] *= keep
cur[..., MEADOW] *= keep
cur[..., PATH] += add
S[i0:i1, j0:j1] = np.clip(np.round(cur), 0, 255).astype(np.uint8)
open(at("splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))

# trees and loose growth that stood in the new bank come up with it, or go from the bed
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5)
ts, tw = (T[:, 0] - mid["x"]) * U[0] + (T[:, 1] - mid["z"]) * U[1], (T[:, 0] - mid["x"]) * V[0] + (T[:, 1] - mid["z"]) * V[1]
on = (np.abs(tw) < 4.5) & (ts > LAST - 12) & (ts < 20)
if on.any():
    open(at("trees.bin"), "wb").write(zlib.compress(T[~on].astype("<f4").tobytes(), 9))
H1 = q1 / 65535 * 700.0 - 60
moved = 0
for p in props:
    a, b = (p["x"] - mid["x"]) * U[0] + (p["z"] - mid["z"]) * U[1], (p["x"] - mid["x"]) * V[0] + (p["z"] - mid["z"]) * V[1]
    if LAST - 45 < a < 4 and abs(b) < 30 and p["m"] not in ("RailTrack", "RailTrackOld", "Boxcar", "RailStation"):
        g0, g1 = (float(ni.map_coordinates(f, [[(p["z"] + HALF) / D], [(p["x"] + HALF) / D]], order=1)[0]) for f in (h, H1))
        if abs(g1 - g0) > 0.01:
            p["y"] = round(p["y"] + g1 - g0, 3)
            moved += 1
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("rail line: %d lengths taken up, 5 laid, bank up to %.1f m, %d trees taken out, %d things raised" % (len(row), lift.max(), int(on.sum()), moved))
