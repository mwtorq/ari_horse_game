"""Stones and ores to gather: native copper at Copper Pond (B1691) and granite, limestone, slate and flint from the Old
Quarry (B1682). Run with bpy (Blender as a module):

    python build_stones.py -- unity/Assets [--icons] [--preview out.png]

Writes Economy/Art/Models/Gather<Name>.fbx, their textures (stone_*.jpg) and stone_materials.json, and with --icons the
backpack pictures in Economy/Resources/Icons. Everything is made here from noise and simple solids: no outside art.
The texture, mesh, camera and export helpers are build_dive.py's, read from its source, since that file builds the sea
finds as it is imported.
"""
import os

_src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "build_dive.py")).read()
exec(_src[:_src.index("# ------------------------------------------------------------------ the finds")])
exec(_src[_src.index("def export(o):"):_src.index("\ntextures()\nmaterials()\n")])
rnd = random.Random(1682)


def stone_textures():
    n = 256
    # granite: gray feldspar with pink grains, black mica and white quartz specks
    g = mix((0.52, 0.50, 0.49), (0.66, 0.55, 0.50), field(n, 26, 1, 2))
    g = mix(g, (0.12, 0.12, 0.13), (field(n, 44, 2, 1) > 0.70).astype(np.float32) * 0.9)
    g = mix(g, (0.86, 0.85, 0.83), (field(n, 40, 3, 1) > 0.74).astype(np.float32) * 0.8)
    save("stone_granite_diff", g)
    # limestone: pale cream in beds, with small darker pits
    l = mix((0.80, 0.74, 0.62), (0.68, 0.61, 0.49), field(n, 3, 4, 4, 1.0, 5.0))
    save("stone_limestone_diff", mix(l, (0.45, 0.39, 0.30), np.clip(field(n, 30, 5, 2) * 3.2 - 2.3, 0, 1) * 0.7))
    # slate: blue-gray, streaked along the split
    save("stone_slate_diff", mix((0.23, 0.26, 0.31), (0.36, 0.39, 0.43), field(n, 4, 6, 5, 1.0, 6.0)))
    # flint: near-black glass with paler clouds; its rind is chalk
    save("stone_flint_diff", mix((0.09, 0.09, 0.11), (0.26, 0.25, 0.25), np.clip(field(n, 5, 7, 3) * 1.8 - 0.8, 0, 1)))
    save("stone_chalk_diff", mix((0.86, 0.83, 0.76), (0.66, 0.60, 0.50), field(n, 9, 8, 4)))
    # native copper: red-orange metal, tarnished brown in the hollows, green where the water has been at it
    c = mix((0.88, 0.46, 0.25), (0.42, 0.20, 0.12), np.clip(field(n, 10, 9, 4) * 1.7 - 0.6, 0, 1))
    save("stone_copper_diff", mix(c, (0.25, 0.56, 0.46), np.clip(field(n, 6, 10, 4) * 4.0 - 2.5, 0, 1) * 0.9))
    save("stone_rough_nor", normal_of(field(n, 14, 11, 4), 5.0))


def stone_materials():
    spec("stone_granite", "stone_granite_diff", "stone_rough_nor", smooth=0.22)
    spec("stone_limestone", "stone_limestone_diff", "stone_rough_nor", smooth=0.06)
    spec("stone_slate", "stone_slate_diff", "stone_rough_nor", smooth=0.28)
    spec("stone_flint", "stone_flint_diff", smooth=0.72)
    spec("stone_chalk", "stone_chalk_diff", "stone_rough_nor", smooth=0.04)
    spec("stone_copper", "stone_copper_diff", "stone_rough_nor", smooth=0.55, metal=0.3, emit=0.22)              # a little glow, or it goes black under water


def block(name, size, seed, material, chip=0.10):
    """A split block of stone: a box with worn, uneven faces and knocked-off corners, mapped face by face."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.subdivide_edges(bm, edges=bm.edges[:], cuts=3, use_grid_fill=True)
    off = Vector((seed * 2.3, seed * 1.1, seed * 0.7))
    for v in bm.verts:
        c = v.co.copy()
        corner = max(0.0, sum(abs(q) for q in c) - 1.05)                        # cut the corners and edges back a little
        c -= c.normalized() * corner * 0.45
        c += Vector((noise.noise(c * 2.2 + off), noise.noise(c * 2.2 + off * 1.7), noise.noise(c * 2.2 - off))) * chip
        v.co = Vector((c.x * size[0], c.y * size[1], c.z * size[2]))
    bm.normal_update()
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        k = max(range(3), key=lambda i: abs(f.normal[i]))
        a, b = [i for i in range(3) if i != k]
        for l in f.loops:
            l[uv].uv = (l.vert.co[a] * 2.6 + seed * 0.13, l.vert.co[b] * 2.6)
    return obj(name, bm, material, smooth=False)


def granite():
    return join([put(block("g0", (0.42, 0.34, 0.30), 1, "stone_granite"), (-0.12, 0.05, 0.13), (0.05, 0.0, 0.3)),
                 put(block("g1", (0.30, 0.28, 0.24), 2, "stone_granite"), (0.27, -0.10, 0.10), (0.1, 0.12, 1.0)),
                 put(block("g2", (0.24, 0.20, 0.18), 3, "stone_granite"), (-0.02, 0.02, 0.36), (0.1, -0.08, 0.9)),
                 put(block("g3", (0.14, 0.12, 0.10), 4, "stone_granite"), (0.02, -0.33, 0.04), (0.3, 0.2, 0.4))], "GatherGranite")


def limestone():
    return join([put(block("l0", (0.52, 0.34, 0.17), 5, "stone_limestone", 0.06), (0.0, 0.05, 0.08), (0.02, 0.03, 0.15)),
                 put(block("l1", (0.44, 0.30, 0.15), 6, "stone_limestone", 0.06), (0.04, 0.04, 0.24), (0.03, -0.03, -0.25)),
                 put(block("l2", (0.28, 0.24, 0.14), 7, "stone_limestone", 0.06), (-0.30, -0.24, 0.06), (0.1, 0.05, 0.8))], "GatherLimestone")


def slate():
    out = []
    for k in range(6):
        a = 0.35 * math.sin(k * 2.1)
        s = 1.0 - 0.07 * k
        out.append(put(block("s%d" % k, (0.50 * s, 0.36 * s, 0.035), 10 + k, "stone_slate", 0.05),
                       (0.03 * math.sin(k * 1.7), 0.03 * math.cos(k * 2.3), 0.025 + 0.042 * k), (0.02 * math.sin(k), 0.02 * math.cos(k), a)))
    out.append(put(block("s8", (0.40, 0.30, 0.03), 20, "stone_slate", 0.05), (0.34, -0.10, 0.16), (0.1, -0.95, 0.2)))      # one leaning on the stack
    return join(out, "GatherSlate")


def flint():
    out = []
    for k, (x, y, r) in enumerate(((-0.12, 0.04, 0.17), (0.16, -0.04, 0.13), (0.02, -0.20, 0.09), (0.05, 0.20, 0.10))):
        o = rock("f%d" % k, r, 30 + k, 0.8, "stone_chalk", 2)                       # a chalky nodule, split to show the dark flint
        o.data.materials.append(MATS["stone_flint"])
        cut = Vector((math.cos(k * 1.9 - 1.4), math.sin(k * 1.9 - 1.4), 0.55)).normalized()
        for v in o.data.vertices:
            over = v.co.dot(cut) - r * 0.30
            if over > 0:
                v.co -= cut * over * 0.92
        for p in o.data.polygons:
            if all(o.data.vertices[i].co.dot(cut) > r * 0.28 for i in p.vertices):
                p.material_index = 1
            p.use_smooth = p.material_index == 0
        out.append(put(o, (x, y, r * 0.62)))
    return join(out, "GatherFlint")


def copper():
    """Nuggets of native copper washed out among the pond's pebbles."""
    out = [rock("c%d" % k, r, 40 + k, 0.62, "stone_copper", 2) for k, r in enumerate((0.15, 0.11, 0.085, 0.07, 0.05))]
    for o, at in zip(out, ((-0.05, 0.05, 0.07), (0.17, -0.06, 0.05), (0.0, -0.18, 0.04), (-0.21, -0.11, 0.035), (0.13, 0.17, 0.025))):
        put(o, at, (0.2, 0.1, rnd.uniform(0, 6)))
    out += [put(rock("p%d" % k, rnd.uniform(0.05, 0.09), 50 + k, 0.55, "stone_granite", 1),
                (0.31 * math.cos(k * 1.05), 0.27 * math.sin(k * 1.05), 0.02)) for k in range(6)]
    return join(out, "GatherCopper")


stone_textures()
stone_materials()
ITEMS = [("copper", copper()), ("granite", granite()), ("limestone", limestone()), ("slate", slate()), ("flint", flint())]
for _, o in ITEMS:
    export(o)
json.dump({"materials": SPECS}, open(os.path.join(ASSETS, "Economy", "Art", "stone_materials.json"), "w"), indent=1)

if ICONS or PREVIEW:
    cam = camera_and_lights((256, 256), True)
    if ICONS:
        for name, o in ITEMS:
            for _, q in ITEMS:
                q.hide_render = q is not o
            vs = [v.co for v in o.data.vertices]
            lo, hi = Vector([min(v[k] for v in vs) for k in range(3)]), Vector([max(v[k] for v in vs) for k in range(3)])
            mid, size = (lo + hi) / 2, (hi - lo).length
            look(cam, mid + Vector((0.55, -1.0, 0.75)).normalized() * size * 2.0, mid, 70)
            bpy.context.scene.render.filepath = os.path.join(ICON_DIR, name + ".png")
            bpy.ops.render.render(write_still=True)
    if PREVIEW:
        for k, (_, o) in enumerate(ITEMS):
            o.hide_render = False
            o.location = ((k - 2) * 0.95, 0, 0)
        bpy.context.scene.render.film_transparent = False
        bpy.context.scene.render.resolution_x, bpy.context.scene.render.resolution_y = 1400, 500
        look(cam, (0, -3.6, 2.0), (0, 0, 0.12), 32)
        bpy.context.scene.render.filepath = PREVIEW
        bpy.ops.render.render(write_still=True)
