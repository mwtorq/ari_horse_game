"""The collar, button front and buttons of the boy rider's shirts (B1620).

The free shirt model of the boy is a plain round-neck top, so his plaid shirts read as pajamas. This shapes a real
shirt collar (a band round the neck with the leaf folded over it), a sewn strip down the front and its buttons, to lie
on that model, with cuffs, and the lapels, collar and shirt front of his coats (make_tailoring.py), and writes them to People/Data/boy_collar.json; and real buttons for the girl's shirts, whose model only
had them painted on, to girl_buttons.json, with the lines of the V of her coats. RiderClothes.cs puts them on the rider when the people
are built, moving with the nearest cloth of the shirt.

Points are in meters in the figure's rest pose: x across, y toward the back, z up.

Usage: python3 unity/Tools/people/make_collar.py unity/Assets/People      (needs bpy and numpy)
"""
import json
import os
import sys

import bpy
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import make_tailoring as tailoring

LIFT = 0.008            # RiderClothes.Shirts moves the shirt this far off the skin
UV_PER_M = 0.585        # how much of the shirt's texture one meter of its cloth takes
UV_AT = (0.0, 0.0)      # set by free_patch: a corner of the texture no other cloth uses


def world(o):
    return np.array([o.matrix_world @ v.co for v in o.data.vertices])


GIRL_DROP = 0.03        # and hangs the girl's hem this much lower, over the waistband


def lifted_shirt(o, drop=0.0):
    """The shirt's points moved off the skin as RiderClothes does, and its triangles."""
    P = world(o)
    ids = {}
    w = np.array([ids.setdefault(tuple(np.round(p, 4)), len(ids)) for p in P])
    T = np.array([[f.vertices[0], f.vertices[k - 1], f.vertices[k]] for f in o.data.polygons for k in range(2, len(f.vertices))])
    n = np.cross(P[T[:, 1]] - P[T[:, 0]], P[T[:, 2]] - P[T[:, 0]])
    acc = np.zeros((len(ids), 3))
    for k in range(3):
        np.add.at(acc, w[T[:, k]], n)
    acc /= np.maximum(np.linalg.norm(acc, axis=1, keepdims=True), 1e-12)
    low = np.clip((P[:, 2].min() + 0.09 - P[:, 2]) / 0.09, 0, 1)[:, None] if drop else np.zeros((len(P), 1))
    return P + acc[w] * (LIFT + 0.004 * low) - np.array([0, 0, drop]) * low, T, w


def neck_loop(P, T, w):
    """The points of the neck opening in order, from the front middle round by +x to the front middle again."""
    count = {}
    for t in T:
        for a, b in ((0, 1), (1, 2), (2, 0)):
            k = tuple(sorted((w[t[a]], w[t[b]])))
            count[k] = count.get(k, 0) + 1
    edge = {i for k, n in count.items() if n == 1 for i in k}
    pts = np.array([P[np.where(w == i)[0][0]] for i in edge])
    pts = pts[(np.abs(pts[:, 0]) < 0.1) & (pts[:, 2] > 1.45)]
    mid = (pts.min(0) + pts.max(0)) / 2
    a = np.arctan2(pts[:, 0] - mid[0], -(pts[:, 1] - mid[1])) % (2 * np.pi)
    a[a > 2 * np.pi - 1e-3] = 0
    pts = pts[np.argsort(a)]
    pts = np.vstack([pts, pts[:1]])
    pts[[0, -1], 0] = 0
    return pts


def along(pts, n):
    """n points evenly spaced along a line of points, smoothed."""
    for _ in range(2):
        pts = np.vstack([pts[:1], (pts[:-2] + 2 * pts[1:-1] + pts[2:]) / 4, pts[-1:]])
    s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(pts, axis=0), axis=1))]
    t = np.linspace(0, s[-1], n)
    return np.stack([np.interp(t, s, pts[:, k]) for k in range(3)], 1), t


class Mesh:
    def __init__(self):
        self.v, self.n, self.uv, self.t = [], [], [], []

    def add(self, v, uv, t, flat=False):
        """Adds points and triangles with smooth normals of their own."""
        v, t = np.asarray(v, float), np.asarray(t, int)
        n = np.zeros_like(v)
        f = np.cross(v[t[:, 1]] - v[t[:, 0]], v[t[:, 2]] - v[t[:, 0]])
        for k in range(3):
            np.add.at(n, t[:, k], f)
        n /= np.maximum(np.linalg.norm(n, axis=1, keepdims=True), 1e-12)
        self.t += (t + len(self.v)).tolist()
        self.v += v.tolist(); self.n += n.tolist(); self.uv += np.asarray(uv, float).tolist()

    def sheet(self, G, U, thick):
        """A grid of points as cloth with a front, a back and closed edges. thick goes against the front's normal."""
        R, C = G.shape[:2]
        q = []
        for i in range(R - 1):
            for j in range(C - 1):
                a, b, c, d = i * C + j, i * C + j + 1, (i + 1) * C + j + 1, (i + 1) * C + j
                q += [(a, b, c), (a, c, d)]
        q = np.array(q)
        v = G.reshape(-1, 3); uv = U.reshape(-1, 2)
        f = np.cross(v[q[:, 1]] - v[q[:, 0]], v[q[:, 2]] - v[q[:, 0]])
        n = np.zeros_like(v)
        for k in range(3):
            np.add.at(n, q[:, k], f)
        n /= np.maximum(np.linalg.norm(n, axis=1, keepdims=True), 1e-12)
        back = v - n * thick
        self.add(v, uv, q)
        self.add(back, uv, q[:, ::-1])
        rim = [i * C for i in range(R)] + [(R - 1) * C + j for j in range(1, C)] + [i * C + C - 1 for i in range(R - 2, -1, -1)] + [j for j in range(C - 2, 0, -1)]
        m = len(rim)
        self.add(np.vstack([v[rim], back[rim]]), np.vstack([uv[rim], uv[rim]]),
                 [x for k in range(m) for x in ((k, (k + 1) % m, m + k), ((k + 1) % m, m + (k + 1) % m, m + k))])

    def out(self):
        return {'v': np.round(self.v, 5).ravel().tolist(), 'n': np.round(self.n, 3).ravel().tolist(),
                'uv': np.round(self.uv, 5).ravel().tolist(), 't': np.array(self.t).ravel().tolist()}


def ease(x):
    x = np.clip(x, 0, 1)
    return x * x * (3 - 2 * x)


def button(buttons, c, n, r=0.0056):
    """Adds a round button with a raised rim at c, facing n."""
    n = n / np.linalg.norm(n); a = np.cross(n, [0, 0, 1.0]); a /= np.linalg.norm(a); b = np.cross(a, n)
    K = 14
    rings = [(1, -0.0005), (1, 0.0013), (0.86, 0.0021), (0.7, 0.0015), (0.0, 0.0014)]
    v = [c + n * h + r * s * (np.cos(q) * a + np.sin(q) * b) for s, h in rings for q in np.arange(K) * 2 * np.pi / K]
    t = [x for i in range(len(rings) - 1) for k in range(K) for x in
         ((i * K + k, i * K + (k + 1) % K, (i + 1) * K + k), (i * K + (k + 1) % K, (i + 1) * K + (k + 1) % K, (i + 1) * K + k))]
    v, t = np.array(v), np.array(t)
    f = np.cross(v[t[:, 1]] - v[t[:, 0]], v[t[:, 2]] - v[t[:, 0]])
    if (f @ n).sum() < 0:
        t = t[:, ::-1]
    buttons.add(v, np.full((len(v), 2), 0.5), t)


# The girl's shirt model has a collar and an open front of its own, but its buttons were only painted on. Where they
# were, on the shirt's texture (u, v), top to bottom.
GIRL_BUTTONS = [(0.1215, 0.2317), (0.1209, 0.2), (0.1226, 0.1708), (0.1226, 0.1386), (0.1242, 0.1071), (0.1244, 0.0744)]


def girl(people):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(people, 'Art', 'Models', 'Rider_F.fbx'))
    shirt = bpy.data.objects['Shirt_Button']
    P, T, w = lifted_shirt(shirt, GIRL_DROP)
    uvs = shirt.data.uv_layers[0].data
    faces = [(f.loop_indices[0], f.loop_indices[k - 1], f.loop_indices[k]) for f in shirt.data.polygons for k in range(2, len(f.loop_indices))]
    buttons = Mesh()
    for u, v in GIRL_BUTTONS:
        for loops, t in zip(faces, T):
            a, b, c = (np.array(uvs[l].uv) for l in loops)
            M = np.array([b - a, c - a]).T
            if abs(np.linalg.det(M)) < 1e-12:
                continue
            x, y = np.linalg.solve(M, np.array([u, v]) - a)
            if min(x, y, 1 - x - y) < 0:
                continue
            p, q, r = P[t]
            n = np.cross(q - p, r - p); n /= np.linalg.norm(n)
            button(buttons, p + x * (q - p) + y * (r - p), n if n[1] < 0 else -n, 0.0052)
            break
        else:
            raise SystemExit(f'no cloth at {u}, {v}')
    UV = np.zeros((len(P), 2))
    for l in shirt.data.loops:
        UV[l.vertex_index] = uvs[l.index].uv
    cloth = BVHTree.FromPolygons([tuple(p) for p in P], T.tolist())
    uv = lambda a, b: np.array([0.1 + a * UV_PER_M, 0.52 + b * UV_PER_M])      # her texture is empty there
    trim, coat, coat_buttons = Mesh(), Mesh(), Mesh()
    tailoring.cuffs(P, T, w, cloth, uv, trim, buttons, button)
    sides, low, high = tailoring.coat(P, T, UV, 'F', cloth, uv, uv_at, coat, coat_buttons, button, 0.86)
    # RiderClothes.cs cuts the white shirt in the V out of the game's own copy of her shirt, along these lines (x = a z + b).
    vee = {'left': [float(k) for k in sides[-1]], 'right': [float(k) for k in sides[1]], 'low': float(low), 'high': float(high)}
    out = {'trim': trim, 'buttons': buttons, 'coat': coat, 'coatButtons': coat_buttons}
    return {**{k: tailoring.heights(m.out(), cloth) for k, m in out.items()}, 'vee': vee}


def build(people):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(people, 'Art', 'Models', 'Rider_M.fbx'))
    ob = bpy.data.objects
    shirt = ob['Shirt_Button']
    P, T, w = lifted_shirt(shirt)
    UV = np.zeros((len(P), 2))
    for l in shirt.data.loops:
        UV[l.vertex_index] = shirt.data.uv_layers[0].data[l.index].uv
    cloth = BVHTree.FromPolygons([tuple(p) for p in P], T.tolist())
    skin_v, skin_t = [], []
    for o in ob:
        if o.type == 'MESH' and (o.name.startswith('Body') or 'Head' in o.name):
            skin_t += [[i + len(skin_v) for i in f.vertices] for f in o.data.polygons]
            skin_v += [tuple(p) for p in world(o)]
    skin = BVHTree.FromPolygons(skin_v, skin_t)

    def clear(p, tree, gap):
        """p moved out to stand gap off the surface, when it is nearer or behind."""
        h, n, _, _ = tree.find_nearest(Vector(p), 0.06)
        if h is None:
            return p
        d = (Vector(p) - h).dot(n)
        return np.array(Vector(p) + n * (gap - d)) if d < gap else p

    corner = free_patch(people)
    N = 57
    loop, arc = along(neck_loop(P, T, w), N)
    mid = np.array([0, loop[:, 1].mean(), 0])
    out = np.gradient(loop, axis=0)
    out = np.stack([out[:, 1], -out[:, 0], 0 * arc], 1)
    out /= np.linalg.norm(out, axis=1, keepdims=True)
    if (out * (loop - mid)).sum() < 0:
        out = -out
    out[[0, -1]] = [0, -1, 0]
    up = np.array([0, 0, 1.0])
    trim = Mesh()
    uv = lambda a, b: np.array([corner[0] + a * UV_PER_M, corner[1] + b * UV_PER_M])

    # The band, 3 cm at the back and 2.4 in front, standing close to the neck.
    front = np.minimum(arc, arc[-1] - arc)                  # distance from the front middle
    tall = 0.024 + 0.008 * ease(front / 0.12)
    rows = np.linspace(-0.25, 1, 6)
    band = np.zeros((len(rows), N, 3))
    for i, s in enumerate(rows):
        for j in range(N):
            p = loop[j] + up * tall[j] * s - out[j] * 0.006 * max(s, 0) + out[j] * 0.001
            band[i, j] = clear(p, skin, 0.005)
    G = band[::-1]
    G_band, U_band = G, np.array([[uv(arc[j], 0.02 + tall[j] * s) for j in range(N)] for s in rows[::-1]])
    trim.sheet(G_band, U_band, 0.0015)

    # The leaf, folded over the band: 4.4 cm at the back, 6.8 cm to the two points in front.
    def fold(mesh, gap, back, tip, drop, lift=0.0):
        inner = np.linspace(gap, arc[-1] - gap, N)
        at = lambda A, t: np.stack([np.interp(t, arc, A[:, k]) for k in range(3)], 1)
        top, dirs, low = at(band[-1], inner) - up * drop, at(out, inner), at(loop, inner)
        dirs /= np.linalg.norm(dirs, axis=1, keepdims=True)
        tang = np.gradient(low, axis=0); tang /= np.linalg.norm(tang, axis=1, keepdims=True)
        d = np.minimum(inner, arc[-1] - inner)
        point = np.exp(-(d - gap) / 0.035)                      # 1 at the two front ends
        size = back + (tip - back) * point
        away = np.where(inner < arc[-1] / 2, 1, -1)
        S = np.linspace(0, 1, 11)
        leaf = np.zeros((len(S), N, 3))
        for j in range(N):
            fall = 0.0
            for i, s in enumerate(S):
                r = s * size[j]
                bend = ease(r / 0.012)                          # rolls over in the first 12 mm
                slope = 0.45 + 0.25 * (1 - point[j])            # how far out it leans while it falls
                step = (S[1] * size[j]) if i else 0
                fall += step * bend * 0.93
                p = top[j] + up * (0.003 * np.sin(min(r / 0.012, 1) * np.pi) - fall) \
                    + dirs[j] * (lift + 0.004 * ease(r / 0.008) + r * slope) + tang[j] * away[j] * point[j] * r * 0.42
                leaf[i, j] = p
        for turn in range(6):                                   # the lower part comes to rest on the shirt; small steps even out
            for i, s in enumerate(S):
                for j in range(N):
                    p = clear(leaf[i, j], cloth, 0.0045 + lift)
                    h, n, _, _ = cloth.find_nearest(Vector(p), 0.08)
                    if h is not None:
                        over = (Vector(p) - h).dot(n) - 0.0055 - lift
                        p = p - np.array(n) * max(over, 0) * ease((s - 0.35) / 0.65)
                    leaf[i, j] = clear(p, skin, 0.006) if s < 0.4 else p
            if turn < 5:
                old = leaf.copy()
                leaf[:, 1:-1] = (old[:, :-2] + 2 * old[:, 1:-1] + old[:, 2:]) / 4
                old = leaf.copy()
                leaf[1:-1] = (old[:-2] + 4 * old[1:-1] + old[2:]) / 6
                for e, k in ((0, 1), (-1, -1)):                  # straight front edges, down to the points
                    want = leaf[0, e] + (leaf[-1, e] - leaf[0, e]) * S[:, None]
                    roll = ease((S - 0.25) / 0.3)[:, None]
                    leaf[:, e] = leaf[:, e] * (1 - 0.6 * roll) + want * 0.6 * roll
                    leaf[:, e + k] = (leaf[:, e] + leaf[:, e + 2 * k]) / 2
        # The two points lie flat: each is a smooth patch between the fold, the front edge, the lower edge and the cloth beside it.
        K = 7
        for side in (leaf, leaf[:, ::-1]):
            a, b = S[:, None, None], np.linspace(0, 1, K + 1)[None, :, None]
            fold, beside = side[0, :K + 1].copy(), side[:, K].copy()
            corner_ = side[-1, 0].copy()
            edge, hem = side[0, 0] + (corner_ - side[0, 0]) * S[:, None], corner_ + (side[-1, K] - corner_) * b[0]
            edge = edge * 0.8 + side[:, 0] * 0.2
            side[:, :K + 1] = ((1 - a) * fold[None] + a * hem[None] + (1 - b) * edge[:, None] + b * beside[:, None]
                               - (1 - a) * (1 - b) * side[0, 0] - (1 - a) * b * side[0, K] - a * (1 - b) * corner_ - a * b * side[-1, K])
            for i in range(4, len(S)):
                low = 0.004 + lift - min((Vector(side[i, j]) - h).dot(n) for j in range(K + 1) for h, n, _, _ in [cloth.find_nearest(Vector(side[i, j]), 0.08)])
                for j in range(K + 1):                           # a row that meets the cloth steps out together, so it stays even
                    h, n, _, _ = cloth.find_nearest(Vector(side[i, j]), 0.08)
                    side[i, j] += np.array(n) * max(low, 0) * (1 - ease(j / K))
        for _ in range(3):                                       # no step where the points meet the rest of the lower edge
            for m in (slice(3, K + 6), slice(N - K - 6, N - 3)):
                old = leaf[4:].copy()
                leaf[4:, m] = (old[:, m.start - 1:m.stop - 1] + 2 * old[:, m] + old[:, m.start + 1:m.stop + 1]) / 4
        # Clear of the shirt all along, pushed out evenly so the lower edge doesn't ripple.
        soft = lambda A: (np.concatenate([A[:, :1], A[:, :-1]], 1) + 2 * A + np.concatenate([A[:, 1:], A[:, -1:]], 1)) / 4
        for _ in range(4):
            short, way = np.zeros((len(S), N, 1)), np.zeros((len(S), N, 3))
            for i in range(4, len(S)):
                for j in range(N):
                    h, n, _, _ = cloth.find_nearest(Vector(leaf[i, j]), 0.08)
                    short[i, j], way[i, j] = max(0.004 + lift - (Vector(leaf[i, j]) - h).dot(n), 0), n
            wide = np.max([np.pad(short, ((0, 0), (3, 3), (0, 0)))[:, 3 + k:3 + k + N] for k in range(-3, 4)], 0)
            for _ in range(4):
                wide, way = soft(wide), soft(way)
            leaf += wide * way / np.maximum(np.linalg.norm(way, axis=2, keepdims=True), 1e-9)
        mesh.sheet(leaf[:, ::-1], np.array([[uv(inner[j], 0.045 + s * size[j]) for j in range(N)][::-1] for s in S]), 0.0018)

    fold(trim, 0.010, 0.044, 0.068, 0.0)

    # The front strip, 3.4 cm wide from under the band to the hem, 2 mm proud of the cloth.
    lowest = P[:, 2].min()
    hits = []
    for z in np.arange(loop[0, 2] - 0.002, lowest, -0.012).tolist() + [lowest + 0.002]:
        row = []
        for x, lift in ((-0.0172, -0.001), (-0.0170, 0.0022), (-0.0135, 0.0026), (-0.0128, 0.0021), (0, 0.0026), (0.0128, 0.0021), (0.0135, 0.0026), (0.0170, 0.0022), (0.0172, -0.001)):
            h, n, k, _ = cloth.ray_cast(Vector((x, -0.6, z)), Vector((0, 1, 0)))
            if h is None:
                row = None
                break
            row.append((np.array(h) + np.array([0, -lift, 0]), uv_at(P, UV, T[k], np.array(h))))
        if row:
            hits.append((z, row))
    G = np.array([[c[0] for c in r] for _, r in hits])
    U = np.array([[c[1] for c in r] for _, r in hits]) + [0.0135, 0.0]       # its own cut of the cloth: the checks don't run through
    R, C = G.shape[:2]
    trim.add(G.reshape(-1, 3), U.reshape(-1, 2), [t for i in range(R - 1) for j in range(C - 1)
             for t in ((i * C + j, (i + 1) * C + j, (i + 1) * C + j + 1), (i * C + j, (i + 1) * C + j + 1, i * C + j + 1))])

    # Buttons down the strip and one on the band.
    buttons = Mesh()
    zs = np.array([z for z, _ in hits]); ys = G[:, C // 2]

    for z in np.arange(zs[0] - 0.05, lowest + 0.05, -0.085):
        c = np.array([np.interp(-z, -zs, ys[:, k]) for k in range(3)])
        e = np.array([np.interp(-z + 0.02, -zs, ys[:, k]) for k in range(3)]) - np.array([np.interp(-z - 0.02, -zs, ys[:, k]) for k in range(3)])
        n = np.cross(e, [1.0, 0, 0]); n = n if n[1] < 0 else -n
        button(buttons, c, n)
    b = (band[2, 0] + band[3, 0]) / 2
    button(buttons, b + [0, -0.0005, 0], np.array([0, -1.0, 0.15]), 0.005)
    tailoring.cuffs(P, T, w, cloth, uv, trim, buttons, button)

    # His coats: lapels, a collar, and the white shirt under it: its collar, front and buttons.
    coat, coat_shirt, coat_buttons = Mesh(), Mesh(), Mesh()
    sides, low, _ = tailoring.coat(P, T, UV, 'M', cloth, uv, uv_at, coat, coat_buttons, button, 0.98, 0.003, -0.008)
    start = min(arc[j] for j in range(N) if loop[j, 0] > 0.042)
    fold(coat, start, 0.048, 0.066, 0.010, 0.002)
    coat_shirt.sheet(G_band, U_band, 0.0015)
    fold(coat_shirt, 0.010, 0.018, 0.056, 0.0)
    tailoring.shirt_front(cloth, sides, low, loop[0, 2], coat_shirt, coat_shirt, button)
    button(coat_shirt, b + [0, -0.0005, 0], np.array([0, -1.0, 0.15]), 0.005)
    return {'trim': trim.out(), 'buttons': buttons.out(), 'coat': coat.out(), 'coatShirt': coat_shirt.out(), 'coatButtons': coat_buttons.out()}


def uv_at(P, UV, tri, p):
    a, b, c = P[tri]
    m = np.stack([b - a, c - a], 1)
    s, t = np.linalg.lstsq(m, p - a, rcond=None)[0]
    return UV[tri[0]] * (1 - s - t) + UV[tri[1]] * s + UV[tri[2]] * t


def free_patch(people):
    """The lower left corner of a piece of the shirt texture no cloth uses, big enough for the collar. The white show
    shirt's texture is one flat color there; the shading of the seams and folds is only where the cloth is."""
    im = bpy.data.images.load(os.path.join(os.path.abspath(people), 'Art', 'Textures', 'RiderM_Shirt_WhiteShowShirt_col.jpg'))
    W, H = im.size
    a = np.array(im.pixels[:]).reshape(H, W, 4)[:, :, :3]   # row 0 is v = 0
    flat = (a.min(2) > 0.975).astype(int)
    wide, high = int(0.27 * W), int(0.078 * H)
    s = np.pad(flat.cumsum(0).cumsum(1), ((1, 0), (1, 0)))
    n = s[high:, wide:] - s[:-high, wide:] - s[high:, :-wide] + s[:-high, :-wide]
    i, j = np.unravel_index(n.argmax(), n.shape)
    print('collar cloth from the texture at', j / W, i / H, 'free', n.max() / (wide * high))
    return j / W, i / H


if __name__ == '__main__':
    people = sys.argv[1]
    for name, data in (('boy_collar', build(people)), ('girl_buttons', girl(people))):
        with open(os.path.join(people, 'Data', name + '.json'), 'w') as f:
            json.dump(data, f, separators=(',', ':'))
        print(name, {k: (len(v['v']) // 3, len(v['t']) // 3) for k, v in data.items() if k != 'vee'})
