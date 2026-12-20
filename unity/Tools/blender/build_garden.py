"""Builds the kitchen garden on the ranch (backlog B247, design point 12 "plant") and exports three models:

  Models/GardenBeds.fbx      six raised wooden beds filled with soil, a watering can at the end (static)
  Models/GardenCarrots.fbx   one bed's carrots: two rows of feathery carrot tops with orange shoulders
  Models/GardenLettuce.fbx   one bed's lettuce: two rows of loose-leaf heads

Run: python3 -I build_garden.py -- <polyhaven_dir> <unity_art_dir> [--preview out.png]   (bpy wheel)
  <polyhaven_dir>/planter_box_02/ and /watering_can_metal_01/ hold the 1k glTF downloads, and
  <polyhaven_dir>/tex/farm_soil_diff_1k.jpg and _nor_gl_1k.jpg the soil texture (all CC0, polyhaven.com).

Modeled in the ranch layout frame (x right, y back, z up) with the origin at the middle of the garden; the six
beds are in two rows along x. The crop models are built around one bed's own origin (the middle of its soil),
so the scene builder can place a copy on each bed and the game scales it as the crop grows.
The carrot and lettuce leaves are alpha-clipped cards whose textures are drawn here (no outside art).
Material names are the contract with materials.json.
"""
import bpy, bmesh, math, os, random, sys
from mathutils import Vector, Matrix
from PIL import Image, ImageDraw, ImageFilter

argv = sys.argv[sys.argv.index("--") + 1:]
SRC, ART = argv[0], argv[1]
PREVIEW = argv[argv.index("--preview") + 1] if "--preview" in argv else ""
MODELS = os.path.join(ART, "Models")
TEX = os.path.join(ART, "Textures")
BED_X = (-1.6, 0.0, 1.6)
BED_Y = (-0.8, 0.8)
SOIL_Z = 0.37            # soil top inside a bed (the box rim is at 0.45)
rnd = random.Random(247)

bpy.ops.wm.read_factory_settings(use_empty=True)


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def link(me, name, material):
    me.materials.append(mat(material))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def import_gltf(asset, material, max_tris):
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, asset, asset + ".gltf"))
    new = [o for o in bpy.data.objects if o not in before]
    meshes = [o for o in new if o.type == 'MESH']
    for o in new:
        if o.type != 'MESH':
            bpy.data.objects.remove(o, do_unlink=True)
    bpy.ops.object.select_all(action='DESELECT')
    for o in meshes:
        o.select_set(True)
    bpy.context.view_layer.objects.active = meshes[0]
    if len(meshes) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.data.materials.clear()
    ob.data.materials.append(mat(material))
    tris = sum(len(p.vertices) - 2 for p in ob.data.polygons)
    if tris > max_tris:
        d = ob.modifiers.new("dec", 'DECIMATE')
        d.ratio = max_tris / tris
        bpy.ops.object.modifier_apply(modifier="dec")
    return ob


def copy_at(src, at, rz, name):
    ob = src.copy()
    ob.data = src.data.copy()
    ob.name = name
    bpy.context.scene.collection.objects.link(ob)
    ob.location = Vector(at)
    ob.rotation_euler = (0, 0, rz)
    return ob


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.name = name
    return ob


def export(ob, name):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)


# ------------------------------------------------------------------ leaf textures (drawn, not sourced)

def carrot_leaf_png(path):
    """A carrot frond: a pale stalk branching into finely cut, ferny leaflets, on transparent ground."""
    W, H = 256, 512
    im = Image.new("RGBA", (W, H), (60, 96, 40, 0))
    d = ImageDraw.Draw(im)
    r = random.Random(5)
    stalk = (128, H - 4)
    top = (128, 18)
    d.line([stalk, top], fill=(150, 170, 92, 255), width=5)
    for i in range(14):
        t = 0.12 + i * 0.062
        y = int(stalk[1] + (top[1] - stalk[1]) * t)
        length = int((1.0 - t * 0.75) * 100)
        for side in (-1, 1):
            ang = math.radians(32 + r.uniform(-6, 6))
            x1 = 128 + side * int(math.sin(ang) * length)
            y1 = y - int(math.cos(ang) * length)
            d.line([(128, y), (x1, y1)], fill=(110, 150, 66, 255), width=3)
            for k in range(1, 6):
                u = k / 6.0
                px, py = 128 + (x1 - 128) * u, y + (y1 - y) * u
                for s2 in (-1, 1):
                    seg = (1.0 - u * 0.6) * length * 0.32
                    a2 = ang + s2 * math.radians(48)
                    ex = px + side * math.sin(a2) * seg
                    ey = py - math.cos(a2) * seg
                    g = r.randint(-16, 16)
                    col = (54 + g // 2, 104 + g, 36 + g // 3, 255)
                    d.line([(px, py), (ex, ey)], fill=col, width=4)
                    d.ellipse([ex - 3, ey - 3, ex + 3, ey + 3], fill=col)
    im = im.filter(ImageFilter.SMOOTH)
    im.save(path)


def lettuce_leaf_png(path):
    """A loose-leaf lettuce leaf: broad, frilled at the edge, pale midrib and veins, darker toward the rim."""
    W, H = 256, 256
    im = Image.new("RGBA", (W, H), (120, 170, 70, 0))
    d = ImageDraw.Draw(im)
    pts = []
    for i in range(73):
        a = math.pi * 2 * i / 72
        rr = 0.92 + 0.07 * math.sin(a * 17) + 0.03 * math.sin(a * 41)
        x = 128 + math.sin(a) * 104 * rr
        y = 140 - math.cos(a) * 118 * rr
        pts.append((x, min(250, y)))
    d.polygon(pts, fill=(118, 172, 64, 255))
    # Darker frilled rim, light heart.
    for k in range(10):
        s = 1.0 - k * 0.07
        g = int(18 * (1 - k / 10.0))
        poly = [(128 + (x - 128) * s, 150 + (y - 150) * s) for x, y in pts]
        d.polygon(poly, fill=(118 + k * 6 - g, 168 + k * 5 - g, 62 + k * 4 - g, 255))
    d.line([(128, 252), (128, 30)], fill=(214, 230, 170, 255), width=9)
    for i in range(7):
        y = 230 - i * 28
        for s in (-1, 1):
            d.line([(128, y), (128 + s * (70 - i * 6), y - 46)], fill=(186, 214, 128, 255), width=3)
    im = im.filter(ImageFilter.GaussianBlur(0.8))
    im.save(path)


# ------------------------------------------------------------------ geometry helpers

def bent_card(bm, base, yaw, pitch, length, width, curl, segs=3, u0=0.0, u1=1.0):
    """A leaf card rising from base, leaning out by pitch, bending down by curl along its length."""
    rows = []
    rot = Matrix.Rotation(yaw, 3, 'Z')
    for i in range(segs + 1):
        t = i / segs
        a = pitch + curl * t
        along = Vector((0.0, math.sin(a), math.cos(a)))
        if i == 0:
            p = Vector((0, 0, 0))
        else:
            p = rows[-1][2] + along * (length / segs)
        w = width * (0.55 + 0.45 * math.sin(math.pi * min(1.0, t * 0.9 + 0.1)))
        side = Vector((w / 2, 0, 0))
        rows.append((p - side, p + side, p))
    vs = []
    for l, r, _ in rows:
        vs.append((bm.verts.new(base + rot @ l), bm.verts.new(base + rot @ r)))
    uvl = bm.loops.layers.uv.verify()
    for i in range(segs):
        f = bm.faces.new((vs[i][0], vs[i][1], vs[i + 1][1], vs[i + 1][0]))
        v0, v1 = i / segs, (i + 1) / segs
        for loop, uv in zip(f.loops, ((u0, v0), (u1, v0), (u1, v1), (u0, v1))):
            loop[uvl].uv = uv


def carrot_bed():
    """Two rows of six carrots: fronds plus an orange shoulder showing at the soil."""
    bm = bmesh.new()
    sh = bmesh.new()
    for row in (-0.11, 0.11):
        for i in range(6):
            x = -0.5 + i * 0.2 + rnd.uniform(-0.03, 0.03)
            base = Vector((x, row + rnd.uniform(-0.025, 0.025), 0.0))
            n = rnd.randint(7, 9)
            for k in range(n):
                yaw = k * (2 * math.pi / n) + rnd.uniform(-0.3, 0.3)
                bent_card(bm, base, yaw, rnd.uniform(0.35, 0.8), rnd.uniform(0.24, 0.32), rnd.uniform(0.15, 0.19),
                          rnd.uniform(0.35, 0.75), segs=3)
            r = bmesh.ops.create_cone(sh, cap_ends=True, segments=8, radius1=0.012, radius2=0.017, depth=0.035)
            bmesh.ops.translate(sh, vec=base + Vector((0, 0, 0.004)), verts=r["verts"])
    me = bpy.data.meshes.new("Carrots")
    bm.to_mesh(me)
    bm.free()
    leaves = link(me, "CarrotLeaves", "garden_carrot_leaf")
    me2 = bpy.data.meshes.new("Shoulders")
    sh.to_mesh(me2)
    sh.free()
    roots = link(me2, "CarrotRoots", "garden_carrot_root")
    return join([leaves, roots], "GardenCarrots")


def lettuce_bed():
    """Two rows of three loose-leaf heads: outer leaves splayed and curled, inner ones cupped upright."""
    bm = bmesh.new()
    for row in (-0.1, 0.1):
        for i in range(3):
            base = Vector((-0.38 + i * 0.38 + rnd.uniform(-0.02, 0.02), row, 0.0))
            for ring, (count, pitch, length, width, curl) in enumerate(((8, 0.8, 0.2, 0.19, 0.4),
                                                                         (6, 0.45, 0.17, 0.16, 0.45),
                                                                         (5, 0.15, 0.13, 0.12, 0.35))):
                for k in range(count):
                    yaw = k * (2 * math.pi / count) + ring * 0.45 + rnd.uniform(-0.15, 0.15)
                    bent_card(bm, base, yaw, pitch + rnd.uniform(-0.1, 0.1), length, width, curl, segs=3)
    me = bpy.data.meshes.new("Lettuce")
    bm.to_mesh(me)
    bm.free()
    return link(me, "GardenLettuce", "garden_lettuce_leaf")


def soil_top(c):
    bm = bmesh.new()
    r = bmesh.ops.create_grid(bm, x_segments=8, y_segments=3, size=0.5)
    for v in r["verts"]:
        v.co.x *= 1.16
        v.co.y *= 0.38
        edge = min(1.0, (0.58 - abs(v.co.x)) / 0.08, (0.19 - abs(v.co.y)) / 0.06)
        v.co.z = 0.012 * max(0.0, edge) + rnd.uniform(-0.004, 0.004)
    bmesh.ops.translate(bm, vec=Vector(c), verts=bm.verts)
    uvl = bm.loops.layers.uv.verify()
    for f in bm.faces:
        for loop in f.loops:
            co = loop.vert.co
            loop[uvl].uv = (co.x / 0.8, co.y / 0.8)
    me = bpy.data.meshes.new("Soil")
    bm.to_mesh(me)
    bm.free()
    return link(me, "Soil", "garden_soil")


# ------------------------------------------------------------------ build

os.makedirs(TEX, exist_ok=True)
carrot_leaf_png(os.path.join(TEX, "garden_carrot_leaf_atlas.png"))
lettuce_leaf_png(os.path.join(TEX, "garden_lettuce_leaf_atlas.png"))

box = import_gltf("planter_box_02", "garden_box", 2600)
can = import_gltf("watering_can_metal_01", "garden_can", 2400)
parts = []
for j, y in enumerate(BED_Y):
    for i, x in enumerate(BED_X):
        parts.append(copy_at(box, (x, y, 0.0), rnd.uniform(-0.02, 0.02) + (math.pi if (i + j) % 2 else 0.0), f"Bed{j}{i}"))
        parts.append(soil_top((x, y, SOIL_Z)))
parts.append(copy_at(can, (2.5, -0.35, 0.0), 2.3, "Can"))
bpy.data.objects.remove(box, do_unlink=True)
bpy.data.objects.remove(can, do_unlink=True)
for o in parts:
    for p in o.data.polygons:
        p.use_smooth = o.name.startswith("Can")
beds = join(parts, "GardenBeds")
carrots = carrot_bed()
lettuce = lettuce_bed()
for o in (carrots, lettuce):
    for p in o.data.polygons:
        p.use_smooth = True
for o in (beds, carrots, lettuce):
    print(o.name, sum(len(p.vertices) - 2 for p in o.data.polygons), "tris")


def shrink(src, dst, size=512):
    im = Image.open(src).convert("RGB")
    im.thumbnail((size, size), Image.LANCZOS)
    im.save(dst, quality=88)


if not PREVIEW:
    os.makedirs(MODELS, exist_ok=True)
    export(beds, "GardenBeds")
    export(carrots, "GardenCarrots")
    export(lettuce, "GardenLettuce")
    shrink(os.path.join(SRC, "tex", "farm_soil_diff_1k.jpg"), os.path.join(TEX, "garden_soil_diff.jpg"))
    shrink(os.path.join(SRC, "tex", "farm_soil_nor_gl_1k.jpg"), os.path.join(TEX, "garden_soil_nor.jpg"))
    for asset, key in (("planter_box_02", "box"), ("watering_can_metal_01", "can")):
        for kind, suffix in (("diff", "diff"), ("nor_gl", "nor")):
            shrink(os.path.join(SRC, asset, "textures", f"{asset}_{kind}_1k.jpg"), os.path.join(TEX, f"garden_{key}_{suffix}.jpg"))
else:
    # Cycles preview: carrots on the front row, lettuce on the back row, on a grass-colored ground.
    for j, y in enumerate(BED_Y):
        for x in BED_X:
            src = carrots if j == 0 else lettuce
            copy_at(src, (x, y, SOIL_Z), 0.0, "Crop")

    def textured(name, img, normal=None, alpha=False, color=None):
        m = mat(name)
        m.use_nodes = True
        nt = m.node_tree
        bsdf = nt.nodes["Principled BSDF"]
        bsdf.inputs["Roughness"].default_value = 0.8
        if img:
            t = nt.nodes.new("ShaderNodeTexImage")
            t.image = bpy.data.images.load(img)
            nt.links.new(t.outputs["Color"], bsdf.inputs["Base Color"])
            if alpha:
                nt.links.new(t.outputs["Alpha"], bsdf.inputs["Alpha"])
                m.blend_method = 'CLIP'
        if color:
            bsdf.inputs["Base Color"].default_value = (*color, 1)

    textured("garden_box", os.path.join(SRC, "planter_box_02/textures/planter_box_02_diff_1k.jpg"))
    textured("garden_can", os.path.join(SRC, "watering_can_metal_01/textures/watering_can_metal_01_diff_1k.jpg"))
    textured("garden_soil", os.path.join(SRC, "tex/farm_soil_diff_1k.jpg"))
    textured("garden_carrot_leaf", os.path.join(TEX, "garden_carrot_leaf_atlas.png"), alpha=True)
    textured("garden_lettuce_leaf", os.path.join(TEX, "garden_lettuce_leaf_atlas.png"), alpha=True)
    textured("garden_carrot_root", None, color=(0.85, 0.32, 0.05))
    bpy.ops.mesh.primitive_plane_add(size=30, location=(0, 0, 0))
    g = bpy.context.view_layer.objects.active
    g.data.materials.append(mat("ground"))
    textured("ground", None, color=(0.16, 0.24, 0.08))
    world = bpy.data.worlds.new("w")
    bpy.context.scene.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.55, 0.68, 0.85, 1)
    world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.7
    bpy.ops.object.light_add(type='SUN', rotation=(math.radians(50), 0, math.radians(30)))
    bpy.context.view_layer.objects.active.data.energy = 4.0
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    bpy.context.scene.collection.objects.link(cam)
    cam.location = (2.6, -2.9, 1.55)
    d = Vector((0, 0, 0.3)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    cam.data.lens = 35
    sc = bpy.context.scene
    sc.camera = cam
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = 48
    sc.render.resolution_x, sc.render.resolution_y = 1280, 720
    sc.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
