"""Builds the English tack and the Western blanket on the Paint horse's body (B1596) and writes them, with bone
weights, to Assets/Ranch/Data/tack_sets.json; also paints their textures.

    /path/to/bpy-python Tools/blender/build_tack.py Assets/Ranch/Art Assets/Ranch/Data/tack_sets.json [preview.png]

English: a close-contact saddle (seat, forward flaps with knee rolls, panels, leathers, irons), a girth, a quilted pad
with a piped edge, a cavesson noseband, the model's bridle without its Western ear loop, and front boots.
Also a rope halter, and a driving harness for the horse cart (B1812): breast collar, neck strap, back pad with terrets,
girth, tugs for the shafts, back strap, hip strap and breeching. Western: a striped woven blanket; the saddle, cinch and headstall are the horse model's own.
Every breed is the same body with blend shapes, so one mesh of each fits them all: RanchSceneBuilder.Tack.cs places
the points in the coat's own space and gives them the breed shapes. Shapes and colors are our own, not a brand's.
"""
import json, math, os, sys
import bpy
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree
from PIL import Image, ImageFilter

ART, OUT = sys.argv[1], sys.argv[2]
PREVIEW = sys.argv[3] if len(sys.argv) > 3 else None
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(ART, "Models/PaintHorse.fbx"))


def grab(key, biggest=True):
    obs = [o for o in bpy.data.objects if o.type == "MESH" and any(key in m.name for m in o.data.materials)]
    obs.sort(key=lambda o: -len(o.data.vertices))
    o = obs[0 if biggest else 1]
    o.data.calc_loop_triangles()
    return o, np.array([list(o.matrix_world @ v.co) for v in o.data.vertices]), [tuple(t.vertices) for t in o.data.loop_triangles]


coat, CO, CT = grab("horse_coat")
west, WO, WT = grab("horse_tack")
brid, BO, BT = grab("horse_tack", False)
tree = BVHTree.FromPolygons([tuple(p) for p in CO], CT)
names = {g.index: g.name for g in coat.vertex_groups}
VW = [[(names[g.group], g.weight) for g in v.groups if g.weight > 1e-3] for v in coat.data.vertices]

# ------------------------------------------------------------------ the barrel as a smooth surface: R(y, angle)
XC, ZC = -0.055, 1.235
YS = np.arange(-0.62, 0.621, 0.02)
TH = np.radians(np.arange(0, 360, 4))
Rg = np.zeros((len(YS), len(TH)))
for i, y in enumerate(YS):
    for j, th in enumerate(TH):
        hit = tree.ray_cast(Vector((XC, y, ZC)), Vector((math.sin(th), 0, math.cos(th))))[0]
        Rg[i, j] = (hit - Vector((XC, y, ZC))).length if hit else np.nan
for j in range(len(TH)):
    bad = np.isnan(Rg[:, j])
    if bad.any(): Rg[bad, j] = np.interp(YS[bad], YS[~bad], Rg[~bad, j])
# A fit sits on the high points: smooth, then lift to whatever the smoothing cut off.
def blur(a):
    p = np.pad(a, ((2, 2), (0, 0)), mode="edge")
    a = (p[:-4] + 4 * p[1:-3] + 6 * p[2:-2] + 4 * p[3:-1] + p[4:]) / 16
    return (np.roll(a, 2, 1) + 4 * np.roll(a, 1, 1) + 6 * a + 4 * np.roll(a, -1, 1) + np.roll(a, -2, 1)) / 16
S = blur(blur(Rg))
S = S + blur(blur(np.maximum(0, Rg - S))) * 1.3
STEP = 0.01
ARC = np.arange(0, 0.95, STEP)
# For every y and side: the angle at each arc length down from the spine.
A2T = np.zeros((2, len(YS), len(ARC)))
fine = np.radians(np.arange(0, 180.5, 0.5))
for k, sg in enumerate((-1, 1)):
    for i in range(len(YS)):
        r = np.interp((fine * sg) % (2 * np.pi), np.append(TH, 2 * np.pi), np.append(S[i], S[i, 0]))
        x, z = np.sin(fine) * r, np.cos(fine) * r
        arc = np.append(0, np.cumsum(np.hypot(np.diff(x), np.diff(z))))
        A2T[k, i] = np.interp(ARC, arc, fine)


def bil(grid, fy, fx):
    fy, fx = min(max(fy, 0), grid.shape[0] - 1.001), min(max(fx, 0), grid.shape[1] - 1.001)
    a, b = int(fy), int(fx); u, v = fy - a, fx - b
    return (grid[a, b] * (1 - v) + grid[a, b + 1] * v) * (1 - u) + (grid[a + 1, b] * (1 - v) + grid[a + 1, b + 1] * v) * u


SW = np.concatenate([S, S[:, :1]], 1)


def radial(y, th, h=0.0):
    r = bil(SW, (y - YS[0]) / 0.02, (th % (2 * np.pi)) / math.radians(4)) + h
    return np.array([XC + math.sin(th) * r, y, ZC + math.cos(th) * r])


def on(y, s, h=0.0):
    """Point h above the body, |s| meters down from the spine on side sign(s)."""
    sg = -1 if s < 0 else 1
    th = sg * bil(A2T[0 if sg < 0 else 1], (y - YS[0]) / 0.02, abs(s) / STEP)
    p = radial(y, th)
    a, b = radial(y - 0.02, th), radial(y + 0.02, th)
    c, d = radial(y, th - 0.05), radial(y, th + 0.05)
    n = np.cross(d - c, b - a); n /= np.linalg.norm(n)
    if n @ (p - np.array([XC, y, ZC])) < 0: n = -n
    return p + n * h, n


def sm(x):
    x = min(max(x, 0.0), 1.0)
    return x * x * (3 - 2 * x)


class Mesh:
    def __init__(self, name): self.name, self.v, self.uv, self.t = name, [], [], {}
    def add(self, p, uv): self.v.append(np.asarray(p, float)); self.uv.append(uv); return len(self.v) - 1
    def tri(self, mat, *f): self.t.setdefault(mat, []).extend(f)
    def face_out(self, mat, start, sheet=False, upto=None):
        """Turns the triangles added since start so they face out: a closed piece away from its own inside, a sheet
        away from the middle of the body (judged on its triangles before upto)."""
        f = np.array(self.t[mat][start:]).reshape(-1, 3); V = np.array(self.v)
        a, b, c = V[f[:, 0]], V[f[:, 1]], V[f[:, 2]]; n = np.cross(b - a, c - a); mid_ = (a + b + c) / 3
        o = mid_ - (np.array([XC, 0, ZC]) if sheet else V[np.unique(f)].mean(0))
        if sheet: o[:, 1] = 0
        d = np.einsum("ij,ij->i", n, o)
        if d[:upto].sum() < 0: self.t[mat][start:] = [int(x) for x in f[:, ::-1].reshape(-1)]
    def grid(self, mat, rows, uvs, flip=False, wrap=False):
        """rows: list of equal-length point lists."""
        ids = [[self.add(p, u) for p, u in zip(r, ur)] for r, ur in zip(rows, uvs)]
        n = len(ids[0])
        for a, b in zip(ids, ids[1:]):
            for j in range(n if wrap else n - 1):
                q = (a[j], a[(j + 1) % n], b[(j + 1) % n], b[j])
                if flip: q = q[::-1]
                self.tri(mat, q[0], q[1], q[2], q[0], q[2], q[3])
        return ids
    def tube(self, mat, pts, ups, prof, closed=False, uvl=4.0):
        """Sweeps a closed profile [(side, up)] along the points."""
        rows, uvs, run = [], [], 0.0
        n, start = len(pts), len(self.t.get(mat, []))
        for i in range(n + (1 if closed else 0)):
            k = i % n
            a, b = pts[(k - 1) % n] if closed or k > 0 else pts[k], pts[(k + 1) % n] if closed or k < n - 1 else pts[k]
            t = (b - a) / np.linalg.norm(b - a)
            u = ups[k] - (ups[k] @ t) * t; u /= np.linalg.norm(u)
            w = np.cross(t, u)
            if i: run += np.linalg.norm(pts[k] - pts[(k - 1) % n])
            pr = prof(i / max(1, n - 1)) if callable(prof) else prof
            rows.append([pts[k] + w * x + u * y for x, y in pr + pr[:1]])
            uvs.append([(j / len(pr), run * uvl) for j in range(len(pr) + 1)])
        self.grid(mat, rows, uvs, flip=True)
        if not closed:
            for r, rev in ((rows[0], False), (rows[-1], True)):
                c = self.add(np.mean(r[:-1], 0), (0.5, 0.5)); ids = [self.add(p, (0.5, 0.5)) for p in r[:-1]]
                for j in range(len(ids)):
                    f = (c, ids[j], ids[(j + 1) % len(ids)])
                    self.tri(mat, *(f[::-1] if rev else f))
        self.face_out(mat, start)


def strap(w, t): return [(-w / 2, -t / 2), (-w / 2, t * 0.3), (-w * 0.4, t / 2), (w * 0.4, t / 2), (w / 2, t * 0.3), (w / 2, -t / 2)]


def belt(m, P, N_, w, t, mat="tack_strap", free=False, closed=False, tip=True):
    """A leather strap along the points, its top rounded off at the edges; u runs across it, so its picture has stitching
    along both edges. free: also the underside, for a strap that hangs clear of the horse. tip: both ends cut round."""
    P, N_ = np.asarray(P, float), np.asarray(N_, float); n = len(P)
    T = np.roll(P, -1, 0) - np.roll(P, 1, 0) if closed else np.gradient(P, axis=0); T /= np.linalg.norm(T, axis=1)[:, None]
    N_ = N_ - (N_ * T).sum(1)[:, None] * T; N_ /= np.linalg.norm(N_, axis=1)[:, None]; S_ = np.cross(T, N_)
    run = np.append(0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1)))
    if closed: P, N_, S_, run = (np.concatenate([a, a[:1]]) for a in (P, N_, S_, run)); run[-1] = run[-2] + np.linalg.norm(P[-1] - P[-2])
    def strip(prof):
        rows = [[p + sd * x * w + u * y * t for x, y, _ in prof] for p, sd, u in zip(P, S_, N_)]; start = len(m.t.get(mat, []))
        m.grid(mat, rows, [[(c, r * 40) for _, _, c in prof] for r in run])
        f = m.t[mat][start:start + 3]; a, b, c = (m.v[i] for i in f); out = N_[0] * (sum(q[1] for q in prof) / len(prof)) * t + S_[0] * (sum(q[0] for q in prof) / len(prof)) * w
        if np.cross(b - a, c - a) @ out < 0: m.t[mat][start:] = m.t[mat][start:][::-1]
    strip([(-.5, .12, 0), (-.43, .5, .07), (.43, .5, .93), (.5, .12, 1)])
    for sd in (-1, 1): strip([(sd * .5, .12, .5 + sd * .5), (sd * .5, -.5, .5 + sd * .44)])
    if free: strip([(-.5, -.5, 0), (.5, -.5, 1)])
    if tip and not closed:
        for i, sg in ((0, -1), (-1, 1)):                # half a round end
            arc = np.linspace(-math.pi / 2, math.pi / 2, 7)
            o = m.add(P[i] + N_[i] * t * .5, (.5, .5))
            top, edge, low = ([m.add(P[i] + S_[i] * math.sin(a) * w * r + T[i] * sg * math.cos(a) * w * r * .8 + N_[i] * t * h, (.5 + math.sin(a) * r * .8, .5)) for a in arc] for r, h in ((.43, .5), (.5, .12), (.5, -.5)))
            for k in range(6):
                f = [o, top[k], top[k + 1], top[k], edge[k], edge[k + 1], top[k], edge[k + 1], top[k + 1], edge[k], low[k], low[k + 1], edge[k], low[k + 1], edge[k + 1]]
                if np.cross(m.v[f[1]] - m.v[f[0]], m.v[f[2]] - m.v[f[0]]) @ N_[i] < 0: f = f[::-1]
                m.tri(mat, *f)


def buckle(m, c, out, along, w, iron="tack_iron"):
    """A roller buckle lying on a strap of width w, its tongue, and the keeper behind it."""
    out = out / np.linalg.norm(out); along = along - (along @ out) * out; along /= np.linalg.norm(along); sd = np.cross(along, out)
    a, b = w * .5 + .0055, .0125
    Q = [c + out * .0035 + sd * x * a + along * y * b for x, y in ((-1, -.7), (-.8, -1), (.8, -1), (1, -.7), (1, .7), (.8, 1), (-.8, 1), (-1, .7))]
    m.tube(iron, Q, [out] * 8, circ(.0026, 6), closed=True)
    m.tube(iron, [c + out * .005 - along * b, c + out * .0065, c + out * .0055 + along * b * 1.1], [out] * 3, circ(.0018, 5))
    k = c - along * .030
    belt(m, [k + sd * x * (w * .5 + .002) + out * y for x, y in ((-1, .001), (-.9, .0045), (.9, .0045), (1, .001))], [out - sd * .8, out, out, out + sd * .8], .010, .003, tip=False)


def spline(pts, n=72):
    """Closed Catmull-Rom through the control points, evenly spaced."""
    P = np.array(pts, float); m = len(P); out = []
    for i in range(m):
        a, b, c, d = P[i - 1], P[i], P[(i + 1) % m], P[(i + 2) % m]
        for t in np.linspace(0, 1, 16, endpoint=False):
            out.append(0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t ** 3))
    out = np.array(out); q = np.vstack([out, out[:1]])
    L = np.append(0, np.cumsum(np.linalg.norm(np.diff(q, axis=0), axis=1)))
    e = np.linspace(0, L[-1], n, endpoint=False)
    return np.stack([np.interp(e, L, q[:, 0]), np.interp(e, L, q[:, 1])], 1)


def plate(m, mat, outline, sg, h, thick, rings=6, n=56, bump=lambda y, s: 0.0, scale=3.0):
    """A soft-edged sheet of leather lying on the body, from its outline in (y, arc)."""
    o = spline(outline, n); c = o.mean(0)
    rows, uvs = [], []
    for r in list(np.linspace(0, 0.93, rings)) + [0.985, 1.0, 0.985]:
        last = len(rows) == rings + 2
        row, ur = [], []
        for q in np.vstack([o, o[:1]]):
            y, s = c + (q - c) * r
            hh = h + (bump(y, s) if not last else 0)
            hh += thick if len(rows) < rings else thick * 0.7 if len(rows) == rings else thick * 0.35 if len(rows) == rings + 1 else 0
            row.append(on(y, sg * s, hh)[0]); ur.append((y * scale, s * scale))
        rows.append(row); uvs.append(ur)
    start = len(m.t.get(mat, []))
    m.grid(mat, rows, uvs, flip=sg > 0)
    m.face_out(mat, start, True, rings * n * 2)


def seam(m, pts, outs, w=.0085):
    """A row of stitching: a narrow strip lying just over the leather, points and the way out of the leather at each."""
    rows, uvs, run = [], [], 0.0
    for i, p in enumerate(pts):
        t = pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]; t = t / np.linalg.norm(t)
        side = np.cross(t, outs[i]); side /= np.linalg.norm(side)
        if i: run += np.linalg.norm(p - pts[i - 1])
        rows.append([p - side * w / 2 + outs[i] * .001, p + outs[i] * .0018, p + side * w / 2 + outs[i] * .001])
        uvs.append([(run * 40, k) for k in (0, .5, 1)])
    start = len(m.t.get("tack_english_seam", []))
    m.grid("tack_english_seam", rows, uvs)
    f = m.t["tack_english_seam"][start:start + 3]
    if np.cross(m.v[f[1]] - m.v[f[0]], m.v[f[2]] - m.v[f[0]]) @ outs[0] < 0: m.t["tack_english_seam"][start:] = m.t["tack_english_seam"][start:][::-1]


def edge_seam(m, outline, sg, h, inset, n=72, bump=lambda y, s: 0.0, keep=lambda y, s: True):
    """Stitching along the edge of a plate, inset from it."""
    o = spline(outline, n); c = o.mean(0)
    t = np.roll(o, -1, 0) - np.roll(o, 1, 0); nrm = np.stack([t[:, 1], -t[:, 0]], 1); nrm /= np.linalg.norm(nrm, axis=1)[:, None]
    if ((c - o) * nrm).sum() < 0: nrm = -nrm
    q = o + nrm * inset
    ok = [keep(y, s) for y, s in q]; first = next((i for i in range(n) if ok[i] and not ok[i - 1]), 0); run = []
    for k in range(n + 1):
        y, s = q[(first + k) % n]
        if not ok[(first + k) % n]: break
        run.append(on(y, sg * s, h + bump(y, s)))
    seam(m, [r[0] for r in run], [r[1] / np.linalg.norm(r[1]) for r in run])


# ------------------------------------------------------------------ English saddle
sad = Mesh("SaddleEnglish")
Y0, Y1 = -0.37, 0.12                          # pommel, cantle
top0 = lambda y: radial(y, 0.0)[2]


def seat_z(t):
    pts = [(0, .078), (.07, .092), (.2, .082), (.38, .070), (.55, .070), (.72, .082), (.88, .106), (1, .116)]
    return np.interp(t, *zip(*pts))


T = np.append(np.linspace(0, .9, 25), [.93, .955, .975, .99, 1])
zz = np.array([seat_z(t) - .016 for t in T])
for _ in range(2): zz[1:-1] = (zz[:-2] + 2 * zz[1:-1] + zz[2:]) / 4
wid = lambda t: np.interp(t, [0, .06, .2, .36, .55, .75, .86, .93, .955, .975, .99, 1], [.034, .066, .092, .100, .122, .148, .151, .140, .128, .112, .091, .068])
rows, uvs = [], []
U = np.linspace(-1, 1, 19)
for t, z in zip(T, zz):
    y = Y0 + (Y1 - Y0) * t + 0.0
    base = np.interp(y, [Y0, Y1], [top0(Y0), top0(Y1)])
    w = wid(t); row = []
    for u in U:
        a = abs(u)
        thin = 1 - .58 * sm((t - .55) / .3)                            # the cantle is a thin rim, with the panel showing below it
        ab = a * w / .151 if t > .86 else a                            # round the back it falls with the distance from the middle
        bow = (0.05 * (ab ** 2.6) + 0.045 * sm((ab - .8) / .2)) * thin # rolls over the edge
        dish = 0.016 * ab * ab * sm((t - .55) / .35) * (1 - sm((ab - .7) / .3))
        yy = y - (0.034 * ab ** 2 + .020 * ab ** 5) * sm((t - .7) / .3) + 0.02 * a * a * (1 - sm(t / .2))  # rounded cantle and cut-back head
        row.append([XC + 0.012 + w * u * (1 - 0.06 * sm((a - .85) / .15)), yy, base + z - bow + dish])
    rows.append(row); uvs.append([(u * w * 4, y * 4) for u in U])
sad.grid("tack_english_leather", rows, uvs)
sad.face_out("tack_english_leather", 0, True)
# the seat's own seams: one down each side where the seat meets the skirt, and one across behind the twist
def seat_at(i, u):
    r = np.array(rows[i]); x = (u + 1) / 2 * (len(U) - 1); k = min(int(x), len(U) - 2); f = x - k
    a_, b_ = np.array(rows[max(i - 1, 0)])[k], np.array(rows[min(i + 1, len(rows) - 1)])[k]
    n_ = np.cross(r[k + 1] - r[k], b_ - a_); n_ /= np.linalg.norm(n_)
    return r[k] * (1 - f) + r[k + 1] * f, n_ if n_[2] > 0 else -n_
for u_ in (-.80, .80):
    q_ = [seat_at(i, u_) for i in range(1, len(rows) - 5)]; seam(sad, [a for a, _ in q_], [b for _, b in q_])
# the pommel closed in front, and the underside of the cantle, which shows from behind over the gap between the panels
r = rows[0]; e = .02
low = [[p[0] * .9 + (XC + .012) * .1, p[1] + e * .3, p[2] - .03] for p in r]
end = [[p[0] * .35 + (XC + .012) * .65, p[1] + e, min(q[2] for q in r) - .055] for p in r]
start = len(sad.t["tack_english_leather"])
sad.grid("tack_english_leather", [r, low, end], [[(p[0] * 4, k * .1) for p in r] for k in range(3)], flip=True)
f = sad.t["tack_english_leather"][start:start + 3]; n_ = np.cross(sad.v[f[1]] - sad.v[f[0]], sad.v[f[2]] - sad.v[f[0]])
if n_[1] > 0: sad.t["tack_english_leather"][start:] = sad.t["tack_english_leather"][start:][::-1]
back = list(range(12, len(rows)))
below = [[[p[0], p[1], p[2] - .016 * (1 - abs(u) ** 6) * (i < len(rows) - 1)] for p, u in zip(rows[i], U)] for i in back]
start = len(sad.t["tack_english_leather"])
sad.grid("tack_english_leather", below, [uvs[i] for i in back])
f = sad.t["tack_english_leather"][start:start + 3]; n_ = np.cross(sad.v[f[1]] - sad.v[f[0]], sad.v[f[2]] - sad.v[f[0]])
if n_[2] > 0: sad.t["tack_english_leather"][start:] = sad.t["tack_english_leather"][start:][::-1]
# welt around the cantle
edge = [np.array(r[0]) for r in rows[13:]] + [np.array(p) for p in rows[-1][1:-1]] + [np.array(r[-1]) for r in rows[:12:-1]]
circ = lambda r, n=6: [(math.cos(a) * r, math.sin(a) * r) for a in np.linspace(0, -2 * math.pi, n, endpoint=False)]
sad.tube("tack_english_leather", edge, [np.array([0, 0, 1.0])] * len(edge), circ(.0062, 8))

for sg in (-1, 1):
    # wool panel under the seat
    ys = np.linspace(Y0 + .02, Y1 - .012, 16)
    fat = lambda y: sm((y + .14) / .16)                     # the back of the panel is stuffed thick to fill the space under the cantle
    ys = np.linspace(Y0 + .02, Y1 - .005, 22)
    pts = [on(y, sg * (.075 + .012 * sm((y + .1) / .2)), .013 + .020 * fat(y))[0] for y in ys]
    ups = [on(y, sg * .075, 0)[1] for y in ys]
    def panel(t):
        k = max(.12, math.sqrt(max(0, 1 - (2 * t - 1) ** 8)))
        f = fat(ys[0] + (ys[-1] - ys[0]) * t)
        return [(math.cos(a) * (.054 + .006 * f) * k, math.copysign(abs(math.sin(a)) ** (1 - .35 * f), math.sin(a)) * (.023 + .018 * f) * k) for a in np.linspace(0, -2 * math.pi, 14, endpoint=False)]
    sad.tube("tack_english_leather", pts, ups, panel)      # leather like the rest: black, its end read as a spike behind the cantle
    # flap, cut forward, with a knee roll; then the small skirt over the stirrup bar
    roll = lambda y, s: .013 * math.exp(-(((y + .335 + .10 * (s - .2)) / .026) ** 2)) * sm((s - .13) / .06) * sm((.40 - s) / .08)
    flap = [(-.335, .085), (-.20, .065), (-.05, .07), (.045, .10), (.02, .20), (-.035, .33), (-.075, .43), (-.16, .475),
            (-.27, .47), (-.36, .41), (-.405, .30), (-.385, .18)]
    skirt = [(-.325, .07), (-.22, .055), (-.08, .06), (-.03, .10), (-.06, .165), (-.14, .19), (-.24, .185), (-.31, .14)]
    plate(sad, "tack_english_leather", flap, sg, .017, .006, 9, 64, roll)
    plate(sad, "tack_english_leather", skirt, sg, .040, .005, 4, 40)
    # stitching: round the flap's edge, behind the knee roll, and round the skirt
    edge_seam(sad, flap, sg, .0232, .011, 96, roll, lambda y, s: s > .12)
    q_ = [on(-.335 - .10 * (s - .2) + .046, sg * s, .0232) for s in np.linspace(.20, .42, 14)]
    seam(sad, [a for a, _ in q_], [b / np.linalg.norm(b) for _, b in q_])
    edge_seam(sad, skirt, sg, .0452, .009, 56, keep=lambda y, s: s > .085)
    # leather and iron
    yb = -.20
    lp = [on(yb, sg * s, h)[0] for s, h in ((.17, .037), (.21, .034), (.27, .030), (.34, .029), (.41, .030), (.47, .031))]
    ups = [on(yb, sg * .28, 0)[1]] * len(lp)
    eye = on(yb, sg * .49, .038)[0]
    out = np.array([sg * math.cos(math.radians(48)), -math.sin(math.radians(48)), 0.0])       # the iron hangs half turned
    sad.tube("tack_english_leather", lp + [eye + out * .028 - np.array([0, 0, .006])], ups + ups[:1], strap(.026, .006))          # ends round the top of the iron
    prof = [(0, 0), (.014, -.004), (.028, -.014), (.040, -.031), (.049, -.053), (.055, -.079), (.059, -.105), (.056, -.118)]
    arch = [eye + out * x * s2 + np.array([0, 0, z]) for s2, seq in ((-1, prof[::-1]), (1, prof[1:])) for x, z in seq]
    arch = [p + out * .028 for p in arch]
    nrm = np.cross(out, [0, 0, 1.0])
    sad.tube("tack_iron", arch, [nrm] * len(arch), circ(.0055))
    sad.tube("tack_iron", [arch[0], (arch[0] + arch[-1]) / 2, arch[-1]], [np.array([0, 0, 1.0])] * 3, [(-.019, -.004), (-.019, .004), (.019, .004), (.019, -.004)])
    sad.tube("tack_english_black", [arch[0] + [0, 0, .005], arch[-1] + [0, 0, .005]], [np.array([0, 0, 1.0])] * 2, [(-.015, -.002), (-.015, .003), (.015, .003), (.015, -.002)])
    # buckle keeper on the leather
    b = lp[1] * .75 + lp[2] * .25                    # run up close under the skirt, as it is worn
    sad.tube("tack_iron", [b + ups[0] * .004 + [0, d, e] for d, e in ((-.017, .014), (.017, .014), (.017, -.014), (-.017, -.014))], [ups[0]] * 4, circ(.0025, 4), closed=True)

# girth: padded, round the belly a hand behind the elbows
gy = -.22                                               # clear of the elbows, which begin at -.26
gir = Mesh("Girth")                                    # goes with the pads: riders' feet look for the lowest iron on the saddle
lo = [bil(A2T[k], (gy - YS[0]) / .02, .36 / STEP) for k in (0, 1)]
ths = np.linspace(lo[1], 2 * math.pi - lo[0], 34)
# Pulled snug: it follows the body itself and only bridges its hollows. The smoothed barrel stood 5 cm below the belly (B1316).
def snug():
    ring = []
    for th in np.radians(np.arange(60, 301, 2)):
        d = Vector((math.sin(th), 0, math.cos(th)))
        hits = [tree.ray_cast(Vector((XC, gy + o, ZC)), d)[0] for o in (-.025, 0, .025)]
        ring.append(max((h - Vector((XC, gy + o, ZC))).length for h, o in zip(hits, (-.025, 0, .025)) if h))
    a = np.radians(np.arange(60, 301, 2)); R = np.array(ring); out = R.copy()
    for i in range(len(a)):                             # the straight line between any two points on either side
        for j in range(max(0, i - 25), i):
            for k in range(i + 1, min(len(a), i + 26)):
                chord = R[j] * R[k] * math.sin(a[k] - a[j]) / (R[j] * math.sin(a[i] - a[j]) + R[k] * math.sin(a[k] - a[i]))
                out[i] = max(out[i], chord)
    out = np.convolve(np.pad(out, 3, mode="edge"), np.ones(7) / 7, "valid")
    return lambda th, h: np.array([XC + math.sin(th) * (np.interp(th, a, out) + h), gy, ZC + math.cos(th) * (np.interp(th, a, out) + h)])
snug_ = snug()
gp = []
for i, th in enumerate(ths):
    t = i / (len(ths) - 1); under = sm((min(t, 1 - t) - .09) / .14)      # under the flap it keeps to the saddle's own surface
    gp.append(radial(gy, th, .003) * (1 - under) + snug_(th, .006) * under)
gu = [np.array([math.sin(th), 0, math.cos(th)]) for th in ths]
gir.tube("tack_english_black", gp, gu, lambda t: strap(.055 + .03 * math.sin(math.pi * t) ** .5, .016))
for th in (ths[4], ths[-5]):
    c = gp[4 if th < math.pi else -5] + .011 * np.array([math.sin(th), 0, math.cos(th)]); u = np.array([math.sin(th), 0, math.cos(th)]); t = np.array([math.cos(th), 0, -math.sin(th)])
    for d in (-.02, .02):
        q = [c + np.array([0, d + a, 0]) + t * b for a, b in ((-.012, -.012), (.012, -.012), (.012, .012), (-.012, .012))]
        gir.tube("tack_iron", q, [u] * 4, circ(.0022, 4), closed=True)


# ------------------------------------------------------------------ pads: one sheet over the back
def sheet(name, mat, y0, y1, smax, corner, h, thick, rows_n, cols_n, piping=None, shape=lambda y, s: 0.0, rim=0.0):
    m = Mesh(name)
    rows, uvs, under = [], [], []
    ss = np.linspace(-smax, smax, cols_n)
    for v in np.linspace(0, 1, rows_n):
        row, ur, un = [], [], []
        for s in ss:
            d = max(0.0, (abs(s) - (smax - corner)) / corner)
            inset = corner * (1 - math.sqrt(max(0, 1 - min(d, 1) ** 2))) * .75
            ya, yb = y0 + inset + shape(0, abs(s)), y1 - inset + shape(1, abs(s))
            y = ya + (yb - ya) * v
            ridge = .016 * math.exp(-(s / .05) ** 2)                       # stands off the spine
            # Its border stands a little further off, past the saddle's flaps: the coat came through it in waves (B1984).
            out = rim * (1 - sm(min((yb - ya) * min(v, 1 - v), smax - abs(s)) / .045))
            row.append(on(y, s, h + thick + ridge + out)[0]); un.append(on(y, s, h * .3)[0]); ur.append((y, s))
        rows.append(row); uvs.append(ur); under.append(un)
    m.grid(mat, rows, uvs)
    loop = [(0, j) for j in range(cols_n)] + [(i, cols_n - 1) for i in range(1, rows_n)] + [(rows_n - 1, j) for j in range(cols_n - 2, -1, -1)] + [(i, 0) for i in range(rows_n - 2, 0, -1)]
    a = [rows[i][j] for i, j in loop]; b = [under[i][j] for i, j in loop]; u = [uvs[i][j] for i, j in loop]
    m.grid(mat, [a + a[:1], b + b[:1]], [u + u[:1]] * 2, flip=True)
    if piping:
        pts = [np.array(p) for p in a]
        ups = [on(uvs[i][j][0], uvs[i][j][1], 0)[1] for i, j in loop]
        m.tube(piping, pts, ups, circ(.0045, 5), closed=True)
    return m


pad = sheet("Pad", "tack_pad", -.455, .20, .475, .10, .004, .008, 23, 45, "tack_pad_trim", lambda e, s: (-.02 if e == 0 else -.045) * sm((s - .1) / .35), rim=.007)
blk = sheet("Blanket", "tack_blanket", -.565, .345, .50, .03, .002, .007, 27, 49)
# Under the Western saddle the blanket would show through its skirt, so it stays flat where the saddle covers it.
wtree = BVHTree.FromPolygons([tuple(p) for p in WO], WT)
low = 0
for i, p in enumerate(blk.v):
    n = on(blk.uv[i][0], blk.uv[i][1])[1]
    base = on(blk.uv[i][0], blk.uv[i][1], .0)[0]
    hit = wtree.ray_cast(Vector(base - n * .02), Vector(n), .12)
    if hit[0] is not None:
        lim = hit[3] - .02 - .004
        cur = (p - base) @ n
        if cur > lim: blk.v[i] = base + n * max(lim, -.012); low += 1
print("RESULT blanket points kept under the saddle:", low, "of", len(blk.v))


# ------------------------------------------------------------------ bridle
def ring(center, axis, up, lift, n=36, maxr=.3):
    axis = axis / np.linalg.norm(axis); up = up - (up @ axis) * axis; up /= np.linalg.norm(up); w = np.cross(axis, up)
    ds = [up * math.cos(a) + w * math.sin(a) for a in np.linspace(0, 2 * math.pi, n, endpoint=False)]
    r = []
    for d in ds:
        h = tree.ray_cast(Vector(center), Vector(d), maxr)
        r.append(h[3] if h[0] is not None else np.nan)
    r = np.array(r); bad = np.isnan(r)
    if bad.any(): r[bad] = np.interp(np.where(bad)[0], np.where(~bad)[0], r[~bad], period=n)
    s = (np.roll(r, 1) + 2 * r + np.roll(r, -1)) / 4; s = np.maximum(s, r)
    return [center + d * (q + lift) for d, q in zip(ds, s)], ds


hv = [i for i in range(len(CO)) if any("Head" in n and w > .6 for n, w in VW[i])]
H = CO[hv]
muzzle = H[np.argsort(H[:, 2])[:40]].mean(0); poll = H[np.argsort(-(H[:, 2] - .6 * H[:, 1] * 0))[:60]].mean(0)
bt = BO[np.argmax(BO[:, 2])]
print("RESULT head", muzzle.round(3), poll.round(3), "bridle top", bt.round(3))
ax = muzzle - bt; L = np.linalg.norm(ax); ax /= L
def mid(f):
    c = bt + ax * L * f
    q = CO[(np.abs((CO - c) @ ax) < .02) & (np.linalg.norm(CO - c, axis=1) < .24)]
    lo_, hi_ = q.min(0), q.max(0)
    c2 = (lo_ + hi_) / 2
    return c2 - ((c2 - c) @ ax) * ax
face = np.array([0, -1.0, 0]); face -= (face @ ax) * ax; face /= np.linalg.norm(face)
bands = Mesh("BridleBands")
np_, nu = ring(mid(.62), ax, face, .005)
bands.tube("tack_english_black", np_, nu, strap(.030, .007), closed=True)

# Rope halter (B1984): one braided rope, doubled over the nose and up the cheeks, tied in real knots at the nose, the
# cheeks, under the throat and under the chin, with its crown tied off on the near side. Every run is pulled tight
# over the head like a string, so it lies on the coat instead of cutting through it or standing off.
halter = Mesh("Halter")
ROPE, HR = .0038, "tack_halter_red"
def skinned(p, gap):
    """The point moved out to at least gap above the coat, and the way out of the coat there."""
    q, n, _, _ = tree.find_nearest(Vector(p)); q, n = np.array(q), np.array(n); d = (p - q) @ n
    return (q + n * gap if d < gap else p), n
def taut(via, gap=ROPE * .8, step=.011, slack=0.0, turns=160):
    """A rope through the points via, pulled tight over the head; slack lets it hang a little between its ends."""
    via = [np.asarray(v, float) for v in via]; L_ = np.append(0, np.cumsum([np.linalg.norm(b - a) for a, b in zip(via, via[1:])]))
    n = max(4, int(L_[-1] / step)); P = np.stack([np.interp(np.linspace(0, L_[-1], n + 1), L_, [v[k] for v in via]) for k in range(3)], 1)
    P = np.array([skinned(p, gap)[0] for p in P])
    for _ in range(turns):
        P[1:-1] = (P[:-2] + P[2:]) / 2
        P = np.array([skinned(p, gap)[0] for p in P])
    if slack: P[:, 2] -= slack * np.sin(np.linspace(0, math.pi, n + 1))
    N_ = np.array([skinned(p, gap)[1] for p in P])
    for _ in range(4): N_[1:-1] = (N_[:-2] + 2 * N_[1:-1] + N_[2:]) / 4
    return P, N_ / np.linalg.norm(N_, axis=1)[:, None]
def line(P, N_, strands=1, loose=False):
    for k in range(strands):
        t = np.gradient(P, axis=0); w = np.cross(t, N_); w /= np.linalg.norm(w, axis=1)[:, None]
        Q = P + w * (k - (strands - 1) / 2) * ROPE * 2.1
        if not loose: Q = np.array([skinned(q, ROPE * .8)[0] for q in Q])
        halter.tube(HR, list(Q), list(N_), circ(ROPE, 6), uvl=40)
def knot(c, out, along, size=.0052):
    """A tight knot: the rope led over and under itself."""
    out = out / np.linalg.norm(out); along = along - (along @ out) * out; along /= np.linalg.norm(along); w = np.cross(out, along)
    t = np.linspace(0, 2 * math.pi, 30, endpoint=False)
    c = c + out * ROPE * 1.3
    Q = [c + size * ((math.sin(a) + 2 * math.sin(2 * a)) * along * .95 + (math.cos(a) - 2 * math.cos(2 * a)) * w * .72 - math.sin(3 * a) * out * .95) for a in t]
    halter.tube(HR, Q, [q - c + out * 1e-3 for q in Q], circ(ROPE * 1.08, 6), closed=True, uvl=40)
def at_(f, deg, sg=1):
    """On the coat at share f of the way from the crown to the muzzle; 0 the front of the face, 90 the side sg, 180 the jaw."""
    c = mid(f); d = face * math.cos(math.radians(deg)) + np.array([sg, 0, 0.0]) * math.sin(math.radians(deg))
    h_ = tree.ray_cast(Vector(c), Vector(d), .3)
    return np.array(h_[0]) if h_[0] is not None else c + d * .1
crown = BO[BO[:, 2] > BO[:, 2].max() - .03].mean(0); crown = np.array([bt[0], crown[1], bt[2]])
nose = {sg: at_(.60, 84, sg) for sg in (-1, 1)}; cheek = {sg: at_(.27, 88, sg) for sg in (-1, 1)}
chin = (at_(.57, 180) + at_(.53, 180)) / 2; chin = chin + (chin - mid(.55)) / np.linalg.norm(chin - mid(.55)) * .016
throat = at_(.25, 180)
line(*taut([nose[-1], at_(.585, 45, -1), at_(.58, 0), at_(.585, 45), nose[1]]), strands=2)                          # over the nose
line(*taut([throat, (throat + chin) / 2, chin]), strands=2, loose=True)                                                      # along the jaw
for sg in (-1, 1):
    line(*taut([nose[sg], at_(.45, 86, sg), cheek[sg]]), strands=2)                                                 # cheek
    line(*taut([nose[sg], at_(.58, 135, sg), chin], slack=.004), loose=True)                                       # under the chin
    line(*taut([cheek[sg], at_(.255, 135, sg), throat]))                                                                  # throat
    line(*taut([cheek[sg], (cheek[sg] + crown) / 2 + np.array([sg * .03, 0, 0]), crown]))                            # behind the ears
    knot(nose[sg], skinned(nose[sg], 0)[1], cheek[sg] - nose[sg]); knot(cheek[sg], skinned(cheek[sg], 0)[1], crown - cheek[sg])
knot(chin, chin - mid(.55), np.array([1.0, 0, 0]), .0058); knot(throat, throat - mid(.25), np.array([1.0, 0, 0]))
# The loop the lead is tied to, and the crown's loose end on the near side.
dn = (chin - mid(.55)) / np.linalg.norm(chin - mid(.55)); lp = [chin + dn * (.012 + .030 * math.sin(a)) + np.array([1.0, 0, 0]) * .011 * math.cos(a) for a in np.linspace(0, math.pi, 12)]
halter.tube(HR, lp, [np.cross(np.array([1.0, 0, 0]), dn)] * 12, circ(ROPE, 6), uvl=40)
dn = (ax * .75 - face) / 1.25; e_ = cheek[1]; line(*taut([e_, e_ + dn * .05 + [.012, 0, 0], e_ + dn * .125 + [.008, 0, 0]]))      # down, with the head held up

# the model's bridle without the ear loop: loose pieces and points that stand clear of the head near the poll
def nearest(p): r = tree.find_nearest(Vector(p)); return r[3]
clear = np.array([nearest(p) for p in BO])
fromtop = (BO - bt) @ ax
eng = Mesh("BridleEnglish")
me = brid.data; uvl = me.uv_layers.active.data
drop = 0; seen = {}
for t in me.loop_triangles:
    vs = list(t.vertices)
    if all(fromtop[i] < L * .16 for i in vs) and max(clear[i] for i in vs) > .02: drop += 1; continue
    f = []
    for li, vi in zip(t.loops, vs):
        u = tuple(np.round(uvl[li].uv, 4)); key = (vi, u)
        if key not in seen: seen[key] = eng.add(BO[vi], u)
        f.append(seen[key])
    eng.tri("bridle", *f)
print("RESULT ear loop triangles dropped", drop, "kept", len(eng.t["bridle"]) // 3)

# ------------------------------------------------------------------ front boots
boots = Mesh("BootsEnglish")
legs = CO[(CO[:, 2] > .17) & (CO[:, 2] < .45) & (CO[:, 1] < -.4) & (CO[:, 1] > -.75) & (np.abs(CO[:, 0] - XC) > .15)]
for sg in (-1, 1):
    q = legs[(legs[:, 0] - XC) * sg > 0]
    rows, uvs = [], []
    zs = np.linspace(.40, .215, 9)
    for z in zs:
        c = q[np.abs(q[:, 2] - z) < .035]; c = np.array([(c[:, 0].min() + c[:, 0].max()) / 2, (c[:, 1].min() + c[:, 1].max()) / 2, z])
        pts, _ = ring(c, np.array([0, 0, -1.0]), np.array([0, -1.0, 0]), .009, 20, .12)
        rows.append(pts + pts[:1]); uvs.append([(j / 5, z * 5) for j in range(21)])
    for _ in range(2):
        A = np.array(rows); A[1:-1] = (A[:-2] + 2 * A[1:-1] + A[2:]) / 4; rows = [list(r) for r in A]
    top = [p * [1, 1, 1] + (np.mean(rows[0], 0) - p) * .12 for p in np.array(rows[0])]; bot = [p + (np.mean(rows[-1], 0) - p) * .12 for p in np.array(rows[-1])]
    boots.grid("tack_boot", [top] + rows + [bot], [uvs[0]] + uvs + [uvs[-1]], flip=True)
    for zi in (2, 4, 6):
        pts = [np.array(p) for p in rows[zi][:-1]]; c = np.mean(pts, 0)
        boots.tube("tack_english_black", pts, [(p - c) for p in pts], strap(.018, .006), closed=True)


# ------------------------------------------------------------------ driving harness for the horse cart (B1812)
har = Mesh("Harness")
HB, HI = "tack_english_black", "tack_iron"
# The collar is fitted with the head up, as a driven horse stands: in the rest pose the neck hangs over the chest.
rig_ = next(o for o in bpy.data.objects if o.type == "ARMATURE")
rig_.data.pose_position = "POSE"
rig_.animation_data.action = next(a for a in bpy.data.actions if a.name.endswith("|Idle")); rig_.animation_data.action_slot = rig_.animation_data.action.slots[0]
bpy.context.scene.frame_set(1); bpy.context.view_layer.update()
BM = {b.name: np.array(rig_.matrix_world @ b.matrix @ b.bone.matrix_local.inverted() @ rig_.matrix_world.inverted()) for b in rig_.pose.bones}
rig_.data.pose_position = "REST"; bpy.context.view_layer.update()
def bent(ws): return sum(w * BM[n] for n, w in ws) / sum(w for _, w in ws)
PO = np.array([(bent(w) @ np.append(p, 1))[:3] if w else p for p, w in zip(CO, VW)])
posed = BVHTree.FromPolygons([tuple(p) for p in PO], CT)
def band(z, yc, lift, keep, tree=tree):
    """A strap pulled tight around the body at height z, seen from (XC, yc): the points of its outline where keep(y)."""
    P = []
    for a in np.linspace(0, 2 * math.pi, 180, endpoint=False):
        d = Vector((math.sin(a), -math.cos(a), 0)); far = 0
        for dz in (-.03, 0, .03):
            h_ = tree.ray_cast(Vector((XC, yc, z + dz)), d, .9)[0]
            if h_: far = max(far, (h_ - Vector((XC, yc, z + dz))).length)
        if far: P.append((XC + math.sin(a) * (far + lift), yc - math.cos(a) * (far + lift)))
    P = sorted(set(P)); H_ = []
    for seq in (P, P[::-1]):                          # its hull: a tight strap bridges every hollow
        part = []
        for p in seq:
            while len(part) > 1 and (part[-1][0] - part[-2][0]) * (p[1] - part[-2][1]) - (part[-1][1] - part[-2][1]) * (p[0] - part[-2][0]) <= 0: part.pop()
            part.append(p)
        H_ += part[:-1]
    q = np.array(H_ + H_[:1]); L_ = np.append(0, np.cumsum(np.linalg.norm(np.diff(q, axis=0), axis=1)))
    e = np.linspace(0, L_[-1], 220, endpoint=False)
    q = np.stack([np.interp(e, L_, q[:, 0]), np.interp(e, L_, q[:, 1])], 1)
    k = np.array([keep(y) for y in q[:, 1]]); first = next(i for i in range(len(q)) if k[i] and not k[i - 1])
    q = np.roll(q, -first, 0)[:k.sum()]
    return q if q[0, 0] < q[-1, 0] else q[::-1]        # from the -x side to the +x side
def lay(m, q, zf, w, t, over_=None):
    """Lays the outline q as a strap standing on its edge, at height zf(share of the way from an end to the middle), and a
    narrower one stitched on over it."""
    n = len(q); d = np.gradient(q, axis=0); pts, ups = [], []
    for i in range(0, n, 3):
        o = np.array([d[i, 1], -d[i, 0], 0.0]); o /= np.linalg.norm(o)
        if o[:2] @ (q[i] - np.array([XC, q[:, 1].mean() + (.5 if q[n // 2, 1] < q[0, 1] else -.5)])) < 0: o = -o
        pts.append(np.array([q[i, 0], q[i, 1], zf(1 - abs(2 * i / (n - 1) - 1))])); ups.append(o)
    belt(m, pts, ups, w, t)
    if over_: belt(m, [p + u * (t * .5 + .002) for p, u in zip(pts, ups)], ups, over_, .005)
    return pts, ups
TUG = -.22                                              # where the shafts hang, just behind the withers
X1 = np.array([1.0, 0, 0])
col = Mesh("Collar")
chest = band(1.08, -.42, .020, lambda y: y < -.24, posed)
cp, cu = lay(col, chest, lambda t: 1.03 + .05 * sm(t * 1.6), .066, .011, .032)
for sg in (-1, 1):
    e, eu = (cp[0], cu[0]) if sg < 0 else (cp[-1], cu[-1])                                                     # the trace back from the collar
    to = np.array([XC + sg * .40, -.10, 1.00]); a = e + eu * .009 + (e - to) / np.linalg.norm(e - to) * .07
    belt(col, [a, e + eu * .009, e * .5 + to * .5 + eu * .003, to], [eu, eu, X1 * sg, X1 * sg], .034, .008, free=True)
    buckle(col, e + eu * .014 + (to - e) * .12, eu, to - e, .034)
colW = []
for p in col.v:
    fi = posed.find_nearest(Vector(p))[2]; acc = {}
    for vi in CT[fi]:
        for n, g in VW[vi]:
            if "Spine" in n or "Clavicle" in n: acc[n] = acc.get(n, 0) + g
    colW.append(acc)
P_ = np.array(col.v); colW2 = []
for i, p in enumerate(P_):                              # evened out along the strap, so it stays a strap
    acc = {}
    for j in np.where(np.sum((P_ - p) ** 2, 1) < .12 ** 2)[0]:
        for n, g in colW[j].items(): acc[n] = acc.get(n, 0) + g
    top = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in top)
    colW2.append([(n, g / tot) for n, g in top])
col.v = [(np.linalg.inv(bent(w)) @ np.append(p, 1))[:3] for p, w in zip(col.v, colW2)]
CV = np.array(col.v)
seat_ = band(1.02, .42, .018, lambda y: y > .06)
bp, bu = lay(har, seat_, lambda t: 1.03 + .02 * sm(t * 1.5), .058, .010, .030)
BV = np.array(bp)
def over(y, w, t, ends, h=.007):
    """A strap over the back at y, down both sides to where it meets the strap whose points are ends."""
    ss = {}
    for sg in (-1, 1): ss[sg] = min(np.arange(.25, .94, .01), key=lambda s: np.min(np.sum((ends - on(y, sg * s, 0)[0]) ** 2, 1)))
    S_ = np.linspace(-ss[-1], ss[1], max(12, int((ss[-1] + ss[1]) / .035)))
    q = [on(y, s if abs(s) > .012 else .012, h) for s in S_]
    P = np.array([skinned(p, h)[0] for p, _ in q])
    for _ in range(6): P[1:-1] = (P[:-2] + 2 * P[1:-1] + P[2:]) / 4; P = np.array([skinned(p, h)[0] for p in P])
    N_ = np.array([n for _, n in q]); belt(har, P, N_, w, t)
    for k in (3, len(P) - 4): buckle(har, P[k] + N_[k] * t * .5, N_[k], (P[k] - P[k - 1]) * (1 if k == 3 else -1), w)
over(-.40, .028, .007, CV)                              # neck strap holding up the breast collar
over(.40, .024, .006, BV); over(.56, .024, .006, BV)    # hip straps holding up the breeching
# The back band, the pad under it, and the girth.
ss = {sg: next((s for s in np.arange(.05, .94, .01) if on(TUG, sg * s, 0)[0][2] < 1.00), .9) for sg in (-1, 1)}
q = [on(TUG, s if abs(s) > .012 else .012, .030 - .022 * sm((abs(s) - .24) / .07)) for s in np.linspace(-ss[-1], ss[1], 34)]
belt(har, [p for p, _ in q], [n for _, n in q], .052, .008, tip=False)
pq = [on(TUG, s, .0135) for s in np.concatenate([-np.linspace(.28, .03, 9), np.linspace(.03, .28, 9)])]
har.tube(HB, [p for p, _ in pq], [n for _, n in pq], lambda t: [(x * (.105 - .025 * abs(2 * t - 1) ** 3), y * .026) for x, y in ((-.5, -.5), (-.5, .05), (-.42, .36), (-.28, .5), (.28, .5), (.42, .36), (.5, .05), (.5, -.5))])
gb = [snug_(th, .014) + np.array([0, TUG - gy, 0]) for th in np.linspace(math.radians(96), math.radians(264), 24)]
belt(har, gb, [np.array([math.sin(th), 0, math.cos(th)]) for th in np.linspace(math.radians(96), math.radians(264), 24)], .058, .010, tip=False)
# The back strap lies along the spine from the pad to the tail, and parts round the dock under it (the crupper).
tail_ = max(p[1] for p in CO[np.abs(CO[:, 0] - XC) < .03][np.newaxis][0] if p[2] > 1.2)
def spine_(y):
    h_ = tree.ray_cast(Vector((XC, y, 2.2)), Vector((0, 0, -1)))[0]; return np.array([XC, y, h_[2]])
sp = np.array([spine_(y) for y in np.arange(TUG + .05, tail_ - .05, .035)])
for _ in range(1): sp[1:-1] = (sp[:-2] + 2 * sp[1:-1] + sp[2:]) / 4
sn = [skinned(p, 0)[1] for p in sp]; sn = [np.array([0, n[1], n[2]]) for n in sn]
sp = np.array([p + n * .0035 for p, n in zip(sp, sn)])
belt(har, sp, sn, .028, .006); buckle(har, sp[4] + sn[4] * .003, sn[4], sp[5] - sp[4], .028)
def hoop(c, axis, r, w):
    axis = np.asarray(axis, float); axis /= np.linalg.norm(axis); a = np.cross(axis, [0, 0, 1.0]) if abs(axis[2]) < .9 else np.array([1.0, 0, 0]); a /= np.linalg.norm(a); b = np.cross(axis, a)
    har.tube(HI, [c + r * (a * math.cos(t) + b * math.sin(t)) for t in np.linspace(0, 2 * math.pi, 18, endpoint=False)], [axis] * 18, circ(w), closed=True)
for sg in (-1, 1):
    c, n = on(TUG, sg * .085, .066); hoop(c, (0, 1, 0), .022, .0038)                                            # terrets: the reins run through
    f_, n = on(TUG, sg * .085, .032); har.tube(HI, [f_, (f_ + c) / 2, c - (c - f_) / np.linalg.norm(c - f_) * .020], [np.array([0, 1.0, 0])] * 3, circ(.0055, 7))
    c = np.array([XC + sg * .425, TUG, 1.02])                                                                     # tug loops, leather: the shafts run through
    th = np.linspace(0, 2 * math.pi, 18, endpoint=False); rd = np.stack([np.sin(th), 0 * th, np.cos(th)], 1)
    belt(har, c + rd * .043, rd, .036, .008, free=True, closed=True)
    a, n = on(TUG, sg * .33, .016); g, gn = on(TUG, sg * .24, .036); top_ = c + np.array([0, 0, .047])
    belt(har, [g, a, a * .5 + top_ * .5, top_], [gn, n, X1 * sg + [0, 0, .25], X1 * sg + [0, 0, .25]], .034, .007, free=True)
    buckle(har, a * .72 + top_ * .28 + n * .005, X1 * sg + np.array([0, 0, .3]), a - top_, .034)
    e, eu = (bp[0], bu[0]) if sg < 0 else (bp[-1], bu[-1])                                                     # breeching strap forward to the shaft
    hoop(e + eu * .010, eu, .021, .0035); f_ = np.array([XC + sg * .418, .0, 1.02])
    belt(har, [e + eu * .010, e * .5 + f_ * .5 + eu * .004, f_], [eu, X1 * sg, X1 * sg], .026, .006, free=True)
print("RESULT harness: collar", np.round(chest[0], 2), "front", round(chest[:, 1].min(), 2), "breeching rear", round(seat_[:, 1].max(), 2), "widest", round(np.abs(np.array(har.v)[:, 0] - XC).max(), 3))

# ------------------------------------------------------------------ weights and output
def weights(p, only):
    loc, n, face_i, _ = tree.find_nearest(Vector(p))
    acc = {}
    for vi in CT[face_i]:
        w = 1 / (np.linalg.norm(CO[vi] - np.array(loc)) + .01)
        for nme, g in VW[vi]:
            if only and not any(k in nme for k in only): continue
            acc[nme] = acc.get(nme, 0) + w * g
    if not acc: return None
    top = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in top)
    return [(a, b / tot) for a, b in top]


def skin(m, only=None, passes=0):
    W = [weights(p, only) for p in m.v]
    good = [i for i, w in enumerate(W) if w]
    for i, w in enumerate(W):
        if not w: W[i] = W[min(good, key=lambda j: np.sum((m.v[j] - m.v[i]) ** 2))]
    if passes:                                     # stiff leather: even the weights out over neighbors
        P = np.array(m.v)
        for _ in range(passes):
            N = []
            for p in P:
                acc = {}
                for j in np.where(np.sum((P - p) ** 2, 1) < .07 ** 2)[0]:
                    for a, b in W[j]: acc[a] = acc.get(a, 0) + b
                top = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in top)
                N.append([(a, b / tot) for a, b in top])
            W = N
    return W


def stiff(m):
    """The saddle bends as the model's own Western saddle does: its weights along the back, the same across."""
    wn = {g.index: g.name for g in west.vertex_groups}
    top = np.where(WO[:, 2] > 1.3)[0]
    ys = np.arange(-.6, .5, .01); tab = []
    for y in ys:
        acc = {}
        for i in top:
            d = (WO[i, 1] - y) / .05
            if abs(d) > 3: continue
            for g in west.data.vertices[i].groups: acc[wn[g.group]] = acc.get(wn[g.group], 0) + g.weight * math.exp(-d * d)
        tab.append(acc)
    first, last = next(a for a in tab if a), next(a for a in reversed(tab) if a)
    W = []
    for p in m.v:
        acc = tab[int(np.clip(round((p[1] + .6) / .01), 0, len(tab) - 1))] or (first if p[1] < 0 else last)
        t = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in t)
        W.append([(a, b / tot) for a, b in t])
    return W


BODY = ("Spine", "Pelvis", "Stomach")
THIGH = .85
sadW = stiff(sad)
# The girth's ends move with the flaps over them, so they never show through; the belly part moves with the belly (B1316).
def girth_skin():
    top, bot = max(p[2] for p in gir.v), min(p[2] for p in gir.v)
    W = []
    for p, a, b in zip(gir.v, stiff(gir), skin(gir, None, 2)):
        k = sm((top - .10 - p[2]) / (top - bot - .15)); acc = {}
        for n, w in a: acc[n] = acc.get(n, 0) + w * (1 - k)
        for n, w in b: acc[n] = acc.get(n, 0) + w * k
        t = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in t)
        W.append([(n, w / tot) for n, w in t])
    return W


padW = skin(pad, BODY, 3) + girth_skin()
for k, t in gir.t.items(): pad.tri(k, *[x + len(pad.v) for x in t])
pad.v += gir.v; pad.uv += gir.uv
harW = skin(har, BODY, 1)
for i, p in enumerate(har.v):
    if p[1] > -.24: continue
    d = np.sqrt(np.sum((CV - p) ** 2, 1)); j = int(d.argmin()); k = 1 - sm(d[j] / .16)       # the neck strap's ends move with the collar
    acc = {n: w * (1 - k) for n, w in harW[i]}
    for n, w in colW2[j]: acc[n] = acc.get(n, 0) + w * k
    t = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in t); harW[i] = [(n, w / tot) for n, w in t]
# The breeching goes part of the way with each thigh, or the leg that is back comes through it.
legW = skin(har, BODY + ("Thing",), 0); H_ = np.array(har.v); near_ = [i for i in range(len(H_)) if np.min(np.sum((BV - H_[i]) ** 2, 1)) < .05 ** 2 and H_[i, 1] > .2]; HN = H_[near_]
for i in near_:
    acc = {}; d2 = np.sum((HN - H_[i]) ** 2, 1); k = THIGH * sm((H_[i, 1] - .2) / .2)
    for j in np.where(d2 < .13 ** 2)[0]:
        g = math.exp(-d2[j] / .07 ** 2)
        for n, w in legW[near_[j]]: acc[n] = acc.get(n, 0) + w * g
    tot = sum(acc.values()); acc = {n: w / tot * k for n, w in acc.items()}
    for n, w in harW[i]: acc[n] = acc.get(n, 0) + w * (1 - k)
    t = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in t); harW[i] = [(n, w / tot) for n, w in t]
near_ = set(near_)                                       # and the hip straps lean with it from halfway down
for i, p in enumerate(har.v):
    if i in near_ or not .25 < p[1] < .72 or abs(p[0] - XC) < .12: continue
    d = np.sum((H_[list(near_)] - p) ** 2, 1); j = list(near_)[int(d.argmin())]; k = 1 - sm(math.sqrt(d.min()) / .36)
    acc = {n: w * (1 - k) for n, w in harW[i]}
    for n, w in harW[j]: acc[n] = acc.get(n, 0) + w * k
    t = sorted(acc.items(), key=lambda x: -x[1])[:4]; tot = sum(x[1] for x in t); harW[i] = [(n, w / tot) for n, w in t]
harW += colW2
for k, t in col.t.items(): har.tri(k, *[x + len(har.v) for x in t])
har.v += col.v; har.uv += col.uv
sets = [(sad, sadW), (pad, padW), (blk, skin(blk, BODY, 1)), (bands, skin(bands, ("Head",))), (halter, skin(halter, ("Head",), 1)), (boots, skin(boots)), (har, harW)]
bn = {g.index: g.name for g in brid.vertex_groups}
bw = {}
for (vi, u), i in seen.items():
    gs = sorted([(bn[g.group], g.weight) for g in brid.data.vertices[vi].groups if g.weight > 1e-3], key=lambda x: -x[1])[:4]
    tot = sum(g[1] for g in gs) or 1; bw[i] = [(a, b / tot) for a, b in gs]
sets.append((eng, [bw[i] for i in range(len(eng.v))]))
near = lambda V_, y: V_[(np.abs(V_[:, 0] - XC) < .05) & (np.abs(V_[:, 1] - y) < .04)][:, 2].max()
print("RESULT seat height western", round(near(WO, -.10), 3), "english", round(near(np.array(sad.v), -.13), 3), "| tread western", round(WO[:, 2].min(), 3), "english", round(np.array(sad.v)[np.abs(np.array(sad.v)[:, 0] - XC) > .2][:, 2].min(), 3))
bones = sorted({a for _, W in sets for w in W for a, _ in w})
bi = {b: i for i, b in enumerate(bones)}
lo_, hi_ = CO.min(0), CO.max(0)
data = {"note": "Built by Tools/blender/build_tack.py (B1596). Blender axes, meters: x side, y back, z up.",
        "min": [round(float(x), 5) for x in lo_], "max": [round(float(x), 5) for x in hi_],
        "sample": [round(float(x), 4) for p in CO[::97] for x in p], "bones": bones, "meshes": []}
# The quilt repeats every 1/16 m; the blanket's stripes run once over its length, its pattern four times to the meter.
UVS = {"Pad": ((16, 0), (16, 0)), "Blanket": ((1 / .91, .565 / .91), (4, 0))}
for m, W in sets:
    (kx, ox), (ky, oy) = UVS.get(m.name, ((1, 0), (1, 0)))
    data["meshes"].append({"name": m.name, "v": [round(float(x), 4) for p in m.v for x in p], "uv": [round(float(x), 4) for u in m.uv for x in (u[0] * kx + ox, u[1] * ky + oy)],
        "b": [bi[w[k][0]] if k < len(w) else 0 for w in W for k in range(4)], "w": [round(w[k][1], 3) if k < len(w) else 0 for w in W for k in range(4)],
        "subs": [{"mat": k, "t": [int(x) for x in t]} for k, t in m.t.items()]})
    print("RESULT", m.name, len(m.v), "points", {k: len(t) // 3 for k, t in m.t.items()})
json.dump(data, open(OUT, "w"), separators=(",", ":"))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bridle_steel
bridle_steel.main(OUT, os.path.join(ART, "Textures", "horse_tack_diff.jpg"))
print("RESULT wrote", OUT, os.path.getsize(OUT) // 1024, "KB")

# ------------------------------------------------------------------ textures (tileable): 1 repeat = QUILT m, BLANKET m
TEX = os.path.join(ART, "Textures")
rng = np.random.default_rng(5)
N = 256
yy, xx = np.mgrid[0:N, 0:N] / N
a, b = np.abs(((xx + yy) * 2) % 1 - .5) * 2, np.abs(((xx - yy) * 2) % 1 - .5) * 2      # 0..1, 1 on a stitch line
hgt = np.sqrt(np.clip(1 - a ** 6, 0, 1)) * np.sqrt(np.clip(1 - b ** 6, 0, 1))
noise = rng.normal(0, 1, (N, N)); noise = (noise + np.roll(noise, 1, 0) + np.roll(noise, 1, 1)) / 3
q = 226 * (.70 + .30 * hgt) + noise * 5
Image.fromarray(np.clip(np.dstack([q, q, q]), 0, 255).astype(np.uint8)).save(os.path.join(TEX, "tack_quilt_diff.png"))


def normal(h, k, path):
    dx, dy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * k, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * k
    n = np.dstack([-dx, dy, np.ones_like(h)]); n /= np.linalg.norm(n, axis=2, keepdims=True)
    Image.fromarray(((n * .5 + .5) * 255).astype(np.uint8)).save(path)


# Saddle leather: the grain of br_leather in a true oak-bark brown (it is an orange picture), darkened and lightened in soft
# patches by handling, with fine scuffs. The seam strip is the same brown with a pressed groove and waxed thread.
def soft(n, cells, seed):
    g = np.random.default_rng(seed).normal(0, 1, (cells, cells)); k = np.arange(n) * cells / n; i = k.astype(int); f = k - i; f = f * f * (3 - 2 * f)
    g1 = g[:, i % cells] * (1 - f) + g[:, (i + 1) % cells] * f
    return g1[i % cells] * (1 - f)[:, None] + g1[(i + 1) % cells] * f[:, None]
g_ = np.asarray(Image.open(os.path.join(TEX, "br_leather_diff.jpg")).convert("L").resize((1024, 1024), Image.LANCZOS), float); g_ = g_ / g_.mean()
BROWN = np.array([92, 60, 39.0])
tone = (1 + (g_ - 1) * 1.15) * (1 + .055 * soft(1024, 4, 1) + .05 * soft(1024, 9, 2) + .03 * soft(1024, 23, 3))
from PIL import ImageDraw
sc_ = Image.new("L", (1024, 1024), 0); dr = ImageDraw.Draw(sc_); r_ = np.random.default_rng(8)
for _ in range(150):
    x, y, a_, l_ = r_.uniform(0, 1024), r_.uniform(0, 1024), r_.uniform(0, 6.28), r_.uniform(8, 60)
    for ox in (-1024, 0, 1024):
        for oy in (-1024, 0, 1024): dr.line([(x + ox, y + oy), (x + ox + math.cos(a_) * l_, y + oy + math.sin(a_) * l_)], fill=int(r_.uniform(20, 75)), width=1)
tone = tone + np.asarray(sc_.filter(ImageFilter.GaussianBlur(.7)), float) / 255 * .6
Image.fromarray(np.clip(BROWN * tone[..., None], 0, 255).astype(np.uint8)).save(os.path.join(TEX, "tack_saddle_diff.jpg"), quality=90)
SW, SH = 256, 64                                        # five stitches in 25 mm, 8.5 mm across
across = (np.arange(SH) + .5) / SH; along = (np.arange(SW) + .5) / SW * 5 % 1
groove = np.exp(-((across - .5) / .13) ** 2)[:, None]
st = np.clip((.36 - np.abs(along - .5)) / .05, 0, 1)[None] * np.clip((.085 - np.abs(across[:, None] - .5 - (along[None] - .5) * .07)) / .03, 0, 1)
hole = np.clip((.10 - np.hypot(np.minimum(along, 1 - along)[None], (across[:, None] - .5) * 1.1)) / .03, 0, 1)
base_ = BROWN * (1 - .38 * groove)[..., None] * np.ones((1, SW, 1)) * (1 - .6 * hole)[..., None]
Image.fromarray(np.clip(base_ * (1 - st[..., None]) + np.array([186, 160, 118.0]) * st[..., None], 0, 255).astype(np.uint8)).save(os.path.join(TEX, "tack_seam_diff.png"))


# Braided rope (B1984), gray for the material to color: u once around, v every 25 mm. Sixteen strands cross over and under.
RN = 128
ry, rx = np.mgrid[0:RN, 0:RN] / RN
def strands(u, v):
    """Height and share of the strand on top of a braid of diamonds, four around and four along."""
    a_, b_ = (u + v) * 4, (u - v) * 4; over_ = (np.floor(a_) + np.floor(b_)) % 2 < 1
    x_ = np.where(over_, a_ % 1, b_ % 1) - .5; l_ = np.where(over_, b_ % 1, a_ % 1) - .5
    return np.sqrt(np.clip(1 - (x_ * 1.9) ** 2, 0, 1)) * (1 - .55 * (2 * l_) ** 2), x_, np.where(over_, a_, b_)
rh, rt, rid = strands(rx, ry)
fib = np.sin((rt * 5 + np.where(rid > 0, 0, .3)) * 2 * math.pi) * .035 + np.random.default_rng(11).normal(0, .02, (RN, RN))
rp = np.clip(.42 + .58 * rh + fib, 0, 1) * 235
Image.fromarray(np.clip(np.dstack([rp] * 3), 0, 255).astype(np.uint8)).save(os.path.join(TEX, "tack_rope_diff.png"))
normal(rh + fib * .8, 3.0, os.path.join(TEX, "tack_rope_nor.png"))
# Black harness leather (B1984): u across the strap, v every 25 mm. A pressed line and five waxed stitches along each edge.
HW, HV = 256, 256
lg = g_[:HV, :HW] if g_.shape[0] >= HV else np.ones((HV, HW))
su, sv = (np.arange(HW) + .5) / HW, (np.arange(HV) + .5) / HV * 5 % 1
hh = np.ones((HV, HW)); hc_ = np.ones((HV, HW, 3)) * np.array([41, 35, 32.0]) * (1 + (lg - 1) * .9)[..., None]
for e_ in (.17, .83):
    ln = np.exp(-((su - e_) / .022) ** 2)[None] * np.ones((HV, 1)); hh -= ln * .5; hc_ *= (1 - .35 * ln)[..., None]
    sti = (np.clip((.36 - np.abs(sv - .5)) / .06, 0, 1)[:, None] * np.clip((.016 - np.abs(su - e_)) / .006, 0, 1)[None]); hh += sti * .45
    hc_ = hc_ * (1 - sti[..., None]) + np.array([150, 132, 102.0]) * sti[..., None]
worn_ = np.clip((np.abs(su - .5) - .44) / .06, 0, 1)[None, :, None]; hc_ = hc_ * (1 + worn_ * .45)
Image.fromarray(np.clip(hc_, 0, 255).astype(np.uint8)).save(os.path.join(TEX, "tack_strap_diff.png"))
normal(hh * 2 + (lg - 1) * 1.2, 1.3, os.path.join(TEX, "tack_strap_nor.png"))


normal(hgt, 2.2, os.path.join(TEX, "tack_quilt_nor.png"))
# Blanket: bands run down the sides; x is along the horse (0.91 m, one repeat), y down the side (0.25 m a repeat).
import subprocess
subprocess.run([sys.executable, os.path.join(os.path.dirname(os.path.abspath(__file__)), "paint_saddle_blanket.py"), TEX], check=True)

# ------------------------------------------------------------------ preview
if PREVIEW:
    sc = bpy.context.scene
    for o in bpy.data.objects:
        if o.type == "ARMATURE": o.data.pose_position = os.environ.get("POSE", "REST")
    def mat(name, col, tex=None, rough=.6, metal=0.0, rep=None):
        m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree; p = nt.nodes["Principled BSDF"]
        p.inputs["Roughness"].default_value = rough; p.inputs["Metallic"].default_value = metal
        if tex:
            n = nt.nodes.new("ShaderNodeTexImage"); n.image = bpy.data.images.load(os.path.abspath(tex))
            mx = nt.nodes.new("ShaderNodeMix"); mx.data_type = "RGBA"; mx.blend_type = "MULTIPLY"; mx.inputs[0].default_value = 1
            nt.links.new(n.outputs[0], mx.inputs[6]); mx.inputs[7].default_value = (*col, 1); nt.links.new(mx.outputs[2], p.inputs[0])
            if rep:
                uv = nt.nodes.new("ShaderNodeUVMap"); mp = nt.nodes.new("ShaderNodeMapping"); mp.inputs["Scale"].default_value = (*rep[:2], 1); mp.inputs["Location"].default_value = (rep[2], 0, 0)
                nt.links.new(uv.outputs[0], mp.inputs[0]); nt.links.new(mp.outputs[0], n.inputs[0])
        else: p.inputs[0].default_value = (*[c ** 2.2 for c in col], 1)
        return m
    X = lambda n: os.path.join(TEX, n)
    M = {"tack_english_leather": mat("el", (1, 1, 1), X("tack_saddle_diff.jpg"), .5), "tack_english_seam": mat("es", (1, 1, 1), X("tack_seam_diff.png"), .55), "tack_english_black": mat("eb", (.12, .1, .095), None, .5), "tack_strap": mat("hs2", (1, 1, 1), X("tack_strap_diff.png"), .6), "tack_halter_red": mat("hr", (.35, .04, .03)), "tack_iron": mat("ir", (.8, .8, .79), None, .25, .9),
         "tack_pad": mat("pd", (1, 1, .98), X("tack_quilt_diff.png"), .9, 0, (16, 16, 0)), "tack_pad_trim": mat("pt", (.12, .14, .22), None, .8),
         "tack_blanket": mat("bl", (1, 1, 1), X("tack_blanket_diff.png"), .95, 0, (1 / .91, 4, .565 / .91)), "tack_boot": mat("bo", (.16, .15, .15), None, .6), "tack_strap": mat("hs2", (1, 1, 1), X("tack_strap_diff.png"), .6), "tack_halter_red": mat("hr", (.55, .07, .06), None, .8), "bridle": mat("br", (.13, .11, .10), None, .5)}
    tn = {"horse_tack": mat("ht", (1.3, 1.02, .80), X("horse_tack_diff.jpg"), .6), "horse_coat": mat("hc", (1, 1, 1), os.path.join(ART, "../../Breeds/Art/Textures/horse_coat_pasofino_chestnut.jpg"), .6),
          "horse_hair": mat("hh", (.2, .13, .1)), "horse_eye": mat("he", (.05, .04, .04), None, .1), "horse_shoe": mat("hs", (.4, .4, .4))}
    for o in bpy.data.objects:
        if o.type == "MESH":
            for s in o.material_slots: s.material = tn.get(s.material.name.split(".")[0], s.material)
            if o.data.materials and o.data.materials[0].name.startswith("hh"): o.hide_render = True
    made = {}
    rig = next(o for o in bpy.data.objects if o.type == "ARMATURE")
    for m, W in sets:
        d = bpy.data.meshes.new(m.name); fs, mi = [], []
        ks = list(m.t)
        for i, kk in enumerate(ks):
            t = m.t[kk]; fs += [t[j:j + 3] for j in range(0, len(t), 3)]; mi += [i] * (len(t) // 3)
        d.from_pydata([tuple(p) for p in m.v], [], fs); u = d.uv_layers.new()
        for l in d.loops: u.data[l.index].uv = m.uv[l.vertex_index]
        for kk in ks: d.materials.append(M[kk])
        for p, i in zip(d.polygons, mi): p.material_index = i; p.use_smooth = True
        o = bpy.data.objects.new(m.name, d); sc.collection.objects.link(o); made[m.name] = o
        for vi, ws in enumerate(W):
            for a, b_ in ws: (o.vertex_groups.get(a) or o.vertex_groups.new(name=a)).add([vi], b_, "REPLACE")
        md = o.modifiers.new("rig", "ARMATURE"); md.object = rig
    w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.62, .72, .80, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .9
    s = bpy.data.objects.new("s", bpy.data.lights.new("s", "SUN")); s.data.energy = 3.2; s.data.angle = .02; s.rotation_euler = (.75, 0, .9); sc.collection.objects.link(s)
    cam = bpy.data.objects.new("c", bpy.data.cameras.new("c")); sc.collection.objects.link(cam); sc.camera = cam
    sc.render.engine = "CYCLES"; sc.cycles.samples = int(os.environ.get("SAMPLES", "16")); sc.render.resolution_x, sc.render.resolution_y = 800, 640; sc.view_settings.view_transform = "Standard"
    ew = ["SaddleEnglish", "Pad", "BridleBands", "BootsEnglish", "BridleEnglish"]
    tiles = []; TILE = PREVIEW + '.tile.png'
    for style in ("english", "western"):
        for n_, o in made.items(): o.hide_render = (n_ in ew) != (style == "english") or n_ == "Halter"
        west.hide_render = brid.hide_render = style == "english"
        for eye, at in (((2.9, -.35, 1.45), (0, -.35, 1.0)), ((1.6, 1.3, 2.05), (0, -.12, 1.35)), ((1.7, -2.6, 1.5), (0, -1.05, 1.25))) if rig.data.pose_position == "POSE" else (((3.0, -.25, 1.45), (0, -.25, 1.0)), ((1.6, 1.3, 2.05), (0, -.12, 1.35)), ((1.5, -2.0, .95), (0, -.95, .55))):
            cam.location = eye; cam.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat("-Z", "Y").to_euler(); sc.render.filepath = TILE; bpy.ops.render.render(write_still=True)
            tiles.append(Image.open(TILE).convert("RGB"))
    for n_, o in made.items(): o.hide_render = n_ != "Halter"
    west.hide_render = brid.hide_render = True; bpy.ops.render.render(write_still=True); Image.open(TILE).convert("RGB").save("/tmp/_halter.jpg")
    for n_, o in made.items(): o.hide_render = n_ not in ("Harness", "BridleBands", "BridleEnglish")
    rig.data.pose_position = "POSE"; sc.frame_set(1)
    for i, (eye, at) in enumerate((((3.0, -.1, 1.5), (0, -.1, 1.05)), ((1.7, -2.4, 1.6), (0, -.5, 1.05)), ((1.9, 2.3, 1.9), (0, .1, 1.1)))):
        cam.location = eye; cam.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat("-Z", "Y").to_euler(); sc.render.filepath = f"/tmp/_harness{i}.png"; bpy.ops.render.render(write_still=True)
    if os.environ.get("KEEP"): bpy.ops.wm.save_as_mainfile(filepath=os.environ["KEEP"])
    sheet_ = Image.new("RGB", (2400, 1280))
    for i, t in enumerate(tiles): sheet_.paste(t, (800 * (i % 3), 640 * (i // 3)))
    sheet_.save(PREVIEW)
