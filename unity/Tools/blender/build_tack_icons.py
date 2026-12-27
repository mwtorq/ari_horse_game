"""Shop pictures of the horse gear (B1727: "Bridles still offensive looking"), taken of the game's own tack on the game's
own horse in place of the stick models of build_shop_icons.py: bridles, halter and fly bonnet on a horse's head, saddles
on their pads, the blanket and the boots on the horse.

Run:  python3 -I Tools/blender/build_tack_icons.py -- Assets [--only id,id] [--out folder] [--samples n]
"""
import json, math, os, sys
import bpy
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree
from PIL import Image

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS = os.path.abspath(argv[0])
opt = lambda k, d: argv[argv.index(k) + 1] if k in argv else d
ONLY = opt("--only", "").split(",") if "--only" in argv else None
OUT = opt("--out", os.path.join(ASSETS, "Economy", "Resources", "Icons"))
SAMPLES = int(opt("--samples", "160"))
SIZE = 512
ART = os.path.join(ASSETS, "Ranch", "Art")
TEX = os.path.join(ART, "Textures")
COATS = os.path.join(ASSETS, "Breeds", "Art", "Textures")
os.makedirs(OUT, exist_ok=True)

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=os.path.join(ART, "Models", "PaintHorse.fbx"))
sc = bpy.context.scene
rig = next(o for o in bpy.data.objects if o.type == "ARMATURE")
sc.frame_set(1)


# ------------------------------------------------------------------ materials
def mat(name, col, tex=None, rough=0.6, metal=0.0, rep=None, nor=None, bump=0.0, bump_scale=200.0, sheen=0.0, cut=False):
    m = bpy.data.materials.new(name); m.use_nodes = True
    nt = m.node_tree; p = nt.nodes["Principled BSDF"]
    p.inputs["Roughness"].default_value = rough; p.inputs["Metallic"].default_value = metal
    p.inputs["Sheen Weight"].default_value = sheen
    def image(path, data=False):
        n = nt.nodes.new("ShaderNodeTexImage"); n.image = bpy.data.images.load(path)
        if data: n.image.colorspace_settings.name = "Non-Color"
        if rep:
            uv = nt.nodes.new("ShaderNodeUVMap"); mp = nt.nodes.new("ShaderNodeMapping"); mp.inputs["Scale"].default_value = (*rep[:2], 1)
            mp.inputs["Location"].default_value = (rep[2], 0, 0)
            nt.links.new(uv.outputs[0], mp.inputs[0]); nt.links.new(mp.outputs[0], n.inputs[0])
        return n
    if tex:
        n = image(tex); mx = nt.nodes.new("ShaderNodeMix"); mx.data_type = "RGBA"; mx.blend_type = "MULTIPLY"; mx.inputs[0].default_value = 1
        nt.links.new(n.outputs[0], mx.inputs[6]); mx.inputs[7].default_value = (*col, 1); nt.links.new(mx.outputs[2], p.inputs[0])
        if cut: nt.links.new(n.outputs[1], p.inputs["Alpha"])
    else: p.inputs[0].default_value = (*col, 1)
    if nor:
        nn = nt.nodes.new("ShaderNodeNormalMap"); nt.links.new(image(nor, True).outputs[0], nn.inputs["Color"]); nt.links.new(nn.outputs[0], p.inputs["Normal"])
    elif bump:
        nz = nt.nodes.new("ShaderNodeTexNoise"); nz.inputs["Scale"].default_value = bump_scale
        co = nt.nodes.new("ShaderNodeTexCoord"); nt.links.new(co.outputs["Object"], nz.inputs["Vector"])
        b = nt.nodes.new("ShaderNodeBump"); b.inputs["Strength"].default_value = bump; b.inputs["Distance"].default_value = 0.002
        nt.links.new(nz.outputs[0], b.inputs["Height"]); nt.links.new(b.outputs[0], p.inputs["Normal"])
    return m


T = lambda n: os.path.join(TEX, n)
leather = lambda n, c, r=0.42: mat(n, c, T("br_leather_diff.jpg"), r, nor=T("br_leather_nor.jpg"))
quilt = lambda n, c: mat(n, c, T("tack_quilt_diff.png"), 0.9, rep=(16, 16, 0), nor=T("tack_quilt_nor.png"), sheen=0.2)
BROWN = leather("brown", (0.62, 0.34, 0.2)); BLACK = leather("black", (0.09, 0.08, 0.075), 0.38); IRON = mat("iron", (0.75, 0.75, 0.74), rough=0.22, metal=1.0)
STRAP = mat("strap", (0.022, 0.018, 0.016), rough=0.36, bump=0.25, bump_scale=350)
WEST = mat("west", (1.15, 0.9, 0.7), T("horse_tack_diff.jpg"), 0.5, nor=T("horse_tack_nor.jpg"))
WESTREIN = mat("westrein", (0.16, 0.065, 0.028), rough=0.45, bump=0.25, bump_scale=350)
ROPE = mat("rope", (0.42, 0.025, 0.03), rough=0.85, bump=0.8, bump_scale=420, sheen=0.4)
TRIM = mat("trim", (0.012, 0.014, 0.03), rough=0.7)
WHITE = mat("white", (0.78, 0.77, 0.73), rough=0.9, sheen=0.3, bump=0.6, bump_scale=300)
RUBBER = mat("rubber", (0.018, 0.019, 0.021), rough=0.55, bump=0.3, bump_scale=250)
EYE = mat("eye", (0.012, 0.007, 0.004), rough=0.05); SHOE = mat("shoe", (0.3, 0.3, 0.3), rough=0.5, metal=0.8)


def coat_mat(coat):
    p = os.path.join(COATS, coat) if os.path.exists(os.path.join(COATS, coat)) else T(coat)
    return mat("coat", (1, 1, 1), p, 0.5, nor=T("horse_coat_nor.jpg"), sheen=0.15)


# ------------------------------------------------------------------ the horse and its tack
def by(key):
    return sorted((o for o in bpy.data.objects if o.type == "MESH" and o.data.materials and o.data.materials[0].name.startswith(key)), key=lambda o: -len(o.data.vertices))


coat, hair, eye, shoe = by("horse_coat")[0], by("horse_hair")[0], by("horse_eye")[0], by("horse_shoe")[0]
west, wbrid = by("horse_tack")[:2]
def standing(o):
    """An object's points and normals as the horse stands (the model's rest pose grazes)."""
    e = o.evaluated_get(bpy.context.evaluated_depsgraph_get()); d = e.data
    n = e.matrix_world.to_3x3().inverted().transposed()
    return [e.matrix_world @ v.co for v in d.vertices], [(n @ v.normal).normalized() for v in d.vertices]


CO, CN = standing(coat)
coat.data.calc_loop_triangles()
CT = [tuple(t.vertices) for t in coat.data.loop_triangles]
tree = BVHTree.FromPolygons(CO, CT)
for o in (west, wbrid): o.data.materials[0] = WEST
eye.data.materials[0] = EYE; shoe.data.materials[0] = SHOE

_file = json.load(open(os.path.join(ASSETS, "Ranch", "Data", "tack_sets.json")))
sets, BONES = {m["name"]: m for m in _file["meshes"]}, _file["bones"]


def piece(name, mats, drop=()):
    """A mesh of tack_sets.json as an object, without the parts named in drop."""
    s = sets[name]; v = s["v"]
    fs, mi, used = [], [], []
    for sub in s["subs"]:
        if sub["mat"] in drop: continue
        t = sub["t"]; fs += [t[i:i + 3] for i in range(0, len(t), 3)]; mi += [len(used)] * (len(t) // 3); used.append(mats[sub["mat"]])
    o = obj(name, [v[i:i + 3] for i in range(0, len(v), 3)], fs, used, mi, s["uv"])
    for i, (b, k) in enumerate(zip(s["b"], s["w"])):
        if k > 0: (o.vertex_groups.get(BONES[b]) or o.vertex_groups.new(name=BONES[b])).add([i // 4], k, "ADD")
    md = o.modifiers.new("rig", "ARMATURE"); md.object = rig
    return o


def obj(name, vs, fs, mats, mi=None, uv=None):
    d = bpy.data.meshes.new(name); d.from_pydata([tuple(p) for p in vs], [], fs)
    if uv is not None:
        u = d.uv_layers.new()
        for l in d.loops: u.data[l.index].uv = (uv[2 * l.vertex_index], uv[2 * l.vertex_index + 1])
    for m in mats: d.materials.append(m)
    for i, p in enumerate(d.polygons):
        p.use_smooth = True
        if mi: p.material_index = mi[i]
    o = bpy.data.objects.new(name, d); sc.collection.objects.link(o); made.append(o)
    return o


def shell(name, keep, off, m, thick=0.004, smooth=3):
    """Cloth over the horse: the coat's own faces where keep(point, normal), lifted off it and thickened."""
    vs, fs, seen, K = [], [], {}, 6                                              # each face in 36, so the cut edge is clean
    def at(t, i, j):
        k = [K - i - j, i, j]; key = tuple(sorted((v, a) for v, a in zip(t, k) if a))
        if key not in seen:
            n = sum((CN[v] * a for v, a in key), Vector()).normalized()
            seen[key] = len(vs); vs.append(sum((CO[v] * (a / K) for v, a in key), Vector()) + n * off)
        return seen[key]
    for t in CT:
        c = sum((CO[i] for i in t), Vector()) / 3; n = sum((CN[i] for i in t), Vector()).normalized()
        r = max((CO[i] - c).length for i in t)
        if not any(keep(c + Vector(d) * r, n) for d in ((0, 0, 0), (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))): continue
        for i in range(K):
            for j in range(K - i):
                for q in ([(i, j), (i + 1, j), (i, j + 1)], [(i + 1, j), (i + 1, j + 1), (i, j + 1)] if i + j < K - 1 else None):
                    if q is None: continue
                    u = sum(a for a, _ in q) / 3 / K; v = sum(b for _, b in q) / 3 / K
                    m_ = CO[t[0]] * (1 - u - v) + CO[t[1]] * u + CO[t[2]] * v
                    if keep(m_, (CN[t[0]] * (1 - u - v) + CN[t[1]] * u + CN[t[2]] * v).normalized()): fs.append([at(t, a, b) for a, b in q])
    o = obj(name, vs, fs, [m])
    w = o.modifiers.new("w", "WELD"); w.merge_threshold = 0.0005
    s = o.modifiers.new("s", "SMOOTH"); s.factor = 0.5; s.iterations = smooth
    k = o.modifiers.new("k", "SOLIDIFY"); k.thickness = thick; k.offset = 1
    return o


def tube(pts, r, m, flat=1.0):
    """A strap or a rope through the points; flat < 1 makes it a flat strap."""
    c = bpy.data.curves.new("t", "CURVE"); c.dimensions = "3D"; c.resolution_u = 10; c.bevel_depth = r; c.bevel_resolution = 5
    P = [Vector(p) for p in pts]; P = [P[0] * 2 - P[1]] + P + [P[-1] * 2 - P[-2]]
    way = []
    for a, b, d, e in zip(P, P[1:], P[2:], P[3:]):                               # a smooth line through every point
        for k in range(10):
            u = k / 10; way.append((b * 2 + (d - a) * u + (a * 2 - b * 5 + d * 4 - e) * u * u + (b * 3 - a - d * 3 + e) * u ** 3) / 2)
    way.append(P[-2])
    s = c.splines.new("POLY"); s.points.add(len(way) - 1); s.use_smooth = True
    for p, q in zip(s.points, way): p.co = (*q, 1)
    o = bpy.data.objects.new("t", c); c.materials.append(m); sc.collection.objects.link(o); made.append(o)
    return o


def ring(at, R, r, m, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_torus_add(major_radius=R, minor_radius=r, location=at, rotation=rot, major_segments=48, minor_segments=14)
    o = bpy.context.object; o.data.materials.append(m); made.append(o)
    for p in o.data.polygons: p.use_smooth = True
    return o


# ------------------------------------------------------------------ photograph
made = []
HORSE = [coat, hair, eye, shoe]


def start(show_horse, coat_tex=None, mane=(0.03, 0.02, 0.015)):
    for o in made: bpy.data.objects.remove(o, do_unlink=True)
    made.clear()
    for o in HORSE: o.hide_render = not show_horse
    west.hide_render = wbrid.hide_render = True
    if show_horse:
        coat.data.materials[0] = coat_mat(coat_tex)
        hair.data.materials[0] = mat("hair", mane, T("horse_hair_cut.png"), 0.55, cut=True)


def shoot(name, eye_at, look, width, fade=None):
    """fade: (side, start, end) as fractions of the picture, so a cut neck melts away and has no hard edge."""
    cam = bpy.data.objects.new("c", bpy.data.cameras.new("c")); sc.collection.objects.link(cam); sc.camera = cam; made.append(cam)
    e, l = Vector(eye_at), Vector(look)
    cam.location = e; cam.rotation_euler = (l - e).to_track_quat("-Z", "Y").to_euler()
    cam.data.sensor_width = 36; cam.data.lens = 36 * (l - e).length / width
    right = cam.rotation_euler.to_matrix() @ Vector((1, 0, 0)); back = (e - l).normalized()
    for d, energy, size, col in ((back * 1.0 - right * 1.1 + Vector((0, 0, 1.3)), 90, 1.4, (1, 0.96, 0.9)), (back * 1.2 + right * 1.6 + Vector((0, 0, 0.2)), 26, 2.2, (0.86, 0.92, 1)),
                                 (back * -1.3 + right * 0.9 + Vector((0, 0, 1.2)), 70, 0.9, (1, 1, 1))):
        k = width / 0.9
        a = bpy.data.lights.new("a", "AREA"); a.energy = energy * k * k; a.size = size * k; a.color = col
        o = bpy.data.objects.new("a", a); o.location = l + d.normalized() * 2.2 * k; o.rotation_euler = (l - o.location).to_track_quat("-Z", "Y").to_euler()
        sc.collection.objects.link(o); made.append(o)
    sc.render.filepath = "/tmp/_tack_icon.png"
    bpy.ops.render.render(write_still=True)
    im = np.asarray(bpy.data.images.load(sc.render.filepath, check_existing=False).pixels[:], dtype=np.float64).reshape(SIZE, SIZE, 4)[::-1].copy()
    rgb, al = im[..., :3], im[..., 3]
    if fade:
        yy, xx = np.mgrid[0:SIZE, 0:SIZE] / (SIZE - 1.0)
        for ax, a, b in fade:
            t = np.clip((ax(xx, yy) - a) / (b - a), 0, 1); al = al * (1 - t * t * (3 - 2 * t))
    rng = np.random.default_rng(1)
    rgb = rgb * 255 + rng.uniform(-0.5, 0.5, rgb.shape[:2])[..., None]
    rgb[al <= 0.002] = 0
    Image.fromarray(np.dstack([np.clip(np.round(rgb), 0, 255), np.round(al * 255)]).astype(np.uint8)).save(os.path.join(OUT, name + ".png"), optimize=True)
    print("ICON", name, flush=True)


sc.render.engine = "CYCLES"; sc.cycles.samples = SAMPLES
sc.cycles.use_denoising = "--denoise" in argv
sc.render.resolution_x = sc.render.resolution_y = SIZE
sc.render.film_transparent = True
sc.render.image_settings.file_format = "PNG"; sc.render.image_settings.color_mode = "RGBA"; sc.render.image_settings.color_depth = "16"
sc.view_settings.view_transform = "AgX"; sc.view_settings.look = "AgX - Medium High Contrast"; sc.view_settings.exposure = 0.35
w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (0.8, 0.86, 0.95, 1); w.node_tree.nodes["Background"].inputs[1].default_value = 0.55

ENG = {"tack_english_leather": BROWN, "tack_english_black": BLACK, "tack_iron": IRON, "tack_pad_trim": TRIM, "bridle": STRAP, "tack_halter_red": ROPE}

GOLDEN = mat("golden", (0.62, 0.38, 0.06), rough=0.6, sheen=0.3)
NAVY = mat("navycloth", (0.02, 0.04, 0.13), rough=0.95, bump=0.9, bump_scale=260, sheen=0.4)
REDTRIM = mat("redtrim", (0.38, 0.02, 0.025), rough=0.8, sheen=0.3)
FLEECE = mat("fleece", (0.72, 0.68, 0.58), rough=1.0, bump=1.0, bump_scale=160, sheen=0.6)
TEAL = mat("teal", (0.02, 0.24, 0.26), rough=0.9, bump=0.6, bump_scale=300, sheen=0.3)

# The horse's head from its right front, looking at us; the cut neck melts away at the left and below.
NECK = [(lambda x, y: 1 - x, 0.80, 0.985), (lambda x, y: y, 0.90, 0.995)]
def head(name): shoot(name, (-1.75, -2.75, 1.60), (-0.03, -1.30, 1.495), 0.79, NECK)


def side_of_neck(sg, y, z, off=0.012):
    """The point on the coat nearest to a place beside it, a little proud of it."""
    p, n = tree.find_nearest(Vector((sg * 0.3, y, z)))[:2]
    return p + n * off


def reins(m, r=0.0065, bits=True):
    for sg in (-1, 1):
        at = Vector((sg * 0.066, -1.562, 1.288))
        if bits: ring(at + Vector((sg * 0.004, 0, -0.004)), 0.027, 0.0042, IRON, (0, math.radians(90 - sg * 12), 0))
        pts = [at + Vector((sg * 0.004, 0.008, -0.03)), Vector((sg * 0.12, -1.42, 1.17)), Vector((sg * 0.2, -1.2, 1.13))]
        pts += [side_of_neck(sg, y, z, 0.02) for y, z in ((-0.98, 1.2), (-0.8, 1.33), (-0.62, 1.47))]
        top = tree.ray_cast(Vector((sg * 0.01, -0.56, 3)), Vector((0, 0, -1)))[0]
        tube(pts + [top + Vector((0, 0, 0.012))], r, m)
    if bits: tube([Vector((-0.066, -1.56, 1.286)), Vector((0, -1.575, 1.292)), Vector((0.066, -1.56, 1.286))], 0.006, IRON)


def english_bridle():
    start(True, "horse_coat_hanoverian_chestnut.jpg", (0.2, 0.08, 0.04))
    piece("BridleEnglish", ENG); piece("BridleBands", {**ENG, "tack_english_black": STRAP}); reins(STRAP)
    head("tack_bridle_english")


def western_bridle():
    start(True, "horse_coat_palomino.jpg", (0.75, 0.66, 0.5))
    wbrid.hide_render = False; reins(WESTREIN, 0.0075)
    head("tack_bridle_western")


def halter():
    start(True, "horse_coat_gray.jpg", (0.4, 0.4, 0.4)); piece("Halter", ENG)
    ring((-0.012, -1.392, 1.318), 0.014, 0.0035, IRON, (math.radians(90), 0, math.radians(35)))
    tube([(-0.012, -1.392, 1.304), (-0.02, -1.39, 1.25), (-0.05, -1.36, 1.15), (-0.12, -1.26, 1.09), (-0.24, -1.1, 1.1), (-0.3, -0.9, 1.16), (-0.33, -0.7, 1.22)], 0.0085, ROPE)
    head("tack_halter")


def bonnet():
    start(True, "horse_coat_hanoverian_darkbay.jpg" if os.path.exists(os.path.join(COATS, "horse_coat_hanoverian_darkbay.jpg")) else "horse_coat_dutchwarmblood_darkbay.jpg")
    poll, tip = Vector((0, -1.36, 1.755)), Vector((0, -1.555, 1.5))
    ax = (tip - poll).normalized(); front = Vector((0, -ax.z, ax.y)); front = front if front.y < 0 else -front
    def ears(c, n): return c.z > 1.728 and abs(c.x) > 0.02 and c.y < -1.3
    def brow(c, n):
        s = (c - poll).dot(ax) / (tip - poll).length
        return -0.1 < s < 1.0 and abs(c.x) < 0.098 * (1 - max(0.0, s - 0.12) / 0.88) + 0.004 and n.dot(front) > 0.1 and c.y < -1.33
    shell("bonnet", lambda c, n: ears(c, n) or brow(c, n), 0.005, NAVY, 0.003, 1)
    piece("BridleEnglish", ENG); piece("BridleBands", {**ENG, "tack_english_black": STRAP}); reins(STRAP)
    lo = []
    for i in range(23):                                                          # gold cord and tassels along the point
        u = i / 22 * 2 - 1; s = 1.0 - 0.86 * abs(u); q = poll.lerp(tip, s); q.x = 0.1 * u
        hit = tree.ray_cast(q + front * 0.3, -front)[0]
        if hit: lo.append(hit + front * 0.011)
    tube(lo, 0.0032, GOLDEN)
    for q in lo[1:-1]: tube([q, q + ax * 0.012 + front * 0.003, q + ax * 0.024], 0.0024, GOLDEN)
    head("flybonnet")


def visible():
    pts = []
    for o in bpy.data.objects:
        if o.type in ("MESH", "CURVE") and not o.hide_render:
            e = o.evaluated_get(bpy.context.evaluated_depsgraph_get()); d = e.to_mesh()
            pts += [e.matrix_world @ v.co for v in list(d.vertices)[::3]]; e.to_mesh_clear()
    return pts


def fit(name, direction, margin=1.08):
    """Fills the picture with everything that shows, seen from a direction."""
    bpy.context.view_layer.update()
    pts = np.array(visible()); d = Vector(direction).normalized(); q = (-d).to_track_quat("-Z", "Y").to_matrix()
    R, U, B = (np.array(q @ Vector(a)) for a in ((1, 0, 0), (0, 1, 0), (0, 0, 1)))
    a, b, c = pts @ R, pts @ U, pts @ B
    look = Vector((a.min() + a.max()) / 2 * R + (b.min() + b.max()) / 2 * U + (c.min() + c.max()) / 2 * B)
    shoot(name, look + d * 6, look, max(np.ptp(a), np.ptp(b)) * margin)


def saddle(name, leath, pad, trim=TRIM):
    start(False)
    m = {**ENG, "tack_english_leather": leath, "tack_pad": quilt("pad", pad), "tack_pad_trim": trim}
    piece("SaddleEnglish", m); piece("Pad", m, ("tack_english_black", "tack_iron"))
    fit(name, (-1.0, -0.42, 0.36))


def western(name, tint=None):
    start(False)
    west.hide_render = False
    b = mat("bl", tint or (1, 1, 1), T("tack_blanket_diff.png"), 0.95, rep=(1 / 0.91, 4, 0.565 / 0.91), sheen=0.3)
    if tint:                                                                     # the same weave in one color
        nt = b.node_tree; tx = next(n for n in nt.nodes if n.type == "TEX_IMAGE"); mx = next(n for n in nt.nodes if n.type == "MIX")
        g = nt.nodes.new("ShaderNodeRGBToBW"); mr = nt.nodes.new("ShaderNodeMapRange"); mr.inputs["To Min"].default_value = 0.45; mr.inputs["To Max"].default_value = 1.5
        nt.links.new(tx.outputs[0], g.inputs[0]); nt.links.new(g.outputs[0], mr.inputs[0]); nt.links.new(mr.outputs[0], mx.inputs[6])
    piece("Blanket", {"tack_blanket": b})
    fit(name, (-1.0, -0.42, 0.36))


def pads():
    start(False)
    for c, at in (((0.045, 0.075, 0.24), (0, 0, 0)), ((0.33, 0.03, 0.055), (0.05, 0.42, -0.1))):
        o = piece("Pad", {**ENG, "tack_pad": quilt("pad", c), "tack_pad_trim": WHITE}, ("tack_english_black", "tack_iron")); o.location = at
    fit("tack_pads", (-1.0, -0.6, 0.45))


def martingale():
    start(True, "horse_coat_gray.jpg", (0.4, 0.4, 0.4))
    around = []
    for i in range(40):                                                          # the neck strap, low on the neck
        a = i / 40 * math.tau; c = Vector((0, -0.74, 1.3)); up = Vector((0, 0.45, 0.89)).normalized()
        d = Vector((1, 0, 0)) * math.cos(a) + up * math.sin(a)
        p, n = tree.ray_cast(c, d)[:2]
        around.append(p + n * 0.01 if p else c + d * 0.2)
    tube(around + around[:3], 0.011, STRAP)
    low = min(around, key=lambda p: p.z)
    chest = []
    for z in np.linspace(low.z, 0.86, 7):
        p = tree.ray_cast(Vector((0, -2, z)), Vector((0, 1, 0)))[0]
        if p: chest.append(p + Vector((0, -0.014, 0)))
    tube(chest, 0.012, STRAP)
    for sg in (-1, 1):
        end = Vector((sg * 0.2, -1.2, 1.13))
        tube([low + Vector((0, -0.02, 0)), low + Vector((sg * 0.04, -0.12, 0.03)), end], 0.009, STRAP)
        ring(end, 0.022, 0.004, IRON, (0, math.radians(90), math.radians(sg * 25)))
    piece("BridleEnglish", ENG); piece("BridleBands", {**ENG, "tack_english_black": STRAP}); reins(STRAP)
    shoot("tack_martingale", (-1.7, -3.2, 1.5), (0.0, -1.02, 1.36), 1.2, [(lambda x, y: 1 - x, 0.84, 0.99), (lambda x, y: y, 0.84, 0.995)])


def grid(rows, m, thick):
    """A sheet of cloth from rows of points."""
    n = len(rows[0]); fs = [(i * n + j, i * n + j + 1, (i + 1) * n + j + 1, (i + 1) * n + j) for i in range(len(rows) - 1) for j in range(n - 1)]
    o = obj("cloth", [p for q in rows for p in q], fs, [m])
    k = o.modifiers.new("k", "SOLIDIFY"); k.thickness = thick; k.offset = 0
    s = o.modifiers.new("s", "SUBSURF"); s.levels = s.render_levels = 1
    return o


def rug():
    """A stable blanket as it hangs: over the back, then straight down from the widest part of the horse."""
    start(True, "horse_coat_hanoverian_bay.jpg")
    HEM = 0.66
    ys = np.linspace(-0.70, 0.86, 53)
    rows = []
    for y in ys:
        half = {}
        for sg in (-1, 1):
            line, wide = [], 0.0
            top = tree.ray_cast(Vector((0, y, 3)), Vector((0, 0, -1)))[0]
            top = top.z if top else 1.2
            for z in np.linspace(top + 0.012, HEM, 26):
                p = tree.ray_cast(Vector((sg * 1.5, y, z)), Vector((-sg, 0, 0)))[0]
                if p and p.x * sg > 0: wide = max(wide, abs(p.x) + 0.02)
                fold = 0.010 * max(0.0, (top - z) / (top - HEM) - 0.35) * math.sin(y * 19 + sg)
                line.append([sg * (wide + fold), y, z])
            half[sg] = line
        rows.append(half[-1][::-1] + half[1])
    A = np.array(rows)
    for _ in range(5): A[1:-1] = (A[:-2] + 2 * A[1:-1] + A[2:]) / 4
    for _ in range(3): A[:, 1:-1] = (A[:, :-2] + 2 * A[:, 1:-1] + A[:, 2:]) / 4
    for q in A.reshape(-1, 3):                                                   # nowhere under the coat
        p, n = tree.find_nearest(Vector(q))[:2]; d = (Vector(q) - p).dot(n)
        if d < 0.016 and (Vector(q) - p).length < 0.12: q += np.array(n * (0.016 - d))
    for _ in range(2): A[1:-1] = (A[:-2] + 2 * A[1:-1] + A[2:]) / 4
    c = np.array([0, 0.05, 1.0]); out = A - c; out[..., 1] = 0; out /= np.linalg.norm(out, axis=2, keepdims=True)
    V = lambda B: [[Vector(p) for p in q] for q in B]
    grid(V(A), NAVY, 0.012)
    grid(V((A + out * 0.009)[:, :3]), REDTRIM, 0.012); grid(V((A + out * 0.009)[:, -3:]), REDTRIM, 0.012); grid(V((A + out * 0.009)[-3:]), REDTRIM, 0.012)
    grid(V((A + out * 0.014)[:5]), FLEECE, 0.03)                                 # the fleece at the neck
    for y in (-0.35, 0.3):                                                       # belly straps
        k = int(np.argmin(np.abs(ys - y))); a, b = Vector(A[k, 0]), Vector(A[k, -1]); lo = tree.ray_cast(Vector((0, y, 0)), Vector((0, 0, 1)))[0]
        tube([a, Vector((a.x * 0.6, y, lo.z - 0.02)), Vector((0, y, lo.z - 0.03)), Vector((b.x * 0.6, y, lo.z - 0.02)), b], 0.011, REDTRIM)
    shoot("rug_stable", (-6.2, -3.0, 1.7), (0.0, -0.40, 0.84), 2.8)


def sleeve(leg, levels, m):
    """A round of rubber or cloth about a foreleg: at each height, the leg's own outline and so much more."""
    n = 40; rows = []
    tri = [[CO[i] for i in t] for t in CT if all(CO[i].y < -0.6 and CO[i].x * leg > 0 and CO[i].z < 0.35 for i in t)]
    def cut(z): return np.array([(a.lerp(b, (z - a.z) / (b.z - a.z)))[:2] for q in tri for a, b in zip(q, q[1:] + q[:1]) if (a.z - z) * (b.z - z) < 0])
    for z, off in levels:
        z += 0.055                                                               # the hoof stands at -0.065
        q = cut(max(z, -0.055)); c = (q.min(0) + q.max(0)) / 2
        row = []
        for i in range(n + 1):
            a = i / n * math.tau; d = np.array([math.cos(a), math.sin(a)])
            row.append(((q - c) @ d).max() + off)
        row = np.array(row)
        rows.append([Vector((*(c + np.array([math.cos(i / n * math.tau), math.sin(i / n * math.tau)]) * row[i]), z)) for i in range(n + 1)])
    return grid(rows, m, 0.004), rows


def hoof_boots():
    start(True, "horse_coat_hanoverian_bay.jpg")
    shoe.hide_render = True
    gray = mat("bootgray", (0.1, 0.11, 0.125), rough=0.5, bump=0.5, bump_scale=240)
    for leg in (-1, 1):
        sleeve(leg, [(-0.127, -0.02), (-0.127, 0.012), (-0.12, 0.015), (-0.105, 0.015), (-0.1, 0.012), (-0.1, 0.004)], RUBBER)
        sleeve(leg, [(-0.1, 0.009), (-0.07, 0.009), (-0.04, 0.009), (-0.012, 0.009), (0.0, 0.011), (0.004, 0.008), (0.004, 0.0)], gray)
        sleeve(leg, [(-0.004, 0.004), (0.0, 0.007), (0.02, 0.009), (0.045, 0.011), (0.07, 0.012), (0.078, 0.009), (0.078, 0.0)], TEAL)
        for lo, hi, off in ((0.022, 0.046, 0.0165), (-0.052, -0.03, 0.0135)):
            _, rows = sleeve(leg, [(lo, off - 0.004), (lo + 0.003, off), (hi - 0.003, off), (hi, off - 0.004)], STRAP)
            p = max(rows[1], key=lambda v: -v.x * 0.8 - v.y * 0.6)               # its buckle, on the side we see
            bpy.ops.mesh.primitive_cube_add(size=1, location=(p.x - 0.003, p.y - 0.002, (lo + hi) / 2 + 0.055), rotation=(0, 0, math.radians(37)))
            b = bpy.context.object; b.scale = (0.008, 0.026, hi - lo + 0.006); b.data.materials.append(IRON); made.append(b)
            bv = b.modifiers.new("b", "BEVEL"); bv.width = 0.12; bv.segments = 3
    shoot("trailboots", (-1.5, -2.5, 0.62), (0.02, -0.77, 0.07), 0.5, [(lambda x, y: 1 - y, 0.80, 0.98)])


DARK = leather("darkbrown", (0.3, 0.17, 0.1), 0.4)
THINGS = {"tack_bridle_english": english_bridle, "tack_bridle_western": western_bridle, "tack_halter": halter, "flybonnet": bonnet,
          "tack_saddle_english": lambda: saddle("tack_saddle_english", BROWN, (0.8, 0.8, 0.78)),
          "tack_saddle_western": lambda: western("tack_saddle_western"),
          "set_jump": lambda: saddle("set_jump", BROWN, (0.33, 0.03, 0.055), WHITE), "set_dressage": lambda: saddle("set_dressage", BLACK, (0.8, 0.8, 0.78), STRAP),
          "set_race": lambda: saddle("set_race", BLACK, (0.55, 0.03, 0.03), WHITE), "set_champion": lambda: saddle("set_champion", BLACK, (0.7, 0.42, 0.06), STRAP),
          "set_allround": lambda: saddle("set_allround", DARK, (0.045, 0.075, 0.24), WHITE),
          "set_barrel": lambda: western("set_barrel", (0.03, 0.5, 0.52)), "set_trail": lambda: western("set_trail", (0.07, 0.3, 0.12)),
          "tack_pads": pads, "tack_martingale": martingale, "rug_stable": rug, "trailboots": hoof_boots}
if __name__ == "__main__":
    for n, f in THINGS.items():
        if ONLY is None or n in ONLY: f()
