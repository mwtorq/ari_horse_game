"""Jackets for fall and coats for winter on the townsfolk (B1914; user, Dec 29, 2026: "Try to make clothing seasonally accurate").

Every body gets a garment of its own, cut from the body it goes over: the space around the clothed body is filled out like
padded cloth (a signed distance field, blurred so shirt folds and belts disappear), the surface is taken from it, and it is cut at
the wrists, the neck and the hem. It hangs from the body's own bones, with the weights of the clothes under it.
  Pants    long jeans over bare shins, for the bodies in shorts (fall and winter)
  Jacket   hip length, for the bodies in short sleeves or a camisole (fall)
  Coat     mid-thigh, for everybody but the uniforms (winter, outdoors)
Writes Assets/People/Data/season_wear.bytes, read by People/Editor/SeasonClothes.cs, and the cloth textures (make_season_cloth.py).
Usage (from unity/): python3 Tools/people/make_season_wear.py [Model ...]      (needs bpy, numpy, scipy, scikit-image)
"""
import bpy, os, struct, sys
import numpy as np
from mathutils import Vector
from scipy import ndimage as nd
from scipy.spatial import cKDTree, ConvexHull, Delaunay
from skimage import measure

HERE = os.path.dirname(os.path.abspath(__file__))
PEOPLE = os.path.join(HERE, '..', '..', 'Assets', 'People')
MODELS = os.path.join(PEOPLE, 'Art', 'Models')
UNIFORM = {'RB_Police_Male_01', 'RB_Security_Male_01', 'RB_Construction_Male_02'}
SUMMER = {'RB_Female_Adult_01', 'RB_Female_Adult_03', 'RB_Female_Adult_08', 'RB_Female_Adult_13', 'RB_Female_Adult_17',
          'RB_Male_Adult_01', 'RB_Male_Adult_09', 'RB_Male_Adult_11', 'RB_Male_Adult_16', 'RB_Male_Child_02',
          'Townsfolk_Addie', 'Townsfolk_Arianna', 'Townsfolk_Caroline', 'Townsfolk_Danny', 'Townsfolk_Frank', 'Townsfolk_Joe', 'Townsfolk_Ray'}
LONG = {'RB_Female_Adult_03': 0.06}                    # a tunic: its jacket is this much longer
SHORTS = {'RB_Female_Adult_12', 'RB_Male_Adult_01', 'RB_Male_Child_02'}
VOX = 0.012


def bones_of(rb, bip='Bip01'):
    if rb:
        s = lambda k: {'upper': f'{bip} {k} UpperArm', 'fore': f'{bip} {k} Forearm', 'hand': f'{bip} {k} Hand', 'clav': f'{bip} {k} Clavicle',
                       'thigh': f'{bip} {k} Thigh', 'calf': f'{bip} {k} Calf', 'foot': f'{bip} {k} Foot'}
        return s('L'), s('R'), f'{bip} Pelvis', [f'{bip} Spine', f'{bip} Spine1', f'{bip} Spine2'], f'{bip} Neck'
    s = lambda k: {'upper': f'upperarm_{k}', 'fore': f'lowerarm_{k}', 'hand': f'hand_{k}', 'clav': f'clavicle_{k}',
                   'thigh': f'thigh_{k}', 'calf': f'calf_{k}', 'foot': f'foot_{k}'}
    return s('l'), s('r'), 'pelvis', ['spine_01', 'spine_02', 'spine_03'], 'neck_01'


def load(model):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, model + '.fbx'))
    arm = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
    bones = {b.name: np.array(arm.matrix_world @ b.head_local) for b in arm.data.bones}
    parent = {b.name: b.parent.name if b.parent else None for b in arm.data.bones}
    L, R, pelvis, spine, neck = bones_of(model.startswith('RB_'), next((n.split(' ')[0] for n in bones if n.endswith(' Pelvis')), ''))
    keep = [pelvis] + spine + [neck] + [v for s in (L, R) for v in s.values()]
    def home(n):                                       # twist, finger and face bones: the limb they belong to
        while n and n not in keep: n = parent.get(n)
        return n or pelvis
    V, F, W = [], [], []
    for o in bpy.data.objects:
        if o.type != 'MESH': continue
        m = o.data; n0 = sum(len(v) for v in V)
        hairs = [any(k in (x.name.lower() if x else '') for k in ('opacity', 'hair', 'lash', 'brow', 'cornea')) for x in m.materials] or [False]
        co = np.empty(len(m.vertices) * 3); m.vertices.foreach_get('co', co)
        mw = np.array(o.matrix_world); co = co.reshape(-1, 3) @ mw[:3, :3].T + mw[:3, 3]
        gi = [keep.index(home(g.name)) for g in o.vertex_groups]
        w = np.zeros((len(co), len(keep)))
        for i, v in enumerate(m.vertices):
            for g in v.groups: w[i, gi[g.group]] += g.weight
        m.calc_loop_triangles()
        t = np.array([lt.vertices[:] for lt in m.loop_triangles if not hairs[min(lt.material_index, len(hairs) - 1)]], int).reshape(-1, 3)
        V.append(co); F.append(t + n0); W.append(w)
    V, F, W = np.concatenate(V), np.concatenate(F), np.concatenate(W)
    used = np.unique(F); at = -np.ones(len(V), int); at[used] = np.arange(len(used))
    V, F, W = V[used], at[F], W[used]
    W /= np.maximum(W.sum(1, keepdims=True), 1e-9)
    return V, F, W, keep, bones, (L, R, pelvis, spine, neck)


def samples(V, F, W):
    """Points all over the surface, 6 mm apart or closer, each with its weights."""
    P, Q = [V], [W]
    a, b, c = V[F[:, 0]], V[F[:, 1]], V[F[:, 2]]
    n = np.ceil(np.maximum(np.linalg.norm(b - a, axis=1), np.maximum(np.linalg.norm(c - a, axis=1), np.linalg.norm(c - b, axis=1))) / 0.006).astype(int)
    for k in np.unique(np.clip(n, 1, 24)):
        s = np.clip(n, 1, 24) == k
        for i in range(k + 1):
            for j in range(k + 1 - i):
                u, v = i / k, j / k
                P.append(a[s] * (1 - u - v) + b[s] * u + c[s] * v)
                Q.append(W[F[s, 0]] * (1 - u - v) + W[F[s, 1]] * u + W[F[s, 2]] * v)
    return np.concatenate(P), np.concatenate(Q)


def clip(V, F, g, extra):
    """Keeps the part of the surface where g > 0, cut straight through the triangles. extra: per-vertex rows cut along."""
    keep = g > 0
    out, V, extra = [], list(V), list(extra)
    cut = {}
    def mid(i, j):
        k = (min(i, j), max(i, j))
        if k not in cut:
            t = g[i] / (g[i] - g[j]); cut[k] = len(V)
            V.append(V[i] * (1 - t) + V[j] * t); extra.append(extra[i] * (1 - t) + extra[j] * t)
        return cut[k]
    for f in F:
        k = [keep[i] for i in f]; n = sum(k)
        if n == 3: out.append(list(f))
        elif n == 1:
            i = k.index(True); a, b, c = f[i], f[(i + 1) % 3], f[(i + 2) % 3]
            out.append([a, mid(a, b), mid(a, c)])
        elif n == 2:
            i = k.index(False); a, b, c = f[i], f[(i + 1) % 3], f[(i + 2) % 3]
            p, q = mid(a, b), mid(a, c)
            out += [[p, b, c], [p, c, q]]
    V, extra, F = np.array(V), np.array(extra), np.array(out, int)
    u = np.unique(F); at = -np.ones(len(V), int); at[u] = np.arange(len(u))
    return V[u], at[F], extra[u]


def biggest(V, F, n=1):
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    e = np.concatenate([F[:, [0, 1]], F[:, [1, 2]]])
    _, c = connected_components(coo_matrix((np.ones(len(e)), (e[:, 0], e[:, 1])), (len(V), len(V))), False)
    top = np.argsort(-np.bincount(c))[:n]
    F = F[np.isin(c[F[:, 0]], top)]
    u = np.unique(F); at = -np.ones(len(V), int); at[u] = np.arange(len(u))
    return V[u], at[F]


def garment(model, kind, body):
    V, F, W, keep, B, (L, R, pelvis, spine, neck) = body
    tall = B[neck][2] / 1.45                            # a child's coat is a smaller coat
    ix = {n: i for i, n in enumerate(keep)}
    P, Q = body_samples(body)
    arm = Q[:, [ix[s[k]] for s in (L, R) for k in ('upper', 'fore', 'hand')]].sum(1)
    hipz, crotch, kneez = B[pelvis][2], B[L['thigh']][2] - 0.09 * tall, B[L['calf']][2]
    thick = {'jacket': 0.013, 'coat': 0.022, 'pants': 0.009}[kind] * max(0.75, tall) * (1 if model.startswith('RB_') else 0.6)
    hem = {'jacket': hipz - 0.075 * tall, 'coat': hipz * 0.45 + kneez * 0.55, 'pants': B[L['foot']][2] - 0.035 * tall}[kind]
    if kind == 'jacket': hem -= LONG.get(model, 0)
    lo, hi = P.min(0) - 0.09, P.max(0) + 0.06
    lo[2] = max(lo[2], hem - 0.08); hi[2] = min(hi[2], B[neck][2] + 0.22)
    n = np.ceil((hi - lo) / VOX).astype(int)
    grid = np.stack(np.meshgrid(*[lo[i] + VOX * np.arange(n[i]) for i in range(3)], indexing='ij'), -1)
    d = cKDTree(P).query(grid.reshape(-1, 3), distance_upper_bound=0.1)[0].reshape(n); d = np.minimum(d, 0.1)
    wall = d < VOX * 0.9
    out = np.zeros(n, bool); seed = np.zeros(n, bool); seed[0] = seed[-1] = True; seed[:, 0] = seed[:, -1] = True
    lab, _ = nd.label(~wall); ids = np.unique(lab[seed & ~wall]); out = np.isin(lab, ids[ids > 0])
    for k in range(n[2]): out[:, :, k] &= ~nd.binary_fill_holes(wall[:, :, k])          # the air inside shorts and skirts is inside
    s = np.where(out, d, -d)
    if kind != 'pants':
        # Cloth hangs: below the chest it spans the hollows, and below the hips it is one tube around both legs.
        torso = P[(arm < 0.2)]
        chest = B[spine[2]][2] + 0.02 * tall
        for k in range(n[2]):
            z = lo[2] + VOX * k
            if z > chest: continue
            pts = torso[np.abs(torso[:, 2] - z) < VOX][:, :2]
            if len(pts) < 8: continue
            h = pts[ConvexHull(pts).vertices]; c = h.mean(0)
            flare = 1 + 0.09 * np.clip((hipz - z) / 0.35, 0, 1) if kind == 'coat' else 1.0
            h = c + (h - c) * flare
            a, b = h, np.roll(h, -1, 0); e = b - a; ln = np.maximum(np.linalg.norm(e, axis=1), 1e-9)
            nx = np.stack([e[:, 1], -e[:, 0]], 1) / ln[:, None]                 # outward (hull runs counterclockwise)
            q = grid[:, :, k, :2].reshape(-1, 2)
            sd = ((q[:, None] - a[None]) * nx[None]).sum(2).max(1).reshape(n[0], n[1])
            s[:, :, k] = np.minimum(s[:, :, k], sd + 0.004)
    s = nd.gaussian_filter(s, 1.7 if kind == 'coat' else 1.3 if kind == 'jacket' else 1.0)
    S, T, _, _ = measure.marching_cubes(s, thick, spacing=(VOX,) * 3)
    N = normals(S, T)                                   # outward: the field rises that way
    at = lambda q: nd.map_coordinates(s, (q / VOX).T, order=1, mode='nearest')
    if (at(S + N * VOX) - at(S - N * VOX)).mean() < 0: T = T[:, ::-1]
    S = S + lo
    if kind == 'pants':
        # Straight legs: from the knees down never narrower than between the shorts and the ankles.
        for side in (L, R):
            a, b = B[side['calf']], B[side['foot']]; mine = np.sign(S[:, 0]) == np.sign(a[0]); ax = lambda z: a + (b - a) * np.clip((a[2] - z) / (a[2] - b[2]), -1, 1.2)[:, None]
            c = ax(S[:, 2]); o = S[:, :2] - c[:, :2]; rad = np.linalg.norm(o, axis=1); k = np.clip((a[2] + 0.12 * tall - S[:, 2]) / (0.12 * tall), 0, 1)
            at = mine & (np.abs(S[:, 2] - a[2] - 0.09 * tall) < 0.03); r0 = np.median(rad[at]) if at.any() else 0.09 * tall
            want = np.interp(S[:, 2], [b[2], a[2] + 0.06 * tall], [0.074 * tall, r0 * 0.97])
            f = np.where(mine, 1 + (np.clip(want / np.maximum(rad, 1e-3), 0.94, 9) - 1) * k, 1)
            f = np.where(mine & (S[:, 2] < b[2] + 0.07 * tall), want / np.maximum(rad, 1e-3), f)        # the cuff is round, whatever the shoe does
            S = np.concatenate([c[:, :2] + o * f[:, None], S[:, 2:]], 1) if mine.all() else np.where(mine[:, None], np.concatenate([c[:, :2] + o * f[:, None], S[:, 2:]], 1), S)
    S, T, _ = clip(S, T, near_cut(S, kind, B, L, R, neck, hem - 0.05, tall, P, Q, ix, 0.05), np.zeros((len(S), 1)))
    S, T = biggest(S, T, 1 if kind != 'pants' else 2)
    S, T = simplify(S, T, {'jacket': 1900, 'coat': 2200, 'pants': 1000}[kind])
    S, T, _ = clip(S, T, near_cut(S, kind, B, L, R, neck, hem, tall, P, Q, ix, 0.0), np.zeros((len(S), 1)))
    S, T = biggest(S, T, 1 if kind != 'pants' else 2)
    # Nothing of the body may lie outside: push back out to a hand's breadth of cloth.
    tree = cKDTree(P)
    for _ in range(3):
        N = normals(S, T)
        dd, nn = tree.query(S); off = ((S - P[nn]) * N).sum(1)
        S = S + N * np.clip(thick * 0.75 - off, 0, 0.012)[:, None] * (dd < 0.03)[:, None]
    n0 = len(S); base = None
    if kind != 'pants':
        S, T, base = collar(S, T, tall, 0.05 if kind == 'coat' else 0.042, B[neck][2] + 0.085 * tall); n1 = len(S)
        S, T = rim(S, T, 0.011 if kind == 'coat' else 0.007)
    dist, near = tree.query(S, k=8)
    w = 1 / (dist + 0.004) ** 2
    X = (Q[near] * w[..., None]).sum(1); X /= X.sum(1, keepdims=True)
    if base is not None:
        # The collar goes with the shoulders it is sewn to, not with the head that turns inside it.
        new = np.arange(n0, len(S)); d1, _ = cKDTree(S[n0:n1]).query(S[new]); new = new[d1 < 0.02]
        src = base[cKDTree(S[base]).query(S[new])[1]]
        def stick(X): X[new] = X[src]; return X
        X = stick(X)
    # Skirts of a coat go with both legs, more with the nearer one; hands and feet move nothing.
    for a, b in ((L['hand'], L['fore']), (R['hand'], R['fore']), (L['foot'], L['calf']), (R['foot'], R['calf'])):
        X[:, ix[b]] += X[:, ix[a]]; X[:, ix[a]] = 0
    if kind != 'pants':
        for a, b in ((L['calf'], L['thigh']), (R['calf'], R['thigh'])): X[:, ix[b]] += X[:, ix[a]]; X[:, ix[a]] = 0
        l, r = ix[L['thigh']], ix[R['thigh']]
        legs = X[:, l] + X[:, r]
        side = np.clip(0.5 + (S[:, 0] * np.sign(B[L['thigh']][0])) / (0.26 * tall), 0, 1); side = side * side * (3 - 2 * side)
        hang = np.clip((hipz - S[:, 2]) / (0.3 * tall), 0, 1) * 0.35                         # the hem follows the hips a little too
        X[:, l], X[:, r] = legs * side * (1 - hang), legs * (1 - side) * (1 - hang)
        X[:, ix[pelvis]] += legs * hang
    X = smooth(S, T, X, 6)
    if base is not None: X = stick(X)
    return S, T, X, uvs(S, T, X, kind, B, ix, (L, R, pelvis, spine, neck), hem, tall), normals(S, T)


def near_cut(S, kind, B, L, R, neck, hem, tall, P, Q, ix, more):
    """Above 0 on the garment's own part of the surface: below the collar, above the hem, up to the wrists. more: this much further."""
    dist, near = cKDTree(P).query(S, k=6)
    w = 1 / (dist + 0.004) ** 2
    X = (Q[near] * w[..., None]).sum(1); X /= X.sum(1, keepdims=True)
    arm = X[:, [ix[s_[k]] for s_ in (L, R) for k in ('upper', 'fore', 'hand')]].sum(1)
    if kind == 'pants':
        return np.minimum(np.where(arm < 0.4, B[ [n for n in ix if n.lower().endswith('pelvis')][0] ][2] - 0.05 * tall + more - S[:, 2], -0.05), S[:, 2] - hem)
    g = B[neck][2] + 0.03 * tall + more + 0.45 * (S[:, 1] - B[neck][1]) - S[:, 2]              # the collar, lower in front
    on = np.zeros(len(S), bool)
    for side in (L, R):
        h, f = B[side['hand']], B[side['fore']]; ln = np.linalg.norm(h - f); a = (h - f) / ln
        t = (S - f) @ a; off = np.linalg.norm(S - f - t[:, None] * a, axis=1)
        mine = (np.sign(S[:, 0]) == np.sign(h[0])) & (t > ln * 0.3) & (off < 0.13 * tall) & (arm > 0.5)
        g = np.where(mine, np.minimum(g, ln + 0.006 + more - t), g); on |= mine
    return np.where(on, g, np.minimum(g, S[:, 2] - hem))


_cache = {}
def body_samples(body):
    k = id(body)
    if k not in _cache: _cache.clear(); _cache[k] = samples(*body[:3])
    return _cache[k]


def normals(S, T):
    n = np.cross(S[T[:, 1]] - S[T[:, 0]], S[T[:, 2]] - S[T[:, 0]]); N = np.zeros_like(S)
    for k in range(3): np.add.at(N, T[:, k], n)
    return N / np.maximum(np.linalg.norm(N, axis=1, keepdims=True), 1e-12)


def simplify(S, T, faces):
    m = bpy.data.meshes.new('g'); m.from_pydata(S.tolist(), [], T.tolist()); m.update()
    o = bpy.data.objects.new('g', m); bpy.context.scene.collection.objects.link(o)
    sm = o.modifiers.new('s', 'SMOOTH'); sm.factor = 0.4; sm.iterations = 2
    de = o.modifiers.new('d', 'DECIMATE'); de.ratio = min(1, faces / len(T)); de.use_collapse_triangulate = True
    e = o.evaluated_get(bpy.context.evaluated_depsgraph_get()).to_mesh()
    e.calc_loop_triangles()
    S = np.array([v.co[:] for v in e.vertices]); T = np.array([t.vertices[:] for t in e.loop_triangles])
    return S, T


def edges_open(T):
    e = np.concatenate([T[:, [0, 1]], T[:, [1, 2]], T[:, [2, 0]]])
    s = {(a, b) for a, b in e.tolist()}
    return [(a, b) for a, b in s if (b, a) not in s]


def rim(S, T, deep):
    """Turns the cloth in at the neck, cuffs and hem, so it has an edge and nobody looks up a paper-thin sleeve."""
    N = normals(S, T); oe = edges_open(T)
    ring = sorted({i for e in oe for i in e}); at = {v: k for k, v in enumerate(ring)}
    r = np.array(ring); n0 = len(S)
    inn = np.zeros((len(ring), 3)); isr = np.zeros(len(S), bool); isr[r] = True      # the way back into the garment, along the cloth
    along = np.zeros((len(ring), 3))
    for a, b in oe: along[at[a]] += S[b] - S[a]; along[at[b]] += S[b] - S[a]
    along /= np.maximum(np.linalg.norm(along, axis=1, keepdims=True), 1e-9)
    for t in T:
        if not isr[t].any(): continue
        c = S[t].mean(0)
        for v in t:
            if isr[v]: inn[at[v]] += c - S[v]
    inn -= (inn * along).sum(1, keepdims=True) * along; inn -= (inn * N[r]).sum(1, keepdims=True) * N[r]
    inn /= np.maximum(np.linalg.norm(inn, axis=1, keepdims=True), 1e-9)
    M = N[r].copy(); hop = [(at[a], at[b]) for a, b in oe]; ha, hb = np.array(hop).T
    for _ in range(4):                                     # even along the edge
        for Z in (M, inn):
            Q = Z * 1.0; np.add.at(Q, ha, Z[hb]); np.add.at(Q, hb, Z[ha]); Z[:] = Q / np.maximum(np.linalg.norm(Q, axis=1, keepdims=True), 1e-9)
    N = N.copy(); N[r] = M
    a1 = S[r] - N[r] * deep * 0.9 + inn * 0.003
    a2 = S[r] - N[r] * deep * 1.15 + inn * 0.03
    S2 = np.concatenate([S, a1, a2]); m = len(ring); q = []
    for a, b in oe:
        i, j = at[a], at[b]
        q += [[b, a, n0 + i], [b, n0 + i, n0 + j], [n0 + j, n0 + i, n0 + m + i], [n0 + j, n0 + m + i, n0 + m + j]]
    return S2, np.concatenate([T, np.array(q)])


def collar(S, T, tall, high, top):
    """A stand collar on the neck opening, open and low at the front where the zip or the buttons end. Returns the new points too."""
    oe = edges_open(T); nxt = {a: b for a, b in oe}; seen, loops = set(), []
    for a in list(nxt):
        if a in seen: continue
        loop = [a]; seen.add(a)
        while nxt.get(loop[-1]) not in seen and nxt.get(loop[-1]) is not None: loop.append(nxt[loop[-1]]); seen.add(loop[-1])
        loops.append(loop)
    ring = max(loops, key=lambda l: S[l, 2].mean()); r = np.array(ring); c = S[r].mean(0)
    out = S[r] - c; out[:, 2] = 0; out /= np.maximum(np.linalg.norm(out, axis=1, keepdims=True), 1e-9)
    ang = np.abs(np.arctan2(out[:, 0], -out[:, 1]))                         # 0 at the front
    t = np.clip((ang - 0.12) / 0.55, 0, 1); t = 0.3 + 0.7 * t * t * (3 - 2 * t)
    up = np.array([0, 0, 1.0]); n0 = len(S); m = len(r)
    a1 = S[r] + up * (high * 0.5 * tall * t)[:, None] + out * 0.002
    a2 = S[r] + up * (high * tall * t)[:, None] + out * (0.007 * tall * t)[:, None]
    for _ in range(8): a2 = 0.5 * a2 + 0.25 * (np.roll(a2, 1, 0) + np.roll(a2, -1, 0))      # an even top edge, whatever the cut below
    a2[:, 2] = np.minimum(a2[:, 2], np.maximum(top, S[r, 2] + 0.012))               # never a hood behind a ponytail
    a1 = 0.5 * (S[r] + a2) + out * 0.002
    at = {v: k for k, v in enumerate(ring)}; q = []
    for a, b in oe:
        if a not in at or b not in at: continue
        i, j = at[a], at[b]
        q += [[b, a, n0 + i], [b, n0 + i, n0 + j], [n0 + j, n0 + i, n0 + m + i], [n0 + j, n0 + m + i, n0 + m + j]]
    return np.concatenate([S, a1, a2]), np.concatenate([T, np.array(q)]), r


def smooth(S, T, X, times):
    e = np.concatenate([T[:, [0, 1]], T[:, [1, 2]], T[:, [2, 0]]]); e = np.concatenate([e, e[:, ::-1]])
    from scipy.sparse import coo_matrix
    A = coo_matrix((np.ones(len(e)), (e[:, 0], e[:, 1])), (len(S), len(S))).tocsr(); A.data[:] = 1
    n = np.maximum(np.asarray(A.sum(1)), 1)
    for _ in range(times): X = 0.5 * X + 0.5 * (A @ X) / n
    return X / X.sum(1, keepdims=True)


def uvs(S, T, X, kind, B, ix, names, hem, tall):
    """The body of the garment unrolled over the top 60% of the picture (front in the middle, the seam down the back), a sleeve or
    a leg over the bottom 40% (its seam inside). Per corner, for the seams."""
    L, R, pelvis, spine, neck = names
    arm = X[:, [ix[s[k]] for s in (L, R) for k in ('upper', 'fore')]].sum(1)
    uv = np.zeros((len(T), 3, 2)); top = B[neck][2] + 0.03 * tall
    ay = np.interp(S[:, 2], [B[pelvis][2], B[spine[1]][2], B[neck][2]], [B[pelvis][1], B[spine[1]][1], B[neck][1]])
    ay = ay - 0.02
    tu = np.arctan2(S[:, 0], -(S[:, 1] - ay)) / (2 * np.pi) + 0.5                   # 0.5 is the front, 0 and 1 the back
    # Straight down the front: there the picture goes by the distance from the middle, so a zip stays a straight line.
    k = np.clip((np.abs(tu - 0.5) - 0.07) / 0.1, 0, 1); k = k * k * (3 - 2 * k)
    tu = tu * k + (0.5 + S[:, 0] * 1.15 / tall) * (1 - k)
    tv = 0.4 + 0.6 * np.clip((S[:, 2] - hem) / (top - hem), -0.05, 1.05) * 0.96 + 0.012
    for f, t in enumerate(T):
        if kind == 'pants' or arm[t].mean() > 0.55:
            side = L if np.sign(S[t, 0].mean()) == np.sign(B[L['hand']][0]) else R
            a, b = (B[side['thigh']], B[side['foot']]) if kind == 'pants' else (B[side['upper']], B[side['hand']])
            j = B[side['calf']] if kind == 'pants' else B[side['fore']]
            p = S[t]; d = b - a; k = np.clip(((p - a) @ d) / (d @ d), 0, 1)
            m = ((j - a) @ d) / (d @ d)
            c = np.where((k < m)[:, None], a + (j - a) * (k / m)[:, None], j + (b - j) * ((k - m) / (1 - m))[:, None])
            r = p - c; ax = d / np.linalg.norm(d)
            fr = np.array([0, -1.0, 0]); fr -= ax * (fr @ ax); fr /= np.linalg.norm(fr); si = np.cross(ax, fr) * np.sign(a[0])
            u = np.arctan2(r @ si, r @ fr) / (2 * np.pi) + 0.5; v = 0.39 - 0.38 * k
        else: u, v = tu[t].copy(), tv[t]
        if u.max() - u.min() > 0.5: u[u < 0.5] += 1                                 # across the seam: the picture repeats sideways
        uv[f, :, 0], uv[f, :, 1] = u, v
    return uv


def split(S, T, X, uv, N):
    """One vertex per place and picture spot, the four strongest bones each."""
    key, out, tri = {}, [], []
    for f, t in enumerate(T):
        row = []
        for k in range(3):
            q = (int(t[k]), round(uv[f, k, 0], 3), round(uv[f, k, 1], 3))
            if q not in key: key[q] = len(out); out.append((t[k], uv[f, k]))
            row.append(key[q])
        tri.append(row)
    i = np.array([o[0] for o in out]); W = X[i]; b = np.argsort(-W, 1)[:, :4]; w = np.take_along_axis(W, b, 1); w /= w.sum(1, keepdims=True)
    return S[i], N[i], np.array([o[1] for o in out]), b, w, np.array(tri)


def main():
    only = sys.argv[1:]
    names = only or sorted(f[:-4] for f in os.listdir(MODELS) if f.startswith(('RB_', 'Townsfolk_')))
    path = os.path.join(PEOPLE, 'Data', 'season_wear.bytes') if not only else '/tmp/coats/some.bytes'
    blob = []
    for name in names:
        kinds = ([] if name in UNIFORM else ['coat']) + (['jacket'] if name in SUMMER else []) + (['pants'] if name in SHORTS else [])
        if not kinds: continue
        body = load(name)
        for kind in kinds:
            g = garment(name, kind, body)
            P, N, U, b, w, t = split(*g[:3], g[3], g[4])
            def s(x): x = x.encode(); return struct.pack('<B', len(x)) + x
            blob.append(s(name) + s(kind) + struct.pack('<B', len(body[3])) + b''.join(s(x) + struct.pack('<3f', *body[4][x]) for x in body[3])
                        + struct.pack('<HH', len(P), len(t)) + np.round(P * 10000).astype('<i2').tobytes() + np.round(N * 127).astype('i1').tobytes()
                        + np.round(U * 8192).astype('<i2').tobytes() + b.astype('u1').tobytes() + np.round(w * 255).astype('u1').tobytes() + t.astype('<u2').tobytes())
            print('WEAR', name, kind, len(P), 'points', len(t), 'triangles', flush=True)
    open(path, 'wb').write(struct.pack('<H', len(blob)) + b''.join(blob))
    print('RESULT', path, sum(map(len, blob)) // 1024, 'KB')


if __name__ == '__main__': main()
