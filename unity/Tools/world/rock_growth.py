"""The sea's growth on the scanned sea floor boulders (B1984): they lay there brown and bare, like rocks on dry land.

    python3 -I rock_growth.py -- <dir with rock_07_{diff,nor}.jpg, rock_09_..., MerBoulder1.fbx, MerBoulder2.fbx> <world_art_dir>

Needs pip bpy, numpy and pillow. It works out where on the rock every texel of the scan lies, then paints there: olive turf
on what faces up, mauve crust on the shoulders, a few pale sponge and rust patches, sand lying in the hollows of the top and
a rubbed, sandy foot. The noise is three-dimensional, so nothing breaks at the picture's seams. It also stands a few knobs of
boulder coral and tufts of weed on each rock. build_sea_rocks.py calls it, so the sources are the clean Poly Haven scans.
"""
import math
import os
import random
import sys

ROCKS = (("MerBoulder1", "rock_07"), ("MerBoulder2", "rock_09"))


def _where(me, n):
    """For each texel: its place on the rock and its normal, from the model's own layout; texels off every island take the nearest."""
    import numpy as np
    pos, nor, hit = np.zeros((n, n, 3)), np.zeros((n, n, 3)), np.zeros((n, n), bool)
    me.calc_loop_triangles()
    uv = me.uv_layers.active.data
    for t in me.loop_triangles:
        p = [(uv[l].uv[0] * n - 0.5, (1 - uv[l].uv[1]) * n - 0.5) for l in t.loops]
        x0, x1 = int(min(a[0] for a in p)) - 1, int(max(a[0] for a in p)) + 2
        y0, y1 = int(min(a[1] for a in p)) - 1, int(max(a[1] for a in p)) + 2
        x, y = np.meshgrid(np.arange(x0, x1 + 1), np.arange(y0, y1 + 1))
        d = (p[1][1] - p[2][1]) * (p[0][0] - p[2][0]) + (p[2][0] - p[1][0]) * (p[0][1] - p[2][1])
        if abs(d) < 1e-9:
            continue
        a = ((p[1][1] - p[2][1]) * (x - p[2][0]) + (p[2][0] - p[1][0]) * (y - p[2][1])) / d
        b = ((p[2][1] - p[0][1]) * (x - p[2][0]) + (p[0][0] - p[2][0]) * (y - p[2][1])) / d
        c = 1 - a - b
        ok = (a >= -0.02) & (b >= -0.02) & (c >= -0.02)
        j, i = x[ok] % n, y[ok] % n
        w = np.stack([a[ok], b[ok], c[ok]], -1)
        pos[i, j] = w @ np.array([me.vertices[v].co for v in t.vertices])
        nor[i, j] = w @ np.array([me.vertices[v].normal for v in t.vertices])
        hit[i, j] = True
    for _ in range(24):                                                                   # bleed past the islands' edges
        for ax, s in ((0, 1), (0, -1), (1, 1), (1, -1)):
            h2 = np.roll(hit, s, ax) & ~hit
            pos[h2], nor[h2] = np.roll(pos, s, ax)[h2], np.roll(nor, s, ax)[h2]
            hit |= h2
    return pos, nor / np.maximum(np.linalg.norm(nor, axis=-1, keepdims=True), 1e-6)


def _noise(p, f, seed):
    """Smooth noise in space, f lumps a meter, about -1 to 1."""
    import numpy as np
    g = np.random.default_rng(seed).uniform(-1, 1, (64, 64, 64))
    q = p * f + 20
    i = np.floor(q).astype(int)
    t = q - i
    t = t * t * (3 - 2 * t)
    r = 0
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                w = (t[..., 0] if dx else 1 - t[..., 0]) * (t[..., 1] if dy else 1 - t[..., 1]) * (t[..., 2] if dz else 1 - t[..., 2])
                r = r + w * g[(i[..., 0] + dx) % 64, (i[..., 1] + dy) % 64, (i[..., 2] + dz) % 64]
    return r * 1.7


def paint(me, src, out, asset, seed):
    import numpy as np
    from PIL import Image
    rgb = np.asarray(Image.open(os.path.join(src, asset + "_diff.jpg")).convert("RGB")).astype(float) / 255
    nm = np.asarray(Image.open(os.path.join(src, asset + "_nor.jpg")).convert("RGB")).astype(float) / 127.5 - 1
    n = rgb.shape[0]
    p, nr = _where(me, n)
    N = lambda f, k: _noise(p, f, seed * 50 + k)
    step = lambda a, b, v: np.clip((v - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((v - a) / (b - a), 0, 1))
    big, mid, small, fine = N(1.7, 1), N(5, 2), N(17, 3), N(70, 4)
    lit = nr[..., 2]                                                                      # 1 where the rock looks straight up
    high = np.clip(p[..., 2] / max(p[..., 2].max(), 0.1), 0, 1)
    gray = rgb.mean(-1)
    relief = np.clip(gray / max(np.median(gray), 0.05), 0.45, 1.7)                        # the scan's own light and dark stays readable
    rgb = (0.45 * rgb + 0.55 * gray[..., None] * np.array([1.02, 1.0, 0.95])) * 1.22       # wet, drowned stone: grayer and paler than dry
    hgt = np.zeros((n, n))

    def over(col, a, rough, lift, k):
        nonlocal rgb, hgt
        t = 0.7 * N(150, 10 + k) + 0.6 * N(75, 20 + k) + 0.4 * N(34, 30 + k)
        rgb = rgb * (1 - a[..., None]) + np.array(col) * ((1 + 0.30 * t) * relief ** 0.85)[..., None] * a[..., None]
        hgt = hgt + a * (lift + rough * t)
    film = step(-0.55, 0.75, 1.0 * lit - 0.35 + 0.55 * big + 0.45 * mid)
    over((0.33, 0.35, 0.18), 0.72 * film, 0.5, 0.2, 1)
    turf = step(0.25, 0.75, 0.75 * lit - 0.35 + 0.75 * mid + 0.35 * small + 0.3 * big)
    over((0.20, 0.23, 0.09), 0.85 * turf, 1.5, 1.0, 2)
    mauve = step(0.42, 0.56, N(3.3, 5) + 0.28 * small + 0.10 * fine - 0.25 * np.abs(lit - 0.35))
    over((0.60, 0.37, 0.43), 0.82 * mauve, 0.6, 1.1, 3)
    pale = step(0.62, 0.72, N(4.2, 6) + 0.22 * small)
    over((0.70, 0.67, 0.56), 0.78 * pale, 0.7, 0.9, 4)
    rust = step(0.70, 0.80, N(8.5, 7) + 0.28 * small - 0.15 * lit)
    over((0.62, 0.36, 0.17), 0.75 * rust, 0.6, 1.0, 5)
    sand = step(0.35, 0.95, 1.1 * lit - 0.75 - 0.75 * N(9, 8) - 0.45 * small + 0.55 * N(120, 9))   # grains settle in the hollows of a flat top
    over((0.56, 0.53, 0.42), 0.55 * sand, 0.5, 0.0, 6)
    foot = 1 - step(-0.03, 0.17, p[..., 2] + 0.05 * mid + 0.02 * small)                   # and the drifting floor rubs the foot clean
    over((0.62, 0.58, 0.47), 0.70 * foot, 0.3, 0.0, 7)
    grain = np.random.default_rng(seed).normal(size=(n, n))                               # the last, finest speckle, so it holds up close
    rgb = rgb * (1 + 0.13 * grain + 0.10 * np.clip(N(230, 11), -1, 1))[..., None]
    hgt = hgt + 0.25 * grain
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype("uint8")).save(os.path.join(out, asset + "_diff.jpg"), quality=90)
    gx, gy = np.gradient(hgt, axis=1) * 0.5, np.gradient(hgt, axis=0) * 0.5
    nm[..., 0] -= np.clip(gx, -0.8, 0.8)
    nm[..., 1] += np.clip(gy, -0.8, 0.8)
    nm /= np.maximum(np.linalg.norm(nm, axis=-1, keepdims=True), 1e-6)
    Image.fromarray(((nm * 0.5 + 0.5) * 255).astype("uint8")).save(os.path.join(out, asset + "_nor.jpg"), quality=92)
    here = lambda a, px: np.unravel_index(np.argmax(_blur(a * (1 - foot), px)), a.shape)
    return here(mauve, 44), here(film * (1 - turf) * (1 - mauve) * (1 - pale) * (1 - rust) * np.clip(rgb[..., 1] * 2.2, 0, 1), 20)


def _blur(a, px):
    """The mean of a over a square px either way."""
    import numpy as np
    c = np.cumsum(np.cumsum(np.pad(a, ((px + 1, px), (px + 1, px))), 0), 1)
    w = 2 * px + 1
    return (c[w:, w:] - c[:-w, w:] - c[w:, :-w] + c[:-w, :-w]) / w ** 2


def grow(o, spots, seed, n=1024):
    """Knobs of boulder coral and tufts of weed standing on the rock. They wear patches of the rock's own picture, so the rock
    stays one material and one draw."""
    import bmesh
    from mathutils import Vector, noise
    from mathutils.bvhtree import BVHTree
    r = random.Random(seed)
    bm = bmesh.new()
    bm.from_mesh(o.data)
    bm.normal_update()
    tree, uv = BVHTree.FromBMesh(bm), bm.loops.layers.uv.active
    (mi, mj), (ti, tj) = spots
    wide = o.dimensions

    def top(steep):
        while True:
            at = Vector((r.uniform(-0.36, 0.36) * wide.x, r.uniform(-0.36, 0.36) * wide.y, 5))
            hit, nn, _, _ = tree.ray_cast(at, Vector((0, 0, -1)))
            if hit and nn.z > steep and hit.z > 0.06:
                return hit, nn
    taken = []
    while len(taken) < 3:
        at, up = top(0.5)
        q = (0.115, 0.085, 0.062)[len(taken)]
        if any((at - a).length < q + b + 0.16 for a, b in taken):
            continue
        taken.append((at, q))
        b2 = bmesh.new()
        bmesh.ops.create_icosphere(b2, subdivisions=2, radius=1.0)
        turn = Vector((0, 0, 1)).rotation_difference(up)
        for v in b2.verts:
            d = v.co.normalized()
            v.co = d * (0.84 + 0.34 * abs(noise.noise(d * 2.6 + Vector((seed * 7 + q * 90, 0, 0)))) + 0.10 * noise.noise(d * 6))
            v.co.z = max(v.co.z * 0.78, -0.28)
        V = {v: bm.verts.new(at + turn @ (v.co * q)) for v in b2.verts}
        for f in b2.faces:
            if all(v.co.z <= -0.27 for v in f.verts):
                continue
            g = bm.faces.new([V[v] for v in f.verts])
            g.smooth = True
            for l, v in zip(g.loops, f.verts):
                l[uv].uv = ((mj + v.co.x * 36) / n, 1 - (mi + v.co.y * 36) / n)
        b2.free()
    for _ in range(7):
        at, up = top(0.3)
        for k in range(6):
            a = r.uniform(0, math.tau)
            out, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
            h, lean, foot = r.uniform(0.06, 0.14), r.uniform(0.3, 1.1), at + out * r.uniform(0.01, 0.06) - up * 0.01
            line = [foot + (up + out * lean * t) * h * t for t in (0, 0.55, 1.0)]
            w = (0.008, 0.009, 0.002)
            for back in (False, True):
                off = out * (-0.0015 if back else 0.0015)                                 # two sheets on one plane shade each other black
                L = [(bm.verts.new(p - side * q + off), bm.verts.new(p + side * q + off)) for p, q in zip(line, w)]
                for i in range(2):
                    vs = [L[i][0], L[i][1], L[i + 1][1], L[i + 1][0]]
                    f = bm.faces.new(vs[::-1] if back else vs)
                    f.smooth = True
                    for l in f.loops:
                        i2 = next(i for i, pr in enumerate(L) if l.vert in pr)
                        l[uv].uv = ((tj + 8 * (k - 3) + (3 if l.vert is L[i2][1] else -3)) / n, 1 - (ti + 20 - 20 * i2) / n)
    bm.verts.index_update()
    bm.normal_update()
    bm.to_mesh(o.data)
    bm.free()


def finish(o, src, art, asset, seed):
    """Paint the scan's pictures from src into the art folder, and let the growth stand on the model."""
    grow(o, paint(o.data, src, os.path.join(art, "Textures", "Town"), asset, seed), seed)


if __name__ == "__main__":
    import bpy
    SRC, ART = sys.argv[sys.argv.index("--") + 1:][:2]
    for k, (name, asset) in enumerate(ROCKS):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=os.path.join(SRC, name + ".fbx"))
        o = [o for o in bpy.data.objects if o.type == 'MESH'][0]
        o.data.transform(o.matrix_world)
        o.matrix_world.identity()
        finish(o, SRC, ART, asset, k + 1)
        bpy.ops.object.select_all(action='DESELECT')
        o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=os.path.join(ART, "Models", "Town", name + ".fbx"), use_selection=True,
                                 apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                                 mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
        print("RESULT painted", asset, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons))
