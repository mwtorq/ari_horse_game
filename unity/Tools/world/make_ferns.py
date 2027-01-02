"""Sword ferns for the woods' floor (B1984): the fronds of Poly Haven's scanned "fern_02" (CC0) on one small picture, and the plant
of ten arching fronds that WorldGrass.cs grows in drifts on ground that is mostly forest floor.
Run by hand from unity/ with Blender's bpy Python; <downloads> holds fern_02_diff_1k.jpg and fern_02_alpha_1k.png:
python -I Tools/world/make_ferns.py -- <downloads> Assets/World/Art
"""
import os, random, sys
import bpy
import numpy as np
from PIL import Image
from scipy import ndimage as ni

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fern_art import plant  # noqa: E402

SRC, ART = [os.path.abspath(a) for a in sys.argv[sys.argv.index("--") + 1:][:2]]
PNG, FBX = os.path.join(ART, "Textures", "world_fern_atlas.png"), os.path.join(ART, "Models", "WoodFern.fbx")
color = np.asarray(Image.open(os.path.join(SRC, "fern_02_diff_1k.jpg")).convert("RGB"), np.float32)
clear = np.asarray(Image.open(os.path.join(SRC, "fern_02_alpha_1k.png")).convert("L"), np.float32)
lab, n = ni.label(ni.binary_dilation(clear > 90, iterations=2))
whole = [(b, k + 1) for k, b in enumerate(ni.find_objects(lab)) if (b[0].stop - b[0].start) > 250 and (lab[b] == k + 1).sum() > 9000]
boxes = sorted(whole, key=lambda q: q[0][1].start)
# two rows of four, each from foot to tip: the grass shader (Ranch/Tuft) darkens the foot of every row
W, H = 128, 256
sheet = np.zeros((2 * H, 4 * W, 4), np.float32)
order = [boxes[k % len(boxes)] for k in range(8)]
for k, (b, own) in enumerate(order):
    c, a = color[b], clear[b]
    a = np.where(lab[b] == own, a, 0)
    cols = np.arange(a.shape[1])
    on = a > 90
    left = np.array([cols[r].min() if r.any() else a.shape[1] / 2 for r in on], np.float32)
    right = np.array([cols[r].max() if r.any() else a.shape[1] / 2 for r in on], np.float32)
    room = 5                                                                      # the scan's stray bars stick out past the leaves above and below them
    left, right = ni.percentile_filter(left, 35, 45) - room, ni.percentile_filter(right, 65, 45) + room
    a = np.where((cols[None] >= left[:, None]) & (cols[None] <= right[:, None]), a, 0)
    solid = a > 200
    near = ni.distance_transform_edt(~solid, return_distances=False, return_indices=True)
    c = np.where(solid[..., None], c, c[near[0], near[1]])                        # no brown or dark rim round a leaf
    if k >= len(boxes):
        c, a = c[:, ::-1], a[:, ::-1]
    px = np.dstack([c, a]).clip(0, 255).astype(np.uint8)
    w = min(W - 8, round(px.shape[1] * (H - 6) / px.shape[0] * 1.35))             # fuller than the slim scan, as a wood fern is
    small = np.asarray(Image.fromarray(px).resize((w, H - 6), Image.LANCZOS), np.float32)
    x, y = k % 4 * W + (W - w) // 2, k // 4 * H + 3
    sheet[y:y + H - 6, x:x + w] = small
solid = sheet[..., 3] > 128
near = ni.distance_transform_edt(~solid, return_distances=False, return_indices=True)
rgb = sheet[near[0], near[1], :3]
gray = rgb @ np.array([0.3, 0.59, 0.11], np.float32)
rgb = (gray[..., None] + (rgb - gray[..., None]) * 0.92) * 1.32 * np.array([0.94, 1.0, 1.02], np.float32)      # a little cooler and lighter than the scan, which has its own shade in it
sheet[..., :3] = rgb
sheet[..., 3] = np.clip((sheet[..., 3] - 40) * 1.5, 0, 255)
Image.fromarray(sheet.clip(0, 255).astype(np.uint8)).save(PNG, optimize=True)

bpy.ops.wm.read_factory_settings(use_empty=True)
V, F, U, N = plant(random.Random(11))
me = bpy.data.meshes.new("WoodFern")
me.from_pydata([tuple(v) for v in V], [], F)
uv = me.uv_layers.new(name="UVMap")
for l in me.loops:
    uv.data[l.index].uv = U[l.vertex_index]
me.normals_split_custom_set([tuple(N[l.vertex_index]) for l in me.loops])
me.materials.append(bpy.data.materials.new("wood_fern"))
ob = bpy.data.objects.new("WoodFern", me)
bpy.context.scene.collection.objects.link(ob)
ob.select_set(True)
bpy.ops.export_scene.fbx(filepath=FBX, use_selection=True, apply_scale_options="FBX_SCALE_ALL", axis_forward="-Z", axis_up="Y", mesh_smooth_type="OFF", bake_space_transform=True,
                         add_leaf_bones=False, bake_anim=False)
print("ferns:", len(boxes), "fronds found,", len(F) * 2, "triangles a plant;", PNG, FBX)
