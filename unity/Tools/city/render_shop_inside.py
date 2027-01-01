"""The stocked shop behind the windows of the plain city buildings (B2176), rendered from real models in place of the drawing
that Tools/world/make_shop_inside.py made (its name boards stay: they are copied over from the old picture, which also holds
the street signs in its upper rows; build_town_art.shop_sign_uvs reads them there).

    blender-python -I Tools/city/render_shop_inside.py <folder(s) of Poly Haven models, glTF 1k> [--half]      (from unity/)

One strip of shop, 5.12 m long and seamless end to end, seen straight on and a little from above: shelves of pantry goods,
bottles, books and things for the home, a counter with a cash register, and a table of fruit. Rows 0.4 m to 2.9 m of the
5.12 m high picture hold the room. Writes World/Art/Textures/Town/city_shop_inside.jpg (2048 x 1024).
"""
import bpy, math, os, random, sys
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

HALF = "--half" in sys.argv
DIRS = [a for a in sys.argv[1:] if os.path.isdir(a)]
OUT = "Assets/World/Art/Textures/Town/city_shop_inside.jpg"
WOOD = "Assets/World/Art/Textures/Town/town_wood_diff.jpg"
SPAN, Z0, Z1, FLOOR, TILT = 5.12, 0.4, 2.9, 0.55, math.radians(7)
W, H = (1024, 512) if HALF else (2048, 1024)
rnd = random.Random(2176)
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
room = bpy.data.collections.new("room"); sc.collection.children.link(room)


def look(name, picture=None, color=(1, 1, 1), rough=0.6, metal=0.0, box=None, glow=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree; b = nt.nodes["Principled BSDF"]
    b.inputs["Roughness"].default_value = rough; b.inputs["Metallic"].default_value = metal
    b.inputs["Base Color"].default_value = (*color, 1)
    if glow:
        b.inputs["Emission Color"].default_value = (*color, 1); b.inputs["Emission Strength"].default_value = glow
    if picture:
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = bpy.data.images.load(os.path.abspath(picture), check_existing=True)
        mix = nt.nodes.new("ShaderNodeMix"); mix.data_type = "RGBA"; mix.blend_type = "MULTIPLY"; mix.inputs[0].default_value = 1
        mix.inputs[7].default_value = (*color, 1); nt.links.new(t.outputs[0], mix.inputs[6]); nt.links.new(mix.outputs[2], b.inputs["Base Color"])
        if box:                                                                 # laid on by position, `box` meters to a picture
            g = nt.nodes.new("ShaderNodeTexCoord"); mp = nt.nodes.new("ShaderNodeMapping"); mp.inputs["Scale"].default_value = (1 / box,) * 3
            t.projection = "BOX"; nt.links.new(g.outputs["Object"], mp.inputs[0]); nt.links.new(mp.outputs[0], t.inputs[0])
    return m


shelf = look("shelf", WOOD, (0.62, 0.5, 0.42), 0.5, box=1.28)
dark = look("dark", WOOD, (0.33, 0.25, 0.2), 0.45, box=1.28)
boards = look("boards", WOOD, (0.55, 0.46, 0.38), 0.4, box=1.28)
cream = look("cream", None, (0.62, 0.53, 0.38), 0.8)
green = look("green", None, (0.02, 0.07, 0.045), 0.35)
bulb = look("bulb", None, (1, 0.78, 0.5), glow=9)


def block(mat, x0, x1, y0, y1, z0, z1):
    v = [(x, y, z) for x in (x0, x1) for y in (y0, y1) for z in (z0, z1)]
    me = bpy.data.meshes.new("b"); me.from_pydata(v, [], [(0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (0, 2, 6, 4), (1, 5, 7, 3)])
    me.materials.append(mat); room.objects.link(bpy.data.objects.new("b", me))


stock = {}
BINDINGS = ((1.1, 1.0, 0.9), (0.5, 0.12, 0.1), (0.16, 0.3, 0.2), (0.16, 0.24, 0.42), (0.3, 0.2, 0.14), (1.5, 1.6, 1.6))
METAL = ("brass", "metal_jug", "watering")


def good(i, part=None):
    """A model's meshes as one: (meshes, lowest point, size), each material reduced to its color picture."""
    key = (i, part)
    if key in stock:
        return stock[key]
    d = next(os.path.join(f, i) for f in DIRS if os.path.isdir(os.path.join(f, i)))
    had = set(bpy.data.objects); bpy.ops.import_scene.gltf(filepath=os.path.join(d, i + ".gltf"))
    out = []
    for o in [o for o in bpy.data.objects if o not in had]:
        if o.type == "MESH" and (part is None or part in o.name):
            me = o.data; me.transform(o.matrix_world)
            for s, m in enumerate(me.materials):
                im = next((n.image for n in m.node_tree.nodes if n.type == "TEX_IMAGE" and n.image and "_diff" in n.image.filepath), None)
                k = m.name.split(".")[0]
                if "glass" in k and "wine" in i:                               # full bottles: dark green glass
                    me.materials[s] = look("bottle", None, (0.012, 0.03, 0.014) if "champ" in o.name or "bord" in o.name else (0.05, 0.022, 0.006), 0.08); continue
                if im is None or "glass" in k:
                    me.materials[s] = look("clear", None, (0.5, 0.5, 0.5), 0.1); continue
                metal = 0.75 if any(w in i for w in METAL) else 0.0
                me.materials[s] = look(k, bpy.path.abspath(im.filepath), (1.15, 1.12, 1.08), 0.34 if metal else 0.55, metal)
            out.append(me)
        bpy.data.objects.remove(o)
    v = [p.co for me in out for p in me.vertices]
    lo = Vector([min(c[a] for c in v) for a in range(3)]); hi = Vector([max(c[a] for c in v) for a in range(3)])
    stock[key] = (out, Vector(((lo.x + hi.x) / 2, (lo.y + hi.y) / 2, lo.z)), hi - lo)
    return stock[key]


cloths = {}


def put(i, x, y, z, turn=0.0, size=1.0, part=None, tip=None, tint=None):
    mes, foot, dim = good(i, part)
    if tint is not None:                                                        # a book in another binding
        if (part, tint) not in cloths:
            cloths[(part, tint)] = []
            for me in mes:
                me = me.copy()
                for s, m in enumerate(me.materials):
                    if "cover" in m.name:
                        im = next(n.image for n in m.node_tree.nodes if n.type == "TEX_IMAGE")
                        me.materials[s] = look("cover%d" % tint, im.filepath, BINDINGS[tint], 0.6)
                cloths[(part, tint)].append(me)
        mes = cloths[(part, tint)]
    M = Matrix.Translation((x, y, z)) @ Matrix.Rotation(math.radians(turn), 4, "Z") @ (tip or Matrix()) @ Matrix.Scale(size, 4) @ Matrix.Translation(-foot)
    for me in mes:
        o = bpy.data.objects.new(i, me); o.matrix_world = M; room.objects.link(o)


# ---- the room
block(cream, 0, SPAN, 0.0, 0.1, FLOOR, 3.4)
block(boards, 0, SPAN, -3.0, 0.0, FLOOR - 0.1, FLOOR)

BAY, DEEP = SPAN / 4, 0.36
LEVELS = (1.0, 1.36, 1.7, 2.04)
TOP = 2.4
for b in range(4):
    block(shelf, b * BAY - 0.025, b * BAY + 0.025, -DEEP - 0.01, 0, FLOOR, TOP)
block(dark, 0, SPAN, -0.02, -0.001, 1.0, TOP)
for z in LEVELS + (TOP,):
    block(shelf, 0, SPAN, -DEEP, 0, z - 0.03, z)
block(shelf, 0, SPAN, -DEEP - 0.04, 0, TOP, TOP + 0.05)
block(dark, 0, SPAN, -DEEP - 0.03, 0, FLOOR, 0.97)                              # closed cupboards below
for b in range(8):
    x = b * BAY / 2
    block(shelf, x + 0.05, x + BAY / 2 - 0.05, -DEEP - 0.045, -DEEP - 0.02, FLOOR + 0.06, 0.92)


def fill(b, z, kinds, back=True):
    """Goods along one shelf of a bay, a few of a kind side by side and another behind."""
    x, end = b * BAY + 0.06, (b + 1) * BAY - 0.05
    k = 0
    while k < 40:
        i, part, size, turn, many = kinds[k % len(kinds)]; k += 1
        w = good(i, part)[2]; wide = (w.y if turn in (90, -90) else w.x) * size
        for _ in range(many):
            if x + wide > end:
                return
            j = 0 if turn in (90, -90, 180) or "book" in (part or i) else rnd.uniform(-25, 25)
            deep = (w.x if turn in (90, -90) else w.y) * size
            put(i, x + wide / 2, -DEEP + 0.05 + deep / 2 + rnd.uniform(0, 0.02), z, turn + j, size, part)
            if back and deep < 0.13:
                put(i, x + wide / 2, -DEEP + 0.07 + deep * 1.6, z, turn + j, size, part)
            x += wide + rnd.uniform(0.006, 0.02)
        x += rnd.uniform(0.01, 0.05)


L = "long_life_food"; V = "wine_bottles_01"; B = "book_encyclopedia_set_01"
can, tom, milk, fish = (L, L + "_beans", 1, 0, 4), (L, L + "_tomatoes", 1, 0, 3), (L, L + "_milk", 1, 0, 3), (L, L + "_sardines", 1, 0, 2)
oil, tin = ("oil_tin", None, 1, 90, 3), ("cleaner_tin_01", None, 1.1, 0, 4)
fill(0, LEVELS[0], [oil, ("wicker_basket_02", None, 1, 0, 1), milk, can]); fill(0, LEVELS[1], [can, tom, ("jug_01", None, 1, 0, 1), fish, can])
fill(0, LEVELS[2], [milk, tin, tom, oil]); fill(0, LEVELS[3], [tom, can, tin, milk])
wine = lambda *n: [(V, V + "_" + q, 0.92, 0, m) for q, m in n]
fill(1, LEVELS[0], wine(("bordeaux", 5), ("alsace", 5), ("burgundy", 4))); fill(1, LEVELS[1], [("metal_jug", None, 0.95, 0, 2)] + wine(("champagne", 4), ("bordeaux", 5)))
fill(1, LEVELS[2], wine(("alsace", 5), ("burgundy", 4), ("bordeaux", 4))); fill(1, LEVELS[3], [("jug_01", None, 1, 20, 2), tin, ("ceramic_vase_02", None, 0.9, 0, 2), tin])


def read(b, z):
    x, end, k, tint = b * BAY + 0.05, (b + 1) * BAY - 0.1, rnd.randrange(20), rnd.randrange(6)
    while x < end:
        part = B + "_book%02d" % (k % 20 + 1); k += 1
        w = good(B, part)[2]
        if rnd.random() < 0.06:
            x += rnd.uniform(0.05, 0.14); continue
        if rnd.random() < 0.3:
            tint = rnd.randrange(6)
        s = rnd.uniform(0.9, 1.15)
        put(B, x + w.x * s / 2, -DEEP + 0.13, z, 0, s, part, tint=tint); x += w.x * s + 0.002


for z in LEVELS:
    read(2, z)
put("binder_notebook", 2 * BAY + 0.9, -0.2, TOP + 0.05, 20, 1.2, "closed")
fill(3, LEVELS[0], [("wicker_basket_01", None, 0.9, 0, 1), ("pot_enamel_01", None, 1, 0, 1), ("brass_pot_01", None, 0.95, 0, 1)])
fill(3, LEVELS[1], [("ceramic_vase_01", None, 0.75, 0, 1), ("wooden_bowl_02", None, 1, 0, 2), ("brass_goblets", "goblet_01", 0.9, 0, 3), ("wooden_bowl_01", None, 1, 0, 1)])
fill(3, LEVELS[2], [("mantel_clock_01", None, 1.1, 0, 1), ("ceramic_vase_04", None, 0.85, 0, 1), ("tea_set_01", "teapot", 1.1, 0, 1), ("brass_candleholders", "holder_01", 0.8, 0, 2), ("jug_01", None, 1, 0, 1)])
fill(3, LEVELS[3], [("fishermans_hat", None, 0.95, 0, 1), ("ceramic_vase_02", None, 0.95, 0, 1), ("wooden_lantern_01", None, 0.72, 0, 1), ("horse_statue_01", None, 1.3, 20, 1)])
T = TOP + 0.05
put("vintage_suitcase", 3 * BAY + 0.55, -0.19, T, 4, 0.62, "case_02"); put("wicker_basket_01", 0.45, -0.19, T, 8, 1.1); put("cardboard_box_01", 1.02, -0.2, T, 80, 0.8)
put("potted_plant_04", 1 * BAY + 0.4, -0.2, T, 0, 1.3); put("wooden_bucket_01", 1 * BAY + 0.9, -0.19, T, 30, 0.8); put("watering_can_metal_01", 2 * BAY + 0.35, -0.2, T, 80, 0.95)

# ---- a counter and a fruit table in front
C0, C1, CY = 2.95, 4.35, -1.25
block(dark, C0, C1, CY - 0.28, CY + 0.28, FLOOR, 1.38); block(shelf, C0 - 0.05, C1 + 0.05, CY - 0.33, CY + 0.33, 1.38, 1.42)
for k in range(3):
    w = (C1 - C0) / 3
    block(shelf, C0 + k * w + 0.05, C0 + (k + 1) * w - 0.05, CY - 0.295, CY - 0.27, FLOOR + 0.1, 1.3)
put("CashRegister_01", 3.35, CY, 1.42, 0, 0.82); put("potted_plant_04", 4.1, CY, 1.42, 40, 1.7)
put("tea_set_01", 3.82, CY - 0.05, 1.42, 30, 1.0, "teapot")
F0, F1 = 0.55, 2.25
block(shelf, F0, F1, CY - 0.3, CY + 0.3, 1.1, 1.15)
for x in (F0 + 0.06, F1 - 0.06):
    for y in (CY - 0.25, CY + 0.25):
        block(dark, x - 0.035, x + 0.035, y - 0.035, y + 0.035, FLOOR, 1.1)
for k, (fruit, s) in enumerate((("food_apple_01", 1.0), ("food_lime_01", 1.15), ("food_pomegranate_01", 0.95))):
    cx, hw = F0 + 0.3 + k * 0.55, 0.24
    for a in (0, 1):                                                            # a slatted tray
        for z in (1.16, 1.22):
            block(boards, cx - hw, cx + hw, CY - 0.24 + a * 0.46, CY - 0.225 + a * 0.46, z, z + 0.05)
            block(boards, cx - hw + a * (2 * hw - 0.015), cx - hw + 0.015 + a * (2 * hw - 0.015), CY - 0.24, CY + 0.235, z, z + 0.05)
    d = good(fruit)[2].x * s
    for layer in range(3):
        for a in range(int((2 * hw - 0.02 - layer * d) / d)):
            for b in range(int((0.45 - layer * d) / d)):
                put(fruit, cx - hw + 0.02 + d * (0.5 + a + layer * 0.5), CY - 0.215 + d * (0.5 + b + layer * 0.5), 1.17 + layer * d * 0.66, rnd.uniform(0, 360), s * rnd.uniform(0.94, 1.03))


# ---- pendant lamps and the shop's light
def pendant(x, y=-0.85, z=2.36):
    n = 24
    prof = [(0.02, 0.17), (0.05, 0.16), (0.09, 0.1), (0.21, 0.0)]
    v = [(x + r * math.cos(a * math.tau / n), y + r * math.sin(a * math.tau / n), z + h) for r, h in prof for a in range(n)]
    f = [(k * n + a, k * n + (a + 1) % n, (k + 1) * n + (a + 1) % n, (k + 1) * n + a) for k in range(3) for a in range(n)]
    me = bpy.data.meshes.new("shade"); me.from_pydata(v, [], f); me.materials.append(green)
    for p in me.polygons:
        p.use_smooth = True
    room.objects.link(bpy.data.objects.new("shade", me))
    block(green, x - 0.006, x + 0.006, y - 0.006, y + 0.006, z + 0.16, 3.6); block(bulb, x - 0.035, x + 0.035, y - 0.035, y + 0.035, z + 0.0, z + 0.07)
    l = bpy.data.lights.new("p", "SPOT"); l.energy = 62; l.spot_size = math.radians(150); l.spot_blend = 0.6; l.shadow_soft_size = 0.12; l.color = (1, 0.8, 0.56)
    o = bpy.data.objects.new("p", l); o.location = (x, y, z - 0.02); room.objects.link(o)


for k in range(3):
    pendant(SPAN * (k + 0.5) / 3)
a = bpy.data.lights.new("front", "AREA"); a.shape = "RECTANGLE"; a.size = SPAN * 3; a.size_y = 0.8; a.energy = 330; a.color = (1, 0.87, 0.7)
o = bpy.data.objects.new("front", a); o.location = (SPAN / 2, -2.6, 2.9); o.rotation_euler = (math.radians(52), 0, 0); sc.collection.objects.link(o)
for s in (-1, 1):                                                               # the same room at both ends: the strip joins up
    e = bpy.data.objects.new("again", None); e.instance_type = "COLLECTION"; e.instance_collection = room; e.location = (s * SPAN, 0, 0); sc.collection.objects.link(e)
w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (1, 0.86, 0.7, 1); w.node_tree.nodes["Background"].inputs[1].default_value = 0.12

cam = bpy.data.objects.new("c", bpy.data.cameras.new("c")); sc.collection.objects.link(cam); sc.camera = cam
cam.data.type = "ORTHO"; cam.data.ortho_scale = SPAN; cam.data.clip_end = 30
aim = Vector((SPAN / 2, -DEEP, (Z0 + Z1) / 2)); cam.rotation_euler = (math.pi / 2 - TILT, 0, 0)
cam.location = aim + Vector((0, -9 * math.cos(TILT), 9 * math.sin(TILT)))
rows = round((Z1 - Z0) / SPAN * H)
sc.render.engine = "CYCLES"; sc.cycles.samples = 24 if HALF else 40; sc.cycles.use_denoising = True; sc.cycles.max_bounces = 4
sc.render.resolution_x, sc.render.resolution_y = W, rows; sc.render.pixel_aspect_y = 2        # the picture is 5.12 m both ways, twice as sharp along
 sc.view_settings.view_transform = "AgX"; sc.view_settings.look = "AgX - Medium High Contrast"; sc.view_settings.exposure = float(os.environ.get("EXPO", "0.5"))
sc.render.filepath = "/tmp/shop_inside.png"
bpy.ops.render.render(write_still=True)
new = np.asarray(Image.open("/tmp/shop_inside.png").convert("RGB"))
print("RESULT average", new.mean((0, 1)).round())
if not HALF:
    old = np.asarray(Image.open(OUT).convert("RGB")).copy()
    top = H - round(Z1 * H / SPAN)
    signs = 5 * 86
    old[max(signs, top):top + rows] = new[max(signs, top) - top:]
    old[top + rows:] = new[-1:]
    Image.fromarray(old).save(OUT, quality=90)
