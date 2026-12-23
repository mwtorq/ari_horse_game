"""Riding helmet and Western hat for the riders (B433), fitted to each rider's own head and hair.

  <bpy python> -I make_headwear.py <unity/Assets> [preview.png]

Reads Rider_F.fbx and Rider_M.fbx, measures the skull and every hairstyle, and builds a helmet and a hat
that enclose the hair above the brow for each rider (the bun is the one style that cannot fit; the game
lets it down into the ponytail under a hat). Writes Rider/Resources/Headwear/headwear.bytes: the meshes in
Blender coordinates plus each rider's bone positions, from which Rider.Headwear works out at run time where
the mesh sits on the head bone. No outside art: the shapes are built here.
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
    def __init__(self): self.v, self.subs = [], [[], []]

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
    hair = np.concatenate([p for k, p in pts.items() if k.startswith('Hair_') and k not in SKIP_HAIR])
    return skull, brow, hair


def helmet(pts):
    skull, brow, hair = fit(pts)
    rim_f, rim_b = brow + 0.014, brow - 0.012          # the rim sits just over the brow and lower behind
    cap = hair[hair[:, 2] > brow + 0.012]
    gap, shell = 0.004, 0.011
    ix = float(np.abs(cap[:, 0]).max()) + gap
    yf, yb = float(cap[:, 1].min()) - gap, float(cap[:, 1].max()) + gap
    top = float(cap[:, 2].max()) + gap + 0.012        # a rounder, deeper dome than the hair needs
    cy, cz = (yf + yb) / 2, brow + 0.03
    E = 2.2
    # A superellipse dome so the corners of the hair cap are inside, checked below.
    def dome(grow, flip, M, sub=0):
        rx, ry, rz = ix + grow, (yb - yf) / 2 + grow, top - cz + grow
        rows, N = [], 40
        for i in range(11):
            ph = (i / 10) * math.pi / 2
            if i == 0: ph = 0.02
            row = []
            for j in range(N):
                th = j / N * math.tau
                cx_, sy_ = math.cos(th), math.sin(th)
                k = (abs(cx_) ** E + abs(sy_) ** E) ** (-1 / E)
                row.append((rx * math.sin(ph) * cx_ * k, cy + ry * math.sin(ph) * sy_ * k, cz + rz * math.cos(ph)))
            rows.append(row)
        # skirt from the equator down to the tilted rim
        eq = rows[-1]
        for s in (0.5, 1.0):
            row = []
            for (x, y, z) in eq:
                t = (y - (cy - ry)) / (2 * ry)                  # 0 at the front, 1 at the back
                zr = rim_f + (rim_b - rim_f) * t
                row.append((x * (1 - 0.02 * s), cy + (y - cy) * (1 - 0.02 * s), z + (zr - z) * s))
            rows.append(row)
        M.grid(rows, sub, flip)
        return rows[-1], (rx, ry, rz)
    M = Mesh()
    rim_out, (rx, ry, rz) = dome(gap * 0 + shell, False, M)
    rim_in, _ = dome(0.0, True, M, 1)                       # the lining, seen from below
    M.grid([rim_out, rim_in], 1, False)                     # the rim lip
    # the peak: a short brim over the eyes
    N = 40
    front = [j for j in range(N) if math.sin(j / N * math.tau) < -0.55]
    front = sorted(front, key=lambda j: math.cos(j / N * math.tau))
    inner = [rim_out[j] for j in front]
    L = len(inner)
    outer = []
    for k, (x, y, z) in enumerate(inner):
        u = k / (L - 1) * 2 - 1
        reach = 0.052 * (1 - u * u) ** 0.6
        outer.append((x * 1.03, y - reach, z - 0.016 * (1 - u * u) + 0.002))
    up = [(x, y, z + 0.006) for (x, y, z) in inner]
    M.grid([up, outer], 1, False, wrap=False)
    M.grid([[(x, y, z - 0.001) for (x, y, z) in inner], [(x, y, z - 0.005) for (x, y, z) in outer]], 1, True, wrap=False)
    # check: every hair point above the rim is inside the lining
    q = cap
    e = E
    inside = ((np.abs(q[:, 0]) / ix) ** e + (np.abs(q[:, 1] - cy) / ((yb - yf) / 2)) ** e) ** (1 / e)
    assert inside.max() <= 1.03, inside.max()
    # the harness: a strap from the rim by each ear, along the jaw, meeting under the chin
    face = skull[skull[:, 1] < skull[:, 1].min() + 0.05]
    chin_z = float(face[:, 2].min())
    chin_y = float(skull[np.abs(skull[:, 2] - (chin_z + 0.006)) < 0.006][:, 1].min())
    t_e = ((cy + 0.012) - (cy - ry)) / (2 * ry)
    Ey, Ez = cy + 0.012, rim_f + (rim_b - rim_f) * t_e + 0.004
    Cy, Cz = chin_y + 0.03, chin_z - 0.004
    path = []
    for i in range(13):
        u = i / 12
        y, z = Ey + (Cy - Ey) * u, Ez + (Cz - Ez) * u
        near = skull[(np.abs(skull[:, 1] - y) < 0.012) & (np.abs(skull[:, 2] - z) < 0.012)]
        w = float(np.abs(near[:, 0]).max()) if len(near) else 0.0
        path.append([w + 0.004, y, z])
    path[0][0] = ix + shell * 0.6
    for _ in range(2):                                   # smooth the widths, keep the ends
        ws = [q[0] for q in path]
        for i in range(1, 12): path[i][0] = (ws[i - 1] + 2 * ws[i] + ws[i + 1]) / 4
    path[-1][0] = max(path[-1][0], 0.012)
    dy, dz = Cy - Ey, Cz - Ez
    ln = math.hypot(dy, dz)
    py, pz = -dz / ln * 0.007, dy / ln * 0.007           # across the strap, in the side view
    full = [(-x, y, z) for (x, y, z) in path] + [(x, y, z) for (x, y, z) in reversed(path)]
    a = [(x, y + py, z + pz) for (x, y, z) in full]
    b = [(x, y - py, z - pz) for (x, y, z) in full]
    M.grid([a, b], 1, False, wrap=False)
    M.grid([a, b], 1, True, wrap=False)
    return M


def western(pts):
    skull, brow, hair = fit(pts)
    z0 = brow + 0.024                                    # where the brim meets the crown
    cap = hair[hair[:, 2] > z0 - 0.004]
    gap = 0.005
    rx = float(np.abs(cap[:, 0]).max()) + gap
    yf, yb = float(cap[:, 1].min()) - gap, float(cap[:, 1].max()) + gap
    cy, ry = (yf + yb) / 2, (yb - yf) / 2
    top = max(float(cap[:, 2].max()) + 0.012, z0 + 0.105)
    N = 44
    def ring(sx, sy, z, dz=None):
        row = []
        for j in range(N):
            th = j / N * math.tau
            c, s = math.cos(th), math.sin(th)
            e = 2.3
            k = (abs(c) ** e + abs(s) ** e) ** (-1 / e)
            x, y = rx * sx * c * k, ry * sy * s * k
            row.append((x, cy + y, z + (dz(c, s) if dz else 0)))
        return row
    M = Mesh()
    H = top - z0
    # crown: slightly tapered, pinched at the front, with the long crease on top
    rows = [ring(1.0, 1.0, z0), ring(0.985, 0.985, z0 + H * 0.35), ring(0.95, 0.955, z0 + H * 0.75),
            ring(0.9, 0.92, z0 + H * 0.95, lambda c, s: -0.006 * max(0.0, -s)),
            ring(0.74, 0.8, z0 + H * 1.0, lambda c, s: -0.008 * max(0.0, -s)),
            ring(0.42, 0.62, z0 + H * 0.93), ring(0.12, 0.5, z0 + H * 0.84), ring(0.01, 0.2, z0 + H * 0.82)]
    M.grid(rows, 0)
    # hat band
    M.grid([ring(1.012, 1.012, z0 + 0.001), ring(1.008, 1.008, z0 + 0.024)], 1)
    # brim: wide, flat front and back, curled up at the sides; drawn on both faces
    def curl(t):
        return lambda c, s: 0.04 * (abs(c) ** 2.2) * t ** 1.6 - 0.01 * (abs(s) ** 2) * t
    bx, by = 0.078 / rx, 0.092 / ry
    brim = [ring(1 + bx * t, 1 + by * t, z0, curl(t)) for t in (0.0, 0.25, 0.5, 0.75, 1.0)]
    M.grid(brim, 0, False)
    M.grid([[(x, y, z - 0.003) for (x, y, z) in r] for r in brim], 0, True)
    M.grid([brim[-1], [(x, y, z - 0.003) for (x, y, z) in brim[-1]]], 0, True)
    # check: hair above the brim is inside the crown at its own height
    for q in cap:
        t = min(1.0, max(0.0, (q[2] - z0) / (H * 0.95)))
        sx = 1.0 - 0.1 * t
        e = 2.3
        r = ((abs(q[0]) / (rx * sx)) ** e + (abs(q[1] - cy) / (ry * (1 - 0.08 * t))) ** e) ** (1 / e)
        assert r <= 1.03, (r, q)
    return M


def wstr(f, s):
    b = s.encode(); f.write(struct.pack('<B', len(b))); f.write(b)


OUT = os.path.join(A, 'Rider', 'Resources', 'Headwear'); os.makedirs(OUT, exist_ok=True)
built = {}
with open(os.path.join(OUT, 'headwear.bytes'), 'wb') as f:
    f.write(b'HDW1'); f.write(struct.pack('<i', 2))
    for tag in ('F', 'M'):
        bones, pts = measure(tag)
        wstr(f, tag)
        f.write(struct.pack('<i', len(bones)))
        for name, p in bones:
            wstr(f, name); f.write(struct.pack('<3f', *p))
        items = [('helmet', helmet(pts)), ('western', western(pts))]
        f.write(struct.pack('<i', len(items)))
        for kind, M in items:
            v, n = M.arrays()
            wstr(f, kind)
            f.write(struct.pack('<i', len(v))); f.write(v.astype('<f4').tobytes()); f.write(n.astype('<f4').tobytes())
            f.write(struct.pack('<i', len(M.subs)))
            for s in M.subs:
                f.write(struct.pack('<i', len(s))); f.write(np.array(s, '<i4').tobytes())
            built[(tag, kind)] = (v, M.subs)
            print('RESULT', tag, kind, len(v), 'verts', sum(len(s) for s in M.subs) // 3, 'tris')
print('RESULT bytes', os.path.getsize(os.path.join(OUT, 'headwear.bytes')))

if PREVIEW:
    import pickle
    pickle.dump(built, open('/tmp/hat/built.pkl', 'wb'))
