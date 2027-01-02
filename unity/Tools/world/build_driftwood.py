"""Driftwood (B1984): a tree the sea has worn down, silver gray, with its root end, a few broken limbs and long open grain.
The first one was three ten-sided pipes in red barn timber.

    python3 -I build_driftwood.py -- <world_art_dir>        (pip bpy, numpy, pillow)

Writes Models/Town/Driftwood.fbx, DriftwoodB.fbx and DriftwoodC.fbx (WorldTown.BlockFor picks one for each place) and Textures/Town/driftwood_{diff,nor}.jpg. The pictures are original procedural work.
It keeps the old log's size and place, so nothing that stands on the beaches moves.
"""
import bpy                    # first: the pip package brings bmesh and mathutils with it
import bmesh
import math
import os
import random
import sys
import numpy as np
from mathutils import Vector, noise
from PIL import Image

ART = sys.argv[sys.argv.index("--") + 1]


def paint(w=512, h=1024):
    """Worn grain: across is once round the log, up is 1.6 m of its length. Repeats both ways."""
    def n(fu, fv, seed):
        g = np.random.default_rng(seed).normal(size=(h, w))
        k = np.exp(-((np.fft.fftfreq(h) * h)[:, None] ** 2 / (2 * fv * fv) + (np.fft.fftfreq(w) * w)[None] ** 2 / (2 * fu * fu)))
        g = np.fft.ifft2(np.fft.fft2(g) * k).real
        return g / g.std()
    grain, fine, broad = n(46, 3, 1), n(150, 9, 2), n(4, 2.5, 3)
    wander = n(6, 4, 4)
    yy, xx = np.mgrid[0:h, 0:w]
    bend = ((xx + 7 * wander).astype(int) % w)
    grain, fine = grain[yy, bend], fine[yy, bend]
    crack = np.clip((n(40, 1.6, 5)[yy, bend] - 1.35) * 1.6, 0, 1) * np.clip(n(5, 5, 6) + 0.9, 0, 1)
    v = 0.60 + 0.045 * broad + 0.05 * grain + 0.04 * fine
    warm = np.clip(0.5 + 0.35 * n(5, 3, 7), 0, 1)[..., None]
    rgb = v[..., None] * (np.array([1.0, 0.975, 0.93]) * (1 - warm) + np.array([1.02, 0.94, 0.83]) * warm)
    rgb = rgb * (1 - 0.72 * crack[..., None])
    for _ in range(9):                                            # knots, with the grain parting round them
        r = np.random.default_rng(90 + _)
        cx, cy, q = r.uniform(0, w), r.uniform(0, h), r.uniform(9, 20)
        dx, dy = (xx - cx + w / 2) % w - w / 2, ((yy - cy + h / 2) % h - h / 2) / 1.5
        d = np.hypot(dx, dy) / q
        rgb *= (1 - 0.45 * np.exp(-d ** 2 * 1.6) - 0.10 * np.exp(-((d - 1.25) * 3) ** 2))[..., None]
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype("uint8")).save(os.path.join(ART, "Textures", "Town", "driftwood_diff.jpg"), quality=90)
    hgt = 1.1 * grain + 0.5 * fine - 7 * crack
    gx, gy = (np.roll(hgt, -1, 1) - np.roll(hgt, 1, 1)) * 0.24, (np.roll(hgt, -1, 0) - np.roll(hgt, 1, 0)) * 0.24
    nn = np.stack([-gx, gy, np.ones_like(hgt)], -1)
    nn /= np.linalg.norm(nn, axis=-1, keepdims=True)
    Image.fromarray(((nn * 0.5 + 0.5) * 255).astype("uint8")).save(os.path.join(ART, "Textures", "Town", "driftwood_nor.jpg"), quality=92)


def limb(bm, uv, path, seed, sides, flute=0.14):
    """A worn piece of wood through the points of path, each (x, y, z, radius); its far end is splintered to a point."""
    P = [Vector(p[:3]) for p in path]
    V, L, along = [], [], 0.0
    for i, c in enumerate(P):
        ax = (P[min(i + 1, len(P) - 1)] - P[max(i - 1, 0)]).normalized()
        u = ax.cross(Vector((0.1, 0.2, 1))).normalized()
        w = ax.cross(u)
        if i:
            along += (c - P[i - 1]).length
        ring = []
        for k in range(sides):
            a = k / sides * math.tau
            r = path[i][3] * (1 + flute * noise.noise(Vector((math.cos(a) * 1.6, math.sin(a) * 1.6, along * 1.1 + seed * 7))) * 1.6 + 0.05 * math.sin(3 * a + seed + along * 2))
            d = u * math.cos(a) + w * math.sin(a)
            tip = ax * path[i][3] * 1.1 * noise.noise(Vector((math.cos(a) * 3, math.sin(a) * 3, seed))) if i in (0, len(P) - 1) else Vector()
            ring.append(bm.verts.new(c + d * r + tip))
        V.append(ring)
        L.append(along)
    round_ = max(1, round(math.tau * max(p[3] for p in path) / 0.5)) if max(p[3] for p in path) > 0.1 else 0.35
    for i in range(len(V) - 1):
        for k in range(sides):
            j = (k + 1) % sides
            f = bm.faces.new((V[i][k], V[i][j], V[i + 1][j], V[i + 1][k]))
            f.smooth = True
            for l, (q, t) in zip(f.loops, ((k, i), (k + 1, i), (k + 1, i + 1), (k, i + 1))):
                l[uv].uv = (q / sides * round_, L[t] / 1.6 + seed * 0.37)
    for ring, at, s in ((V[0][::-1], P[0], 0), (V[-1], P[-1], 1)):                     # worn ends, hollowed a little
        mid = bm.verts.new(at + (P[1] - P[0]) * 0.06 if s == 0 else at - (P[-1] - P[-2]) * 0.06)
        for k in range(sides):
            f = bm.faces.new((ring[k], ring[(k + 1) % sides], mid))
            for l, (a, b) in zip(f.loops, ((0.1 * k, 0.0), (0.1 * k + 0.1, 0.0), (0.1 * k + 0.05, 0.06))):
                l[uv].uv = (a, b + seed * 0.1)


def roots(bm, uv, r, at, back, n, ln, thick, seed):
    """A root end the sea has worked on: roots of uneven length that wander out, some forked, none of them alike."""
    side = back.cross(Vector((0, 0, 1))).normalized()
    up = side.cross(back).normalized()
    for k in range(n):
        a = (k + r.uniform(-0.35, 0.35)) / n * math.tau
        d = (side * math.cos(a) + up * math.sin(a) + back * r.uniform(0.15, 0.9)).normalized()
        if d.z < -0.45:
            continue
        L = ln * r.uniform(0.45, 1.0) * (0.7 if d.z > 0.6 else 1.0)
        w = thick * r.uniform(0.6, 1.0)
        p, q = at - back * 0.04 + d * thick * 0.4, d.copy()
        path = [(*(p - d * 0.10), w * 1.25)]
        for j in range(5):
            path.append((*p, w * (1 - 0.16 * j)))
            q = (q + Vector((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(-1.0, 0.6))) * 0.38).normalized()
            p = p + q * L / 5
        path.append((*p, w * 0.12))
        limb(bm, uv, path, seed + k, 7)
        if r.random() < 0.5:
            c = Vector(path[3][:3])
            f = (q + Vector((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(-0.4, 0.8)))).normalized()
            limb(bm, uv, [(*c, w * 0.55), (*(c + f * L * 0.2), w * 0.42), (*(c + f * L * 0.38 + Vector((0, 0, -0.02))), w * 0.10)], seed + k + 40, 5)


def log(name):
    """Driftwood: a trunk with its root end and the stubs of three limbs. DriftwoodB: a bare pole, long and crooked, half in
    the sand. DriftwoodC: a root plate on a short, thick stump. One shape 86 times over read as a school of dolphins
    from across the beach (B1984, build 3770)."""
    r = random.Random({"Driftwood": 12, "DriftwoodB": 31, "DriftwoodC": 58}[name])
    bm = bmesh.new()
    uv = bm.loops.layers.uv.new("UVMap")
    body, stubs = [], []
    if name == "Driftwood":
        for i in range(13):
            t = i / 12
            body.append((-1.32 + 2.82 * t, 0.13 * math.sin(t * 3.4 + 0.5) - 0.03, 0.06 - 0.05 * t + 0.05 * t * math.sin(t * 5), 0.150 - 0.075 * t + 0.05 * max(0, 1 - t * 7) + 0.014 * math.sin(t * 19)))
        roots(bm, uv, r, Vector(body[0][:3]), Vector((-1, 0.1, 0.05)).normalized(), 11, 0.46, 0.088, 3)
        stubs = [(0.62, (0.75, 0.62, 0.20), 0.55, 0.050), (0.36, (0.45, -0.85, 0.10), 0.42, 0.052), (0.84, (0.80, -0.38, 0.28), 0.30, 0.030)]
    elif name == "DriftwoodB":
        for i in range(15):
            t = i / 14
            body.append((-1.5 + 3.1 * t, 0.20 * math.sin(t * 4.6 + 1.1) + 0.05 * math.sin(t * 13), 0.085 + 0.05 * math.sin(t * 6.0) - 0.07 * t * t, 0.088 - 0.050 * t + 0.008 * math.sin(t * 23)))
        stubs = [(0.30, (0.55, 0.85, 0.22), 0.34, 0.034), (0.55, (0.62, -0.78, 0.12), 0.72, 0.034), (0.78, (0.7, 0.6, 0.15), 0.46, 0.024)]
    else:
        for i in range(8):
            t = i / 7
            body.append((-0.62 + 1.25 * t, 0.05 * math.sin(t * 4), 0.13 - 0.06 * t, 0.205 - 0.055 * t + 0.02 * math.sin(t * 11)))
        roots(bm, uv, r, Vector(body[0][:3]), Vector((-1, -0.15, 0.1)).normalized(), 14, 0.78, 0.078, 5)
    if name != "DriftwoodB":                                      # the root end closes in to a worn knob among its roots, not a saw cut
        x, y, z, w = body[0]
        body = [(x - 0.13, y + 0.01, z - 0.01, w * 0.30), (x - 0.08, y, z, w * 0.72)] + body
    limb(bm, uv, body, 1, 14)
    for s, (t, d, ln, q) in enumerate(stubs, 20):
        c = body[round(t * (len(body) - 1))]
        b, d = Vector(c[:3]), Vector(d).normalized()
        pts = [b + d * ln * e + Vector((0.07 * e * e, 0.05 * math.sin(4 * e + s), 0.04 * math.sin(3 * e + s) * e - 0.05 * e * e)) for e in (0.0, 0.25, 0.5, 0.78, 1.0)]
        limb(bm, uv, [(*p, q * g) for p, g in zip(pts, (1.35, 1.0, 0.82, 0.62, 0.30))], s, 8)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    me.materials.append(bpy.data.materials.new("c_driftwood"))
    o = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(o)
    return o


for name in ("Driftwood", "DriftwoodB", "DriftwoodC"):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    if name == "Driftwood":
        paint()
    o = log(name)
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=os.path.join(ART, "Models", "Town", name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    lo, hi = ([f(v.co[k] for v in o.data.vertices) for k in range(3)] for f in (min, max))
    print("RESULT model", name, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons), [round(v, 2) for v in lo], [round(v, 2) for v in hi])
