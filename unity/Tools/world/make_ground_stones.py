"""Loose stones for dry and rocky ground (B1984): a handful of stones a few centimeters across, half sunk in the ground, that
WorldGrass.cs strews over the desert's sand and red rock near the player, as it grows the grass. One picture with four kinds of
stone side by side, darker toward the foot. Made from the game's own rock pictures (see THIRD_PARTY_NOTICES.md).
Run by hand from unity/ with Blender's bpy Python: python -I Tools/world/make_ground_stones.py -- Assets/World/Art
"""
import math, os, random, sys
import bpy
import bmesh  # after bpy, which brings it
import numpy as np
from PIL import Image
from mathutils import Vector, noise

ART = os.path.abspath(sys.argv[sys.argv.index("--") + 1])
TEX = os.path.join(ART, "Textures")
W, H = 64, 128                                     # one kind of stone: as wide, and from foot to top


def band(name, x, y, tint, soft=0.55):
    a = np.asarray(Image.open(os.path.join(TEX, name)).convert("RGB").crop((x, y, x + 256, y + 512)).resize((W, H), Image.LANCZOS), np.float32)
    mean = a.mean((0, 1))
    a = (1 + (a / mean - 1) * soft) * np.array(tint, np.float32)          # the rock's own grain on the color wanted
    up = np.linspace(1, 0, H)[:, None, None]
    return a * (0.62 + 0.38 * np.clip(up / 0.4, 0, 1)) * (1.0 + 0.10 * up)          # the foot in its own shade, dust on top


SETS = {
    # the sand is (222, 191, 133) and the red rock (145, 68, 45): stones of both, a dark varnished one and a pale one
    "world_stones_red.png": [("Town/red_sandstone_diff.jpg", 40, 60, (150, 98, 72)), ("Town/rock_boulder_dry_diff.jpg", 300, 200, (186, 156, 116)),
                             ("Town/red_sandstone_diff.jpg", 500, 300, (112, 76, 60)), ("Town/town_limestone_diff.jpg", 100, 300, (202, 180, 146))],
}
for name, parts in SETS.items():
    Image.fromarray(np.hstack([band(*p) for p in parts]).clip(0, 255).astype(np.uint8)).save(os.path.join(TEX, name), optimize=True)

rnd = random.Random(5)
bpy.ops.wm.read_factory_settings(use_empty=True)
bm = bmesh.new()
uv = bm.loops.layers.uv.new("UVMap")
# x, y, half length, half width, height (m), which kind, how fine
STONES = [(0.02, 0.05, 0.095, 0.070, 0.060, 0, 2), (-0.24, 0.17, 0.060, 0.046, 0.036, 1, 1), (0.25, -0.16, 0.052, 0.040, 0.034, 2, 1),
          (-0.11, -0.25, 0.036, 0.030, 0.022, 3, 1), (0.33, 0.24, 0.030, 0.024, 0.018, 1, 1), (-0.37, -0.10, 0.026, 0.022, 0.016, 0, 1), (0.12, 0.34, 0.022, 0.020, 0.014, 3, 1)]
for k, (x, y, a, b, h, kind, fine) in enumerate(STONES):
    turn = rnd.uniform(0, math.tau)
    made = bmesh.ops.create_icosphere(bm, subdivisions=fine, radius=1.0)["verts"]
    for v in made:
        d = v.co.normalized()
        # broken faces, not a pebble: pushed toward a few flat cuts
        r = 1.0
        for c in range(9):
            n = Vector((math.sin(k * 7.1 + c * 2.4), math.cos(k * 3.3 + c * 4.1), math.sin(k * 1.7 + c * 5.9) * 0.8)).normalized()
            dot = d.dot(n)
            if dot > 0.2:
                r = min(r, (0.60 + 0.20 * math.sin(k * 2.3 + c * 1.7)) / dot)
        r = min(r, 1.0) * (1 + 0.10 * noise.noise(d * 2.1 + Vector((k * 3.7, 0, 0))))
        px, py = d.x * r * a, d.y * r * b
        v.co = Vector((x + px * math.cos(turn) - py * math.sin(turn), y + px * math.sin(turn) + py * math.cos(turn), d.z * r * h * 0.85 + h * 0.15))
    low = [f for f in {f for v in made for f in v.link_faces} if max(v.co.z for v in f.verts) < 0.0]          # what lies in the ground
    bmesh.ops.delete(bm, geom=low, context="FACES")
    for f in {f for v in made if v.is_valid for f in v.link_faces}:
        f.smooth = False
        for l in f.loops:
            p = l.vert.co
            l[uv].uv = ((kind + 0.5 + 0.40 * max(-1, min(1, ((p.x - x) + (p.y - y) * 0.6) / (a * 1.3)))) / 4, min(0.98, max(0.02, p.z / h)))
bmesh.ops.triangulate(bm, faces=bm.faces[:])
me = bpy.data.meshes.new("GroundStones")
bm.to_mesh(me)
me.materials.append(bpy.data.materials.new("ground_stones"))
ob = bpy.data.objects.new("GroundStones", me)
bpy.context.scene.collection.objects.link(ob)
ob.select_set(True)
FBX = os.path.join(ART, "Models", "GroundStones.fbx")
bpy.ops.export_scene.fbx(filepath=FBX, use_selection=True, apply_scale_options="FBX_SCALE_ALL", axis_forward="-Z", axis_up="Y", mesh_smooth_type="FACE", bake_space_transform=True,
                         add_leaf_bones=False, bake_anim=False)
print("stones:", len(me.polygons), "triangles", FBX)
