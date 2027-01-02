"""Care props for the paddock: a galvanized water trough (with a separate water surface), a cast iron hand
pump on a stone pad and a stack of hay bales. Everything is generated; the hay texture is derived from the
committed CC0 dry-grass photo.

    python3 Tools/blender/build_props.py Assets/Ranch/Art
"""
import bpy, bmesh, sys, os, json, math
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hay_bales, yard_props
from mathutils import Vector, Matrix
from PIL import Image, ImageFilter

ART = sys.argv[-1]
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")


class Mesh:
    def __init__(self, name):
        self.name, self.bm, self.mats = name, bmesh.new(), []
        self.uv = self.bm.loops.layers.uv.new("UVMap")

    def mat(self, m):
        if m not in self.mats:
            self.mats.append(m)
        return self.mats.index(m)

    def quad(self, m, pts, uvs=None, smooth=False):
        f = self.bm.faces.new([self.bm.verts.new(p) for p in pts])
        f.material_index = self.mat(m)
        f.smooth = smooth
        uvs = uvs or [(0, 0), (1, 0), (1, 1), (0, 1)]
        for l, t in zip(f.loops, uvs):
            l[self.uv].uv = t
        return f

    def box(self, m, c, size, rot=0.0, tile=1.0, tilt=0.0):
        hx, hy, hz = size[0] / 2, size[1] / 2, size[2] / 2
        R = Matrix.Rotation(rot, 4, 'Z') @ Matrix.Rotation(tilt, 4, 'Y')
        P = lambda x, y, z: Vector(c) + (R @ Vector((x, y, z)))
        sx, sy, sz = size[0] / tile, size[1] / tile, size[2] / tile
        faces = [
            ([(-hx, -hy, -hz), (hx, -hy, -hz), (hx, -hy, hz), (-hx, -hy, hz)], (sx, sz)),
            ([(hx, hy, -hz), (-hx, hy, -hz), (-hx, hy, hz), (hx, hy, hz)], (sx, sz)),
            ([(hx, -hy, -hz), (hx, hy, -hz), (hx, hy, hz), (hx, -hy, hz)], (sy, sz)),
            ([(-hx, hy, -hz), (-hx, -hy, -hz), (-hx, -hy, hz), (-hx, hy, hz)], (sy, sz)),
            ([(-hx, -hy, hz), (hx, -hy, hz), (hx, hy, hz), (-hx, hy, hz)], (sx, sy)),
            ([(-hx, hy, -hz), (hx, hy, -hz), (hx, -hy, -hz), (-hx, -hy, -hz)], (sx, sy)),
        ]
        for pts, (u, v) in faces:
            self.quad(m, [P(*p) for p in pts], [(0, 0), (u, 0), (u, v), (0, v)])

    def tube(self, m, a, b, r0, r1=None, sides=14, cap=True, tile=0.5):
        """Round bar from a to b. Smooth shaded, with flat end caps."""
        r1 = r0 if r1 is None else r1
        a, b = Vector(a), Vector(b)
        axis = (b - a).normalized()
        side = axis.orthogonal().normalized()
        up = axis.cross(side)
        ring = lambda c, r, i: c + (side * math.cos(i * 2 * math.pi / sides) + up * math.sin(i * 2 * math.pi / sides)) * r
        length = (b - a).length
        for i in range(sides):
            u0, u1 = i / sides * 2 * math.pi * r0 / tile, (i + 1) / sides * 2 * math.pi * r0 / tile
            self.quad(m, [ring(a, r0, i), ring(a, r0, i + 1), ring(b, r1, i + 1), ring(b, r1, i)],
                      [(u0, 0), (u1, 0), (u1, length / tile), (u0, length / tile)], smooth=True)
        if cap:
            for c, r, flip in ((a, r0, True), (b, r1, False)):
                pts = [ring(c, r, i) for i in range(sides)]
                if flip:
                    pts.reverse()
                f = self.bm.faces.new([self.bm.verts.new(p) for p in pts])
                f.material_index = self.mat(m)
                for l in f.loops:
                    l[self.uv].uv = (0.5, 0.5)

    def finish(self):
        me = bpy.data.meshes.new(self.name)
        bmesh.ops.remove_doubles(self.bm, verts=self.bm.verts, dist=1e-5)
        self.bm.to_mesh(me)
        self.bm.free()
        for m in self.mats:
            me.materials.append(bpy.data.materials.get(m) or bpy.data.materials.new(m))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        return ob


def export(ob):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, ob.name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    sys.path.insert(0, os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "."))); import turn_faces; turn_faces.after(os.path.join(MODELS, ob.name + ".fbx"))   # no face left pointing inward (B2565)
    ob.data.calc_loop_triangles()
    print("RESULT export", ob.name, "tris", len(ob.data.loop_triangles))


def stadium(length, width, n=10):
    """Outline of an oval stock tank, counter-clockwise from above."""
    r, half = width / 2, length / 2 - width / 2
    pts = []
    for i in range(n + 1):
        a = -math.pi / 2 + math.pi * i / n
        pts.append((half + r * math.cos(a), r * math.sin(a)))
    for i in range(n + 1):
        a = math.pi / 2 + math.pi * i / n
        pts.append((-half + r * math.cos(a), r * math.sin(a)))
    return pts


bpy.ops.wm.read_factory_settings(use_empty=True)

# ---------------------------------------------------------------- water trough
L, W, H, T = 1.9, 0.78, 0.62, 0.025
m = Mesh("WaterTrough")
outer, inner = stadium(L, W), stadium(L - 2 * T, W - 2 * T)
n = len(outer)
per = 0.0
for i in range(n):
    j = (i + 1) % n
    seg = math.dist(outer[i], outer[j])
    u0, u1 = per / 0.6, (per + seg) / 0.6
    per += seg
    (x0, y0), (x1, y1) = outer[i], outer[j]
    (a0, b0), (a1, b1) = inner[i], inner[j]
    # ribbed galvanized wall outside, plain inside, rolled rim on top, floor inside
    m.quad("trough_metal", [(x0, y0, 0), (x1, y1, 0), (x1, y1, H), (x0, y0, H)], [(u0, 0), (u1, 0), (u1, H / 0.6), (u0, H / 0.6)], smooth=True)
    m.quad("trough_metal", [(a1, b1, 0.03), (a0, b0, 0.03), (a0, b0, H), (a1, b1, H)], [(u1, 0), (u0, 0), (u0, H / 0.6), (u1, H / 0.6)], smooth=True)
    rim_out = lambda p: (p[0] * 1.0 + math.copysign(0.0, p[0]), p[1])
    m.quad("trough_rim", [(x0, y0, H), (x1, y1, H), (a1, b1, H), (a0, b0, H)], [(u0, 0), (u1, 0), (u1, 0.1), (u0, 0.1)])
    m.quad("trough_metal", [(a0, b0, 0.03), (a1, b1, 0.03), (0, 0, 0.03), (0, 0, 0.03)][:3] + [(0, 0, 0.03)],
           [(u0, 0), (u1, 0), (0.5, 0.5), (0.5, 0.5)])
trough = m.finish()
yard_props.dress("WaterTrough", [trough])
export(trough)

m = Mesh("TroughWater")
for i in range(n):
    j = (i + 1) % n
    (a0, b0), (a1, b1) = inner[i], inner[j]
    f = m.bm.faces.new([m.bm.verts.new((a0, b0, 0)), m.bm.verts.new((a1, b1, 0)), m.bm.verts.new((0, 0, 0))])
    f.material_index = m.mat("trough_water")
    for l in f.loops:
        l[m.uv].uv = (l.vert.co.x, l.vert.co.y)
export(m.finish())

# ---------------------------------------------------------------- hand pump on a stone pad
m = Mesh("WaterPump")
m.box("pump_pad", (0, 0, 0.05), (0.8, 0.8, 0.1), tile=1.2)
m.tube("pump_iron", (0, 0, 0.1), (0, 0, 0.16), 0.13, 0.11)                 # base flange
m.tube("pump_iron", (0, 0, 0.16), (0, 0, 0.95), 0.07)                      # standpipe
m.tube("pump_iron", (0, 0, 0.95), (0, 0, 1.22), 0.095, 0.085)              # pump body
m.tube("pump_iron", (0, 0, 1.22), (0, 0, 1.27), 0.1, 0.06)                 # cap
m.tube("pump_iron", (0, 0.08, 1.02), (0, 0.34, 0.98), 0.04, 0.035)         # spout
m.tube("pump_iron", (0, 0.34, 0.99), (0, 0.36, 0.9), 0.035, 0.03)          # spout lip
m.tube("pump_iron", (0, 0, 1.27), (0, 0, 1.4), 0.018)                      # plunger rod
m.tube("pump_iron", (0, -0.05, 1.2), (0, -0.12, 1.34), 0.022)              # handle bracket
m.tube("pump_iron", (0, 0.03, 1.4), (0, -0.62, 1.05), 0.02, 0.016)         # handle
m.tube("pump_iron", (0, -0.62, 1.05), (0, -0.72, 0.99), 0.024, 0.024)      # hand grip
pump = m.finish()
yard_props.dress("WaterPump", [pump])
export(pump)

# ---------------------------------------------------------------- hay bales
m = Mesh("HayStack")
rng = np.random.default_rng(11)
BL, BW, BH = 1.0, 0.46, 0.36
layout = [(-0.52, 0.0, 0), (0.52, 0.03, 0), (-0.5, 0.5, 0), (0.0, 0.02, 1), (0.6, 0.6, 0, True)]
for item in layout:
    x, y, lvl = item[0], item[1], item[2]
    turned = len(item) > 3
    rot = (math.pi / 2 if turned else 0.0) + float(rng.uniform(-0.08, 0.08))
    c = (x, y, BH / 2 + lvl * BH)
    m.box("hay", c, (BL, BW, BH), rot=rot, tile=0.9)
    for off in (-0.28, 0.28):                                            # two twine bands
        R = Matrix.Rotation(rot, 4, 'Z')
        p = Vector(c) + (R @ Vector((off, 0, 0)))
        m.box("hay_twine", p, (0.012, BW + 0.012, BH + 0.012), rot=rot)
stack = m.finish()
hay_bales.bales(stack)                                                   # packed straw in place of the boxes (B1984)
export(stack)

# ---------------------------------------------------------------- practice jump
m = Mesh("JumpRail")
SPAN = 3.2
for sx in (-SPAN / 2, SPAN / 2):
    m.box("jump_white", (sx, 0, 0.75), (0.1, 0.1, 1.5), tile=1.5)                      # standard
    m.box("jump_white", (sx, 0, 0.03), (0.12, 0.9, 0.06), tile=1.5)                    # foot
    for h in (0.42, 0.72):
        m.box("pump_iron", (sx * (1 - 0.07 / (SPAN / 2)), 0, h - 0.05), (0.06, 0.14, 0.03))   # cup
for h in (0.42, 0.72):
    segs = 7
    for i in range(segs):
        x0 = -SPAN / 2 + 0.06 + (SPAN - 0.12) * i / segs
        x1 = -SPAN / 2 + 0.06 + (SPAN - 0.12) * (i + 1) / segs
        m.tube("jump_white" if i % 2 == 0 else "jump_red", (x0, 0, h), (x1, 0, h), 0.05, sides=12, cap=(i in (0, segs - 1)))
export(m.finish())

# The same jump in parts, so a rail can come down: the standards with their cups, and one pole.
m = Mesh("JumpStandards")
for sx in (-SPAN / 2, SPAN / 2):
    m.box("jump_white", (sx, 0, 0.75), (0.1, 0.1, 1.5), tile=1.5)
    m.box("jump_white", (sx, 0, 0.03), (0.12, 0.9, 0.06), tile=1.5)
    for h in (0.42, 0.72):
        m.box("pump_iron", (sx * (1 - 0.07 / (SPAN / 2)), 0, h - 0.05), (0.06, 0.14, 0.03))
export(m.finish())

m = Mesh("JumpPole")          # lies along X through its own origin
segs = 7
for i in range(segs):
    x0 = -SPAN / 2 + 0.06 + (SPAN - 0.12) * i / segs
    x1 = -SPAN / 2 + 0.06 + (SPAN - 0.12) * (i + 1) / segs
    m.tube("jump_white" if i % 2 == 0 else "jump_red", (x0, 0, 0), (x1, 0, 0), 0.05, sides=12, cap=(i in (0, segs - 1)))
export(m.finish())

# ---------------------------------------------------------------- hay texture
src = Image.open(os.path.join(TEX, "terrain_dry_src.jpg")).convert("RGB").resize((1024, 1024), Image.LANCZOS)
a = np.asarray(src).astype(np.float32) / 255.0
lum = a.mean(axis=2)
lum = (lum - lum.min()) / (lum.max() - lum.min() + 1e-6)
streak = np.asarray(Image.fromarray((rng.random((1024, 1024)) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1)).resize((1024, 1024)))
streak = np.asarray(Image.fromarray(streak).filter(ImageFilter.BoxBlur(0))).astype(np.float32) / 255.0
# stretch the noise along one axis so it reads as packed stems
stems = np.asarray(Image.fromarray((rng.random((1024, 96)) * 255).astype(np.uint8)).resize((1024, 1024), Image.BICUBIC)).astype(np.float32) / 255.0
stems = np.rot90(stems)
v = np.clip(0.55 + 0.5 * (lum - 0.5) + 0.38 * (stems - 0.5) + 0.12 * (streak - 0.5), 0, 1)
hay = np.stack([v * 0.86 + 0.08, v * 0.72 + 0.06, v * 0.38 + 0.03], axis=2)
Image.fromarray((np.clip(hay, 0, 1) * 255).astype(np.uint8)).save(os.path.join(TEX, "hay_diff.jpg"), quality=90)

mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {x["name"]: x for x in mj["materials"]}


def mat(name, **kw):
    spec = {"name": name, "base": "", "normal": "", "metallicGloss": "", "occlusion": "", "color": [1, 1, 1],
            "smoothness": 0.1, "metallic": 0.0, "cull": "back", "alphaClip": 0.0, "instancing": False}
    spec.update(kw)
    M[name] = spec


mat("trough_metal", base="Textures/corrugated_iron_diff.jpg", normal="Textures/corrugated_iron_nor.jpg",
    color=[0.9, 0.92, 0.94], smoothness=0.45, metallic=0.55)
mat("trough_rim", color=[0.62, 0.64, 0.66], smoothness=0.5, metallic=0.6)
mat("trough_water", color=[0.16, 0.24, 0.26], smoothness=0.94)
mat("pump_iron", color=[0.10, 0.17, 0.13], smoothness=0.38, metallic=0.35)
mat("pump_pad", base="Assets/World/Art/Textures/Town/town_concrete_floor_diff.jpg", color=[0.84, 0.82, 0.78], smoothness=0.1)
mat("hay", base="Textures/hay_diff.jpg", color=[1, 1, 1], smoothness=0.05)
mat("hay_twine", color=[0.85, 0.42, 0.12], smoothness=0.2)
mat("hay_bale", base="Textures/straw_bed_diff.jpg", normal="Textures/straw_bed_nor.jpg", color=[1.0, 0.95, 0.8], smoothness=0.05)
mat("bale_string", color=[0.5, 0.4, 0.27], smoothness=0.1)
mat("jump_white", base="Textures/paint_white_diff.jpg", color=[1, 1, 0.99], smoothness=0.3)
mat("jump_red", color=[0.72, 0.1, 0.09], smoothness=0.35)
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)
print("RESULT materials", len(mj["materials"]))
