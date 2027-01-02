"""The ends of each pond run up under its bank (B1984): the water strip of every pond stopped short at both ends with a straight edge
that hung 10 to 30 cm over the mud, and you could see under it from the shore. Each end now goes on until the ground is over
it, by 6 m at most (an end that meets a brook or the canal stays as it is). A second run finds nothing to do. Before water_depth.py:
python3 -I pond_ends.py <Assets/World/Data>"""
import json, math, os, sys, zlib
import numpy as np

at = lambda name: os.path.join(sys.argv[1], name)
data = json.load(open(at("props.json"), encoding="utf-8"))
H = (np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D, STEP = 9000.0 / 3840, 0.75


def ground(x, z):
    fx, fz = (x + 4500) / D, (z + 4500) / D
    i, j = int(fz), int(fx)
    u, v = fx - j, fz - i
    return float((H[i, j] * (1 - u) + H[i, j + 1] * u) * (1 - v) + (H[i + 1, j] * (1 - u) + H[i + 1, j + 1] * u) * v)


def over(p, side, half):
    """How high the water hangs over the ground along an end: the worst of nine spots."""
    return max(p[1] - ground(p[0] + side[0] * half * t, p[2] + side[1] * half * t) for t in np.linspace(-1, 1, 9))


done, widened, left = 0, 0, []
for n, r in enumerate(data["rivers"]):
    f = [list(map(float, r["flat"][i:i + 4])) for i in range(0, len(r["flat"]), 4)]
    if len(f) > 60 or max(p[1] for p in f) - min(p[1] for p in f) > 0.02:
        continue
    for back in (True, False):
        a, b = (f[0], f[1]) if back else (f[-1], f[-2])
        far = math.hypot(a[0] - b[0], a[2] - b[2])
        way = ((a[0] - b[0]) / far, (a[2] - b[2]) / far)
        side = (-way[1], way[0])
        if over(a, side, a[3]) < 0.02:
            continue
        add, p = [], a
        while over(p, side, p[3]) >= 0.02 and len(add) * STEP < 6.0:
            p = [p[0] + way[0] * STEP, p[1], p[2] + way[1] * STEP, p[3] * 0.9]
            add.append(p)
        if over(p, side, p[3]) >= 0.02:
            left.append((n, round(a[0]), round(a[2])))
            continue
        dry = sum(ground(q[0], q[2]) > q[1] - 0.02 for q in add) * STEP
        if dry > 1.6:                                                             # the build wants the middle of every pond wet (StreamCheck)
            left.append((n, round(a[0]), round(a[2]), "dry %.1f" % dry))
            continue
        add = [[round(v, 3) for v in q] for q in add]
        f = add[::-1] + f if back else f + add
        done += 1
    for k in range(1, len(f) - 1):                                                # a side that hangs over a low spot of the bank goes under it too
        was = f[k][3]
        for q in range(14):
            dx, dz = f[k + 1][0] - f[k - 1][0], f[k + 1][2] - f[k - 1][2]
            s = (-dz / math.hypot(dx, dz), dx / math.hypot(dx, dz))
            rim = lambda e, i, t: [(1 - t) * (f[k][c] + e * s[c // 2] * f[k][3]) + t * (f[i][c] + e * s[c // 2] * f[i][3]) for c in (0, 2)]
            gap = max(f[k][1] - ground(*rim(e, i, t)) for e in (-1, 1) for i in (k - 1, k + 1) for t in (0, 0.25, 0.5))
            if gap < 0.03:
                widened += q > 0
                break
            if gap > 0.3 or q == 13:                                              # a brook runs in here, or the ground never rises: as it was
                f[k][3] = was
                break
            f[k][3] = round(f[k][3] + 0.3, 3)
    r["flat"] = [v for p in f for v in p]
if done or widened:
    json.dump(data, open(at("props.json"), "w", encoding="utf-8"))
print("pond ends: %d run up under the bank, %d places wider at low spots, left as they are: %s" % (done, widened, left))
