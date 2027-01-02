"""The pets' own things in the ranch house (B1718): a round bed and a bowl (one of food, one of water).

    python -I Tools/pets/build_pet_things.py -- Assets/Pets/Resources/Pets/Things

One picture, 512 px, holds the fleece, the checked rim, the glazed bowl, the food and the water, so the three
share a material. The bed is one meter across; PetHome scales it to its pet.
"""
import math
import os
import sys

import bpy
import numpy as np
from PIL import Image, ImageFilter

OUT = sys.argv[sys.argv.index("--") + 1]
N = 512
rng = np.random.default_rng(7)


def noise(w, h, blur):
    a = Image.fromarray((rng.random((h, w)) * 255).astype("uint8")).filter(ImageFilter.GaussianBlur(blur))
    a = np.asarray(a, "f4")
    return (a - a.mean()) / (a.std() + 1e-6)


def picture():
    im = np.zeros((N, N, 3), "f4")
    # Fleece: cream, in soft curls (bottom left half of the sheet, v 0 to 0.5).
    curl = noise(256, 256, 3.0) * 7 + noise(256, 256, 1.0) * 5
    im[256:, :256] = np.array([214, 202, 180]) + curl[..., None]
    # Rim: oatmeal-brown plush, clumped, with a cream seam along the inside and stitched tucks round the roll (v 0.5 to 1).
    y, x = np.mgrid[0:256, 0:512]
    # The picture goes 2.6 m round the roll and 0.35 m across it: the curls are drawn narrow so they come out round.
    plush = sum(np.asarray(Image.fromarray(noise(512, 256 // 4, b).astype("f4")).resize((512, 256), Image.BICUBIC)) * k for b, k in ((2.4, 7), (1.0, 8), (0.5, 5)))
    tuck = np.abs(((x + 32) % 64) - 32) / 32.0
    base = np.array([150, 122, 94], "f4") * (0.8 + 0.2 * np.clip(tuck * 7, 0, 1))[..., None]
    base[(y > 28) & (y < 38)] = [206, 192, 168]
    im[:256] = base + plush[..., None]
    # Bowl glaze, food, water.
    im[256:384, 256:384] = np.array([58, 88, 104]) + noise(128, 128, 6)[..., None] * 3
    food = np.zeros((128, 128, 3), "f4") + [96, 62, 38]
    for _ in range(420):
        cx, cy, r = rng.integers(0, 128), rng.integers(0, 128), rng.uniform(4, 6)
        yy, xx = np.mgrid[0:128, 0:128]
        d = np.hypot((xx - cx + 64) % 128 - 64, (yy - cy + 64) % 128 - 64)
        m = d < r
        food[m] = np.array([138, 92, 54]) * rng.uniform(0.8, 1.15) * (1 - 0.35 * (d[m] / r) ** 2)[:, None]
    im[256:384, 384:] = food
    im[384:, 256:384] = np.array([120, 146, 152]) + noise(128, 128, 9)[..., None] * 5
    im[384:, 384:] = [58, 88, 104]
    Image.fromarray(np.clip(im, 0, 255).astype("uint8")).save(os.path.join(OUT, "pet_things.jpg"), quality=90)


def lathe(name, rows, turns=40):
    """rows: (radius, height, box, share) with box (u0, v0, u1, v1) and how far along it the row is; a new part starts at None."""
    verts, faces, uvs = [], [], []
    parts, part = [], []
    for r in rows + [None]:
        if r is None:
            if part:
                parts.append(part)
            part = []
        else:
            part.append(r)
    for part in parts:
        start = len(verts)
        for rad, z, _, _ in part:
            for k in range(turns):
                a = 2 * math.pi * k / turns
                verts.append((rad * math.cos(a), rad * math.sin(a), z))
        for i in range(len(part) - 1):
            for k in range(turns):
                k2 = (k + 1) % turns
                faces.append((start + i * turns + k, start + i * turns + k2, start + (i + 1) * turns + k2, start + (i + 1) * turns + k))
                box = part[i][2]
                quad = []
                for row, kk in ((i, k), (i, k + 1), (i + 1, k + 1), (i + 1, k)):
                    rad, _, _, s = part[row]
                    u0, v0, u1, v1 = box
                    if s is None:            # seen from above: a flat cut of the box
                        big = max(p[0] for p in part)
                        a = 2 * math.pi * kk / turns
                        quad.append(((u0 + u1) / 2 + (u1 - u0) * 0.49 * rad / big * math.cos(a), (v0 + v1) / 2 + (v1 - v0) * 0.49 * rad / big * math.sin(a)))
                    else:
                        quad.append((u0 + (u1 - u0) * (kk / turns), v0 + (v1 - v0) * s))
                uvs.append(quad)
    me = bpy.data.meshes.new(name)
    me.from_pydata(verts, [], faces)
    layer = me.uv_layers.new(name="UVMap")
    for poly, quad in zip(me.polygons, uvs):
        poly.use_smooth = True
        for li, uv in zip(poly.loop_indices, quad):
            layer.data[li].uv = uv
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def out(ob):
    for o in bpy.data.objects:
        o.select_set(o == ob)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, ob.name + ".fbx"), use_selection=True, object_types={"MESH"},
                             apply_scale_options="FBX_SCALE_ALL", bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../blender"))); import turn_faces; turn_faces.after(os.path.join(OUT, ob.name + ".fbx"))   # no face left pointing inward (B2565)


def main():
    os.makedirs(OUT, exist_ok=True)
    bpy.ops.wm.read_factory_settings(use_empty=True)
    picture()
    rim, fleece = (0, 0.5, 1, 1), (0, 0, 0.5, 0.5)
    glaze, food, water = (0.5, 0.25, 0.75, 0.5), (0.75, 0.25, 1, 0.5), (0.5, 0, 0.75, 0.25)
    # Bed, one meter across: a stuffed roll all round and a flat fleece cushion 5 cm up.
    roll = []
    for i in range(13):
        a = math.radians(-100 + i * 260 / 12)
        roll.append((0.42 + 0.078 * math.cos(a), 0.075 + 0.075 * math.sin(a), rim, i / 12))
    cushion = [(0.4, 0.035, fleece, None), (0.33, 0.05, fleece, None), (0.2, 0.052, fleece, None), (0.08, 0.05, fleece, None), (0.001, 0.049, fleece, None)]
    out(lathe("PetBed", roll + [None] + cushion))
    # Bowls, 24 cm across.
    shell = [(0.105, 0.0, glaze, 0), (0.12, 0.012, glaze, 0.2), (0.108, 0.055, glaze, 0.6), (0.104, 0.062, glaze, 0.7), (0.098, 0.058, glaze, 0.8), (0.088, 0.02, glaze, 1)]
    out(lathe("PetFood", shell + [None] + [(0.094, 0.038, food, None), (0.06, 0.047, food, None), (0.03, 0.05, food, None), (0.001, 0.051, food, None)], 28))
    out(lathe("PetWater", shell + [None] + [(0.095, 0.045, water, None), (0.05, 0.045, water, None), (0.001, 0.045, water, None)], 28))
    sys.stdout.flush()
    os._exit(0)


main()
