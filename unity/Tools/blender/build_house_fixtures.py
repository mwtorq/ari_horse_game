"""Bathroom fixtures for the ranch house: a close-coupled toilet, a clawfoot tub and a pedestal sink.

Run: python3 -I build_house_fixtures.py -- <unity_art_dir>
Writes Models/H_toilet.fbx, H_clawfoot_tub.fbx, H_pedestal_sink.fbx. Original work (no third-party assets).
Each is lofted from rounded rings, then subdivided and smooth shaded so the porcelain reads as glazed and
curved. Origin at the floor, front facing Blender -Y (as the Poly Haven furniture), so house.json places
them like the other props. Materials: ip_porcelain, ip_chrome, trough_water (contract with the scene builder).
"""
import bpy, bmesh, math, os, sys
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:]
ART = argv[-1]
MODELS = os.path.join(ART, "Models")


def ring(a, b, z, cy=0.0, cx=0.0, n=32, p=2.6):
    """Superellipse ring (half widths a in x, b in y) at height z, counter-clockwise seen from above."""
    pts = []
    for i in range(n):
        t = 2 * math.pi * i / n
        c, s = math.cos(t), math.sin(t)
        pts.append(Vector((cx + a * math.copysign(abs(c) ** (2 / p), c), cy + b * math.copysign(abs(s) ** (2 / p), s), z)))
    return pts


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def part(name, material, rings, cap_bottom=True, cap_top=False, subsurf=2, smooth=True):
    """A lofted part. Rings go from the outside bottom upward (and for a vessel, over the rim and down
    inside); faces point away from the axis on the way up."""
    bm = bmesh.new()
    vs = [[bm.verts.new(p) for p in r] for r in rings]
    n = len(rings[0])
    for a, b in zip(vs[:-1], vs[1:]):
        for i in range(n):
            j = (i + 1) % n
            bm.faces.new((a[i], a[j], b[j], b[i]))
    if cap_bottom:
        bm.faces.new(vs[0][::-1])
    if cap_top:
        bm.faces.new(vs[-1])
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    if subsurf:
        m = ob.modifiers.new("s", 'SUBSURF')
        m.levels = m.render_levels = subsurf
    for poly in me.polygons:
        poly.use_smooth = smooth
    return ob


def block(name, material, lo, hi, bevel=0.02, segments=3):
    """A box with rounded edges (tank, lid)."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    c = [(a + b) / 2 for a, b in zip(lo, hi)]
    s = [b - a for a, b in zip(lo, hi)]
    for v in bm.verts:
        v.co = Vector((c[0] + v.co.x * s[0], c[1] + v.co.y * s[1], c[2] + v.co.z * s[2]))
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    bv = ob.modifiers.new("b", 'BEVEL')
    bv.width = bevel
    bv.segments = segments
    bv.limit_method = 'NONE'
    for poly in me.polygons:
        poly.use_smooth = True
    ob["flat_big"] = 1                      # after the bevel: big faces flat, the rounded edges smooth
    return ob


def tube(name, material, pts, r, sides=10):
    """A round bar along a polyline (taps, spouts, pipes)."""
    bm = bmesh.new()
    rings = []
    for k, p in enumerate(pts):
        p = Vector(p)
        d = (Vector(pts[min(k + 1, len(pts) - 1)]) - Vector(pts[max(k - 1, 0)])).normalized()
        up = Vector((0, 0, 1)) if abs(d.z) < 0.9 else Vector((1, 0, 0))
        u = d.cross(up).normalized()
        w = d.cross(u).normalized()
        rings.append([bm.verts.new(p + (u * math.cos(2 * math.pi * i / sides) + w * math.sin(2 * math.pi * i / sides)) * r) for i in range(sides)])
    for a, b in zip(rings[:-1], rings[1:]):
        for i in range(sides):
            j = (i + 1) % sides
            bm.faces.new((a[i], a[j], b[j], b[i]))
    bm.faces.new(rings[0][::-1])
    bm.faces.new(rings[-1])
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    for poly in me.polygons:
        poly.use_smooth = True
    return ob


def ball(name, material, c, r, scale=(1, 1, 1)):
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=12, v_segments=8, radius=r)
    for v in bm.verts:
        v.co = Vector((c[0] + v.co.x * scale[0], c[1] + v.co.y * scale[1], c[2] + v.co.z * scale[2]))
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    for poly in me.polygons:
        poly.use_smooth = True
    return ob


def finish(objs, name):
    """Apply modifiers, recalc normals outward, join, export."""
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    for o in objs:
        bm = bmesh.new(); bm.from_mesh(o.data)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        bm.to_mesh(o.data); bm.free()
        bpy.context.view_layer.objects.active = o
        for m in list(o.modifiers):
            bpy.ops.object.modifier_apply(modifier=m.name)
        if o.get("flat_big"):
            for poly in o.data.polygons:
                poly.use_smooth = poly.area < 0.0015
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = ob.data.name = name
    ob.data.calc_loop_triangles()
    if len(ob.data.loop_triangles) > 6000:        # phone budget: keep the curves, drop the extra rings
        dec = ob.modifiers.new("d", 'DECIMATE')
        dec.ratio = 6000 / len(ob.data.loop_triangles)
        bpy.ops.object.modifier_apply(modifier=dec.name)
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    ob.data.calc_loop_triangles()
    print("RESULT fixture", name, "tris", len(ob.data.loop_triangles))
    # footprint for the collider, next to the furniture's
    import json
    co = [v.co for v in ob.data.vertices]
    size = [round(max(c[k] for c in co) - min(c[k] for c in co), 3) for k in range(3)]
    sp = os.path.join(ART, "..", "Data", "house_props.json")
    d = json.load(open(sp)) if os.path.exists(sp) else {"items": []}
    d["items"] = [i for i in d["items"] if i["model"] != name] + [{"model": name, "size": size}]
    json.dump(d, open(sp, "w"), indent=1)
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)


bpy.ops.wm.read_factory_settings(use_empty=True)

# ------------------------------------------------------------------ toilet (close-coupled, seat down, lid up)
# Bowl and pedestal in one loft: foot, waist, the bowl swelling forward, the rim, then down inside to the trap.
bowl = part("bowl", "ip_porcelain", [
    ring(0.115, 0.19, 0.0, cy=0.03),
    ring(0.12, 0.195, 0.025, cy=0.03),
    ring(0.1, 0.16, 0.12, cy=0.02),
    ring(0.115, 0.18, 0.22, cy=-0.01),
    ring(0.16, 0.235, 0.31, cy=-0.045),
    ring(0.182, 0.262, 0.375, cy=-0.06),
    ring(0.185, 0.265, 0.398, cy=-0.062),
    ring(0.168, 0.244, 0.405, cy=-0.064),          # over the rim
    ring(0.15, 0.218, 0.392, cy=-0.066),
    ring(0.125, 0.18, 0.33, cy=-0.058),            # inside the bowl
    ring(0.085, 0.12, 0.26, cy=-0.035),
    ring(0.05, 0.065, 0.215, cy=-0.01),
], cap_bottom=True)
water = part("water", "trough_water", [ring(0.074, 0.1, 0.245, cy=-0.028)], cap_bottom=False, cap_top=True, subsurf=0)
# Seat: an oval ring on the rim (wood-look white plastic is porcelain colored here).
seat_rings = [ring(0.188, 0.27, 0.403, cy=-0.066), ring(0.19, 0.272, 0.425, cy=-0.066),
              ring(0.13, 0.18, 0.425, cy=-0.072), ring(0.128, 0.178, 0.403, cy=-0.072)]
seat = part("seat", "ip_seat", seat_rings, cap_bottom=False, subsurf=1)
seat.data.polygons.foreach_set("use_smooth", [True] * len(seat.data.polygons))
bm = bmesh.new(); bm.from_mesh(seat.data)
bm.verts.ensure_lookup_table()
n = 32
for i in range(n):                                  # close the bottom of the ring
    j = (i + 1) % n
    bm.faces.new((bm.verts[3 * n + i], bm.verts[3 * n + j], bm.verts[j], bm.verts[i]))
bm.to_mesh(seat.data); bm.free()
# Lid: raised, leaning back against the tank.
lid = part("lid", "ip_seat", [ring(0.178, 0.248, 0.0), ring(0.19, 0.26, 0.005), ring(0.19, 0.26, 0.017), ring(0.18, 0.25, 0.024)],
           cap_bottom=True, cap_top=True, subsurf=0)
lid.rotation_euler = (math.radians(-100), 0, 0)
lid.location = (0, 0.175, 0.43 + 0.255)
# Tank: a rounded block on the back of the bowl, with its lid and the flush lever.
tank = block("tank", "ip_porcelain", (-0.21, 0.17, 0.39), (0.21, 0.36, 0.76), bevel=0.035, segments=4)
tlid = block("tlid", "ip_porcelain", (-0.225, 0.155, 0.76), (0.225, 0.375, 0.795), bevel=0.012, segments=3)
neck = block("neck", "ip_porcelain", (-0.13, 0.14, 0.33), (0.13, 0.24, 0.41), bevel=0.03, segments=3)
lever = tube("lever", "ip_chrome", [(-0.17, 0.165, 0.69), (-0.17, 0.15, 0.69), (-0.1, 0.148, 0.692)], 0.008)
lever_base = ball("lever_base", "ip_chrome", (-0.17, 0.168, 0.69), 0.022, (1, 0.35, 1))
hinges = [block("hinge%d" % k, "ip_chrome", (x - 0.025, 0.16, 0.405), (x + 0.025, 0.2, 0.43), bevel=0.006) for k, x in enumerate((-0.09, 0.09))]
caps = [ball("cap%d" % k, "ip_porcelain", (x, 0.02, 0.03), 0.018, (1, 1, 0.8)) for k, x in enumerate((-0.135, 0.135))]
supply = tube("supply", "ip_chrome", [(-0.16, 0.36, 0.08), (-0.16, 0.3, 0.12), (-0.16, 0.28, 0.4)], 0.006)
valve = ball("valve", "ip_chrome", (-0.16, 0.37, 0.08), 0.02)
finish([bowl, water, seat, lid, tank, tlid, neck, lever, lever_base, supply, valve] + hinges + caps, "H_toilet")

# ------------------------------------------------------------------ clawfoot tub (rolled rim, ball-and-claw feet)
L, Wd = 0.82, 0.36                                  # half length (y) and half width (x) at the rim
tub = part("tub", "ip_porcelain", [
    ring(Wd - 0.11, L - 0.12, 0.17, p=2.3),
    ring(Wd - 0.06, L - 0.07, 0.2, p=2.3),
    ring(Wd - 0.02, L - 0.03, 0.32, p=2.4),
    ring(Wd, L, 0.5, p=2.5),
    ring(Wd + 0.012, L + 0.012, 0.6, p=2.5),
    ring(Wd + 0.02, L + 0.02, 0.635, p=2.5),        # rolled rim
    ring(Wd + 0.005, L + 0.005, 0.655, p=2.5),
    ring(Wd - 0.03, L - 0.03, 0.645, p=2.5),
    ring(Wd - 0.04, L - 0.04, 0.6, p=2.5),          # inside
    ring(Wd - 0.06, L - 0.07, 0.42, p=2.4),
    ring(Wd - 0.11, L - 0.14, 0.26, p=2.3),
    ring(Wd - 0.17, L - 0.22, 0.215, p=2.2),
], cap_bottom=True)
feet = []
for sx in (-1, 1):
    for sy in (-1, 1):
        x, y = sx * (Wd - 0.12), sy * (L - 0.2)
        feet.append(tube("leg%d%d" % (sx, sy), "ip_chrome", [(x * 0.92, y * 0.95, 0.22), (x, y, 0.12), (x * 1.04, y * 1.02, 0.055)], 0.028, sides=10))
        feet.append(ball("ball%d%d" % (sx, sy), "ip_chrome", (x * 1.05, y * 1.03, 0.035), 0.035, (1, 1, 1)))
        for k in range(3):                          # claws
            a = math.atan2(sy, sx) + (k - 1) * 0.7
            feet.append(tube("claw%d%d%d" % (sx, sy, k), "ip_chrome", [(x * 1.04 + 0.01 * math.cos(a), y * 1.02 + 0.01 * math.sin(a), 0.06),
                                                                  (x * 1.05 + 0.04 * math.cos(a), y * 1.03 + 0.04 * math.sin(a), 0.03),
                                                                  (x * 1.05 + 0.045 * math.cos(a), y * 1.03 + 0.045 * math.sin(a), 0.004)], 0.009, sides=6))
# taps and spout at the back (+y) end, rising from the floor on two pipes
for sx in (-1, 1):
    feet.append(tube("pipe%d" % sx, "ip_chrome", [(sx * 0.09, L + 0.06, 0.0), (sx * 0.09, L + 0.06, 0.62), (sx * 0.09, L + 0.02, 0.7)], 0.012))
    feet.append(ball("tap%d" % sx, "ip_chrome", (sx * 0.09, L + 0.02, 0.73), 0.026, (1, 1, 0.6)))
feet.append(tube("spout", "ip_chrome", [(0, L + 0.05, 0.69), (0, L + 0.03, 0.78), (0, L - 0.06, 0.76), (0, L - 0.08, 0.7)], 0.014))
feet.append(tube("bar", "ip_chrome", [(-0.09, L + 0.04, 0.69), (0.09, L + 0.04, 0.69)], 0.012))
finish([tub] + feet, "H_clawfoot_tub")

# ------------------------------------------------------------------ pedestal sink
ped = part("ped", "ip_porcelain", [
    ring(0.13, 0.11, 0.0, cy=0.0), ring(0.13, 0.11, 0.03), ring(0.08, 0.07, 0.1), ring(0.065, 0.06, 0.4),
    ring(0.075, 0.07, 0.6), ring(0.12, 0.1, 0.7), ring(0.06, 0.05, 0.72)], cap_bottom=True, subsurf=2)
basin = part("basin", "ip_porcelain", [
    ring(0.12, 0.1, 0.66, cy=-0.02, p=2.3),
    ring(0.27, 0.21, 0.79, cy=-0.04, p=2.6),
    ring(0.29, 0.23, 0.84, cy=-0.04, p=2.8),
    ring(0.285, 0.225, 0.865, cy=-0.04, p=2.8),
    ring(0.24, 0.17, 0.86, cy=-0.05, p=2.6),        # over the rim
    ring(0.22, 0.15, 0.82, cy=-0.05, p=2.4),
    ring(0.15, 0.1, 0.75, cy=-0.05, p=2.2),
    ring(0.04, 0.035, 0.725, cy=-0.05, p=2.0),
], cap_bottom=True)
splash = block("splash", "ip_porcelain", (-0.29, 0.13, 0.84), (0.29, 0.2, 0.98), bevel=0.025, segments=3)
drain = part("drain", "ip_chrome", [ring(0.022, 0.022, 0.728, cy=-0.05, n=12)], cap_bottom=False, cap_top=True, subsurf=0)
bits = [splash, drain]
for sx in (-1, 1):
    bits.append(tube("tap%d" % sx, "ip_chrome", [(sx * 0.13, 0.14, 0.865), (sx * 0.13, 0.14, 0.93)], 0.014))
    bits.append(ball("knob%d" % sx, "ip_chrome", (sx * 0.13, 0.14, 0.945), 0.022, (1.3, 1.3, 0.55)))
bits.append(tube("spout", "ip_chrome", [(0, 0.15, 0.865), (0, 0.15, 0.95), (0, 0.08, 0.97), (0, 0.03, 0.93)], 0.012))
finish([ped, basin] + bits, "H_pedestal_sink")
