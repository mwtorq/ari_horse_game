"""What stands in the shop windows of the plain city buildings (B2175): five displays in place of plain boxes, a green cone
and faceted dress forms. Kitchen goods, travel and books, two of clothes, and things for the home.

    python fetch first: Poly Haven models named in GOODS below, glTF 1k, one folder each, in <goods folder>
    blender-python -I Tools/city/build_window_displays.py <goods folder>          (from unity/)

Writes CityLife/Art/Window_Displays.fbx (one mesh a display, origin on the shop's floor in the middle of the window, the
street toward -y here and +z in Unity, 2.9 m wide and 0.7 m deep) and Window_Displays_col.jpg (2048, each model's own
picture cropped to what it uses). The clothes are the tops of the game's own city people (RB_*), on wooden stands.
"""
import bpy, bmesh, glob, math, os, random, sys
import numpy as np
from mathutils import Matrix, Vector

SRC, ART = sys.argv[-1], "Assets/CityLife/Art/"
GOODS = ("small_wooden_table_01 wooden_crate_02 wicker_basket_01 wooden_lantern_01 brass_pot_01 pot_enamel_01 potted_plant_04 vintage_suitcase "
         "book_encyclopedia_set_01 ceramic_vase_02 ceramic_vase_03 brass_vase_02 horse_statue_01 mantel_clock_01 fishermans_hat rubber_boots "
         "throw_pillows_01 painted_wooden_chair_01 side_table_01 wooden_stool_01 tea_set_01 antique_ceramic_vase_01 food_apple_01 wooden_bucket_01").split()
BIG = ("m004", "f017", "m011", "f002", "painted_wooden_chair_01", "vintage_suitcase_01", "small_wooden_table_01", "wooden_crate_02")     # 512 cells; the rest 256

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
cells = {}                                                                      # key: [picture, u0, u1, v0, v1]
stock = {}


def tris(me):
    return sum(len(p.vertices) - 2 for p in me.polygons)


def thin(ob, budget):
    n = tris(ob.data)
    if n <= budget:
        return
    bm = bmesh.new(); bm.from_mesh(ob.data); bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004); bm.to_mesh(ob.data); bm.free()
    md = ob.modifiers.new("d", "DECIMATE"); md.ratio = budget / n; md.use_collapse_triangulate = True
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg)); ob.modifiers.clear(); ob.data = me


def keyed(ob, keep=None):
    """Names each face's picture, drops glass, and widens that picture's crop to what the faces use."""
    me = ob.data
    names = []
    for m in me.materials:
        im = next((n.image for n in (m.node_tree.nodes if m.node_tree else []) if n.type == "TEX_IMAGE" and n.image and ("diff" in n.image.name or "_diff" in n.image.filepath)), None)
        k = m.name.split(".")[0]
        names.append(None if im is None or "glass" in k or "flame" in k else k)
        if names[-1] and k not in cells:
            cells[k] = [bpy.path.abspath(im.filepath), 1.0, 0.0, 1.0, 0.0]
    bm = bmesh.new(); bm.from_mesh(me)
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if names[f.material_index] is None], context="FACES")
    bm.to_mesh(me); bm.free()
    ob["keys"] = [n or "" for n in names]


def good(i):
    if i in stock:
        return stock[i]
    had = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, i, i + ".gltf"))
    out = {}
    for o in [o for o in bpy.data.objects if o not in had]:
        if o.type != "MESH":
            continue
        o.data.transform(o.matrix_world); o.parent = None; o.matrix_world = Matrix()
        keyed(o)
        sc.collection.objects.unlink(o)
        if len(o.data.polygons):
            out[o.name.split(".")[0]] = o
    stock[i] = out
    return out


def garment(rb, key, low, top, sleeve):
    """The top a city person wears, without the person: cut at the hem, the neck and the sleeves, arms let down."""
    had = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=glob.glob("Assets/People/**/" + rb + ".fbx", recursive=True)[0])
    ob = None
    for o in [o for o in bpy.data.objects if o not in had]:
        if o.type == "MESH":
            o.modifiers.clear(); o.data.transform(o.matrix_world); o.parent = None; o.matrix_world = Matrix(); ob = o
    me = ob.data
    body = [i for i, m in enumerate(me.materials) if "body" in m.name]
    bm = bmesh.new(); bm.from_mesh(me)
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.material_index not in body], context="FACES")
    for co, no in (((0, 0, low), (0, 0, -1)), ((0, 0, top), (0, 0, 1))):
        bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=co, plane_no=no, clear_outer=True)
    for s in (-1, 1):                                                           # square across the sleeve, which leans 40 degrees
        co, no = Vector((s * sleeve, 0, 1.42 - (sleeve - 0.17) * 0.84)), Vector((s * 0.77, 0, -0.64))
        bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=co, plane_no=no)
        bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.calc_center_median().x * s > 0.25 and (f.calc_center_median() - co).dot(no) > 0], context="FACES")
    for v in bm.verts:                                                          # the arms hang, bending round the shoulder
        for s in (-1, 1):
            d = v.co.x * s - 0.17
            if d > 0 and v.co.z > 1.0:
                f = min(d / 0.1, 1.0); f = f * f * (3 - 2 * f)
                p = Vector((s * 0.17, v.co.y, 1.40))
                v.co = Matrix.Rotation(s * math.radians(33) * f, 3, "Y") @ (v.co - p) + p
    for f in bm.faces:
        f.material_index = 0
    bm.to_mesh(me); bm.free()
    me.materials.clear()
    cells[key] = [os.path.abspath("Assets/People/Art/Textures/RB_" + key.split("_")[0] + "_body_col.jpg"), 1.0, 0.0, 1.0, 0.0]
    ob["keys"] = [key]
    zs = [v.co.z for v in me.vertices]; ys = [v.co.y for v in me.vertices if v.co.z > max(zs) - 0.05]
    me.transform(Matrix.Translation((0, 0, 0)))
    sc.collection.objects.unlink(ob)
    return ob, max(zs), sum(ys) / len(ys)


parts = []


def put(ob, at, turn=0.0, size=1.0, budget=400, tip=None):
    o = ob.copy(); o.data = ob.data.copy(); sc.collection.objects.link(o)
    thin(o, budget)
    o["keys"] = ob["keys"]
    o.data.transform(Matrix.Translation(at) @ Matrix.Rotation(math.radians(turn), 4, "Z") @ (tip or Matrix()) @ Matrix.Scale(size, 4))
    parts.append(o)
    return o


def put_all(i, at, turn=0.0, size=1.0, budget=400, only=None, tip=None):
    obs = {k: o for k, o in good(i).items() if only is None or any(w in k for w in only)}
    whole = sum(tris(o.data) for o in obs.values())
    vs = [v.co for o in obs.values() for v in o.data.vertices]
    lows = Vector([(min(c[a] for c in vs) + max(c[a] for c in vs)) / 2 for a in (0, 1)] + [min(c.z for c in vs)])
    for o in obs.values():
        t = (tip or Matrix()) @ Matrix.Translation(-lows)
        put(o, at, turn, size, max(110, int(budget * tris(o.data) / whole)), t)


def lathe(key, prof, at, sides=12):
    """A turned wooden thing (a garment stand): (radius, height) pairs. Its wood is a patch of the crate's picture."""
    me = bpy.data.meshes.new("lathe"); vs, fs = [], []
    for r, z in prof:
        vs += [(at[0] + r * math.cos(a * math.tau / sides), at[1] + r * math.sin(a * math.tau / sides), at[2] + z) for a in range(sides)]
    for k in range(len(prof) - 1):
        for a in range(sides):
            b = (a + 1) % sides
            fs.append((k * sides + a, k * sides + b, (k + 1) * sides + b, (k + 1) * sides + a))
    fs.append(tuple(range((len(prof) - 1) * sides, len(prof) * sides)))
    me.from_pydata(vs, [], fs); uv = me.uv_layers.new()
    for p in me.polygons:
        p.use_smooth = True
        for l in p.loop_indices:
            c = me.vertices[me.loops[l].vertex_index].co
            uv.data[l].uv = (0.5 + 0.1 * math.atan2(c.y - at[1], c.x - at[0]) / math.pi, 0.45 + 0.1 * (c.z - at[2]))
    o = bpy.data.objects.new("lathe", me); o["keys"] = [key]; sc.collection.objects.link(o); parts.append(o)


def form(g, x, y, turn, up, budget=900):
    """A garment on a wooden stand, its hem `up` above the shop's floor."""
    ob, top, ny = g
    low = min(v.co.z for v in ob.data.vertices)
    R = Matrix.Rotation(math.radians(turn), 4, "Z")
    put(ob, Vector((x, y, up - low)) + R @ Vector((0, -ny, 0)), turn, 1.0, budget)
    h = top - low + up
    lathe(WOOD, [(0.16, 0), (0.15, 0.025), (0.03, 0.04), (0.018, 0.06), (0.018, h - 0.1), (0.052, h - 0.09), (0.056, h + 0.005), (0.03, h + 0.03), (0.02, h + 0.05), (0.03, h + 0.075), (0.012, h + 0.1)], (x, y, 0))


def books(at, turn, which, flat=True):
    z = at[2]; S = good("book_encyclopedia_set_01")
    for j, k in enumerate(which):
        o = S["book_encyclopedia_set_01_book%02d" % k]
        v = [q.co for q in o.data.vertices]
        mid = Vector([(min(c[a] for c in v) + max(c[a] for c in v)) / 2 for a in range(3)]); th = max(c.x for c in v) - min(c.x for c in v)
        t = Matrix.Rotation(math.radians(90), 4, "Y") @ Matrix.Translation(-mid)            # lying, spine to the street
        put(o, (at[0], at[1], z + th / 2), turn + random.uniform(-9, 9), 1.0, 90, Matrix.Rotation(math.radians(90), 4, "Z") @ t)
        z += th
    return z


WOOD = "wooden_crate_02"
done = []


def close(name):
    me_all = bmesh.new(); uvl = me_all.loops.layers.uv.new("uv"); keys = []; kl = me_all.faces.layers.int.new("k")
    for o in parts:
        bm = bmesh.new(); bm.from_mesh(o.data); src = bm.loops.layers.uv.active; names = list(o["keys"]); vm = {}
        for v in bm.verts:
            vm[v] = me_all.verts.new(v.co)
        for f in bm.faces:
            try:
                g = me_all.faces.new([vm[v] for v in f.verts])
            except ValueError:
                continue
            k = names[f.material_index] if f.material_index < len(names) else names[0]
            if k not in keys:
                keys.append(k)
            g[kl] = keys.index(k); g.smooth = True
            c = cells[k]
            for a, b in zip(g.loops, f.loops):
                u, v = b[src].uv; u = min(max(u, 0), 1); v = min(max(v, 0), 1); a[uvl].uv = (u, v)
                c[1] = min(c[1], u); c[2] = max(c[2], u); c[3] = min(c[3], v); c[4] = max(c[4], v)
        bm.free(); bpy.data.objects.remove(o)
    parts.clear()
    done.append((name, me_all, keys))


random.seed(2175)
# ---- 1 the kitchen: a table of pots, a crate of apples, a bucket, lanterns
put_all("small_wooden_table_01", (-0.35, 0.02, 0), 0, 1.15, 420)
T = 0.53 * 1.15
put_all("brass_pot_01", (-0.68, 0.04, T), 20, 1.0, 420)
put_all("pot_enamel_01", (-0.3, -0.03, T), -35, 1.1, 460)
put_all("wooden_lantern_01", (0.03, 0.06, T), 15, 1.0, 760)
put_all("wooden_crate_02", (1.0, 0.03, 0), 90, 0.8, 460, only=["crate_02_crate"])
put_all("wooden_crate_02", (1.0, 0.03, 0.345), 90, 0.8, 110, only=["lid"])
L = 0.321                                                                # the boards inside the crate's upturned lid
put_all("wicker_basket_01", (0.84, 0.02, L), 8, 1.15, 900)
for j in range(9):
    a = j * 2.4; r = 0.11 * math.sqrt(j / 8)
    put_all("food_apple_01", (0.84 + 1.2 * r * math.cos(a), 0.02 + r * math.sin(a), L + 0.025 + (0.05 if j < 3 else 0)), j * 77, 0.95, 60)
put_all("wooden_bucket_01", (-1.2, 0.05, 0), 30, 0.95, 380)
put_all("potted_plant_04", (1.25, 0.02, L), 0, 1.25, 900)
close("Window_Kitchen")
# ---- 2 travel and books: suitcases, a stool of books, a clock and a small bronze horse
case = lambda n: [n]
put_all("vintage_suitcase", (-0.75, 0.1, 0), 6, 1.0, 620, only=["case_01"])
put_all("vintage_suitcase", (-0.95, -0.14, 0), -12, 0.72, 520, only=["case_02"])
put_all("wooden_stool_01", (0.2, 0.0, 0), 20, 1.0, 420)
z = books((0.2, 0.0, 0.44), 12, (1, 5, 13, 8))
put_all("horse_statue_01", (0.2, 0.0, z), 65, 1.25, 1100)
put_all("side_table_01", (1.0, 0.03, 0), 0, 1.0, 340)
z = books((1.14, 0.03, 0.55), -14, (15, 3, 17))
put_all("mantel_clock_01", (0.9, 0.04, 0.55), 8, 1.1, 900)
put_all("fishermans_hat", (1.14, 0.03, z), 40, 0.92, 420)
close("Window_Travel")
# ---- 3 and 4 clothes on stands
tweed, wrap = garment("RB_Male_Adult_03", "m004", 0.93, 1.56, 0.44), garment("RB_Female_Adult_14", "f017", 0.93, 1.56, 0.44)
henley, knit = garment("RB_Male_Adult_06", "m011", 0.93, 1.56, 0.42), garment("RB_Female_Adult_02", "f002", 0.95, 1.56, 0.44)
form(tweed, -0.75, 0.05, 8, 0.72); form(wrap, 0.15, 0.03, -10, 0.68)
put_all("wooden_stool_01", (1.0, 0.0, 0), 50, 1.0, 380)
put_all("fishermans_hat", (1.0, 0.0, 0.44), 20, 1.0, 420)
put_all("rubber_boots", (0.62, -0.12, 0), 205, 1.0, 620, only=["boots_l", "boots_r"])
close("Window_ClothesA")
form(henley, 0.8, 0.05, -8, 0.74); form(knit, -0.1, 0.03, 10, 0.68)
put_all("vintage_suitcase", (-1.0, 0.08, 0), 8, 0.95, 560, only=["case_02"])
put_all("fishermans_hat", (-1.0, 0.06, 0.535), -20, 0.95, 380)
put_all("rubber_boots", (0.35, -0.14, 0), 160, 1.0, 560, only=["boots_l", "boots_r"])
close("Window_ClothesB")
# ---- 5 the home: a chair with a cushion, a table laid for tea, vases
put_all("painted_wooden_chair_01", (-0.85, 0.02, 0), 22, 0.98, 520)
put_all("throw_pillows_01", (-0.85, 0.02, 0.46), 22, 0.74, 420, only=["pillow02"])
put_all("side_table_01", (0.1, 0.03, 0), 0, 1.05, 340)
put_all("tea_set_01", (0.02, 0.0, 0.5775), 0, 0.9, 700, only=["teapot"])
put_all("ceramic_vase_03", (0.27, 0.06, 0.5775), 0, 0.9, 260)
put_all("antique_ceramic_vase_01", (0.78, 0.04, 0), 0, 1.5, 420)
put_all("ceramic_vase_02", (1.12, -0.08, 0), 0, 1.25, 340)
put_all("brass_vase_02", (1.18, 0.14, 0), 0, 1.15, 360)
put_all("potted_plant_04", (-0.28, -0.1, 0), 0, 1.5, 900)
close("Window_Home")

# ---- one picture for all
from PIL import Image
N = 2048
sheet = np.full((N, N, 3), 90, np.uint8); spots = {}
ks = sorted(cells, key=lambda k: (k not in BIG, k)); ks = [k for k in ks if cells[k][2] > cells[k][1]]
big = [k for k in ks if k in BIG]; small = [k for k in ks if k not in BIG]
assert len(big) <= 8 and len(small) <= 32, (len(big), len(small))
for j, k in enumerate(big):
    spots[k] = (j % 4 * 512, j // 4 * 512, 512)
for j, k in enumerate(small):
    spots[k] = (j % 8 * 256, 1024 + j // 8 * 256, 256)
for k in ks:
    path, u0, u1, v0, v1 = cells[k]; x, y, s = spots[k]
    im = Image.open(path).convert("RGB"); w, h = im.size
    im = im.crop((int(u0 * w), int((1 - v1) * h), max(int(u1 * w), int(u0 * w) + 1), max(int((1 - v0) * h), int((1 - v1) * h) + 1))).resize((s - 8, s - 8), Image.LANCZOS)
    sheet[y:y + s, x:x + s] = np.pad(np.asarray(im), ((4, 4), (4, 4), (0, 0)), mode="edge")
Image.fromarray(sheet).save(ART + "Window_Displays_col.jpg", quality=90)
mat = bpy.data.materials.new("Window_Displays")
for name, bm, keys in done:
    uvl = bm.loops.layers.uv["uv"]; kl = bm.faces.layers.int["k"]
    for f in bm.faces:
        k = keys[f[kl]]; _, u0, u1, v0, v1 = cells[k]; x, y, s = spots[k]
        for l in f.loops:
            u, v = l[uvl].uv
            l[uvl].uv = ((x + 4 + (u - u0) / (u1 - u0) * (s - 8)) / N, 1 - (y + 4 + (1 - (v - v0) / (v1 - v0)) * (s - 8)) / N)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free(); me.materials.append(mat)
    me.set_sharp_from_angle(angle=math.radians(50))
    o = bpy.data.objects.new(name, me); sc.collection.objects.link(o)
    v = [q.co for q in me.vertices]
    print("RESULT", name, tris(me), "tris", [(round(min(c[a] for c in v), 2), round(max(c[a] for c in v), 2)) for a in range(3)])
for o in list(bpy.data.objects):
    if not o.name.startswith("Window_"):
        bpy.data.objects.remove(o)
bpy.ops.object.select_all(action="SELECT")
bpy.ops.export_scene.fbx(filepath=ART + "Window_Displays.fbx", use_selection=True, object_types={"MESH"}, mesh_smooth_type="FACE", bake_anim=False, add_leaf_bones=False, axis_forward="-Z", axis_up="Y", bake_space_transform=True)
