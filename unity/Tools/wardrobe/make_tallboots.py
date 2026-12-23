"""English tall boots (B434): a smooth calf-high boot shaft for each rider, fitted to the lower leg.

The riders' only boot shaft is the Western one (Shoes_WesternShaft), with a flared, folded cuff. Show riders
wear plain tall boots that hug the calf up to just under the knee. This measures each rider's lower leg in the
rider FBX (ellipse fits of the skin in 1.2 cm bands, smoothed with low-order fits so the leather is smooth),
builds a double-walled tube with a closed top lip, and writes it in Blender coordinates to
Rider/Resources/Headwear/tallboots.bytes. Rider.TallBoots maps it into the Western shaft's mesh space (by the
two shafts' bounding boxes), copies each point's bone weights and UVs from the nearest Western shaft point,
and swaps it in for the show tall boots.

  <bpy python> -I make_tallboots.py <unity/Assets>
Format TBT2: tag count; per rider: tag, the Western shaft's bounding box (min, max), a UV inside plain leather
of the boots texture, vertex count, vertices,
triangle index count, indices.
"""
import bpy, sys, os, math, struct
import numpy as np

A = sys.argv[-1]
OUT = os.path.join(A, 'Rider', 'Resources', 'Headwear', 'tallboots.bytes')
STEP, N, OUTER, INNER = 0.012, 28, 0.017, 0.009   # 3 mm more room: the boy's calf showed through (run 51414936720)


def world(o):
    M = np.array(o.matrix_world)
    v = np.array([x.co[:] for x in o.data.vertices])
    return v @ M[:3, :3].T + M[:3, 3]


def leather_uv(tag, shaft):
    """A UV point of the Western shaft inside plain leather (no texture edge nearby), for the English shaft."""
    from PIL import Image
    im = np.asarray(Image.open(os.path.join(A, 'People', 'Art', 'Textures', f'Rider{tag}_Neutral_Boots_col.jpg')).convert('L'), np.float32)
    S = im.shape[0]; r = int(0.016 * S)
    uvl = shaft.data.uv_layers.active.data
    best, bs = None, 1e9
    for l in list(shaft.data.loops)[::3]:
        u, v = uvl[l.index].uv
        x, y = int(u * S), int((1 - v) * S)
        if x < r or y < r or x >= S - r or y >= S - r: continue
        p = im[y - r:y + r, x - r:x + r]
        if p.max() > 200: continue
        sc = p.std()
        if sc < bs: bs, best = sc, (float(u), float(v))
    print('RESULT', tag, 'leather uv', best, 'std', round(bs, 1))
    return best


def build(tag):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(A, 'People', 'Art', 'Models', f'Rider_{tag}.fbx'))
    O = {o.name: o for o in bpy.data.objects if o.type == 'MESH'}
    sh = world(O['Shoes_WesternShaft'])
    bot = sh[:, 2].min()
    body = np.concatenate([world(o) for n, o in O.items() if n.startswith('Body_')])
    top = 0.305 * body[:, 2].max()                       # just under the knee
    cx = (sh[:, 0].min() + sh[:, 0].max()) / 2
    Z = np.arange(bot - 0.07, top + 1e-4, STEP)
    zz = (Z - Z.mean()) / (np.ptp(Z) or 1)
    verts, tris = [], []
    for side in (-1, 1):
        def band(z):
            b = body[(np.abs(body[:, 2] - z) < 0.012) & ((body[:, 0] - cx) * side > 0.01)]
            return b[np.abs(b[:, 0] - cx) < 0.25]
        rows = []
        for z in Z:
            b = band(z)
            if len(b) < 8: rows.append(None); continue
            c = b[:, :2].mean(0); w, V = np.linalg.eigh(np.cov((b[:, :2] - c).T))
            rows.append((c, V))
        first = next(r for r in rows if r is not None)
        rows = [r if r is not None else first for r in rows]
        cs = np.array([r[0] for r in rows])
        Vm = sum(r[1] for r in rows) / len(rows); u, _, vt = np.linalg.svd(Vm); Vm = u @ vt   # one frame per leg
        ax = []
        for i, z in enumerate(Z):
            b = band(z)
            ax.append(np.percentile(np.abs((b[:, :2] - cs[i]) @ Vm), 97, axis=0) if len(b) >= 8 else None)
        f0 = next(a for a in ax if a is not None)
        ax = np.array([a if a is not None else f0 for a in ax])
        ax = np.stack([np.polyval(np.polyfit(zz, ax[:, i], 3), zz) for i in range(2)], 1)
        cs = np.stack([np.polyval(np.polyfit(zz, cs[:, i], 2), zz) for i in range(2)], 1)
        base = len(verts); nz = len(Z)
        for off in (OUTER, INNER):
            for i in range(nz):
                for t in range(N):
                    th = t / N * 2 * math.pi
                    q = cs[i] + Vm @ np.array([math.cos(th) * (ax[i][0] + off), math.sin(th) * (ax[i][1] + off)])
                    verts.append((q[0], q[1], Z[i]))
        def quad(a, b, c, d): tris.extend((a, b, c, a, c, d))
        for i in range(nz - 1):
            for t in range(N):
                a = base + i * N + t; b = base + i * N + (t + 1) % N
                quad(a, b, b + N, a + N)
                ai = a + nz * N; bi = b + nz * N
                quad(bi, ai, ai + N, bi + N)
        i = nz - 1
        for t in range(N):                                  # the top lip joins the walls
            a = base + i * N + t; b = base + i * N + (t + 1) % N
            quad(a, a + nz * N, b + nz * N, b)
    print('RESULT', tag, 'boot', round(Z[0], 3), '-', round(top, 3), 'm,', len(verts), 'points')
    return sh.min(0), sh.max(0), np.array(verts, np.float32), tris, leather_uv(tag, O['Shoes_WesternShaft'])


riders = [(t, *build(t)) for t in 'FM']
os.makedirs(os.path.dirname(OUT), exist_ok=True)
with open(OUT, 'wb') as f:
    f.write(b'TBT2'); f.write(struct.pack('<i', len(riders)))
    for tag, lo, hi, v, tris, uv0 in riders:
        f.write(struct.pack('<B', 1) + tag.encode())
        f.write(struct.pack('<6f', *lo, *hi)); f.write(struct.pack('<2f', *uv0))
        f.write(struct.pack('<i', len(v))); f.write(v.astype('<f4').tobytes())
        f.write(struct.pack('<i', len(tris))); f.write(np.array(tris, '<i4').tobytes())
print('RESULT wrote', OUT, os.path.getsize(OUT))
