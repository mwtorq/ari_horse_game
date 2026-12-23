"""Riding helmet and Western hat for the riders (B433), fitted to each rider's own head and hair.

  <bpy python> -I make_headwear.py <unity/Assets> [preview.png]

Reads Rider_F.fbx and Rider_M.fbx, measures the skull, and builds a helmet and a hat that sit down on each
rider's head (rim just over the brow, low behind, over the ears) instead of on top of the hair. Each hat
carries its inside shape (a Hug), with which Rider.Headwear flattens the hair under it at run time, the way
a real hat presses hair down (the bun still cannot fit; the game lets it down into the ponytail). Writes
Rider/Resources/Headwear/headwear.bytes (HDW2): the meshes and hug shapes in Blender coordinates plus each
rider's bone positions, from which Rider.Headwear works out where they sit on the head bone. No outside art.
"""
import os, struct, sys, math
import numpy as np
import bpy

A = sys.argv[1]
PREVIEW = sys.argv[2] if len(sys.argv) > 2 else None
SKIP_HAIR = {'Hair_bun'}


def measure(tag):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(A, 'People', 'Art', 'Models', f'Rider_{tag}.fbx'))
    arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
    bones = [(b.name, tuple(arm.matrix_world @ b.head_local)) for b in arm.data.bones]
    pts = {}
    for o in bpy.data.objects:
        if o.type != 'MESH': continue
        vg = o.vertex_groups.get('head')
        if vg is None: continue
        p = [tuple(o.matrix_world @ v.co) for v in o.data.vertices if any(g.group == vg.index and g.weight > 0.5 for g in v.groups)]
        if len(p) >= 20: pts[o.name] = np.array(p, np.float32)
    return bones, pts


class Mesh:
    def __init__(self): self.v, self.subs = [], [[], [], []]     # shell, trim, metal

    def grid(self, P, sub=0, flip=False, wrap=True):
        """P[i][j] rows of points; quads between neighbours. wrap closes each row."""
        n, m = len(P), len(P[0])
        base = len(self.v)
        for row in P: self.v.extend(row)
        for i in range(n - 1):
            for j in range(m if wrap else m - 1):
                a, b = base + i * m + j, base + i * m + (j + 1) % m
                c, d = a + m, b + m
                tris = [(a, c, b), (b, c, d)] if not flip else [(a, b, c), (b, d, c)]
                for t in tris: self.subs[sub].extend(t)

    def arrays(self):
        v = np.array(self.v, np.float32)
        nrm = np.zeros_like(v)
        for s in self.subs:
            t = np.array(s, np.int32).reshape(-1, 3)
            fn = np.cross(v[t[:, 1]] - v[t[:, 0]], v[t[:, 2]] - v[t[:, 0]])
            for k in range(3): np.add.at(nrm, t[:, k], fn)
        ln = np.linalg.norm(nrm, axis=1, keepdims=True)
        return v, nrm / np.maximum(ln, 1e-9)


def fit(pts):
    skull, brows = pts['Body_00'], pts['Eyebrows']
    brow = float(brows[:, 2].max())
    return skull, brow


N_RIM = 40


class Hug:
    """The inside of a hat, for flattening the hair under it (Rider.Headwear does the same at run time):
    level rings (z, rx, ry) of superellipses with exponent E around (0, cy), closed at the last ring, and the
    rim height for N_RIM directions around the head. Hair above the rim that is outside is pulled toward
    (0, cy, zc) until it is inside LIMIT of the wall; within FADE below the rim it is pulled part way."""
    LIMIT, FADE = 0.96, 0.05

    def __init__(self, E, cy, zc, rings, rim, rx0, ry0):
        self.E, self.cy, self.zc, self.rings, self.rim, self.rx0, self.ry0 = E, cy, zc, rings, list(rim), rx0, ry0

    def rim_at(self, x, y):
        th = math.atan2((y - self.cy) / self.ry0, x / self.rx0) % math.tau
        f = th / math.tau * N_RIM
        j = int(f) % N_RIM
        u = f - int(f)
        return self.rim[j] * (1 - u) + self.rim[(j + 1) % N_RIM] * u

    def norm(self, x, y, z):
        R = self.rings
        if z > R[-1][0]: return 9.0
        if z <= R[0][0]: rx, ry = R[0][1], R[0][2]
        else:
            for k in range(1, len(R)):
                if z <= R[k][0]:
                    u = (z - R[k - 1][0]) / max(1e-9, R[k][0] - R[k - 1][0])
                    rx = R[k - 1][1] + (R[k][1] - R[k - 1][1]) * u
                    ry = R[k - 1][2] + (R[k][2] - R[k - 1][2]) * u
                    break
        if rx < 1e-4 or ry < 1e-4: return 9.0
        e = self.E
        return ((abs(x) / rx) ** e + (abs(y - self.cy) / ry) ** e) ** (1 / e)

    def squash(self, p):
        x, y, z = p
        rim = self.rim_at(x, y)
        if z < rim - self.FADE: return p
        w = min(1.0, (z - (rim - self.FADE)) / self.FADE)
        w = w * w * (3 - 2 * w)
        if self.norm(x, y, z) <= self.LIMIT: return p
        c = (0.0, self.cy, self.zc)
        lo, hi = 0.0, 1.0
        for _ in range(14):
            m = (lo + hi) / 2
            q = (c[0] + (x - c[0]) * m, c[1] + (y - c[1]) * m, c[2] + (z - c[2]) * m)
            if self.norm(*q) <= self.LIMIT: lo = m
            else: hi = m
        q = (c[0] + (x - c[0]) * lo, c[1] + (y - c[1]) * lo, c[2] + (z - c[2]) * lo)
        return tuple(p[i] + (q[i] - p[i]) * w for i in range(3))


def blob(M, c, r, sub=1, tilt=0.0, nu=10, nv=6):
    """A small ellipsoid at c with radii r (x, y, z), turned by tilt radians about y (the bow and button)."""
    rows = []
    for i in range(nv + 1):
        ph = max(1e-3, min(math.pi - 1e-3, i / nv * math.pi))
        row = []
        for j in range(nu):
            th = j / nu * math.tau
            x, y, z = r[0] * math.sin(ph) * math.cos(th), r[1] * math.sin(ph) * math.sin(th), r[2] * math.cos(ph)
            x, z = x * math.cos(tilt) - z * math.sin(tilt), x * math.sin(tilt) + z * math.cos(tilt)
            row.append((c[0] + x, c[1] + y, c[2] + z))
        rows.append(row)
    M.grid(rows, sub, True)


def lift_rim(rim, skull, E, cx_r, cy, ry, below, clear=0.006):
    """Raise the rim wherever the head (an ear) stands out past the wall below `below`, so it stays under."""
    rim = list(rim)
    ang = np.arctan2((skull[:, 1] - cy) / ry, skull[:, 0] / cx_r) % math.tau
    nrm = ((np.abs(skull[:, 0]) / cx_r) ** E + (np.abs(skull[:, 1] - cy) / ry) ** E) ** (1 / E)
    for j in range(N_RIM):
        th = j / N_RIM * math.tau
        d = np.abs((ang - th + math.pi) % math.tau - math.pi)
        out = skull[(d < 1.6 * math.tau / N_RIM) & (nrm > 0.99) & (skull[:, 2] < below)]
        if len(out): rim[j] = max(rim[j], float(out[:, 2].max()) + clear)
    for _ in range(3):                                   # smooth, never lower than needed
        rim = [max(rim[j], (rim[j - 1] + 2 * rim[j] + rim[(j + 1) % N_RIM]) / 4) for j in range(N_RIM)]
    return rim


def helmet(pts):
    """A helmet that sits on the head: the shell hugs the skull with room for flattened hair, the rim is
    just over the brow at the front, low over the back of the head, and lifts over the ears."""
    skull, brow = fit(pts)
    allow, shell, E = 0.009, 0.013, 2.2
    top_part = skull[skull[:, 2] > brow + 0.012]
    ix = float(np.abs(top_part[:, 0]).max()) + allow
    yf, yb = float(top_part[:, 1].min()) - allow, float(top_part[:, 1].max()) + allow
    top = float(top_part[:, 2].max()) + allow
    cy, ry, cz = (yf + yb) / 2, (yb - yf) / 2, brow + 0.035
    rz = top - cz
    rim_f, rim_b = brow + 0.010, brow - 0.034
    rim = []
    for j in range(N_RIM):
        th = j / N_RIM * math.tau
        t = (math.sin(th) + 1) / 2                         # 0 at the front (-y), 1 at the back
        rim.append(rim_f + (rim_b - rim_f) * t)
    rim = lift_rim(rim, skull, E, ix, cy, ry, cz)
    def dome(grow, flip, M, sub=0):
        rx_, ry_, rz_ = ix + grow, ry + grow, rz + grow
        rows = []
        for i in range(11):
            ph = max(0.02, (i / 10) * math.pi / 2)
            row = []
            for j in range(N_RIM):
                th = j / N_RIM * math.tau
                c, s_ = math.cos(th), math.sin(th)
                k = (abs(c) ** E + abs(s_) ** E) ** (-1 / E)
                row.append((rx_ * math.sin(ph) * c * k, cy + ry_ * math.sin(ph) * s_ * k, cz + rz_ * math.cos(ph)))
            rows.append(row)
        eq = rows[-1]
        for f in (0.5, 1.0):
            row = []
            for j, (x, y, z) in enumerate(eq):
                row.append((x * (1 - 0.015 * f), cy + (y - cy) * (1 - 0.015 * f), z + (rim[j] - z) * f))
            rows.append(row)
        M.grid(rows, sub, flip)
        return rows[-1]
    M = Mesh()
    rim_out = dome(shell, False, M)
    # a velvet show helmet's button on top and ribbon bow at the back
    blob(M, (0.0, cy, cz + rz + shell - 0.002), (0.008, 0.008, 0.004))
    bz = rim_b + 0.03
    by_ = cy + ry + shell + 0.002
    for sx in (-1, 1):
        blob(M, (sx * 0.013, by_, bz + 0.002), (0.012, 0.0035, 0.007), tilt=sx * 0.25)
        blob(M, (sx * 0.008, by_ - 0.001, bz - 0.017), (0.004, 0.002, 0.015), tilt=-sx * 0.3)
    blob(M, (0.0, by_ + 0.001, bz + 0.001), (0.005, 0.004, 0.006))
    rim_in = dome(0.0, True, M, 1)
    M.grid([rim_out, rim_in], 1, False)
    # the peak over the eyes, tipped down a little
    front = [j for j in range(N_RIM) if math.sin(j / N_RIM * math.tau) < -0.55]
    front = sorted(front, key=lambda j: math.cos(j / N_RIM * math.tau))
    inner = [rim_out[j] for j in front]
    L = len(inner)
    outer = []
    for k, (x, y, z) in enumerate(inner):
        u = k / (L - 1) * 2 - 1
        reach = 0.05 * (1 - u * u) ** 0.6
        outer.append((x * 1.03, y - reach, z - 0.02 * (1 - u * u) + 0.002))
    up = [(x, y, z + 0.006) for (x, y, z) in inner]
    M.grid([up, outer], 1, False, wrap=False)
    M.grid([[(x, y, z - 0.001) for (x, y, z) in inner], [(x, y, z - 0.005) for (x, y, z) in outer]], 1, True, wrap=False)
    # the head is inside the lining above the rim
    rings = [(min(rim) - 0.05, ix, ry), (cz, ix, ry)]
    for i in range(1, 11):
        f = i / 10
        rings.append((cz + rz * f, ix * math.sqrt(max(0.0, 1 - f * f)), ry * math.sqrt(max(0.0, 1 - f * f))))
    hug = Hug(E, cy, cz, rings, rim, ix, ry)
    above = top_part
    nr = np.array([hug.norm(*q) for q in above])
    assert nr.max() <= 0.985 * (ix / (ix - allow)), nr.max()
    # the harness: from the rim by each ear, along the jaw, under the chin
    face = skull[skull[:, 1] < skull[:, 1].min() + 0.05]
    chin_z = float(face[:, 2].min())
    chin_y = float(skull[np.abs(skull[:, 2] - (chin_z + 0.006)) < 0.006][:, 1].min())
    Ey = cy + 0.012
    Ez = hug.rim_at(ix, Ey) + 0.004
    Cy, Cz = chin_y + 0.03, chin_z - 0.004
    path = []
    for i in range(13):
        u = i / 12
        y, z = Ey + (Cy - Ey) * u, Ez + (Cz - Ez) * u
        near = skull[(np.abs(skull[:, 1] - y) < 0.012) & (np.abs(skull[:, 2] - z) < 0.012)]
        w = float(np.abs(near[:, 0]).max()) if len(near) else 0.0
        path.append([w + 0.004, y, z])
    path[0][0] = ix + shell * 0.6
    for _ in range(2):
        ws = [q[0] for q in path]
        for i in range(1, 12): path[i][0] = (ws[i - 1] + 2 * ws[i] + ws[i + 1]) / 4
    path[-1][0] = max(path[-1][0], 0.012)
    dy, dz = Cy - Ey, Cz - Ez
    ln = math.hypot(dy, dz)
    py, pz = -dz / ln * 0.007, dy / ln * 0.007
    full = [(-x, y, z) for (x, y, z) in path] + [(x, y, z) for (x, y, z) in reversed(path)]
    a = [(x, y + py, z + pz) for (x, y, z) in full]
    b = [(x, y - py, z - pz) for (x, y, z) in full]
    M.grid([a, b], 1, False, wrap=False)
    M.grid([a, b], 1, True, wrap=False)
    # the chin strap buckle by the jaw, in silver
    q = path[8]
    blob(M, (q[0] + 0.002, q[1], q[2]), (0.003, 0.008, 0.007), sub=2, nu=8, nv=4)
    return M, hug


def western(pts):
    """A Western hat worn down on the head: the band sits low on the forehead and lower behind, the crown
    hugs the skull with room for flattened hair, the brim dips at front and back and curls at the sides."""
    skull, brow = fit(pts)
    allow, E = 0.009, 2.3
    zf, zb = brow + 0.02, brow - 0.006                      # band height at the front and at the back
    top_part = skull[skull[:, 2] > brow + 0.012]
    rx = float(np.abs(top_part[:, 0]).max()) + allow
    yf, yb = float(top_part[:, 1].min()) - allow, float(top_part[:, 1].max()) + allow
    cy, ry = (yf + yb) / 2, (yb - yf) / 2
    band = []
    for j in range(N_RIM):
        s_ = math.sin(j / N_RIM * math.tau)
        band.append((zf + zb) / 2 + s_ * (zb - zf) / 2)
    band = lift_rim(band, skull, E, rx, cy, ry, brow + 0.04)
    zmid = sum(band) / N_RIM
    top = max(float(top_part[:, 2].max()) + 0.024, zf + 0.09)
    H = top - zmid
    def ring(sx, sy, z, dz=None, follow=0.0, pinch=0.0):
        row = []
        for j in range(N_RIM):
            th = j / N_RIM * math.tau
            c, s_ = math.cos(th), math.sin(th)
            k = (abs(c) ** E + abs(s_) ** E) ** (-1 / E)
            zz = z + (band[j] - zmid) * follow + (dz(c, s_) if dz else 0)
            # the front pinch: the sides drawn in toward the front of the crown
            px = 1.0 - pinch * max(0.0, -s_) ** 1.5
            row.append((rx * sx * c * k * px, cy + ry * sy * s_ * k, zz))
        return row
    M = Mesh()
    # A cattleman crown: tapered, the sides pinched in at the front, a long crease from front to back
    # with the top edge rolled over into it.
    crown = [(1.0, 1.0, 0.0, 1.0, 0.0), (0.975, 0.98, 0.35, 0.4, 0.05), (0.925, 0.94, 0.7, 0.0, 0.12), (0.87, 0.9, 0.86, 0.0, 0.17)]
    rows = [ring(sx, sy, zmid + H * f, follow=fl, pinch=pc) for (sx, sy, f, fl, pc) in crown]
    # rounded shoulders, then the top dished into a front-to-back crease, deepest toward the front
    crease = lambda d: (lambda c, s_: -d * (0.4 + 0.6 * max(0.0, -s_)) * (1 - abs(c)) ** 0.5)
    rows += [ring(0.8, 0.86, zmid + H * 0.95, crease(0.006), pinch=0.2),
             ring(0.66, 0.77, zmid + H * 0.995, crease(0.012), pinch=0.22),
             ring(0.48, 0.66, zmid + H * 0.98, crease(0.018), pinch=0.2),
             ring(0.26, 0.56, zmid + H * 0.9, crease(0.014), pinch=0.12),
             ring(0.08, 0.48, zmid + H * 0.8, crease(0.006)), ring(0.005, 0.25, zmid + H * 0.78)]
    M.grid(rows, 0)
    M.grid([ring(1.012, 1.012, zmid + 0.001, follow=1.0), ring(1.008, 1.008, zmid + 0.024, follow=0.95)], 1)
    # the band's buckle set on the wearer's left side: buckle, keeper and tip, in silver
    side = ring(1.03, 1.03, zmid + 0.012, follow=0.97)
    for j, size in ((2, (0.004, 0.0075, 0.0085)), (4, (0.002, 0.004, 0.0065)), (6, (0.002, 0.005, 0.0055))):
        blob(M, side[j], size, sub=2, nu=8, nv=4)
    def curl(t):
        # sides rolled up (a taco brim), the front snapped down a little more than the back
        return lambda c, s_: 0.056 * (abs(c) ** 1.8) * t ** 1.5 - (0.024 if s_ < 0 else 0.013) * (abs(s_) ** 2.2) * t ** 1.4
    bx, by = 0.07 / rx, 0.088 / ry
    brim = [ring(1 + bx * t, 1 + by * t, zmid, curl(t), follow=1.0) for t in (0.0, 0.25, 0.5, 0.75, 1.0)]
    M.grid(brim, 0, False)
    M.grid([[(x, y, z - 0.003) for (x, y, z) in r] for r in brim], 0, True)
    M.grid([brim[-1], [(x, y, z - 0.003) for (x, y, z) in brim[-1]]], 0, True)
    # a bound edge: a thin ribbon round the rim of the brim, like the binding on a felt hat
    edge_in = ring(1 + bx * 0.96, 1 + by * 0.96, zmid, curl(0.96), follow=1.0)
    M.grid([[(x, y, z + 0.0012) for (x, y, z) in edge_in], [(x, y, z + 0.0012) for (x, y, z) in brim[-1]]], 1, False)
    M.grid([[(x, y, z - 0.0042) for (x, y, z) in edge_in], [(x, y, z - 0.0042) for (x, y, z) in brim[-1]]], 1, True)
    rings = [(min(band) - 0.05, rx, ry)]
    for (sx, sy, f, fl, pc) in crown:
        rings.append((zmid + H * f, rx * sx * (1 - pc), ry * sy))
    hug = Hug(E, cy, zmid + H * 0.3, rings, band, rx, ry)
    nr = np.array([hug.norm(*q) for q in top_part])
    assert nr.max() <= 0.985 * (rx / (rx - allow)), nr.max()
    return M, hug


def wstr(f, s):
    b = s.encode(); f.write(struct.pack('<B', len(b))); f.write(b)


OUT = os.path.join(A, 'Rider', 'Resources', 'Headwear'); os.makedirs(OUT, exist_ok=True)
built = {}
hugs = {}
with open(os.path.join(OUT, 'headwear.bytes'), 'wb') as f:
    f.write(b'HDW2'); f.write(struct.pack('<i', 2))
    for tag in ('F', 'M'):
        bones, pts = measure(tag)
        wstr(f, tag)
        f.write(struct.pack('<i', len(bones)))
        for name, p in bones:
            wstr(f, name); f.write(struct.pack('<3f', *p))
        items = [('helmet', helmet(pts)), ('western', western(pts))]
        f.write(struct.pack('<i', len(items)))
        for kind, (M, hug) in items:
            v, n = M.arrays()
            wstr(f, kind)
            f.write(struct.pack('<i', len(v))); f.write(v.astype('<f4').tobytes()); f.write(n.astype('<f4').tobytes())
            f.write(struct.pack('<i', len(M.subs)))
            for s in M.subs:
                f.write(struct.pack('<i', len(s))); f.write(np.array(s, '<i4').tobytes())
            f.write(struct.pack('<6f', hug.E, hug.cy, hug.zc, hug.rx0, hug.ry0, Hug.LIMIT))
            f.write(struct.pack('<f', Hug.FADE))
            f.write(struct.pack('<i', len(hug.rings)))
            for r in hug.rings: f.write(struct.pack('<3f', *r))
            f.write(struct.pack('<i', N_RIM)); f.write(np.array(hug.rim, '<f4').tobytes())
            hugs[(tag, kind)] = hug
            built[(tag, kind)] = (v, M.subs)
            print('RESULT', tag, kind, len(v), 'verts', sum(len(s) for s in M.subs) // 3, 'tris')
print('RESULT bytes', os.path.getsize(os.path.join(OUT, 'headwear.bytes')))

if PREVIEW:
    import pickle
    pickle.dump((built, {k: (h.E, h.cy, h.zc, h.rings, h.rim, h.rx0, h.ry0) for k, h in hugs.items()}), open('/tmp/hat/built.pkl', 'wb'))
