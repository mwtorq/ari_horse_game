"""Where apples hang on the orchard's trees (B2220), and the picture of an apple's skin. Takes the outermost leaves of TreeB
(Ranch/Art/Models/TreeB.fbx, the tree Eastfield Orchard is planted with) in the lower two thirds of its crown, so every apple
sits in leaves you can see, and writes their places in Unity's axes at the tree's full size. Run again after TreeB changes.

Run from unity/ with Blender's Python:  python3.11 -I Tools/world/orchard_apples.py
"""
import json, math
import bpy
import numpy as np
from PIL import Image, ImageFilter

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath="Assets/Ranch/Art/Models/TreeB.fbx")
ob = next(o for o in bpy.data.objects if o.type == "MESH")
me, M = ob.data, ob.matrix_world
cards = []
for p in me.polygons:
    if me.materials[p.material_index].name.startswith("leaf_cards"):
        cards.append(M @ p.center)
P = np.array([(c.x, c.y, c.z) for c in cards])
top = P[:, 2].max()
axis = P[:, :2].mean(0)
r = np.hypot(P[:, 0] - axis[0], P[:, 1] - axis[1])
az = np.arctan2(P[:, 1] - axis[1], P[:, 0] - axis[0])
rng = np.random.default_rng(2219)
spots = []
SIDES = 16                                                                  # a tree in fruit, seen from the grass: about forty apples on the side you see
for band in range(5):
    lo, hi = top * (0.22 + 0.13 * band), top * (0.22 + 0.13 * (band + 1))
    for k in range(SIDES):
        a0 = -math.pi + 2 * math.pi * (k + 0.5 * (band % 2)) / SIDES
        inside = (P[:, 2] >= lo) & (P[:, 2] < hi) & (np.abs((az - a0 + math.pi) % (2 * math.pi) - math.pi) < math.pi / SIDES)
        if inside.sum() < 3:
            continue
        i = np.where(inside)[0][np.argsort(-r[inside])[int(rng.integers(0, 3))]]
        out = np.array([math.cos(az[i]), math.sin(az[i])])
        x, y, z = P[i, 0] + out[0] * 0.2, P[i, 1] + out[1] * 0.2, P[i, 2] - rng.uniform(0.0, 0.3)
        spots.append([round(float(v), 3) for v in (-x, z, -y)])            # Blender to Unity
json.dump({"apples": [v for s in spots for v in s]}, open("Assets/World/Data/orchard_apples.json", "w"))
print("RESULT orchard apples", len(spots), "tree height %.1f" % top)

# The skin: two apples side by side, a red one and a yellow one with a blush; v runs from the eye (0) to the stem (1).
W, H = 256, 128
img = np.zeros((H, W, 3))
v = np.linspace(1, 0, H)[:, None]
for t, (base, blush, dot) in enumerate((((0.66, 0.11, 0.08), (0.74, 0.34, 0.12), (0.80, 0.55, 0.32)), ((0.74, 0.60, 0.20), (0.68, 0.22, 0.10), (0.78, 0.68, 0.40)))):
    u = np.arange(W // 2)[None, :] / (W // 2)
    k = np.array(Image.fromarray(np.uint8(rng.uniform(0, 255, (4, 64)))).resize((W // 2, H), Image.BICUBIC), float) / 255      # streaks from stem to eye
    k = np.clip((k - 0.45) * 2.2, 0, 1) * (0.35 if t == 0 else 0.55) + (0.5 * np.clip((v - 0.84) / 0.12, 0, 1))
    side = np.array(base) * (1 - k[..., None]) + np.array(blush) * k[..., None]
    d = np.zeros((H, W // 2)); d[rng.integers(6, H - 6, 90), rng.integers(1, W // 2 - 1, 90)] = 1
    d = np.array(Image.fromarray(np.uint8(d * 255)).filter(ImageFilter.GaussianBlur(0.8)), float) / 255 * 2.2
    side = side * (1 - np.clip(d, 0, 0.5)[..., None]) + np.array(dot) * np.clip(d, 0, 0.5)[..., None]
    side[:5] = (0.16, 0.11, 0.06); side[-4:] = (0.20, 0.14, 0.08)           # the stem's hollow and the eye
    img[:, t * W // 2:(t + 1) * W // 2] = side
Image.fromarray(np.uint8(np.clip(img, 0, 1) * 255)).save("Assets/World/Art/Textures/orchard_apple_diff.jpg", quality=92)
