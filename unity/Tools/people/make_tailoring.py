"""Cuffs for the riders' button shirts, and lapels, collar, front edge and buttons for their coats and blazers.

The free shirt models have no cuffs, and the coats that share them had their tailoring only painted on, which read as
soft lines up close. make_collar.py calls this and writes the pieces beside its own (People/Data/boy_collar.json and
girl_buttons.json). They lie where make_wardrobe.py paints them: the V of the coat and its buttons are read from
Tools/people/data/coat_open_*.png and coat_buttons_*.png.

Points are in meters in the figure's rest pose: x across, y toward the back, z up.
"""
import os

import bpy
import numpy as np
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))


def ease(x):
    x = np.clip(x, 0, 1)
    return x * x * (3 - 2 * x)


def mask(name):
    im = bpy.data.images.load(os.path.join(HERE, 'data', name))
    im.colorspace_settings.name = 'Non-Color'
    W, H = im.size
    return np.array(im.pixels[:]).reshape(H, W, -1)[:, :, 0]        # row 0 is v = 0


def cuffs(P, T, w, cloth, uv, trim, buttons, button):
    """A band of cloth 6 cm deep round the end of each sleeve, a little proud of it, closed with one button."""
    count = {}
    for t in T:
        for a, b in ((0, 1), (1, 2), (2, 0)):
            k = tuple(sorted((w[t[a]], w[t[b]])))
            count[k] = count.get(k, 0) + 1
    where = {}
    for i, k in enumerate(w):
        where.setdefault(k, i)
    edge = np.array([P[where[i]] for i in {i for k, n in count.items() if n == 1 for i in k}])
    reach = np.abs(P[:, 0]).max()
    for side in (-1, 1):
        end = edge[edge[:, 0] * side > reach - 0.09]
        mid = end.mean(0)
        near = P[(P[:, 0] * side > 0)]
        far = near[np.abs(np.linalg.norm(near - mid, axis=1) - 0.12) < 0.03].mean(0)
        up = far - mid                                         # along the sleeve, from the wrist to the elbow
        up /= np.linalg.norm(up)
        a = np.cross(up, [0, 1.0, 0]); a /= np.linalg.norm(a)
        b = np.cross(up, a)
        lowest = min((end - mid) @ up)
        C = 33
        turn = np.arange(C) * 2 * np.pi / (C - 1)
        deep = np.array([-0.002, 0.0, 0.0015, 0.02, 0.04, 0.0585, 0.06, 0.06])
        lift = np.array([-0.006, 0.0015, 0.0035, 0.0035, 0.0035, 0.0035, 0.0015, -0.002])
        G = np.zeros((len(deep), C, 3))
        R = np.zeros((len(deep), C))
        for i, d in enumerate(deep):
            at = mid + up * (lowest + max(d, 0.004) + 0.004)
            for j, q in enumerate(turn):
                out = np.cos(q) * a + np.sin(q) * b
                h, _, _, _ = cloth.ray_cast(Vector(at + out * 0.12), Vector(-out), 0.12)
                R[i, j] = np.linalg.norm(np.array(h) - at) if h is not None else np.nan
        R = np.where(np.isnan(R), np.nanmedian(R), R)
        for _ in range(2):                                     # a pressed cuff is rounder than the sleeve under it
            soft = (np.roll(R[:, :-1], 1, 1) + 2 * R[:, :-1] + np.roll(R[:, :-1], -1, 1)) / 4
            R[:, :-1] = np.maximum(soft, R[:, :-1]); R[:, -1] = R[:, 0]
        for i, d in enumerate(deep):
            for j, q in enumerate(turn):
                G[i, j] = mid + up * (lowest + d) + (np.cos(q) * a + np.sin(q) * b) * (R[i, j] + lift[i])
        girth = R[3].mean() * turn
        U = np.array([[uv(girth[j], 0.02 + deep[i]) for j in range(C)] for i in range(len(deep))])
        q = [t for i in range(len(deep) - 1) for j in range(C - 1)
             for t in ((i * C + j, i * C + j + 1, (i + 1) * C + j + 1), (i * C + j, (i + 1) * C + j + 1, (i + 1) * C + j))]
        q, v = np.array(q), G.reshape(-1, 3)
        f = np.cross(v[q[:, 1]] - v[q[:, 0]], v[q[:, 2]] - v[q[:, 0]])
        if (f * (v[q[:, 0]] - (mid + up * 0.03))).sum() < 0:
            q = q[:, ::-1]
        trim.add(v, U.reshape(-1, 2), q)
        j = int(np.argmax([(np.cos(q) * a + np.sin(q) * b) @ np.array([0, 0.9, -0.45]) for q in turn]))   # the little-finger side
        out = np.cos(turn[j]) * a + np.sin(turn[j]) * b
        button(buttons, G[3, j] + up * 0.009 + out * 0.0005, out, 0.0048)


def coat(P, T, UV, tag, cloth, uv, uv_at, coat, buttons, button, gorge, lift=0.0):
    """Lapels rolled out of the V, the front edge that closes over the other side, and its buttons. gorge is how far
    up the V the lapels end, under the collar. Returns the V: its edge, bottom and top."""
    seen, dots = mask(f'coat_open_{tag}.png'), mask(f'coat_buttons_{tag}.png')
    H, W = seen.shape

    def front(x, z):
        h, n, k, _ = cloth.ray_cast(Vector((x, -0.6, z)), Vector((0, 1, 0)))
        return (None, None, None) if h is None else (np.array(h), np.array(n), k)

    def painted(m, x, z):
        h, _, k = front(x, z)
        if h is None:
            return 0.0
        u, v = uv_at(P, UV, T[k], h)
        return m[min(int(v * H), H - 1), min(int(u * W), W - 1)]

    top = P[:, 2].max()
    edge = []
    for z in np.arange(top, top - 0.42, -0.006):
        row = [x for x in np.arange(-0.1, 0.1, 0.002) if painted(seen, x, z) > 0.5]
        if row:
            edge.append((z, min(row), max(row)))
    edge = np.array(edge)
    low, high = edge[:, 0].min(), edge[:, 0].max()
    body = edge[(edge[:, 0] > low + 0.01) & (edge[:, 0] < high - 0.05)]
    sides = {-1: np.polyfit(body[:, 0], body[:, 1], 1), 1: np.polyfit(body[:, 0], body[:, 2], 1)}

    def lay(x, z, gap):
        h, n, _ = front(x, z)
        if h is None:
            h, n, _, _ = cloth.find_nearest(Vector((x, -0.1, z)))
            h, n = np.array(h), np.array(n)
        return h + n * gap

    # The front edge, from the V to the hem: the left front lies 2 mm over the right.
    hem = P[np.abs(P[:, 0]) < 0.05][:, 2].min()
    rows = []
    for z in np.arange(low + 0.004, hem + 0.002, -0.012).tolist() + [hem + 0.003]:
        r = [front(x, z)[0] for x in (-0.0155, -0.0150, -0.0125, 0.0, 0.013, 0.022)]
        if all(p is not None for p in r):
            rows.append([p + np.array([0, -g, 0]) for p, g in zip(r, (-0.001, 0.0026, 0.0032, 0.0032, 0.002, -0.001))])
    G = np.array(rows)
    R, C = G.shape[:2]
    tall = np.r_[0, np.cumsum(np.linalg.norm(np.diff(G[:, 3], axis=0), axis=1))]
    U = np.array([[uv(tall[i], 0.02 + 0.007 * j) for j in range(C)] for i in range(R)])
    coat.add(G.reshape(-1, 3), U.reshape(-1, 2), [t for i in range(R - 1) for j in range(C - 1)
             for t in ((i * C + j, (i + 1) * C + j, (i + 1) * C + j + 1), (i * C + j, (i + 1) * C + j + 1, i * C + j + 1))])

    # The lapels, 2.5 cm wide at the bottom and 7.5 at the point.
    A, B = 25, 10
    for side in (1, -1):
        G = np.zeros((A, B, 3)); U = np.zeros((A, B, 2))
        for i, s in enumerate(np.linspace(0, 1, A)):
            z0 = low - 0.022 + ((high - low) * gorge + 0.022) * s
            meet = ease((z0 - low + 0.022) / 0.045)            # the two sides come together below the V
            x0 = (np.polyval(sides[side], max(z0, low)) - side * 0.005) * meet - side * 0.004 * (1 - meet)
            wide = 0.005 + 0.065 * ease(0.08 + s * 1.15) * (0.72 + 0.28 * s)
            for j, c in enumerate(np.linspace(0, 1, B)):
                gap = 0.0035 + lift + 0.005 * (1 - c) ** 2 * ease(s / 0.15) + (0.0014 if side > 0 else 0.0)
                G[i, j] = lay(x0 + side * wide * c, z0 + 0.012 * c * s, gap)
                U[i, j] = uv(s * 0.2, 0.012 + wide * c)
        for _ in range(3):
            G[1:-1] = (G[:-2] + 2 * G[1:-1] + G[2:]) / 4
            G[:, 1:-1] = (G[:, :-2] + 2 * G[:, 1:-1] + G[:, 2:]) / 4
        flip = np.cross(G[A // 2, 1] - G[A // 2, 0], G[A // 2 + 1, 0] - G[A // 2, 0])[1] > 0
        coat.sheet(G[:, ::-1] if flip else G, U[:, ::-1] if flip else U, 0.0022)

    # Buttons where they were painted.
    found = [z for z in np.arange(low, hem, -0.002) if max(painted(dots, x, z) for x in np.arange(-0.012, 0.0125, 0.002)) > 0.5]
    groups = []
    for z in found:
        if groups and groups[-1][-1] - z < 0.012:
            groups[-1].append(z)
        else:
            groups.append([z])
    for g in groups:
        z = np.mean(g)
        a, n, _ = front(0.0, z)
        button(buttons, a + np.array([0, -0.0036, 0]), np.array([0, -1.0, 0.0]) if n is None else np.array([0, n[1], n[2]]), 0.0088)
    print('coat', tag, 'V from', round(low, 3), 'to', round(high, 3), 'buttons at', [round(float(np.mean(g)), 3) for g in groups])
    return sides, low, high


def lining(P, T, w, sides, low, high, mesh):
    """The white shirt in the V of the girl's coats. Her model has an open shirt collar and front already, so this is
    that very cloth again, cut along the V and lying 2.5 mm over it."""
    n = np.cross(P[T[:, 1]] - P[T[:, 0]], P[T[:, 2]] - P[T[:, 0]])
    acc = np.zeros((w.max() + 1, 3))
    for k in range(3):
        np.add.at(acc, w[T[:, k]], n)
    acc /= np.maximum(np.linalg.norm(acc, axis=1, keepdims=True), 1e-12)
    n /= np.maximum(np.linalg.norm(n, axis=1, keepdims=True), 1e-12)
    inside = [lambda p: p[0] - np.polyval(sides[-1], p[2]) + 0.006, lambda p: np.polyval(sides[1], p[2]) + 0.006 - p[0],
              lambda p: p[2] - low - 0.012, lambda p: high + 0.08 - p[2]]
    ids, points, tris = {}, [], []
    for t, f in zip(T, n):
        if f[1] > 0.3 or P[t][:, 1].mean() > np.median(P[:, 1]) + 0.05:
            continue
        poly = [np.r_[P[i], acc[w[i]]] for i in t]
        for d in inside:                                       # what is left of the triangle on this side of the line
            out = []
            for a, b in zip(poly, poly[1:] + poly[:1]):
                da, db = d(a), d(b)
                if da >= 0:
                    out.append(a)
                if da * db < 0:
                    out.append(a + (b - a) * da / (da - db))
            poly = out
        k = []
        for p in poly:
            i = ids.setdefault(tuple(np.round(p, 5)), len(ids))
            if i == len(points):
                points.append(p[:3] + p[3:] * 0.0025)
            if i not in k:
                k.append(i)
        tris += [(k[0], k[i - 1], k[i]) for i in range(2, len(k))]
    mesh.add(points, np.full((len(points), 2), 0.5), tris)


def shirt_front(cloth, sides, low, neck, mesh, buttons, button):
    """The white shirt seen in the V of a coat: its front, the sewn strip down the middle and its buttons."""
    def lay(x, z, gap):
        for k in range(60):                                    # over the neckline: just above its edge there
            h, n, _, _ = cloth.ray_cast(Vector((x, -0.6, z - 0.001 * k)), Vector((0, 1, 0)))
            if h is not None and h.y < -0.045:
                return np.array(h) + np.array(n) * gap + np.array([0, 0, min(0.001 * k, 0.005)])
        h, n, _, _ = cloth.find_nearest(Vector((x, -0.1, z)))
        return np.array(h) + np.array(n) * gap

    def strip(xs, gaps, zs):
        up = lambda z: 0.0035 * ease((z - neck + 0.035) / 0.015)     # the coat's own neckline is thicker
        cols = [[x(z) if callable(x) else x for x in xs] for z in zs]
        rows = [[lay(x, z, g + up(z) * (1 - ease((abs(x) - 0.038) / 0.012))) for x, g in zip(c, gaps)] for c, z in zip(cols, zs)]
        G = np.array(rows)
        R, C = G.shape[:2]
        mesh.add(G.reshape(-1, 3), np.full((R * C, 2), 0.5), [t for i in range(R - 1) for j in range(C - 1)
                 for t in ((i * C + j, (i + 1) * C + j, (i + 1) * C + j + 1), (i * C + j, (i + 1) * C + j + 1, i * C + j + 1))])

    zs = np.arange(neck + 0.028, low + 0.004, -0.01)
    a = np.linspace(0, 1, 13)
    more = lambda z: 0.012 * ease((z - low - 0.05) / 0.08) + 0.012 * ease((z - neck + 0.03) / 0.03) - 0.002      # it never comes out past the lapels
    strip([lambda z, k=k: (np.polyval(sides[-1], z) - more(z)) * (1 - k) + (np.polyval(sides[1], z) + more(z)) * k for k in a], [0.0024] * 13, zs)
    strip([-0.0172, -0.0170, -0.0135, 0.0, 0.0135, 0.0170, 0.0172], [0.001, 0.0040, 0.0044, 0.0044, 0.0044, 0.0040, 0.001], np.arange(neck + 0.006, low + 0.02, -0.01))
    for z in np.arange(neck - 0.052, low + 0.06, -0.085):
        n = np.array(cloth.ray_cast(Vector((0, -0.6, z)), Vector((0, 1, 0)))[1])
        button(buttons, lay(0.0, z, 0.0044), n)
