"""The Old Quarry's benches in cut stone (B1984, build 3769: the steps were painted with the mountain's rubble, which ran in
streaks down every cut). The blocks follow the ground's own steps: for each step of the height map, long sawn and split faces in one plane with
fine joints, many with the drill's half holes down them, a few blocks left standing out. (The first try, small blocks set at many
depths, read as a wall laid by a mason.) build_town_art.py calls bench() for the four
models QuarryBench1 to 4 (one a quarter of the quarry). Rebuild them whenever the quarry's ground changes."""
import json, math, os, random, zlib
import numpy as np

MIDDLE = (1705.0, 42.0, 3752.0)                                  # where the models stand in the world
BANDS = [(20, 31), (31, 42), (42, 49), (49, 56), (56, 63), (63, 70), (70, 77), (77, 84), (84, 91), (91, 98), (98, 105)]
N = 3841
D = 9000.0 / (N - 1)
LAID = []


def ground():
    raw = zlib.decompress(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/World/Data/height.bin"), "rb").read())
    return -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0


def level(h, x0, x1, z0, z1, lv):
    """The lines of height lv, as lists of (x, z), by marching squares; the high ground is on the left."""
    j0, j1, i0, i1 = [int((v + 4500) / D) for v in (x0, x1, z0, z1)]
    nxt = {}
    for i in range(i0, i1):
        for j in range(j0, j1):
            c = [(j, i), (j + 1, i), (j + 1, i + 1), (j, i + 1)]
            v = [h[q[1], q[0]] - lv for q in c]
            if any(q != q for q in v):                                   # no step here (edges())
                continue
            into, out = [], []
            for k in range(4):
                a, b = v[k], v[(k + 1) % 4]
                if (a > 0) != (b > 0):
                    key = tuple(sorted((c[k], c[(k + 1) % 4])))
                    (into if a > 0 else out).append(key)
            for a, b in zip(into, out):
                nxt[a] = b
    def place(key):
        (ja, ia), (jb, ib) = key
        a, b = h[ia, ja] - lv, h[ib, jb] - lv
        t = a / (a - b)
        return -4500 + (ja + (jb - ja) * t) * D, -4500 + (ia + (ib - ia) * t) * D
    lines = []
    starts = [k for k in nxt if k not in set(nxt.values())] + list(nxt)
    seen = set()
    for s in starts:
        line = []
        while s in nxt and s not in seen:
            seen.add(s)
            line.append(place(s))
            s = nxt[s]
        if line:
            line.append(place(s))
        if len(line) > 3:
            lines.append(line)
    return lines


def even(line, step):
    """The line with its steps rounded off, a point every step meters."""
    p = np.array(line)
    for _ in range(3):
        p[1:-1] = p[1:-1] * 0.5 + (p[:-2] + p[2:]) * 0.25
    s = np.concatenate(([0], np.cumsum(np.hypot(*np.diff(p, axis=0).T))))
    t = np.append(np.arange(0, s[-1] - step * 0.5, step), s[-1])                         # to its very end, or a ring stands open
    return np.stack((np.interp(t, s, p[:, 0]), np.interp(t, s, p[:, 1])), 1)


def seeps(x, z):
    """Where water comes out of the hill: a few wide stretches, the same on every bench from top to bottom, thinning out at their
    sides. Chosen block by block, dark and pale faces stood like a checkerboard."""
    a = math.atan2(x - MIDDLE[0], z - MIDDLE[2] + 40.0)
    return math.sin(a * 3.0 + 0.9) + 0.7 * math.sin(a * 7.0 + 2.1)


def weather(x, z, y, rnd):
    """0 for stone cut lately, 1 for most faces, 2 for stone that has stood in the weather longest: high up, and in broad stretches."""
    a = math.atan2(x - MIDDLE[0], z - MIDDLE[2] + 40.0)
    v = (y - 55.0) / 45.0 + 0.5 * math.sin(a * 5.0 + y * 0.11) + 0.35 * math.sin(a * 13.0 - y * 0.23 + 1.0) + rnd.uniform(-0.15, 0.15)
    return 0 if v < -0.45 else 2 if v > 0.42 else 1


def blocks(shut):
    """Every block of the quarry: (x, z) of its two front corners, its out direction, foot, top, front, back, kind."""
    h = ground()

    def H(x, z):
        fx, fz = (np.asarray(x) + 4500) / D, (np.asarray(z) + 4500) / D
        i, j = fz.astype(int), fx.astype(int)
        a, b = fx - j, fz - i
        return (h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b
    rnd = random.Random(1984)
    t = np.arange(-9.0, 9.01, 0.2)
    out = []
    for low, high in BANDS:
        for line in level(h, 1590.0, 1810.0, 3655.0, 3862.0, (low + high) / 2.0):
            p = even(line, 0.25)
            if len(p) < 30:
                continue
            d = np.gradient(p, axis=0)
            k = np.ones(13) / 13
            turn = "wrap" if math.hypot(*(p[0] - p[-1])) < 0.6 else "edge"                     # a ring closes on itself: else its two ends stood open like a wedge
            d = np.stack([np.convolve(np.pad(d[:, q], 6, mode=turn), k, "valid") for q in (0, 1)], 1)
            d /= np.maximum(np.hypot(d[:, 0], d[:, 1]), 1e-6)[:, None]
            if turn == "wrap":
                d[0] = d[-1] = (d[0] + d[-1]) / 2
            n = np.stack((d[:, 1], -d[:, 0]), 1)
            if np.mean(H(*(p + n * 2).T) - H(*(p - n * 2).T)) > 0:
                n = -n
            prof = H(p[:, 0:1] + n[:, 0:1] * t, p[:, 1:2] + n[:, 1:2] * t)                    # from behind the face out
            reach = lambda a, b, z: min(float(t[np.nonzero(row > z)[0].max()]) if (row > z).any() else -9.0 for row in prof[a:b + 1])
            steep = (prof[:, (t > 3.0) & (t < 4.5)].mean(1) < (low + high) / 2.0 - 2.4) & (prof[:, (t < -3.0) & (t > -4.5)].mean(1) > (low + high) / 2.0 + 2.4)
            behind = prof[:, (t < -3.5) & (t > -6)].max(1)                                     # the ground over the face, evened along it
            rises = prof[:, (t < -2.0) & (t > -3.2)].max(1) > high + 0.15                         # no bench behind the edge: the cut goes on up
            lip = np.where(rises, behind, np.minimum(behind, prof[:, (t < -1.4) & (t > -2.6)].max(1)))        # a ramp may run along the top
            behind = lip
            behind = np.convolve(np.pad(behind, 8, mode="edge"), np.ones(17) / 17, "valid")
            behind = np.where(rises, behind, np.minimum(behind, lip + 0.1))
            falls = prof[:, :-3] - prof[:, 3:] > 0.2                                           # where the ground still drops, 60 cm by 60 cm
            base = np.array([t[np.argmax(~row[t[:-3] >= 0]) + np.count_nonzero(t < 0)] for row in falls])      # the foot of the face itself, not of a ramp along it
            # in the pit, a ramp runs along the foot (the ground drops again within 5 m, or climbs along the face): these faces must leave it its width
            ramp = np.array([row[(t > f_ + 0.4) & (t < f_ + 5.0)].min() < row[np.searchsorted(t, min(f_ + 0.4, 8.8))] - 1.2 if f_ < 7 else False for row, f_ in zip(prof, base)])
            stand = np.array([row[np.searchsorted(t, min(f_ + 0.8, 8.8))] for row, f_ in zip(prof, base)])
            climb = np.abs(np.roll(stand, -8) - np.roll(stand, 8)) > 0.22
            ramp = (ramp | climb) & (high < 42.5)
            ramp = np.convolve(np.pad(ramp.astype(float), 6, mode="edge"), np.ones(13), "valid") > 0.5
            near = lambda a, b: any(shut(*p[q], n[q]) for q in range(a, b + 1, 2))
            at = 0
            while at < len(p) - 8:                                                           # stretches of 14 to 34 m between faults, each cut back as one face
                size = int(rnd.uniform(56, 136))
                end = min(len(p) - 1, at + size)
                if len(p) - 1 - end < 24:
                    end = len(p) - 1
                count = rnd.choice((1, 2, 2)) if high - low < 9 else rnd.choice((2, 3))
                beds = [rnd.uniform(0.8, 1.9) for _ in range(count)]
                beds = [low + (high - low) * sum(beds[:q]) / sum(beds) for q in range(count + 1)]
                cut = rnd.uniform(0.0, 0.5)
                laid = np.zeros(len(p), bool)                                                 # where the bed below has its faces
                for c in range(count):
                    here = np.zeros(len(p), bool)
                    z0, z1 = beds[c], beds[c + 1]
                    # how far out the ground comes along the stretch, evened so that the whole bed is one plane and still covers it
                    far = []
                    for row, foot_ in zip(prof[at:end + 1], base[at:end + 1]):                                               # where a ramp or a heap comes up in front, the bed stands on that
                        over = np.nonzero((row > max(z0 + 0.15, row[(t > 2.5) & (t < 6)].min() + 0.5)) & (t < 5.0))[0]
                        far.append(min(float(t[over.max()]), foot_ + 0.25) if len(over) else -9.0)
                    far = np.array(far)
                    w = 10
                    wide = np.lib.stride_tricks.sliding_window_view(np.pad(far, w, mode="edge"), 2 * w + 1).max(1)
                    wide = np.convolve(np.pad(wide, w, mode="edge"), np.ones(2 * w + 1) / (2 * w + 1), "valid")
                    step = (cut + (count - 1 - c) * rnd.uniform(0.02, 0.22))                     # the lower beds stand a little farther out
                    a = at
                    while a < end:
                        b = min(end, a + int(rnd.uniform(24, 72)))
                        if end - b < 10:
                            b = end
                        while b - a > 7:                                                      # a long face only where the bench runs straight
                            q = p[a:b + 1] - p[a]
                            u = q[-1] / max(1e-6, math.hypot(*q[-1]))
                            if np.abs(q[:, 0] * u[1] - q[:, 1] * u[0]).max() < (0.2 if ramp[a:b + 1].any() else 0.4) and np.ptp(far[a - at:b - at + 1]) < (0.9 if ramp[a:b + 1].any() else 2.6) and not near(a, b):
                                break
                            b -= 2
                        mid, pit = (a + b) // 2, ramp[a:b + 1].any()
                        x, z = p[mid]
                        if steep[a:b + 1].mean() > 0.6 and not near(a, b):
                            top = float(behind[a:b + 1].max())
                            foot = float(prof[a:b + 1][:, (t > 2.5) & (t < 6)].min())
                            if z0 < top - 0.25 and z1 > foot + 0.1:
                                last = z1 >= min(high, top) - 0.05
                                zt = [float(np.clip(behind[q] + 0.03, z0 + 0.15, z1 + 5.9 if z1 >= high - 0.05 and rises[a:b + 1].mean() > 0.35 else z1)) for q in (a, b)]      # the top runs with the hill (a cut less than 6 m higher has no band of its own; never up over a bench), no stairs on the skyline
                                edge = far[a - at:b - at + 1]
                                edge = np.minimum(edge, edge.min() + (0.9 if pit else 2.6))                                     # where the ground turns under a short one it would stand out free
                                f = max(edge.max(), min(edge.max() + (0.0 if pit else 0.7), float(wide[a - at:b - at + 1].max()))) + (0.0 if pit else 0.15) + step * (0.12 if pit else 1.0)
                                f += rnd.uniform(0.25, 0.6) if rnd.random() < 0.10 and not pit else rnd.uniform(0.0, 0.05)     # a few blocks were left standing
                                here[a:b + 1] = True
                                out.append(dict(a=p[a], b=p[b], n=n[mid], na=n[a], nb=n[b], z0=max(z0, foot - 0.4) if laid[a + 1:b].all() else min(z0, foot) - 0.4, z1=zt, f=f,
                                                back=min(8.0, max(2.2, f - reach(a, b, min(zt) - 0.12) + 0.8)) if last or min(zt) < z1 - 0.01 else max(2.2, f + 0.8), pit=bool(pit), drilled=rnd.random() < 0.5, tone=weather(x, z, z0, rnd), foot=foot, old=seeps(x, z) + rnd.uniform(-0.55, 0.55) > 0.85))
                        a = b
                    laid = here
                at = end
    for o in out:
        clear(h, o)
    return out


def drawn(h, x, z, pick=max):
    """The ground as the game draws it: each cell is two flat triangles. Cut either way, the higher one (or with pick=min the lower)."""
    fx, fz = (x + 4500) / D, (z + 4500) / D
    j, i = int(fx), int(fz)
    a, b = fx - j, fz - i
    p, q, r, s = h[i, j], h[i, j + 1], h[i + 1, j], h[i + 1, j + 1]
    return pick(p + (q - p) * a + (s - q) * b if a > b else p + (s - r) * a + (r - p) * b,
                p + (q - p) * a + (r - p) * b if a + b < 1 else s + (r - s) * (1 - a) + (q - s) * (1 - b))


def clear(h, o):
    """Brings a face out until the corners of the ground no longer stick through it: rows of gray teeth stood along the feet of the
    walls (B2454). In the pit it may come out only 20 cm, because the ramps there need their width."""
    if o["pit"] and o["z0"] < 29.0 and o["a"][1] < 3690.0:                      # beside the lowest ramp, its narrowest place: 2.1 m was left
        o["f"] -= 0.25
        return
    a, b, n = np.array(o["a"]), np.array(o["b"]), np.array(o["n"])
    along = [a + (b - a) * u for u in np.linspace(0.02, 0.98, max(8, int(math.hypot(*(b - a)) / 0.3)))]
    feet = [max(o["z0"] + 0.4, min(drawn(h, *(q + n * (o["f"] + k))) for k in (0.8, 1.6, 2.5))) for q in along]
    f, most = o["f"], 0.2 if o["pit"] else 2.4

    def teeth(f):
        return sum(max(0.0, min(drawn(h, *(q + n * f)), min(o["z1"])) - g - 0.25) for q, g in zip(along, feet))
    tried = [(teeth(f + k), k) for k in np.arange(0.0, most + 0.01, 0.1)]
    least = min(t for t, _ in tried)
    k = next(k for t, k in tried if t <= least + 0.3)                     # the nearest place that is as clean as it gets
    o["f"], o["back"] = f + k, min(9.5, o["back"] + k)


def footing(o, x, z):
    """Where a point lies on a block: along it in meters, out from its corners' line, and the block's length there. Its ends are cut
    toward the next blocks (as in bench()), so it widens or narrows behind its face."""
    a, b, n = o["a"], o["b"], o["n"]
    L = math.hypot(b[0] - a[0], b[1] - a[1])
    u = ((b[0] - a[0]) / L, (b[1] - a[1]) / L)
    k = n[0] * u[0] + n[1] * u[1]
    n = (n[0] - u[0] * k, n[1] - u[1] * k)
    w = math.hypot(*n)
    n = (n[0] / w, n[1] / w)
    d = (x - a[0]) * n[0] + (z - a[1]) * n[1]
    lean = [(w[0] * u[0] + w[1] * u[1]) / max(0.8, w[0] * n[0] + w[1] * n[1]) * d for w in (o["na"], o["nb"])]
    return (x - a[0]) * u[0] + (z - a[1]) * u[1] - lean[0], d, max(0.1, L + lean[1] - lean[0])


def spikes(h, all_):
    """Points of the wall faces where the ground stands out through them: (corner of the ground there, the height it should have)."""
    low = {}
    for o in all_:
        a, b, n = np.array(o["a"]), np.array(o["b"]), np.array(o["n"])
        for u in np.linspace(0.0, 1.0, max(8, int(math.hypot(*(b - a)) / 0.25))):
            p = a + (b - a) * u + n * o["f"]
            foot = max(o["z0"] + 0.4, min(drawn(h, *(p + n * k)) for k in (0.8, 1.6, 2.5)))
            if min(drawn(h, *p), min(o["z1"])) < foot + 0.2:
                continue
            j, i = int((p[0] + 4500) / D), int((p[1] + 4500) / D)
            for key in ((i, j), (i, j + 1), (i + 1, j), (i + 1, j + 1)):
                if h[key] > foot + 0.1 and (-4500 + key[1] * D - p[0]) * n[0] + (-4500 + key[0] * D - p[1]) * n[1] < 0.3:
                    low[key] = min(low.get(key, 999.0), foot)
    return low


def edges(h, shut, all_):
    """The steps that have no whole bench over them: beside a ramp the cut is low at one end and high at the other, and its bare ground stood
    in big sawteeth, one tooth to a cell of the height map (B2465). Long blocks whose tops run with the ramp stand along each of them."""
    i0, i1, j0, j1 = [int((v + 4500) / D) for v in (3650.0, 3866.0, 1586.0, 1814.0)]
    w = np.lib.stride_tricks.sliding_window_view(h[i0 - 1:i1 + 1, j0 - 1:j1 + 1], (3, 3)).reshape(i1 - i0, j1 - j0, 9)
    hi, lo = w.max(2), w.min(2)
    F = np.full(h.shape, np.nan)
    F[i0:i1, j0:j1] = np.where(hi - lo > 0.55, h[i0:i1, j0:j1] - (hi + lo) / 2, np.nan)
    rnd, out = random.Random(2465), []

    def covered(x, z, y):
        for o in all_:
            if abs(o["a"][0] - x) + abs(o["a"][1] - z) < 45 and o["z0"] - 0.3 < y < max(o["z1"]) + 0.3:
                s, d, L = footing(o, x, z)
                if 0.0 < s < L and o["f"] - o["back"] - 0.5 < d < o["f"] + 1.3:
                    return True
        return False
    for line in level(F, 1590.0, 1810.0, 3655.0, 3862.0, 0.0):
        p = even(line, 0.25)
        if len(p) < 12:
            continue
        q = np.pad(p, ((14, 14), (0, 0)), mode="reflect", reflect_type="odd")                # the stairs of the grid, evened out to one run
        k = np.hanning(31)[1:-1]
        p = np.stack([np.convolve(q[:, c], k / k.sum(), "valid") for c in (0, 1)], 1)
        d = np.gradient(p, axis=0)
        d /= np.maximum(np.hypot(d[:, 0], d[:, 1]), 1e-6)[:, None]
        n = np.stack((d[:, 1], -d[:, 0]), 1)
        G = lambda t: np.array([drawn(h, *(a + b * t)) for a, b in zip(p, n)])
        if np.mean(G(2.0) - G(-2.0)) > 0:
            n = -n
        g4 = [G(t) for t in (-4.4, -2.0, -1.6, 1.6, 2.0, 4.4)]                                 # a cut drops at once; a hillside goes on sloping on both its sides
        sharp = g4[2] - g4[3] - 3.2 * np.maximum(0.0, np.minimum(g4[0] - g4[1], g4[4] - g4[5])) / 2.4
        even_ = lambda v: np.convolve(np.pad(v, 6, mode="edge"), np.ones(13) / 13, "valid")
        sharp = np.convolve(np.pad(sharp, 20, mode="edge"), np.ones(41) / 41, "valid")
        top, foot = even_(np.median([G(-t) for t in (1.6, 2.0, 2.4, 2.8, 3.2)], 0)), even_(np.min([G(t) for t in (1.3, 1.8, 2.3)], 0))
        free = np.array([top[c] - foot[c] > 0.45 and sharp[c] > 0.5 and not (covered(*p[c], (top[c] + foot[c]) / 2) and covered(*p[c], max((top[c] + foot[c]) / 2, top[c] - 0.9))) and not shut(*p[c], n[c]) for c in range(len(p))])
        at = 0
        while at < len(p):
            if not free[at]:
                at += 1
                continue
            end = at
            while end < len(p) - 1 and free[end + 1]:
                end += 1
            if end - at < 8 or (top - foot)[at:end + 1].max() < 1.0:      # a bump of the hillside
                at = end + 1
                continue
            a, last, end = max(0, at - 2), min(len(p) - 1, end + 2), end + 1                  # a little way into the blocks beside it
            cut, run = rnd.uniform(0.0, 0.05), []
            while last - a > 5:
                b = min(last, a + int(rnd.uniform(20, 46)))
                if last - b < 10:
                    b = last
                while b - a > 10:
                    u = (p[b] - p[a]) / max(1e-6, math.hypot(*(p[b] - p[a])))
                    r = p[a:b + 1] - p[a]
                    if np.abs(r[:, 0] * u[1] - r[:, 1] * u[0]).max() < 0.25 and np.abs(top[a:b + 1] - np.linspace(top[a], top[b], b - a + 1)).max() < 0.12:
                        break
                    b -= 2
                mid, low = p[(a + b) // 2], float(foot[a:b + 1].min())
                beds = [low - 0.4, None]
                if min(top[a], top[b]) - low > 4.6:
                    beds.insert(1, low + (min(top[a], top[b]) - low) * rnd.uniform(0.4, 0.6))
                for c in range(len(beds) - 1):
                    zt = [float(top[a]) + 0.03, float(top[b]) + 0.03] if beds[c + 1] is None else [beds[c + 1]] * 2
                    f = 0.1 + cut + rnd.uniform(0.0, 0.04) + (0.06 if beds[c + 1] is not None else 0.0)
                    o = dict(a=p[a], b=p[b], n=n[(a + b) // 2], na=n[a], nb=n[b], z0=beds[c], z1=zt, f=f, back=f + 2.7, pit=low < 41.0, drilled=rnd.random() < 0.5,
                             tone=weather(*mid, beds[c], rnd), foot=low, old=seeps(*mid) + rnd.uniform(-0.55, 0.55) > 0.85)
                    clear(h, o)
                    run.append(o)
                a = b
            for o in run:
                f = o["f"] if o["pit"] else max(r["f"] for r in run)                         # one even face along the whole ramp
                o["f"], o["back"] = f, o["back"] + f - o["f"]
            out += run
            at = end
    return out


def undercut(h, all_):
    """Lowers the corners of the ground that stand out through the walls down to the walls' feet, and makes the blocks over them deep enough to cover the
    gap (B2460). A corner is let be when some of the ground around it has no block over it at its own height: no one may fall in behind a wall.
    Returns the new ground and the lowered corners. The world's own height map is not touched: WorldBuilder.cs lowers them from quarry_cut.json."""
    g, kept = h.copy(), set()
    for _ in range(6):
        low = {k: v for k, v in spikes(g, all_).items() if k not in kept}
        if not low:
            break
        for (i, j), foot in low.items():
            old, backs = g[i, j], {}
            g[i, j] = foot - 0.05
            good = True
            for dz in np.arange(-0.96, 0.97, 0.16):
                for dx in np.arange(-0.96, 0.97, 0.16):
                    x, z = -4500 + (j + dx) * D, -4500 + (i + dz) * D
                    was, now = drawn(h, x, z, min), drawn(g, x, z, min)
                    if was - now < 0.15:
                        continue
                    over = False
                    for k, o in enumerate(all_):
                        if abs(o["a"][0] - x) + abs(o["a"][1] - z) > 40:
                            continue
                        s, d, L = footing(o, x, z)
                        if not -0.1 < s < L + 0.1 or d > o["f"] + 2.5:
                            continue
                        if d > o["f"] - 0.05:                         # before the face: open air is right there, as long as it stands on the foot
                            over |= now > o["foot"] - 0.3 and was > now and o["z0"] < now + 0.6
                            continue
                        top = o["z1"][0] + (o["z1"][1] - o["z1"][0]) * min(1.0, max(0.0, s / L))
                        need = o["f"] - d + 0.35
                        off = top - 0.03 * (o["f"] - d) - was                    # how far its top lies over the old ground; close to the edge a ledge may lie lower
                        if need < 7.5 and (-1.3 if need < 2.5 else -0.6) < off < 0.6 or off > 0.3 and need < o["back"]:
                            over = True
                            if need > o["back"]:
                                backs[k] = max(backs.get(k, 0.0), need)
                    good &= over
            if good:
                for k, need in backs.items():
                    all_[k]["back"] = max(all_[k]["back"], need)
            else:
                g[i, j] = old
                kept.add((i, j))
    return g, {(int(i), int(j)): float(g[i, j]) for i, j in np.argwhere(g != h)}, kept


def bench(m, quarter, rnd, V):
    """Lays one quarter's blocks into the mesh m (build_town_art's Mesh); V makes a vector."""
    def shut(x, z, n):
        for cx, cz, r in ((1668.0, 3765.0, 9.5), (1656.0, 3680.0, 7.0)):                     # the gallery's mouth, the shed
            if math.hypot(x - cx, z - cz) < r:
                return True
        return False
    import bmesh
    bm, h = m.bm, ground()

    def H(x, z):
        fx, fz = (x + 4500) / D, (z + 4500) / D
        j, i = int(fx), int(fz)
        a, b = fx - j, fz - i
        return (h[i, j] * (1 - a) + h[i, j + 1] * a) * (1 - b) + (h[i + 1, j] * (1 - a) + h[i + 1, j + 1] * a) * b
    told = 0
    if not LAID:                                                                              # the same for all four quarters
        every = blocks(shut)
        every += edges(h, shut, every)
        LAID.extend((every, *undercut(h, every)))
    all_, h, low, _ = LAID
    with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/World/Data/quarry_cut.json"), "w") as f_:
        json.dump({"row": [k[0] for k in low], "col": [k[1] for k in low], "height": [round(v, 2) for v in low.values()]}, f_)
    for o in all_:
        side = tuple(rnd.uniform(-0.03, 0.03) for _ in range(4))
        e = rnd.uniform(0.01, 0.03) if rnd.random() < 0.85 else rnd.uniform(0.05, 0.14)
        mx, mz = (o["a"] + o["b"]) / 2
        if (mx > MIDDLE[0]) + 2 * (mz > MIDDLE[2]) != quarter:
            continue
        told += 1
        a, b, n = np.array(o["a"]), np.array(o["b"]), np.array(o["n"])
        chord = b - a
        wide = math.hypot(*chord)
        u_ = chord / wide
        n = n - u_ * n.dot(u_)
        n /= math.hypot(*n)
        a, b = a + u_ * 0.006, b - u_ * 0.006
        lo, (ha, hb) = o["z0"], o["z1"]
        ends = []
        for w in (o["na"], o["nb"]):                                                          # each end is cut toward the next block, so no wedge stands open between them
            w = np.array(w) / max(0.8, float(np.dot(w, n)))
            ends.append(w)

        def hi(u):
            return ha + (hb - ha) * u - 0.004
        mat = "t_quarryface_old" if o["old"] else ("t_quarryface_new", "t_quarryface", "t_quarryface_gray")[o["tone"]]

        def put(u, d, z):
            q = a + (b - a) * u + (ends[0] * (1 - u) + ends[1] * u) * d
            return V((-(q[0] - MIDDLE[0]), -(q[1] - MIDDLE[2]), z - MIDDLE[1]))

        def at(u, v, d=0.0):                                                                  # a point of the front, d behind it
            return put(u, o["f"] + (side[0] * (1 - u) + side[1] * u) * (1 - v) + (side[2] * (1 - u) + side[3] * u) * v - d, lo + (hi(u) - lo) * v)

        def quad(*q):
            f = bm.faces.new([bm.verts.new(c) for c in q])
            f.normal_update()
            if f.normal.dot(f.calc_center_median() - heart) < 0:
                f.normal_flip()
            m._tag([f], mat if abs(f.normal.z) < 0.7 else "t_quarrytop")           # the tops are the bench's own trodden dust and chips
        heart = put(0.5, o["f"] - o["back"] * 0.5, (lo + hi(0.5)) / 2)
        eu, ev = e / wide, min(0.2, e / (min(ha, hb) - lo))
        stop = 1 - ev
        if o["drilled"] and min(ha, hb) - lo > 0.8 and wide > 1.2:                                     # half holes 30 cm apart, from the top down to where the stone broke
            stop = rnd.uniform(0.05, 0.6)
            k_ = max(3, int(wide / 0.34))
            cuts = [(eu, 0.0)]
            for k in range(1, k_):
                u, r = k / k_, 0.034 / wide
                cuts += [(u - r, 0.0), (u, 0.04), (u + r, 0.0)]
            cuts.append((1 - eu, 0.0))
            for (u0, d0), (u1, d1) in zip(cuts, cuts[1:]):
                quad(at(u0, stop, d0), at(u1, stop, d1), at(u1, 1 - ev, d1), at(u0, 1 - ev, d0))
        quad(at(eu, ev), at(1 - eu, ev), at(1 - eu, stop), at(eu, stop))
        quad(at(0, 0, e), at(1, 0, e), at(1 - eu, ev), at(eu, ev))
        quad(at(eu, 1 - ev), at(1 - eu, 1 - ev), at(1, 1, e), at(0, 1, e))
        quad(at(0, 0, e), at(eu, ev), at(eu, 1 - ev), at(0, 1, e))
        quad(at(1 - eu, ev), at(1, 0, e), at(1, 1, e), at(1 - eu, 1 - ev))
        bk, sink = o["f"] - o["back"], 0.03 * o["back"]
        quad(at(0, 1, e), at(1, 1, e), put(1, bk, hi(1) - sink), put(0, bk, hi(0) - sink))                     # the back edge goes under the ground, so no slab's outline shows
        quad(put(0, bk, lo), at(0, 0, e), at(0, 1, e), put(0, bk, hi(0) - sink))
        quad(put(0, bk, lo), put(1, bk, lo), put(1, bk, hi(1) - sink), put(0, bk, hi(0) - sink))
        quad(at(1, 0, e), put(1, bk, lo), put(1, bk, hi(1) - sink), at(1, 1, e))
        # what fell from the face lies at its foot: split corners and chips, thickest close in; none where a ramp needs its width
        if o["z0"] > o["foot"] + 0.2 or rnd.random() < 0.15:
            continue
        for _ in range(int(wide * rnd.uniform(0.8, 3.2))):
            u = rnd.random()
            r_, out = 0.07 + 0.55 * rnd.random() ** 3, 7.0 * rnd.random() ** 3
            r_ *= 1.0 if out < 1.5 else 0.5
            x, y = a + (b - a) * u + n * (o["f"] + r_ * 0.3 + out)
            z = H(x, y)
            if any(abs(H(x + n[0] * q + u_[0] * w, y + n[1] * q + u_[1] * w) - z) > 0.12 for q in (0.5, 2.0, 4.0, 6.0) for w in (-2.0, 2.0)):       # only on a wide, level floor
                continue
            turn, lean = rnd.uniform(0, 6.283), rnd.uniform(-0.35, 0.35)
            sx, sy, sz = r_ * rnd.uniform(0.8, 1.3), r_ * rnd.uniform(0.6, 0.95), r_ * rnd.uniform(0.4, 0.8)
            vs = []
            for c in range(8):
                p = [(1 if c >> q & 1 else -1) * (sx, sy, sz)[q] * rnd.uniform(0.55, 1.0) for q in range(3)]
                p[2] += p[0] * lean
                vs.append(bm.verts.new(V((-(x + p[0] * math.cos(turn) - p[1] * math.sin(turn) - MIDDLE[0]), -(y + p[0] * math.sin(turn) + p[1] * math.cos(turn) - MIDDLE[2]),
                                          z + sz * 0.45 + p[2] - MIDDLE[1]))))
            hull = bmesh.ops.convex_hull(bm, input=vs)
            m._tag([g for g in hull["geom"] if isinstance(g, bmesh.types.BMFace)], "quarry_loose")
            bmesh.ops.delete(bm, geom=list({g for g in hull["geom_interior"] + hull["geom_unused"] if isinstance(g, bmesh.types.BMVert)}), context="VERTS")
    print("quarry bench", quarter, told, "blocks")
