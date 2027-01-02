"""Coral heads for the dive sites (B1984): a big rock with coral growing all over it, as a real reef has, in place of
corals standing by themselves on the sand.

Run after build_dive.py (pip bpy 4.2 works):  python3 -I Tools/blender/build_reef_head.py -- Assets [--preview out.png]

Writes Assets/Economy/Art/Models/DiveReef1.fbx and DiveReef2.fbx from the single corals build_dive.py made, lightened, on
a rock modeled here from noise, with lumpy bush corals and tufts of algae that are also modeled here. The rock wears its own
skin, dive_reefrock (pink crust algae, olive turf and pale worn stone), painted here and added to dive_materials.json.
Economy/Editor/DiveBuild.cs places them.
Axes: Blender z up; the origin is on the sand, and the rock goes 0.5 m under it.
"""
import math
import os
import random
import json
import sys

import bpy
import bmesh
import numpy as np
from PIL import Image
from mathutils import Matrix, Vector, noise
from mathutils.bvhtree import BVHTree

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS = os.path.abspath(argv[0])
PREVIEW = os.path.abspath(argv[argv.index("--preview") + 1]) if "--preview" in argv else ""
MODELS = os.path.join(ASSETS, "Economy", "Art", "Models")
UP = Vector((0, 0, 1))
# model: how much of its detail a copy on a big rock keeps (a sea fan all of it: thinned, its stem came apart)
CORALS = {"DiveBrainCoral": 0.26, "DiveStaghorn": 0.30, "DiveTableCoral": 0.55, "DiveSponge": 0.45, "DiveSeaFan": 1.0}


def reef_skin(size=1024):
    """The living skin of a reef rock, one tile to 1.5 m, with its relief: nothing but noise, so it is free to ship."""
    rng = np.random.default_rng(1984)
    fy, fx = np.meshgrid(np.fft.fftfreq(size) * size, np.fft.rfftfreq(size) * size, indexing="ij")
    k = np.hypot(fx, fy)

    def band(lo, hi):                                                         # tiling noise with waves between lo and hi a tile
        f = np.fft.rfft2(rng.normal(size=(size, size))) * np.exp(-((np.log(np.maximum(k, 1e-3)) - math.log(math.sqrt(lo * hi))) / (0.5 * math.log(hi / lo) + 1e-6)) ** 2)
        f[0, 0] = 0
        g = np.fft.irfft2(f, s=(size, size))
        return g / g.std()

    def cells(n):                                                             # distance to the nearest point, n points across
        jx, jy = rng.random((n, n)), rng.random((n, n))
        v, u = np.mgrid[0:size, 0:size] / size * n
        best = np.full((size, size), 9.0)
        for a in (-1, 0, 1):
            for b in (-1, 0, 1):
                cu, cv = np.floor(u) + a, np.floor(v) + b
                iu, iv = cu.astype(int) % n, cv.astype(int) % n
                best = np.minimum(best, np.hypot(u - cu - jx[iv, iu], v - cv - jy[iv, iu]))
        return best
    step = lambda x, a, b: np.clip((x - a) / (b - a), 0, 1) ** 2 * (3 - 2 * np.clip((x - a) / (b - a), 0, 1))
    broad, mid, fine = band(2, 5), band(7, 22), band(60, 200)
    pits, polyps = cells(46), cells(110)
    pink = step(broad + 0.55 * mid + 0.2 * fine, -0.1, 1.5)
    turf = step(-broad + 0.5 * mid + 0.3 * fine, -0.1, 1.5)
    warm = step(band(3, 9) + 0.4 * mid, 0.8, 2.0) * (1 - turf)
    col = np.ones((size, size, 3)) * (0.50, 0.47, 0.40)
    for w, c in ((pink, (0.52, 0.36, 0.39)), (warm, (0.58, 0.44, 0.28)), (turf, (0.31, 0.31, 0.20))):
        col = col * (1 - w[..., None]) + np.array(c) * w[..., None]
    hole = step(pits, 0.34, 0.10) * (1 - 0.6 * turf) * (band(4, 10) > -0.2)
    dots = step(polyps, 0.45, 0.15) * np.maximum(pink, warm)
    col *= (1 + 0.10 * mid + 0.09 * fine - 0.50 * hole + 0.22 * dots)[..., None]
    h = 0.5 * mid + 0.35 * fine * (1 + turf) - 2.4 * hole + 0.9 * dots + 0.5 * pink
    gx, gy = np.roll(h, -1, 1) - np.roll(h, 1, 1), np.roll(h, -1, 0) - np.roll(h, 1, 0)
    n = np.dstack([-gx * 0.55, gy * 0.55, np.ones_like(h)])
    n /= np.linalg.norm(n, axis=2, keepdims=True)
    for name, a in (("diff", np.clip(col, 0, 1)), ("nor", n * 0.5 + 0.5)):
        Image.fromarray((a * 255).astype(np.uint8)).save(os.path.join(ASSETS, "Economy", "Art", "Textures", f"dive_reefrock_{name}.jpg"), quality=88)
    path = os.path.join(ASSETS, "Economy", "Art", "dive_materials.json")
    spec = json.load(open(path))
    spec["materials"] = [m for m in spec["materials"] if m["name"] != "dive_reefrock"]
    spec["materials"].append({"name": "dive_reefrock", "base": "Economy/Art/Textures/dive_reefrock_diff.jpg", "normal": "Economy/Art/Textures/dive_reefrock_nor.jpg",
                              "color": [1, 1, 1], "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "emission": 0.04})
    json.dump(spec, open(path, "w"), indent=1)
    open(path, "a").write("\n") if KEEP_NEWLINE else None


KEEP_NEWLINE = open(os.path.join(ASSETS, "Economy", "Art", "dive_materials.json")).read().endswith("\n")


def bush(rnd, r, mat, knobs, tall=1.0):
    """A lumpy bush coral (cauliflower or finger coral): a dome all over blunt knobs, its foot at the origin."""
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=4, radius=1.0)
    pts = []
    for i in range(knobs):
        z = 1 - 1.55 * (i + 0.5) / knobs
        a = i * 2.39996 + rnd.uniform(-0.25, 0.25)
        q = math.sqrt(max(0.0, 1 - z * z))
        pts.append((Vector((q * math.cos(a), q * math.sin(a), z)), rnd.uniform(0.75, 1.2)))
    tight = 0.20 * 4 * math.pi / knobs
    uv = bm.loops.layers.uv.new("UVMap")
    for v in bm.verts:
        d = v.co.normalized()
        k = max(t * math.exp(-max(0.0, 2 - 2 * d.dot(c)) / tight) for c, t in pts)
        v.co = Vector((d.x, d.y, max(-0.35, d.z) * tall)) * r * (0.56 + 0.50 * min(1.0, k)) * (1 + 0.12 * noise.noise(d * 2 + Vector((r * 50, 0, 0))))
        v.co.z += 0.16 * r
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.z < -0.1 * r], context="VERTS")
    bm.normal_update()
    for f in bm.faces:
        f.smooth = True
        n = f.normal
        ax = max(range(3), key=lambda q: abs(n[q]))
        for l in f.loops:
            c = l.vert.co
            l[uv].uv = ((c.y, c.z) if ax == 0 else (c.x, c.z) if ax == 1 else (c.x, c.y))
            l[uv].uv /= 0.3
    me = bpy.data.meshes.new("bush")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(mat))
    o = bpy.data.objects.new("bush", me)
    bpy.context.scene.collection.objects.link(o)
    d = o.modifiers.new("d", "DECIMATE")
    d.ratio = 0.36 if r < 0.22 else 0.5
    me2 = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    o.data = me2
    o.modifiers.clear()
    return o


def tuft(rnd, size, mat):
    """A tuft of seaweed: a dozen short ribbons that arch outward from one foot."""
    bm = bmesh.new()
    uv = bm.loops.layers.uv.new("UVMap")
    for k in range(13):
        a = rnd.uniform(0, math.tau)
        out, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
        ln, w, p, tilt = size * rnd.uniform(0.6, 1.1), size * rnd.uniform(0.06, 0.1), out * size * rnd.uniform(0, 0.12), rnd.uniform(0.1, 0.7)
        rows = []
        for q in range(5):
            t = q / 4
            wd = w * (0.55 + 0.9 * t) * (1 - t ** 3) + 0.002
            rows.append([bm.verts.new(p - side * wd), bm.verts.new(p + side * wd)])
            g = tilt + 0.9 * t
            p = p + (out * math.sin(g) + UP * math.cos(g)) * ln / 4 + side * ln * 0.03 * math.sin(k + q * 2)
        for q in range(4):
            f = bm.faces.new((rows[q][0], rows[q][1], rows[q + 1][1], rows[q + 1][0]))
            f.smooth = True
            for l, (u, v) in zip(f.loops, ((0.1, q / 4), (0.9, q / 4), (0.9, q / 4 + 0.25), (0.1, q / 4 + 0.25))):
                l[uv].uv = (u, v)
    me = bpy.data.meshes.new("tuft")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(mat))
    o = bpy.data.objects.new("tuft", me)
    bpy.context.scene.collection.objects.link(o)
    return o


def material(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def source(name, keep):
    """A coral as one light mesh, its foot at the origin."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"))
    new = [o for o in bpy.data.objects if o not in before]
    o = next(q for q in new if q.type == "MESH")
    o.data.transform(o.matrix_world)
    o.parent, o.matrix_world = None, Matrix.Identity(4)
    d = o.modifiers.new("d", "DECIMATE")
    d.ratio = keep
    me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    for k, m in enumerate(me.materials):
        me.materials[k] = material(m.name.split(".")[0].replace("dive_rock", "dive_reefrock"))
    for q in new:
        bpy.data.objects.remove(q)
    print("uv", name, [u.name for u in me.uv_layers])
    if me.uv_layers:
        me.uv_layers[0].name = "UVMap"                        # one name for every part: joined under different names, a coral lost its picture
    return me


def boulder(size, seed):
    """The rock: steep, undercut sides, a broken top with ledges and a saddle."""
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=5, radius=1.0)
    off = Vector((seed * 3.3, seed * 1.9, seed))
    for v in bm.verts:
        d = v.co.normalized()
        k = 1 + 0.42 * noise.noise(d * 1.3 + off) + 0.20 * noise.noise(d * 3.1 + off) + 0.10 * noise.noise(d * 6.0 + off) + 0.05 * noise.noise(d * 15.0 + off)
        p = Vector((d.x * size[0], d.y * size[1], d.z * size[2])) * k
        p.z = (p.z + 0.035 * math.sin(p.z * 13 + 2 * noise.noise(p * 0.8))) if p.z > 0 else p.z     # bedding in the stone
        out = Vector((p.x, p.y, 0))
        p += out * 0.10 * math.sin(min(1.0, max(0.0, p.z / size[2])) * math.pi)                          # wider at half height than at the foot
        v.co = p
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.z < -0.5], context="VERTS")
    bm.normal_update()
    uv = bm.loops.layers.uv.new("UVMap")
    for f in bm.faces:
        f.smooth = True
        n = f.normal
        ax = max(range(3), key=lambda k: abs(n[k]))
        for l in f.loops:
            c = l.vert.co
            l[uv].uv = ((c.y, c.z) if ax == 0 else (c.x, c.z) if ax == 1 else (c.x, c.y))
            l[uv].uv /= 1.5
    me = bpy.data.meshes.new("rock")
    bm.to_mesh(me)
    me.materials.append(material("dive_reefrock"))
    tree = BVHTree.FromBMesh(bm)
    bm.free()
    o = bpy.data.objects.new("rock", me)
    bpy.context.scene.collection.objects.link(o)
    d = o.modifiers.new("d", "DECIMATE")
    d.ratio = 0.34
    light = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    bpy.data.objects.remove(o)
    o = bpy.data.objects.new("rock", light)
    bpy.context.scene.collection.objects.link(o)
    return o, tree


def crust(tree, at, nrm, r, mat, rnd):
    """Coral that grows as a skin over the rock: a low lumpy sheet with an uneven rim."""
    a0 = nrm.orthogonal().normalized()
    b0 = nrm.cross(a0)
    s = rnd.uniform(0, 50)
    bm = bmesh.new()
    uv = bm.loops.layers.uv.new("UVMap")
    rows = []
    n = 12
    for i, q in enumerate((0.0, 0.4, 0.78, 1.0)):
        row = []
        for j in range(n if i else 1):
            a = math.tau * j / n
            d = Vector((math.cos(a), math.sin(a), s))
            w = r * q * (1 + 0.45 * noise.noise(d * 1.3) + 0.16 * noise.noise(d * 3.7))
            flat = a0 * math.cos(a) * w + b0 * math.sin(a) * w
            hit, hn, _, _ = tree.ray_cast(at + flat + nrm * 0.6, -nrm, 1.4)
            if hit is None:
                hit, hn, _, _ = tree.find_nearest(at + flat)
            if abs((hit - at).dot(nrm)) > 0.55 * r or hn.dot(nrm) < 0.3:      # round a corner or over an edge: no place for it
                bm.free()
                return None
            lump = 0.26 * r * (1 - q ** 2.5) * (1 + 0.9 * noise.noise((at + flat) * 11))
            row.append((bm.verts.new(hit + hn * (lump + 0.012 if i < 3 else -0.03)), flat))
        rows.append(row)
    def face(vs):
        f = bm.faces.new([v for v, _ in vs])
        f.smooth = True
        for l, (_, flat) in zip(f.loops, vs):
            l[uv].uv = (flat.dot(a0) / 0.35, flat.dot(b0) / 0.35)
    for j in range(n):
        face((rows[0][0], rows[1][j], rows[1][(j + 1) % n]))
    for p, q in zip(rows[1:], rows[2:]):
        for j in range(n):
            face((p[j], q[j], q[(j + 1) % n], p[(j + 1) % n]))
    me = bpy.data.meshes.new("crust")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(mat))
    o = bpy.data.objects.new("crust", me)
    bpy.context.scene.collection.objects.link(o)
    return o


def head(name, size, seed, kinds, crusts, bushes, tufts):
    """kinds: (coral, how many, smallest and largest size, steepest slope it takes, how far up the rock it starts)."""
    rnd = random.Random(seed)
    rock, tree = boulder(size, seed)
    parts, taken = [rock], []

    def spot(r, steep, low, gap=0.8):
        for _ in range(400):
            a, d = rnd.uniform(0, math.tau), math.sqrt(rnd.random())
            hit, n, _, _ = tree.ray_cast(Vector((math.cos(a) * d * size[0] * 1.3, math.sin(a) * d * size[1] * 1.3, 9)), -UP)
            if hit is None or hit.z < low or n.z < steep:
                continue
            if all((hit - q).length > gap * (r + k) for q, k in taken):
                taken.append((hit, r))
                return hit, n
        return None
    for coral, count, lo, hi, steep, low in kinds:
        me = MESH[coral]
        wide = max(max(abs(v.co.x), abs(v.co.y)) for v in me.vertices)
        for _ in range(count):
            s = rnd.uniform(lo, hi)
            got = spot(wide * s, steep, low)
            if got is None:
                continue
            hit, n = got
            lean = (UP * {"DiveBrainCoral": 0.5, "DiveTableCoral": 2.2}.get(coral, 0.9) + n).normalized()
            o = bpy.data.objects.new(coral, me.copy())
            bpy.context.scene.collection.objects.link(o)
            o.data.transform(Matrix.Translation(hit - n * 0.05 * s) @ UP.rotation_difference(lean).to_matrix().to_4x4()
                             @ Matrix.Rotation(rnd.uniform(0, math.tau), 4, 'Z') @ Matrix.Scale(s, 4))
            parts.append(o)
    def side_spot(r, gap):
        """Somewhere on the rock's sides or top, clear of what grows there."""
        for _ in range(60):
            a, z = rnd.uniform(0, math.tau), rnd.uniform(0.08, 1.0) * size[2]
            far = Vector((math.cos(a) * 9, math.sin(a) * 9, z + rnd.uniform(0, 3)))
            hit, n, _, _ = tree.ray_cast(far, (Vector((0, 0, z * 0.7)) - far).normalized())
            if hit is not None and hit.z > 0.06 and n.z > -0.1 and all((hit - q).length > gap * (r + w) for q, w in taken):
                taken.append((hit, r))
                return hit, n
        return None
    for k in range(bushes):
        r = rnd.uniform(0.11, 0.19) if k % 3 else rnd.uniform(0.2, 0.3)
        got = side_spot(r, 0.85)
        if got is None:
            continue
        hit, n = got
        o = bush(rnd, r, ("dive_reef_rose", "dive_reef_violet", "dive_reef_ochre", "dive_sponge", "dive_brain_green", "dive_reef_violet")[k % 6], rnd.choice((26, 38, 54)), rnd.uniform(0.85, 1.25))
        lean = (UP * 0.35 + n).normalized()
        o.data.transform(Matrix.Translation(hit - n * 0.10 * r) @ UP.rotation_difference(lean).to_matrix().to_4x4() @ Matrix.Rotation(rnd.uniform(0, math.tau), 4, 'Z'))
        parts.append(o)
    solid = list(taken)
    for k in range(tufts):
        r = rnd.uniform(0.14, 0.26)
        got = side_spot(r * 0.35, 0.7)
        if got is None:
            continue
        hit, n = got
        o = tuft(rnd, r, "dive_weed" if k % 3 else "dive_redcoral")
        o.data.transform(Matrix.Translation(hit - n * 0.01) @ UP.rotation_difference((UP * 0.9 + n).normalized()).to_matrix().to_4x4())
        parts.append(o)
    for k in range(crusts):
        r = rnd.uniform(0.15, 0.40)
        taken[:] = [(q, w * 0.4) for q, w in solid] + taken[len(solid):]      # a skin may run up to the foot of a coral
        a, z = rnd.uniform(0, math.tau), rnd.uniform(0.15, 0.95) * size[2]
        o = Vector((math.cos(a) * 9, math.sin(a) * 9, z))
        hit, n, _, _ = tree.ray_cast(o, (Vector((0, 0, z)) - o).normalized()) if k % 3 else tree.ray_cast(Vector((math.cos(a) * size[0] * 0.6, math.sin(a) * size[1] * 0.6, 9)), -UP)
        if hit is None or any((hit - q).length < 0.72 * (r + w) for q, w in taken):
            continue
        skin = crust(tree, hit, n, r, ("dive_reef_rose", "dive_reef_violet", "dive_brain", "dive_reef_ochre", "dive_brain_green")[k % 5], rnd)
        if skin is not None:
            taken.append((hit, r))
            parts.append(skin)
    bpy.ops.object.select_all(action='DESELECT')
    for o in parts:
        o.select_set(True)
    bpy.context.view_layer.objects.active = rock
    bpy.ops.object.join()
    rock.name = rock.data.name = name
    lo = [min(v.co[k] for v in rock.data.vertices) for k in range(3)]
    hi = [max(v.co[k] for v in rock.data.vertices) for k in range(3)]
    print("RESULT", name, sum(len(p.vertices) - 2 for p in rock.data.polygons), "tris", len(parts), "parts", [round(b - a, 2) for a, b in zip(lo, hi)], [m.name for m in rock.data.materials])
    return rock


def export(o):
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, o.name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False)


def preview(path, heads):
    lin = lambda c: tuple(x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c)
    for s in json.load(open(os.path.join(ASSETS, "Economy", "Art", "dive_materials.json")))["materials"]:
        m = bpy.data.materials.get(s["name"])
        if m is None:
            continue
        m.use_nodes = True
        t, b = m.node_tree, m.node_tree.nodes["Principled BSDF"]
        c = (*lin(s["color"][:3]), 1)
        b.inputs["Roughness"].default_value = 0.85
        b.inputs["Base Color"].default_value = c
        if s["base"]:
            i, x = t.nodes.new("ShaderNodeTexImage"), t.nodes.new("ShaderNodeMix")
            i.image = bpy.data.images.load(os.path.join(ASSETS, s["base"]))
            x.data_type, x.blend_type = 'RGBA', 'MULTIPLY'
            x.inputs[0].default_value, x.inputs[7].default_value = 1, c
            t.links.new(i.outputs[0], x.inputs[6])
            t.links.new(x.outputs[2], b.inputs["Base Color"])
        if s["normal"]:
            i, x = t.nodes.new("ShaderNodeTexImage"), t.nodes.new("ShaderNodeNormalMap")
            i.image = bpy.data.images.load(os.path.join(ASSETS, s["normal"]))
            i.image.colorspace_settings.name = "Non-Color"
            t.links.new(i.outputs[0], x.inputs["Color"])
            t.links.new(x.outputs[0], b.inputs["Normal"])
    for o, x in zip(heads, (-3.4, 3.2)):
        o.location.x = x
    sc = bpy.context.scene
    bpy.ops.mesh.primitive_plane_add(size=200)
    g = material("sand")
    g.use_nodes = True
    g.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.36, 0.38, 0.30, 1)
    bpy.context.object.data.materials.append(g)
    c = bpy.data.objects.new("c", bpy.data.cameras.new("c"))
    c.location = (0.0, -7.6, 2.3)
    c.rotation_euler = (Vector((0, 0, 0.8)) - c.location).to_track_quat('-Z', 'Y').to_euler()
    c.data.lens = 28
    sun = bpy.data.objects.new("s", bpy.data.lights.new("s", 'SUN'))
    sun.data.energy, sun.data.color, sun.rotation_euler = 2.6, (0.75, 1, 0.95), (0.6, 0.3, -0.5)
    sc.collection.objects.link(c)
    sc.collection.objects.link(sun)
    sc.camera = c
    sc.world = bpy.data.worlds.new("w")
    sc.world.use_nodes = True
    sc.world.node_tree.nodes["Background"].inputs[0].default_value = (0.12, 0.38, 0.45, 1)
    sc.render.engine, sc.cycles.samples, sc.view_settings.view_transform = 'CYCLES', 20, 'Standard'
    sc.render.resolution_x, sc.render.resolution_y, sc.render.filepath = 1400, 720, path
    bpy.ops.render.render(write_still=True)


bpy.ops.wm.read_factory_settings(use_empty=True)
reef_skin()
MESH = {n: source(n, k) for n, k in CORALS.items()}
heads = [head("DiveReef1", (2.5, 1.8, 1.35), 41,
              [("DiveTableCoral", 3, 0.7, 1.05, 0.45, 0.5), ("DiveBrainCoral", 4, 0.45, 0.95, 0.8, 0.3), ("DiveStaghorn", 5, 0.55, 0.9, 0.55, 0.7),
               ("DiveSeaFan", 4, 0.8, 1.2, 0.3, 0.4), ("DiveSponge", 4, 0.7, 1.1, 0.4, 0.3)], 150, 24, 18),
         head("DiveReef2", (1.9, 2.1, 1.0), 67,
              [("DiveStaghorn", 6, 0.6, 1.0, 0.5, 0.4), ("DiveBrainCoral", 5, 0.4, 0.9, 0.78, 0.2), ("DiveTableCoral", 2, 0.6, 0.9, 0.45, 0.4),
               ("DiveSeaFan", 3, 0.8, 1.1, 0.3, 0.3), ("DiveSponge", 4, 0.6, 1.0, 0.35, 0.2)], 140, 22, 16)]
for o in heads:
    export(o)
if PREVIEW:
    preview(PREVIEW, heads)
