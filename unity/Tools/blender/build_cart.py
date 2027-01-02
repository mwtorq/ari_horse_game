"""Builds the horse cart of the cart driver job (B1812) and writes it to Assets/Jobs/Data/horse_cart.json:
a two-wheeled dog cart with curved shafts, a driver's bench, a back-to-back bench for the passengers, leaf springs,
a dash, lamps and spoked wheels that are a mesh of their own, so they turn. Our own design, no downloaded model.

    /path/to/bpy-python -I Tools/blender/build_cart.py Assets/Jobs/Data/horse_cart.json [preview-dir [horse.blend]]

Blender axes, meters: x side, y back (the horse is toward -y), z up; the origin is on the ground under the axle.
Jobs/Editor/CartBuild.cs turns it into meshes; the places people sit and hold are in "spots".
horse.blend: the harnessed horse that build_tack.py saves with KEEP=horse.blend, for the preview only.
"""
import json, math, os, sys
import bpy
import numpy as np
from mathutils import Matrix, Vector

OUT = sys.argv[1]
PREVIEW = sys.argv[2] if len(sys.argv) > 2 else None
HORSE = sys.argv[3] if len(sys.argv) > 3 else None
if HORSE: bpy.ops.wm.open_mainfile(filepath=HORSE)
else: bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
MATS = {"cart_wood": ((.30, .17, .085), .5, 0), "cart_paint": ((.045, .115, .075), .38, 0), "cart_iron": ((.05, .05, .055), .45, .6),
        "cart_tire": ((.16, .155, .15), .7, .3), "cart_leather": ((.20, .095, .045), .5, 0), "cart_strap": ((.022, .017, .014), .7, 0), "cart_brass": ((.70, .50, .20), .3, .9), "cart_glass": ((.85, .80, .62), .15, 0)}
mats = {}
for n, (c, r, m_) in MATS.items():
    m = bpy.data.materials.new(n); m.use_nodes = True; p = m.node_tree.nodes["Principled BSDF"]
    p.inputs["Base Color"].default_value = (*c, 1); p.inputs["Roughness"].default_value = r; p.inputs["Metallic"].default_value = m_; mats[n] = m
parts = {"Body": [], "Wheel": []}
BODY, WHEEL = "Body", "Wheel"


def put(part, mat, verts, faces, smooth=True, bevel=0.0, seg=2, uvs=None):
    d = bpy.data.meshes.new("m"); d.from_pydata([tuple(v) for v in verts], [], faces); d.validate()
    o = bpy.data.objects.new("m", d); sc.collection.objects.link(o)
    d.materials.append(mats[mat])
    if bevel:
        b = o.modifiers.new("b", "BEVEL"); b.width = bevel; b.segments = seg; b.limit_method = "ANGLE"; b.angle_limit = math.radians(35); b.harden_normals = False
    for f in d.polygons: f.use_smooth = smooth
    parts[part].append(o)
    return o


def box(part, mat, at, size, rot=(0, 0, 0), bevel=.006, seg=1):
    """A board: at its middle, size along x, y, z, turned by rot degrees."""
    R = Matrix.Rotation(math.radians(rot[2]), 3, "Z") @ Matrix.Rotation(math.radians(rot[1]), 3, "Y") @ Matrix.Rotation(math.radians(rot[0]), 3, "X")
    v = [Vector(at) + R @ Vector((x * size[0] / 2, y * size[1] / 2, z * size[2] / 2)) for x in (-1, 1) for y in (-1, 1) for z in (-1, 1)]
    return put(part, mat, v, [(0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (0, 2, 6, 4), (1, 5, 7, 3)], bevel=bevel, seg=seg)


def curve(pts, n):
    P = np.array(pts, float); m = len(P); out = []
    for i in range(m - 1):
        a, b, c, d = P[max(0, i - 1)], P[i], P[i + 1], P[min(m - 1, i + 2)]
        for t in np.linspace(0, 1, n, endpoint=False):
            out.append(.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t ** 3))
    return np.array(out + [P[-1]])


def tube(part, mat, pts, r, sides=8, closed=False, flat=None, up=(0, 0, 1)):
    """A rod through the points; r a number or a function of the share along it; flat=(w, t) makes it a bar instead."""
    pts = np.array(pts, float); n = len(pts); V, F = [], []
    if flat: prof = [(-flat[0] / 2, -flat[1] / 2), (flat[0] / 2, -flat[1] / 2), (flat[0] / 2, flat[1] / 2), (-flat[0] / 2, flat[1] / 2)]
    k = 4 if flat else sides
    for i in range(n):
        a = pts[(i - 1) % n] if closed or i else pts[i]; b = pts[(i + 1) % n] if closed or i < n - 1 else pts[i]
        t = (b - a) / np.linalg.norm(b - a); u = np.array(up, float)
        if abs(u @ t) > .97: u = np.array([1.0, 0, 0])
        u = u - (u @ t) * t; u /= np.linalg.norm(u); w = np.cross(t, u)
        rr = r(i / max(1, n - 1)) if callable(r) else r
        for j in range(k):
            x, y = prof[j] if flat else (math.cos(2 * math.pi * j / k) * rr, math.sin(2 * math.pi * j / k) * rr)
            V.append(pts[i] + w * x + u * y)
    for i in range(n if closed else n - 1):
        for j in range(k):
            q = (i * k + j, i * k + (j + 1) % k, ((i + 1) % n) * k + (j + 1) % k, ((i + 1) % n) * k + j); F.append(q[::-1])
    if not closed: F += [tuple(range(k)), tuple(range((n - 1) * k, n * k))[::-1]]
    o = put(part, mat, V, F)
    return o


def lathe(part, mat, prof, at, axis="X", n=20, closed=False):
    """Turns the profile [(radius, along)] around an axis through at."""
    V, F = [], []; m = len(prof)
    for i in range(n):
        a = 2 * math.pi * i / n
        for r, h in prof:
            q = {"X": (h, r * math.cos(a), r * math.sin(a)), "Z": (r * math.cos(a), r * math.sin(a), h), "Y": (r * math.cos(a), h, r * math.sin(a))}[axis]
            V.append(Vector(at) + Vector(q))
    for i in range(n):
        for j in range(m if closed else m - 1):
            F.append((i * m + j, i * m + (j + 1) % m, ((i + 1) % n) * m + (j + 1) % m, ((i + 1) % n) * m + j))
    return put(part, mat, V, F, bevel=0)


# ------------------------------------------------------------------ wheel, around its own hub (x is the axle)
R, TRACK = .64, .70
lathe(WHEEL, "cart_wood", [(.0, -.105), (.045, -.105), (.055, -.09), (.062, -.06), (.085, -.04), (.088, .0), (.085, .04), (.062, .06), (.055, .09), (.045, .10)], (0, 0, 0), n=22)
lathe(WHEEL, "cart_iron", [(.066, -.066), (.066, -.052), (.062, -.052)], (0, 0, 0), n=22)
lathe(WHEEL, "cart_iron", [(.062, .052), (.066, .052), (.066, .066), (.058, .066)], (0, 0, 0), n=22)
lathe(WHEEL, "cart_brass", [(.040, .095), (.040, .125), (.034, .135), (.0, .137)], (0, 0, 0), n=18)
SP = 14
for i in range(SP):
    a = 2 * math.pi * (i + .5) / SP; d = np.array([0, math.cos(a), math.sin(a)])
    tube(WHEEL, "cart_wood", [d * .075, d * .16, d * .40, d * (R - .062)], lambda t: .0185 - .005 * math.sin(math.pi * min(1, t * 1.05)), 8, up=(1, 0, 0))
lathe(WHEEL, "cart_wood", [(R - .070, -.020), (R - .070, .020), (R - .062, .026), (R - .016, .026), (R - .016, -.026), (R - .062, -.026)], (0, 0, 0), n=56, closed=True)
lathe(WHEEL, "cart_tire", [(R - .016, -.024), (R - .016, .024), (R - .004, .024), (R, .018), (R, -.018), (R - .004, -.024)], (0, 0, 0), n=56, closed=True)

# ------------------------------------------------------------------ under the body: axle, springs, shafts
tube(BODY, "cart_iron", [(-TRACK, 0, R), (TRACK, 0, R)], .021, 10)
FL = .86                                                # the floor's underside
for sg in (-1, 1):
    x = sg * .50
    for k, (L, dz) in enumerate(((.46, 0), (.36, .011), (.25, .022))):     # three leaves, sprung over the axle
        arc = [(x, L * t, R + .040 + dz + .125 * t * t * (L / .46) ** 2 ) for t in np.linspace(-1, 1, 13)]
        tube(BODY, "cart_iron", arc, 0, flat=(.045, .009))
    box(BODY, "cart_iron", (x, 0, R + .035), (.062, .085, .10), bevel=.004)
    for y in (-.46, .46): tube(BODY, "cart_iron", [(x, y, R + .150), (x, y * 1.02, FL + .005)], .011, 6)
    # the shaft: under the body, then bending up to the horse's side
    c = curve([(sg * .40, .52, FL - .025), (sg * .40, -.50, FL - .025), (sg * .405, -.95, FL - .005), (sg * .445, -1.40, .895), (sg * .465, -1.90, .945), (sg * .435, -2.42, .945), (sg * .375, -2.80, .925)], 8)
    tube(BODY, "cart_wood", c, lambda t: .027 - .008 * t, 10)
    lathe(BODY, "cart_brass", [(.0, -.026), (.012, -.024), (.021, -.012), (.022, .03)], (sg * .375, -2.80, .925), "Y", 12)
    tube(BODY, "cart_iron", [(sg * .49, -1.98, .945), (sg * .505, -2.02, .97), (sg * .50, -2.10, .955)], .006, 6)       # the hook that stops the tug
    # trace: from the bar to the horse's collar, inside the shaft
    tube(BODY, "cart_strap", curve([(sg * .34, -.74, FL - .01), (sg * .375, -1.35, .89), (sg * .395, -2.05, .97), (sg * .40, -2.42, .99)], 5), 0, flat=(.034, .008), up=(1, 0, 0))
    # the breeching strap's loop around the shaft (B1984): two turns and the end tucked through
    at_ = min(c, key=lambda p: abs(p[1] + 2.20))
    for k in (-.019, .019): lathe(BODY, "cart_strap", [(.021, k - .014), (.0265, k - .013), (.0275, k), (.0265, k + .013), (.021, k + .014)], tuple(at_), "Y", 16)
    # step
    tube(BODY, "cart_iron", [(sg * .46, -.42, FL), (sg * .58, -.44, .70), (sg * .60, -.44, .47), (sg * .62, -.44, .45)], .011, 6)
    box(BODY, "cart_iron", (sg * .62, -.44, .45), (.15, .13, .014), bevel=.004)
tube(BODY, "cart_wood", [(-.44, -.74, FL - .02), (.44, -.74, FL - .02)], .021, 10)                 # the bar between the shafts

# ------------------------------------------------------------------ body
W = 1.02                                                # outside width
for i in range(7): box(BODY, "cart_wood", (0, -.60 + .20 * i, FL + .013), (W, .196, .026), bevel=.004)            # floorboards
for sg in (-1, 1):
    x = sg * (W / 2 - .012)
    box(BODY, "cart_paint", (x, .02, FL + .10), (.026, 1.38, .20), bevel=.005)                                    # side board
    box(BODY, "cart_wood", (x, .02, FL + .388), (.034, 1.12, .036), bevel=.008, seg=2)                            # rail under the seats
    for y in np.linspace(-.47, .51, 8): tube(BODY, "cart_wood", [(x, y, FL + .19), (x, y, FL + .38)], .010, 8)     # spindles
    box(BODY, "cart_paint", (x, .02, FL + .20), (.034, 1.40, .022), bevel=.006)
    for y in (-.54, .58): box(BODY, "cart_wood", (x, y, FL + .20), (.036, .045, .40), bevel=.006)                 # corner posts
    # arm rail of the benches
    a = curve([(x, -.44, FL + .40), (x * 1.01, -.42, FL + .62), (x * 1.01, -.30, FL + .665), (x, .0, FL + .67), (x * 1.01, .36, FL + .665), (x * 1.01, .48, FL + .62), (x, .50, FL + .40)], 6)
    tube(BODY, "cart_iron", a, .0095, 8)
    # lamp on the dash corner
    L = (sg * (W / 2 + .055), -.60, FL + .50)
    box(BODY, "cart_iron", L, (.095, .095, .135), bevel=.008); box(BODY, "cart_glass", (L[0], L[1] - .046, L[2]), (.066, .008, .10), bevel=.002)
    box(BODY, "cart_glass", (L[0] + sg * .046, L[1], L[2]), (.008, .066, .10), bevel=.002)
    lathe(BODY, "cart_brass", [(.0, .125), (.012, .12), (.016, .10), (.030, .085), (.060, .066)], L, "Z", 14)
    lathe(BODY, "cart_brass", [(.020, -.068), (.020, -.10), (.012, -.15), (.0, -.155)], L, "Z", 12)
    tube(BODY, "cart_iron", [(sg * (W / 2 - .02), -.60, FL + .44), (sg * (W / 2 + .02), -.60, FL + .44)], .009, 6)
SEAT = FL + .42
box(BODY, "cart_wood", (0, .02, SEAT), (W + .03, .98, .030), bevel=.008, seg=2)                                   # both benches
box(BODY, "cart_leather", (0, -.245, SEAT + .050), (W - .07, .40, .075), bevel=.028, seg=3)                       # driver's cushion
box(BODY, "cart_leather", (0, .285, SEAT + .050), (W - .07, .40, .075), bevel=.028, seg=3)                        # passengers' cushion
for x in np.linspace(-.36, .36, 5):                                                                               # buttons in the cushions
    for y in (-.245, .285): lathe(BODY, "cart_brass", [(.0, .0895), (.007, .0885), (.009, .085)], (x, y, SEAT), "Z", 8)
for x in np.linspace(-.42, .42, 7): tube(BODY, "cart_wood", [(x, .02, SEAT + .01), (x, .02, SEAT + .33)], .011, 8)  # the back between the benches
box(BODY, "cart_wood", (0, .02, SEAT + .345), (W - .06, .045, .055), bevel=.014, seg=3)
box(BODY, "cart_leather", (0, .02, SEAT + .235), (W - .16, .062, .125), bevel=.024, seg=3)
# dash: a leather-covered board leaning forward, with a rail
box(BODY, "cart_paint", (0, -.70, FL + .19), (W - .02, .022, .36), rot=(12, 0, 0), bevel=.006)
tube(BODY, "cart_iron", curve([(-W / 2 + .03, -.735, FL + .35), (-W / 2 + .04, -.755, FL + .44), (-W / 2 + .12, -.76, FL + .465), (W / 2 - .12, -.76, FL + .465), (W / 2 - .04, -.755, FL + .44), (W / 2 - .03, -.735, FL + .35)], 5), .009, 8)
box(BODY, "cart_wood", (0, -.60, FL + .075), (W - .06, .20, .024), rot=(24, 0, 0), bevel=.005)                    # the driver's foot rest
# back: the tailboard let down on chains is the passengers' foot rest
box(BODY, "cart_paint", (0, .60, FL + .10), (W - .04, .024, .19), bevel=.005)
box(BODY, "cart_wood", (0, .80, FL - .06), (W - .06, .36, .026), rot=(-6, 0, 0), bevel=.006)
for i in range(3): box(BODY, "cart_iron", (0, .70 + .10 * i, FL - .045 - .0105 * i), (W - .12, .014, .008), rot=(-6, 0, 0), bevel=.002)
for sg in (-1, 1): tube(BODY, "cart_iron", [(sg * .47, .58, FL + .36), (sg * .485, .80, FL + .13), (sg * .485, .96, FL - .07)], .006, 6)
box(BODY, "cart_iron", (0, .62, FL - .02), (W - .10, .03, .03), bevel=.004)

SPOTS = {"seat": (0, -.20, SEAT + .085), "foot": (0, -.60, FL + .115), "hands": (0, -.62, SEAT + .30),
         "passenger": (0, .24, SEAT + .085), "rest": (0, .82, FL - .045), "wheel": (TRACK, 0, R), "tug": (0, -2.42, .945)}

# ------------------------------------------------------------------ output: every corner with its own normal and a UV in meters
dg = bpy.context.evaluated_depsgraph_get()
data = {"note": "Built by Tools/blender/build_cart.py (B1812). Blender axes, meters: x side, y back, z up; the origin is on the ground under the axle.",
        "spots": [{"name": k, "x": round(v[0], 4), "y": round(v[1], 4), "z": round(v[2], 4)} for k, v in SPOTS.items()], "wheelRadius": R, "meshes": []}
for name, obs in parts.items():
    v, no, uv, subs, seen = [], [], [], {}, {}
    for o in obs:
        e = o.evaluated_get(dg); d = e.to_mesh(); mat = o.data.materials[0].name
        vol = 0.0
        d.calc_loop_triangles()
        for t in d.loop_triangles:
            a, b, c = (d.vertices[i].co for i in t.vertices); vol += a.dot(b.cross(c))
        flip = vol < 0                                  # a piece modeled inside out
        # Normals: averaged over the faces around a point that turn less than 40 degrees.
        around = {}
        for f in d.polygons:
            for i in f.vertices: around.setdefault(i, []).append((f.normal.copy(), f.area))
        for t in d.loop_triangles:
            fn = d.polygons[t.polygon_index].normal; ids = []
            ax = max(range(3), key=lambda i: abs(fn[i]))
            for i in t.vertices:
                n = Vector((0, 0, 0))
                for m, a in around[i]:
                    if m.dot(fn) > .766: n += m * a
                n.normalize(); n = -n if flip else n
                p = d.vertices[i].co
                u = (p.y, p.z) if ax == 0 else (p.x, p.z) if ax == 1 else (p.y, p.x)
                if mat in ("cart_wood", "cart_paint") and ax != 0 and max(o.dimensions) == o.dimensions.x: u = (p.x, p.z if ax == 1 else p.y)      # the grain runs along the board
                key = (round(p.x, 4), round(p.y, 4), round(p.z, 4), round(n.x, 2), round(n.y, 2), round(n.z, 2), round(u[0], 3), round(u[1], 3))
                if key not in seen: seen[key] = len(v); v.append(key[:3]); no.append(tuple(round(q, 3) for q in n)); uv.append(key[6:])
                ids.append(seen[key])
            if len(set(ids)) < 3: continue
            subs.setdefault(mat, []).extend(ids[::-1] if flip else ids)
        e.to_mesh_clear()
    data["meshes"].append({"name": name, "v": [q for p in v for q in p], "n": [q for p in no for q in p], "uv": [q for p in uv for q in p],
                           "subs": [{"mat": k, "t": t} for k, t in subs.items()]})
    P = np.array(v); print("RESULT", name, len(v), "points", {k: len(t) // 3 for k, t in subs.items()}, P.min(0).round(2), P.max(0).round(2))
json.dump(data, open(OUT, "w"), separators=(",", ":"))
print("RESULT wrote", OUT, os.path.getsize(OUT) // 1024, "KB")

# ------------------------------------------------------------------ preview, drawn from what was written
if PREVIEW:
    for obs in parts.values():
        for o in obs: o.hide_render = True
    for o in bpy.data.objects:
        if o.type in ("CAMERA", "LIGHT"): bpy.data.objects.remove(o)
    TX = os.path.join(os.path.dirname(OUT), "../../Ranch/Art/Textures")
    for n, f, s_ in (("cart_wood", "planks_weathered_diff.jpg", 1.2), ("cart_leather", "br_leather_diff.jpg", 2.5)):
        nt = mats[n].node_tree; p = nt.nodes["Principled BSDF"]; c = p.inputs[0].default_value[:]
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = bpy.data.images.load(os.path.abspath(os.path.join(TX, f)))
        mx = nt.nodes.new("ShaderNodeMix"); mx.data_type = "RGBA"; mx.blend_type = "MULTIPLY"; mx.inputs[0].default_value = 1; mx.inputs[7].default_value = tuple(min(4, q * 2.4) for q in c[:3]) + (1,)
        mp = nt.nodes.new("ShaderNodeMapping"); mp.inputs["Scale"].default_value = (s_, s_, 1); uvn = nt.nodes.new("ShaderNodeUVMap")
        nt.links.new(uvn.outputs[0], mp.inputs[0]); nt.links.new(mp.outputs[0], t.inputs[0]); nt.links.new(t.outputs[0], mx.inputs[6]); nt.links.new(mx.outputs[2], p.inputs[0])
    def show(md, name, M):
        d = bpy.data.meshes.new(name); vv = np.array(md["v"]).reshape(-1, 3); fs, mi = [], []
        for i, s in enumerate(md["subs"]): t = np.array(s["t"]).reshape(-1, 3); fs += [tuple(int(x) for x in q) for q in t]; mi += [i] * len(t); d.materials.append(mats[s["mat"]])
        d.from_pydata([tuple(q) for q in vv], [], fs); u = d.uv_layers.new(); uu = np.array(md["uv"]).reshape(-1, 2); nn = np.array(md["n"]).reshape(-1, 3)
        for l in d.loops: u.data[l.index].uv = uu[l.vertex_index]
        for p, i in zip(d.polygons, mi): p.material_index = i; p.use_smooth = True
        d.normals_split_custom_set_from_vertices([tuple(q) for q in nn])
        o = bpy.data.objects.new(name, d); o.matrix_world = M; sc.collection.objects.link(o)
    AT = Matrix.Translation((-.055 if HORSE else 0, 2.20 if HORSE else 0, 0))
    show(data["meshes"][0], "Body", AT)
    show(data["meshes"][1], "WR", AT @ Matrix.Translation((TRACK, 0, R))); show(data["meshes"][1], "WL", AT @ Matrix.Translation((-TRACK, 0, R)) @ Matrix.Rotation(math.pi, 4, "Z"))
    g = bpy.data.meshes.new("g"); g.from_pydata([(-20, -20, 0), (20, -20, 0), (20, 20, 0), (-20, 20, 0)], [], [(0, 1, 2, 3)]); gm = bpy.data.materials.new("g"); gm.use_nodes = True
    gm.node_tree.nodes["Principled BSDF"].inputs[0].default_value = (.30, .27, .22, 1); gm.node_tree.nodes["Principled BSDF"].inputs["Roughness"].default_value = 1; g.materials.append(gm)
    sc.collection.objects.link(bpy.data.objects.new("g", g))
    w = bpy.data.worlds.new("w2"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.62, .72, .80, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .8
    s = bpy.data.objects.new("s2", bpy.data.lights.new("s2", "SUN")); s.data.energy = 3.4; s.data.angle = .02; s.rotation_euler = (.75, 0, .9); sc.collection.objects.link(s)
    cam = bpy.data.objects.new("c2", bpy.data.cameras.new("c2")); sc.collection.objects.link(cam); sc.camera = cam
    sc.render.engine = "CYCLES"; sc.cycles.samples = int(os.environ.get("SAMPLES", "24")); sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1200, 750
    for i, (eye, at) in enumerate((((5.6, 1.0, 1.7), (0, .9, .95)), ((3.6, 5.2, 2.3), (0, 1.3, .95)), ((3.4, -3.2, 1.9), (0, .6, .95)))):
        cam.location = eye; cam.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat("-Z", "Y").to_euler(); sc.render.filepath = os.path.join(PREVIEW, f"cart{i}.png"); bpy.ops.render.render(write_still=True)
    if os.environ.get("ICON"):
        # The shop's picture of the cart (Assets/Economy/Resources/Icons/cart.png), on nothing. Run without the horse.
        bpy.data.objects["g"].hide_render = True
        sc.render.film_transparent = True; sc.render.resolution_x = sc.render.resolution_y = 512; sc.render.image_settings.color_mode = "RGBA"
        eye, at = (6.6, 3.0, 2.7), (0, -.7, .92)
        cam.data.lens = 72; cam.location = eye; cam.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat("-Z", "Y").to_euler()
        sc.render.filepath = os.environ["ICON"]; bpy.ops.render.render(write_still=True)
