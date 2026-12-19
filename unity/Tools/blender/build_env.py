"""Builds the ranch environment meshes and exports them as FBX for Unity.

Run: blender -b --python build_env.py -- <unity_art_dir>     (or: python3 build_env.py -- <unity_art_dir> with the bpy wheel)
Trees, shrubs and ground tufts are generated here (trunk tubes, a dark canopy core and alpha-tested leaf cards that
use the atlases from derive_art.py), so the script needs no downloaded models.
Models face -Y (Blender front), which lands on Unity +Z with default FBX axes.
Material names are the contract with RanchSceneBuilder.cs (it assigns URP materials by name).
"""
import bpy, bmesh, math, os, random, sys
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:]
ART = argv[-1]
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
        prof = [a + n * t, b + n * t, b, a]      # the slab sits on top of the wall/gable volume, never inside it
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
# The barn is a shell you can walk and ride into: walls with thickness, an open doorway in the front gable
# (the sliding doors stand open to either side), a center aisle and three stalls down each side.
T = 0.16                       # wall thickness
DW, DH = 2.2, 4.0              # doorway half width and height
FL = 0.2                       # floor height above the ground
m.prism("barn_red", prof, hl - T, hl)                                               # back gable
m.prism("barn_red", [(-hw, DH), (hw, DH), (hw, WALL), (knee[0], knee[1]), (0.0, ridge), (-knee[0], knee[1]), (-hw, WALL)],
        -hl, -hl + T)                                                               # front gable over the door
for s in (-1, 1):
    m.box("barn_red", (s * (hw + DW) / 2, -hl + T / 2, DH / 2), (hw - DW, T, DH))   # front, beside the door
    m.box("barn_red", (s * (hw - T / 2), 0, WALL / 2), (T, L, WALL))                # side walls
    m.box("porch_wood", (s * (hw - T - 0.015), 0, WALL / 2), (0.03, L - 2 * T, WALL))   # raw board lining inside
m.box("porch_wood", (0, hl - T - 0.015, WALL / 2), (W - 2 * T, 0.03, WALL))
m.box("foundation", (0, 0, -0.15), (W + 0.12, L + 0.12, 0.7))
m.beam("foundation", (0, -hl - 1.9, -0.06), (0, -hl + 0.05, FL - 0.045), 2 * DW, 0.09)   # ramp up to the floor

# Stalls: plank partitions and fronts, posts, and a hinged gate standing open into each stall.
STALL_Y = (-6.0, -2.0, 2.0)                     # start of each stall along the aisle; each is 4 m long
STALL_D = hw - T - DW                           # depth from the aisle to the wall
stalls, gates = [], []
for s in (-1, 1):
    for y0 in STALL_Y + (STALL_Y[-1] + 4.0,):
        m.box("porch_wood", (s * (DW + STALL_D / 2), y0, FL + 0.75), (STALL_D, 0.08, 1.5))          # partition
        m.box("porch_wood", (s * DW, y0, FL + 1.15), (0.16, 0.16, 2.3))                             # aisle post
        for z in (1.72, 1.96, 2.2):
            m.box("metal_dark", (s * (DW + STALL_D / 2), y0, FL + z), (STALL_D, 0.03, 0.03))        # bars above
    for y0 in STALL_Y:
        gate_y = y0 + 1.5                                                                           # hinge post
        m.box("porch_wood", (s * DW, gate_y, FL + 1.15), (0.14, 0.14, 2.3))
        m.box("porch_wood", (s * DW, (gate_y + y0 + 4.0) / 2, FL + 0.7), (0.08, y0 + 4.0 - gate_y, 1.4))   # front wall
        for z in (1.62, 1.86, 2.1):
            m.box("metal_dark", (s * DW, (gate_y + y0 + 4.0) / 2, FL + z), (0.03, y0 + 4.0 - gate_y, 0.03))
        # The gate is its own model (StallGate.fbx, below) so it can swing: the builder hangs one on each hinge post.
        gates.append({"x": round(s * DW, 3), "y": round(gate_y - 0.07, 3), "z": FL, "side": s})
        stalls.append({"x": round(s * (DW + STALL_D / 2), 3), "y": round(y0 + 2.2, 3), "z": FL})
# Inside detail: straw bedding and a hung water bucket in every stall, tie beams overhead, and a storage bay
# across the back (stacked bales, feed barrels, a tack board with pegs, fork and broom).
def round_part(mesh, mat, c, r_bottom, r_top, depth, sides=12):
    r = bmesh.ops.create_cone(mesh.bm, cap_ends=True, segments=sides, radius1=r_bottom, radius2=r_top, depth=depth)
    bmesh.ops.translate(mesh.bm, verts=r["verts"], vec=Vector(c))
    idx = mesh.mi(mat)
    for f in {f for v in r["verts"] for f in v.link_faces}:
        f.material_index = idx

_rb = random.Random(7)
for s in (-1, 1):
    for y0 in STALL_Y:
        cx = s * (DW + 0.06 + STALL_D / 2)
        m.box("hay", (cx, y0 + 2.0, FL + 0.03), (STALL_D - 0.14, 3.8, 0.06))                         # bedding
        for _ in range(4):                                                                           # banked heaps
            m.box("hay", (cx + _rb.uniform(-0.8, 0.8), y0 + _rb.uniform(1.0, 3.3), FL + _rb.uniform(0.06, 0.1)),
                  (_rb.uniform(0.9, 1.6), _rb.uniform(0.8, 1.4), 0.08), rz=_rb.uniform(0, 3.1),
                  ry=_rb.uniform(-0.03, 0.03))
        bx, by = s * (hw - T - 0.24), y0 + 3.55                                                      # water bucket
        round_part(m, "trough_rim", (bx, by, FL + 0.95), 0.125, 0.155, 0.27)
        round_part(m, "trough_water", (bx, by, FL + 1.082), 0.14, 0.14, 0.01)
        m.box("metal_dark", (s * (hw - T - 0.06), by, FL + 1.12), (0.06, 0.04, 0.05))                # wall hook
for y in (-6.0, -2.0, 2.0, 6.0):
    m.box("porch_wood", (0, y, WALL - 0.14), (W - 2 * T, 0.2, 0.26))                                # tie beams
    for s in (-1, 1):
        m.beam("porch_wood", (s * (hw - T), y, WALL - 1.1), (s * (hw - T - 1.0), y, WALL - 0.2), 0.14, 0.14)   # knee braces
BL_, BW_, BH_ = 1.0, 0.46, 0.36
for i, (bx, by, lvl, turn) in enumerate([(-4.75, 7.5, 0, 0), (-3.7, 7.52, 0, 0), (-4.7, 7.0, 0, 0), (-3.66, 7.02, 0, 0),
                                         (-4.72, 7.5, 1, 0), (-3.68, 7.5, 1, 0), (-4.2, 7.02, 1, 0), (-4.3, 7.48, 2, 0),
                                         (-2.75, 7.3, 0, 1)]):
    rz = (math.pi / 2 if turn else 0.0) + _rb.uniform(-0.06, 0.06)
    c = Vector((bx, by, FL + BH_ / 2 + lvl * BH_))
    m.box("hay", c, (BL_, BW_, BH_), rz=rz)
    for off in (-0.28, 0.28):
        m.box("hay_twine", c + Matrix.Rotation(rz, 3, 'Z') @ Vector((off, 0, 0)), (0.012, BW_ + 0.012, BH_ + 0.012), rz=rz)
for bx in (3.0, 3.75):                                                                               # feed barrels, lidded
    round_part(m, "trough_rim", (bx, 7.35, FL + 0.42), 0.27, 0.3, 0.84, sides=16)
    round_part(m, "metal_dark", (bx, 7.35, FL + 0.855), 0.32, 0.32, 0.03, sides=16)
m.box("porch_wood", (4.5, hl - T - 0.05, FL + 1.75), (1.3, 0.04, 0.2))                               # tack board
for dx in (-0.45, 0.0, 0.45):
    m.box("metal_dark", (4.5 + dx, hl - T - 0.12, FL + 1.75), (0.03, 0.12, 0.03))
    m.box("door_dark", (4.5 + dx, hl - T - 0.15, FL + 1.38), (0.035, 0.02, 0.75))                    # hanging lead ropes
m.beam("porch_wood", (1.6, 7.45, FL), (1.75, 7.8, FL + 1.6), 0.035, 0.035)                           # hay fork
for dx in (-0.07, 0.0, 0.07):
    m.beam("metal_dark", (1.6 + dx, 7.45, FL), (1.6 + dx * 1.2, 7.33, FL + 0.3), 0.012, 0.012)
m.beam("porch_wood", (1.1, 7.4, FL + 0.08), (1.2, 7.8, FL + 1.5), 0.03, 0.03)                        # broom
m.box("hay", (1.1, 7.38, FL + 0.08), (0.34, 0.07, 0.16))
import json as _json
with open(os.path.join(ART, "..", "Data", "barn.json"), "w") as f:
    _json.dump({"floor": FL, "door": [0.0, -hl], "stalls": stalls, "gates": gates}, f, indent=1)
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




def gambrel_z(x):
    ax = abs(x)
    if ax <= knee[0]:
        return ridge + (knee[1] - ridge) * ax / knee[0]
    return knee[1] + (WALL - knee[1]) * (ax - knee[0]) / (hw - knee[0])


# board-and-batten relief: real geometry so the siding catches light instead of reading as a flat red card
BAT = 0.42
x = -hw + BAT / 2
while x < hw:
    top = gambrel_z(x) - 0.12
    for y in (-hl, hl):
        low = DH if y < 0 and abs(x) < DW else 0.0                  # nothing across the open doorway
        m.box("barn_red", (x, y + (-0.02 if y < 0 else 0.02), (top + low) / 2), (0.07, 0.05, top - low))
    x += BAT
y = -hl + BAT / 2
while y < hl:
    m.box("barn_red", (-hw - 0.02, y, WALL / 2), (0.05, 0.07, WALL))
    y += BAT
for s in (-1, 1):
    framed_x_panel(m, s * (DW + 1.15), -hl - 0.06, 0.0, 2.2, 4.0, "barn_red")      # sliding doors, open
framed_x_panel(m, 0, -hl, 5.5, 1.6, 1.6, "barn_red")
m.box("trim_white", (0, -hl - 0.2, 4.25), (9.2, 0.12, 0.14))                     # door track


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
y = ly0 + BAT / 2
while y < ly1:
    m.box("barn_red", (lx1 + 0.02, y, lz_lo / 2), (0.05, 0.07, lz_lo))
    y += BAT
x = lx0 + BAT / 2
while x < lx1:
    top = lz_hi + (lz_lo - lz_hi) * (x - lx0) / (lx1 - lx0) - 0.1
    m.box("barn_red", (x, ly0 - 0.02, top / 2), (0.07, 0.05, top))
    x += BAT
for sy in (ly0, ly1):
    m.box("trim_white", (lx1 - 0.06, sy + (0.06 if sy == ly0 else -0.06), lz_lo / 2), (0.16, 0.16, lz_lo))
barn = m.finish()
export([barn], "Barn")
clear()

# Stall gate: a framed, braced leaf on two strap hinges. The hinge is at the origin and the closed leaf runs
# along -Y (Unity +Z) across the stall opening; RanchGate swings it about the hinge.
g = Mesh("StallGate")
g0, g1 = 0.08, 1.36                                   # leaf start and end along the opening
for z in (0.32, 1.38):
    g.box("porch_wood", (0, -(g0 + g1) / 2, z), (0.05, g1 - g0, 0.12))
for gy_ in (g0 + 0.06, g1 - 0.06):
    g.box("porch_wood", (0, -gy_, 0.85), (0.05, 0.12, 1.18))
g.box("porch_wood", (0.03, -(g0 + g1) / 2, 0.85), (0.03, g1 - g0 - 0.2, 0.96))                      # boards
g.beam("porch_wood", (-0.03, -(g0 + 0.1), 0.36), (-0.03, -(g1 - 0.1), 1.34), 0.04, 0.1)             # brace
for z in (0.45, 1.25):
    g.box("metal_dark", (-0.035, -(g0 + 0.14), z), (0.02, 0.4, 0.05))                               # strap hinges
g.box("metal_dark", (-0.04, -(g1 - 0.1), 0.95), (0.03, 0.16, 0.04))                                 # latch
export([g.finish()], "StallGate")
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
# one-story side wing on -X with its own gable roof
wx0, wx1, wd, wwall, wridge = -hw - 3.6, -hw, 2.6, 3.3, 4.7
m.box("house_siding", ((wx0 + wx1) / 2, 0.4, (0.7 + wwall) / 2), (wx1 - wx0, wd * 2, wwall - 0.7))
m.box("foundation", ((wx0 + wx1) / 2, 0.4, 0.1), (wx1 - wx0 + 0.1, wd * 2 + 0.1, 1.2))
for s in (-1, 1):
    m.beam("roof_slate", ((wx0 + wx1) / 2 - 0.15, 0.4 + s * (wd + 0.35), wwall - 0.2), ((wx0 + wx1) / 2 - 0.15, 0.4, wridge), wx1 - wx0 + 0.3, 0.14)
m.prism("house_siding", [(0.4 - wd, wwall), (0.4 + wd, wwall), (0.4, wridge - 0.1)], wx0 + 0.02, wx0 + 0.12)
bm = m.bm
bm.verts.ensure_lookup_table()
for v in bm.verts[-6:]:
    x, y = v.co.x, v.co.y
    v.co.x, v.co.y = y, x
window(m, (wx0, 0.4, 2.3), 0.9, 1.3, 'X', -1, shutters=True)
window(m, ((wx0 + wx1) / 2, 0.4 - wd, 2.3), 0.9, 1.3, 'Y', -1, shutters=True)
for sy in (-1, 1):
    m.box("trim_white", (wx0 + 0.05, 0.4 + sy * (wd - 0.05), (wwall + 0.7) / 2), (0.16, 0.16, wwall - 0.7))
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

# ------------------------------------------------------------------ generated foliage
class Raw:
    """Vertex/face lists with explicit UVs and normals (the box-projected Mesh class would overwrite them)."""

    def __init__(self, name):
        self.name, self.v, self.n, self.f, self.uv, self.mi, self.mats = name, [], [], [], [], [], []

    def mat(self, name):
        if name not in self.mats:
            self.mats.append(name)
        return self.mats.index(name)

    def quad(self, mat, pts, normals, uvs):
        b = len(self.v)
        self.v += [tuple(p) for p in pts]
        self.n += [tuple(n) for n in normals]
        self.f.append((b, b + 1, b + 2, b + 3))
        self.uv.append(list(uvs))
        self.mi.append(self.mat(mat))

    def tube(self, mat, pts, radii, sides, vscale=1.4):
        idx = self.mat(mat)
        rings, dist = [], 0.0
        ref = Vector((0.31, 0.95, 0.07)).normalized()
        for k, p in enumerate(pts):
            d = (pts[min(k + 1, len(pts) - 1)] - pts[max(k - 1, 0)]).normalized()
            u = d.cross(ref).normalized()
            w = d.cross(u).normalized()
            if k:
                dist += (p - pts[k - 1]).length
            b = len(self.v)
            for i in range(sides + 1):
                a = i / sides * math.tau
                nrm = u * math.cos(a) + w * math.sin(a)
                self.v.append(tuple(p + nrm * radii[k]))
                self.n.append(tuple(nrm))
            rings.append((b, dist))
        for (b0, d0), (b1, d1) in zip(rings[:-1], rings[1:]):
            for i in range(sides):
                self.f.append((b0 + i, b0 + i + 1, b1 + i + 1, b1 + i))
                u0, u1 = i / sides * 2, (i + 1) / sides * 2
                self.uv.append([(u0, d0 / vscale), (u1, d0 / vscale), (u1, d1 / vscale), (u0, d1 / vscale)])
                self.mi.append(idx)

    def blob(self, mat, center, radius, squash=1.0, seed=0):
        """Lumpy low-poly ball: the shaded core that keeps sky from showing through the leaf cards."""
        idx = self.mat(mat)
        bmx = bmesh.new()
        bmesh.ops.create_icosphere(bmx, subdivisions=1, radius=1.0)
        r_ = random.Random(seed)
        b = len(self.v)
        for vert in bmx.verts:
            d = vert.co.normalized()
            k = radius * r_.uniform(0.82, 1.12)
            self.v.append((center[0] + d.x * k, center[1] + d.y * k, center[2] + d.z * k * squash))
            self.n.append(tuple(d))
        for face in bmx.faces:
            self.f.append(tuple(b + vv.index for vv in face.verts))
            self.uv.append([(0.5, 0.5)] * len(face.verts))
            self.mi.append(idx)
        bmx.free()

    def finish(self):
        me = bpy.data.meshes.new(self.name)
        me.from_pydata(self.v, [], self.f)
        uvl = me.uv_layers.new(name="UVMap")
        loop_n = []
        li = 0
        for poly, uvs, mi in zip(me.polygons, self.uv, self.mi):
            poly.material_index = mi
            poly.use_smooth = True
            for k, vi in enumerate(poly.vertices):
                uvl.data[li].uv = uvs[k]
                loop_n.append(self.n[vi])
                li += 1
        me.normals_split_custom_set(loop_n)
        for m_ in self.mats:
            me.materials.append(bpy.data.materials.get(m_) or bpy.data.materials.new(m_))
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        print("RESULT mesh", self.name, "tris", sum(len(f) - 2 for f in self.f))
        return ob


def export_raw(raw):
    ob = raw.finish()
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, raw.name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='OFF', use_mesh_modifiers=False,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    clear()


def atlas_uv(tile, cols, rows, inset=0.004):
    c, r = tile % cols, tile // cols
    u0, u1 = c / cols + inset, (c + 1) / cols - inset
    v1, v0 = 1 - r / rows - inset, 1 - (r + 1) / rows + inset
    return [(u0, v0), (u1, v0), (u1, v1), (u0, v1)]


def rand_dir(r_):
    z = r_.uniform(-1, 1)
    a = r_.uniform(0, math.tau)
    s_ = math.sqrt(1 - z * z)
    return Vector((s_ * math.cos(a), s_ * math.sin(a), z))


def leaf_card(raw, mat, r_, center, out, crown_c, size, tiles, tilt=0.6, up_bias=0.3, mass_c=None):
    """One alpha-tested leaf cluster. The quad faces roughly outward. Its shading normal follows the leaf mass
    it belongs to (mass_c) more than the whole crown, so each mass has its own lit top and shaded underside
    and the tree reads as boughs, not as one ball."""
    n = (out + rand_dir(r_) * tilt).normalized()
    a = n.cross(Vector((0, 0, 1)))
    if a.length < 1e-3:
        a = Vector((1, 0, 0))
    a.normalize()
    b = n.cross(a).normalized()
    roll = r_.uniform(0, math.tau)
    a, b = a * math.cos(roll) + b * math.sin(roll), b * math.cos(roll) - a * math.sin(roll)
    h = size / 2
    pts = [center - a * h - b * h, center + a * h - b * h, center + a * h + b * h, center - a * h + b * h]
    if mass_c is None:
        normals = [((p - crown_c).normalized() * 0.7 + out * 0.3 + Vector((0, 0, up_bias))).normalized() for p in pts]
    else:
        normals = [((p - mass_c).normalized() * 0.62 + (p - crown_c).normalized() * 0.3 + out * 0.2 +
                    Vector((0, 0, up_bias * 0.5))).normalized() for p in pts]
    raw.quad(mat, pts, normals, atlas_uv(r_.choice(tiles), 2, 2))


def canopy(raw, r_, mat, puffs, cards, size, crown_c, flat_bottom=None, core=0.74, squash=1.0, open_under=None):
    """Leaf cards over a set of (center, radius) masses. squash flattens each mass; open_under leaves the
    underside of each mass bare below that fraction of its radius, so limbs and shade show from below."""
    total = sum(r * r for _, r in puffs)
    for i, (c, r) in enumerate(puffs):
        if core:
            raw.blob("canopy_core", c, r * core, 0.9 * squash, seed=r_.randrange(1 << 30))
        want = max(6, int(cards * r * r / total))
        made = tries = 0
        while made < want and tries < want * 12:
            tries += 1
            d = rand_dir(r_)
            if open_under is not None and d.z < -open_under:
                continue
            p = c + Vector((d.x, d.y, d.z * squash)) * r * r_.uniform(0.74, 1.16)
            if flat_bottom is not None and p.z < flat_bottom:
                continue
            if any((Vector((p.x - c2.x, p.y - c2.y, (p.z - c2.z) / squash))).length < r2 * 0.7
                   for j, (c2, r2) in enumerate(puffs) if j != i):
                continue
            leaf_card(raw, mat, r_, p, d, crown_c, size * r_.uniform(0.75, 1.3), (0, 1, 2, 3),
                      mass_c=c if squash != 1.0 or open_under is not None else None)
            made += 1


def bough(a, b, lift, n=5):
    """Points along a limb from a to b that sags out and then turns up toward its leaves."""
    mid = a.lerp(b, 0.55) + Vector((0, 0, -lift * 0.35))
    return [a.lerp(mid, t).lerp(mid.lerp(b, t), t) for t in [k / (n - 1) for k in range(n)]]


def make_tree(name, seed, height, crown_r, crown_h, trunk_r, n_puffs, cards, card, sides=8, lean=(0, 0), limbs=True):
    """Broadleaf tree built the way one grows: a trunk and leader, limbs leaving the trunk at different heights
    and compass directions, and a flattened leaf mass (plus smaller side masses) at the end of each limb.
    The crown is wider low down and uneven in outline, with gaps between the boughs."""
    r_ = random.Random(seed)
    raw = Raw(name)
    base = height - crown_h                                   # where the crown starts
    top = Vector((lean[0], lean[1], height))
    crown_c = Vector((lean[0] * 0.7, lean[1] * 0.7, base + crown_h * 0.5))
    # trunk and leader: flared root, slight sweep, thinning to the top
    tp, tr = [], []
    for k in range(9):
        t = k / 8
        sway = Vector((math.sin(t * 2.1 + seed) * 0.2, math.cos(t * 1.7 + seed) * 0.16, 0)) * trunk_r * 2.4 * t
        tp.append(Vector((top.x * t * t, top.y * t * t, (height * 0.9) * t - 0.25 * (1 - t))) + sway)
        tr.append(max(0.035, trunk_r * (1.75 - 0.75 * min(1, t * 5)) * (1 - 0.86 * t)))
    raw.tube("bark", tp, tr, sides)

    def on_trunk(z):
        t = max(0.0, min(1.0, z / (height * 0.9)))
        k = t * 8
        i = min(7, int(k))
        return tp[i].lerp(tp[i + 1], k - i), tr[i] + (tr[i + 1] - tr[i]) * (k - i)

    puffs, tubes = [], []
    n_limbs = max(4, n_puffs // 2)
    az = r_.uniform(0, math.tau)
    for i in range(n_limbs):
        f = i / max(1, n_limbs - 1)                           # 0 = lowest limb, 1 = highest
        z0 = base + crown_h * (0.02 + 0.5 * f) + r_.uniform(-0.2, 0.2)
        root, r_at = on_trunk(z0)
        az += 2.399963 + r_.uniform(-0.35, 0.35)              # golden angle keeps limbs from stacking
        reach = (crown_r * (1.0 - 0.45 * f) * r_.uniform(0.74, 1.05)) * 0.82
        rise = crown_h * (0.16 + 0.2 * f) * r_.uniform(0.8, 1.25)
        tip = root + Vector((math.cos(az) * reach, math.sin(az) * reach, rise))
        pr = crown_r * r_.uniform(0.36, 0.5) * (1.0 - 0.15 * f)
        tip.z = min(tip.z, height - pr * 0.6)
        puffs.append((tip, pr))
        limb_r = max(0.05, r_at * r_.uniform(0.5, 0.68))
        tubes.append((bough(root, tip, reach * 0.25), limb_r))
        for _ in range(2 if n_puffs < 12 else 3):             # side masses part way along the limb
            t = r_.uniform(0.35, 0.85)
            side = Vector((-math.sin(az), math.cos(az), 0)) * r_.choice((-1, 1)) * reach * r_.uniform(0.28, 0.5)
            c = root.lerp(tip, t) + side + Vector((0, 0, r_.uniform(0.1, 0.9) * pr))
            puffs.append((c, pr * r_.uniform(0.6, 0.9)))
            tubes.append((bough(root.lerp(tip, t * 0.7), c, 0.2, n=4), limb_r * 0.45))
    for i in range(7):                                         # the top and the heart of the crown, round the leader
        a = az + i * 2.399963
        k = crown_r * r_.uniform(0.15, 0.42) * (1 if i else 0)
        pr = crown_r * r_.uniform(0.34, 0.46)
        drop = pr * r_.uniform(0.75, 1.1) + (crown_h * 0.11 * (i - 2) if i > 2 else 0.0)
        lead = on_trunk(height - drop)[0]
        puffs.append((Vector((lead.x + math.cos(a) * k, lead.y + math.sin(a) * k, height - drop)), pr))
    if limbs:
        for pts, r0 in tubes:
            n = len(pts)
            raw.tube("bark", pts, [r0 * (1 - 0.82 * k / (n - 1)) + 0.02 for k in range(n)], max(5, sides - 3))
    canopy(raw, r_, "leaf_cards", puffs, cards, card, crown_c, core=0.66, squash=0.8, open_under=0.62)
    export_raw(raw)


def make_shrub(name, seed, radius, height, mat, cards):
    r_ = random.Random(seed)
    raw = Raw(name)
    c0 = Vector((0, 0, height * 0.5))
    puffs = [(Vector((0, 0, height * 0.55)), radius * 0.62)]
    for i in range(5):
        a = i / 5 * math.tau + r_.uniform(-0.3, 0.3)
        puffs.append((Vector((math.cos(a) * radius * 0.5, math.sin(a) * radius * 0.5, height * r_.uniform(0.32, 0.5))),
                      radius * r_.uniform(0.42, 0.56)))
    canopy(raw, r_, mat, puffs, cards, radius * 0.62, c0, flat_bottom=0.08)
    export_raw(raw)


def make_tuft(name, seed, width, height, tiles, quads=3, bend=0.25):
    """Crossed alpha-tested grass cards. Normals point up so tufts take the same light as the lawn under them."""
    r_ = random.Random(seed)
    raw = Raw(name)
    up = (0, 0, 1)
    for q in range(quads):
        a = q / quads * math.pi + r_.uniform(-0.2, 0.2)
        d = Vector((math.cos(a), math.sin(a), 0))
        side = Vector((-d.y, d.x, 0)) * bend * height * r_.uniform(-1, 1)
        off = Vector((r_.uniform(-0.1, 0.1), r_.uniform(-0.1, 0.1), 0)) * width
        h = height * r_.uniform(0.8, 1.1)
        w = width / 2 * r_.uniform(0.85, 1.1)
        pts = [off - d * w, off + d * w, off + d * w + side + Vector((0, 0, h)), off - d * w + side + Vector((0, 0, h))]
        c, r = tiles[q % len(tiles)] % 4, tiles[q % len(tiles)] // 4
        u0, u1, v0, v1 = c / 4 + 0.004, (c + 1) / 4 - 0.004, 1 - (r + 1) / 2 + 0.004, 1 - r / 2 - 0.004
        raw.quad("ground_tufts", pts, [up] * 4, [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
    export_raw(raw)


#          name        seed  height crownR crownH trunkR puffs cards card
make_tree("TreeHero",   3,   12.0,  6.0,   9.0,   0.37,  16,  2800, 1.2, sides=10, lean=(0.8, -0.6))
make_tree("TreeA",      11,  11.0,  5.4,   8.2,   0.48,  12,  1300, 1.5)
make_tree("TreeB",      27,  12.5,  6.0,   9.6,   0.56,  13,  1400, 1.55, lean=(-0.6, 0.3))
make_tree("TreeC",      42,  9.0,   4.8,   7.0,   0.40,  10,  1050, 1.45, lean=(0.4, -0.5))
make_tree("TreeFarA",   51,  11.0,  5.6,   7.8,   0.36,  8,   260,  3.0, sides=5, limbs=False)
make_tree("TreeFarB",   63,  9.5,   6.2,   6.4,   0.32,  8,   240,  3.1, sides=5, limbs=False)
make_shrub("ShrubGreen", 5, 1.05, 1.25, "leaf_cards", 190)
make_shrub("ShrubBloom", 8, 1.0, 1.15, "bloom_cards", 190)
make_tuft("GrassLawn", 1, 0.62, 0.17, (0, 1))
make_tuft("GrassTall", 2, 0.72, 0.36, (2, 3, 0))
make_tuft("Wildflowers", 3, 0.66, 0.44, (4, 5, 6, 7))
