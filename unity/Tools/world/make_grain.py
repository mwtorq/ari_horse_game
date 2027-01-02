"""Ripe wheat for the gold fields (B1984): a picture of two stands of it, drawn from modeled stalks, ears and dry leaves, and
the tuft of three crossing cards that WorldGrass.cs sets close together over every wheat field.
Run by hand from unity/ with Blender's bpy Python:
python -I Tools/world/make_grain.py -- Assets/World/Art
"""
import math, os, random, sys
import bpy
from mathutils import Vector
import numpy as np

ART = os.path.abspath(sys.argv[sys.argv.index("--") + 1])
PNG, FBX = os.path.join(ART, "Textures", "world_grain_atlas.png"), os.path.join(ART, "Models", "FieldGrain.fbx")
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
rnd = random.Random(1872)
lin = lambda c: tuple(v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4 for v in c)


class Shape:
    def __init__(self):
        self.v, self.f, self.c = [], [], []

    def tube(self, pts, radii, color, sides=5):
        base = len(self.v)
        for n, (p, r) in enumerate(zip(pts, radii)):
            d = (pts[min(n + 1, len(pts) - 1)] - pts[max(n - 1, 0)]).normalized()
            a = d.cross(Vector((0.3, 1, 0.1))).normalized()
            b = d.cross(a)
            self.v += [p + (a * math.cos(t) + b * math.sin(t)) * r for t in (math.tau * k / sides for k in range(sides))]
        for n in range(len(pts) - 1):
            for k in range(sides):
                self.f.append((base + n * sides + k, base + n * sides + (k + 1) % sides, base + (n + 1) * sides + (k + 1) % sides, base + (n + 1) * sides + k))
                self.c.append(color(n / (len(pts) - 1)) if callable(color) else color)

    def grain(self, at, along, out, size, color):
        """One husk: a pointed drop lying close along the ear."""
        d = (along + out * 0.55).normalized()
        self.tube([at - d * size * 0.15, at + d * size * 0.2, at + d * size * 0.6, at + d * size * 1.05], [size * 0.10, size * 0.31, size * 0.25, size * 0.03], color, 6)

    def blade(self, pts, widths, color):
        base = len(self.v)
        for p, w in zip(pts, widths):
            self.v += [p - Vector((w, 0, 0)), p + Vector((w, 0, 0))]
        for n in range(len(pts) - 1):
            self.f.append((base + 2 * n, base + 2 * n + 1, base + 2 * n + 3, base + 2 * n + 2))
            self.c.append(color)


def tone(c, k):
    return tuple(min(1.0, v * k) for v in c)


STRAW, EAR, LEAF, FOOT = (0.79, 0.70, 0.46), (0.80, 0.68, 0.43), (0.74, 0.66, 0.45), (0.42, 0.38, 0.23)
s = Shape()
for tile in range(2):
    left = tile * 1.06
    for n in range(128):
        u = 2 * (n + rnd.random()) / 128 - 1
        u *= 0.62 + 0.38 * abs(u) ** 0.7                                                                                # thinner toward its sides, which would stand as straight cuts
        x, y = left + 0.5 + 0.40 * u, rnd.uniform(-0.2, 0.2)
        tall = rnd.gauss(0.81, 0.055) - 0.13 * abs(u) ** 3
        lean, k = Vector((rnd.gauss(0.075 * u * abs(u), 0.05), rnd.gauss(0, 0.05), 0)), rnd.uniform(0.84, 1.12)
        nod = rnd.choice([-1, 1]) * rnd.uniform(0.15, 1.25)                                                                 # how far the ripe ear hangs over
        pts = [Vector((x, y, 0)) + lean * (t ** 1.8) + Vector((0, 0, tall * t)) for t in np.linspace(0, 0.94, 13).tolist()]
        stem = lambda t, k=k: tone(tuple(a + (b - a) * min(1, t * 1.9) for a, b in zip(FOOT, STRAW)), k)
        s.tube(pts, np.linspace(0.0026, 0.0015, 13).tolist(), stem, 4)
        p, d, side = pts[-1].copy(), (pts[-1] - pts[-2]).normalized(), Vector((1, 0, 0))
        rows = rnd.randint(9, 12)
        for r in range(rows):
            d = (d + Vector((nod * 0.115, 0, -abs(nod) * 0.035 * r / rows * 3))).normalized()
            q = p + d * 0.0078
            out = Vector((d.z, 0, -d.x))
            big = 0.0125 * (0.72 + 0.5 * math.sin(math.pi * (r + 1.2) / (rows + 1.2)))
            for g in (-1, 1):
                s.grain(q, d, out * g, big, tone(EAR, k * rnd.uniform(0.86, 1.12)))
                s.grain(q, d, Vector((0, -1, 0)) + out * g * 0.35, big * 0.9, tone(EAR, k * rnd.uniform(0.95, 1.18)))
                tip = q + (d + out * g * 0.3).normalized() * rnd.uniform(0.035, 0.065)
                s.tube([q + d * big * 0.9, tip], [0.0007, 0.0004], tone((0.88, 0.75, 0.46), k), 3)
            p = q
        for _ in range(rnd.choice([1, 2, 2, 3])):                                                                            # dry leaves, curled over
            t = rnd.uniform(0.18, 0.78)
            a, g, w = Vector((x, y - 0.004, 0)) + lean * (t ** 1.8) + Vector((0, 0, tall * t)), rnd.choice([-1, 1]), rnd.uniform(0.0028, 0.0052)
            reach, up = rnd.uniform(0.06, 0.15), rnd.uniform(0.02, 0.07)
            s.blade([a + Vector((g * reach * u, -0.02 * u, up * math.sin(u * 2.4) - 0.10 * u * u * rnd.uniform(0.6, 1.3))) for u in (0, 0.25, 0.5, 0.75, 1)],
                    [w * 0.7, w, w * 0.85, w * 0.55, w * 0.1], tone(tuple(a_ + (b_ - a_) * min(1, t * 1.7) for a_, b_ in zip(FOOT, LEAF)), k * rnd.uniform(0.85, 1.05)))
me = bpy.data.meshes.new("wheat")
me.from_pydata(s.v, [], s.f)
col = me.color_attributes.new("c", "FLOAT_COLOR", "CORNER")
data = np.ones((len(me.loops), 4), np.float32)
at = 0
for f, c in zip(s.f, s.c):
    data[at:at + len(f), :3] = lin(c)
    at += len(f)
col.data.foreach_set("color", data.ravel())
ob = bpy.data.objects.new("wheat", me)
sc.collection.objects.link(ob)
m = bpy.data.materials.new("w")
m.use_nodes = True
b = m.node_tree.nodes["Principled BSDF"]
b.inputs["Roughness"].default_value = 0.85
b.inputs["Specular IOR Level"].default_value = 0.15
v = m.node_tree.nodes.new("ShaderNodeVertexColor")
v.layer_name = "c"
m.node_tree.links.new(v.outputs["Color"], b.inputs["Base Color"])
me.materials.append(m)
w = bpy.data.worlds.new("w")
w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (1, 1, 1, 1)
w.node_tree.nodes["Background"].inputs[1].default_value = 0.72
sc.world = w
sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", "SUN"))
sun.data.energy, sun.data.angle = 1.5, 0.9
sun.rotation_euler = (0.75, 0.15, 0.1)
sc.collection.objects.link(sun)
TALL = 1.03
cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
cam.data.type, cam.data.ortho_scale = "ORTHO", 2.06
cam.location, cam.rotation_euler = (1.03 - 0.015, -4, TALL / 2), (math.pi / 2, 0, 0)
sc.collection.objects.link(cam)
sc.camera = cam
r = sc.render
r.engine, sc.cycles.samples, sc.cycles.use_denoising, sc.cycles.max_bounces = "CYCLES", 40, False, 4
r.film_transparent, r.resolution_x, r.resolution_y = True, 1024, 512
r.image_settings.file_format, r.image_settings.color_mode = "PNG", "RGBA"
sc.view_settings.view_transform = "Standard"
r.filepath = PNG
bpy.ops.render.render(write_still=True)

# color under the clear parts, so that no dark rim shows where the picture is drawn small
from PIL import Image
from scipy import ndimage as ni
im = np.asarray(Image.open(PNG).convert("RGBA")).astype(np.float32)
solid = im[..., 3] > 200
near = ni.distance_transform_edt(~solid, return_distances=False, return_indices=True)
im[..., :3] = np.where(solid[..., None], im[..., :3], im[near[0], near[1], :3])
im[..., 3] = np.clip((im[..., 3] - 30) * 1.5, 0, 255)
Image.fromarray(im.astype(np.uint8)).save(PNG, optimize=True)

bpy.ops.wm.read_factory_settings(use_empty=True)
rnd = random.Random(5)
V, F, U = [], [], []
for n, (turn, tile) in enumerate(((0.1, 0), (1.15, 1), (2.2, 0))):
    d = Vector((math.cos(turn), math.sin(turn), 0))
    off = Vector((-d.y, d.x, 0)) * rnd.uniform(-0.12, 0.12)
    side = Vector((-d.y, d.x, 0)) * rnd.uniform(-0.07, 0.07)
    half, high = 0.5, rnd.uniform(0.94, 1.04)
    V += [off - d * half, off + d * half, off + d * half + side + Vector((0, 0, high)), off - d * half + side + Vector((0, 0, high))]
    F.append((4 * n, 4 * n + 1, 4 * n + 2, 4 * n + 3))
    u0 = (tile * 1.06 + 0.02 + 0.015) / 2.06
    u1 = u0 + 0.955 / 2.06
    U += [(u0, 0.004), (u1, 0.004), (u1, 0.996), (u0, 0.996)]
me = bpy.data.meshes.new("FieldGrain")
me.from_pydata(V, [], F)
uv = me.uv_layers.new(name="UVMap")
for l in me.loops:
    uv.data[l.index].uv = U[l.vertex_index]
me.normals_split_custom_set([(0, 0, 1)] * len(me.loops))
me.materials.append(bpy.data.materials.new("field_grain"))
ob = bpy.data.objects.new("FieldGrain", me)
bpy.context.scene.collection.objects.link(ob)
ob.select_set(True)
bpy.ops.export_scene.fbx(filepath=FBX, use_selection=True, apply_scale_options="FBX_SCALE_ALL", axis_forward="-Z", axis_up="Y", mesh_smooth_type="OFF", bake_space_transform=True,
                         add_leaf_bones=False, bake_anim=False)
print("grain:", len(s.f), "faces drawn;", PNG, FBX)
