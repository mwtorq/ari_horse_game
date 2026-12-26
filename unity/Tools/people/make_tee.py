"""The riders' tee as a real cotton tee: a ribbed neck band, stitched hems, armhole and shoulder seams and soft
folds (backlog B1640). The free tees (MakeHuman) come as one flat color, so every tee looked like blank paint.

  python -I make_tee.py <unity/Assets/People>          (needs the bpy module, reads Art/Models/Rider_{F,M}.fbx)

Everything is worked out on the garment itself: each texel knows the spot of the tee it covers, so the bands
follow the openings and cross the edges of the pattern pieces. Writes, for each rider:
  Tools/people/data/tee_{F,M}.png           cloth shading, read by make_textures.py and make_wardrobe.py
  Art/Textures/Rider{F,M}_Neutral_Tee_nor.png   the folds, ribs and stitches as a normal map
Addie and Danny wear the same two tees: their colors (TOWN) are written too, so run it again after build_townsfolk.py.
"""
import os, sys
import bpy
import numpy as np
from PIL import Image

PEOPLE = sys.argv[1]
HERE = os.path.dirname(os.path.abspath(__file__))
SIZE = 1024
rng = np.random.default_rng(11)
TOWN = {'F': ('Cast_joepal_crude_t-shirt_female_73292e_col.jpg', [0.45, 0.16, 0.18]),       # Addie
        'M': ('Cast_elvs_crude_t-shirt_male_66735c_col.jpg', [0.4, 0.45, 0.36])}            # Danny


def garment(tag):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(PEOPLE, 'Art', 'Models', f'Rider_{tag}.fbx'))
    o = bpy.data.objects['Shirt_Tee']
    me = o.data
    me.calc_loop_triangles()
    P = np.array([o.matrix_world @ v.co for v in me.vertices])
    uv = np.array([l.uv for l in me.uv_layers[0].data])
    tris = np.array([t.vertices for t in me.loop_triangles])
    return P, tris, uv[np.array([t.loops for t in me.loop_triangles])], [tuple(p.vertices) for p in me.polygons]


def openings(P, polys):
    """The tee's open edges as four loops of points: neck, bottom, left sleeve, right sleeve."""
    _, weld = np.unique(P.round(4), axis=0, return_inverse=True)
    weld = weld.ravel()
    count, where = {}, {}
    for f in polys:
        for a, b in zip(f, f[1:] + f[:1]):
            k = tuple(sorted((weld[a], weld[b])))
            count[k] = count.get(k, 0) + 1
            where[k] = (P[a], P[b])
    edges = [k for k, c in count.items() if c == 1 and k[0] != k[1]]
    parent = {v: v for e in edges for v in e}

    def root(v):
        while parent[v] != v: v = parent[v]
        return v
    for a, b in edges: parent[root(a)] = root(b)
    loops = {}
    for e in edges: loops.setdefault(root(e[0]), []).append(where[e])
    loops = sorted((np.array(l) for l in loops.values()), key=len)[-4:]
    mid = [l.reshape(-1, 3).mean(0) for l in loops]
    return {'neck': loops[int(np.argmax([m[2] if abs(m[0]) < 0.08 else -9 for m in mid]))],
            'bottom': loops[int(np.argmin([m[2] for m in mid]))],
            'right': loops[int(np.argmin([m[0] for m in mid]))], 'left': loops[int(np.argmax([m[0] for m in mid]))]}


def spread(a, mask, steps):
    """Carries the values at the edge of the pattern pieces outward, so mipmaps never mix in the gap between."""
    a, mask = a.copy(), mask.copy()
    for _ in range(steps):
        for ax, d in ((0, 1), (0, -1), (1, 1), (1, -1)):
            m = np.roll(mask, d, ax)
            new = m & ~mask
            a[new] = np.roll(a, d, ax)[new]
            mask |= new
    return a


def rasterize(P, tris, uvs, N):
    """Position and surface direction of the tee at each texel."""
    pos = np.zeros((SIZE, SIZE, 3), np.float32); nor = np.zeros_like(pos); mask = np.zeros((SIZE, SIZE), bool)
    for t, q in zip(tris, uvs):
        x, y = q[:, 0] % 1.0001 * SIZE - 0.5, (1 - q[:, 1] % 1.0001) * SIZE - 0.5
        d = (y[1] - y[2]) * (x[0] - x[2]) + (x[2] - x[1]) * (y[0] - y[2])
        if abs(d) < 1e-9: continue
        x0, x1 = max(int(x.min()) - 1, 0), min(int(x.max()) + 2, SIZE); y0, y1 = max(int(y.min()) - 1, 0), min(int(y.max()) + 2, SIZE)
        gy, gx = np.mgrid[y0:y1, x0:x1]
        a = ((y[1] - y[2]) * (gx - x[2]) + (x[2] - x[1]) * (gy - y[2])) / d
        b = ((y[2] - y[0]) * (gx - x[2]) + (x[0] - x[2]) * (gy - y[2])) / d
        c = 1 - a - b
        k = (a > -0.02) & (b > -0.02) & (c > -0.02)
        w = np.stack([a[k], b[k], c[k]], -1)
        pos[gy[k], gx[k]] = w @ P[t]; nor[gy[k], gx[k]] = w @ N[t]; mask[gy[k], gx[k]] = True
    return pos, nor / np.maximum(np.linalg.norm(nor, axis=-1, keepdims=True), 1e-6), mask


def distance(p, loop):
    """Distance from each point to a loop of edges, and how far along the loop the nearest spot is."""
    best = np.full(len(p), 9.0, np.float32); along = np.zeros(len(p), np.float32)
    mid = loop.reshape(-1, 3).mean(0)
    for a, b in loop:
        ab = b - a
        s = np.clip((p - a) @ ab / max(ab @ ab, 1e-12), 0, 1)
        q = a + s[:, None] * ab
        d = np.linalg.norm(p - q, axis=1)
        k = d < best
        best[k] = d[k]
        r = q[k] - mid
        flat = (0, 1) if abs(mid[0]) < 0.08 else (1, 2)
        along[k] = np.arctan2(r[:, flat[0]], r[:, flat[1]]) * np.linalg.norm(r, axis=1).mean()
    return best, along


def box(a, r):
    """Mean over a square of 2r+1 texels."""
    for ax in (0, 1):
        a = sum(np.roll(a, k, ax) for k in range(-r, r + 1)) / (2 * r + 1)
    return a


def line(d, width):
    return np.exp(-(d / width) ** 2)


def within(d, width):
    """1 closer than `width`, 0 beyond it, with a soft edge."""
    return 1 / (1 + np.exp(np.clip((d - width) / 0.0006, -50, 50)))


def noise(p, scale):
    """Smooth random waves in space, stretched as `scale` (meters a wave) says."""
    out = 0
    for _ in range(14):
        k = rng.normal(0, 1, 3); k /= np.linalg.norm(k)
        out = out + np.sin((p / np.array(scale)) @ k * 2 * np.pi * rng.uniform(0.6, 1.3) + rng.uniform(0, 6.28))
    return out / 14 ** 0.5


def folds(p, n, shoulder, pit, low, chest):
    """Height of the soft folds, in meters: drawn from the armpit across the chest and down the side, slack above the
    bottom hem, and short creases on the sleeve."""
    side = np.abs(p[:, 0])
    out = 0
    for front in (-1, 1):
        r = np.stack([shoulder + 0.012 - side, pit - p[:, 2]], -1)
        d = np.linalg.norm(r, axis=1)
        angle = np.arctan2(r[:, 1], r[:, 0]) + 0.25 * np.sign(p[:, 0]) * front
        fan = np.sin(angle * 7 + 1.8 * noise(p, (0.2, 0.2, 0.2)))
        out = out + 0.0014 * fan * line(d - 0.085, 0.045) * (n[:, 1] * front > -0.2)
    slack = np.clip((chest - p[:, 2]) / (chest - low), 0, 1)
    out = out + 0.0024 * slack * noise(p, (0.09, 0.14, 0.24)) + 0.0014 * slack ** 2 * noise(p, (0.16, 0.16, 0.05))
    sleeve = np.clip((side - shoulder) / 0.03, 0, 1)
    out = out * (1 - sleeve) + sleeve * 0.0011 * noise(p, (0.045, 0.09, 0.08))
    return out


for tag in ('F', 'M'):
    P, tris, uvs, polys = garment(tag)
    _, weld = np.unique(P.round(4), axis=0, return_inverse=True); weld = weld.ravel()
    N = np.zeros((weld.max() + 1, 3))
    fn = np.cross(P[tris[:, 1]] - P[tris[:, 0]], P[tris[:, 2]] - P[tris[:, 0]])
    for k in range(3): np.add.at(N, weld[tris[:, k]], fn)
    N = N[weld]; N /= np.maximum(np.linalg.norm(N, axis=1, keepdims=True), 1e-9)
    edge = openings(P, polys)
    pos, nor, mask = rasterize(P, tris, uvs, N)
    p, n = pos[mask], nor[mask]
    low = edge['bottom'].reshape(-1, 3)[:, 2].mean()
    hem = np.abs(edge['left'].reshape(-1, 3)[:, 0]).mean()
    pit = P[(N[:, 2] < -0.6) & (np.abs(P[:, 0]) < hem - 0.02) & (P[:, 2] > low + 0.2)]
    pit_x, pit_z = np.abs(pit[:, 0]).min(), pit[:, 2].mean()
    top = P[:, 2].max()
    shoulder = pit_x + 0.012
    print('tee', tag, 'openings', {k: len(v) for k, v in edge.items()}, 'armpit', round(pit_x, 3), round(pit_z, 3), 'sleeve hem', round(hem, 3))

    height = folds(p, n, shoulder, pit_z, low, low + 0.62 * (top - low))
    shade = np.ones(len(p), np.float32)
    # openings: a 2 cm ribbed band at the neck; hems turned up 2 cm with a double row of stitches
    d, along = distance(p, edge['neck'])
    band = within(d, 0.019)
    ribs = np.sin(along * 2 * np.pi / 0.0036)
    height = height * (1 - band) + band * (0.0012 + 0.00022 * ribs)
    shade *= 1 + band * (0.05 * ribs - 0.03)
    shade *= 1 - 0.3 * line(d - 0.0195, 0.0012) - 0.1 * line(d - 0.024, 0.003)
    for k in ('bottom', 'left', 'right'):
        d, along = distance(p, edge[k])
        turned = within(d, 0.021)
        height = height + 0.0005 * turned
        for row in (0.0165, 0.0195):
            stitch = line(d - row, 0.0007) * (0.55 + 0.45 * np.sin(along * 2 * np.pi / 0.0045))
            height -= 0.0003 * stitch; shade *= 1 - 0.2 * stitch
        shade *= 1 - 0.13 * line(d - 0.0215, 0.0014)
    # seams: round the armhole, and along the top of the shoulder
    arm = np.abs(p[:, 0]) - shoulder - 0.012 * np.clip((p[:, 2] - pit_z) / (top - pit_z), 0, 1)
    sewn = within(pit_z - p[:, 2], 0.02)
    shade *= 1 - sewn * (0.2 * line(arm, 0.0011) + 0.07 * line(arm + 0.004, 0.003))
    height -= 0.0006 * sewn * line(arm, 0.0016)
    over = p[:, 1] - p[(n[:, 2] > 0.85) & (np.abs(p[:, 0]) > 0.1)][:, 1].mean()
    on = (n[:, 2] > 0.4) & (np.abs(p[:, 0]) < shoulder + 0.012)
    shade *= 1 - 0.16 * on * line(over, 0.0011); height -= 0.0005 * on * line(over, 0.0016)

    H = np.zeros((SIZE, SIZE), np.float32); H[mask] = height; H = spread(H, mask, 24)
    # the hollows of the folds are a little darker
    wide = box(box(H, 9), 9)
    S = np.ones((SIZE, SIZE), np.float32); S[mask] = shade; S = spread(S, mask, 24)
    S *= np.clip(1 + (H - wide) * 75, 0.8, 1.08)
    knit = rng.normal(0, 1, (SIZE, SIZE)).astype(np.float32)
    S *= 1 + 0.018 * knit
    Image.fromarray((np.clip(S * 0.8, 0, 1) * 255).astype(np.uint8)).save(os.path.join(HERE, 'data', f'tee_{tag}.png'))

    name, color = TOWN[tag]
    Image.fromarray((np.clip(S[..., None] * np.array(color), 0, 1) * 255).astype(np.uint8)).save(os.path.join(PEOPLE, 'Art', 'Textures', name), quality=90)

    # meters a texel, from the garment, so the folds are as steep as they were drawn
    texel = np.median(np.linalg.norm(np.diff(pos, axis=1), axis=-1)[mask[:, 1:] & mask[:, :-1]])
    small = H.reshape(SIZE // 2, 2, SIZE // 2, 2).mean((1, 3)) + rng.normal(0, 1, (SIZE // 2, SIZE // 2)) * 0.00004
    dx = (np.roll(small, -1, 1) - np.roll(small, 1, 1)) / (4 * texel); dy = (np.roll(small, -1, 0) - np.roll(small, 1, 0)) / (4 * texel)
    nm = np.stack([-dx, dy, np.ones_like(dx)], -1); nm /= np.linalg.norm(nm, axis=-1, keepdims=True)
    Image.fromarray(((nm * 0.5 + 0.5) * 255).astype(np.uint8), 'RGB').save(
        os.path.join(PEOPLE, 'Art', 'Textures', f'Rider{tag}_Neutral_Tee_nor.png'))
    print('RESULT tee', tag, 'texel mm', round(float(texel) * 1000, 2), 'steepest', round(float(np.abs(dx).max()), 2))
