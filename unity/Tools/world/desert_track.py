"""Tracks over open sand (B1984, build 3756): from the air the track from the desert village to the oasis was one
ruler-straight gray band, the same width and strength for 700 m, like a smear on the picture. A track in sand wanders,
is worn to dirt where the sand is thin and is half swept over where it drifts. This repaints the dirt of every road
where it crosses nearly pure sand, outside the village's own worn ground: the line bends a few meters, its width
changes, and drifts of sand lie across it. Patches splat.bin; runs after desert_yards.py at the end of make_world.py:
python3 -I desert_track.py <Assets/World/Data>
The dirt is SET from the road's line, so a second run changes nothing.
"""
import json, math, os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
PATH, SAND, LAYERS = 2, 5, 10
world = json.load(open(os.path.join(OUT, "world.json"), encoding="utf-8"))
props = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))["props"]
HALF = float(world["half"])
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
REACH = 11.0                                                       # meters from the road's line that it repaints


def wave(n, seed, cell):
    """Smooth noise 0 to 1 along a line of n meters, one swing every cell meters or so."""
    g = np.random.default_rng(seed).random(int(n / cell) + 4)
    x = np.arange(int(n) + 2) / cell
    i = x.astype(int)
    f = x - i
    f = f * f * (3 - 2 * f)
    return g[i] * (1 - f) + g[i + 1] * f


g = np.random.default_rng(3757).random((S // 3 + 2, S // 3 + 2)).astype(np.float32)
fleck = np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
cross = [(p["x"], p["z"]) for p in props if p["m"] == "DesertStreetX"]
want = np.full((S, S), -1.0, np.float32)
for r, road in enumerate(world["roads"]):
    pts = [(float(x), float(z)) for x, z in road["pts"]]
    cells = [(int((z + HALF) / D), int((x + HALF) / D)) for x, z in pts]
    if not any(splat[max(0, i - 6):i + 7, max(0, j - 6):j + 7, SAND].max(initial=0) > 200 for i, j in cells):
        continue
    main = road["w"] > 2.3                                         # the road from the ranch stays a plain road, only less even
    length = sum(math.dist(a, b) for a, b in zip(pts, pts[1:]))
    bend, wide, drift = wave(length, 10 + r, 34.0), wave(length, 200 + r, 21.0), wave(length, 400 + r, 27.0)
    at = 0.0
    for a, b in zip(pts, pts[1:]):
        L = math.dist(a, b)
        if L < 0.1:
            continue
        ux, uz = (b[0] - a[0]) / L, (b[1] - a[1]) / L
        i0, i1 = sorted((int((a[1] + HALF) / D), int((b[1] + HALF) / D)))
        j0, j1 = sorted((int((a[0] + HALF) / D), int((b[0] + HALF) / D)))
        i0, i1, j0, j1 = max(0, i0 - 7), min(S, i1 + 8), max(0, j0 - 7), min(S, j1 + 8)
        I, J = np.mgrid[i0:i1, j0:j1]
        X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
        t = (X - a[0]) * ux + (Z - a[1]) * uz
        off = (Z - a[1]) * ux - (X - a[0]) * uz
        s = np.clip(at + np.clip(t, 0, L), 0, length).astype(int)
        ends = np.clip(np.minimum(s, length - s) / 25.0, 0, 1)     # the line meets what it met before at both ends
        mine = (np.abs(off) < REACH) & (t > -3) & (t < L + 3)
        off = off - (bend[s] - 0.5) * (5.0 if main else 9.0) * ends
        half = road["w"] * (0.95 + 0.7 * wide[s])
        line = np.clip(1.0 - (np.abs(off) - half * 0.45) / (half * 0.9), 0, 1)
        worn = (0.62 + 0.25 * wide[s]) if main else (0.16 + 0.62 * np.clip((drift[s] - 0.25) * 2.0, 0, 1))
        w = line * worn * (0.5 + 0.75 * fleck[i0:i1, j0:j1])
        sea = want[i0:i1, j0:j1]
        sea[mine] = np.maximum(sea[mine], w[mine])
        at += L
sandy = np.asarray(Image.fromarray((splat[..., SAND].astype(np.int32) + splat[..., PATH] >= 236).astype(np.float32)).resize((S // 4, S // 4), Image.BOX).resize((S, S), Image.BILINEAR))
ok = (want >= 0) & (sandy > 0.93) & (splat[..., SAND].astype(int) + splat[..., PATH] >= 200)
for cx, cz in cross:                                               # the village keeps the ground desert_yards.py gave it
    i, j = np.ogrid[:S, :S]
    ok &= np.hypot(-HALF + (j + 0.5) * D - cx, -HALF + (i + 0.5) * D - cz) > 62.0
new = np.clip(np.round(want * 255), 0, 255).astype(np.int32)
ok &= np.abs(new - splat[..., PATH]) > 1
cur = splat[ok].astype(np.int32)
take = new[ok] - cur[:, PATH]                                      # dirt comes out of the sand, and goes back to it
take = np.minimum(take, cur[:, SAND])
changed = int((np.abs(take) > 0).sum())
cur[:, PATH] += take
cur[:, SAND] -= take
splat[ok] = cur.astype(np.uint8)
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("desert tracks: %d cells repainted" % changed)
