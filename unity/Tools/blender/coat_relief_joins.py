"""The straight line down the middle of every horse's chest (B1984). The horse's relief picture leans a little differently on
the two sides of a line where two pieces of the picture meet, and the light shows the step. This measures the lean on both
sides of every such line, in the horse's own space, and brings both to the middle, fading into each piece; the hair stays.
horse_coat_nor.jpg then carries the note "+joins" and is skipped.
From unity/, after coat_hollow.py, with Blender's Python: python3 Tools/blender/coat_relief_joins.py [out.jpg]"""
import os, sys
import bpy
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
PICTURE, MODEL = "Assets/Ranch/Art/Textures/horse_coat_nor.jpg", "Assets/Ranch/Art/Models/PaintHorse.fbx"
unit = lambda v: v / max(1e-9, np.linalg.norm(v))


def sides():
    """Every place on a line between two pieces: for each side its spot in the picture and the picture's two directions there."""
    bpy.ops.wm.read_factory_settings(use_empty=True); bpy.ops.import_scene.fbx(filepath=MODEL)
    o = next(c for c in bpy.data.objects if c.type == 'MESH' and c.data.materials and "coat" in c.data.materials[0].name)
    me = o.data; uv = me.uv_layers[0].data; M = o.matrix_world; R = M.inverted().transposed().to_3x3()
    V = [np.array(M @ v.co) for v in me.vertices]; key = [tuple(np.round(p * 2000).astype(int)) for p in V]
    lean = {}
    for v in me.vertices: lean[key[v.index]] = lean.get(key[v.index], 0) + np.array((R @ v.normal).normalized())
    edges = {}
    for p in me.polygons:
        L, vs = list(p.loop_indices), list(p.vertices); u = np.array([uv[l].uv[:] for l in L]); q = np.array([V[i] for i in vs])
        d, e = (u[1:] - u[0]), (q[1:] - q[0]); frame = np.linalg.lstsq(d, e, rcond=None)[0]           # the way u and v run on the horse
        for a in range(len(L)):
            b = (a + 1) % len(L); k = (key[vs[a]], key[vs[b]]); ends = (u[a], u[b])
            if k[0] > k[1]: k, ends = k[::-1], ends[::-1]
            edges.setdefault(k, []).append((ends, frame, u.mean(0)))
    out = []
    for k, f in edges.items():
        if len(f) != 2 or max(np.abs(f[0][0][i] - f[1][0][i]).max() for i in (0, 1)) < .002: continue
        for t in (.1, .3, .5, .7, .9):
            n = unit(unit(lean[k[0]]) * (1 - t) + unit(lean[k[1]]) * t); two = []
            for ends, frame, mid in f:
                T = unit(frame[0] - n * (frame[0] @ n)); B = np.cross(n, T); B *= np.sign(B @ frame[1]) or 1
                two.append((ends[0] * (1 - t) + ends[1] * t, mid, np.array([T, B, n])))
            out.append(two)
    return out


def main(out):
    im = Image.open(PICTURE); note = im.info.get("comment", b"")
    if b"+joins" in note: print("already done"); return
    a = np.asarray(im.convert("RGB"), np.float32) / 127.5 - 1; n = a.shape[0]; was = a.copy()
    ins = np.asarray(Image.open(os.path.join(HERE, "data", "paint_coat_seams.png")).convert("L").resize((n, n), Image.BILINEAR)) > 128
    lab = nd.label(ins)[0]; near = nd.distance_transform_edt(lab == 0, return_distances=False, return_indices=True); lab = lab[near[0], near[1]]
    places = sides()
    def spot(u, mid):                                       # a little inside its own piece
        u = u + (mid - u) / max(1e-6, np.linalg.norm(mid - u)) * .003; return np.clip(int((1 - u[1] % 1) * n), 0, n - 1), np.clip(int(u[0] % 1 * n), 0, n - 1)
    at = [[spot(u, mid) for u, mid, _ in two] for two in places]
    for turn in range(5):
        D = np.zeros((n, n, 2), np.float32); H = np.zeros((n, n), np.float32); steps = []
        w = nd.gaussian_filter(ins.astype(np.float32), n * .004) + 1e-6; form = np.dstack([nd.gaussian_filter(a[..., c] * ins, n * .004) / w for c in range(3)])
        for two, (p, q) in zip(places, at):
            x = [unit(form[s]) @ f[2] for s, f in zip((p, q), two)]; steps.append(np.degrees(np.arccos(np.clip(x[0] @ x[1], -1, 1))))
            mid = unit(x[0] + x[1])
            for s, f in zip((p, q), two): D[s] += f[2][:2] @ mid - unit(form[s])[:2]; H[s] += 1
        print("lean apart at the joins, degrees: middle %.1f, worst tenth %.1f" % (np.median(steps), np.percentile(steps, 90)))
        if turn == 4: break
        for i in range(1, lab.max() + 1):
            m = lab == i; h = np.where(m, H, 0)
            if h.sum() < 4: continue
            w = nd.gaussian_filter(h, n * .005) + 1e-9; fade = np.exp(-(nd.distance_transform_edt(h == 0) / (.03 * n)) ** 2)
            for c in (0, 1): a[..., c] += np.where(m, nd.gaussian_filter(np.where(m, D[..., c], 0), n * .005) / w * fade, 0)
        a[..., 2] = np.sqrt(np.maximum(.04, 1 - (a[..., :2] ** 2).sum(2))); a /= np.linalg.norm(a, axis=2, keepdims=True)
    new = ((a + 1) * 127.5 + .5).clip(0, 255).astype(np.uint8); b = np.asarray(im.convert("RGB"))
    Image.fromarray(np.where((np.abs(a - was).max(2) > .004)[..., None], new, b)).save(out, quality=92, subsampling=0, comment=note + b"+joins"); print(out)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else PICTURE)
