"""The scuba set as the rider wears it (B1524): mask, regulator, air tank with its harness and weight belt, and fins.

Run (pip bpy 4.2 works):  python3 -I Tools/blender/build_divekit.py -- Assets [--preview folder]

Fitted to each rider by casting rays at Rider_F.fbx and Rider_M.fbx in their rest pose, so nothing floats or cuts in.
Writes Assets/Economy/Art/Models/DiveKitF.fbx and DiveKitM.fbx (parts Mask, Tank, FinL and FinR, in the rider's own rest
coordinates) and Assets/Economy/Art/divekit_materials.json. Economy/Editor/DiveBuild.cs makes prefabs of them, and
Economy/Scripts/DiveKit.cs hangs each part on its bone. All modeled here: no outside art.
"""
import json
import math
import os
import sys

import bpy
import bmesh
from mathutils import Vector
from mathutils.bvhtree import BVHTree

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS = os.path.abspath(argv[0])
PREVIEW = os.path.abspath(argv[argv.index("--preview") + 1]) if "--preview" in argv else ""
TAU = math.tau
MATERIALS = dict(
    kit_rubber=((0.018, 0.019, 0.021), 0.35, 0.0),
    kit_web=((0.035, 0.037, 0.042), 0.12, 0.0),
    kit_lens=((0.03, 0.09, 0.11), 0.96, 0.0),
    kit_trim=((0.05, 0.30, 0.42), 0.45, 0.0),
    kit_tank=((0.78, 0.56, 0.07), 0.55, 0.0),
    kit_steel=((0.62, 0.64, 0.66), 0.62, 0.85),
    kit_suit=((0.022, 0.026, 0.034), 0.30, 0.0),
    kit_lead=((0.20, 0.21, 0.23), 0.35, 0.3),
)
MATS = {}


def materials():
    MATS.clear()
    for name, (color, smooth, metal) in MATERIALS.items():
        m = bpy.data.materials.new(name)
        m.use_nodes = True
        b = m.node_tree.nodes["Principled BSDF"]
        b.inputs["Base Color"].default_value = (*color, 1)
        b.inputs["Roughness"].default_value = 1 - smooth
        b.inputs["Metallic"].default_value = metal
        MATS[name] = m


def tree(names):
    V, F = [], []
    for o in bpy.data.objects:
        if o.type == 'MESH' and any(o.name.startswith(n) for n in names):
            n = len(V)
            V += [o.matrix_world @ v.co for v in o.data.vertices]
            F += [[i + n for i in p.vertices] for p in o.data.polygons]
    return BVHTree.FromPolygons(V, F), V


class Part:
    def __init__(self, name):
        self.name, self.bm, self.mats = name, bmesh.new(), []
        self.bm.loops.layers.uv.new("UVMap")

    def loft(self, rings, mat, caps=(True, True), wrap=True, smooth=True):
        """Skin over rings of points; each loft is closed, so its faces can be turned outward surely."""
        if mat not in self.mats:
            self.mats.append(mat)
        V = [[self.bm.verts.new(p) for p in r] for r in rings]
        m, new = len(rings[0]), []
        for a, b in zip(V, V[1:]):
            for j in range(m if wrap else m - 1):
                k = (j + 1) % m
                new.append(self.bm.faces.new((a[j], a[k], b[k], b[j])))
        if caps[0]:
            new.append(self.bm.faces.new(V[0]))
        if caps[1]:
            new.append(self.bm.faces.new(V[-1]))
        for f in new:
            f.material_index, f.smooth = self.mats.index(mat), smooth
        bmesh.ops.recalc_face_normals(self.bm, faces=new)

    def tube(self, pts, r, mat, sides=10, closed=False):
        pts = [Vector(p) for p in pts]
        n, s, rings = len(pts), None, []
        for i, p in enumerate(pts):
            d = (pts[(i + 1) % n if closed else min(i + 1, n - 1)] - pts[(i - 1) % n if closed else max(i - 1, 0)]).normalized()
            s = (d.orthogonal() if s is None else s - d * s.dot(d)).normalized()
            t = d.cross(s)
            rr = r[i] if isinstance(r, (list, tuple)) else r
            rings.append([p + (s * math.cos(k * TAU / sides) + t * math.sin(k * TAU / sides)) * rr for k in range(sides)])
        if closed:
            rings.append(rings[0])
        self.loft(rings, mat, (not closed, not closed))

    def lathe(self, at, axis, prof, mat, sides=24):
        q = Vector((0, 0, 1)).rotation_difference(Vector(axis).normalized())
        self.loft([[Vector(at) + q @ Vector((math.cos(k * TAU / sides) * max(r, 1e-4), math.sin(k * TAU / sides) * max(r, 1e-4), h)) for k in range(sides)] for h, r in prof], mat)

    def band(self, pts, outs, along, width, thick, mat, closed=False):
        """A strap: pts lie on the body, outs point away from it, along gives the strap's width direction at each point."""
        rings = []
        for p, o, w in zip(pts, outs, along):
            p, o, w = Vector(p), Vector(o).normalized(), Vector(w).normalized() * width / 2
            rings.append([p - w, p - w + o * thick, p + w + o * thick, p + w])
        if closed:
            rings.append(rings[0])
        self.loft(rings, mat, (not closed, not closed), smooth=False)

    def box(self, c, s, mat, right=(1, 0, 0), up=(0, 0, 1), soft=0.12):
        c, x, z = Vector(c), Vector(right).normalized(), Vector(up).normalized()
        y = z.cross(x)
        k = min(s) * soft
        self.loft([[c + x * a * (s[0] / 2 - e) + y * b * (s[1] / 2 - e) + z * h for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
                   for h, e in ((-s[2] / 2, k), (-s[2] / 2 + k, 0), (s[2] / 2 - k, 0), (s[2] / 2, k))], mat, smooth=False)

    def finish(self):
        me = bpy.data.meshes.new(self.name)
        self.bm.to_mesh(me)
        self.bm.free()
        for m in self.mats:
            me.materials.append(MATS[m])
        o = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(o)
        return o


def oval(a, w, h, e=0.72):
    c, s = math.cos(a), math.sin(a)
    return math.copysign(abs(c) ** e, c) * w, math.copysign(abs(s) ** e, s) * h


def mask(body, hair, eye, nose):
    p = Part("Mask")
    c = Vector((0, nose - 0.016, eye - 0.012))
    n = 40
    ring = lambda w, h, y: [Vector((c.x + q[0], y, c.z + q[1])) for q in (oval(k * TAU / n, w, h) for k in range(n))]
    W, H = 0.074, 0.050
    back = []                                              # the soft skirt follows the face
    for q in ring(W * 0.95, H * 0.93, 0):
        hit = body.ray_cast(Vector((q.x, -0.6, q.z)), Vector((0, 1, 0)))[0]
        back.append(Vector((q.x, min(hit.y if hit else -0.06, eye * 0 - 0.055) - 0.001, q.z)))
    mid = [Vector((a.x * 1.03, (a.y + c.y) / 2 + 0.004, c.z + (a.z - c.z) * 1.03)) for a in back]
    p.loft([back, mid, ring(W * 0.98, H * 0.97, c.y + 0.008)], "kit_rubber", (False, False))
    p.loft([ring(W * 0.97, H * 0.96, c.y + 0.010), ring(W * 1.04, H * 1.05, c.y + 0.008), ring(W * 1.05, H * 1.06, c.y), ring(W * 1.01, H * 1.01, c.y - 0.006),
            ring(W * 0.90, H * 0.87, c.y - 0.006), ring(W * 0.88, H * 0.85, c.y - 0.001)], "kit_trim", (False, False))
    p.loft([ring(W * 0.90, H * 0.88, c.y + 0.004), ring(W * 0.90, H * 0.88, c.y - 0.002)], "kit_lens", smooth=False)
    # the strap round the back of the head, over the hair
    z0, ctr = c.z + 0.008, Vector((0, -0.03, 0))
    pts, outs, m = [], [], 30
    side = -0.075
    for k in range(m + 1):
        a = -0.45 + (math.pi + 0.90) * k / m               # from the right temple round behind to the left one
        d = Vector((math.cos(a), math.sin(a), 0))
        z = z0 + 0.022 * max(0.0, math.sin(a))
        o = Vector((ctr.x, ctr.y, z))
        far = 0.06
        for t, slack in ((body, 0), (hair, 0)):
            hit = t.ray_cast(o + d * 0.4, -d)[0] if t else None
            if hit:
                far = max(far, min((hit - o).length, 0.105) + slack)
        pts.append((o, d, far))
    far = [q[2] for q in pts]
    far = [max(far[max(0, i - 2):i + 3]) for i in range(len(far))]
    far = [sum(far[max(0, i - 2):i + 3]) / len(far[max(0, i - 2):i + 3]) for i in range(len(far))]
    P = [o + d * (f + 0.002) for (o, d, _), f in zip(pts, far)]
    P = [Vector((W * 1.03, c.y + 0.006, z0 - 0.004))] + P + [Vector((-W * 1.03, c.y + 0.006, z0 - 0.004))]
    D = [Vector((1, 0, 0))] + [d for _, d, _ in pts] + [Vector((-1, 0, 0))]
    p.band(P, D, [(0, 0, 1)] * len(P), 0.022, 0.003, "kit_rubber")
    for s in (-1, 1):
        p.box((s * (W * 1.05 + 0.002), c.y + 0.012, z0 - 0.004), (0.008, 0.020, 0.026), "kit_trim")
    # the regulator in the mouth
    mz = eye - 0.086
    hit = body.ray_cast(Vector((0, -0.6, mz)), Vector((0, 1, 0)))[0]
    y = hit.y
    p.lathe((0, y + 0.006, mz), (0, -1, 0), [(0, 0.014), (0.016, 0.013), (0.018, 0.028), (0.024, 0.032), (0.040, 0.032), (0.046, 0.029), (0.047, 0.0)], "kit_rubber")
    p.lathe((0, y - 0.040, mz), (0, -1, 0), [(0, 0.022), (0.004, 0.021), (0.006, 0.0)], "kit_trim", 20)
    p.loft([[Vector((x, y - 0.018 + math.cos(k * TAU / 12) * 0.012, mz - 0.030 + math.sin(k * TAU / 12) * r - abs(x) * 0.25)) for k in range(12)] for x, r in ((-0.040, 0.007), (-0.020, 0.010), (0, 0.011), (0.020, 0.010), (0.040, 0.007))], "kit_rubber")
    port = Vector((-0.036, y - 0.024, mz))
    p.lathe((-0.026, y - 0.024, mz), (-1, 0, 0), [(0, 0.009), (0.016, 0.009), (0.016, 0.0)], "kit_steel", 12)
    return p.finish(), port


def tank(torso, top, waist, length):
    p = Part("Tank")
    ray = lambda o, d, far=0.5: torso.ray_cast(Vector(o) + Vector(d) * far, -Vector(d))[0]
    ys = [h.y for h in (ray((x, 0, z), (0, 1, 0)) for z in (top - 0.06, top - 0.15, top - 0.25) for x in (-0.06, 0, 0.06)) if h]
    yb = max(ys) + 0.004
    # the back plate, hollowed to the back, then the cylinder in two bands
    p.loft([[Vector((x, yb + dy, z)) for x, dy in ((-w, 0.0), (0, 0.004), (w, 0.0), (w, 0.012), (0, 0.020), (-w, 0.012))] for z, w in
            ((top - 0.42, 0.045), (top - 0.40, 0.075), (top - 0.22, 0.090), (top - 0.05, 0.105), (top - 0.02, 0.085))], "kit_rubber")
    R = 0.082
    c = Vector((0, yb + 0.022 + R, 0))
    z1, z0 = top + 0.005, top + 0.005 - length
    p.lathe((c.x, c.y, z0), (0, 0, 1), [(0.075, R), (length - 0.085, R), (length - 0.050, R * 0.93), (length - 0.022, R * 0.70), (length - 0.006, R * 0.36), (length, 0.024), (length + 0.014, 0.022)], "kit_tank", 32)
    p.lathe((c.x, c.y, z0), (0, 0, 1), [(-0.012, 0.0), (-0.012, R * 0.86), (0.0, R + 0.005), (0.080, R + 0.005), (0.084, R)], "kit_rubber", 32)
    for z in (top - 0.12, top - 0.27):                     # the cam bands
        pts, outs = [], []
        for k in range(36):
            a = -math.pi / 2 + TAU * k / 36
            d = Vector((math.cos(a), math.sin(a), 0))
            pts.append(c + d * (R + 0.001) + Vector((0, 0, z)))
            outs.append(d)
        p.band(pts, outs, [(0, 0, 1)] * 36, 0.040, 0.004, "kit_web", closed=True)
        p.box((R * 0.72, c.y + R * 0.74, z), (0.040, 0.012, 0.046), "kit_steel", right=(0.7, -0.7, 0))
    # valve, knob and first stage
    zv = z1 + 0.014
    p.lathe((c.x, c.y, zv - 0.002), (0, 0, 1), [(0, 0.017), (0.040, 0.017), (0.046, 0.012), (0.046, 0)], "kit_steel", 16)
    p.lathe((c.x + 0.012, c.y, zv + 0.022), (1, 0, 0), [(0, 0.010), (0.022, 0.010), (0.023, 0.021), (0.045, 0.020), (0.047, 0.0)], "kit_rubber", 14)
    p.lathe((c.x, c.y - 0.012, zv + 0.024), (0, -1, 0), [(0, 0.015), (0.012, 0.020), (0.034, 0.020), (0.038, 0.013), (0.038, 0)], "kit_steel", 18)
    port = Vector((c.x - 0.030, c.y - 0.032, zv + 0.022))
    p.box((c.x, yb + 0.016, top - 0.36), (0.05, 0.006, 0.05), "kit_suit")     # a pad behind the tank; it also carries the wetsuit's material to the game
    p.lathe((c.x - 0.016, c.y - 0.032, zv + 0.022), (-1, 0, 0), [(0, 0.008), (0.016, 0.008), (0.016, 0)], "kit_steel", 10)
    # shoulder straps, laid over the shirt from the plate to the belt
    for s in (-1, 1):
        pts, outs, n = [], [], 26
        for k in range(n + 1):
            t = k / n
            a = math.radians(38 + (222 - 38) * t)            # behind the shoulder, over it, down the chest
            x = s * (0.085 + 0.030 * math.sin(math.pi * t) + 0.02 * t)
            o = Vector((x, -0.02, top - 0.20))
            d = Vector((0, math.cos(a), math.sin(a)))
            h = ray(o, d)
            pts.append(h + d * 0.003 if h else o + d * 0.2)
            outs.append(d)
        r = [(q - Vector((q.x, -0.02, top - 0.20))).length for q in pts]
        r = [max(r[max(0, i - 1):i + 2]) for i in range(len(r))]
        r = [sum(r[max(0, i - 2):i + 3]) / len(r[max(0, i - 2):i + 3]) for i in range(len(r))]
        pts = [Vector((q.x, -0.02, top - 0.20)) + d * e for q, d, e in zip(pts, outs, r)]
        pts = [Vector((s * 0.070, yb + 0.008, top - 0.05))] + pts
        outs = [Vector((0, 1, 0))] + outs
        end = pts[-1]
        low = ray((s * 0.125, -0.02, waist), (0, -1, 0))
        for f in (0.35, 0.7, 1.0):
            z = end.z + (waist - end.z) * f
            x = end.x + (s * 0.125 - end.x) * f
            h = ray((x, -0.02, z), (0, -1, 0))
            if h:
                pts.append(h + Vector((0, -0.003, 0)))
                outs.append(Vector((0, -1, 0)))
        p.band(pts, outs, [(1, 0, 0)] * len(pts), 0.050, 0.006, "kit_web")
        b = pts[len(pts) // 2 + 4]
        p.box(b + outs[len(pts) // 2 + 4] * 0.006, (0.056, 0.030, 0.006), "kit_steel", up=outs[len(pts) // 2 + 4])
    # the weight belt
    pts, outs, m = [], [], 40
    for k in range(m):
        a = -math.pi / 2 + TAU * k / m
        d = Vector((math.cos(a), math.sin(a), 0))
        h = ray((0, -0.02, waist), d)
        pts.append((h - Vector((0, -0.02, waist))).length if h else 0.14)
        outs.append(d)
    pts = [max(pts[i - 1], pts[i], pts[(i + 1) % m]) for i in range(m)]
    pts = [(pts[i - 1] + pts[i] * 2 + pts[(i + 1) % m]) / 4 for i in range(m)]
    P = [Vector((0, -0.02, waist)) + d * (e + 0.003) for e, d in zip(pts, outs)]
    p.band(P, outs, [(0, 0, 1)] * m, 0.050, 0.006, "kit_web", closed=True)
    p.box(P[0] + outs[0] * 0.008, (0.070, 0.056, 0.008), "kit_steel", right=(1, 0, 0), up=outs[0])
    for i in (5, 9, m - 9, m - 5):
        r = Vector((0, 0, 1)).cross(outs[i])
        p.box(P[i] + outs[i] * 0.014, (0.062, 0.075, 0.022), "kit_lead", right=r, up=outs[i], soft=0.25)
    return p.finish(), port


def fin(name, V, s):
    """A paddle fin: the pocket closes over the shoe, the blade has raised rails and a soft center."""
    p = Part(name)
    shoe = [v for v in V if v.x * s > 0 and v.z < 0.10]
    y1, y0 = max(v.y for v in shoe), min(v.y for v in shoe)
    x = (min(v.x for v in shoe) + max(v.x for v in shoe)) / 2
    wide = (max(v.x for v in shoe) - min(v.x for v in shoe)) / 2
    sole = min(v.z for v in shoe)
    n, rings, inner = 20, [], []
    for t in (0.0, 0.10, 0.35, 0.60, 0.80, 0.93, 1.0, 1.04):
        y = y1 - (y1 - y0) * (0.34 + 0.70 * t)
        near = [v for v in shoe if abs(v.y - y) < 0.022]
        hi = max((v.z for v in near), default=sole + 0.03) + 0.007
        hw = max((abs(v.x - x) for v in near), default=wide * 0.7) + 0.007
        if t > 0.95:
            hi, hw = max(hi, sole + 0.034), max(hw, wide * 0.72)
        lo = sole - 0.007
        rings.append([Vector((x + q[0], y, (hi + lo) / 2 + q[1])) for q in (oval(k * TAU / n, hw, (hi - lo) / 2, 0.8) for k in range(n))])
    p.loft(rings, "kit_rubber")
    # the heel strap
    hw, hz = wide + 0.004, sole + 0.045
    ys = y1 - (y1 - y0) * 0.36
    pts, outs = [], []
    for k in range(17):
        a = math.pi * k / 16
        d = Vector((math.cos(a), math.sin(a), 0))
        pts.append(Vector((x + d.x * hw, ys + d.y * (y1 - ys + 0.006), hz + 0.006 * math.sin(a))))
        outs.append(d)
    p.band(pts, outs, [(0, 0, 1)] * 17, 0.022, 0.005, "kit_rubber")
    # the blade
    L, m, top, bot = 0.40, 16, [], []
    y = y0 + 0.055
    W = [-1.0, -0.90, -0.82, -0.45, 0, 0.45, 0.82, 0.90, 1.0]
    for k in range(m + 1):
        t = k / m
        hw = (0.045 + 0.055 * min(1, t * 2.6) ** 0.8 + 0.010 * t) * (1 if t < 0.93 else 1 - 0.10 * ((t - 0.93) / 0.07) ** 2)
        zc = sole + 0.012 - 0.030 * t * t
        row_t, row_b = [], []
        for w in W:
            rail = 0.014 * (1 - t * 0.6) if abs(w) > 0.85 else 0.0
            rib = 0.003 if abs(w) == 0.45 else 0.0
            yy = y - L * t - (0.020 * (1 - w * w) * -1 if t > 0.99 else 0)
            row_t.append(Vector((x + s * 0.03 * t + w * hw, yy, zc + 0.004 + rail + rib)))
            row_b.append(Vector((x + s * 0.03 * t + w * hw, yy, zc - 0.004 - rail * 0.7)))
        top.append(row_t)
        bot.append(row_b)
    p.loft([a + b[::-1] for a, b in zip(top, bot)], "kit_trim", smooth=False)
    return p.finish()


def export(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(filepath=os.path.join(ASSETS, "Economy", "Art", "Models", name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    for o in objs:
        print("RESULT", name, o.name, sum(len(q.vertices) - 2 for q in o.data.polygons), "tris")


def picture(path, eye, at, lens=50):
    sc = bpy.context.scene
    if sc.camera is None:
        sc.render.engine = 'CYCLES'
        sc.cycles.device, sc.cycles.samples, sc.cycles.use_denoising = 'CPU', 20, False
        sc.view_settings.view_transform = 'Standard'
        w = bpy.data.worlds.new("w")
        w.use_nodes = True
        w.node_tree.nodes["Background"].inputs[0].default_value = (0.75, 0.82, 0.88, 1)
        w.node_tree.nodes["Background"].inputs[1].default_value = 0.8
        sc.world = w
        su = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
        su.data.energy, su.data.angle, su.rotation_euler = 2.6, 0.2, (0.7, 0.25, 0.5)
        sc.collection.objects.link(su)
        sc.camera = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
        sc.collection.objects.link(sc.camera)
        sc.render.resolution_x, sc.render.resolution_y = 620, 760
    c = sc.camera
    c.location, c.data.lens = eye, lens
    c.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat('-Z', 'Y').to_euler()
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


def main():
    bones, ports = {}, {}
    for g, hairs, shoulder, waist, length, wear in (("F", ("Hair_ponytail", "Hair_shortBob"), 1.36, 1.03, 0.54, ("Hair_long", "Shirt_Button", "Pants_Jeans", "Shoes_Western")),
                                                    ("M", ("Hair_prettyShort",), 1.46, 1.09, 0.58, ("Hair_prettyShort", "Shirt_Button", "Pants_Jeans", "Shoes_Western"))):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        materials()
        bpy.ops.import_scene.fbx(filepath=os.path.join(ASSETS, "People", "Art", "Models", "Rider_%s.fbx" % g))
        arm = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
        rest = {b.name: arm.matrix_world @ b.head_local for b in arm.data.bones}
        flip = lambda v: [round(-v[0], 4), round(v[2], 4), round(-v[1], 4)]
        bones[g] = {n: flip(rest[n]) for n in ("pelvis", "head", "upperarm_l", "upperarm_r")}
        body, _ = tree(["Body"])
        torso, _ = tree(["Body", "Shirt"])
        hair, _ = tree(hairs)
        _, shoes = tree(["Shoes"])
        eyes = [bpy.data.objects["Eyes"].matrix_world @ v.co for v in bpy.data.objects["Eyes"].data.vertices]
        eye = sum(v.z for v in eyes) / len(eyes)
        nose = min(body.ray_cast(Vector((0, -0.6, eye - d)), Vector((0, 1, 0)))[0].y for d in (0.02, 0.03, 0.035, 0.04))
        m, pm = mask(body, hair, eye, nose)
        t, pt = tank(torso, shoulder, waist, length)
        parts = [m, t, fin("FinL", shoes, 1), fin("FinR", shoes, -1)]
        ports[g] = {"mask": flip(pm), "tank": flip(pt)}
        export(parts, "DiveKit" + g)
        if PREVIEW:
            for o in bpy.data.objects:
                if o.type == 'MESH' and o.name.split("_")[0] in ("Hair", "Shirt", "Pants", "Shoes", "Print", "Cornea"):
                    o.hide_render = o.name not in wear
            mid = shoulder - 0.35
            picture(os.path.join(PREVIEW, "kit%s-front.png" % g), (0.9, -3.2, mid + 0.3), (0, 0, mid - 0.1), 50)
            picture(os.path.join(PREVIEW, "kit%s-back.png" % g), (-1.5, 2.8, mid + 0.7), (0, 0, mid - 0.1), 50)
            picture(os.path.join(PREVIEW, "kit%s-face.png" % g), (0.45, -0.85, eye + 0.05), (0, -0.03, eye - 0.05), 50)
    json.dump({"materials": [dict(name=n, base="", normal="", color=list(c), smoothness=s, metallic=k, cull="back", alphaClip=0.0, emission=0.0) for n, (c, s, k) in MATERIALS.items()]},
              open(os.path.join(ASSETS, "Economy", "Art", "divekit_materials.json"), "w"), indent=1)
    print("RESULT bones", json.dumps(bones))
    print("RESULT ports", json.dumps(ports))


main()
