"""The Old Quarry's benches in cut stone (B1984, build 3769: the steps were painted with the mountain's rubble, which ran in
streaks down every cut). The blocks follow the ground's own steps: for each step of the height map, long sawn and split faces in one plane with
fine joints, many with the drill's half holes down them, a few blocks left standing out. (The first try, small blocks set at many
depths, read as a wall laid by a mason.) build_town_art.py calls bench() for the four
models QuarryBench1 to 4 (one a quarter of the quarry). Rebuild them whenever the quarry's ground changes."""
import math, os, random, zlib
import numpy as np

MIDDLE = (1705.0, 42.0, 3752.0)                                  # where the models stand in the world
BANDS = [(20, 31), (31, 42), (42, 49), (49, 56), (56, 63), (63, 70), (70, 77), (77, 84), (84, 91), (91, 98), (98, 105)]
N = 3841
D = 9000.0 / (N - 1)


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
    t = np.arange(0, s[-1], step)
    return np.stack((np.interp(t, s, p[:, 0]), np.interp(t, s, p[:, 1])), 1)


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
            d = np.stack([np.convolve(np.pad(d[:, q], 6, mode="edge"), k, "valid") for q in (0, 1)], 1)
            d /= np.maximum(np.hypot(d[:, 0], d[:, 1]), 1e-6)[:, None]
            n = np.stack((d[:, 1], -d[:, 0]), 1)
            if np.mean(H(*(p + n * 2).T) - H(*(p - n * 2).T)) > 0:
                n = -n
            prof = H(p[:, 0:1] + n[:, 0:1] * t, p[:, 1:2] + n[:, 1:2] * t)                    # from behind the face out
            reach = lambda a, b, z: max(float(t[np.nonzero(row > z)[0].max()]) if (row > z).any() else -9.0 for row in prof[a:b + 1:2])
            steep = (prof[:, (t > 3.0) & (t < 4.5)].mean(1) < (low + high) / 2.0 - 2.4) & (prof[:, (t < -3.0) & (t > -4.5)].mean(1) > (low + high) / 2.0 + 2.4)
            at = 0
            while at < len(p) - 8:                                                           # stretches of 14 to 34 m between faults, each cut back as one face
                size = int(rnd.uniform(56, 136))
                end = min(len(p) - 1, at + size)
                if len(p) - 1 - end < 24:
                    end = len(p) - 1
                count = rnd.choice((1, 2, 2)) if high - low < 9 else rnd.choice((2, 3))
                beds = [rnd.uniform(0.8, 1.9) for _ in range(count)]
                beds = [low + (high - low) * sum(beds[:q]) / sum(beds) for q in range(count + 1)]
                old, cut = rnd.random() < 0.3, rnd.uniform(0.0, 0.5)
                for c in range(count):
                    z0, z1 = beds[c], beds[c + 1]
                    # how far out the ground comes along the stretch, evened so that the whole bed is one plane and still covers it
                    far = np.array([float(t[np.nonzero(row > z0 + 0.15)[0].max()]) if (row > z0 + 0.15).any() else -9.0 for row in prof[at:end + 1]])
                    w = 10
                    wide = np.lib.stride_tricks.sliding_window_view(np.pad(far, w, mode="edge"), 2 * w + 1).max(1)
                    wide = np.convolve(np.pad(wide, w, mode="edge"), np.ones(2 * w + 1) / (2 * w + 1), "valid")
                    step = cut + (count - 1 - c) * rnd.uniform(0.02, 0.22)                     # the lower beds stand a little farther out
                    a = at
                    while a < end:
                        b = min(end, a + int(rnd.uniform(16, 44)))
                        if end - b < 10:
                            b = end
                        while b - a > 7:                                                      # a long face only where the bench runs straight
                            q = p[a:b + 1] - p[a]
                            u = q[-1] / max(1e-6, math.hypot(*q[-1]))
                            if np.abs(q[:, 0] * u[1] - q[:, 1] * u[0]).max() < 0.28:
                                break
                            b -= 2
                        mid = (a + b) // 2
                        x, z = p[mid]
                        if steep[a:b + 1].mean() > 0.6 and not shut(x, z, n[mid]):
                            top = float(np.percentile(prof[a:b + 1][:, (t < -3.5) & (t > -6)].max(1), 12))                 # the ground behind
                            foot = float(prof[a:b + 1][:, (t > 2.5) & (t < 6)].min())
                            if z0 < top - 0.25 and z1 > foot + 0.1:
                                last = z1 >= min(high, top) - 0.05
                                zt = min(z1, top + 0.05) if top < high + 1.5 else z1
                                edge = far[a - at:b - at + 1]
                                if edge.max() - edge.min() > 2.6 or edge.max() > 4.5:                         # the ground turns under it: it would stand out free
                                    a = b
                                    continue
                                f = max(edge.max(), min(edge.max() + 0.7, float(wide[a - at:b - at + 1].max()))) + 0.15 + step
                                f += rnd.uniform(0.25, 0.6) if rnd.random() < 0.10 else rnd.uniform(0.0, 0.05)     # a few blocks were left standing
                                out.append(dict(a=p[a], b=p[b], n=n[mid], z0=max(z0, foot - 0.4) if c else min(z0, foot) - 0.4, z1=zt + (rnd.uniform(0.0, 0.03) if last else 0), f=f,
                                                back=min(5.0, max(2.2, f - reach(a, b, zt - 0.12) + 0.8)) if last else 2.2, drilled=rnd.random() < 0.5, old=old))
                        a = b
                at = end
    return out


def bench(m, quarter, rnd, V):
    """Lays one quarter's blocks into the mesh m (build_town_art's Mesh); V makes a vector."""
    def shut(x, z, n):
        for cx, cz, r in ((1668.0, 3765.0, 9.5), (1656.0, 3680.0, 7.0)):                     # the gallery's mouth, the shed
            if math.hypot(x - cx, z - cz) < r:
                return True
        return False
    bm = m.bm
    told = 0
    for o in blocks(shut):
        side = tuple(rnd.uniform(-0.03, 0.03) for _ in range(4))
        e = rnd.uniform(0.015, 0.04) if rnd.random() < 0.8 else rnd.uniform(0.06, 0.16)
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
        lo, hi = o["z0"], o["z1"] - 0.004
        mat = "t_quarryface_old" if o["old"] else "t_quarryface"

        def put(u, d, z):
            q = a + (b - a) * u + n * d
            return V((-(q[0] - MIDDLE[0]), -(q[1] - MIDDLE[2]), z - MIDDLE[1]))

        def at(u, v, d=0.0):                                                                  # a point of the front, d behind it
            return put(u, o["f"] + (side[0] * (1 - u) + side[1] * u) * (1 - v) + (side[2] * (1 - u) + side[3] * u) * v - d, lo + (hi - lo) * v)

        def quad(*q):
            f = bm.faces.new([bm.verts.new(c) for c in q])
            f.normal_update()
            if f.normal.dot(f.calc_center_median() - heart) < 0:
                f.normal_flip()
            m._tag([f], mat if abs(f.normal.z) < 0.7 else "t_quarryface")          # seepage runs down the faces, not across the tops
        heart = put(0.5, o["f"] - o["back"] * 0.5, (lo + hi) / 2)
        eu, ev = e / wide, min(0.2, e / (hi - lo))
        stop = 1 - ev
        if o["drilled"] and hi - lo > 0.8 and wide > 1.2:                                     # half holes 30 cm apart, from the top down to where the stone broke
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
        bk = o["f"] - o["back"]
        quad(at(0, 1, e), at(1, 1, e), put(1, bk, hi), put(0, bk, hi))
        quad(put(0, bk, lo), at(0, 0, e), at(0, 1, e), put(0, bk, hi))
        quad(put(0, bk, lo), put(1, bk, lo), put(1, bk, hi), put(0, bk, hi))
        quad(at(1, 0, e), put(1, bk, lo), put(1, bk, hi), at(1, 1, e))
    print("quarry bench", quarter, told, "blocks")
