"""Soft furnishings of the sea city's rooms (B1984): kelp that hangs in curled blades, bedding with folds, puffed
cushions and ribbed scallop shells. Each function adds to a build_town_art.Mesh (m) and is called by _mer_room() and
mer_dome(); nothing here has a collider or a seat of its own.

Materials (Assets/World/Editor/WorldTown.cs): m_kelpleaf, m_kelpstem, m_silk, m_silk_pale and m_silk_rose (woven sea
silk), m_shell.

    python3 -I mer_room_art.py -- <world_art_dir>         draws the cloth, Textures/Town/mer_silk_{diff,nor}.jpg

The texture is original procedural work.
"""
import math
import os
import sys
import random
import bpy  # brings mathutils
from mathutils import Vector

UP = Vector((0, 0, 1))


def _faces(m, mat, quads):
    m._tag([m.bm.faces.new(q) for q in quads], mat)


def blade(m, mat, base, out, length, width, droop, side=0.0, seg=4, ruffle=0.0, ph=0.0, show=None):
    """One leaf: a strip creased down its middle that leaves base along out, bends over by droop (radians over its
    length, negative bends up) and swings by side; ruffle waves its edges; show is the way its flat side looks (up if left out)."""
    out = Vector(out).normalized()
    p, d = Vector(base), out.copy()
    across = d.cross(Vector(show) if show is not None else UP)
    across = across.normalized() if across.length > 1e-3 else Vector((1, 0, 0))
    rows = []
    for i in range(seg + 1):
        t = i / seg
        w = width * (math.sin(math.pi * min(1.0, 0.10 + 0.90 * t)) ** 0.7 if i < seg else 0.04)
        nrm = across.cross(d).normalized()
        wave = ruffle * width * math.sin(ph + 9.0 * t)
        rows.append([m.bm.verts.new(p - across * w / 2 + nrm * (0.16 * w + wave)), m.bm.verts.new(p),
                     m.bm.verts.new(p + across * w / 2 + nrm * (0.16 * w - wave))])
        step = length / seg
        p = p + d * step
        turn = droop / seg
        d = (d * math.cos(turn) + (-UP if droop > 0 else UP) * math.sin(abs(turn))).normalized()
        d = (d + across * side / seg).normalized()
        across = (across - d * across.dot(d)).normalized()
    _faces(m, mat, [(a[k], a[k + 1], b[k + 1], b[k]) for a, b in zip(rows, rows[1:]) for k in (0, 1)])


def strand(m, top, face, length, rnd, blades=9, size=1.0):
    """A hanging kelp: a stem that sways a little, with long ruffled blades to both sides. face points from the wall into the room."""
    face = Vector(face).normalized()
    across = UP.cross(face).normalized()
    top = Vector(top)
    a0, sway = rnd.uniform(0, 6.3), rnd.uniform(0.02, 0.05)
    def at(t):
        return top - UP * (length * t) + across * (sway * math.sin(a0 + 4.2 * t) * t ** 0.6) + face * (0.03 + 0.02 * math.sin(a0 * 2 + 5 * t))
    n = 5
    for i in range(n):
        m.beam("m_kelpstem", at(i / n), at((i + 1) / n + 0.01), 0.016 - 0.007 * i / n)
    for k in range(blades):
        t = (k + 0.7 + rnd.uniform(-0.2, 0.2)) / (blades + 0.5)
        s = 1 if k % 2 else -1
        p = at(t)
        out = across * s * rnd.uniform(0.75, 1.0) + face * rnd.uniform(0.1, 0.55) - UP * rnd.uniform(0.0, 0.3)
        L = size * rnd.uniform(0.28, 0.42) * (1 - 0.25 * t)
        blade(m, "m_kelpleaf", p, out, L, 0.085 * size, rnd.uniform(1.0, 1.5), side=rnd.uniform(-0.3, 0.3), ruffle=0.14, ph=rnd.uniform(0, 6),
              show=face + UP * rnd.uniform(0.15, 0.6) + across * rnd.uniform(-0.4, 0.4))      # flat to the room: edge-on it was wire
    blade(m, "m_kelpleaf", at(1.0), -UP + face * 0.2, 0.34 * size, 0.08 * size, 0.0, side=rnd.uniform(-0.4, 0.4), ruffle=0.16, show=face)


def garland(m, top, face, rnd, lengths, gap=0.10, size=1.0):
    """Strands side by side on a wall, their heads gathered in a shell cup."""
    face = Vector(face).normalized()
    across = UP.cross(face).normalized()
    top = Vector(top)
    for j, L in enumerate(lengths):
        strand(m, top + across * gap * (j - (len(lengths) - 1) / 2), face, L, rnd, blades=max(5, round(L * 9)), size=size)


def grass(m, mat, foot, rnd, n=14, h=0.5, spread=0.05, wide=0.026):
    """A tuft of sea grass standing in a pot: thin blades that arch outward."""
    for k in range(n):
        a = 2.4 * k + rnd.uniform(-0.3, 0.3)
        o = Vector((math.cos(a), math.sin(a), 0))
        lean = 0.12 + 0.5 * (k / n) + rnd.uniform(0, 0.1)
        blade(m, mat, Vector(foot) + o * spread * (0.3 + 0.7 * k / n), UP + o * lean, h * rnd.uniform(0.75, 1.1), wide, rnd.uniform(0.5, 1.1), side=rnd.uniform(-0.2, 0.2))


def cushion(m, mat, c, size, turn=0.0, square=True, sag=0.0, nu=20, nv=8):
    """A filled cushion: c is the middle of its foot, size its width, depth and height. square pulls it toward a
    rounded rectangle, sag presses the middle of its top in."""
    a, b, h = size[0] / 2, size[1] / 2, size[2]
    e = 0.42 if square else 1.0
    pw = lambda v, q: math.copysign(abs(v) ** q, v)
    ca, sa = math.cos(turn), math.sin(turn)
    rows = []
    for j in range(1, nv):
        q = math.pi * (j / nv - 0.5)
        row = []
        for i in range(nu):
            t = 2 * math.pi * i / nu
            r = pw(math.cos(q), 0.55)
            x, y = a * r * pw(math.cos(t), e), b * r * pw(math.sin(t), e)
            z = h / 2 + h / 2 * pw(math.sin(q), 0.9)
            z -= sag * h * max(0.0, math.sin(q)) * (1 - min(1.0, math.hypot(x / a, y / b))) ** 0.6
            row.append(m.bm.verts.new((c[0] + x * ca - y * sa, c[1] + x * sa + y * ca, c[2] + z)))
        rows.append(row)
    lo = m.bm.verts.new((c[0], c[1], c[2]))
    hi = m.bm.verts.new((c[0], c[1], c[2] + h * (1 - sag)))
    F = []
    for p, q in zip(rows, rows[1:]):
        F += [(p[i], p[(i + 1) % nu], q[(i + 1) % nu], q[i]) for i in range(nu)]
    F += [(rows[0][(i + 1) % nu], rows[0][i], lo) for i in range(nu)]
    F += [(rows[-1][i], rows[-1][(i + 1) % nu], hi) for i in range(nu)]
    _faces(m, mat, F)


def _sheet(m, mat, P, nu, nv, thick):
    """A closed thin cloth through P(u, v) -> (point, outward normal), u and v from 0 to 1."""
    top, low = [], []
    for j in range(nv + 1):
        a, b = [], []
        for i in range(nu + 1):
            p, n = P(i / nu, j / nv)
            a.append(m.bm.verts.new(p))
            b.append(m.bm.verts.new(p - n * thick))
        top.append(a)
        low.append(b)
    F = []
    for j in range(nv):
        for i in range(nu):
            F.append((top[j][i], top[j][i + 1], top[j + 1][i + 1], top[j + 1][i]))
            F.append((low[j + 1][i], low[j + 1][i + 1], low[j][i + 1], low[j][i]))
    for i in range(nu):
        F.append((low[0][i], low[0][i + 1], top[0][i + 1], top[0][i]))
        F.append((top[nv][i], top[nv][i + 1], low[nv][i + 1], low[nv][i]))
    for j in range(nv):
        F.append((top[j][0], top[j + 1][0], low[j + 1][0], low[j][0]))
        F.append((low[j][nu], low[j + 1][nu], top[j + 1][nu], top[j][nu]))
    _faces(m, mat, F)


def blanket(m, mat, c, half, length, drop, rnd, thick=0.012):
    """A blanket over a bed: c is the middle of its head end on the bed's top, half the bed's half width, length how far
    it runs toward -y. It hangs by drop over both sides and the foot, in folds that deepen toward the hem."""
    ph = [rnd.uniform(0, 6.3) for _ in range(6)]
    r = 0.05                                                                 # the bend over the bed's edge
    wide, run = half + drop, length + drop
    def P(u, v):
        s, t = (2 * u - 1) * wide, v * run
        def over(d, edge):                                                   # distance along the cloth -> out, down
            if d <= edge:
                return d, 0.0
            k = d - edge
            if k < r * math.pi / 2:
                return edge + r * math.sin(k / r), r * (1 - math.cos(k / r))
            return edge + r, r + k - r * math.pi / 2
        x, dx = over(abs(s), half - r)
        y, dy = over(t, length - r)
        x = math.copysign(x, s)
        fx, fy = min(1.0, dx / drop), min(1.0, dy / drop)
        side = 0.030 * fx * (1 + math.sin(7.5 * t + ph[0] + (1.3 if s > 0 else 0)) * 0.8 + 0.4 * math.sin(17 * t + ph[1]))
        foot = 0.030 * fy * (1 + math.sin(8.5 * s + ph[2]) * 0.8 + 0.4 * math.sin(19 * s + ph[3]))
        calm = (1 - fx) * (1 - fy)
        rise = calm * (0.014 * math.sin(3.1 * s + 2.2 * t + ph[4]) * math.sin(4.3 * t - 1.7 * s + ph[5]) + 0.006 * math.sin(9 * t + 4 * s)
                       + 0.035 * (1 - (abs(s) / wide) ** 2) * math.sin(math.pi * min(1, v * 1.1)))
        z = -max(dx, dy) + rise
        n = Vector((math.copysign(fx, s), -fy, 1 - max(fx, fy) + 0.05)).normalized()
        return Vector((c[0] + x + math.copysign(side, s), c[1] - y - foot, c[2] + 0.016 + z)), n
    _sheet(m, mat, P, 26, 24, thick)


def hanging(m, mat, top, along, width, drop, rnd, face, thick=0.012, back=0.0):
    """Cloth over a rail: top is the middle of the rail, along its direction, face the way it looks out. back = how much
    of it hangs behind the rail."""
    along, face, top = Vector(along).normalized(), Vector(face).normalized(), Vector(top)
    ph = [rnd.uniform(0, 6.3) for _ in range(3)]
    r = 0.045
    def P(u, v):
        d = v * (drop + back) - back
        s = (u - 0.5) * width
        t = max(0.0, d) / drop
        wave = 0.022 * t ** 0.7 * (math.sin(13 * s + ph[0]) + 0.5 * math.sin(29 * s + ph[1] + 2 * t))
        bow = max(-1.0, min(1.0, d / (r * 1.5)))
        return top + along * s * (1 - 0.03 * t) + face * (r * bow + wave) - UP * (abs(d) - r * (1 - abs(bow)) ** 0.5), face if d >= 0 else -face
    _sheet(m, mat, P, 16, 14, thick)


def scallop(m, mat, foot, face, r, thick=0.10, ribs=11, squash=1.0):
    """A scallop shell standing on its hinge: foot is the middle of the hinge, face the way its ribbed back looks."""
    face, foot = Vector(face).normalized(), Vector(foot)
    across = UP.cross(face).normalized()
    nt, nr = ribs * 4, 7
    front, rear = [], []
    for j in range(nr + 1):
        q = j / nr
        a, b = [], []
        for i in range(nt + 1):
            t = i / nt
            ang = math.radians(-8 + 196 * t)
            rib = 0.5 + 0.5 * math.cos(2 * math.pi * ribs * t)
            edge = r * (1 - 0.05 * rib ** 2) * (0.90 + 0.10 * math.sin(math.pi * t))
            p = foot + across * math.cos(ang) * edge * q + UP * (math.sin(ang) * edge * q * squash + 0.06 * r)
            dome = thick * (1 - q ** 2.4) + 0.012
            a.append(m.bm.verts.new(p + face * (dome + (1 - rib) * 0.028 * r * q)))
            b.append(m.bm.verts.new(p))
        front.append(a)
        rear.append(b)
    F = []
    for j in range(nr):
        for i in range(nt):
            if j == 0:
                F.append((front[0][0], front[1][i], front[1][i + 1]))
                F.append((rear[0][0], rear[1][i + 1], rear[1][i]))
            else:
                F.append((front[j][i], front[j + 1][i], front[j + 1][i + 1], front[j][i + 1]))
                F.append((rear[j][i + 1], rear[j + 1][i + 1], rear[j + 1][i], rear[j][i]))
    for i in range(nt):
        F.append((front[nr][i], rear[nr][i], rear[nr][i + 1], front[nr][i + 1]))
    for i in (0, nt):
        pts = [front[0][0]] + [front[j][i] for j in range(1, nr + 1)] + [rear[j][i] for j in range(nr, 0, -1)] + [rear[0][0]]
        F.append(tuple(pts))
    _faces(m, mat, F)
    for v in front[0][1:] + rear[0][1:]:
        m.bm.verts.remove(v)


def inlay(m, mats, at, r0, r1, n, z, h=0.006):
    """A ring of leaf-shaped pieces let into a floor round the point at: n of them from r0 to r1, in the colors of mats by turns."""
    for k in range(n):
        a = 2 * math.pi * k / n
        c0 = Vector((at[0], at[1], 0))
        o, t = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
        half = 0.40 * math.pi * (r0 + r1) / n
        rim = [c0 + o * (r0 + (r1 - r0) * i / 6) + t * half * sgn * math.sin(math.pi * i / 6) ** 0.8
               for sgn, steps in ((1, range(0, 7)), (-1, range(5, 0, -1))) for i in steps]
        top = [m.bm.verts.new(Vector((p.x, p.y, z + h))) for p in rim]
        low = [m.bm.verts.new(Vector((p.x, p.y, z - h))) for p in rim]
        c = len(rim)
        mid = m.bm.verts.new(c0 + o * (r0 + r1) / 2 + UP * (z + h))
        _faces(m, mats[k % len(mats)], [(top[i], top[(i + 1) % c], mid) for i in range(c)] + [(low[i], low[(i + 1) % c], top[(i + 1) % c], top[i]) for i in range(c)])



def shell_wall(m, mats, r, a0, a1, z0, height, low, ribs=13, thick=0.20, flare=0.45, cup=0.5, deep=0.17, foot=0.80):
    """A great scallop standing in an arc of radius r from angle a0 to a1 (radians): ribs that fan out from its foot, a
    scalloped rim highest in the middle (height) and low at its ends, leaning out by flare at the top, with the rim
    itself bent a little back over (cup). mats = (crest of a rib, groove between ribs, rim). foot is how much of the arc
    its foot takes: the ribs gather there as they do at a scallop's hinge. It grew in uneven steps, and old chips are out of
    its rim (B1984: smooth and even, it was a fluted drum from behind)."""
    from mathutils import noise
    nu, nv = ribs * 8, 26
    lines = [0.16, 0.27, 0.36, 0.47, 0.55, 0.66, 0.73, 0.82, 0.88, 0.94]       # where its growth stopped for a while
    def H(u):
        chip = max(0.0, noise.noise(Vector((u * 23, 3.1, 0))) - 0.22) * 0.95 + 0.03 * noise.noise(Vector((u * 70, 9.4, 0)))
        return low + (height - low) * math.sin(math.pi * u) ** 0.75 - 0.055 * height * (0.5 - 0.5 * math.cos(2 * math.pi * ribs * u)) ** 2 - chip
    def step(u, v):                                                          # each growth step stands out at its edge and falls back after it
        w = min(0.999, max(0.0, v + 0.010 * noise.noise(Vector((u * 9, v * 2, 5.0)))))
        last = max([q for q in lines if q <= w], default=0.0)
        nxt = min([q for q in lines if q > w], default=1.0)
        return 0.055 * ((w - last) / (nxt - last)) ** 2.2
    out, inn = [], []
    for j in range(nv + 1):
        v = j / nv
        a, b = [], []
        for i in range(nu + 1):
            u = i / nu
            mid = (a0 + a1) / 2
            spread = foot + (1 - foot) * v ** 0.8                                    # the ribs gather toward the foot
            ang = mid + (a1 - a0) * (u - 0.5) * spread
            rib = 0.5 + 0.5 * math.cos(2 * math.pi * ribs * u)               # 1 on the edge between two lobes, 0 on a crest
            rr = r + flare * (v - cup * v ** 4) + (0.5 - rib ** 1.6) * deep * (0.35 + 0.65 * v) + step(u, v)
            z = z0 + H(u) * v
            a.append(m.bm.verts.new((rr * math.cos(ang), rr * math.sin(ang), z)))
            q = rr - thick * (1 - 0.55 * v)
            b.append(m.bm.verts.new((q * math.cos(ang), q * math.sin(ang), z)))
        out.append(a)
        inn.append(b)
    F = {k: [] for k in range(3)}
    for j in range(nv):
        for i in range(nu):
            k = 1 if (i % 8) in (0, 7) else 0
            k = 2 if j == nv - 1 else k
            F[k].append((out[j][i], out[j][i + 1], out[j + 1][i + 1], out[j + 1][i]))
            F[k].append((inn[j][i + 1], inn[j][i], inn[j + 1][i], inn[j + 1][i + 1]))
    for i in range(nu):
        F[2].append((out[nv][i], out[nv][i + 1], inn[nv][i + 1], inn[nv][i]))
        F[2].append((out[0][i + 1], out[0][i], inn[0][i], inn[0][i + 1]))
    for j in range(nv):
        F[2].append((out[j][0], out[j + 1][0], inn[j + 1][0], inn[j][0]))
        F[2].append((inn[j][nu], inn[j + 1][nu], out[j + 1][nu], out[j][nu]))
    for k, q in F.items():
        _faces(m, mats[k], q)
    def rim(u):                                                              # the middle of the rim at u, for lamps
        ang = (a0 + a1) / 2 + (a1 - a0) * (u - 0.5)
        rr = r + flare * (1 - cup) - thick * 0.25
        return Vector((rr * math.cos(ang), rr * math.sin(ang), z0 + H(u)))
    def back(u, v):                                                          # a place on its outer side, for what grows there
        i, j = min(nu, int(u * nu)), min(nv, int(v * nv))
        return out[j][i].co.copy()
    def front(u, v):                                                         # the same on its hollow side
        i, j = min(nu, int(u * nu)), min(nv, int(v * nv))
        return inn[j][i].co.copy()
    rim.back, rim.front = back, front
    return rim


def wedge(m, mat, r0, r1, a0, a1, z0, z1, nose=0.0, n=4):
    """A piece of a winding stair: the part of a ring from r0 to r1 and a0 to a1 (radians), from z0 up to z1. With a
    nose its edges are rounded over by that much."""
    def ring(z, inset):
        out = []
        for r, side in ((r0 + inset, 1), (r1 - inset, -1)):
            for i in range(n + 1):
                k = i / n if side > 0 else 1 - i / n
                a = a0 + inset / r1 + (a1 - a0 - 2 * inset / r1) * k
                out.append(m.bm.verts.new((r * math.cos(a), r * math.sin(a), z)))
        return out
    if nose:
        h = (z1 - z0) / 2
        prof = [(z0, nose), (z0 + 0.3 * h, 0.3 * nose), (z0 + h, 0.0), (z1 - 0.3 * h, 0.3 * nose), (z1, nose)]
    else:
        prof = [(z0, 0.0), (z1, 0.0)]
    R = [ring(z, i) for z, i in prof]
    c = len(R[0])
    F = [(a[i], a[(i + 1) % c], b[(i + 1) % c], b[i]) for a, b in zip(R, R[1:]) for i in range(c)]
    for r in (R[0], R[-1]):                                                  # top and foot in quads across the ring
        F += [(r[i], r[i + 1], r[c - 2 - i], r[c - 1 - i]) for i in range(n)]
    _faces(m, mat, F)


def texture(folder, n=512, threads=64):
    """Hand-woven cloth: threads over and under each other, each a little thicker, paler or darker than the next, with a
    few thick slubs. Near white, so a material's tint dyes it."""
    import numpy as np
    from PIL import Image
    rng = np.random.default_rng(1984)
    y, x = np.mgrid[0:n, 0:n] / n
    def soft_noise(f):
        g = rng.normal(size=(n, n))
        k = np.exp(-(np.fft.fftfreq(n)[:, None] ** 2 + np.fft.fftfreq(n)[None] ** 2) * n * n / (2 * f * f))
        g = np.fft.ifft2(np.fft.fft2(g) * k).real
        return g / g.std()
    wob = soft_noise(5) * 0.0012
    u, v = (x + wob) * threads, (y + soft_noise(5) * 0.0012) * threads
    iu, iv = np.floor(u).astype(int) % threads, np.floor(v).astype(int) % threads
    warp, weft = np.abs(np.sin(np.pi * u)) ** 0.7, np.abs(np.sin(np.pi * v)) ** 0.7
    over = np.where((iu + iv) % 2 == 0, np.abs(np.sin(np.pi * v)), 0.0), np.where((iu + iv) % 2 == 1, np.abs(np.sin(np.pi * u)), 0.0)
    hgt = np.maximum(warp * (0.45 + 0.55 * over[0]), weft * (0.45 + 0.55 * over[1]))
    tone = np.where(warp * (0.45 + 0.55 * over[0]) > weft * (0.45 + 0.55 * over[1]), rng.normal(0, 1, threads)[iu], rng.normal(0, 1, threads)[iv])
    c = 0.80 + 0.13 * hgt + 0.022 * tone + 0.018 * soft_noise(4) + 0.012 * soft_noise(60)
    rgb = np.stack([c * 1.0, c * 0.99, c * 0.965], -1)
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype("uint8")).save(os.path.join(folder, "mer_silk_diff.jpg"), quality=90)
    h = hgt * 1.6 + 0.5 * soft_noise(30) * 0.2
    gx, gy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) / 2, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) / 2
    nrm = np.stack([-gx, gy, np.ones_like(h)], -1)
    nrm /= np.linalg.norm(nrm, axis=-1, keepdims=True)
    Image.fromarray(((nrm * 0.5 + 0.5) * 255).astype("uint8")).save(os.path.join(folder, "mer_silk_nor.jpg"), quality=92)


if __name__ == "__main__":
    texture(os.path.join(sys.argv[sys.argv.index("--") + 1], "Textures", "Town"))
