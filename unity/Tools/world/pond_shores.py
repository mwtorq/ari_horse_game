"""Ponds and lakes with natural shores (B1984). Every one was an exact oval cut into the lawn, and the Frozen Lake a circle:
from a hill or on the map they looked stamped out. Each shore now has points and coves, muddy at the water's edge, and where
the land beside Mirror Lake lay lower than its water a low bank holds it. Piers, benches, boats, brook mouths and the long
ends of each pond (where its middle line must stay wet) keep their shore. Reeds, stones, willows and trees move with it.
A few more cattails stand on the points; their mark (-17 in "c") stops a second run.
python3 -I pond_shores.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np
from scipy import ndimage as ni

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
MARK, D, HALF, N = -17, 9000.0 / 3840, 4500.0, 3841
GRASS, MEADOW, PATH, FIELD, FOREST, SAND, BEACH, ROCK, SNOW, RED = range(10)
SMALL = ("BrookStones", "Reeds", "ReedBed", "ReedBelt", "Cattails", "BankWillow", "FernPatch", "DeadFall", "BeachRock", "DuneGrass", "CanyonGrass", "Driftwood")
data = json.load(open(at("props.json"), encoding="utf-8"))
if any(p.get("c") == MARK for p in data["props"]):
    print("pond shores: already there")
    sys.exit(0)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
q0 = np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
h = q0 / 65535 * 700.0 - 60
splat = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10).copy()
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
rng = np.random.default_rng(3790)
smooth = lambda a, b, v: (lambda t: t * t * (3 - 2 * t))(np.clip((v - a) / (b - a), 0, 1))

ponds, streams = [], []
for rv in data["rivers"]:
    f = np.array(rv["flat"], float).reshape(-1, 4)
    a, b = np.ptp(f[:, 0]) / 2 + 1.5, f[:, 3].max()
    if len(f) < 90 and np.ptp(f[:, 1]) == 0 and np.ptp(f[:, 2]) == 0 and b >= 11 and f[0, 3] < b * 0.6 and f[0, 2] > -3400 and not (f[0, 0] > 1100 and f[0, 2] < -3900):
        ponds.append((rv, (f[0, 0] + f[-1, 0]) / 2, f[0, 2], a, b, f[0, 1]))
    else:
        streams.append(f)
ice = next(p for p in data["props"] if p["m"] == "FrozenLake")
ponds.append((None, ice["x"], ice["z"], 100.0, 100.0, ice["y"]))
ways = [np.array(rd["flat"], float).reshape(-1, 2) for key in ("roads", "lanes") for rd in data.get(key) or []]


def line_points(lines, cols, step=2.0):
    out = []
    for f in lines:
        p = f[:, cols]
        for u, v in zip(p, p[1:]):
            d = float(np.hypot(*(v - u)))
            if d < 60:
                out.append(u + (v - u) * np.linspace(0, 1, max(2, int(d / step)))[:, None])
            else:
                out.append(u + (v - u) * np.linspace(0, 1, int(d / step))[:, None])
    return np.concatenate(out)


still = np.concatenate([line_points(streams, [0, 2]), line_points(ways, [0, 1])])
moved_props, moved_trees, grown, made = 0, 0, [], 0
for rv, cx, cz, a, b, y in ponds:
    frozen = rv is None
    size = max(a, b)
    R = size * 2.0 + 10
    i0, i1 = int((cz - R + HALF) / D), int((cz + R + HALF) / D) + 2
    j0, j1 = int((cx - R + HALF) / D), int((cx + R + HALF) / D) + 2
    z, x = np.mgrid[i0:i1, j0:j1] * D - HALF
    near = lambda px, pz: (np.hypot((px - cx) / a, (pz - cz) / b), np.arctan2((pz - cz) / b, (px - cx) / a))
    r, th = near(x, z)
    # the shore's line: 1 is the old oval
    ang = np.linspace(-np.pi, np.pi, 721)
    wave = sum(rng.normal() * k ** -0.75 * np.cos(k * ang + rng.uniform(0, 2 * np.pi)) for k in range(2, 12 if size > 60 else 8))
    wave = (wave - wave.mean()) / max(wave.std(), 1e-6)
    f = np.clip(0.95 + 0.115 * wave, 0.72, 1.0 if frozen else 1.13)
    hold = np.zeros_like(ang)
    bend = lambda t: np.abs((ang - t + np.pi) % (2 * np.pi) - np.pi)
    if not frozen:
        for t in (0.0, np.pi):
            hold = np.maximum(hold, 1 - smooth(0.16, 0.42, bend(t)))
    fixed = [(p["x"], p["z"], 7.0) for p in data["props"] if p["m"] not in SMALL and p is not ice] + [(px, pz, 6.0) for px, pz in still]
    fixed += [(p["x"], p["z"], 6.0) for key in ("people", "markers") for p in data.get(key) or [] if isinstance(p, dict) and "x" in p and "z" in p]
    F = np.array(fixed)
    fr, ft = near(F[:, 0], F[:, 1])
    for (px, pz, m), rr, t in zip(F[(fr < 1.55) & (fr > 0.62)], fr[(fr < 1.55) & (fr > 0.62)], ft[(fr < 1.55) & (fr > 0.62)]):
        wide = m / (rr * min(a, b))
        hold = np.maximum(hold, 1 - smooth(wide, wide * 2.2 + 0.08, bend(t)))
    f = f * (1 - hold) + hold
    shore = lambda t: np.interp(t, ang, f)
    s = shore(th)
    rho = r / s
    old = h[i0:i1, j0:j1]
    change = np.clip(1 - np.interp(th, ang, hold), 0, 1)
    if frozen:
        # drifts of snow lie out over the ice: the ice itself stays as it was
        drift = y + 0.05 + 1.1 * (1 - np.exp(-np.maximum(rho - 1, 0) * 3.2)) + 0.12 * np.sin(th * 23 + r * 9) * smooth(1.0, 1.3, rho)
        w = (1 - smooth(1.25, 1.75, r)) * smooth(0.99, 1.02, rho)
        new = np.where(rho > 1, np.maximum(old, old * (1 - w) + np.maximum(old, drift) * w), old)
    else:
        deep = max(0.5, float(y - np.median(old[r < 0.35])))
        bowl = y - deep * np.clip(1 - rho ** 2, 0, 1) ** 0.7
        bank = y + 0.07 + 0.95 * (1 - np.exp(-np.maximum(rho - 1, 0) * size * 0.13 / 0.95))
        # land lower than the water beside it: a low bank holds the water, and runs out gently
        land = np.maximum(old, y + 0.16 - np.maximum(r - 1.35, 0) * size * 0.03)
        land = np.where(r > 1.9, old, land * (1 - smooth(1.6, 1.9, r)) + old * smooth(1.6, 1.9, r))
        base = np.where(r < 1.06, bank, land)
        w = 1 - smooth(1.02, 1.5, rho)
        out = bank * w + base * (1 - w)
        new = np.where(rho < 1, bowl, out)
        new = ni.gaussian_filter(new, 0.7) * 0.6 + new * 0.4
        # brook mouths, piers and the ends keep their bed; only their banks are held up where the water stood over them
        keep = smooth(0.0, 0.5, change)
        new = new * keep + old * (1 - keep)
        over = (r > 1.01) & (r < 1.9) & (old < y + 0.1) & (keep < 1)
        sd = np.full(r.shape, 99.0)
        P = still[(np.abs(still[:, 0] - cx) < R) & (np.abs(still[:, 1] - cz) < R)]
        if len(P):
            g = np.ones(r.shape, bool)
            g[np.clip(((P[:, 1] + HALF) / D).round().astype(int) - i0, 0, g.shape[0] - 1), np.clip(((P[:, 0] + HALF) / D).round().astype(int) - j0, 0, g.shape[1] - 1)] = False
            sd = ni.distance_transform_edt(g) * D
        new = np.where(over & (sd > 9), np.maximum(new, land), new)
        new = np.where(sd < 7, old, new)
        # the strip of water reaches into the coves
        t = (np.array(rv["flat"], float).reshape(-1, 4)[:, 0] - cx) / a
        for k, v in enumerate(t):
            e = math.sqrt(max(0.0, 1 - v * v))
            rv["flat"][4 * k + 3] = round(float(b * e * (1 + 0.15 * smooth(0.3, 0.75, e))), 2)
    h[i0:i1, j0:j1] = new
    made += 1
    # mud and dark wet earth in a ragged rim, turf above it
    if not frozen:
        S = splat[i0:i1 - 1, j0:j1 - 1].astype(np.float32) / 255
        nn = ni.gaussian_filter(rng.normal(size=r.shape), 1.6)
        nn = (nn / nn.std())[:-1, :-1]
        up = (new - y)[:-1, :-1]
        rim = (smooth(-0.55, -0.1, up) * (1 - smooth(0.02, 0.34, up + nn * 0.09)) * (r[:-1, :-1] < 1.3) * change[:-1, :-1])[..., None]
        sandy = (S[..., SAND] + S[..., BEACH] + S[..., RED])[..., None]
        mud = np.zeros(10, np.float32)
        mud[[PATH, FOREST, MEADOW]] = 0.42, 0.38, 0.20
        dry = (r[:-1, :-1] < 1.16) & (up > 0.12)                                  # the points: turf from the bank beside them
        S = np.where(dry[..., None], S * 0.06 + S[(r[:-1, :-1] > 1.85) & (r[:-1, :-1] < 2.05)].mean(0) * 0.94, S)
        # the old oval's own ring of paler grass breaks up into the turf around it
        past = S[(r[:-1, :-1] > 1.85) & (r[:-1, :-1] < 2.05)].mean(0)
        loose = ni.gaussian_filter(rng.normal(size=r.shape), 3.0)[:-1, :-1]
        loose = smooth(-0.9, 0.5, loose / loose.std()) * 0.92 * smooth(1.02, 1.12, r[:-1, :-1]) * (1 - smooth(1.7, 1.95, r[:-1, :-1])) * (sandy[..., 0] + S[..., PATH] < 0.5)
        S = S * (1 - loose[..., None]) + past * loose[..., None]
        S = S * (1 - rim * 0.85 * (1 - sandy)) + mud * rim * 0.85 * (1 - sandy)
        S = S / S.sum(-1, keepdims=True) * 255
        splat[i0:i1 - 1, j0:j1 - 1] = np.clip(np.round(S), 0, 255).astype(np.uint8)
    # what grows and lies on the shore goes with it
    ground = lambda px, pz, g: float(ni.map_coordinates(g, [[(pz + HALF) / D - i0], [(px + HALF) / D - j0]], order=1)[0])
    for p in data["props"]:
        rr, t = near(p["x"], p["z"])
        if rr < 1.8:
            if p["m"] not in SMALL:
                continue
            was = p["y"] - ground(p["x"], p["z"], old)
            if 0.7 < rr < 1.5 and not frozen:
                go = 1 + (float(shore(t)) - 1) * (1 - float(smooth(1.15, 1.5, rr)))
                p["x"], p["z"] = round(cx + (p["x"] - cx) * go, 2), round(cz + (p["z"] - cz) * go, 2)
            p["y"] = round(was + ground(p["x"], p["z"], new), 3)
            moved_props += 1
    rr, t = near(T[:, 0], T[:, 1])
    pick = (rr < 1.6) & (rr > 0.7)
    go = np.maximum(1 + (shore(t[pick]) - 1) * (1 - smooth(1.15, 1.6, rr[pick])), (shore(t[pick]) * 1.1) / rr[pick])
    if not frozen and pick.any():
        T[pick, 0], T[pick, 1] = cx + (T[pick, 0] - cx) * go, cz + (T[pick, 1] - cz) * go
        moved_trees += int((np.abs(go - 1) > 0.01).sum())
    if not frozen:
        for t in ang[1:-1][(f[1:-1] < f[:-2]) & (f[1:-1] < f[2:]) & (f[1:-1] < 0.93)][:4]:
            for _ in range(int(rng.integers(2, 4))):
                tt = t + rng.normal(0, 0.09)
                k = float(shore(tt)) * rng.uniform(0.97, 1.03)
                px, pz = cx + a * k * math.cos(tt), cz + b * k * math.sin(tt)
                grown.append({"m": "Cattails", "x": round(px, 2), "y": round(ground(px, pz, new) - 0.03, 3), "z": round(pz, 2), "r": round(float(rng.uniform(0, 360)), 1),
                              "s": [round(float(rng.uniform(0.75, 1.15)), 2)] * 3, "col": 0, "c": MARK})

data["props"] += grown
q1 = np.round(np.clip((h + 60) / 700, 0, 1) * 65535).astype(np.int64)
q1 = np.where(np.abs(h - (q0 / 65535 * 700.0 - 60)) > 0.004, q1, q0)
d = q1.copy()
d[:, 1:] = np.diff(q1, axis=1)
open(at("height.bin"), "wb").write(zlib.compress(np.ascontiguousarray((d & 0xFFFF).astype("<u2")).tobytes(), 9))
assert splat.astype(int).sum(-1).min() > 200
open(at("splat.bin"), "wb").write(zlib.compress(splat.tobytes(), 9))
open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print(f"pond shores: {made} ponds and lakes, {(q1 != q0).sum()} points of ground, {moved_props} plants and stones and {moved_trees} trees moved with them, {len(grown)} cattails")
