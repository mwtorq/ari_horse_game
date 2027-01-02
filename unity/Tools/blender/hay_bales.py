"""Real hay bales (B1984) in place of the smooth boxes with orange tape round them: packed straw with soft, uneven corners,
long sides that swell between two sunk strings, and a few stalks standing out at the cut ends.

    python3 -I Tools/blender/hay_bales.py Assets/Ranch/Art Assets/Economy/Art        changes the bales in the models as they are

build_env.py, build_rundown.py, build_props.py, build_barnrooms.py and build_sale_barns.py call bales() themselves. Every
bale keeps its place, its turn, its size and its name, and its top stays level where the barn cat lies. A second run
changes nothing. Materials: hay_bale and bale_string (Ranch), barn_hay and barn_string (the sale barns).
"""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

TILE = 1.05                                              # meters of packed straw to the picture
XS = (-.5, -.445, -.31, -.26, -.21, .21, .26, .31, .445, .5)          # the strings lie at .26
YS = (-.5, -.39, .39, .5)
ZS = (-.5, -.36, .36, .5)
ROUND = .045


def bale(bm, uv, straw, string, mid, yaw, size, seed):
    """One bale about `mid`, `size` long, wide and high, turned by `yaw`."""
    from mathutils import Matrix, Vector, noise
    rnd = random.Random(seed)
    L, W, H = size
    M = Matrix.Translation(mid) @ Matrix.Rotation(yaw, 4, 'Z')
    hx, hy, hz = L / 2, W / 2, H / 2
    shift = (rnd.random(), rnd.random())
    nx, ny, nz = len(XS) - 1, len(YS) - 1, len(ZS) - 1
    spot, made = {}, {}

    def at(i, j, k):
        if (i, j, k) not in spot:
            p = Vector((L * XS[i], W * YS[j], H * ZS[k]))
            q = Vector([max(-h + ROUND, min(h - ROUND, c)) for c, h in zip(p, (hx, hy, hz))])
            d = p - q
            d = q + d.normalized() * ROUND if d.length > 1e-6 else d
            held = i in (3, 6)
            n = noise.noise(Vector((d.x * 6 + seed, d.y * 6, d.z * 6))) * .016
            if j in (0, ny):
                d.y += math.copysign(1, d.y) * (-.006 if held else .009 + n if 0 < i < nx else -.006)
            if k == nz:
                d.z += -.005 if held else n * .4
            if i in (0, nx):
                d.x += math.copysign(1, d.x) * n * 1.5
            spot[(i, j, k)] = d
            made[(i, j, k)] = bm.verts.new(M @ d)
        return (i, j, k)

    def face(ids, axis, mat=None, smooth=True):
        f = bm.faces.new([made[a] for a in ids])
        f.material_index, f.smooth = straw, smooth
        for l, a in zip(f.loops, ids):
            p = spot[a]
            u, v = ((p.y, p.z), (p.x, p.z), (p.x, p.y))[axis]
            l[uv].uv = (u / TILE + shift[0] + axis * .31, v / TILE + shift[1] + axis * .17)
    for i in range(nx):
        for j in range(ny):
            face([at(i, j, nz), at(i + 1, j, nz), at(i + 1, j + 1, nz), at(i, j + 1, nz)], 2)
            face([at(i, j, 0), at(i, j + 1, 0), at(i + 1, j + 1, 0), at(i + 1, j, 0)], 2)
        for k in range(nz):
            face([at(i, 0, k), at(i + 1, 0, k), at(i + 1, 0, k + 1), at(i, 0, k + 1)], 1)
            face([at(i, ny, k), at(i, ny, k + 1), at(i + 1, ny, k + 1), at(i + 1, ny, k)], 1)
    for j in range(ny):
        for k in range(nz):
            face([at(0, j, k), at(0, j, k + 1), at(0, j + 1, k + 1), at(0, j + 1, k)], 0)
            face([at(nx, j, k), at(nx, j + 1, k), at(nx, j + 1, k + 1), at(nx, j, k + 1)], 0)
    for i in (3, 6):                                     # the strings, in their grooves
        ring = [(0, 0), (0, 1), (0, 2), (0, 3), (1, 3), (2, 3), (3, 3), (3, 2), (3, 1), (3, 0)]
        row = []
        for j, k in ring:
            p = spot[(i, j, k)]
            out = Vector((0, math.copysign(1, p.y) if j in (0, ny) else 0, 1 if k == nz else 0)).normalized() * .0035
            row.append([bm.verts.new(M @ (p + out + Vector((s * .0045, 0, 0)))) for s in (1, -1)])
        for a, b in zip(row, row[1:]):
            f = bm.faces.new((a[0], a[1], b[1], b[0]))
            f.material_index, f.smooth = string, True
            f.normal_update()
            if (M.inverted() @ f.calc_center_median()).dot(M.to_3x3().inverted() @ f.normal) < 0:
                f.normal_flip()
    for q in range(15):                                  # stalks, most of them out of the cut ends
        s = rnd.choice((-1, 1))
        if q < 9:
            p, d = Vector((s * (hx - .015), rnd.uniform(-.44, .44) * W, rnd.uniform(-.4, .48) * H)), Vector((s, rnd.uniform(-.9, .9), rnd.uniform(-.7, .6)))
        else:
            p, d = Vector((rnd.uniform(-.45, .45) * L, s * (hy - .01), rnd.uniform(.1, .47) * H)), Vector((rnd.uniform(-1, 1), s * .7, rnd.uniform(-.5, .5)))
        long = rnd.uniform(.03, .075)
        d.normalize()
        a = d.cross(Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), 1))).normalized() * .0026
        e = p + d * long + Vector((0, 0, -.25 * long))
        for tri in ((p - a, p + a, e), (p + a, p - a, e)):
            f = bm.faces.new([bm.verts.new(M @ c) for c in tri])
            f.material_index = straw
            for l, c in zip(f.loops, ((.20, .3), (.205, .3), (.2, .34))):
                l[uv].uv = c


def bales(ob, hay="hay", twine="hay_twine", straw="hay_bale", string="bale_string", least=.3):
    """Changes every bale in a model; returns how many, or None if they are real ones already."""
    import bpy, bmesh
    from mathutils import Vector
    from stall_boards import islands
    me = ob.data
    names = [m.name.split(".")[0] for m in me.materials]
    if hay not in names or string in names:
        return None
    bm = bmesh.new()
    bm.from_mesh(me)
    bm.normal_update()
    uv = bm.loops.layers.uv.active
    found, gone = [], []
    for part in islands(bm):
        kind = names[part[0].material_index]
        if kind not in (hay, twine):
            continue
        vs = {v for f in part for v in f.verts}
        if max(v.co.z for v in vs) - min(v.co.z for v in vs) < least:
            continue
        gone += part
        if kind == hay:
            top = max((f for f in part if f.normal.z > .9), key=lambda f: f.calc_area())
            edge = max(top.edges, key=lambda e: e.calc_length())
            d = edge.verts[1].co - edge.verts[0].co
            d = Vector((d.x, d.y, 0)).normalized()
            if d.x < 0:
                d = -d
            n = Vector((-d.y, d.x, 0))
            box = [(min(v.co.dot(a) for v in vs), max(v.co.dot(a) for v in vs)) for a in (d, n, Vector((0, 0, 1)))]
            mid = d * sum(box[0]) / 2 + n * sum(box[1]) / 2 + Vector((0, 0, sum(box[2]) / 2))
            found.append((mid, math.atan2(d.y, d.x), [b - a for a, b in box]))
    if not found:
        bm.free()
        return None

    def slot(name):
        if name not in names:
            me.materials.append(bpy.data.materials.get(name) or bpy.data.materials.new(name))
            names.append(name)
        return names.index(name)
    a, b = slot(straw), slot(string)
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    for k, (mid, yaw, size) in enumerate(found):
        bale(bm, uv, a, b, mid, yaw, size, int(abs(mid.x * 131 + mid.y * 977 + mid.z * 53) * 10) % 9973 + k)
    bm.to_mesh(me)
    bm.free()
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.material_slot_remove_unused()
    return len(found)


def stalk(part, uv, mat, thick=.004):
    """Makes one stalk of a slat: as long and lying the same way, `thick` across."""
    from mathutils import Vector
    vs = list({v for f in part for v in f.verts})
    mid = sum((v.co for v in vs), Vector()) / len(vs)
    edge = max({e for f in part for e in f.edges}, key=lambda e: e.calc_length())
    d = (edge.verts[1].co - edge.verts[0].co).normalized()
    a = d.cross(Vector((0, 0, 1)) if abs(d.z) < .95 else Vector((1, 0, 0))).normalized()
    b = d.cross(a)
    for v in vs:
        o = v.co - mid
        v.co = mid + d * o.dot(d) + a * math.copysign(thick / 2, o.dot(a)) + b * math.copysign(thick / 2, o.dot(b))
    for f in part:
        f.material_index = mat
        for l in f.loops:
            o = l.vert.co - mid
            l[uv].uv = (.2 + math.copysign(.002, o.dot(a)), .3 + o.dot(d) * .1)


def litter(ob):
    """The loose hay on the food room floor: thin stalks in place of slats, and trodden patches that show straw."""
    import bpy, bmesh
    from stall_boards import islands
    me = ob.data
    names = [m.name.split(".")[0] for m in me.materials]
    if "hay" not in names or "hay_bale" in names:
        return 0
    me.materials.append(bpy.data.materials.get("hay_bale") or bpy.data.materials.new("hay_bale"))
    bm = bmesh.new()
    bm.from_mesh(me)
    uv, count = bm.loops.layers.uv.active, 0
    for part in islands(bm):
        if names[part[0].material_index] != "hay":
            continue
        vs = list({v for f in part for v in f.verts})
        mid = sum((v.co for v in vs), vs[0].co * 0) / len(vs)
        count += 1
        if len(vs) > 8:                                      # a patch
            for v in vs:
                v.co.z = mid.z + (v.co.z - mid.z) * .45
            for f in part:
                f.material_index = len(names)
                for l in f.loops:
                    l[uv].uv = (l.vert.co.x / TILE, l.vert.co.y / TILE)
            continue
        stalk(part, uv, len(names))
    bm.to_mesh(me)
    bm.free()
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.material_slot_remove_unused()
    return count


def bedding(ob, name, tile=1.5):
    """Lays the straw picture on a flat bed at its real size."""
    i = [m.name.split(".")[0] for m in ob.data.materials].index(name)
    uv = ob.data.uv_layers.active.data
    for p in ob.data.polygons:
        if p.material_index == i and abs(p.normal.z) > .5:
            for c in p.loop_indices:
                co = ob.data.vertices[ob.data.loops[c].vertex_index].co
                uv[c].uv = (co.x / tile, co.y / tile)


RANCH = ("Barn", "BarnOpen", "BarnRundown", "BarnRundownOpen", "HayStack", "BarnRooms")
SALE = ("SaleBarnRosa", "StudBarnJuan")


def sale(ob):
    done = bales(ob, "barn_hay", "", "barn_hay", "barn_string")
    bedding(ob, "barn_bedding")
    return done


if __name__ == "__main__":
    import bpy
    for art, models in zip(sys.argv[1:3], (RANCH, SALE)):
        for name in models:
            path = os.path.join(os.path.abspath(art), "Models", name + ".fbx")
            bpy.ops.wm.read_factory_settings(use_empty=True)
            bpy.ops.import_scene.fbx(filepath=path)
            obs, done = [o for o in bpy.context.scene.objects if o.type == 'MESH'], 0
            for ob in obs:
                bpy.ops.object.select_all(action='DESELECT')
                ob.select_set(True)
                bpy.context.view_layer.objects.active = ob
                bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
                done += (sale(ob) if models is SALE else bales(ob)) or 0
                if name == "BarnRooms" and not ob.name.startswith("HayBale"):
                    done += litter(ob)
            print("RESULT", name, "bales and loose hay", done, "tris", sum(len(p.vertices) - 2 for o in obs for p in o.data.polygons))
            if not done:
                continue
            for o in obs:
                o.select_set(True)
            bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                                     object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
