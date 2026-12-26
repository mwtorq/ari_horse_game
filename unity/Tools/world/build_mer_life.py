"""The sea city's coral heads and kelp (B1569): Models/Town/Coral.fbx and Kelp.fbx.

Run (pip bpy works):  python3 -I build_mer_life.py -- <world_art_dir> [--preview out.png]

They replace the first coral (jagged pipes) and kelp (flat ribbons) of build_town_art.py, in the same places and at the
same size, so make_world.py's layout stays as it is. The dive reefs' own plants are in Tools/blender/build_dive.py; these
share their textures through Assets/World/Editor/WorldTown.cs (m_reef_rose, m_reef_ochre, m_brain, m_reefrock, m_kelpleaf, m_kelpstem).
"""
import bpy
import bmesh
import math
import os
import random
import sys
from mathutils import Matrix, Vector, noise

argv = sys.argv[sys.argv.index("--") + 1:]
PREVIEW = argv.pop(argv.index("--preview") + 1) if "--preview" in argv else None
MODELS = os.path.join(argv[0], "Models", "Town")
TEX = os.path.join(argv[0], "..", "..", "Economy", "Art", "Textures")
LOOK = {"m_reef_rose": ("dive_reef", (0.92, 0.45, 0.42)), "m_reef_ochre": ("dive_reef", (0.86, 0.62, 0.32)), "m_brain": ("dive_brain", (0.60, 0.64, 0.42)),
        "m_reefrock": ("dive_rock", (1, 1, 1)), "m_kelpleaf": ("dive_weed", (1.3, 0.92, 0.42)), "m_kelpstem": (None, (0.30, 0.27, 0.10))}


def grid(bm, P, UV, wrap=False, tip=None):
    """Quads between rows of points with a texture coordinate per point; `tip` closes the last ring to a point."""
    uv = bm.loops.layers.uv.verify()
    V = [[bm.verts.new(p) for p in row] for row in P]
    m = len(P[0])
    for i in range(len(P) - 1):
        for j in range(m if wrap else m - 1):
            k = (j + 1) % m
            idx = ((i, j), (i, k), (i + 1, k), (i + 1, j))
            f = bm.faces.new([V[a][b] for a, b in idx])
            for l, (a, b) in zip(f.loops, idx):
                l[uv].uv = (UV[a][b][0] + (1.0 if wrap and k == 0 and b == 0 else 0.0), UV[a][b][1])
    if tip is not None:
        t = bm.verts.new(tip)
        for j in range(m):
            k = (j + 1) % m
            f = bm.faces.new((V[-1][j], V[-1][k], t))
            for l, b in zip(f.loops, (j, k, j)):
                l[uv].uv = UV[-1][b]


def obj(bm, material, closed=True):
    if closed:
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(material)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(bpy.data.materials.get(material) or bpy.data.materials.new(material))
    me.polygons.foreach_set("use_smooth", [True] * len(me.polygons))
    o = bpy.data.objects.new(material, me)
    bpy.context.scene.collection.objects.link(o)
    return o


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    objs[0].name = objs[0].data.name = name
    return objs[0]


def antlers(bm, r, at, starts, length, rad, depth, spread):
    """A colony of branching coral: arms that bend up toward the light, fork, and end in round tips."""
    def limb(p, d, L, q, left):
        s = d.orthogonal().normalized()
        t = d.cross(s)
        bend = Vector((r.uniform(-0.1, 0.1), r.uniform(-0.1, 0.1), 0.22)) * L
        P, UV = [], []
        for i in range(3):
            e = i / 2
            c = p + d * L * e + bend * e * e
            w = q * (1 - 0.25 * e) * (1.0 if left or i < 2 else 0.8)
            P.append([c + (s * math.cos(j / 5 * math.tau) + t * math.sin(j / 5 * math.tau)) * w for j in range(5)])
            UV.append([(j / 5, (left * 0.7 + e * L) * 3.0) for j in range(5)])
        end = p + d * L + bend
        on = (d + bend / L).normalized()
        if not left:                                      # a round tip: one more ring drawn in, then the point
            P.append([(c - end) * 0.72 + end + on * q * 0.42 for c in P[-1]])
            UV.append([(u, v + 0.1) for u, v in UV[-1]])
        grid(bm, P, UV, wrap=True, tip=end + on * q * (0.55 if left else 0.66))
        if left:
            for _ in range(r.choice((2, 2, 3))):
                v = Vector((d.x + r.uniform(-0.9, 0.9), d.y + r.uniform(-0.9, 0.9), d.z + r.uniform(0.0, 0.6))).normalized()
                limb(p + (d * L + bend) * r.uniform(0.80, 0.97), v, L * r.uniform(0.66, 0.90), q * 0.76, left - 1)
    for k in range(starts):
        a = (k + r.uniform(-0.25, 0.25)) / starts * math.tau
        out = Vector((math.cos(a), math.sin(a), 0))
        limb(Vector(at) + out * rad * 1.5, (out * spread + Vector((0, 0, 1))).normalized(), length * r.uniform(0.85, 1.15), rad, depth)


def dome(bm, at, q, seed, rows=8, seg=16):
    """A boulder coral: a lumpy dome that tucks in under itself where it meets the rock."""
    P, UV = [], []
    for i in range(rows):
        ph = 0.12 + i / (rows - 1) * 1.75
        row, tx = [], []
        for j in range(seg):
            a = j / seg * math.tau
            n = Vector((math.sin(ph) * math.cos(a), math.sin(ph) * math.sin(a), math.cos(ph) * 0.8))
            row.append(Vector(at) + n * q * (1 + 0.16 * noise.noise(n * 1.7 + Vector((seed, 0, 0)))))
            tx.append((0.5 + ph * q * 1.7 * math.cos(a), 0.5 + ph * q * 1.7 * math.sin(a)))
        P.append(row)
        UV.append(tx)
    uv = bm.loops.layers.uv.verify()
    V = [[bm.verts.new(p) for p in row] for row in P]
    for i in range(rows - 1):
        for j in range(seg):
            m = (j + 1) % seg
            f = bm.faces.new((V[i][j], V[i][m], V[i + 1][m], V[i + 1][j]))
            for l, (a, b) in zip(f.loops, ((i, j), (i, m), (i + 1, m), (i + 1, j))):
                l[uv].uv = UV[a][b]
    f = bm.faces.new(V[0])
    for l, t in zip(f.loops, UV[0]):
        l[uv].uv = t


def foot():
    """The rock a coral head grows on, sunk 0.3 m into the sand."""
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=3, radius=1.0)
    for v in bm.verts:
        n = v.co.normalized()
        k = 1 + 0.34 * noise.noise(n * 1.5 + Vector((4, 1, 7))) + 0.12 * noise.noise(n * 4.2)
        v.co = Vector((n.x * k * 1.0, n.y * k * 0.86, n.z * k * 0.44 - 0.06))
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        a = max(range(3), key=lambda i: abs(f.normal[i]))
        for l in f.loops:
            c = [l.vert.co[i] for i in range(3) if i != a]
            l[uv].uv = (c[0] * 0.7, c[1] * 0.7)
    return obj(bm, "m_reefrock")


def coral():
    """A coral head 2 m across: rose antlers over a rock, a lower ochre colony, and three boulder corals."""
    r = random.Random(17)
    rose, ochre, brain = bmesh.new(), bmesh.new(), bmesh.new()
    antlers(rose, r, (-0.12, 0.05, 0.22), 5, 0.52, 0.075, 3, 0.62)
    antlers(ochre, r, (0.55, -0.42, 0.10), 5, 0.26, 0.050, 2, 0.95)
    for k, (x, y, z, q) in enumerate(((0.72, 0.36, 0.10, 0.36), (-0.74, -0.34, 0.06, 0.30), (-0.30, -0.72, 0.02, 0.21))):
        dome(brain, (x, y, z), q, k * 3.1)
    return join([foot(), obj(rose, "m_reef_rose"), obj(ochre, "m_reef_ochre"), obj(brain, "m_brain")], "Coral")


def kelp():
    """A stand of giant kelp 7 to 12 m tall: four stems with a ruffled blade at every joint, leaning together."""
    r = random.Random(3)
    leaves, stems = bmesh.new(), bmesh.new()
    for q in range(4):
        a0 = q * 1.7 + 0.4
        x0, y0, H, ph = math.cos(a0) * 0.45, math.sin(a0) * 0.45, (11.6, 9.4, 7.4, 10.4)[q], r.uniform(0, 6.3)

        def at(z):
            t = z / H
            return Vector((x0 + 0.9 * t * t + 0.28 * math.sin(z * 0.7 + ph) * t, y0 + 0.35 * t * t + 0.28 * math.cos(z * 0.6 + ph) * t, z - 0.3))
        P = []
        for k in range(12):
            c, w = at(H * k / 11), 0.034 * (1 - 0.6 * k / 11)
            P.append([c + Vector((math.cos(j / 4 * math.tau) * w, math.sin(j / 4 * math.tau) * w, 0)) for j in range(4)])
        grid(stems, P, [[(j / 4, k) for j in range(4)] for k in range(12)], wrap=True, tip=at(H) + Vector((0, 0, 0.05)))
        z, k = 0.8, 0
        while z < H:
            t = z / H
            a = k * 2.4 + q + r.uniform(-0.5, 0.5)
            out = Vector((math.cos(a), math.sin(a), 0))
            side = Vector((-out.y, out.x, 0))
            L, W, tw, base = r.uniform(1.2, 1.8) * (1.05 - 0.4 * t), r.uniform(0.14, 0.20), r.uniform(-1.0, 1.0), at(z)
            P, UV = [], []
            for i in range(5):
                e = i / 4
                c = base + out * L * e * 0.86 + Vector((0.16 * e * e, 0, L * (0.50 * e - 0.70 * e * e)))
                w = W * (math.sin(math.pi * min(1, e * 0.88 + 0.09)) ** 0.65 + 0.03)
                d = side * math.cos(tw * e) + Vector((0, 0, math.sin(tw * e)))
                P.append([c + d * w * j + Vector((0, 0, 0.035 * math.sin(e * 17 + j * 2 + k) * abs(j))) for j in (-1, 0, 1)])
                UV.append([(j / 2 + 0.5, e) for j in (-1, 0, 1)])
            grid(leaves, P, UV)
            z += r.uniform(0.27, 0.40) * (1.25 - 0.45 * t)
            k += 1
    return join([obj(leaves, "m_kelpleaf", closed=False), obj(stems, "m_kelpstem")], "Kelp")


def export(o):
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, o.name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False)
    lo, hi = ([f(v.co[k] for v in o.data.vertices) for k in range(3)] for f in (min, max))
    print("RESULT model", o.name, "tris", sum(len(p.vertices) - 2 for p in o.data.polygons), [round(v, 2) for v in lo], [round(v, 2) for v in hi])


def preview(c, k):
    for name, (tex, tint) in LOOK.items():
        m = bpy.data.materials[name]
        m.use_nodes = True
        t, b = m.node_tree, m.node_tree.nodes["Principled BSDF"]
        b.inputs["Roughness"].default_value = 0.8
        b.inputs["Base Color"].default_value = (*tint, 1)
        if tex:
            i, x = t.nodes.new("ShaderNodeTexImage"), t.nodes.new("ShaderNodeMixRGB")
            i.image = bpy.data.images.load(os.path.abspath(os.path.join(TEX, tex + "_diff.jpg")))
            x.blend_type, x.inputs[0].default_value, x.inputs[2].default_value = 'MULTIPLY', 1, (*tint, 1)
            t.links.new(i.outputs[0], x.inputs[1])
            t.links.new(x.outputs[0], b.inputs["Base Color"])
    k.location = (4.2, 5.0, 0)
    bpy.ops.mesh.primitive_plane_add(size=60)
    sc = bpy.context.scene
    sc.render.engine, sc.cycles.samples, sc.cycles.use_denoising = 'CYCLES', 16, False
    sc.view_settings.view_transform = 'Standard'
    sc.render.resolution_x, sc.render.resolution_y = 1000, 700
    sc.world = bpy.data.worlds.new("w")
    sc.world.use_nodes = True
    sc.world.node_tree.nodes["Background"].inputs[0].default_value = (0.6, 0.72, 0.8, 1)
    su = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
    su.data.energy, su.rotation_euler = 2.4, (0.7, 0.25, 0.5)
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    for o in (su, cam):
        sc.collection.objects.link(o)
    sc.camera = cam
    for tag, eye, to, lens in (("", (0.6, -5.0, 2.0), (0.1, 0, 0.75), 50), ("-kelp", (1.0, -9.0, 3.0), (3.0, 4, 4.8), 28)):
        cam.location, cam.data.lens = eye, lens
        cam.rotation_euler = (Vector(to) - Vector(eye)).to_track_quat('-Z', 'Y').to_euler()
        sc.render.filepath = PREVIEW[:-4] + tag + ".png"
        bpy.ops.render.render(write_still=True)


bpy.ops.wm.read_factory_settings(use_empty=True)
C, K = coral(), kelp()
export(C)
export(K)
if PREVIEW:
    preview(C, K)
