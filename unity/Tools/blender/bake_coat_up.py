"""Bakes, for a horse model, how far each texel of its coat faces the sky in the standing pose, and how high on the
horse it is (B1984: form for black coats, see black_coat_form.py). Needs Blender's Python (pip bpy works).

    python3 Tools/blender/bake_coat_up.py Assets/Ranch/Art/Models/PaintHorse.fbx Tools/blender/data/paint_coat 512

Writes <out>_up.png (0 faces the ground, 128 sideways, 255 the sky) and <out>_height.png (0 where the coat has no
texel, 1 at the hooves to 255 at the ears). Both are smoothed inside the coat's own islands.
"""
import sys
import bpy
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

fbx, out, N = sys.argv[-3], sys.argv[-2], int(sys.argv[-1])
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=fbx)
S = 2 * N
up = Image.new("L", (S, S), 0)
hgt = Image.new("L", (S, S), 0)
du, dh = ImageDraw.Draw(up), ImageDraw.Draw(hgt)
faces = []
for o in bpy.context.scene.objects:
    if o.type != "MESH" or not o.data.uv_layers:
        continue
    names = [s.material.name.lower() if s.material else "" for s in o.material_slots]
    me, uv, R = o.data, o.data.uv_layers.active.data, o.matrix_world.to_3x3()
    for p in me.polygons:
        if "coat" not in (names[p.material_index] if p.material_index < len(names) else ""):
            continue
        z = sum((o.matrix_world @ me.vertices[v].co).z for v in p.vertices) / len(p.vertices)
        faces.append(((R @ p.normal).normalized().z, z, [(uv[l].uv.x * S, (1 - uv[l].uv.y) * S) for l in p.loop_indices]))
z0, z1 = min(f[1] for f in faces), max(f[1] for f in faces)
for nz, z, pts in faces:
    du.polygon(pts, fill=int(round(127.5 + 127.5 * nz)))
    dh.polygon(pts, fill=1 + int(round(254 * (z - z0) / (z1 - z0))))
cover = np.asarray(hgt, np.float32) > 0


def smooth(img, r):
    """Blurred inside the islands only: the empty sheet round them does not leak in."""
    a = np.asarray(img, np.float32) * cover
    num = np.asarray(Image.fromarray(np.uint8(a)).filter(ImageFilter.GaussianBlur(r)), np.float32)
    den = np.asarray(Image.fromarray(np.uint8(cover) * 255).filter(ImageFilter.GaussianBlur(r)), np.float32) / 255.0
    return num / np.maximum(den, 1e-3)


u = smooth(up, S / 48)
h = np.maximum(smooth(hgt, S / 160), 1.0)
# texels just outside an island take the nearest values, so a texture's own padding is covered too
grow = np.asarray(Image.fromarray(cover.astype(np.uint8) * 255).filter(ImageFilter.MaxFilter(9))) > 0
Image.fromarray(np.uint8(np.clip(np.where(grow, u, 128), 0, 255))).resize((N, N), Image.LANCZOS).save(out + "_up.png")
Image.fromarray(np.uint8(np.clip(np.where(grow, h, 0), 0, 255))).resize((N, N), Image.BILINEAR).save(out + "_height.png")
print("RESULT", out, len(faces), "faces")
