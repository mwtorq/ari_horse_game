"""Builds the ranch environment meshes and exports them as FBX for Unity.

Run: blender -b --python build_env.py -- <polyhaven_dir> <unity_art_dir>
Models face -Y (Blender front), which lands on Unity +Z with default FBX axes.
Material names are the contract with RanchSceneBuilder.cs (it assigns URP materials by name).
"""
import bpy, bmesh, math, os, random, sys
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:]
PH, ART = argv[0], argv[1]
MODELS = os.path.join(ART, "Models")
os.makedirs(MODELS, exist_ok=True)

# Per-material UV tile size in meters and whether planks run horizontally.
TILE = {"barn_red": (2.4, False), "trim_white": (1.2, False), "roof_metal": (2.0, True), "house_siding": (2.4, True),
        "roof_slate": (2.0, False), "brick": (1.2, False), "foundation": (2.0, False), "glass": (1.0, False),
        "shutter_green": (1.0, False), "porch_wood": (1.5, True), "door_dark": (1.0, False), "metal_dark": (1.0, False),
        "fence_white": (1.5, True)}


class Mesh:
    def __init__(self, name):
        self.name = name
        self.bm = bmesh.new()
        self.mats = []

    def mi(self, mat):
        if mat not in self.mats:
            self.mats.append(mat)
        return self.mats.index(mat)

    def box(self, mat, c, size, rz=0.0, ry=0.0, rx=0.0):
        r = bmesh.ops.create_cube(self.bm, size=1.0)
        m = (Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(ry, 4, 'Y') @
             Matrix.Rotation(rx, 4, 'X') @ Matrix.Diagonal((*size, 1)))
        bmesh.ops.transform(self.bm, matrix=m, verts=r["verts"])
        idx = self.mi(mat)
        for f in {f for v in r["verts"] for f in v.link_faces}:
            f.material_index = idx

    def beam(self, mat, a, b, w, h):
        """Box from point a to b with cross-section w (horizontal) x h."""
        a, b = Vector(a), Vector(b)
        d = b - a
        length = d.length
        rz = math.atan2(d.y, d.x)
        ry = -math.atan2(d.z, math.hypot(d.x, d.y))
        self.box(mat, (a + b) / 2, (length, w, h), rz=rz, ry=ry)

    def prism(self, mat, profile_xz, y0, y1):
        """Extrude a convex XZ polygon between y0 and y1."""
        idx = self.mi(mat)
        front = [self.bm.verts.new((x, y0, z)) for x, z in profile_xz]
        back = [self.bm.verts.new((x, y1, z)) for x, z in profile_xz]
        self.bm.faces.new(front[::-1]).material_index = idx
        self.bm.faces.new(back).material_index = idx
        n = len(profile_xz)
        for i in range(n):
            j = (i + 1) % n
            self.bm.faces.new((front[i], front[j], back[j], back[i])).material_index = idx

    def slab(self, mat, p0, p1, y0, y1, t):
        """Thin roof slab whose top edge runs from XZ p0 to p1, spanning y0..y1."""
        (x0, z0), (x1, z1) = p0, p1
        d = Vector((x1 - x0, 0, z1 - z0)).normalized()
        n = Vector((-d.z, 0, d.x))
        if n.z < 0:
            n = -n
        a, b = Vector((x0, 0, z0)), Vector((x1, 0, z1))
        prof = [a, b, b - n * t, a - n * t]
        self.prism(mat, [(p.x, p.z) for p in prof], y0, y1)

    def finish(self, collection=None):
        bmesh.ops.recalc_face_normals(self.bm, faces=self.bm.faces)
        uv = self.bm.loops.layers.uv.new("UVMap")
        for f in self.bm.faces:
            mat = self.mats[f.material_index]
            tile, horiz = TILE.get(mat, (1.0, False))
            n = f.normal
            for l in f.loops:
                p = l.vert.co
                if abs(n.z) > max(abs(n.x), abs(n.y)):
                    u, v = p.x, p.y
                elif abs(n.x) > abs(n.y):
                    u, v = p.y, p.z
                else:
                    u, v = p.x, p.z
                if horiz:
                    u, v = v, u
                l[uv].uv = (u / tile, v / tile)
        me = bpy.data.meshes.new(self.name)
        self.bm.to_mesh(me)
        self.bm.free()
        for m in self.mats:
            me.materials.append(bpy.data.materials.get(m) or bpy.data.materials.new(m))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        for p in me.polygons:
            p.use_smooth = False
        return ob


def export(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', use_mesh_modifiers=True,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    tris = 0
    for o in objs:
        o.data.calc_loop_triangles()
        tris += len(o.data.loop_triangles)
    print("RESULT export", name, "tris", tris)


def clear():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)


bpy.ops.wm.read_factory_settings(use_empty=True)

# ------------------------------------------------------------------ barn
W, L, WALL = 11.0, 16.0, 4.6
hw, hl = W / 2, L / 2
knee, ridge = (3.9, 7.6), 9.0
m = Mesh("Barn")
prof = [(-hw, 0.0), (hw, 0.0), (hw, WALL), (knee[0], knee[1]), (0.0, ridge), (-knee[0], knee[1]), (-hw, WALL)]
m.prism("barn_red", prof, -hl, hl)
m.box("foundation", (0, 0, -0.15), (W + 0.12, L + 0.12, 0.7))
ov, t = 0.45, 0.14
for s in (-1, 1):
    eave = (s * (hw + 0.45), WALL - 0.45 * (knee[1] - WALL) / (hw - knee[0]))
    m.slab("roof_metal", (eave[0], eave[1]), (s * knee[0], knee[1]), -hl - ov, hl + ov, t)
    m.slab("roof_metal", (s * knee[0], knee[1]), (0.0, ridge + 0.02), -hl - ov, hl + ov, t)
for y in (-hl - 0.03, hl + 0.03):
    pts = [(-hw - 0.05, WALL), (-knee[0], knee[1]), (0, ridge), (knee[0], knee[1]), (hw + 0.05, WALL)]
    for (x0, z0), (x1, z1) in zip(pts[:-1], pts[1:]):
        m.beam("trim_white", (x0, y, z0 - 0.1), (x1, y, z1 - 0.1), 0.08, 0.22)
for sx in (-1, 1):
    for sy in (-1, 1):
        m.box("trim_white", (sx * (hw - 0.06), sy * (hl - 0.06), WALL / 2), (0.2, 0.2, WALL))


def framed_x_panel(mesh, cx, y, z0, w, h, panel_mat, inset=0.04):
    mesh.box(panel_mat, (cx, y - inset, z0 + h / 2), (w, 0.08, h))
    fy = y - inset - 0.06
    tw = 0.16
    mesh.box("trim_white", (cx, fy, z0 + tw / 2), (w, 0.06, tw))
    mesh.box("trim_white", (cx, fy, z0 + h - tw / 2), (w, 0.06, tw))
    mesh.box("trim_white", (cx - w / 2 + tw / 2, fy, z0 + h / 2), (tw, 0.06, h))
    mesh.box("trim_white", (cx + w / 2 - tw / 2, fy, z0 + h / 2), (tw, 0.06, h))
    for s in (-1, 1):
        mesh.beam("trim_white", (cx - s * (w / 2 - tw), fy, z0 + tw), (cx + s * (w / 2 - tw), fy, z0 + h - tw), 0.06, tw)


for s in (-1, 1):
    framed_x_panel(m, s * 1.1, -hl, 0.0, 2.2, 4.0, "barn_red")
framed_x_panel(m, 0, -hl, 5.5, 1.6, 1.6, "barn_red")
m.box("trim_white", (0, -hl - 0.2, 4.25), (5.0, 0.12, 0.14))


def window(mesh, c, w, h, normal_axis, sgn, glass="glass", shutters=False):
    x, y, z = c
    d = 0.05
    if normal_axis == 'Y':
        mesh.box(glass, (x, y + sgn * 0.02, z), (w, 0.04, h))
        for dz in (-h / 2, h / 2):
            mesh.box("trim_white", (x, y + sgn * d, z + dz), (w + 0.2, 0.06, 0.12))
        for dx in (-w / 2, w / 2):
            mesh.box("trim_white", (x + dx, y + sgn * d, z), (0.12, 0.06, h + 0.2))
        mesh.box("trim_white", (x, y + sgn * d, z), (w, 0.05, 0.05))
        mesh.box("trim_white", (x, y + sgn * d, z), (0.05, 0.05, h))
        if shutters:
            for dx in (-1, 1):
                mesh.box("shutter_green", (x + dx * (w / 2 + 0.33), y + sgn * 0.04, z), (0.42, 0.05, h + 0.1))
    else:
        mesh.box(glass, (x + sgn * 0.02, y, z), (0.04, w, h))
        for dz in (-h / 2, h / 2):
            mesh.box("trim_white", (x + sgn * d, y, z + dz), (0.06, w + 0.2, 0.12))
        for dy in (-w / 2, w / 2):
            mesh.box("trim_white", (x + sgn * d, y + dy, z), (0.06, 0.12, h + 0.2))
        mesh.box("trim_white", (x + sgn * d, y, z), (0.05, w, 0.05))
        mesh.box("trim_white", (x + sgn * d, y, z), (0.05, 0.05, h))
        if shutters:
            for dy in (-1, 1):
                mesh.box("shutter_green", (x + sgn * 0.04, y + dy * (w / 2 + 0.33), z), (0.05, 0.42, h + 0.1))


for y in (-5.0, -1.7, 1.7, 5.0):
    window(m, (-hw, y, 2.4), 0.9, 0.9, 'X', -1)
window(m, (0, hl, 6.2), 1.2, 1.2, 'Y', 1)
# cupola
cz = ridge - 0.5
m.box("barn_red", (0, 0, cz + 0.65), (1.4, 1.4, 1.3))
for sx in (-1, 1):
    for sy in (-1, 1):
        m.box("trim_white", (sx * 0.68, sy * 0.68, cz + 0.65), (0.12, 0.12, 1.3))
for (ax, sgn) in (('X', 1), ('X', -1), ('Y', 1), ('Y', -1)):
    if ax == 'X':
        m.box("trim_white", (sgn * 0.71, 0, cz + 0.85), (0.04, 0.8, 0.6))
    else:
        m.box("trim_white", (0, sgn * 0.71, cz + 0.85), (0.8, 0.04, 0.6))
m.prism("roof_metal", [(-0.95, 0), (0.95, 0), (0, 0.9)], -0.95, 0.95)
bm = m.bm
bm.verts.ensure_lookup_table()
for v in bm.verts[-6:]:
    v.co.z += cz + 1.3
m.box("metal_dark", (0, 0, cz + 2.55), (0.04, 0.04, 0.9))
m.beam("metal_dark", (-0.45, 0, cz + 2.75), (0.45, 0, cz + 2.75), 0.03, 0.05)
m.box("metal_dark", (0.45, 0, cz + 2.75), (0.12, 0.02, 0.14), rz=0.0)
# lean-to on +X
lx0, lx1, ly0, ly1, lz_hi, lz_lo = hw, hw + 4.6, -hl + 0.6, hl - 3.0, 4.2, 3.0
m.prism("barn_red", [(lx0, 0), (lx1, 0), (lx1, lz_lo), (lx0, lz_hi)], ly0, ly1)
m.slab("roof_metal", (lx0, lz_hi + 0.05), (lx1 + 0.4, lz_lo - 0.1), ly0 - 0.35, ly1 + 0.35, 0.12)
m.box("door_dark", (lx0 + 2.3, ly0 - 0.02, 1.25), (1.6, 0.06, 2.5))
for dx in (-0.86, 0.86):
    m.box("trim_white", (lx0 + 2.3 + dx, ly0 - 0.06, 1.3), (0.12, 0.06, 2.6))
m.box("trim_white", (lx0 + 2.3, ly0 - 0.06, 2.6), (1.84, 0.06, 0.12))
for y in (-2.0, 2.0):
    window(m, (lx1, y, 1.9), 0.8, 0.8, 'X', 1)
for sy in (ly0, ly1):
    m.box("trim_white", (lx1 - 0.06, sy + (0.06 if sy == ly0 else -0.06), lz_lo / 2), (0.16, 0.16, lz_lo))
barn = m.finish()
export([barn], "Barn")
clear()

# ------------------------------------------------------------------ house
HW, HD, HWALL, HR = 10.5, 7.5, 6.2, 9.1
hw, hd = HW / 2, HD / 2
m = Mesh("House")
m.prism("house_siding", [(-hd, 0.7), (hd, 0.7), (hd, HWALL), (0, HR), (-hd, HWALL)], -hw, hw)
# the gable profile is authored in XZ; turn it so the ridge runs along X
for v in m.bm.verts:
    x, y = v.co.x, v.co.y
    v.co.x, v.co.y = y, -x
m.box("foundation", (0, 0, 0.1), (HW + 0.1, HD + 0.1, 1.2))
ov = 0.45
for s in (-1, 1):
    eave_y = s * (hd + ov)
    eave_z = HWALL - ov * (HR - HWALL) / hd
    m.slab("roof_slate", (eave_y, eave_z), (0.0, HR + 0.03), -hw - 0.3, hw + 0.3, 0.16)
bm = m.bm
bm.verts.ensure_lookup_table()
# slabs are authored in XZ; swap the last 16 verts (two slabs) into the YZ plane
for v in bm.verts[-16:]:
    x, y = v.co.x, v.co.y
    v.co.x, v.co.y = y, x
for sx in (-1, 1):
    for sy in (-1, 1):
        m.box("trim_white", (sx * (hw - 0.05), sy * (hd - 0.05), (HWALL + 0.7) / 2), (0.18, 0.18, HWALL - 0.7))
for y in (-hd - 0.02, hd + 0.02):
    m.box("trim_white", (0, y, HWALL - 0.08), (HW + 0.3, 0.06, 0.2))
for x in (-hw - 0.02, hw + 0.02):
    for s in (-1, 1):
        m.beam("trim_white", (x, s * (hd + 0.3), HWALL - 0.12 - 0.3 * (HR - HWALL) / hd), (x, 0, HR - 0.1), 0.06, 0.2)
# porch
py0, py1 = -hd - 2.4, -hd
m.box("porch_wood", (0, (py0 + py1) / 2, 0.62), (HW - 0.8, 2.4, 0.16))
m.box("foundation", (0, (py0 + py1) / 2, 0.25), (HW - 0.9, 2.3, 0.6))
m.slab("roof_slate", (py0 - 0.3, 3.15), (py1, 3.55), -hw + 0.3, hw - 0.3, 0.12)
bm = m.bm
bm.verts.ensure_lookup_table()
for v in bm.verts[-8:]:
    x, y = v.co.x, v.co.y
    v.co.x, v.co.y = y, x
m.box("trim_white", (0, py0 - 0.25, 3.05), (HW - 0.6, 0.08, 0.22))
for x in [-4.6, -2.5, -0.85, 0.85, 2.5, 4.6]:
    m.box("trim_white", (x, py0 + 0.15, 1.85), (0.2, 0.2, 2.4))
for (xa, xb) in ((-4.6, -0.85), (0.85, 4.6)):
    m.box("trim_white", ((xa + xb) / 2, py0 + 0.15, 1.6), (xb - xa, 0.08, 0.08))
    m.box("trim_white", ((xa + xb) / 2, py0 + 0.15, 0.8), (xb - xa, 0.06, 0.06))
    n = int((xb - xa) / 0.16)
    for i in range(1, n):
        m.box("trim_white", (xa + i * (xb - xa) / n, py0 + 0.15, 1.2), (0.04, 0.04, 0.8))
for i in range(3):
    m.box("porch_wood", (0, py0 - 0.3 - i * 0.3, 0.5 - i * 0.18), (1.6, 0.3, 0.12))
    m.box("foundation", (0, py0 - 0.3 - i * 0.3, 0.25 - i * 0.12), (1.6, 0.3, 0.5 - i * 0.2))
# door + windows
m.box("shutter_green", (0, -hd - 0.03, 1.85), (1.1, 0.06, 2.3))
m.box("trim_white", (0, -hd - 0.06, 3.05), (1.5, 0.06, 0.16))
for dx in (-0.65, 0.65):
    m.box("trim_white", (dx, -hd - 0.06, 1.9), (0.16, 0.06, 2.4))
for x in (-3.6, -1.9, 1.9, 3.6):
    window(m, (x, -hd, 2.4), 0.95, 1.5, 'Y', -1, shutters=True)
for x in (-3.6, -1.8, 0.0, 1.8, 3.6):
    window(m, (x, -hd, 4.7), 0.95, 1.4, 'Y', -1, shutters=True)
for x in (-3.0, 0.0, 3.0):
    window(m, (x, hd, 2.4), 0.95, 1.5, 'Y', 1)
    window(m, (x, hd, 4.7), 0.95, 1.4, 'Y', 1)
for sx in (-1, 1):
    for y in (-1.6, 1.6):
        window(m, (sx * hw, y, 2.4), 0.95, 1.5, 'X', sx, shutters=True)
        window(m, (sx * hw, y, 4.7), 0.95, 1.4, 'X', sx, shutters=True)
    window(m, (sx * hw, 0, 7.2), 0.7, 0.9, 'X', sx)
m.box("brick", (3.4, 0.6, 8.6), (0.8, 0.6, 3.6))
m.box("brick", (3.4, 0.6, 10.45), (0.95, 0.75, 0.15))
house = m.finish()
export([house], "House")
clear()

# ------------------------------------------------------------------ fences
SEG = 2.4
m = Mesh("FenceBoard")
m.box("fence_white", (0, 0, 0.55), (0.13, 0.13, 1.6))
for z in (0.45, 0.8, 1.15):
    m.box("fence_white", (SEG / 2, -0.085, z), (SEG + 0.06, 0.035, 0.14))
export([m.finish()], "FenceBoard")
clear()

m = Mesh("FencePost")
m.box("fence_white", (0, 0, 0.55), (0.13, 0.13, 1.6))
m.box("fence_white", (0, 0, 1.37), (0.16, 0.16, 0.04))
export([m.finish()], "FencePost")
clear()

GATE = 3.6
m = Mesh("FenceGate")
m.box("fence_white", (0, 0, 0.6), (0.16, 0.16, 1.7))
for z in (0.3, 0.72, 1.14):
    m.box("fence_white", (GATE / 2, -0.12, z), (GATE - 0.2, 0.04, 0.12))
for x in (0.15, GATE - 0.15):
    m.box("fence_white", (x, -0.12, 0.72), (0.1, 0.045, 1.0))
m.beam("fence_white", (0.2, -0.15, 0.3), (GATE - 0.2, -0.15, 1.14), 0.04, 0.12)
m.box("metal_dark", (0.12, -0.09, 1.0), (0.12, 0.08, 0.04))
m.box("metal_dark", (0.12, -0.09, 0.45), (0.12, 0.08, 0.04))
export([m.finish()], "FenceGate")
clear()

PSEG = 2.0
m = Mesh("FencePicket")
m.box("fence_white", (0, 0, 0.5), (0.1, 0.1, 1.2))
for z in (0.3, 0.75):
    m.box("fence_white", (PSEG / 2, -0.06, z), (PSEG, 0.03, 0.08))
n = int(PSEG / 0.14)
for i in range(n):
    x = (i + 0.5) * PSEG / n
    m.box("fence_white", (x, -0.09, 0.47), (0.075, 0.022, 0.9))
    m.beam("fence_white", (x - 0.037, -0.09, 0.92), (x, -0.09, 0.98), 0.022, 0.03)
    m.beam("fence_white", (x + 0.037, -0.09, 0.92), (x, -0.09, 0.98), 0.022, 0.03)
export([m.finish()], "FencePicket")
clear()

# ------------------------------------------------------------------ grass clumps
rng = random.Random(3)


def blades(mesh, n, radius, hmin, hmax, flower_cols=0):
    idx = mesh.mi("grass_blades")
    uv = mesh.bm.loops.layers.uv.get("UVMap") or mesh.bm.loops.layers.uv.new("UVMap")
    for b in range(n):
        a = rng.uniform(0, math.tau)
        r = radius * math.sqrt(rng.random())
        base = Vector((r * math.cos(a), r * math.sin(a), 0))
        h = rng.uniform(hmin, hmax)
        lean = Vector((math.cos(a), math.sin(a), 0)) * rng.uniform(0.06, 0.22) * h
        face_dir = rng.uniform(0, math.tau)
        side = Vector((math.cos(face_dir), math.sin(face_dir), 0))
        w = rng.uniform(0.007, 0.013)
        col = rng.randrange(4)
        u0, u1 = col / 8, (col + 1) / 8
        segs = 3
        rows = []
        for s in range(segs + 1):
            t = s / segs
            c = base + lean * (t * t) + Vector((0, 0, h * t))
            ww = w * (1 - t) + 0.002
            rows.append((mesh.bm.verts.new(c - side * ww), mesh.bm.verts.new(c + side * ww), t))
        for (a0, a1, t0), (b0, b1, t1) in zip(rows[:-1], rows[1:]):
            f = mesh.bm.faces.new((a0, a1, b1, b0))
            f.material_index = idx
            for l, (uu, vv) in zip(f.loops, ((u0, t0), (u1, t0), (u1, t1), (u0, t1))):
                l[uv].uv = (uu, vv)
        if flower_cols:
            top = rows[-1][0].co
            fc = 4 + rng.randrange(flower_cols)
            fu0, fu1 = fc / 8 + 0.01, (fc + 1) / 8 - 0.01
            ctr = mesh.bm.verts.new(top + Vector((0, 0, 0.01)))
            ring = [mesh.bm.verts.new(top + Vector((0.035 * math.cos(k * math.tau / 5), 0.035 * math.sin(k * math.tau / 5), 0.012))) for k in range(5)]
            for k in range(5):
                f = mesh.bm.faces.new((ctr, ring[k], ring[(k + 1) % 5]))
                f.material_index = idx
                for l in f.loops:
                    l[uv].uv = ((fu0 + fu1) / 2, 0.9)


for name, n, rad, hmin, hmax, fl in (("GrassClump", 16, 0.28, 0.12, 0.36, 0), ("Wildflowers", 12, 0.28, 0.16, 0.4, 3)):
    m = Mesh(name)
    blades(m, n, rad, hmin, hmax, fl)
    me = bpy.data.meshes.new(name)
    m.bm.to_mesh(me)
    m.bm.free()
    me.materials.append(bpy.data.materials.get("grass_blades") or bpy.data.materials.new("grass_blades"))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    for p in me.polygons:
        p.use_smooth = True
    export([ob], name)
    clear()


# ------------------------------------------------------------------ trees + shrub (Poly Haven, CC0)
def tree(src, out, keep, scale_leaf, leaf_ratio, branch_ratio, trunk_ratio):
    bpy.ops.import_scene.gltf(filepath=os.path.join(PH, "models", src, src + ".gltf"))
    o = [x for x in bpy.data.objects if x.type == 'MESH'][0]
    for x in list(bpy.data.objects):
        if x.type != 'MESH':
            bpy.data.objects.remove(x, do_unlink=True)
    bpy.context.view_layer.objects.active = o
    o.select_set(True)
    o.parent = None
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    bmx = bmesh.new()
    bmx.from_mesh(o.data)
    mats = [mm.name for mm in o.data.materials]
    li = [i for i, n_ in enumerate(mats) if n_.endswith("_leaves")][0]
    rr = random.Random(7)
    seen, kill = set(), []
    bmx.faces.ensure_lookup_table()
    for f in bmx.faces:
        if f.material_index != li or f.index in seen:
            continue
        stack, isl = [f], []
        seen.add(f.index)
        while stack:
            c = stack.pop()
            isl.append(c)
            for e in c.edges:
                for g in e.link_faces:
                    if g.index not in seen and g.material_index == li:
                        seen.add(g.index)
                        stack.append(g)
        if rr.random() < keep:
            vs = {v for fc in isl for v in fc.verts}
            cen = sum((v.co for v in vs), Vector()) / len(vs)
            for v in vs:
                v.co = cen + (v.co - cen) * scale_leaf
        else:
            kill.extend(isl)
    bmesh.ops.delete(bmx, geom=kill, context='FACES')
    bmx.to_mesh(o.data)
    bmx.free()
    bpy.ops.object.mode_set(mode='EDIT')
    bpy.ops.mesh.separate(type='MATERIAL')
    bpy.ops.object.mode_set(mode='OBJECT')
    parts = [x for x in bpy.data.objects if x.type == 'MESH']
    for p in parts:
        mn = p.data.materials[0].name
        ratio = leaf_ratio if mn.endswith("_leaves") else branch_ratio if mn.endswith("_branches") else trunk_ratio
        d = p.modifiers.new("d", 'DECIMATE')
        d.ratio = ratio
        bpy.context.view_layer.objects.active = p
        bpy.ops.object.modifier_apply(modifier="d")
        base = mn.replace(src, "").strip("_") or "bark"
        p.data.materials[0].name = f"{out.lower()}_{base}"
    bpy.ops.object.select_all(action='DESELECT')
    for p in parts:
        p.select_set(True)
    bpy.context.view_layer.objects.active = parts[0]
    bpy.ops.object.join()
    t = bpy.context.object
    t.name = out
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    export([t], out)
    clear()
    for mm in list(bpy.data.materials):
        bpy.data.materials.remove(mm)


tree("island_tree_02", "Tree02", 0.42, 1.9, 0.14, 0.10, 0.25)
tree("island_tree_01", "Tree01", 0.36, 1.9, 0.14, 0.08, 0.25)
tree("island_tree_02", "Tree02Far", 0.16, 2.4, 0.1, 0.03, 0.1)
tree("island_tree_01", "Tree01Far", 0.14, 2.5, 0.1, 0.025, 0.1)

bpy.ops.import_scene.gltf(filepath=os.path.join(PH, "models", "shrub_04", "shrub_04.gltf"))
o = [x for x in bpy.data.objects if x.type == 'MESH'][0]
o.parent = None
bpy.context.view_layer.objects.active = o
o.select_set(True)
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
d = o.modifiers.new("d", 'DECIMATE')
d.ratio = 0.25
bpy.ops.object.modifier_apply(modifier="d")
o.data.materials[0].name = "shrub"
o.name = "Shrub"
export([o], "Shrub")
