"""The people at the wheel of the city's cars and what makes a cab a cab (B2141). The cars drove with nobody in them.

Four of the game's own Rocketbox people are posed at the wheel of the car model, hands closed round the rim, and only the
part that shows over the sills is kept, thinned out. They use the pictures the people already have, so no new ones load.
For the taxis: a roof sign and the picture of it lit, and lettering with a checker strip on both front doors, cut from the door's own surface.

    /tmp/bv/bin/python -I unity/Tools/city/build_car_drivers.py        (about 20 seconds; needs Blender's bpy)

Writes unity/Assets/CityLife/Art/Car_Drivers.fbx (Driver_<Name>_body, _head, _opacity; Taxi_Roof; Taxi_Doors),
Taxi_Signs.png, and unity/Tools/world/vehicle_heights.npz, which Tools/world/repaint_vehicles.py uses for road dust.
"""
import math, os
import bpy, bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../..")
A = ROOT + "/Assets/"
CAR, TRUCK = A + "Opening/Art/Models/Car.fbx", A + "Trailer/Resources/Trailer/Truck.fbx"
PEOPLE = ("Male_Adult_09", "Female_Adult_15", "Male_Adult_17", "Female_Adult_02")
SILL = 1.115                       # the cabin's floor is a tray at 1.13 m; nothing of a driver is kept under it
KEEP = {"body": 900, "head": 1300, "opacity": 700}
UP, FWD, LEFT = Vector((0, 0, 1)), Vector((0, -1, 0)), Vector((1, 0, 0))       # as the car model stands in Blender


def load(path):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=path)
    return [o for o in bpy.data.objects if o not in before]


def drop(objs):
    for o in objs:
        bpy.data.objects.remove(o, do_unlink=True)


class Body:
    def __init__(self, name):
        self.objs = load(A + "People/Art/Models/RB_%s.fbx" % name)
        self.arm = next(o for o in self.objs if o.type == "ARMATURE")
        self.arm.animation_data_clear()
        self.pre = self.arm.data.bones[0].name.split()[0] + " "

    def pos(self, b):
        return self.arm.matrix_world @ self.arm.pose.bones[self.pre + b].head

    def move(self, m):
        self.arm.matrix_world = m @ self.arm.matrix_world
        bpy.context.view_layer.update()

    def turn(self, b, r):
        pb, w = self.arm.pose.bones[self.pre + b], self.arm.matrix_world
        h = w @ pb.head
        pb.matrix = w.inverted() @ Matrix.Translation(h) @ r.to_4x4() @ Matrix.Translation(-h) @ w @ pb.matrix
        bpy.context.view_layer.update()

    def ik(self, u, l, e, target, pole):
        s = self.pos(u)
        a, b = (self.pos(l) - s).length, (self.pos(e) - self.pos(l)).length
        to = target - s
        d = min(to.length, a + b - 1e-3)
        if to.length > a + b:
            print("  arm short by %.3f" % (to.length - a - b))
        n = to.normalized()
        c = max(-1, min(1, (a * a + d * d - b * b) / (2 * a * d)))
        p = (pole - n * pole.dot(n)).normalized()
        mid = s + n * (c * a) + p * (math.sqrt(1 - c * c) * a)
        self.turn(u, (self.pos(l) - s).rotation_difference(mid - s).to_matrix())
        self.turn(l, (self.pos(e) - self.pos(l)).rotation_difference(s + n * d - self.pos(l)).to_matrix())

    def hold(self, left, point, fingers, little, elbow, palm, bends):
        q = "L " if left else "R "
        fingers = fingers.normalized()
        little = (little - fingers * little.dot(fingers)).normalized()
        inward = little.cross(fingers) * (1 if left else -1)                # out of the palm
        reach = (self.pos(q + "Finger2") - self.pos(q + "Hand")).length * 0.95
        self.ik(q + "UpperArm", q + "Forearm", q + "Hand", point - fingers * reach - inward * palm, elbow)
        frame = lambda f, u: Matrix((u.cross(f).normalized(), f.cross(u.cross(f)).normalized(), f.normalized())).transposed()
        h = self.pos(q + "Hand")
        self.turn(q + "Hand", frame(fingers, little) @ frame(self.pos(q + "Finger2") - h, self.pos(q + "Finger4") - self.pos(q + "Finger1")).inverted())
        d = (self.pos(q + "Finger2") - self.pos(q + "Hand")).normalized()
        ac = self.pos(q + "Finger4") - self.pos(q + "Finger1")
        ac = (ac - d * ac.dot(d)).normalized()
        pm = ac.cross(d) * (1 if left else -1)
        for f in "1234":
            for j, suf in enumerate(("", "1", "2")):
                b = q + "Finger" + f + suf
                head = self.pos(b)
                end = self.pos(q + "Finger" + f + "12"[j]) if j < 2 else self.arm.matrix_world @ self.arm.pose.bones[self.pre + b].tail
                an = math.radians(bends[j])
                self.turn(b, (end - head).rotation_difference(d * math.cos(an) + pm * math.sin(an)).to_matrix())


def rotation(axis, deg):
    return Matrix.Rotation(math.radians(deg), 3, axis)


def driver(name, k):
    b = Body(name)
    hip = Vector((0.42, *((0.0, 0.64) if name.startswith("Male") else (-0.075, 0.755))))      # each has set the seat to suit
    b.move(Matrix.Translation(hip - (b.pos("L Thigh") + b.pos("R Thigh")) / 2))
    b.turn("Spine", rotation(LEFT, -9 - 2 * (k % 2)))                      # leaning back into the seat
    b.turn("Head", rotation(LEFT, 7) @ rotation(UP, (6, -14, 3, 10)[k]))     # eyes on the road, or a glance aside
    wheel = Vector((0.42, -0.425, 1.125))                                 # the rim's middle; its top shows over the tray
    tilt = Vector((0, -0.08, 0.153)).normalized()
    for left in (True, False):
        sd = 1 if left else -1
        an = math.radians((35, 50, 20, 42)[k] if left else (30, 18, 48, 30)[k])
        rim = wheel + LEFT * (sd * 0.19 * math.cos(an)) + tilt * (0.19 * math.sin(an))
        b.hold(left, rim, FWD * 0.8 + UP * 0.5, LEFT * sd + UP * -0.2, UP * -1 + LEFT * (sd * 0.6), 0.02, (45, 110, 160))
    return show(b, "Driver_" + name, KEEP)


def show(b, label, keep):
    """What shows of a posed body over the sills, thinned to `keep` triangles, as meshes <label>_body, _head and _opacity."""
    parts, dg = [], bpy.context.evaluated_depsgraph_get()
    bm = {p: bmesh.new() for p in keep}
    for o in [o for o in b.objs if o.type == "MESH"]:
        ev = o.evaluated_get(dg)
        me = bpy.data.meshes.new_from_object(ev, depsgraph=dg)
        me.transform(o.matrix_world)
        for part in keep:
            idx = [i for i, m in enumerate(o.data.materials) if m.name.split(".")[0].endswith("_" + part)]
            if not idx:
                continue
            t = bmesh.new()
            t.from_mesh(me)
            bmesh.ops.delete(t, geom=[f for f in t.faces if f.material_index not in idx], context="FACES")
            bmesh.ops.bisect_plane(t, geom=t.verts[:] + t.edges[:] + t.faces[:], plane_co=(0, 0, SILL), plane_no=(0, 0, -1), clear_outer=True)
            tmp = bpy.data.meshes.new("t")
            t.to_mesh(tmp)
            bm[part].from_mesh(tmp)
    top = 0
    for part, t in bm.items():
        if not t.faces:
            continue
        me = bpy.data.meshes.new("%s_%s" % (label, part))
        for f in t.faces:
            f.material_index = 0
            f.smooth = True
        t.to_mesh(me)
        o = bpy.data.objects.new(me.name, me)
        bpy.context.scene.collection.objects.link(o)
        tris = sum(len(p.vertices) - 2 for p in me.polygons)
        if tris > keep[part]:
            mod = o.modifiers.new("d", "DECIMATE")
            mod.ratio = keep[part] / tris
            mod.use_collapse_triangulate = True
            bpy.context.view_layer.objects.active = o
            bpy.ops.object.modifier_apply(modifier="d")
        top = max(top, max(v.co.z for v in o.data.vertices))
        parts.append(o)
        print(" ", o.name, tris, "->", len(o.data.polygons))
    print(label, "top of the head %.2f (roof 1.61)" % top, "back %.2f (seat 0.19)" % max(v.co.y for o in parts for v in o.data.vertices))
    drop(b.objs)
    return parts


def signs():
    """Taxi_Signs.png, 1024 x 512: the roof sign's face over the door lettering (the same way round for both doors)."""
    font = lambda s: ImageFont.truetype(A + "Fonts/Resources/GameFont/Signika-Bold.ttf", s)
    im = Image.new("RGBA", (1024, 512), (24, 24, 24, 0))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, 1023, 190), fill=(236, 226, 196, 255))
    d.rectangle((0, 0, 255, 190), fill=(40, 40, 42, 255))                   # the sign's base and ends
    d.text((640, 98), "TAXI", font=font(170), fill=(26, 26, 28, 255), anchor="mm")
    ink = (24, 24, 26, 255)
    s = 28
    for i in range(37):
        for j in range(2):
            if (i + j) % 2 == 0:
                d.rectangle((i * s, 210 + j * s, i * s + s - 1, 210 + j * s + s - 1), fill=ink)
    d.text((512, 392), "CITY CAB", font=font(200), fill=ink, anchor="mm")
    a = np.asarray(im).astype(np.float32).copy()
    rng = np.random.default_rng(2141)                                       # rubbed and chipped a little
    from scipy.ndimage import gaussian_filter
    n = gaussian_filter(rng.standard_normal(a.shape[:2]), 1.6)
    a[200:][n[200:] / n.std() > 2.5] = (24, 24, 24, 0)
    Image.fromarray(a.astype(np.uint8), "RGBA").save(A + "CityLife/Art/Taxi_Signs.png", optimize=True)
    lit_sign()


def lit_sign():
    """Taxi_Light.png, 512 x 256, laid out as the top of Taxi_Signs.png: the roof sign lit by a tube inside it (B2486)."""
    y, x = np.mgrid[0:256, 0:512].astype(np.float32)
    u, v = (x / 512 - 0.625) / 0.36, (y / 256 - 0.19) / 0.18
    near = np.exp(-(np.abs(u) / 0.95) ** 4) * np.exp(-(v / 0.9) ** 2)          # dimmer toward the ends and the edges
    edge, heart = np.array((232, 186, 118), np.float32), np.array((255, 240, 204), np.float32)
    a = edge + (heart - edge) * near[..., None]
    a[:, x[0] < 150] = (236, 198, 136)                                      # the sign's ends and top
    word = Image.new("L", (1024, 512), 0)
    ImageDraw.Draw(word).text((640, 98), "TAXI", font=ImageFont.truetype(A + "Fonts/Resources/GameFont/Signika-Bold.ttf", 170), fill=255, anchor="mm")
    k = np.asarray(word.resize((512, 256), Image.LANCZOS)).astype(np.float32) / 255
    k = np.maximum(k * 0.97, 0)[..., None]
    a = a * (1 - k) + np.array((52, 30, 14), np.float32) * k                 # black letters, a little light through them
    Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), "RGB").save(A + "CityLife/Art/Taxi_Light.png", optimize=True)


def taxi(body):
    dg = bpy.context.evaluated_depsgraph_get()
    # ---- the roof sign: a tapered box with rounded corners on a dark base, on the roof over the front seats
    hit = bpy.context.scene.ray_cast(dg, Vector((0, -0.12, 3)), Vector((0, 0, -1)))
    z = hit[1].z
    bm = bmesh.new()
    uvl = bm.loops.layers.uv.new("uv")

    def block(hx0, hy0, hx1, hy1, z0, z1, face):
        ring = []
        for hx, hy, h in ((hx0, hy0, z0), (hx1, hy1, z1 - 0.012), (hx1 - 0.012, hy1 - 0.012, z1)):
            r = min(0.02, hy * 0.5)
            pts = [(cx + r * math.cos(t), cy + r * math.sin(t)) for cx, cy, t0 in ((hx - r, hy - r, 0), (-hx + r, hy - r, 90), (-hx + r, -hy + r, 180), (hx - r, -hy + r, 270))
                   for t in (math.radians(t0 + 22.5 * i) for i in range(5))]
            ring.append([bm.verts.new((x, -0.12 + y, h)) for x, y in pts])
        fs = [bm.faces.new((a[i], a[(i + 1) % 20], b[(i + 1) % 20], b[i])) for a, b in zip(ring, ring[1:]) for i in range(20)] + [bm.faces.new(ring[-1])]
        for f in fs:
            f.normal_update()
            for l in f.loops:
                p = l.vert.co
                if face and abs(f.normal.y) > 0.8:
                    u = p.x / hx0 * (1 if f.normal.y < 0 else -1)
                    l[uvl].uv = (0.625 + 0.36 * u, 1 - (0.37 - 0.36 * (p.z - z0) / (z1 - z0)))
                else:
                    l[uvl].uv = (0.27 if face else 0.1, 0.9)
    block(0.20, 0.075, 0.20, 0.075, z - 0.012, z + 0.022, False)
    block(0.175, 0.055, 0.155, 0.04, z + 0.022, z + 0.135, True)
    me = bpy.data.meshes.new("Taxi_Roof")
    bm.to_mesh(me)
    roof = bpy.data.objects.new("Taxi_Roof", me)
    bpy.context.scene.collection.objects.link(roof)
    # ---- the door lettering: the front doors' own surface, 4 mm out
    y0, y1, z0, z1 = -0.56, 0.16, 0.715, 0.925
    bm = bmesh.new()
    bm.from_mesh(body.data)
    bm.transform(body.matrix_world)
    bm.faces.ensure_lookup_table()
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if abs(f.normal.x) < 0.75 or abs(f.calc_center_median().x) < 0.75], context="FACES")
    for co, no in (((0, y0, 0), (0, -1, 0)), ((0, y1, 0), (0, 1, 0)), ((0, 0, z0), (0, 0, -1)), ((0, 0, z1), (0, 0, 1))):
        bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=co, plane_no=no, clear_outer=True)
    uvl = bm.loops.layers.uv.active or bm.loops.layers.uv.new("uv")
    for f in bm.faces:
        sd = 1 if f.calc_center_median().x > 0 else -1
        f.material_index = 0
        for l in f.loops:
            u = (l.vert.co.y - y0) / (y1 - y0)
            l[uvl].uv = (u if sd > 0 else 1 - u, 0.6 * (l.vert.co.z - z0) / (z1 - z0))
    for v in bm.verts:
        v.co.x += 0.004 if v.co.x > 0 else -0.004
    me = bpy.data.meshes.new("Taxi_Doors")
    bm.to_mesh(me)
    doors = bpy.data.objects.new("Taxi_Doors", me)
    bpy.context.scene.collection.objects.link(doors)
    print("roof at %.2f, roof sign %d faces, doors %d faces, x %.3f to %.3f" % (z, len(roof.data.polygons), len(me.polygons), min(v.co.x for v in me.vertices), max(v.co.x for v in me.vertices)))
    return [roof, doors]


def heights(body, wheels, size=512, arch_x=0.74):
    """How high above the road and how far along the car each point of the body picture lies, and if it lies inside a
    wheel arch, where the bare paint showed through the spokes."""
    me = body.data
    uv = me.uv_layers.active.data
    me.calc_loop_triangles()
    out = np.full((size, size, 2), 9.0, np.float32)
    arch = np.full((size, size), 2, np.uint8)
    for t in me.loop_triangles:
        if "Body" not in me.materials[t.material_index].name:
            continue
        p = np.array([(uv[l].uv.x * size, (1 - uv[l].uv.y) * size) for l in t.loops])
        w = np.array([(lambda c: (c.z, -c.y))(body.matrix_world @ me.vertices[v].co) for v in t.vertices])
        mid = sum((body.matrix_world @ me.vertices[v].co for v in t.vertices), Vector()) / 3
        inside = abs(mid.x) < arch_x and mid.z < 0.78 and min(abs(-mid.y - y) for y in wheels) < 0.44
        lo, hi = np.floor(p.min(0)).astype(int) - 1, np.ceil(p.max(0)).astype(int) + 1
        lo, hi = np.maximum(lo, 0), np.minimum(hi, size)
        if (hi <= lo).any():
            continue
        x, y = np.meshgrid(np.arange(lo[0], hi[0]) + 0.5, np.arange(lo[1], hi[1]) + 0.5)
        d = (p[1, 1] - p[2, 1]) * (p[0, 0] - p[2, 0]) + (p[2, 0] - p[1, 0]) * (p[0, 1] - p[2, 1])
        if abs(d) < 1e-9:
            continue
        a = ((p[1, 1] - p[2, 1]) * (x - p[2, 0]) + (p[2, 0] - p[1, 0]) * (y - p[2, 1])) / d
        b = ((p[2, 1] - p[0, 1]) * (x - p[2, 0]) + (p[0, 0] - p[2, 0]) * (y - p[2, 1])) / d
        c = 1 - a - b
        ok = (a > -0.02) & (b > -0.02) & (c > -0.02)
        sub = out[lo[1]:hi[1], lo[0]:hi[0]]
        new = a[..., None] * w[0] + b[..., None] * w[1] + c[..., None] * w[2]
        part = arch[lo[1]:hi[1], lo[0]:hi[0]]
        part[ok] = np.minimum(part[ok], inside)                            # only where no outside face shares the paint
        ok &= (sub[..., 0] > 8.9) | (new[..., 0] > sub[..., 0])              # hidden faces share the hood's paint: the highest counts
        sub[ok] = new[ok]
    return np.stack([np.clip(out[..., 0] * 100, 0, 255), np.clip((out[..., 1] + 3) * 40, 0, 255), (arch == 1) * 255], -1).round().astype(np.uint8)      # cm, and 1/40 m from 3 m back


def main():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    truck = load(TRUCK)
    h = {"Truck": heights(next(o for o in truck if o.name.startswith("TruckBody")), (1.595, -1.595))}
    drop(truck)
    car = load(CAR)
    body = next(o for o in car if o.name.startswith("CarBody"))
    h["Car"] = heights(body, (1.365, -1.365))
    np.savez_compressed(ROOT + "/Tools/world/vehicle_heights.npz", **h)
    signs()
    out = taxi(body)
    drop(car)
    for k, n in enumerate(PEOPLE):
        out += driver(n, k)
    bpy.ops.object.select_all(action="DESELECT")
    for o in out:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=A + "CityLife/Art/Car_Drivers.fbx", use_selection=True, object_types={"MESH"}, axis_forward="-Z", axis_up="Y",
                             bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)


if __name__ == "__main__":
    main()
