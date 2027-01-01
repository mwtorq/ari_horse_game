"""Coral heads for the dive sites (B1984): a big rock with coral growing all over it, as a real reef has, in place of
corals standing by themselves on the sand.

Run after build_dive.py (pip bpy 4.2 works):  python3 -I Tools/blender/build_reef_head.py -- Assets [--preview out.png]

Writes Assets/Economy/Art/Models/DiveReef1.fbx and DiveReef2.fbx from the single corals build_dive.py made, lightened, on
a rock modeled here from noise. Economy/Editor/DiveBuild.cs places them. They use the dive_* materials and no others.
Axes: Blender z up; the origin is on the sand, and the rock goes 0.5 m under it.
"""
import math
import os
import random
import json
import sys

import bpy
import bmesh
from mathutils import Matrix, Vector, noise
from mathutils.bvhtree import BVHTree

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS = os.path.abspath(argv[0])
PREVIEW = os.path.abspath(argv[argv.index("--preview") + 1]) if "--preview" in argv else ""
MODELS = os.path.join(ASSETS, "Economy", "Art", "Models")
UP = Vector((0, 0, 1))
# model: how much of its detail a copy on a big rock keeps
CORALS = {"DiveBrainCoral": 0.26, "DiveStaghorn": 0.30, "DiveTableCoral": 0.34, "DiveSponge": 0.45, "DiveSeaFan": 0.50}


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
        me.materials[k] = material(m.name.split(".")[0])
    for q in new:
        bpy.data.objects.remove(q)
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
    me.materials.append(material("dive_rock"))
    tree = BVHTree.FromBMesh(bm)
    bm.free()
    o = bpy.data.objects.new("rock", me)
    bpy.context.scene.collection.objects.link(o)
    d = o.modifiers.new("d", "DECIMATE")
    d.ratio = 0.30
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


def head(name, size, seed, kinds, crusts):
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
    solid = list(taken)
    for k in range(crusts):
        r = rnd.uniform(0.15, 0.40)
        taken[:] = [(q, w * 0.45) for q, w in solid] + taken[len(solid):]      # a skin may run up to the foot of a coral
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
    for o, x in zip(heads, (-3.4, 3.2)):
        o.location.x = x
    sc = bpy.context.scene
    bpy.ops.mesh.primitive_plane_add(size=200)
    g = material("sand")
    g.use_nodes = True
    g.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.36, 0.38, 0.30, 1)
    bpy.context.object.data.materials.append(g)
    c = bpy.data.objects.new("c", bpy.data.cameras.new("c"))
    c.location = (0.3, -10.5, 2.9)
    c.rotation_euler = (Vector((0, 0, 0.9)) - c.location).to_track_quat('-Z', 'Y').to_euler()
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
MESH = {n: source(n, k) for n, k in CORALS.items()}
heads = [head("DiveReef1", (2.5, 1.8, 1.35), 41,
              [("DiveTableCoral", 3, 0.7, 1.05, 0.45, 0.5), ("DiveBrainCoral", 4, 0.45, 0.95, 0.62, 0.3), ("DiveStaghorn", 5, 0.55, 0.9, 0.55, 0.7),
               ("DiveSeaFan", 4, 0.8, 1.2, 0.3, 0.4), ("DiveSponge", 4, 0.7, 1.1, 0.4, 0.3)], 120),
         head("DiveReef2", (1.9, 2.1, 1.0), 67,
              [("DiveStaghorn", 6, 0.6, 1.0, 0.5, 0.4), ("DiveBrainCoral", 5, 0.4, 0.9, 0.6, 0.2), ("DiveTableCoral", 2, 0.6, 0.9, 0.45, 0.4),
               ("DiveSeaFan", 3, 0.8, 1.1, 0.3, 0.3), ("DiveSponge", 4, 0.6, 1.0, 0.35, 0.2)], 110)]
for o in heads:
    export(o)
if PREVIEW:
    preview(PREVIEW, heads)
