"""Level ground under the few buildings that a later change of the land left standing on a slope (B1984): two of the three
windmills by the river hung two and a half meters in the air on their downhill side, and the far fair tent almost one.
Each gets a level round pad that runs out into the slope, and whatever stands on the changed ground moves with it. Runs near the
end of make_world.py; a second run finds nothing to do.
python3 -I level_pads.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
N, HALF = 3841, 4500.0
STEP = 2 * HALF / (N - 1)
PADS = {"Windmill": (5.4, 8.0), "FairTent": (4.6, 7.0), "XcFlags": (3.4, 6.0)}   # level radius and where it has run out, beyond it
at = lambda name: os.path.join(OUT, name)
data = json.load(open(at("props.json"), encoding="utf-8"))
q = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
H = q / 65535.0 * 700 - 60
H0 = H.copy()


def ground(h, x, z):
    u, v = np.clip((x + HALF) / STEP, 0, N - 1.001), np.clip((z + HALF) / STEP, 0, N - 1.001)
    i, j = int(u), int(v)
    a, b = u - i, v - j
    return (h[j, i] * (1 - a) + h[j, i + 1] * a) * (1 - b) + (h[j + 1, i] * (1 - a) + h[j + 1, i + 1] * a) * b


pads, done = [], []
for p in data["props"]:
    if p["m"] not in PADS:
        continue
    r, run = PADS[p["m"]]
    r, run = r * p["s"][0], run * p["s"][0]
    rim = [ground(H0, p["x"] + math.cos(t) * r * .8, p["z"] + math.sin(t) * r * .8) for t in np.linspace(0, 2 * math.pi, 16, endpoint=False)]
    if p["y"] - min(rim) > .45 or max(rim) - p["y"] > .8:
        pads.append((p, r, run))
if pads:
    near = np.full((N, N), 9.0)   # 0 on a pad, 1 where the nearest one has run out
    want = np.zeros((N, N))
    weight = np.zeros((N, N))
    for p, r, run in pads:
        i0, j0, w = int((p["x"] + HALF) / STEP), int((p["z"] + HALF) / STEP), int((r + run) / STEP) + 2
        s = (slice(j0 - w, j0 + w + 1), slice(i0 - w, i0 + w + 1))
        zz, xx = np.meshgrid(np.arange(j0 - w, j0 + w + 1) * STEP - HALF, np.arange(i0 - w, i0 + w + 1) * STEP - HALF, indexing="ij")
        t = np.clip((np.hypot(xx - p["x"], zz - p["z"]) - r) / run, 0, 1)
        k = 1 - t * t * (3 - 2 * t)
        k = np.where(t == 0, 1e3, k / np.maximum(t, .02))
        near[s] = np.minimum(near[s], t)
        want[s] += k * p["y"]
        weight[s] += k
    k = np.clip(1 - near, 0, 1)
    k = k * k * (3 - 2 * k)
    on = (weight > 0) & (k > 0)
    H[on] = H0[on] * (1 - k[on]) + want[on] / weight[on] * k[on]
    moved = 0
    for p in data["props"]:
        if any(p is q[0] for q in pads) or not any(math.hypot(p["x"] - o["x"], p["z"] - o["z"]) < r + run + 1 for o, r, run in pads):
            continue
        d = ground(H, p["x"], p["z"]) - ground(H0, p["x"], p["z"])
        if abs(d) > .02:
            p["y"] = round(p["y"] + d, 3)
            moved += 1
    n = np.round((H + 60) / 700 * 65535).astype(np.int64)
    n[~on] = q[~on]
    d = np.diff(n, axis=1, prepend=0)
    open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
    print("level pads:", [(p["m"], round(p["x"]), round(p["z"])) for p, _, _ in pads], "%d things moved with the ground, at most %.1f m" % (moved, float(np.abs(H - H0).max())))
else:
    print("level pads: every windmill and tent already stands on level ground")
