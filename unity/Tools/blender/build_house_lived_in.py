"""The things that make the ranch house look lived in (B2151): a tablecloth that covers the table, a bowl of apples, two
paintings, brown leather on the sofa, a wall clock you can read, and clean painted walls.

Run after build_house_props.py: python3 -I build_house_lived_in.py -- <unity_art_dir> <unity_data_dir> [<still A> <still B>]
Pictures (House/Textures): house_paint_diff.jpg (wall and ceiling paint: pale, so the color comes from the material's
tint), table_cloth_diff.jpg, linen_diff.jpg, sofa_02_brown_diff.jpg, wall_clock_walnut_diff.jpg, and, when two stills of the game are given,
painting_a_diff.jpg and painting_b_diff.jpg (the stills brushed over like oil paintings).
Models: H_dining_table.fbx gets its new cloth in place of the one that slid half off; H_fruit_bowl.fbx from the bowl and
the apple; H_painting_a.fbx and H_painting_b.fbx from the picture frame. Safe to run twice.
"""
import bpy, bmesh, json, math, os, sys
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image, ImageFilter

argv = sys.argv[sys.argv.index("--") + 1:]
ART, DATA = argv[0], argv[1]
STILLS = argv[2:4]
TEX = os.path.join(ART, "House", "Textures")
MODELS = os.path.join(ART, "Models")
T = lambda n: os.path.join(TEX, n)
load = lambda n: np.asarray(Image.open(T(n)).convert("RGB"), np.float32)


def save(n, a):
    Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).save(T(n), quality=90)
    print("RESULT picture", n, [round(float(x)) for x in np.clip(a, 0, 255).mean((0, 1))])


# ------------------------------------------------------------------ pictures
# The wall picture is raw gray plaster (141 of 255): tinted, every room came out the color of wet cement. House paint throws
# back over half the light; the plaster's trowel marks stay, at a third of their strength.
p = load("plastered_wall_04_diff.jpg")
g = p.mean(2)
save("house_paint_diff.jpg", 208 + (g - g.mean())[..., None] * 0.45 + np.array([1.5, 0.5, -2.0]))

c = load("fabric_pattern_05_diff.jpg")
save("table_cloth_diff.jpg", 255 * (c / 255) ** 0.55 * np.array([1.07, 1.03, 1.05]))
# Plain linen for the curtains: one square of that cloth between its blue lines, mirrored so it tiles.
q = c[int(c.shape[0] * 0.04):int(c.shape[0] * 0.30), int(c.shape[1] * 0.04):int(c.shape[1] * 0.30)]
q = np.concatenate([np.concatenate([q, q[:, ::-1]], 1), np.concatenate([q[::-1], q[::-1, ::-1]], 1)], 0)
save("linen_diff.jpg", np.array([222, 214, 198]) + (q.mean(2) - q.mean())[..., None] * 0.8)

s = load("sofa_02_0_diff.jpg")
lum = s.mean(2)
wood = np.clip((s[..., 0] - s[..., 2] - 14) / 14, 0, 1)
wood = np.asarray(Image.fromarray((wood * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2)), np.float32)[..., None] / 255
v = 30 + 78 * np.clip(lum / 46, 0, 1.3) ** 0.6                       # worn brown leather, its creases and seams kept
save("sofa_02_brown_diff.jpg", s * wood + (1 - wood) * v[..., None] * np.array([1.16, 0.80, 0.56]))

k = load("wall_clock_0_diff.jpg")
blue = np.clip((k[..., 2] - k[..., 0] - 3) / 10, 0, 1)
blue[:, :int(k.shape[1] * 0.545)] = 0                                # the face stays white
kl = k.mean(2)
k = k * (1 - blue[..., None]) + blue[..., None] * (kl / 200)[..., None] * np.array([104, 66, 40])
h, w = k.shape[:2]
y0, y1, x0, x1 = int(h * 0.595), int(h * 0.645), int(w * 0.243), int(w * 0.305)      # the maker's name
k[y0:y1, x0:x1] = k[y0:y1, x0 - 8:x0 - 7].mean(0)
save("wall_clock_walnut_diff.jpg", k)


def oil(path, out, crop):
    """A still of the game brushed over like an oil painting (Kuwahara filter: each point takes the flattest of the four
    patches around it), laid where the frame's canvas reads its picture (u 0.007 to 0.993, v 0.199 to 0.777)."""
    im = Image.open(path).convert("RGB")
    W, H = im.size
    im = im.crop([int(a * b) for a, b in zip(crop, (W, H, W, H))]).resize((504, 296), Image.LANCZOS)
    a = np.asarray(im, np.float32)
    r = 4
    a = np.pad(a, ((r, r), (r, r), (0, 0)), "edge")
    box = lambda m: np.asarray(np.cumsum(np.cumsum(np.pad(m, ((1, 0), (1, 0), (0, 0))), 0, dtype=np.float64), 1, dtype=np.float64))
    S1, S2 = box(a), box(a * a)
    n = r + 1
    mean = (S1[n:, n:] - S1[:-n, n:] - S1[n:, :-n] + S1[:-n, :-n]) / n ** 2
    var = ((S2[n:, n:] - S2[:-n, n:] - S2[n:, :-n] + S2[:-n, :-n]) / n ** 2 - mean ** 2).sum(2)
    q = [(0, 0), (0, r), (r, 0), (r, r)]
    hh, ww = 296, 504
    vs = np.stack([var[i:i + hh, j:j + ww] for i, j in q])
    ms = np.stack([mean[i:i + hh, j:j + ww] for i, j in q])
    b = np.take_along_axis(ms, vs.argmin(0)[None, ..., None], 0)[0]
    gray = b.mean(2, keepdims=True)
    b = (gray + (b - gray) * 0.72) * np.array([0.90, 0.85, 0.74])      # old varnish
    full = np.zeros((512, 512, 3), np.float32) + b.mean((0, 1))
    full[114:410, 4:508] = b
    save(out, full)


if len(STILLS) == 2:
    oil(STILLS[0], "painting_a_diff.jpg", (0.05, 0.05, 0.95, 0.98))
    oil(STILLS[1], "painting_b_diff.jpg", (0.05, 0.05, 0.95, 0.98))

# ------------------------------------------------------------------ materials
mp = os.path.join(ART, "House", "props_materials.json")
specs = {m["name"]: m for m in json.load(open(mp))["materials"]}


def spec(name, base, smooth, color=(1.0, 1.0, 1.0), normal="", like=None, **more):
    m = dict(specs[like]) if like else {"metallicGloss": "", "occlusion": "", "metallic": 0.0, "cull": "back", "alphaClip": 0.0,
                                        "instancing": False, "alpha": 1.0}
    m.update({"name": name, "base": "House/Textures/" + base if base else "", "normal": normal or m.get("normal", ""), "color": list(color), "smoothness": smooth})
    m.update(more)
    specs[name] = m


spec("hp_sofa_02_0", "sofa_02_brown_diff.jpg", 0.36, like="hp_sofa_02_0")
spec("hp_wall_clock_0", "wall_clock_walnut_diff.jpg", 0.3, like="hp_wall_clock_0", metallic=0.0)
spec("hp_wall_clock_1", "", 0.85, (0.8, 0.8, 0.8), like="hp_wall_clock_1", alpha=0.05)          # the glass was a white veil
spec("hp_mantel_clock_01_1", "", 0.85, (0.8, 0.8, 0.8), like="hp_mantel_clock_01_1", normal=" ", alpha=0.05)             # its glass hid the face
specs["hp_mantel_clock_01_1"]["normal"] = ""
spec("hp_table_cloth", "table_cloth_diff.jpg", 0.04, normal="House/Textures/fabric_pattern_05_nor.jpg", cull="off")
# The chandelier's panes were a picture of dark glass, solid: a black lump over the table. Frosted glass, lit from inside.
spec("hp_lantern_chandelier_01_1", "", 0.4, (0.95, 0.88, 0.72), like="hp_lantern_chandelier_01_1", normal=" ", alpha=0.62, emission=[0.95, 0.74, 0.45])
specs["hp_lantern_chandelier_01_1"]["normal"] = ""
spec("hp_lantern_chandelier_01_2", "", 0.5, (0.95, 0.88, 0.7), like="hp_lantern_chandelier_01_2", emission=[1.7, 1.35, 0.9])
for x in "ab":
    spec("hp_painting_" + x, f"painting_{x}_diff.jpg", 0.28)
for x in ("hp_hanging_picture_frame_02_0", "hp_hanging_picture_frame_02_2"):
    specs.pop(x, None)
with open(mp, "w") as f:
    json.dump({"materials": list(specs.values())}, f, indent=1)

# ------------------------------------------------------------------ models
sizes = {i["model"]: i["size"] for i in json.load(open(os.path.join(DATA, "house_props.json")))["items"]}


def start():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def bring(path):
    old = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=path)
    ob = next(o for o in bpy.data.objects if o not in old and o.type == 'MESH')
    ob.data.transform(ob.matrix_world)
    ob.matrix_world = Matrix.Identity(4)
    return ob


def material(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def out(obs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in obs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = obs[0]
    if len(obs) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = ob.data.name = name
    co = np.array([v.co[:] for v in ob.data.vertices])
    sizes[name] = [round(float(x), 3) for x in co.max(0) - co.min(0)]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    ob.data.calc_loop_triangles()
    print("RESULT model", name, len(ob.data.loop_triangles), "triangles, size", sizes[name])


def loose_parts(bm):
    seen, parts = set(), []
    for v in bm.verts:
        if v in seen:
            continue
        st, part = [v], []
        seen.add(v)
        while st:
            a = st.pop()
            part.append(a)
            for e in a.link_edges:
                b = e.other_vert(a)
                if b not in seen:
                    seen.add(b)
                    st.append(b)
        parts.append(part)
    return parts


# The table: its own cloth (the part that stands above the top) goes, a laid one comes.
start()
table = bring(os.path.join(MODELS, "H_dining_table.fbx"))
bm = bmesh.new()
bm.from_mesh(table.data)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
parts = loose_parts(bm)
legs = [q for q in parts if min(v.co.z for v in q) < 0.1]
bmesh.ops.delete(bm, geom=[v for q in parts if q not in legs for v in q], context='VERTS')
lo = [min(v.co[i] for v in bm.verts) for i in range(3)]
hi = [max(v.co[i] for v in bm.verts) for i in range(3)]
shift = Vector((-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2, -lo[2]))
for v in bm.verts:
    v.co += shift
bm.to_mesh(table.data)
hx, hy, top = (hi[0] - lo[0]) / 2, (hi[1] - lo[1]) / 2, hi[2] - lo[2]
HANG, STEP = 0.235, 0.042
cx, cy = hx + HANG, hy + HANG
# Rows are closer together at the table's edge, where the cloth bends.
def rows(half, edge):
    flat = np.linspace(-edge, edge, max(2, int(round(2 * edge / 0.11))) + 1)
    fall = edge + np.array([0.008, 0.022, 0.06, 0.1, 0.145, 0.19, half - edge])
    return np.concatenate([-fall[::-1], flat, fall])


def fine(a, step):
    """The fall's folds run round the table, so rows along its edge need points close together too."""
    r = []
    for p, q in zip(a[:-1], a[1:]):
        r += list(np.linspace(p, q, max(1, int(math.ceil((q - p) / step))) + 1)[:-1])
    return np.array(r + [a[-1]])


xs, ys = fine(rows(cx, hx), STEP), fine(rows(cy, hy), STEP)
bm = bmesh.new()
uv = bm.loops.layers.uv.new("UVMap")
grid, flat = {}, {}
for i, x in enumerate(xs):
    for j, y in enumerate(ys):
        ex, ey = max(-hx, min(hx, x)), max(-hy, min(hy, y))
        dx, dy = x - ex, y - ey
        d = math.hypot(dx, dy)
        along = (ex + hx) * (1 if dy else 0) + (ey + hy) * (1 if dx else 0) + math.atan2(dy, dx) * 0.10 * (d > 0)
        z = top + 0.004 + 0.0012 * math.sin(x * 9 + 1) * math.sin(y * 7)
        if d > 0:
            ux, uy = dx / d, dy / d
            full = min(1.0, d / HANG)
            fold = math.sin(along * 2 * math.pi / 0.235 + 1.1 * math.sin(along * 3.1)) * 0.016 * full ** 1.3
            fold += math.sin(along * 2 * math.pi / 0.51 + 0.7) * 0.010 * full
            off = 0.008 + 0.030 * full + fold
            if d < 0.03:
                off = 0.008 * d / 0.022 if d < 0.022 else off
            corner = (abs(ux) * abs(uy)) * 2
            off += corner * 0.03 * full                                  # the corners stand out a little
            drop = math.sqrt(max(0.0, d * d - min(off, d) ** 2)) if d > 0.022 else d * 0.45
            x1, y1, z = ex + ux * off, ey + uy * off, top + 0.004 - drop
        else:
            x1, y1 = x, y
        grid[i, j] = bm.verts.new((x1, y1, z))
        flat[grid[i, j]] = (x / 0.75, y / 0.75)
for i in range(len(xs) - 1):
    for j in range(len(ys) - 1):
        f = bm.faces.new((grid[i, j], grid[i + 1, j], grid[i + 1, j + 1], grid[i, j + 1]))
        f.smooth = True
        for l in f.loops:
            l[uv].uv = flat[l.vert]
me = bpy.data.meshes.new("cloth")
bm.to_mesh(me)
me.materials.append(material("hp_table_cloth"))
cloth = bpy.data.objects.new("cloth", me)
bpy.context.scene.collection.objects.link(cloth)
table.data.uv_layers.active.name = "UVMap"
# The flat middle of the cloth needs no small squares.
dec = cloth.modifiers.new("d", 'DECIMATE')
dec.decimate_type = 'COLLAPSE'
dec.ratio = 0.42
bpy.context.view_layer.objects.active = cloth
bpy.ops.object.modifier_apply(modifier="d")
out([table, cloth], "H_dining_table")

raw = lambda n: os.path.join(MODELS, n + ".fbx")
if os.path.exists(raw("H_wooden_bowl_01")):
    start()
    bowl = bring(raw("H_wooden_bowl_01"))
    obs = [bowl]
    for a, r, z, tilt in ((0.3, 0.056, 0.026, 0.5), (1.9, 0.058, 0.026, -0.7), (3.4, 0.055, 0.027, 0.4), (4.9, 0.057, 0.026, 0.9), (0.9, 0.012, 0.088, 0.35)):
        ap = bring(raw("H_food_apple_01"))
        ap.data.transform(Matrix.Translation((math.cos(a) * r, math.sin(a) * r, z)) @ Matrix.Translation((0, 0, 0.04)) @ Matrix.Rotation(a * 2.3, 4, 'Z')
                          @ Matrix.Rotation(tilt, 4, 'X') @ Matrix.Scale(0.84, 4) @ Matrix.Translation((0, 0, -0.04)))
        obs.append(ap)
    for o in obs:
        for m in o.data.materials:
            m.name = m.name.split(".")[0]
    for o in obs[2:]:
        o.data.materials[0] = obs[1].data.materials[0]
    out(obs, "H_fruit_bowl")
if os.path.exists(raw("H_hanging_picture_frame_02")):
    for x in "ab":
        start()
        fr = bring(raw("H_hanging_picture_frame_02"))
        names = [m.name for m in fr.data.materials]
        bm = bmesh.new()
        bm.from_mesh(fr.data)
        bmesh.ops.delete(bm, geom=[f for f in bm.faces if names[f.material_index].endswith("02_2")], context='FACES')      # its glass
        bm.to_mesh(fr.data)
        fr.data.materials[names.index("hp_hanging_picture_frame_02_0")] = material("hp_painting_" + x)
        bpy.ops.object.select_all(action='DESELECT')
        fr.select_set(True)
        bpy.context.view_layer.objects.active = fr
        bpy.ops.object.material_slot_remove_unused()
        out([fr], "H_painting_" + x)
for n in ("H_wooden_bowl_01", "H_food_apple_01", "H_hanging_picture_frame_02"):                    # only needed to make the two above
    sizes.pop(n, None)
    if os.path.exists(raw(n)):
        os.remove(raw(n))
with open(os.path.join(DATA, "house_props.json"), "w") as f:
    json.dump({"items": [{"model": a, "size": b} for a, b in sizes.items()]}, f, indent=1)
