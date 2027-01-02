"""What the sea grows on old stone (B1984): the sea city's columns were clean, even plaster.

    python3 -I mer_growth.py -- <world_art_dir>     draws Textures/Town/mer_{column,wall}_{diff,nor}.jpg (needs numpy, pillow)

The picture runs once around a column and once up 5.6 m: a brown-green film thick at the foot and thinning upward in
streaks, mauve and rusty crusts, and rings of old barnacles. build_town_art.py gives the columns the material m_column,
calls stain() to lay the picture on them, and barnacles() and weed() for what stands out from the stone.
The texture is original procedural work.
"""
import math
import os
import sys

TALL = 5.6                    # meters of column the picture covers


def stain(ob):
    """Lay the picture round every m_column piece: across it once round, up it by true height, so the foot is the dirtiest."""
    import numpy as np
    me = ob.data
    names = [m.name.split(".")[0] for m in me.materials]
    slots = [k for k, q in enumerate(names) if q in ("m_column", "m_growth")]
    if not slots:
        return 0
    link = list(range(len(me.vertices)))

    def root(i):
        while link[i] != i:
            link[i] = link[link[i]]
            i = link[i]
        return i
    faces = [f for f in me.polygons if f.material_index in slots]
    at = [tuple(round(c, 4) for c in v.co) for v in me.vertices]          # a split model joins again by place
    first = {}
    for f in faces:
        for i in f.vertices:
            link[root(i)] = root(first.setdefault(at[i], i))
    for f in faces:
        for i in f.vertices[1:]:
            link[root(i)] = root(f.vertices[0])
    parts = {}
    for f in faces:
        parts.setdefault(root(f.vertices[0]), []).append(f)
    uv = me.uv_layers.active.data
    for n, group in enumerate(parts.values()):
        ids = sorted({i for f in group for i in f.vertices})
        P = np.array([me.vertices[i].co[:] for i in ids])
        mid = (P.min(0) + P.max(0)) / 2
        axis = np.linalg.svd(P - P.mean(0), full_matrices=False)[2][0]
        axis = axis if axis[2] >= 0 else -axis
        wide = P.max(0) - P.min(0)
        standing = axis[2] > 0.9 or abs(wide[0] - wide[1]) < 0.03 * max(wide[0], wide[1])      # as deep as it is wide: a turned piece on its foot
        axis = np.array([0.0, 0.0, 1.0]) if standing else axis
        side = np.cross(axis, [0.0, 1.0, 0.0])
        side /= np.linalg.norm(side)
        other = np.cross(axis, side)
        low = ((P - mid) @ axis).min()
        turn = 0.37 * n
        big = max(wide[0], wide[1]) > 2.6                       # a tower or a round wall about the model's own middle
        if big:
            mid = np.array([0.0, 0.0, mid[2]])
            axis, side, other = np.array([0.0, 0.0, 1.0]), np.array([1.0, 0.0, 0.0]), np.array([0.0, 1.0, 0.0])
            times = max(1, round(2 * float(np.hypot(P[:, 0], P[:, 1]).mean())))
        for f in group:
            c = np.array(f.center) - mid
            a0 = math.atan2(c @ other, c @ side)
            flat = abs(np.array(f.normal) @ axis) > 0.9
            for li, i in zip(f.loop_indices, f.vertices):
                q = np.array(me.vertices[i].co) - mid
                t = (q @ axis) - low
                if big:
                    z = me.vertices[i].co.z
                    beat = (z - TALL * 0.9) / (0.4 * TALL) % 2                          # above the first 5 m: the upper, cleaner half, up and down
                    up = z / TALL if z < TALL * 0.9 else 0.9 - 0.4 * (beat if beat < 1 else 2 - beat)
                    if flat:
                        uv[li].uv = (q[0] / 3.0, 0.45 + 0.06 * (q[1] % 6.0 if q[1] % 6.0 < 3 else 6 - q[1] % 6.0))
                    else:
                        a = a0 + (math.atan2(q[1], q[0]) - a0 + math.pi) % math.tau - math.pi
                        uv[li].uv = (a / math.tau * times, max(0.01, up))
                    continue
                up = (me.vertices[i].co.z if standing else 0.9 + t) / TALL         # a fallen drum is grown over along its whole length
                up = 1.96 - up if up > 0.98 else up                            # a capital above the picture's top runs back down it
                if flat:
                    uv[li].uv = (q @ side / 3.0 + turn, up + q @ other / TALL)
                    continue
                a = a0 + (math.atan2(q @ other, q @ side) - a0 + math.pi) % math.tau - math.pi
                uv[li].uv = (a / math.tau + turn, max(0.01, min(0.99, up)))
    return len(parts)


def barnacle(m, rnd, foot, out, size, mat="m_barnacle"):
    """One barnacle: a little ribbed cone with a dark mouth, standing out from foot."""
    from mathutils import Vector
    side = Vector((-out.y, out.x, 0)).normalized()
    up = out.cross(side)
    n, spin = 7, rnd.uniform(0, 1)
    ring = lambda rad, off: [m.bm.verts.new(foot + out * off + (side * math.cos(math.tau * (i + spin) / n) + up * math.sin(math.tau * (i + spin) / n)) * rad * (1 + 0.12 * (i % 2)))
                             for i in range(n)]
    A, B, C = ring(size, 0.0), ring(size * 0.5, size * 0.85), ring(size * 0.34, size * 0.45)
    faces = [m.bm.faces.new((p[i], p[(i + 1) % n], q[(i + 1) % n], q[i])) for p, q in ((A, B), (B, C)) for i in range(n)]
    m._tag(faces, mat)
    m._tag([m.bm.faces.new(C)], "m_kelpstem")


def barnacles(m, rnd, at, r, top, clumps=7, each=7, mat="m_barnacle", skip=None, spread=0.16):
    """Clumps of barnacles round a standing column: little ribbed cones with a dark mouth. r(z) is the radius at height z."""
    from mathutils import Vector
    for k in range(clumps):
        a, z = rnd.uniform(0, math.tau), 0.5 + (top - 0.5) * rnd.random() ** 1.8
        if skip and abs((a - skip[0] + math.pi) % math.tau - math.pi) < skip[1]:
            continue
        for j in range(each):
            b, h = a + rnd.gauss(0, spread), z + rnd.gauss(0, 0.07)
            if h < 0.44:
                continue
            size = rnd.uniform(0.014, 0.034)
            out = Vector((math.cos(b), math.sin(b), 0.0))
            foot = Vector(at) + out * (r(h) * 0.985) + Vector((0, 0, h))
            barnacle(m, rnd, foot, out, size, mat)


def weed(m, rnd, at, r, n=4, top=None):
    """Tufts of sea grass at a column's foot and, with top, strands that hang from its capital."""
    import mer_room_art as soft
    for k in range(n):
        a = math.tau * (k + rnd.uniform(0.1, 0.9)) / n
        soft.grass(m, "m_seagrass", (at[0] + r * math.cos(a), at[1] + r * math.sin(a), at[2] + 0.0), rnd, n=rnd.randint(16, 24), h=rnd.uniform(0.25, 0.62), spread=rnd.uniform(0.10, 0.2), wide=0.014)     # many narrow blades: nine broad ones read as a cut-out paper plant (build 3769)
    if top:
        for k in range(2):
            a = rnd.uniform(0, math.tau)
            z, rr = top
            soft.strand(m, (at[0] + rr * math.cos(a), at[1] + rr * math.sin(a), at[2] + z), (math.cos(a), math.sin(a), 0), rnd.uniform(0.6, 1.3), rnd, blades=7)


def texture(folder, n=1024, wall=False):
    """The column picture, or with wall the one for broad curved faces (the towers, the theater's shell): the film lies in clouds
    there and not in long tongues, which read as boards on anything wider than a column."""
    import numpy as np
    from PIL import Image
    rng = np.random.default_rng(56)
    y, x = np.mgrid[0:n, 0:n] / n
    up = 1 - y                                                                # 0 at the foot, 1 at 5.6 m

    def noise(fu, fv, seed):                                                  # soft lumps, fu across and fv up the picture; repeats around
        g = np.random.default_rng(seed).normal(size=(n, n))
        k = np.exp(-(np.fft.fftfreq(n)[:, None] ** 2 * n * n / (2 * fv * fv) + np.fft.fftfreq(n)[None] ** 2 * n * n / (2 * fu * fu)))
        g = np.fft.ifft2(np.fft.fft2(g) * k).real
        return g / g.std()
    step = lambda a, b, v: np.clip((v - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((v - a) / (b - a), 0, 1))
    lumps, fine, streak = noise(7, 12, 1), noise(60, 100, 2), noise(26, 3, 3)
    if wall:
        streak = 0.75 * noise(8, 14, 3) + 0.45 * noise(30, 50, 13)
    c = 0.80 + 0.035 * lumps + 0.03 * fine + 0.03 * noise(3, 5, 4)
    rgb = np.stack([c, c * 0.965, c * 0.90], -1)
    hgt = 0.25 * fine + 0.25 * lumps

    def over(col, a, rough=0.0, lift=0.0, seed=0):
        nonlocal rgb, hgt
        t = noise(90, 150, 40 + seed)
        rgb = rgb * (1 - a[..., None]) + np.array(col) * (1 + 0.16 * t + 0.10 * fine)[..., None] * a[..., None]
        hgt = hgt + a * (lift + rough * t)
    film = step(-0.9, 1.5, 2.6 * (0.52 - up) / 0.52 + 0.75 * streak + 0.5 * lumps)          # the film: thick below, in tongues above
    over((0.30, 0.34, 0.17), 0.78 * film, 0.5, 0.2, 1)
    turf = step(0.6, 1.7, 2.4 * (0.24 - up) / 0.24 + 0.8 * noise(14, 20, 5) + 0.5 * fine)    # short dark turf round the foot
    over((0.17, 0.19, 0.08), 0.85 * turf, 1.2, 0.9, 2)
    hang = step(0.9, 1.9, 1.6 * (up - 0.80) / 0.20 + 0.9 * streak)                           # drips below the capital
    hang = hang * (0.0 if wall else 1.0)
    over((0.34, 0.36, 0.20), 0.55 * hang, 0.3, 0.1, 3)
    edge = noise(9, 16, 6) + 0.35 * fine - 0.9 * np.abs(up - 0.34)
    mauve = step(1.15, 1.45, edge)
    over((0.58, 0.36, 0.40), 0.75 * mauve, 0.5, 0.8, 4)
    rust = step(1.65, 1.95, noise(12, 22, 7) + 0.35 * fine - 0.5 * up)
    over((0.55, 0.33, 0.17), 0.65 * rust, 0.5, 0.7, 5)
    # barnacle rings, in clumps: pale cones round a dark mouth (a circle is 1.78 times taller than wide in this picture's meters)
    lay = np.zeros((n, n)); hole = np.zeros((n, n)); cone = np.zeros((n, n))
    for _ in range(46):
        cx, cy = rng.random(), 1 - 0.06 - 0.62 * rng.random() ** 1.5
        for _ in range(rng.integers(6, 22)):
            px, py, r = (cx + rng.normal(0, 0.035)) * n, (cy + rng.normal(0, 0.016)) * n, rng.uniform(3.0, 8.5)
            j, i = np.meshgrid(np.arange(int(px - r - 2), int(px + r + 3)), np.arange(int(py - r - 2), int(py + r + 3)))
            d = np.hypot((j - px), (i - py) * 1.78) / r
            ok = (i >= 0) & (i < n)
            j, i, d = j[ok] % n, i[ok], d[ok]
            lay[i, j] = np.maximum(lay[i, j], np.clip((1 - d) * 6, 0, 1))
            hole[i, j] = np.maximum(hole[i, j] * (d > 1), np.clip((0.36 - d) * 9, 0, 1))
            cone[i, j] = np.maximum(cone[i, j], np.clip(1 - d, 0, 0.62))
    over((0.74, 0.70, 0.60), 0.85 * lay, 0.2, 0.0, 6)
    over((0.10, 0.10, 0.08), 0.85 * hole)
    hgt = hgt + 5 * cone - 3.5 * hole
    rgb = rgb * (1 - 0.35 * np.clip(-(hgt - np.roll(hgt, 3, 0)) * 0.25, 0, 1))[..., None]
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype("uint8")).save(os.path.join(folder, "mer_%s_diff.jpg" % ("wall" if wall else "column")), quality=90)
    gx = (np.roll(hgt, -1, 1) - np.roll(hgt, 1, 1)) * 0.42
    gy = np.gradient(hgt, axis=0) * 2 * 0.42 / 1.78
    nrm = np.stack([-gx, gy, np.ones_like(hgt)], -1)
    nrm /= np.linalg.norm(nrm, axis=-1, keepdims=True)
    Image.fromarray(((nrm * 0.5 + 0.5) * 255).astype("uint8")).save(os.path.join(folder, "mer_%s_nor.jpg" % ("wall" if wall else "column")), quality=92)


if __name__ == "__main__":
    for kind in (False, True):
        texture(os.path.join(sys.argv[sys.argv.index("--") + 1], "Textures", "Town"), wall=kind)
