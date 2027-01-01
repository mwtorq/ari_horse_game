"""Four more kinds of everyday car for the city's streets (B2170): a sedan, a hatchback, a minivan and a wagon.

Every car in town was the same SUV or the same pickup. These come from the same pack, "Generic passenger car pack" by
Comrade1280 (CC-BY 4.0, a fictional brandless design, see THIRD_PARTY_NOTICES.md), and are made the way the SUV was
(Tools/opening/build_car.py): nose to Unity +Z, wheels on y = 0, each wheel its own object on its axle, and the same
material names, so lamps, plates, glass and wheels work as on the SUV. Body pictures get the lifted shade and the road
dust of Tools/world/repaint_vehicles.py.

    /tmp/bv/bin/python -I unity/Tools/city/build_city_cars.py <pack folder> [Sedan Hatch Van Wagon]      (20 s a car)

<pack folder> is the unzipped glTF pack (scene.gltf, textures/); the original download is not in the repository.
Writes, for each kind, Assets/World/Art/Models/Vehicles/<Kind>.fbx, <Kind>Low.fbx (for far away) and <Kind>.json
(materials and sizes), and Assets/World/Art/Textures/Vehicles/<Kind>_Body_<paint>.png,
<Kind>_Body_ms.png, <Kind>_Wheel_col.jpg and <Kind>_Wheel_ms.png.
"""
import json, math, os, sys
import bpy
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [HERE, os.path.join(HERE, "..", "world")]
from build_car_drivers import heights                       # noqa: E402
import repaint_vehicles as rv                               # noqa: E402

ROOT = os.path.join(HERE, "..", "..")
MODELS = ROOT + "/Assets/World/Art/Models/Vehicles/"
TEX = ROOT + "/Assets/World/Art/Textures/Vehicles/"
KINDS = {                                                   # the pack's object, its body picture, and the paints
    "Sedan": ("Sedan Body", 5, {"silver": (150, 153, 158), "black": (28, 29, 31), "navy": (34, 46, 72), "white": (205, 205, 200)}),
    "Hatch": ("Hatchback Body", 1, {"red": (132, 30, 28), "blue": (66, 98, 132), "white": (202, 203, 200)}),
    "Van": ("minivan body", 2, {"silver": (158, 158, 154), "maroon": (88, 32, 36), "sage": (118, 136, 124)}),
    "Wagon": ("Wagon Body", 8, {"forest": (40, 62, 50), "gray": (92, 95, 99), "tan": (150, 132, 104)}),
}
SCALE = {"Sedan": 1.06, "Hatch": 1.04, "Van": 1.03, "Wagon": 1.06}      # the pack's are a little small beside the SUV and a grown person
LOW = {"Body": 0.24, "Wheel": 0.3, "Glass": 0.5}            # share of the triangles the far copy keeps
PART = {"Body": "Car_Body", "Whee": "Car_Wheel", "Optics": "Car_Optics", "Glass": "Car_Glass"}


def bounds(o):
    v = np.array([o.matrix_world @ Vector(c) for c in o.bound_box])
    return Vector(v.min(0)), Vector(v.max(0))


def chain(o):
    while o:
        yield o.name
        o = o.parent


def select(objs):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]


def join(objs, name):
    select(objs)
    if len(objs) > 1:
        bpy.ops.object.join()
    o = bpy.context.view_layer.objects.active
    o.name = o.data.name = name
    return o


def export(objs, path):
    select(objs)
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options="FBX_SCALE_ALL", bake_space_transform=True,
                             object_types={"MESH"}, mesh_smooth_type="FACE", path_mode="STRIP", embed_textures=False,
                             add_leaf_bones=False, bake_anim=False)


def tris(objs):
    return sum(len(p.vertices) - 2 for o in objs for p in o.data.polygons)


def pick(name, scale):
    """The car out of the pack, turned nose to -Y, its axles' middle at the origin, its wheels on z = 0."""
    parts = [o for o in bpy.data.objects if o.type == "MESH" and any(n.startswith(name) for n in chain(o))]
    box = [bounds(o) for o in parts]
    lo, hi = [Vector(f(b[i][j] for b in box) for j in range(3)) for i, f in ((0, min), (1, max))]
    keep = []
    for o in [o for o in bpy.data.objects if o.type == "MESH"]:
        a, b = bounds(o)
        c = (a + b) / 2
        if lo.x - 0.1 < c.x < hi.x + 0.1 and lo.y - 0.1 < c.y < hi.y + 0.1:
            keep.append(o)
    for o in keep:
        mw = o.matrix_world.copy()
        o.parent = None
        o.matrix_world = mw
    for o in list(bpy.data.objects):
        if o not in keep:
            bpy.data.objects.remove(o)
    for o in keep:
        o.data = o.data.copy()
        o.data.transform(o.matrix_world)
        o.matrix_world = Matrix()
    bpy.context.view_layer.update()
    wheels = [o for o in keep if o.data.materials[0].name.startswith("Whee")]                 # one is spelled "Wheek"
    assert len(wheels) == 4, [o.name for o in wheels]
    mids = [(bounds(w)[0] + bounds(w)[1]) / 2 for w in wheels]
    mid = sum(mids, Vector()) / 4
    _, i, j = min(((mids[i] - mids[j]).length, i, j) for i in range(4) for j in range(i + 1, 4))
    along = mid - (mids[i] + mids[j]) / 2
    along.z = 0
    along.normalize()
    # The steering wheel, seats and mirrors aside, the hood is the long low end: the roof's middle sits behind the axles' middle.
    top = [v.co for o in keep if o not in wheels for v in o.data.vertices]
    zt = max(v.z for v in top)
    roof = [v for v in top if v.z > zt - 0.12]
    back = (sum(roof, Vector()) / len(roof) - mid).dot(along)
    front = -along if back > 0 else along
    print(name, "roof is %.2f m from the middle" % back)
    turn = Matrix.Scale(scale, 4) @ Matrix.Rotation(-math.pi / 2 - math.atan2(front.y, front.x), 4, "Z")
    low = min(bounds(w)[0].z for w in wheels)
    for o in keep:
        o.data.transform(turn @ Matrix.Translation((-mid.x, -mid.y, -low)))
    bpy.context.view_layer.update()
    return keep, wheels


def smooth_map(path, out, size, soften=None):
    """URP's metallic (red) and smoothness (alpha) from a glTF metal and roughness picture."""
    a = np.asarray(Image.open(path).convert("RGB")).astype(np.int16)
    rough = a[..., 1].copy()
    if soften is not None:
        rough[soften] = 60                                  # clear coat on a car in use, as the SUV's, not a mirror
    im = np.zeros(a.shape[:2] + (4,), np.uint8)
    im[..., 0], im[..., 3] = a[..., 2], 255 - rough
    Image.fromarray(im, "RGBA").resize((size, size), Image.LANCZOS).save(out, optimize=True)


def paints(kind, number, colors, src, body, axles, arch_x):
    base = np.asarray(Image.open(src + "Body_%d_baseColor.png" % number).convert("RGB").resize((1024, 1024), Image.LANCZOS)).astype(np.float32)
    mr = np.asarray(Image.open(src + "Body_%d_metallicRoughness.png" % number).convert("RGB")).astype(np.int16)
    full = (abs(mr[..., 1] - 27) < 6) & (mr[..., 2] < 8)
    smooth_map(src + "Body_%d_metallicRoughness.png" % number, TEX + kind + "_Body_ms.png", 512, full)
    m = np.asarray(Image.fromarray((full * 255).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS)).astype(np.float32)[..., None] / 255
    lum = base.max(-1)
    gray = np.repeat(lum[..., None] * 0.8, 3, -1)
    tinted = ((lum - base.min(-1)) > 14)[..., None] & (m < 0.99)      # the old paint's color bleeding over the edge of the mask
    base = np.where(tinted, gray, base)
    ref = float(np.percentile(lum[m[..., 0] > 0.9], 90))
    shade = np.minimum(lum / ref, 1.1)
    shade = (np.where(shade < 1, np.maximum(shade, 1e-4) ** 0.5, shade) * rv.smooth(0.04, 0.26, shade))[..., None]
    rv.WHEELS[kind] = axles
    d, arch = rv.dust(kind, (1024, 1024), heights(body, axles, arch_x=arch_x))
    d = d * 0.55                                            # city streets are cleaner than the country roads the pickups drive
    for name, col in colors.items():
        out = base * (1 - m) + np.clip(np.array(col, np.float32) * shade, 0, 255) * m
        out = out * (1 - d) + np.array((126, 117, 104), np.float32) * d
        out = out * (1 - arch) + np.array((20, 19, 18), np.float32) * arch
        Image.fromarray(out.astype(np.uint8)).resize((512, 512), Image.LANCZOS).save(TEX + "%s_Body_%s.png" % (kind, name), optimize=True)
    print(kind, "paint %.0f%% of the picture, brightest paint %.0f" % (100 * full.mean(), ref))


def picture(mat):
    """The file of a material's color picture."""
    for n in mat.node_tree.nodes:
        if n.type == "TEX_IMAGE" and "baseColor" in n.image.filepath:
            return os.path.basename(n.image.filepath)


def build(kind, pack):
    name, number, colors = KINDS[kind]
    src = os.path.join(pack, "textures") + "/"
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=os.path.join(pack, "scene.gltf"))
    keep, wheels = pick(name, SCALE[kind])
    rim = picture(wheels[0].data.materials[0])
    Image.open(src + rim).convert("RGB").resize((256, 256), Image.LANCZOS).save(TEX + kind + "_Wheel_col.jpg", quality=90)
    smooth_map(src + rim.replace("baseColor", "metallicRoughness").replace(".jpeg", ".png"), TEX + kind + "_Wheel_ms.png", 256)
    new = {k: bpy.data.materials.new(v) for k, v in PART.items()}
    for o in keep:
        for i, m in enumerate(o.data.materials):
            o.data.materials[i] = next(n for k, n in new.items() if m.name.startswith(k))
    panes = [o for o in keep if o.data.materials[0].name == "Car_Glass"]
    body = join([o for o in keep if o not in wheels and o not in panes], "CarBody")
    glass = join(panes, "CarGlass")
    radius = 0
    for w in wheels:
        a, b = bounds(w)
        c = (a + b) / 2
        radius = max(radius, (b.z - a.z) / 2)
        w.data.transform(Matrix.Translation(-c))
        w.location = c
        w.name = w.data.name = "Wheel_" + ("F" if c.y < 0 else "R") + ("L" if c.x > 0 else "R")      # Blender +X is the car's left
    bpy.context.view_layer.update()
    axles = (max(-w.location.y for w in wheels), min(-w.location.y for w in wheels))
    paints(kind, number, colors, src, body, axles, min(abs(w.location.x) for w in wheels) - 0.06)
    objs = [body, glass] + wheels
    export(objs, MODELS + kind + ".fbx")
    full = tris(objs)
    a = Vector(min(bounds(o)[0][i] for o in objs) for i in range(3))
    b = Vector(max(bounds(o)[1][i] for o in objs) for i in range(3))
    # Where a driver fits: the tray that stands for the cabin's floor, and the roof over the front seat.
    dg = bpy.context.evaluated_depsgraph_get()
    glass.hide_viewport = True
    look = lambda x, y, z, d: (lambda h: h[1].z if h[0] else None)(bpy.context.scene.ray_cast(dg, Vector((x, y, z)), Vector((0, 0, d))))
    cabin = []
    for y in np.arange(-0.8, 0.81, 0.1):
        top = look(0.36, y, 3, -1)
        cabin.append((round(float(y), 1), top and round(top, 2), top and (lambda f: f and round(f, 2))(look(0.36, y, top - 0.06, -1))))
    print(kind, "cabin (y, roof, tray):", cabin)
    spec = lambda part, base, ms, **k: dict({"name": PART[part], "color": [1, 1, 1, 1], "baseMap": base, "msMap": ms, "smoothness": 1.0, "metallic": 0.0, "transparent": False}, **k)
    json.dump({"materials": [spec("Body", "%s_Body_%s.png" % (kind, next(iter(colors))), kind + "_Body_ms.png"),
                             spec("Whee", kind + "_Wheel_col.jpg", kind + "_Wheel_ms.png"),
                             spec("Optics", "Assets/Opening/Art/Textures/Car_Optics_col.jpg", "", smoothness=0.85),
                             spec("Glass", "", "", color=[0.04, 0.05, 0.05, 0.62], smoothness=0.95, transparent=True)],
               "wheelRadius": round(radius, 4), "length": round(b.y - a.y, 3), "width": round(b.x - a.x, 3), "height": round(b.z - a.z, 3),
               "credit": 'Based on "Generic passenger car pack" by Comrade1280 (sketchfab.com/comrade1280), CC-BY-4.0'},
              open(MODELS + kind + ".json", "w"), indent=1)
    # ---- the light copy, as Tools/world/build_vehicle_lods.py makes the SUV's
    glass.hide_viewport = False
    for o in objs:
        select([o])
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.mesh.remove_doubles(threshold=0.0008)
        bpy.ops.object.mode_set(mode="OBJECT")
        mod = o.modifiers.new("thin", "DECIMATE")
        mod.ratio = next(r for k, r in LOW.items() if k in o.name)
        bpy.ops.object.modifier_apply(modifier="thin")
        o.data.transform(o.matrix_world)
        o.matrix_world = Matrix()
    low = join(objs, kind + "Low")
    export([low], MODELS + kind + "Low.fbx")
    print("RESULT %s %.2f x %.2f x %.2f m, axles %.2f %.2f, wheel %.3f, %d triangles, far copy %d" % (kind, b.y - a.y, b.x - a.x, b.z - a.z, *axles, radius, full, tris([low])))


if __name__ == "__main__":
    args = [a for a in sys.argv[1:] if a != "--"]
    for k in args[1:] or KINDS:
        build(k, args[0])
