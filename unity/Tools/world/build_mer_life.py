"""The sea city's coral heads and kelp (B1569): Models/Town/Coral.fbx, Kelp.fbx, SeaMeadow.fbx, SeaLitter.fbx and SeaOutcrop.fbx.

Run (pip bpy works):  python3 -I build_mer_life.py -- <world_art_dir> [--preview out.png]

They replace the first coral (jagged pipes) and kelp (flat ribbons) of build_town_art.py, in the same places and at the
same size, so make_world.py's layout stays as it is. The dive reefs' own plants are in Tools/blender/build_dive.py; these
share their textures through Assets/World/Editor/WorldTown.cs (m_reef_stag and m_reef_staggold by make_staghorn_tex.py, m_reef_rose, m_reef_ochre, m_brain, m_reefrock, m_kelpleaf, m_kelpstem).
"""
import bpy
import bmesh
import math
import os
import random
import sys
from mathutils import Matrix, Vector, noise

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))      # leaves_up.py sits next to this script
from leaves_up import SHEETS, leaves_up  # noqa: E402

argv = sys.argv[sys.argv.index("--") + 1:]
PREVIEW = argv.pop(argv.index("--preview") + 1) if "--preview" in argv else None
MODELS = os.path.join(argv[0], "Models", "Town")
TEX = os.path.join(argv[0], "..", "..", "Economy", "Art", "Textures")
LOOK = {"m_reef_rose": ("dive_reef", (0.92, 0.45, 0.42)), "m_reef_ochre": ("dive_reef", (0.86, 0.62, 0.32)), "m_brain": ("dive_brain", (0.60, 0.64, 0.42)),
        "m_reef_stag": ("../../../World/Art/Textures/Town/mer_staghorn", (1.0, 0.62, 0.58)), "m_reef_staggold": ("../../../World/Art/Textures/Town/mer_staghorn", (1.0, 0.76, 0.42)),
        "m_reefrock": ("dive_reefrock", (1, 1, 1)), "m_kelpleaf": ("dive_weed", (1.3, 0.92, 0.42)), "m_kelpstem": (None, (0.30, 0.27, 0.10)),
        "m_seagrass": ("dive_weed", (0.75, 0.82, 0.55))}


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
    elif material in SHEETS:
        leaves_up(bm, bm.faces)
    elif material == "m_seashell":                             # an open shell is seen from above: face down, nothing showed
        bm.normal_update()
        bmesh.ops.reverse_faces(bm, faces=[f for f in bm.faces if f.normal.z < 0])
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


def staghorn(bm, r, at, starts, length, rad, depth, spread):
    """A branching coral as it grows (B1984, build 3769: the arms read as thick, smooth plastic pipes with white caps): slim
    arms that fork off one another's sides, lean out and turn up to the light, and thin to a blunt tip. It wears one picture,
    make_staghorn_tex.py, laid from the colony's dark foot (v 0) to its pale growing ends (v 1)."""
    span = {depth: (0.02, 0.34), 0: (0.58, 1.0)}             # the part of the picture each order of arms wears; the ones between share the middle

    def limb(p, d, L, q0, q1, left, turn):
        s = d.orthogonal().normalized()
        t = d.cross(s)
        sides, rows = (7, 5) if left == depth else (6, 4) if left else (5, 4)
        lift = Vector((r.uniform(-0.16, 0.16), r.uniform(-0.16, 0.16), 0.30)) * L
        v0, v1 = span.get(left, (0.24 + 0.05 * (depth - left), 0.66))
        P, UV, mid = [], [], []
        for i in range(rows):
            e = i / (rows - 1)
            c = p + d * L * e + lift * e * e + (s * r.uniform(-1, 1) + t * r.uniform(-1, 1)) * q0 * (0.35 if 0 < i < rows - 1 else 0)
            w = (q0 + (q1 - q0) * e) * (1.35 if i == 0 and left == depth else r.uniform(0.92, 1.12) if 0 < i < rows - 1 else 1.0)
            mid.append((c, w))
            P.append([c + (s * math.cos(j / sides * math.tau) + t * math.sin(j / sides * math.tau)) * w * r.uniform(0.94, 1.06) for j in range(sides)])
            UV.append([(turn + j / sides, v0 + (v1 - v0) * e * (0.93 if left == 0 else 1)) for j in range(sides)])
        on = (d * L + lift * 2).normalized()
        end, w = mid[-1]
        P.append([(c - end) * 0.62 + end + on * w * 0.55 for c in P[-1]])
        UV.append([(u, v + 0.03) for u, v in UV[-1]])
        grid(bm, P, UV, wrap=True, tip=end + on * w * 0.95)
        if not left:
            return
        for k in range(r.choice((2, 3, 3)) if left < depth else 3):
            e = (0.98, r.uniform(0.66, 0.86), r.uniform(0.40, 0.62))[k]                     # one carries on from the end, the others fork off its sides
            a = turn * 9 + k * 2.5 + r.uniform(-0.5, 0.5)
            side = s * math.cos(a) + t * math.sin(a)
            go = (d * (1.0 if k else 1.5) + side * (0.85 if k else 0.45) + Vector((0, 0, 0.25))).normalized()
            if go.z < 0.08:
                go = Vector((go.x, go.y, 0.08)).normalized()
            q = q0 + (q1 - q0) * e
            limb(p + d * L * e + lift * e * e, go, L * r.uniform(0.62, 0.92), q * (0.98 if k == 0 else 0.84), q * (0.74 if left > 1 else 0.60), left - 1, r.random())
    for k in range(starts):
        a = (k + r.uniform(-0.3, 0.3)) / starts * math.tau
        out = Vector((math.cos(a), math.sin(a), 0))
        lean = spread * r.uniform(0.35, 1.1)
        limb(Vector(at) + out * length * 0.28 * r.uniform(0.3, 1), (out * lean + Vector((0, 0, 1))).normalized(), length * r.uniform(0.8, 1.15), rad, rad * 0.8, depth, r.random())


def boulder(bm, at, q, seed, on, rows=13, seg=26):
    """A boulder coral that has grown onto the rock: a low, lumpy mound whose skirt runs out and down over the stone (`on`
    gives the rock's height), with its ridges the size of a finger (B1984: a ball with a pattern as wide as a hand)."""
    P, UV = [], []
    for i in range(rows):
        e = i / (rows - 1)
        row, tx = [], []
        for j in range(seg):
            a = j / seg * math.tau
            k = Vector((math.cos(a), math.sin(a), 0))
            lump = 1 + 0.20 * noise.noise(k * 1.3 + Vector((seed, 2, 0))) + 0.07 * noise.noise(k * 3.4 + Vector((seed, 5, 0)))
            ph = 0.05 + e * 1.62
            x, y, z = math.sin(ph) * k.x * lump, math.sin(ph) * k.y * lump, math.cos(ph) * 0.74
            n = Vector((x, y, z))
            z += 0.10 * noise.noise(n * 2.3 + Vector((seed, 9, 1))) + 0.045 * noise.noise(n * 5.5 + Vector((0, seed, 1)))
            c = Vector(at) + Vector((x, y, z)) * q * (1 + 0.16 * max(0.0, e - 0.8) / 0.2)
            if e > 0.55:                                     # the skirt settles onto the stone, and its last ring goes under it
                low = max(on(c.x, c.y) + (0.012 if i < rows - 1 else -0.03), at[2] - 0.42 * q)      # where the rock falls away it curls in under itself instead
                c.z += (low - c.z) * ((e - 0.55) / 0.45) ** 1.3
                if low > on(c.x, c.y) + 0.02 and i == rows - 1:
                    c = Vector(at) + (c - Vector(at)) * 0.80
            row.append(c)
            far = ((c - P[-1][j]).length + math.hypot(UV[-1][j][0] - 0.5, UV[-1][j][1] - 0.5) / 2.9) if P else (Vector((c.x, c.y, 0)) - Vector((at[0], at[1], 0))).length
            tx.append((0.5 + far * 2.9 * math.cos(a), 0.5 + far * 2.9 * math.sin(a)))      # laid by the length along the surface, so a steep side does not stretch it
        P.append(row)
        UV.append(tx)
    grid(bm, P, UV, wrap=False)
    uv = bm.loops.layers.uv.verify()
    V = lambda i, j: P[i][j]
    for i in range(rows - 1):                                # the seam: the last column back to the first, its picture running straight on
        f = bm.faces.new([bm.verts.new(V(i, seg - 1)), bm.verts.new(V(i, 0)), bm.verts.new(V(i + 1, 0)), bm.verts.new(V(i + 1, seg - 1))])
        for l, (a, b) in zip(f.loops, ((i, seg - 1), (i, 0), (i + 1, 0), (i + 1, seg - 1))):
            l[uv].uv = UV[a][b]
    f = bm.faces.new([bm.verts.new(p) for p in P[0]])
    for l, t in zip(f.loops, UV[0]):
        l[uv].uv = t
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0005)


def knobby(bm, at, q, seed, knobs=15, fine=3, on=None):
    """A cauliflower coral: a dome all over blunt knobs (B1984, as on the dive reefs)."""
    r = random.Random(seed)
    b2 = bmesh.new()
    bmesh.ops.create_icosphere(b2, subdivisions=fine, radius=1.0)
    pts = []
    for i in range(knobs):
        z = 1 - 1.4 * (i + 0.5) / knobs
        a, k = i * 2.39996 + r.uniform(-0.25, 0.25), math.sqrt(max(0.0, 1 - z * z))
        pts.append((Vector((k * math.cos(a), k * math.sin(a), z)), r.uniform(0.75, 1.2)))
    under = [v for v in b2.verts if v.co.normalized().z < -0.25]
    for v in b2.verts:
        d = v.co.normalized()
        k = max(w * math.exp(-max(0.0, 2 - 2 * d.dot(c)) / (2.5 / knobs)) for c, w in pts)
        v.co = Vector(at) + Vector((d.x, d.y, max(-0.3, d.z))) * q * (0.66 + 0.40 * min(1.0, k))
        if on and d.z < 0.25:                                # its skirt settles onto the rock: cut off level, it stood clear of the stone in a jagged line
            v.co.z += (max(on(v.co.x, v.co.y) - 0.02, at[2] - 0.22 * q) - v.co.z) * min(1.0, (0.25 - d.z) / 0.4)
    low = at[2] - 0.15 * q
    under = [v for v in b2.verts if v.co.z < low] if not on else under
    bmesh.ops.delete(b2, geom=under, context='VERTS')
    b2.normal_update()
    uv, V = bm.loops.layers.uv.verify(), {v: bm.verts.new(v.co) for v in b2.verts}
    for f in b2.faces:
        g = bm.faces.new([V[v] for v in f.verts])
        a = max(range(3), key=lambda i: abs(f.normal[i]))
        for l in g.loops:
            l[uv].uv = [l.vert.co[i] * 3.0 for i in range(3) if i != a]
    b2.free()


def tuft(bm, r, at, size):
    """A tuft of seaweed: short ribbons that arch outward from one foot."""
    for k in range(9):
        a = r.uniform(0, math.tau)
        out, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
        ln, w, p, g = size * r.uniform(0.6, 1.1), size * r.uniform(0.07, 0.11), Vector(at), r.uniform(0.1, 0.7)
        P, UV = [], []
        for i in range(4):
            e = i / 3
            d = w * (0.5 + 0.9 * e) * (1 - e ** 3) + 0.003
            P.append([p - side * d, p + side * d])
            UV.append([(0.1, e), (0.9, e)])
            p = p + (out * math.sin(g + e) + Vector((0, 0, math.cos(g + e)))) * ln / 3
        grid(bm, P, UV)


def foot():
    """The rock a coral head grows on (B1984; build 3770: a coarse ball cut off in straight lines, its picture in patches, whose
    rim hung over the sand): a low, broken table of old reef with lobes and gullies, whose sides run out under the sand, and
    rubble that has come off it. One sheet from the middle outward, its picture laid by the length along it, so nothing shows a seam."""
    bm = bmesh.new()
    SEG, RINGS = 72, 30
    P, UV = [], []
    for i in range(RINGS + 1):
        t = (i / RINGS) ** 0.85
        row, tx = [], []
        for j in range(SEG):
            a = j / SEG * math.tau
            k = Vector((math.cos(a), math.sin(a), 0))
            R = 1.14 * (1 + 0.30 * noise.noise(k * 1.1 + Vector((4, 1, 7))) + 0.13 * noise.noise(k * 3.1 + Vector((1, 8, 2))))
            x, y = k.x * R * t, k.y * R * t * 0.9
            n = Vector((x, y, 0))
            edge = 0.79 + 0.12 * noise.noise(k * 2.2 + Vector((9, 3, 5)))                 # where the table breaks off
            fall = min(1.0, max(0.0, (t - edge) / (0.985 - edge)))
            fall = fall * fall * (3 - 2 * fall)
            top = 0.34 + 0.20 * noise.noise(n * 1.2 + Vector((2, 6, 1))) + 0.10 * noise.noise(n * 2.9 + Vector((5, 0, 3))) + 0.06 * noise.noise(n * 6.0) + 0.022 * noise.noise(n * 14.0)
            gully = max(0.0, 0.10 - abs(noise.noise(n * 1.7 + Vector((8, 8, 0))))) * 1.1 * min(1.0, t * 2.5)
            z = (top - gully) * (1 - fall) - 0.15 * fall + 0.05 * math.sin(fall * math.pi) * (1 + 2.2 * noise.noise(n * 4.5 + Vector((0, 4, 4))))
            z += 0.025 * math.sin(z * 40 + 4 * noise.noise(n * 2.0)) * math.sin(fall * math.pi)        # beds in its broken side
            knob = 0.10 * noise.noise(Vector((x, y, z)) * 4.6 + Vector((3, 3, 1))) + 0.045 * noise.noise(Vector((x, y, z)) * 11.0)      # its broken side stands out and back
            c = Vector((x, y, z)) + k * knob * math.sin(fall * math.pi)
            row.append(c)
            far = (c - P[-1][j]).length * 1.4 + math.hypot(*UV[-1][j]) if P else 0.0
            tx.append((far * math.cos(a), far * math.sin(a)))
        P.append(row)
        UV.append(tx)
    grid(bm, P[1:], UV[1:], wrap=False)
    uv = bm.loops.layers.uv.verify()
    def add(pts, at):
        f = bm.faces.new([bm.verts.new(q) for q in pts])
        for l, q in zip(f.loops, at):
            l[uv].uv = q
    for i in range(1, RINGS):                                # the last column back to the first, its picture running straight on
        idx = ((i, SEG - 1), (i, 0), (i + 1, 0), (i + 1, SEG - 1))
        add([P[a][b] for a, b in idx], [UV[a][b] for a, b in idx])
    for j in range(SEG):
        k = (j + 1) % SEG
        add([P[0][0], P[1][j], P[1][k]], [UV[0][0], UV[1][j], UV[1][k]])
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004)
    r = random.Random(41)
    for q in range(13):                                      # rubble about its foot, half in the sand
        a, size = q * 2.4 + r.uniform(-0.3, 0.3), r.uniform(0.035, 0.12)
        k = Vector((math.cos(a), math.sin(a), 0))
        R = 1.14 * (1 + 0.30 * noise.noise(k * 1.1 + Vector((4, 1, 7))) + 0.13 * noise.noise(k * 3.1 + Vector((1, 8, 2)))) * r.uniform(0.95, 1.16)
        b2 = bmesh.new()
        bmesh.ops.create_icosphere(b2, subdivisions=2, radius=1.0)
        V = {}
        for v in b2.verts:
            n = v.co.normalized()
            g = 1 + 0.45 * noise.noise(n * 1.4 + Vector((q * 3.1, 1, 7))) + 0.15 * noise.noise(n * 3.7 + Vector((q, 0, 0)))
            V[v] = bm.verts.new(Vector((k.x * R, k.y * R * 0.9, 0)) + Vector((n.x * g, n.y * g * 0.8, n.z * g * 0.6)) * size)
        for f in b2.faces:
            add_ = bm.faces.new([V[v] for v in f.verts])
            for l, v in zip(add_.loops, f.verts):
                l[uv].uv = (v.co.x * size * 1.4 + q * 0.37, v.co.y * size * 1.4 + v.co.z * size * 0.9)
        b2.free()
    return obj(bm, "m_reefrock")


def coral():
    """A coral head 2 m across: a thicket of rose staghorn over a rock, a lower golden one, and three boulder corals."""
    r = random.Random(17)
    stag, gold, rose, ochre, brain = (bmesh.new() for _ in range(5))
    rock = foot()
    weed = bmesh.new()

    def on(x, y):                                            # the top of the rock there
        hit, p, _, _ = rock.ray_cast(Vector((x, y, 3)), Vector((0, 0, -1)))
        return p.z if hit else -0.1
    staghorn(stag, r, (-0.14, 0.10, on(-0.14, 0.10) - 0.04), 8, 0.34, 0.030, 3, 1.15)
    staghorn(gold, r, (0.52, -0.40, on(0.52, -0.40) - 0.04), 6, 0.20, 0.022, 2, 1.25)
    for k, (x, y, q) in enumerate(((0.52, 0.28, 0.29), (-0.50, -0.20, 0.25), (-0.16, -0.46, 0.17))):
        boulder(brain, (x, y, on(x, y) - 0.10 * q), q, k * 3.1, on)
    for k, (x, y, q, where) in enumerate(((0.15, -0.48, 0.15, ochre), (-0.44, 0.44, 0.21, rose), (-0.60, 0.06, 0.13, ochre))):
        knobby(where, (x, y, on(x, y) - 0.02), q, 31 + k, on=on)
    for k in range(11):                                      # weed on the rock's sides, where it was bare stone
        t = k * 2.4 + 0.5
        x, y = math.cos(t) * r.uniform(0.84, 0.97), math.sin(t) * r.uniform(0.78, 0.87)
        if on(x, y) > 0.03:
            tuft(weed, r, (x, y, on(x, y) - 0.02), r.uniform(0.10, 0.17))
    for x, y, q in ((0.30, -0.52, 0.24), (-0.05, -0.74, 0.2), (-0.72, 0.28, 0.24), (0.12, 0.66, 0.22), (0.86, -0.02, 0.2), (0.84, -0.34, 0.2)):
        tuft(weed, r, (x, y, on(x, y) - 0.02), q)
    return join([rock, obj(stag, "m_reef_stag"), obj(gold, "m_reef_staggold"), obj(rose, "m_reef_rose"), obj(ochre, "m_reef_ochre"), obj(brain, "m_brain"), obj(weed, "m_kelpleaf", closed=False)], "Coral")


def kelp(far=False):
    """A stand of giant kelp 7 to 12 m tall: four stems with a ruffled blade at every joint, leaning together.
    With far, its light copy Kelp_Far: the same stems and blades in far fewer points, for a stand some way off."""
    RINGS, ROUND, STEPS, ACROSS = (8, 3, 3, (-1, 1)) if far else (18, 4, 7, (-1, 0, 1))
    r = random.Random(3)
    leaves, stems = bmesh.new(), bmesh.new()
    for q in range(4):
        a0 = q * 1.7 + 0.4
        x0, y0, H, ph = math.cos(a0) * 0.45, math.sin(a0) * 0.45, (11.6, 9.4, 7.4, 10.4)[q], r.uniform(0, 6.3)

        def at(z):
            t = z / H
            # B1984: the stems rise from one holdfast and part on the way up, with a lazy bend all along; they stood like four poles
            part = 0.30 + 0.70 * min(1.0, z / 2.6) ** 0.7
            bend = 0.07 + 0.25 * t
            return Vector((x0 * part + 0.9 * t * t + bend * math.sin(z * 0.9 + ph), y0 * part + 0.35 * t * t + bend * math.cos(z * 0.75 + ph), z - 0.3))
        P = []
        for k in range(RINGS + 1):
            c, w = at(H * k / RINGS), 0.030 * (1 - 0.6 * k / RINGS)
            P.append([c + Vector((math.cos(j / ROUND * math.tau) * w, math.sin(j / ROUND * math.tau) * w, 0)) for j in range(ROUND)])
        grid(stems, P, [[(j / ROUND, k) for j in range(ROUND)] for k in range(RINGS + 1)], wrap=True, tip=at(H) + Vector((0, 0, 0.05)))
        z, k = 0.8, 0
        while z < H:
            t = z / H
            a = k * 2.4 + q + r.uniform(-0.5, 0.5)
            out = Vector((math.cos(a), math.sin(a), 0))
            side = Vector((-out.y, out.x, 0))
            # B1984: giant kelp's blades are long straps, each on a gas bladder, streaming with the current; these were
            # broad flat leaves, like a houseplant's
            L, W, tw, base = r.uniform(1.5, 2.3) * (1.05 - 0.4 * t), r.uniform(0.09, 0.135), r.uniform(-1.3, 1.3), at(z)
            rise, sweep = r.uniform(0.3, 0.62) + 0.35 * max(0, 0.3 - t), r.uniform(-0.25, 0.25)
            P, UV = [], []
            droop, wave, roll = r.uniform(0.10, 0.34), r.uniform(0.05, 0.10), r.uniform(0, 6.3)
            for i in range(STEPS + 1):
                e = i / STEPS
                c = base + out * (0.10 + L * (0.84 * e - 0.30 * e * e)) + side * (sweep * L * e * e + wave * L * math.sin(5.2 * e + roll) * e) + Vector((0.46, 0.15, 0)) * L * e * e
                c += Vector((0, 0, L * (rise * e - (rise * 0.72 + 0.06) * e * e - droop * e ** 4 + 0.6 * wave * math.sin(6.5 * e + roll * 1.7) * e)))
                w = W * (math.sin(math.pi * min(1, e * 0.90 + 0.07)) ** 0.62 * (1 - 0.25 * e) + 0.02)
                turn = tw * e + 0.5 * math.sin(4.0 * e + roll)                 # the strap rolls as it streams, so its faces catch the light in turn
                d = side * math.cos(turn) + Vector((0, 0, math.sin(turn)))
                P.append([c + d * w * j + Vector((0, 0, (0.026 * math.sin(e * 24 + j * 2.1 + k) * (1 - 0.5 * e) + 0.012) * abs(j))) for j in ACROSS])
                UV.append([(j / 2 + 0.5, e) for j in ACROSS])
            grid(leaves, P, UV)
            # the bladder that floats it: a drop as long as a finger
            P = [[base + out * x + (side * math.cos(j / 3 * math.tau) + Vector((0, 0, 1)) * math.sin(j / 3 * math.tau)) * w for j in range(3)] for x, w in ((0.0, 0.012), (0.07, 0.036))]
            if not far:
                grid(stems, P, [[(j / 3, q2) for j in range(3)] for q2 in (0, 1)], wrap=True, tip=base + out * 0.15)
            z += r.uniform(0.27, 0.40) * (1.25 - 0.45 * t)
            k += 1
    # the holdfast: a knot of tough little roots gripping the bottom, which every kelp stands on
    for q in range(0 if far else 26):
        a, reach, h = q * 2.4 + r.uniform(-0.3, 0.3), r.uniform(0.20, 0.50), r.uniform(0.10, 0.34)
        o, s_ = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
        P = []
        for i in range(5):
            e = i / 4
            c = o * (0.05 + reach * e ** 1.2) + s_ * (0.05 * math.sin(5 * e + q)) + Vector((0, 0, h * (1 - e) ** 1.4 + 0.05 * math.sin(math.pi * e) - 0.05 * e))
            w = 0.026 * (1 - 0.45 * e)
            P.append([c + s_ * math.cos(j / 3 * math.tau) * w + Vector((0, 0, math.sin(j / 3 * math.tau) * w)) for j in range(3)])
        grid(stems, P, [[(j / 3, i) for j in range(3)] for i in range(5)], wrap=True, tip=P[-1][0])
    return join([obj(leaves, "m_kelpleaf", closed=False), obj(stems, "m_kelpstem")], "Kelp_Far" if far else "Kelp")


def meadow():
    """A patch of sea grass 3.8 m across, thin at its edge, all leaning with the current, with broken coral lying in it
    (B1984: wide bare sand between the sea city's buildings)."""
    r = random.Random(85)
    grass, bits = bmesh.new(), bmesh.new()
    for k in range(54):                                     # shoots in tufts, as the real plant sends them up
        a, d = r.uniform(0, math.tau), 1.75 * r.random() ** 0.58
        mid, tall = Vector((math.cos(a) * d, math.sin(a) * d, 0)), r.uniform(0.34, 0.66) * (1.15 - 0.28 * d)
        for j in range(7):
            yaw, H, w = r.uniform(0, math.tau), tall * r.uniform(0.65, 1.25), r.uniform(0.0075, 0.013)       # a blade is a ribbon 2 cm wide (5 cm read as paper wedges, build 3770)
            lean = Vector((0.55 + r.uniform(-0.35, 0.35), 0.2 + r.uniform(-0.35, 0.35), 0))
            side = Vector((math.cos(yaw), math.sin(yaw), 0)) * w
            at = mid + Vector((r.uniform(-0.09, 0.09), r.uniform(-0.09, 0.09), 0))
            P, UV = [], []
            for t in (0, 0.5, 1.0):
                c = at + Vector((0, 0, -0.12 * (1 - t))) + lean * H * 0.75 * t * t + Vector((0, 0, H * (t - 0.14 * t * t)))
                P.append([c - side * (1 - 0.8 * t * t), c + side * (1 - 0.8 * t * t)])
                UV.append([(0.3, t), (0.7, t)])
            grid(grass, P, UV)
    for k in range(8):                                      # broken branches, bleached, half in the sand
        a, d, yaw = r.uniform(0, math.tau), 1.8 * r.random() ** 0.5, r.uniform(0, math.tau)
        q, L, on = r.uniform(0.016, 0.034), r.uniform(0.10, 0.26), Vector((math.cos(yaw), math.sin(yaw), 0))
        s, c0 = Vector((-on.y, on.x, 0)), Vector((math.cos(a) * d, math.sin(a) * d, q * 0.35))
        P = [[c0 + on * L * (x - 0.5) + (s * math.cos(j / 5 * math.tau) + Vector((0, 0, 1)) * math.sin(j / 5 * math.tau)) * q * g for j in range(5)] for x, g in ((0, 0.5), (0.5, 1.0), (0.94, 0.8))]
        grid(bits, P, [[(j / 5, x * L * 3) for j in range(5)] for x in (0, 0.5, 0.94)], wrap=True, tip=c0 + on * L * 0.54)
    return join([obj(grass, "m_seagrass", closed=False), obj(bits, "m_seashell")], "SeaMeadow")


def litter():
    """What the current leaves on open sand, in a patch 4 m across: pebbles, ribbed shells and broken coral (B1984)."""
    r = random.Random(86)
    stone, shell, bits = bmesh.new(), bmesh.new(), bmesh.new()
    for k in range(46):
        a, d, yaw = r.uniform(0, math.tau), 2.0 * r.random() ** 0.55, r.uniform(0, math.tau)
        at, on = Vector((math.cos(a) * d, math.sin(a) * d, 0)), Vector((math.cos(yaw), math.sin(yaw), 0))
        s = Vector((-on.y, on.x, 0))
        if k % 2 == 0:                                      # a pebble, a third of it in the sand
            q = r.uniform(0.03, 0.06) * (2.4 if k % 14 == 0 else 1)
            g = r.uniform(0.55, 0.9)
            P = [[at + Vector((0, 0, q * 0.3 * z)) + (on * math.cos(j / 6 * math.tau) + s * math.sin(j / 6 * math.tau) * g) * q * w * r.uniform(0.9, 1.1) for j in range(6)] for z, w in ((-1, 1.0), (0.6, 0.95), (1.5, 0.55))]
            grid(stone, P, [[(j / 6, i * 0.3) for j in range(6)] for i in range(3)], wrap=True, tip=at + Vector((0, 0, q * 0.52)))
        elif k % 4 == 1:                                    # half a clam shell, ribs fanning from the hinge
            q = r.uniform(0.045, 0.08)
            P = [[at + (on * math.cos(j / 8 * math.pi) + s * math.sin(j / 8 * math.pi) * 1.15) * q * t + Vector((0, 0, q * 0.42 * (1 - t * t) + 0.004 * (j % 2) * t)) for j in range(9)] for t in (0.08, 0.55, 1.0)]
            grid(shell, P, [[(j / 8, t) for j in range(9)] for t in (0.08, 0.55, 1.0)])
        else:                                               # a broken branch
            q, L = r.uniform(0.014, 0.028), r.uniform(0.09, 0.22)
            c0 = at + Vector((0, 0, q * 0.4))
            P = [[c0 + on * L * (x - 0.5) + (s * math.cos(j / 5 * math.tau) + Vector((0, 0, 1)) * math.sin(j / 5 * math.tau)) * q * g for j in range(5)] for x, g in ((0, 0.5), (0.5, 1.0), (0.94, 0.8))]
            grid(bits, P, [[(j / 5, x * L * 3) for j in range(5)] for x in (0, 0.5, 0.94)], wrap=True, tip=c0 + on * L * 0.54)
    return join([obj(stone, "m_reefrock"), obj(shell, "m_seashell", closed=False), obj(bits, "m_seashell")], "SeaLitter")


def outcrop():
    """What gathers at the foot of a rock or a column on the sea floor, 1.5 m across and under knee high: a few stones half in the
    sand, tube sponges, a small branch coral, knobs of coral and weed (B1984: rocks and columns stood on bare sand with
    nothing at their feet, as if set down an hour ago)."""
    r = random.Random(88)
    stone, rose, ochre, stag, weed = bmesh.new(), bmesh.new(), bmesh.new(), bmesh.new(), bmesh.new()
    uv = stone.loops.layers.uv.verify()
    rocks = ((0.0, 0.05, 0.34, 3), (0.42, -0.14, 0.20, 2), (-0.40, -0.10, 0.23, 2), (0.16, -0.40, 0.13, 2), (-0.20, 0.42, 0.15, 2), (0.66, 0.16, 0.09, 1), (-0.66, 0.16, 0.10, 1), (-0.12, -0.56, 0.07, 1), (0.48, 0.42, 0.11, 1))
    for k, (x, y, q, fine) in enumerate(rocks):
        b2, turn, flat, slim = bmesh.new(), r.uniform(0, math.tau), r.uniform(0.55, 0.75), r.uniform(0.7, 0.95)
        bmesh.ops.create_icosphere(b2, subdivisions=fine, radius=1.0)
        for v in b2.verts:
            n = v.co.normalized()
            g = 1 + 0.42 * noise.noise(n * 1.3 + Vector((k * 3.7, 1, 7))) + 0.16 * noise.noise(n * 3.6 + Vector((k, 0, 0)))
            c = Vector((n.x * g, n.y * g * slim, max(-0.35, n.z * g * flat)))
            v.co = Vector((x, y, 0.02)) + Matrix.Rotation(turn, 3, 'Z') @ c * q
        b2.normal_update()
        V = {v: stone.verts.new(v.co) for v in b2.verts}
        for f in b2.faces:
            a, g = max(range(3), key=lambda i: abs(f.normal[i])), stone.faces.new([V[v] for v in f.verts])
            for l in g.loops:
                l[uv].uv = [l.vert.co[i] * 2.2 + k * 0.37 for i in range(3) if i != a]
        b2.free()
    rock = obj(stone, "m_reefrock")

    def on(x, y):
        hit, p, _, _ = rock.ray_cast(Vector((x, y, 3)), Vector((0, 0, -1)))
        return max(0.0, p.z) if hit else 0.0
    for k in range(15):                                     # tube sponges in two clumps, each tube leaning out from the middle of its clump
        mid, n = (Vector((0.20, 0.06, 0)), k) if k < 9 else (Vector((-0.43, -0.02, 0)), k - 9)
        a, d = n * 2.4, 0.045 * math.sqrt(n) * (1 if k < 9 else 0.8)
        x, y, h = mid.x + math.cos(a) * d, mid.y + math.sin(a) * d, (0.21 - 0.5 * d) * r.uniform(0.6, 1.1) * (1 if k < 9 else 0.66)
        q, z = h * 0.15 + 0.012, on(x, y) - 0.03
        lean, turn, P = Vector((math.cos(a) * d * 3.2 + 0.08, math.sin(a) * d * 3.2, 1)).normalized(), r.uniform(-0.12, 0.12), []
        for t, w in ((0, 0.62), (0.35, 0.95), (0.75, 1.2), (1.0, 1.0), (1.0, 0.62), (0.62, 0.5)):      # swelling up to an open mouth, whose lip turns in
            c = Vector((x, y, z)) + lean * (h + 0.03) * t + Vector((turn * h * math.sin(3 * t), turn * h * t * t, 0))
            P.append([c + Vector((math.cos(j / 7 * math.tau), math.sin(j / 7 * math.tau), 0)) * q * w * (1 + 0.35 * noise.noise(Vector((j * 1.3, t * 4, k)))) for j in range(7)])
        grid(ochre, P, [[(j / 7 * 0.5, i * 0.14 + k * 0.2) for j in range(7)] for i in range(6)], wrap=True, tip=Vector((x, y, z)) + lean * h * 0.55)
    staghorn(stag, r, (-0.10, 0.16, on(-0.10, 0.16) - 0.02), 5, 0.12, 0.012, 2, 1.15)
    for k, (x, y, q, where) in enumerate(((0.02, -0.16, 0.10, rose), (0.44, -0.18, 0.08, ochre), (-0.30, -0.20, 0.07, rose))):
        knobby(where, (x, y, on(x, y) - 0.02), q, 51 + k, 11, 2, on=on)
    for x, y, q in ((-0.22, 0.02, 0.17), (0.56, -0.02, 0.15), (0.06, -0.52, 0.17), (-0.58, -0.02, 0.19), (0.20, 0.42, 0.20), (-0.34, 0.46, 0.15), (0.74, 0.28, 0.13)):
        tuft(weed, r, (x, y, on(x, y) - 0.02), q)
    return join([rock, obj(rose, "m_reef_rose"), obj(stag, "m_reef_stag"), obj(ochre, "m_reef_ochre"), obj(weed, "m_kelpleaf", closed=False)], "SeaOutcrop")


def lighter(o, share):
    """The far copy <name>_Far: the same model in `share` of its triangles, for Unity's far level of detail."""
    f = bpy.data.objects.new(o.name + "_Far", o.data.copy())
    bpy.context.scene.collection.objects.link(f)
    m = f.modifiers.new("far", 'DECIMATE')
    m.ratio = share
    bpy.context.view_layer.update()
    f.data = bpy.data.meshes.new_from_object(f.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    f.modifiers.clear()
    f.data.name = f.name
    print("RESULT far", f.name, "tris", sum(len(p.vertices) - 2 for p in f.data.polygons))
    return f


BEACH = 0.083                                               # how steeply Driftwood Cove's sand rises, in meters a meter


def lay(o, bow=0.0):
    """Bends a flat strip into an arc and tips it to the beach's slope, so that it lies on the sand along both edges."""
    for v in o.data.vertices:
        v.co.y += bow * (v.co.x ** 2 - 1.6)
        v.co.z += BEACH * v.co.y
    return o


def wrack():
    """What a high tide leaves along a beach, a strip 4 m long and about a meter wide: dried kelp straps in heaps, their
    stems, shells, pebbles and bits of stick (B1984: Driftwood Cove's clean, bare sand). It lies along x, bowed down the
    beach in the middle as the last wash left it, on sand that rises toward +y (see lay())."""
    r = random.Random(87)
    strap, stem, stone, shell = bmesh.new(), bmesh.new(), bmesh.new(), bmesh.new()
    heaps = [(-1.6, 0.05, 0.30), (-0.75, -0.08, 0.5), (0.3, 0.06, 0.38), (1.15, -0.02, 0.55), (1.75, 0.08, 0.26)]
    def over(x, y):                                         # how deep the heap lies there
        return sum(0.085 * q * math.exp(-((x - a) / (0.9 * q)) ** 2 - ((y - b) / (0.45 * q)) ** 2) for a, b, q in heaps)
    for k in range(92):
        a, b, q = heaps[r.choices(range(5), [h[2] for h in heaps])[0]] if k % 5 else (r.uniform(-2, 2), 0.0, 0.5)
        x, y = a + r.gauss(0, 0.62 * q), b + r.gauss(0, 0.34 * q)
        yaw, L, w = r.gauss(0, 0.75) + (math.pi if k % 2 else 0), r.uniform(0.25, 0.8), r.uniform(0.014, 0.034)
        bend, lift, P, UV = r.uniform(-1.6, 1.6), r.uniform(0.006, 0.03), [], []
        for i in range(6):
            t = i / 5
            on = Vector((math.cos(yaw), math.sin(yaw), 0))
            c = Vector((x, y, over(x, y) * r.uniform(0.75, 1.1) + lift * math.sin(math.pi * t) + 0.004))
            roll = Vector((-on.y, on.x, 0.5 * math.sin(7 * t + k)))
            g = w * math.sin(math.pi * min(1, 0.12 + 0.88 * t)) ** 0.6 + 0.003
            P.append([c - roll * g, c + roll * g])
            UV.append([(0.25, t), (0.75, t)])
            x, y, yaw = x + on.x * L / 5, y + on.y * L / 5, yaw + bend / 5
        up = (P[1][0] - P[0][0]).cross(P[0][1] - P[0][0]).z
        grid(strap, P if up < 0 else [row[::-1] for row in P], UV)
    for k in range(13):                                     # stems, and sticks off the driftwood
        yaw, L, q = r.gauss(0, 0.6), r.uniform(0.25, 0.7), r.uniform(0.006, 0.013)
        on = Vector((math.cos(yaw), math.sin(yaw), 0))
        s, c = Vector((-on.y, on.x, 0)), Vector((r.uniform(-1.9, 1.9), r.gauss(0, 0.2), 0))
        c.z = over(c.x, c.y) + q * 0.8
        P = [[c + on * L * (t - 0.5) + s * 0.05 * math.sin(3 * t + k) + (s * math.cos(j / 5 * math.tau) + Vector((0, 0, 1)) * math.sin(j / 5 * math.tau)) * q * g for j in range(5)] for t, g in ((0, 0.9), (0.5, 1.0), (0.96, 0.7))]
        grid(stem, P, [[(j / 5, t * 3) for j in range(5)] for t in (0, 0.5, 1)], wrap=True, tip=c + on * L * 0.52)
    for k in range(40):
        at = Vector((r.uniform(-2, 2), r.gauss(-0.05, 0.34), 0))
        yaw = r.uniform(0, math.tau)
        on = Vector((math.cos(yaw), math.sin(yaw), 0))
        s = Vector((-on.y, on.x, 0))
        if k % 5 < 3:
            q, g = r.uniform(0.012, 0.034), r.uniform(0.6, 0.95)
            P = [[at + Vector((0, 0, q * 0.3 * z)) + (on * math.cos(j / 6 * math.tau) + s * math.sin(j / 6 * math.tau) * g) * q * v for j in range(6)] for z, v in ((-1, 1.0), (0.6, 0.95), (1.5, 0.55))]
            grid(stone, P, [[(j / 6, i * 0.3) for j in range(6)] for i in range(3)], wrap=True, tip=at + Vector((0, 0, q * 0.52)))
        else:
            q = r.uniform(0.018, 0.038)
            P = [[at + (on * math.cos(j / 8 * math.pi) + s * math.sin(j / 8 * math.pi) * 1.15) * q * t + Vector((0, 0, q * 0.42 * (1 - t * t) + 0.003 * (j % 2) * t)) for j in range(9)] for t in (0.08, 0.55, 1.0)]
            grid(shell, P, [[(j / 8, t) for j in range(9)] for t in (0.08, 0.55, 1.0)])
    return lay(join([obj(strap, "c_wrack", closed=False), obj(stem, "c_wrack"), obj(stone, "m_reefrock"), obj(shell, "m_seashell", closed=False)], "SeaWrack"), bow=0.11)


def scatter():
    """Shells, pebbles and scraps of weed as the wash drops them over bare sand, 3.4 m by 2 m, thickest in the middle
    (B1984: between its lines of weed the cove's beach was empty). It lies on the beach's slope, as wrack() does."""
    r = random.Random(1444)
    strap, stone, shell = bmesh.new(), bmesh.new(), bmesh.new()
    for k in range(64):
        at = Vector((max(-1.7, min(1.7, r.gauss(0, 0.75))), max(-1, min(1, r.gauss(0, 0.42))), 0))
        yaw = r.uniform(0, math.tau)
        on = Vector((math.cos(yaw), math.sin(yaw), 0))
        s = Vector((-on.y, on.x, 0))
        if k % 8 < 3:                                       # pebbles
            q, g = r.uniform(0.010, 0.030), r.uniform(0.6, 0.95)
            P = [[at + Vector((0, 0, q * 0.3 * z)) + (on * math.cos(j / 6 * math.tau) + s * math.sin(j / 6 * math.tau) * g) * q * v for j in range(6)] for z, v in ((-1, 1.0), (0.6, 0.95), (1.5, 0.55))]
            grid(stone, P, [[(j / 6, i * 0.3) for j in range(6)] for i in range(3)], wrap=True, tip=at + Vector((0, 0, q * 0.52)))
        elif k % 8 < 6:                                     # cockles and scallops, domed, with a ribbed edge
            q = r.uniform(0.016, 0.046)
            P = [[at + (on * math.cos(j / 10 * math.pi) + s * math.sin(j / 10 * math.pi) * 1.15) * q * t + Vector((0, 0, q * 0.42 * (1 - t * t) + 0.07 * q * (j % 2) * t)) for j in range(11)] for t in (0.08, 0.55, 1.0)]
            grid(shell, P, [[(j / 10, t) for j in range(11)] for t in (0.08, 0.55, 1.0)])
        elif k % 8 == 6:                                    # razor shells, half a tube
            q, g = r.uniform(0.045, 0.075), r.uniform(0.008, 0.011)
            P = [[at + on * q * t + s * g * math.cos(j / 4 * math.pi) + Vector((0, 0, g * 0.8 * math.sin(j / 4 * math.pi))) for j in range(5)] for t in (-1, 1)]
            grid(shell, P, [[(j / 4, t) for j in range(5)] for t in (0, 1)])
        else:                                               # a scrap of kelp
            L, g = r.uniform(0.10, 0.26), r.uniform(0.010, 0.022)
            P = [[at + on * L * (t - 0.5) + s * (0.25 * L * math.sin(2.6 * t) + e * g * (0.35 + math.sin(math.pi * t))) + Vector((0, 0, 0.004 + 0.012 * math.sin(math.pi * t) + 0.004 * e)) for e in (-1, 1)] for t in (0, 0.33, 0.67, 1)]
            up = (P[1][0] - P[0][0]).cross(P[0][1] - P[0][0]).z
            grid(strap, P if up < 0 else [row[::-1] for row in P], [[(0.25, t), (0.75, t)] for t in (0, 0.33, 0.67, 1)])
    return lay(join([obj(strap, "c_wrack", closed=False), obj(stone, "m_reefrock"), obj(shell, "m_seashell", closed=False)], "ShellScatter"))


def export(o, *more):
    bpy.ops.object.select_all(action='DESELECT')
    for q in (o, *more):
        q.select_set(True)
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
C, K, F, M, L, O, W, T = coral(), kelp(), kelp(far=True), meadow(), litter(), outcrop(), wrack(), scatter()
export(C, lighter(C, 0.35))
export(K, F)
export(M)
export(L)
export(O, lighter(O, 0.2))
export(W)
export(T)
if PREVIEW:
    F.hide_render = True
    M.location = (0.6, -1.5, 0)
    preview(C, K)
