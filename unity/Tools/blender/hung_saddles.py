"""The three saddles on the tack room wall and their racks (B1984). The saddles were cut off level 62 cm down, which left torn
leather flaps and no stirrups, and the rack's bar came through the seat. Now each is the whole Western saddle with its
stirrups, the cinch straps undone and hanging down, on a rack of two sloping boards that fits under it.

    python3 -I Tools/blender/hung_saddles.py Assets/Ranch/Art        changes BarnRooms.fbx as it is

build_barnrooms.py calls dress() itself. Running it again gives the same model. The saddle is the paint horse's own
(henrysteve973, CC BY 4.0), taken from PaintHorse.fbx.
"""
import math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stall_gate import plank

RACKS, WALL, UP = (-5.1, -3.65, -2.2), 5.53, -.29          # where they hang along the wall, the wall's face, the saddle's drop
END = .86                                                  # where the undone straps end, at the height of the stirrups
MID = -.05                                                 # the saddle's middle, across the horse


def place(p, rack):
    """A point of the saddle as it sits on the horse (head toward -y) to its place on a rack, the pommel out into the room."""
    return (WALL + .49 - p[1], rack + p[0] - MID, p[2] + UP)


def strap_down(part):
    """One side of a cinch strap, undone: it hangs straight down from where it is widest. part: bmesh vertices of the loop."""
    zc = 1.2
    P = [(v, math.hypot(v.co.x - MID, v.co.z - zc), math.atan2(abs(v.co.x - MID), zc - v.co.z)) for v in part]
    top = max(a for _, _, a in P)
    n = 24
    mean = []
    for k in range(n + 1):                                 # the strap's middle line, by angle from the bottom
        a = top * k / n
        near = [r for _, r, b in P if abs(a - b) < top / n * 1.3]
        mean.append(sum(near) / len(near) if near else mean[-1])
    at = lambda a: (lambda f: mean[min(int(f), n)] * (1 - f % 1) + mean[min(int(f) + 1, n)] * (f % 1))(max(0, min(a / top * n, n)))
    line = [(at(top * k / 200) * math.sin(top * k / 200), zc - at(top * k / 200) * math.cos(top * k / 200)) for k in range(201)]
    wide = max(range(201), key=lambda k: line[k][0])
    run = [0.0] * 201                                      # length along the strap from its widest place down
    for k in range(wide - 1, -1, -1):
        run[k] = run[k + 1] + math.dist(line[k], line[k + 1])
    x0, z0 = line[wide]
    side = 1 if sum(v.co.x for v, _, _ in P) / len(P) > MID else -1
    for v, r, a in P:
        f = a / top * 200
        if f >= wide:
            continue
        k = int(f)
        s = run[k] * (1 - f % 1) + run[k + 1] * (f % 1)
        v.co.x, v.co.z = MID + side * (x0 + (r - at(a)) - .02 * min(1, s / .2)), z0 - s


def saddle(horse):
    """The paint horse's saddle with its straps undone, as an object in the horse's own place."""
    import bpy, bmesh
    was = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=horse)
    new = [o for o in bpy.data.objects if o not in was]
    ob = max((o for o in new if o.type == 'MESH' and [m.name.split(".")[0] for m in o.data.materials] == ["horse_tack"]), key=lambda o: len(o.data.vertices))
    m = ob.matrix_world.copy()
    ob.parent = None
    ob.modifiers.clear()
    for o in new:
        if o is not ob:
            bpy.data.objects.remove(o, do_unlink=True)
    ob.matrix_world.identity()
    ob.vertex_groups.clear()
    me = ob.data
    while len(me.uv_layers) > 1:
        me.uv_layers.remove(me.uv_layers[-1])
    me.transform(m)
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.remove_doubles(bm, verts=list(bm.verts), dist=1e-5)
    from stall_boards import islands
    straps = []
    for part in islands(bm):
        V = {v for f in part for v in f.verts}
        lo, hi = [min(v.co[i] for v in V) for i in range(3)], [max(v.co[i] for v in V) for i in range(3)]
        loop = hi[2] < 1.46 and lo[2] < .95 and hi[0] - lo[0] > .4        # front and back cinch
        bits = hi[2] < 1.46 and lo[2] > 1.1 and hi[1] < -.29              # the buckle and the strap's loose end
        if loop or bits:
            straps.append((loop, part))
    print("RESULT straps", [(loop, len(p)) for loop, p in straps])
    loops = [p for loop, p in straps if loop]
    for part in loops:                                     # cut through at the bottom
        E = {e for f in part for e in f.edges}
        V = {v for f in part for v in f.verts}
        bmesh.ops.bisect_plane(bm, geom=list(V) + list(E) + list(part), plane_co=(MID, 0, 0), plane_no=(1, 0, 0), dist=1e-5)
        both = next(q for q in islands(bm) if any(f in q for f in part if f.is_valid))
        half = [f for f in both if f.calc_center_median().x > MID]
        bmesh.ops.split(bm, geom=half)
    front = []
    for part in list(islands(bm)):
        V = {v for f in part for v in f.verts}
        lo, hi = [min(v.co[i] for v in V) for i in range(3)], [max(v.co[i] for v in V) for i in range(3)]
        if hi[2] < 1.46 and lo[2] < .95 and min(abs(lo[0] - MID), abs(hi[0] - MID)) < .002:
            if hi[1] < -.2 and lo[0] > MID - .002:
                front = V
            else:
                strap_down(V)
    bits = {v for part in islands(bm) for f in part for v in f.verts if max(w.co.z for g in part for w in g.verts) < 1.46 and min(w.co.z for g in part for w in g.verts) > 1.1
            and max(w.co.y for g in part for w in g.verts) < -.29}
    strap_down(set(front) | bits)
    ends = []
    for part in list(islands(bm)):                         # the four straps, trimmed square
        V = {v for f in part for v in f.verts}
        if 1.1 < max(v.co.z for v in V) < 1.46 and min(v.co.z for v in V) < END - .005:
            low = [v.co for v in V if abs(v.co.z - END) < .03]
            E = {e for f in part for e in f.edges}
            bmesh.ops.bisect_plane(bm, geom=list(V) + list(E) + list(part), plane_co=(0, 0, END), plane_no=(0, 0, -1), dist=1e-5, clear_outer=True)
            ends.append([sum(c[i] for c in low) / len(low) for i in (0, 1)])
    print("RESULT strap ends", [[round(c, 3) for c in e] for e in ends])
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    if "custom_normal" in me.attributes:                   # the straps have turned: shade them as they hang now
        me.attributes.remove(me.attributes["custom_normal"])
    me.set_sharp_from_angle(angle=math.radians(55))
    return ob, ends


def rack(g, y):
    """Two boards sloping like a horse's back, on a beam with a brace, bolted to a board on the wall."""
    x0, x1 = WALL, WALL + .87
    P = lambda off, h, x: (x, y + off, h + UP)
    for k, z in enumerate((1.095, 1.265)):
        plank(g, (x0 + .0125, y - .15, z), (x0 + .0125, y + .15, z), (0, 0, 1), (.168, .025), .004)
    plank(g, (x0 + .025, y, 1.155), (x1 - .02, y, 1.155), (0, 0, 1), (.09, .045), .004, (1, 0, 0))       # the beam
    plank(g, (x0 + .025, y, 1.045), (x0 + .36, y, 1.1275), (0, 0, 1), (.045, .04), .003, (1, 0, 0))      # its brace
    for s in (-1, 1):
        a, b = (s * .006, 1.513), (s * .168, 1.456)
        m, d = ((a[0] + b[0]) / 2, (a[1] + b[1]) / 2), (b[0] - a[0], b[1] - a[1])
        plank(g, P(*m, x0 + .05), P(*m, x1), (0, *d), (math.hypot(*d), .018), .004)
        for x in (x0 + .11, x0 + .46, x1 - .06):                                                        # cleats from the beam out to the boards
            plank(g, (x, y + s * .02, 1.172), (x, y + s * .125, 1.172), (0, 0, 1), (.034, .03), .003)
        for h in (1.06, 1.3):
            g.bolt((x0 + .025, y + s * .12, h), (1, 0, 0), .007, "metal_dark")


def dress(solid, detail, horse):
    """Takes the old saddles and racks out of the two models and hangs the new ones. Returns the faces taken out."""
    import bpy, bmesh
    from ranch_gear import Gear
    from stall_boards import islands
    from yard_props import work
    near = lambda V: any(all(WALL - .03 < v.x < WALL + 1.1 and abs(v.y - r) < .5 and .4 < v.z < 1.6 for v in V) for r in RACKS)

    def strip(kind, then=None):
        def todo(bm, uv, names, slot):
            old = [f for part in islands(bm) if names[part[0].material_index] == kind and near([v.co for f in part for v in f.verts]) for f in part]
            bmesh.ops.delete(bm, geom=old, context='FACES')
            bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
            if then:
                then(Gear(bm, uv, slot))
            return len(old) or 1
        return todo
    done = work(solid, strip("stall_boards", lambda g: [rack(g, y) for y in RACKS]))
    one, ends = saddle(horse)

    def rings(g):
        """A steel ring at the end of each strap."""
        for y in RACKS:
            for ex, ey in ends:
                turn = [math.tau * k / 16 for k in range(17)]
                g.sweep([place((ex, ey + .024 * math.cos(a), END - .012 + .024 * math.sin(a)), y) for a in turn], (.006, .006), "trough_rim", 2, 6)
    done += work(detail, strip("horse_tack", rings))
    layer = detail.data.uv_layers.active.name
    one.data.uv_layers[0].name = layer
    all_ = []
    for y in RACKS:
        s = one.copy()
        s.data = one.data.copy()
        bpy.context.scene.collection.objects.link(s)
        for v in s.data.vertices:
            v.co = place(v.co, y)
        all_.append(s)
    bpy.data.objects.remove(one, do_unlink=True)
    bpy.ops.object.select_all(action='DESELECT')
    for o in all_ + [detail]:
        o.select_set(True)
    bpy.context.view_layer.objects.active = detail
    bpy.ops.object.join()
    M = detail.data.materials                              # one horse_tack slot, by its own name
    first = {}
    to = [first.setdefault(m.name.split(".")[0], k) for k, m in enumerate(M)]
    for p in detail.data.polygons:
        p.material_index = to[p.material_index]
    for k, m in enumerate(M):
        if to[k] == k and m.name != m.name.split(".")[0]:
            plain = bpy.data.materials.get(m.name.split(".")[0])
            M[k] = plain or m
            if not plain:
                m.name = m.name.split(".")[0]
    bpy.ops.object.material_slot_remove_unused()
    return done


if __name__ == "__main__":
    import bpy
    art = os.path.abspath(sys.argv[1])
    path = os.path.join(art, "Models", "BarnRooms.fbx")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    obs = [o for o in bpy.context.scene.objects if o.type == 'MESH']
    for ob in obs:
        bpy.ops.object.select_all(action='DESELECT')
        ob.select_set(True)
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    was = sum(len(o.data.polygons) for o in obs)
    by = {o.name: o for o in obs}
    done = dress(by["BarnRoomsSolid"], by["BarnRoomsDetail"], os.path.join(art, "Models", "PaintHorse.fbx"))
    print("RESULT taken out", done, "faces", was, "to", sum(len(o.data.polygons) for o in obs), [m.name for m in by["BarnRoomsDetail"].data.materials])
    for o in obs:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=sys.argv[2] if len(sys.argv) > 2 else path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
