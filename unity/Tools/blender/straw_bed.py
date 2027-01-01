"""Loose straw bedding for the barn stalls: an uneven bed, banked up against the walls and thin at the gate, with single
straws lying on top. It took the place of a flat square mat with four flat slabs on it (B1984).

    python3 -I Tools/blender/straw_bed.py Assets/Ranch/Art            lays it in the barn and wing models as they are
    python3 -I Tools/blender/straw_bed.py Assets/Ranch/Art texture    paints Textures/straw_bed_diff.jpg and _nor.jpg

build_env.py and build_barn_wing.py call lay() themselves, so a rebuild gives the same beds.
Material: straw_bed (materials.json). One tile of the picture is 1 m, so a straw in it is 2 to 5 mm wide.
"""
import math, os, random, sys

GATE = 1.5                  # the gate is the first 1.5 m of a stall's front
FLOOR = 0.2
# pale spots of the picture (top left is 0, 1), for the color of the single straws
PALE = [(0.28, 0.739), (0.92, 0.532), (0.967, 0.789), (0.07, 0.589), (0.843, 0.03), (0.576, 0.934), (0.614, 0.992), (0.607, 0.644), (0.369, 0.706), (0.226, 0.771), (0.161, 0.307), (0.851, 0.849), (0.702, 0.459), (0.385, 0.972), (0.62, 0.003), (0.963, 0.944), (0.081, 0.673), (0.011, 0.549), (0.02, 0.336), (0.954, 0.198)]


def noise(seed):
    """Smooth value noise, about -1 to 1."""
    rnd = random.Random(seed)
    g = {}

    def at(i, j):
        if (i, j) not in g:
            g[i, j] = random.Random(f"{seed}/{i}/{j}").uniform(-1, 1)
        return g[i, j]

    def f(x, y):
        i, j = math.floor(x), math.floor(y)
        a, b = x - i, y - j
        a, b = a * a * (3 - 2 * a), b * b * (3 - 2 * b)
        return (at(i, j) * (1 - a) + at(i + 1, j) * a) * (1 - b) + (at(i, j + 1) * (1 - a) + at(i + 1, j + 1) * a) * b
    return f


def smooth(t):
    t = max(0.0, min(1.0, t))
    return t * t * (3 - 2 * t)


def height(u, v, depth, width, n):
    """Top of the straw over the floor, u meters in from the front and v along it."""
    h = 0.062 + 0.022 * n(u * 1.3, v * 1.3) + 0.012 * n(u * 4.1 + 9, v * 4.1)
    near = min(depth - u, v, width - v)
    bank = 0.15 * smooth(1 - near / 0.55) * (0.75 + 0.35 * n(u * 1.9 + 30, v * 1.9))
    if v > GATE:
        bank = max(bank, 0.07 * smooth(1 - u / 0.35))
    h += bank
    # trodden thin toward the gate
    door = smooth((GATE + 0.25 - v) / 0.3)
    return h * (1 - door * (1 - smooth(u / 0.7)) * 0.97) + 0.004


def lay(ob, beds):
    """beds: (corner, in, along, depth, width, seed); corner is the front corner at the gate, in and along are unit XY vectors."""
    import bpy
    from mathutils import Vector
    verts, faces, uvs, soft = [], [], [], []
    for corner, ind, along, depth, width, seed in beds:
        n, rnd = noise(seed), random.Random(seed)
        flip = ind[0] * along[1] - ind[1] * along[0] < 0
        nu, nv = max(4, round(depth / 0.17)), max(4, round(width / 0.17))

        def put(u, v, z):
            return (corner[0] + ind[0] * u + along[0] * v, corner[1] + ind[1] * u + along[1] * v, FLOOR + z)
        base = len(verts)
        for i in range(nu + 1):
            for j in range(nv + 1):
                u, v = depth * i / nu, width * j / nv
                z = height(u, v, depth, width, n)
                if i == 0 and v < GATE:
                    u += 0.09 * n(v * 5, 3.3) - 0.07          # a ragged edge, spilling a little way under the gate
                elif 0 < i < nu and 0 < j < nv:
                    u, v = u + rnd.uniform(-0.03, 0.03), v + rnd.uniform(-0.03, 0.03)
                verts.append(put(u, v, z))
        turn = rnd.uniform(0, 6.28)
        cu, su = math.cos(turn), math.sin(turn)

        def uv(p):
            return (p[0] * cu - p[1] * su, p[0] * su + p[1] * cu)
        for i in range(nu):
            for j in range(nv):
                a = base + i * (nv + 1) + j
                q = [a, a + nv + 1, a + nv + 2, a + 1]
                q = q[::-1] if flip else q
                faces.append(q)
                uvs.append([uv(verts[k]) for k in q])
                soft.append(True)
        for _ in range(230):                                  # single straws
            u, v = rnd.uniform(0.02, depth - 0.12), rnd.uniform(0.1, width - 0.1)
            if rnd.random() < 0.18:
                u, v = rnd.uniform(-0.3, 0.3), rnd.uniform(0.12, GATE - 0.15)     # blown out past the gate
            a, half, w = rnd.uniform(0, 6.28), rnd.uniform(0.05, 0.13), rnd.uniform(0.0018, 0.003)
            du, dv = math.cos(a), math.sin(a)
            tip = rnd.uniform(-0.01, 0.03)
            ends = []
            for s in (-1, 1):
                eu, ev = u + s * du * half, v + s * dv * half
                ev = max(0.06, min(width - 0.06, ev))
                eu = min(depth - 0.05, eu)
                z = (height(max(eu, 0), ev, depth, width, n) if eu > 0 else 0.0) + 0.008 + (tip if s > 0 else 0)
                ends.append((eu, ev, z))
            k = len(verts)
            (ax, ay, az), (bx, by, bz) = ends
            px, py = -dv * w, du * w
            verts += [put(ax + px, ay + py, az), put(ax - px, ay - py, az), put(bx - px, by - py, bz), put(bx + px, by + py, bz)]
            q = [k, k + 1, k + 2, k + 3]
            p = [Vector(verts[c]) for c in q]
            if (p[1] - p[0]).cross(p[2] - p[0]).z < 0:
                q = q[::-1]
            faces.append(q)
            x, y = rnd.choice(PALE)
            uvs.append([(x - .003, y - .003), (x + .003, y - .003), (x + .003, y + .003), (x - .003, y + .003)])
            soft.append(False)
    me = bpy.data.meshes.new("straw")
    me.from_pydata(verts, [], faces)
    layer = me.uv_layers.new(name=ob.data.uv_layers[0].name if ob.data.uv_layers else "UVMap")
    for p, c, s in zip(me.polygons, uvs, soft):
        p.use_smooth = s
        for l, t in zip(p.loop_indices, c):
            layer.data[l].uv = t
    me.materials.append(bpy.data.materials.get("straw_bed") or bpy.data.materials.new("straw_bed"))
    straw = bpy.data.objects.new("straw", me)
    bpy.context.scene.collection.objects.link(straw)
    bpy.ops.object.select_all(action='DESELECT')
    straw.select_set(True)
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.join()
    return len(faces)


def barn_beds():
    """The barn's six stalls (build_env.py): the aisle's posts at x 2.2, the walls inside at 5.31."""
    return [((s * 2.2, y0 + 0.04), (s, 0), (0, 1), 3.11, 3.92, f"barn{s}{y0}") for s in (-1, 1) for y0 in (-6.0, -2.0, 2.0)]


def wing_beds(name):
    """A wing's four stalls (build_barn_wing.py): the front at y -3.3, the back wall's boards at -0.17."""
    return [((-7.8 + 3.9 * i + 0.04, -3.3), (0, 1), (1, 0), 3.13, 3.82, f"{name}{i}") for i in range(4)]


def relay(art):
    """Swaps the bedding in the models as they stand, and changes nothing else in them."""
    import bpy, bmesh
    here = os.path.dirname(os.path.abspath(__file__))
    src = open(os.path.join(here, "build_env.py"), encoding="utf-8").read()
    sys.argv = [sys.argv[0], "--", art]
    g = {"__file__": os.path.join(here, "build_env.py")}
    exec(compile(src.split("# ------------------------------------------------------------------ barn\n")[0], "build_env.py", "exec"), g)
    for name in ("Barn", "BarnOpen", "BarnRundown", "BarnRundownOpen", "BarnWingA", "BarnWingB"):
        g["clear"]()
        for mt in list(bpy.data.materials):
            bpy.data.materials.remove(mt)
        bpy.ops.import_scene.fbx(filepath=os.path.join(g["MODELS"], name + ".fbx"))
        ob = [o for o in bpy.context.selected_objects if o.type == 'MESH'][0]
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        if ob.data.has_custom_normals:
            bpy.ops.mesh.customdata_custom_splitnormals_clear()
        bm = bmesh.new()
        bm.from_mesh(ob.data)
        mats = [m.name.split(".")[0] for m in ob.data.materials]
        seen, gone, parts = set(), [], 0
        for f in bm.faces:
            if f in seen:
                continue
            part, todo = [], [f]
            seen.add(f)
            while todo:
                a = todo.pop()
                part.append(a)
                for e in a.edges:
                    for b in e.link_faces:
                        if b not in seen:
                            seen.add(b)
                            todo.append(b)
            top = max(v.co.z for p in part for v in p.verts)
            if mats[part[0].material_index] == "straw_bed":
                gone += part
            elif mats[part[0].material_index] == "hay" and top < FLOOR + 0.2:
                xs, ys = [v.co.x for p in part for v in p.verts], [v.co.y for p in part for v in p.verts]
                if max(xs) - min(xs) > 0.7 and max(ys) - min(ys) > 0.7:
                    gone += part
                    parts += 1
        bmesh.ops.delete(bm, geom=gone, context='FACES')
        bm.to_mesh(ob.data)
        bm.free()
        added = lay(ob, wing_beds(name) if "Wing" in name else barn_beds())
        print("RESULT", name, "flat parts out", parts, "straw faces in", added)
        g["export"]([ob], name)


def texture(art):
    import numpy as np
    from PIL import Image, ImageDraw, ImageFilter
    S, K = 1024, 2
    N = S * K
    rnd = random.Random(1984)
    im, hi = Image.new("RGB", (N, N), (38, 29, 17)), Image.new("L", (N, N), 0)
    d, e = ImageDraw.Draw(im), ImageDraw.Draw(hi)
    tones = [(204, 176, 122), (190, 160, 106), (216, 194, 146), (176, 146, 96), (152, 122, 78), (196, 174, 130), (182, 160, 110)]
    count = 15000
    for i in range(count):
        t = i / count
        a, half = rnd.uniform(0, 6.28), rnd.uniform(30, 190) * K / 2
        x, y, w = rnd.uniform(0, N), rnd.uniform(0, N), rnd.uniform(1.8, 4.6) * K
        bend = rnd.uniform(-.12, .12) * half
        ux, uy = math.cos(a), math.sin(a)
        line = [(x - ux * half, y - uy * half), (x - uy * bend, y + ux * bend), (x + ux * half, y + uy * half)]
        light = (0.45 + 0.55 * t ** .7) * rnd.uniform(.86, 1.16)
        c = tuple(int(min(255, k * light)) for k in rnd.choice(tones))
        level = int(40 + 200 * t)
        for ox in (-N, 0, N):
            for oy in (-N, 0, N):
                if not (-half - 20 < x + ox < N + half + 20 and -half - 20 < y + oy < N + half + 20):
                    continue
                p = [(q + ox, r + oy) for q, r in line]
                d.line([(q + 1 * K, r + 1 * K) for q, r in p], fill=tuple(int(k * .48) for k in c), width=int(w + 1 * K))
                d.line(p, fill=tuple(int(k * .84) for k in c), width=int(w))
                d.line(p, fill=c, width=max(1, int(w * .62)))
                d.line([(q - .8 * K, r - .8 * K) for q, r in p], fill=tuple(min(255, int(k * 1.14)) for k in c), width=max(1, int(w * .22)))
                e.line(p, fill=max(0, level - 25), width=int(w))
                e.line(p, fill=level, width=max(1, int(w * .55)))
    tex = os.path.join(art, "Textures")
    im.resize((S, S), Image.LANCZOS).save(os.path.join(tex, "straw_bed_diff.jpg"), quality=90)
    big = Image.new("L", (N + 64, N + 64))
    for ox in (-N, 0, N):
        for oy in (-N, 0, N):
            big.paste(hi, (32 + ox, 32 + oy))
    h = np.asarray(big.filter(ImageFilter.GaussianBlur(2.2)).crop((32, 32, 32 + N, 32 + N)).resize((S, S), Image.BOX), float) / 255
    dx, dy = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * 2.4, (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * 2.4
    nrm = np.dstack([-dx, dy, np.ones_like(h)])
    nrm /= np.linalg.norm(nrm, axis=2, keepdims=True)
    Image.fromarray(((nrm * .5 + .5) * 255).astype("uint8")).save(os.path.join(tex, "straw_bed_nor.jpg"), quality=92)
    print("RESULT straw mean", np.asarray(im).reshape(-1, 3).mean(0).round())


if __name__ == "__main__":
    (texture if sys.argv[2:] == ["texture"] else relay)(os.path.abspath(sys.argv[1]))
