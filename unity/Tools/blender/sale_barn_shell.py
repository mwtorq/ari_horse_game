"""The outside of Rosa's sale barn, Juan's stud barn and the farm stand's roof (B1984).

Metal ribs and clay tiles run down the slope, as rain needs them to, and not along the roof; white posts, rails and door
frames are single painted boards, not a stack of short blocks; Juan's walls are flat stained boards standing up, not split
logs; and the clay roof has boards on its underside. No shape changes: only which part of a picture each face shows.

    python3 -I Tools/blender/sale_barn_shell.py Assets/Economy/Art        sets it right in the models as they are

build_sale_barns.py and build_economy.py call barn() and tin() themselves. A second run changes nothing.
"""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

METAL, CLAY, CAP = 2.0, 3.5, 5.2        # meters to the picture: 15 ribs; tiles 15 cm wide; the wide tiles of the ridge
FLAT = 31 / 1024                        # a place between two ribs, where the metal is flat
PLAIN = [(p + 4) / 1024 for p in (397, 446, 496, 544, 593, 641, 690, 739, 836, 885, 934, 982)]    # smooth paint between two grooves
PAINT = 32 / 1024
RIB = 48 / 1024                         # puts the picture's ribs on the crests of the stand's real ones


def axes(f):
    """Which way the building runs along this face, and which way is uphill."""
    from mathutils import Vector
    n = f.normal
    flat = Vector((n.x, n.y, 0))
    along = Vector((1, 0, 0)) if flat.length < .02 else Vector((0, 0, 1)).cross(flat).normalized()
    if along[0 if abs(along.x) > abs(along.y) else 1] < 0:
        along = -along
    hill = n.cross(along).normalized()
    if hill.z < 0 or (abs(hill.z) < .02 and hill.y < 0):
        hill = -hill
    P = [l.vert.co for l in f.loops]
    return [p.dot(along) for p in P], [p.dot(hill) for p in P]


def spread(a):
    return max(a) - min(a)


def put(f, uv, us, vs):
    for l, u, v in zip(f.loops, us, vs):
        l[uv].uv = (u, v)


def metal(f, uv):
    a, h = axes(f)
    if min(spread(a), spread(h)) < .31 < max(spread(a), spread(h)) or abs(f.normal.z) < .2:      # a cut edge or the ridge cap
        put(f, uv, [FLAT] * len(a), [x / METAL for x in (a if spread(a) > spread(h) else h)])
    else:
        put(f, uv, [x / METAL for x in a], [x / METAL for x in h])


def clay(f, uv):
    a, h = axes(f)
    if spread(h) < .31 and spread(a) > 2:                    # the ridge: big tiles end to end
        m = (max(h) + min(h)) / 2
        put(f, uv, [.5 + (x - m) / CAP for x in h], [x / CAP for x in a])
        return
    P = [l.vert.co for l in f.loops]
    if abs(f.normal.z) < .2 and max(p.z for p in P) - min(p.z for p in P) > .3:                  # the sloping edge at a gable
        from mathutils import Vector
        k = max(range(3), key=lambda i: abs(f.normal[i]))
        side = [p.y if k == 0 else p.x for p in P]
        i, j = max(((i, j) for i in range(len(P)) for j in range(i)), key=lambda q: (P[q[0]] - P[q[1]]).length)
        d = (P[i] - P[j]).normalized()
        t = [p.dot(d) for p in P]
        w = [(p - P[j] - d * (p - P[j]).dot(d)).dot(Vector((0, 0, 1))) for p in P]
        put(f, uv, [.5 + x / CLAY for x in w], [x / CLAY for x in t])
        return
    put(f, uv, [x / CLAY for x in a], [x / CLAY for x in h])


def paint(f, uv, rnd):
    """One painted board: its length up the picture, its width inside a strip without a groove."""
    L = [l.vert.co for l in f.loops]
    d = max((L[(i + 1) % len(L)] - L[i] for i in range(len(L))), key=lambda e: e.length).normalized()
    across = f.normal.cross(d)
    t, w = [p.dot(d) for p in L], [p.dot(across) for p in L]
    s, lo, slide = max(spread(w), .12), min(w), rnd.random()
    at = rnd.choice(PLAIN)
    put(f, uv, [at + (x - lo) / s * PAINT for x in w], [x / 2 + slide for x in t])


def wood(f, uv, rnd):
    """Boards stand up on the walls; a bench, a table or a beam is cut along its length."""
    from stall_boards import wood_uv, TILE
    a, h = axes(f)
    if abs(f.normal.z) < .2 and min(spread(a), spread(h)) > .25:
        put(f, uv, [x / TILE for x in h], [x / TILE for x in a])
    else:
        wood_uv(f, uv, rnd)


def barn(ob):
    import bmesh
    names = [m.name.split(".")[0] for m in ob.data.materials]
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    bm.normal_update()
    uv, rnd, count = bm.loops.layers.uv.active, random.Random(1984), 0
    for f in bm.faces:
        kind = names[f.material_index]
        if kind == "barn_roof_clay" and f.normal.z < -.2 and f.calc_area() > .5:
            f.material_index = names.index("barn_timber")
            a, h = axes(f)
            put(f, uv, [x / 2 for x in a], [x / 2 for x in h])
        elif kind == "barn_roof_clay":
            clay(f, uv)
        elif kind == "barn_roof_green":
            metal(f, uv)
        elif kind == "barn_trim":
            paint(f, uv, rnd)
        elif kind in ("barn_timber", "barn_timber_dark"):
            if f.normal.z < -.2 and f.calc_area() > 2:       # the boards under the clay roof, from an earlier run
                continue
            wood(f, uv, rnd)
        else:
            continue
        count += 1
    bm.to_mesh(ob.data)
    bm.free()
    return count


def tin(ob, wide, waves, slope):
    """The farm stand's sheet: one painted rib on each real one."""
    names = [m.name.split(".")[0] for m in ob.data.materials]
    uv, count = ob.data.uv_layers.active.data, 0
    for p in ob.data.polygons:
        if names[p.material_index] == "econ_roof":
            for i in p.loop_indices:
                co = ob.data.vertices[ob.data.loops[i].vertex_index].co
                uv[i].uv = ((co.x / wide + .5) * waves / 15 + RIB, (co.y * math.cos(slope) + co.z * math.sin(slope)) / METAL)
            count += 1
    return count


if __name__ == "__main__":
    import bpy
    models = os.path.join(os.path.abspath(sys.argv[1]), "Models")
    for name in ("SaleBarnRosa", "StudBarnJuan", "FarmStand"):
        path = os.path.join(models, name + ".fbx")
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=path)
        obs = [o for o in bpy.context.scene.objects if o.type == 'MESH']
        for ob in obs:
            bpy.ops.object.select_all(action='DESELECT')
            ob.select_set(True)
            bpy.context.view_layer.objects.active = ob
            bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
            if ob.data.has_custom_normals:
                print("normals kept", ob.name)
        if name == "FarmStand":
            ob = [o for o in obs if o.name == "Stand"][0]
            done = tin(ob, 2.9, 18, -math.atan2(.28, .85))
        else:
            done = barn(obs[0])
        print("RESULT", name, [(o.name, tuple(round(v, 3) for v in o.location), len(o.data.polygons)) for o in obs], "faces", done)
        if "dry" in sys.argv:
            continue
        for o in obs:
            o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                                 object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
