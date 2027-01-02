"""Builds the ranch environment meshes and exports them as FBX for Unity.

Run: blender -b --python build_env.py -- <unity_art_dir>     (or: python3 build_env.py -- <unity_art_dir> with the bpy wheel)
Trees, shrubs and ground tufts are generated here (trunk tubes, a dark canopy core and alpha-tested leaf cards that
use the atlases from derive_art.py), so the script needs no downloaded models.
Models face -Y (Blender front), which lands on Unity +Z with default FBX axes.
Material names are the contract with RanchSceneBuilder.cs (it assigns URP materials by name).
"""
import bpy, bmesh, math, os, random, sys
from mathutils import Vector, Matrix
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import board_grain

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
        board_grain.grain(me)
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
# Walk-through door from the food room (the lean-to on +X) into the barn's back bay, at the end of the aisle
# ("door in food room out to stable", user, Dec 22, 2026; B480): center along the barn, half width, height.
FDY, FDW, FDH = 7.0, 0.55, 2.3


def side_wall(mat, x, thick, y0, y1, z0, z1, door):
    """A wall along the barn's side from y0 to y1; with door, an opening FDW either side of FDY up to FL + FDH."""
    if not door:
        m.box(mat, (x, (y0 + y1) / 2, (z0 + z1) / 2), (thick, y1 - y0, z1 - z0))
        return
    for a, b in ((y0, FDY - FDW), (FDY + FDW, y1)):
        if b - a > 0.01:
            m.box(mat, (x, (a + b) / 2, (z0 + z1) / 2), (thick, b - a, z1 - z0))
    top = FL + FDH
    m.box(mat, (x, FDY, (top + z1) / 2), (thick, 2 * FDW, z1 - top))


m.prism("barn_red", prof, hl - T, hl)                                               # back gable
m.prism("barn_red", [(-hw, DH), (hw, DH), (hw, WALL), (knee[0], knee[1]), (0.0, ridge), (-knee[0], knee[1]), (-hw, WALL)],
        -hl, -hl + T)                                                               # front gable over the door
for s in (-1, 1):
    m.box("barn_red", (s * (hw + DW) / 2, -hl + T / 2, DH / 2), (hw - DW, T, DH))   # front, beside the door
    side_wall("barn_red", s * (hw - T / 2), T, -hl, hl, 0.0, WALL, s > 0)                       # side walls
    side_wall("porch_wood", s * (hw - T - 0.015), 0.03, -hl + T, hl - T, 0.0, WALL, s > 0)      # raw board lining inside
# the food room door: jambs and a header through the wall, and a sill between the two floors. They stand 2 cm into the
# opening, and the sill 1 cm above the floor: flush with the wall's cut ends, the red wall flickered through the frame
# (B1840).
IN = 0.02
for dy in (-(FDW + 0.04 - IN / 2), FDW + 0.04 - IN / 2):
    m.box("porch_wood", (hw - T / 2, FDY + dy, FL + (FDH - IN) / 2), (T + 0.1, 0.08 + IN, FDH - IN))       # up to the header
m.box("porch_wood", (hw - T / 2, FDY, FL + FDH + 0.04 - IN / 2), (T + 0.1, 2 * FDW + 0.16, 0.08 + IN))
m.box("porch_wood", (hw - T / 2, FDY, FL - 0.025), (T + 0.26, 2 * FDW, 0.07))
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
        for _ in range(28):                     # the draws of the old flat mat, so the bales below stay where they were;
            _rb.random()                        # the straw itself is laid by straw_bed.py, just before the export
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
for bx in (3.0, 3.75):                                                                               # feed barrels, lidded (clear of the food room door)
    round_part(m, "trough_rim", (bx, 7.5, FL + 0.42), 0.27, 0.3, 0.84, sides=16)
    round_part(m, "metal_dark", (bx, 7.5, FL + 0.855), 0.32, 0.32, 0.03, sides=16)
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
# lean-to on +X: a walk-in tack room (front) and food room (back) with their own door (backlog B260-B262).
# Hollow walls with board lining, a plank floor, rafters under the sloped roof, a partition with an open doorway,
# and real window openings. The door leaf is its own model (Tools/blender/build_barnrooms.py) hung by the builder.
lx0, lx1, ly0, ly1, lz_hi, lz_lo = hw, hw + 4.6, -hl + 0.6, hl - 0.3, 4.2, 3.0      # back end reaches the barn's back bay (B480)
LT = 0.14                                       # lean-to wall thickness
LDX, LDW, LDH = lx0 + 2.3, 0.75, 2.45           # door center, half width, height
LPY = -0.6                                      # partition between the tack room (front) and the food room (back)
LFL = 0.12                                      # floor top


def lz(x):
    return lz_hi + (lz_lo - lz_hi) * (x - lx0) / (lx1 - lx0)


def lean_wall_y(y0, y1, x0, x1, holes=(), mat="barn_red", bottom=0.0):
    """A wall across the lean-to between y0..y1 (thickness) from x0 to x1 under the roof slope, with door holes
    (cx, half width, height) cut out of it."""
    xs = [x0]
    for cx, half, h in sorted(holes):
        xs += [cx - half, cx + half]
    xs.append(x1)
    for i in range(0, len(xs), 2):
        a, b = xs[i], xs[i + 1]
        if b - a > 0.01:
            m.prism(mat, [(a, bottom), (b, bottom), (b, lz(b)), (a, lz(a))], y0, y1)
    for cx, half, h in holes:
        a, b = cx - half, cx + half
        m.prism(mat, [(a, h), (b, h), (b, lz(b)), (a, lz(a))], y0, y1)


WIN = [(-2.0, 0.8, 1.9), (2.0, 0.8, 1.9)]       # outer-wall windows: y, size, center height
# outer wall in pieces around the two window openings
ys = [ly0]
for wy, ws, wz in WIN:
    ys += [wy - ws / 2, wy + ws / 2]
ys.append(ly1)
for i in range(0, len(ys), 2):
    m.box("barn_red", (lx1 - LT / 2, (ys[i] + ys[i + 1]) / 2, lz_lo / 2), (LT, ys[i + 1] - ys[i], lz_lo))
for wy, ws, wz in WIN:
    m.box("barn_red", (lx1 - LT / 2, wy, (wz - ws / 2) / 2), (LT, ws, wz - ws / 2))                       # below
    m.box("barn_red", (lx1 - LT / 2, wy, (wz + ws / 2 + lz_lo) / 2), (LT, ws, lz_lo - wz - ws / 2))       # above
    m.box("porch_wood", (lx1 - LT - 0.03, wy, wz - ws / 2 - 0.03), (0.12, ws + 0.1, 0.05))                 # inside sill
lean_wall_y(ly0, ly0 + LT, lx0, lx1, holes=[(LDX, LDW, LDH)])                                             # front
lean_wall_y(ly1 - LT, ly1, lx0, lx1)                                                                       # back
# partition: plank wall with an open doorway, only up to the rafters
for a, b in ((lx0, LDX - 0.55), (LDX + 0.55, lx1 - LT)):
    m.box("porch_wood", ((a + b) / 2, LPY, 1.25), (b - a, 0.06, 2.5))
m.box("porch_wood", (LDX, LPY, 2.35), (1.1, 0.06, 0.3))
for dx in (-0.58, 0.58):
    m.box("porch_wood", (LDX + dx, LPY, 1.22), (0.08, 0.1, 2.44))                                      # door jambs
# floor: concrete footing, plank deck on top
m.box("foundation", ((lx0 + lx1) / 2, (ly0 + ly1) / 2, -0.2), (lx1 - lx0 + 0.06, ly1 - ly0 + 0.06, 0.6))
px = lx0 + 0.02
while px < lx1 - LT - 0.01:                     # all the way to the outer wall: a strip of gravel showed there (B1840)
    pw = min(0.142, lx1 - LT - px)
    m.box("porch_wood", (px + pw / 2, (ly0 + ly1) / 2, LFL - 0.02), (pw, ly1 - ly0 - 2 * LT, 0.04))
    px += 0.15
# board lining inside: outer wall, front and back, and the barn's own side wall
LIN = 0.025
for i in range(0, len(ys), 2):
    m.box("porch_wood", (lx1 - LT - LIN / 2, (ys[i] + ys[i + 1]) / 2, (LFL + lz_lo) / 2), (LIN, ys[i + 1] - ys[i] - 0.02, lz_lo - LFL))
for wy, ws, wz in WIN:
    m.box("porch_wood", (lx1 - LT - LIN / 2, wy, (LFL + wz - ws / 2) / 2), (LIN, ws, wz - ws / 2 - LFL))
    m.box("porch_wood", (lx1 - LT - LIN / 2, wy, (wz + ws / 2 + lz_lo) / 2), (LIN, ws, lz_lo - wz - ws / 2))
lean_wall_y(ly0 + LT, ly0 + LT + LIN, lx0 + LIN, lx1 - LT - LIN, holes=[(LDX, LDW, LDH)], mat="porch_wood", bottom=LFL)
lean_wall_y(ly1 - LT - LIN, ly1 - LT, lx0 + LIN, lx1 - LT - LIN, mat="porch_wood", bottom=LFL)
for a, b in ((ly0 + LT, FDY - FDW), (FDY + FDW, ly1 - LT)):                                               # the barn's wall, around the door
    m.box("porch_wood", (lx0 + LIN / 2 + 0.002, (a + b) / 2, (LFL + lz_hi) / 2), (LIN, b - a, lz_hi - LFL))
m.box("porch_wood", (lx0 + LIN / 2 + 0.002, FDY, (FL + FDH + lz_hi) / 2), (LIN, 2 * FDW, lz_hi - FL - FDH))
# rafters under the roof, and a ledger along the barn wall
x0r, x1r = lx0 + 0.05, lx1 - LT
for y in [ly0 + LT + 0.1 + k * 1.2 for k in range(int((ly1 - ly0) / 1.2))]:
    m.beam("porch_wood", (x0r, y, lz(x0r) - 0.08), (x1r, y, lz(x1r) - 0.08), 0.06, 0.16)
m.box("porch_wood", (lx0 + 0.1, (ly0 + ly1) / 2, lz_hi - 0.22), (0.12, ly1 - ly0 - 2 * LT, 0.2))
m.slab("roof_metal", (lx0, lz_hi + 0.05), (lx1 + 0.4, lz_lo - 0.1), ly0 - 0.35, ly1 + 0.35, 0.12)
for dx in (-(LDW + 0.06), LDW + 0.06):
    m.box("trim_white", (LDX + dx, ly0 - 0.04, (LDH + 0.12) / 2), (0.12, 0.06, LDH + 0.12))
m.box("trim_white", (LDX, ly0 - 0.04, LDH + 0.06), (2 * LDW + 0.24, 0.06, 0.12))
for wy, ws, wz in WIN:
    window(m, (lx1, wy, wz), ws, ws, 'X', 1)
y = ly0 + BAT / 2
while y < ly1:
    if all(abs(y - wy) > ws / 2 + 0.08 for wy, ws, wz in WIN):
        m.box("barn_red", (lx1 + 0.02, y, lz_lo / 2), (0.05, 0.07, lz_lo))
    else:
        wy, ws, wz = min(WIN, key=lambda w: abs(y - w[0]))
        m.box("barn_red", (lx1 + 0.02, y, (wz - ws / 2 - 0.1) / 2), (0.05, 0.07, wz - ws / 2 - 0.1))
        m.box("barn_red", (lx1 + 0.02, y, (wz + ws / 2 + 0.1 + lz_lo) / 2), (0.05, 0.07, lz_lo - wz - ws / 2 - 0.1))
    y += BAT
x = lx0 + BAT / 2
while x < lx1:
    top = lz(x) - 0.1
    if abs(x - LDX) > LDW + 0.14:
        m.box("barn_red", (x, ly0 - 0.02, top / 2), (0.07, 0.05, top))
    else:
        m.box("barn_red", (x, ly0 - 0.02, (LDH + 0.14 + top) / 2), (0.07, 0.05, top - LDH - 0.14))
    x += BAT
for sy in (ly0, ly1):
    m.box("trim_white", (lx1 - 0.06, sy + (0.06 if sy == ly0 else -0.06), lz_lo / 2), (0.16, 0.16, lz_lo))
_lean = {"door": [LDX, ly0, LFL], "doorHalf": LDW, "doorHeight": LDH, "partition": LPY, "floor": LFL,
         "x": [lx0, lx1], "y": [ly0, ly1], "wall": LT, "roof": [lz_hi, lz_lo], "barnDoor": [hw, FDY, FDW, FDH]}
barn = m.finish()
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import straw_bed
straw_bed.lay(barn, straw_bed.barn_beds())
import stall_boards, barn_shell, hay_bales, hung_gear
stall_boards.dress(barn)
barn_shell.shell(barn)
hay_bales.bales(barn)
hung_gear.dress(barn, "Barn")                            # halters, lead ropes, hay fork and broom (B1984)
export([barn], "Barn")
with open(os.path.join(ART, "..", "Data", "barn_leanto.json"), "w") as f:
    _json.dump(_lean, f, indent=1)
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
g = g.finish()
stall_boards.dress(g)
export([g], "StallGate")
clear()

# The house (walk-in, with rooms) is built by build_house.py.

# ------------------------------------------------------------------ fences
SEG = 2.4
m = Mesh("FenceBoard")
m.box("fence_white", (0, 0, 0.55), (0.13, 0.13, 1.6))
for z in (0.45, 0.8, 1.15):
    m.box("fence_white", (SEG / 2, -0.085, z), (SEG + 0.06, 0.035, 0.14))
for v in m.bm.verts:              # a rail starts 3 mm behind the end of the one before it, so the two never flicker at the post
    if abs(v.co.x + 0.03) < 0.002 and v.co.y < -0.06:
        v.co.y += 0.003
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
    m.box("fence_white", (GATE / 2, -0.12, z), (GATE - 0.21, 0.04, 0.12))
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

    def trunk(self, mat, at, height, radius, sides, seed, vscale=1.4):
        """A tree's trunk (B1984): the old one was a smooth cone, twice as wide at the grass as at head height, and stood
        on the lawn like a traffic cone. This one is nearly straight, swells only over the last half meter, and runs out
        into uneven root ridges that go under the grass. `at` gives the middle at a share of the height."""
        r_ = random.Random(seed)
        idx = self.mat(mat)
        lobes = 3 if sides < 9 else 5
        p1, p2, p3 = (r_.uniform(0, math.tau) for _ in range(3))
        zs = [-0.25, 0.0, 0.14, 0.34, 0.7, 1.4] if sides >= 9 else [-0.25, 0.05, 0.4, 1.3]
        ts = [(z + 0.25) / (height * 0.9 + 0.25) for z in zs]
        ts += [k / 8 for k in range(1, 9) if k / 8 > ts[-1] + 0.05]

        def rad(t, a):
            z = height * 0.9 * t - 0.25 * (1 - t)
            stem = radius * (1 - 0.86 * t) * (0.8 + 0.2 * min(1, t * 3))
            ridge = 0.62 * math.cos(lobes * a + p1) + 0.38 * math.cos((lobes - 2) * a + p2)
            flare = radius * 0.5 * math.exp(-max(z + 0.05, 0) / 0.3)
            return max(0.035, stem * (1 + 0.07 * ridge * math.exp(-max(z, 0) / 2.5) + 0.03 * math.sin(a + p3 + z * 0.9)) + flare * (1 + 0.85 * ridge))

        rings, dist = [], 0.0
        for k, t in enumerate(ts):
            c = at(t)
            if k:
                dist += (c - at(ts[k - 1])).length
            b = len(self.v)
            for i in range(sides + 1):
                a = i % sides / sides * math.tau
                r, e = rad(t, a), 0.05
                out, side = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
                up = (rad(min(1, t + 0.004), a) - rad(max(0, t - 0.004), a)) / (height * 0.9 * (min(1, t + 0.004) - max(0, t - 0.004)))
                n = (out - side * ((rad(t, a + e) - rad(t, a - e)) / (2 * e * r)) - Vector((0, 0, 1)) * up).normalized()
                self.v.append(tuple(c + out * r))
                self.n.append(tuple(n))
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


def canopy(raw, r_, mat, puffs, cards, size, crown_c, flat_bottom=None, core=0.74, squash=1.0, open_under=None, hide=0.0, least=30):
    """Leaf cards over a set of (center, radius) masses. squash flattens each mass; open_under leaves the
    underside of each mass bare below that fraction of its radius, so limbs and shade show from below. hide (m)
    keeps the solid cores out of sight (B1984): none in a mass smaller than that, the rest drawn in toward the crown's
    middle, and no mass with only a handful of leaves. They showed in the outline as smooth balls."""
    total = sum(r * r for _, r in puffs)
    for i, (c, r) in enumerate(puffs):
        if core:
            blob_seed = r_.randrange(1 << 30)
            if r >= hide:
                raw.blob("canopy_core", c.lerp(crown_c, 0.3) if hide else c, r * core, 0.9 * squash, seed=blob_seed)
        want = max(least if hide else 6, int(cards * r * r / total))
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


def branches(raw, seed, tubes, puffs, on_trunk, crown_c, crown_h, near):
    """The smaller branches that carry each leaf mass (B1984, build 3765): in winter the crowns showed a bare pole with
    a few stubs and a ball of loose twigs round it. Every mass now hangs on a branch from the limb or leader nearest to
    it, and that branch forks toward the crown's outline. The light trees get their limbs here as well. Draws its own
    random numbers, so the leaves stay where they were."""
    r_ = random.Random(seed + 7000)
    wood = [(p, r0 * (1 - 0.82 * k / (len(pts) - 1)) + 0.02) for pts, r0 in tubes for k, p in enumerate(pts)]
    if not near:
        for pts, r0 in tubes:
            a, m, b = pts[0], pts[len(pts) // 2], pts[-1]
            raw.tube("bark", [a, m, b], [max(0.05, r0), max(0.04, r0 * 0.6), 0.025], 3)
    low = crown_c.z - crown_h * 0.5
    wood += [on_trunk(low + crown_h * f / 10) for f in range(1, 10)]
    ends = {(round(pts[-1].x, 3), round(pts[-1].y, 3), round(pts[-1].z, 3)) for pts, _ in tubes}
    for c, r in puffs:
        if (round(c.x, 3), round(c.y, 3), round(c.z, 3)) not in ends:
            q, qr = min(wood, key=lambda w: (w[0] - c).length + max(0.0, w[0].z - c.z) * 2)
            at = q + (c - q) * 0.97
            side = Vector((r_.uniform(-1, 1), r_.uniform(-1, 1), r_.uniform(-0.6, 0.2))) * (c - q).length * 0.12
            raw.tube("bark", [q, q.lerp(at, 0.5) + side, at], [min(0.09, qr * 0.6), min(0.06, qr * 0.42), 0.022], 4 if near else 3)
        out = c - crown_c
        out = out.normalized() if out.length > 0.3 else Vector((0, 0, 1))
        for k in range(4 if near else 1):
            d = (rand_dir(r_) * 0.95 + out + Vector((0, 0, 0.35))).normalized()
            q = min((w[0] for w in wood), key=lambda w: (w - c).length).lerp(c, r_.uniform(0.35, 1.0))
            tip = c + Vector((d.x, d.y, d.z * 0.9)) * r * r_.uniform(0.85, 1.05)
            bend = rand_dir(r_) * (tip - q).length * 0.1
            if near:
                raw.tube("bark", [q, q.lerp(tip, 0.5) + bend, tip], [0.034, 0.022, 0.007], 3)
            else:
                raw.tube("bark", [q, tip], [0.04, 0.012], 3)


def make_tree(name, seed, height, crown_r, crown_h, trunk_r, n_puffs, cards, card, sides=8, lean=(0, 0), limbs=True, core=0.6):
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
        if k > 3:                                             # inside the crown the leader leans away from each limb it gives off
            turn = k * 2.399963 + seed
            tp[-1] += Vector((math.cos(turn), math.sin(turn), 0)) * crown_r * 0.045 * min(1.0, (k - 3) / 2)
        tr.append(max(0.035, trunk_r * (1.75 - 0.75 * min(1, t * 5)) * (1 - 0.86 * t)))

    def middle(t):
        i = min(7, int(t * 8))
        return tp[i].lerp(tp[i + 1], t * 8 - i)

    raw.trunk("bark", middle, height, trunk_r, max(7, sides + 4 if sides > 5 else 7), seed + 900)

    def on_trunk(z):
        t = max(0.0, min(1.0, z / (height * 0.9)))
        k = t * 8
        i = min(7, int(k))
        return tp[i].lerp(tp[i + 1], k - i), tr[i] + (tr[i + 1] - tr[i]) * (k - i)

    form = random.Random(seed + 300)
    waves = [(n, k, form.uniform(0, math.tau)) for n, k in ((2, 0.13), (3, 0.17), (5, 0.10))]

    def grown(x, y):
        """How far the crown has grown toward one side, about 0.62 to 1.18: no two sides of a tree get the same light. With one
        reach and one roof all round, every tree was the same smooth dome and a far wood a row of balls (build 3770)."""
        a = math.atan2(y, x)
        return max(0.62, min(1.18 if name != "TreeHero" else 1.0, 0.97 + sum(k * math.sin(n * a + w) for n, k, w in waves)))

    def fit(c, r):
        """Keeps a leaf mass inside the crown's outline (B1984, build 3756): a dome, widest a third of the way up. Left to
        themselves the masses at the top all stood at one height and the low ones stuck out as a skirt, so from the
        ground a tree looked like a box on a plate. The light trees too: one mass stood out beside the trunk as a ball."""
        h = max(0.0, min(1.0, (c.z - base) / crown_h))
        ax = Vector((top.x, top.y, 0)) * (c.z / height) ** 2
        off = Vector((c.x - ax.x, c.y - ax.y, 0))
        side = grown(off.x, off.y)
        wide = crown_r * side * (max(0.0, 1 - ((h - 0.34) / 0.7) ** 2) ** 0.75 if h > 0.34 else 0.78 + 0.22 * h / 0.34)
        d = min(off.length, max(0.0, wide * 1.04 - r * 0.8)) * (1.0 if limbs else 0.84)   # few cards: a mass far out came loose
        if off.length > 1e-4:
            off = off.normalized() * d
        # the roof steps down between the leading boughs: full height over the strong sides, a shoulder over the weak ones
        drop = min(1.0, d / (crown_r * 0.45)) * max(0.0, 1.06 - side) * 0.9
        roof = base + crown_h * (0.34 + (0.7 - drop) * max(0.0, 1 - ((d + r * 0.35) / (crown_r * 1.1 * max(0.85, side))) ** 2) ** 0.8)
        return Vector((ax.x + off.x, ax.y + off.y, min(c.z, max(base + r * 0.5, roof - r * 0.9))))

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
        pr = crown_r * r_.uniform(0.36, 0.5) * (1.0 - 0.15 * f) * (1.0 if name == "TreeHero" else 0.84)
        tip.z = min(tip.z, height - pr * 0.6)
        tip = fit(tip, pr)
        puffs.append((tip, pr))
        limb_r = max(0.05, r_at * r_.uniform(0.5, 0.68))
        tubes.append((bough(root, tip, reach * 0.25), limb_r))
        for _ in range(2 if n_puffs < 12 else 3):             # side masses part way along the limb
            t = r_.uniform(0.35, 0.85)
            side = Vector((-math.sin(az), math.cos(az), 0)) * r_.choice((-1, 1)) * reach * r_.uniform(0.28, 0.5)
            c = root.lerp(tip, t) + side + Vector((0, 0, r_.uniform(0.1, 0.9) * pr))
            small = pr * r_.uniform(0.6, 0.9)
            c = fit(c, small)
            puffs.append((c, small))
            tubes.append((bough(root.lerp(tip, t * 0.7), c, 0.2, n=4), limb_r * 0.45))
    for i in range(7):                                         # the top and the heart of the crown, round the leader
        a = az + i * 2.399963
        k = crown_r * r_.uniform(0.15, 0.42) * (1 if i else 0)
        pr = crown_r * r_.uniform(0.34, 0.46) * (1.0 if name == "TreeHero" else 0.84)
        drop = pr * r_.uniform(0.75, 1.1) + (crown_h * 0.11 * (i - 2) if i > 2 else 0.0)
        lead = on_trunk(height - drop)[0]
        puffs.append((fit(Vector((lead.x + math.cos(a) * k, lead.y + math.sin(a) * k, height - drop)), pr), pr))
    if limbs:
        puffs.append((on_trunk(height)[0].lerp(Vector((top.x, top.y, height)), 0.5) + Vector((0, 0, -crown_r * 0.1)), crown_r * 0.27))
    edge = random.Random(seed + 500)                           # boughs that stand out a little, so no two sides have the same outline
    for i in range(6 if limbs else 0):
        a, h, pr = i * 2.399963 + edge.uniform(-0.5, 0.5), edge.uniform(0.2, 0.68), crown_r * edge.uniform(0.17, 0.26)
        wide = crown_r * max(0.0, 1 - ((h - 0.34) / 0.7) ** 2) ** 0.75 * edge.uniform(0.8, 0.95) * (0.84 if name in ("TreeHero", "TreeC") else min(1.0, grown(math.cos(a), math.sin(a)) + 0.04))   # by the house one bough hung loose in the sky (build 3765)
        z = base + crown_h * h
        puffs.append((Vector((top.x * (z / height) ** 2 + math.cos(a) * wide, top.y * (z / height) ** 2 + math.sin(a) * wide, z)), pr))
    if limbs:
        for pts, r0 in tubes:
            n = len(pts)
            raw.tube("bark", pts, [r0 * (1 - 0.82 * k / (n - 1)) + 0.02 for k in range(n)], max(5, sides - 3))
    branches(raw, seed, tubes, puffs, on_trunk, crown_c, crown_h, limbs)
    # Rounder, fuller leaf masses (B447): each mass is nearly a ball, a little larger, and leafed almost all the
    # way under, so the crown reads as soft round clumps and the dark core no longer shows from below.
    puffs = [(c, r * 1.12) for c, r in puffs]
    canopy(raw, r_, "leaf_cards", puffs, cards, card * 1.1, crown_c, flat_bottom=base - 0.4, core=core, squash=0.93,
           open_under=0.86, hide=crown_r * 0.34, least=30 if limbs else 12)
    export_raw(raw)


def make_shrub(name, seed, radius, height, mat, cards):
    r_ = random.Random(seed)
    raw = Raw(name)
    c0 = Vector((0, 0, height * 0.5))
    # An uneven clump, wider than tall, with a few shoots standing out of it: six even masses round a middle one made a ball.
    puffs = [(Vector((r_.uniform(-0.1, 0.1) * radius, r_.uniform(-0.1, 0.1) * radius, height * 0.5)), radius * 0.55)]
    for i in range(6):
        a = i / 6 * math.tau + r_.uniform(-0.45, 0.45)
        d = radius * r_.uniform(0.38, 0.78)
        big = radius * r_.uniform(0.3, 0.52) * (1.15 - 0.45 * d / (radius * 0.78))
        puffs.append((Vector((math.cos(a) * d, math.sin(a) * d, max(big * 0.8, height * r_.uniform(0.24, 0.52)))), big))
    for i in range(4):                                    # this year's shoots
        a = r_.uniform(0, math.tau); d = radius * r_.uniform(0.15, 0.6)
        puffs.append((Vector((math.cos(a) * d, math.sin(a) * d, height * r_.uniform(0.78, 0.98))), radius * r_.uniform(0.14, 0.2)))
    # Small sprays of leaves, many of them (B1926): at radius * 0.62 each card was a tree's bough, 65 cm across, and a bush
    # looked like a pile of flat leaf pictures that filled the screen when you stood in it.
    canopy(raw, r_, mat, puffs[:7], cards - 70, radius * 0.3, c0, flat_bottom=0.06, core=0.8)
    canopy(raw, r_, mat, puffs[7:], 70, radius * 0.26, c0, core=None)      # shoots are all leaf: no dark heart to show
    # twiggy stems from the ground into the leaf masses, seen when the leaves part
    for c, r in puffs:
        foot = Vector((c.x * 0.25 + r_.uniform(-0.06, 0.06), c.y * 0.25 + r_.uniform(-0.06, 0.06), -0.05))
        raw.tube("bark", [foot, foot.lerp(c, 0.5) + Vector((r_.uniform(-0.05, 0.05), r_.uniform(-0.05, 0.05), 0)), c], [0.022, 0.016, 0.008], 5)
    export_raw(raw)


def make_tuft(name, seed, width, height, tiles, quads=3, bend=0.25):
    """Alpha-tested grass cards standing in a loose clump, each leaning out of it. Normals point up so tufts take the same
    light as the lawn under them. The cards used to cross in the middle: looked down on, a tuft by itself was a flat green
    star (B1984, build 3765). Rebuild the three tufts alone with Tools/blender/build_tufts.py."""
    r_ = random.Random(seed)
    raw = Raw(name)
    up = (0, 0, 1)
    for q in range(quads):
        a = q / quads * math.pi + r_.uniform(-0.3, 0.3)
        d = Vector((math.cos(a), math.sin(a), 0))
        out = Vector((-d.y, d.x, 0)) * (1 if q != 1 else -1)
        off = out * width * r_.uniform(0.09, 0.16) + d * width * r_.uniform(-0.12, 0.12)
        side = out * height * bend * r_.uniform(0.5, 1.2)
        h = height * r_.uniform(0.8, 1.1)
        w = width / 2 * r_.uniform(0.85, 1.1)
        pts = [off - d * w, off + d * w, off + d * w + side + Vector((0, 0, h)), off - d * w + side + Vector((0, 0, h))]
        c, r = tiles[q % len(tiles)] % 4, tiles[q % len(tiles)] // 4
        u0, u1, v0, v1 = c / 4 + 0.004, (c + 1) / 4 - 0.004, 1 - (r + 1) / 2 + 0.004, 1 - r / 2 - 0.004
        raw.quad("ground_tufts", pts, [up] * 4, [(u0, v0), (u1, v0), (u1, v1), (u0, v1)])
    export_raw(raw)


#          name        seed  height crownR crownH trunkR puffs cards card
make_tree("TreeHero",   3,   12.0,  6.0,   9.0,   0.37,  16,  2800, 1.2, sides=10, lean=(0.8, -0.6))
# The cores of these three are small (B1836): at 0.6 they showed through the leaves as solid dark blocks.
make_tree("TreeA",      11,  11.0,  5.4,   8.2,   0.48,  12,  1300, 1.5, core=0.4)
make_tree("TreeB",      27,  12.5,  6.0,   9.6,   0.56,  13,  1400, 1.55, lean=(-0.6, 0.3), core=0.4)
make_tree("TreeC",      42,  9.0,   4.8,   7.0,   0.40,  10,  1050, 1.45, lean=(0.4, -0.5), core=0.4)
# The tree in the iron grates of the town's and the city's sidewalks (B1836): a young street tree, pruned up to a clear
# trunk and narrow enough to stay over the sidewalk. The bigger trees, shrunk, hung over the road from head height.
# It is now grown by Tools/city/build_street_tree.py (B2127), which reuses Raw, leaf_card and export_raw from this file.
make_tree("TreeFarA",   51,  11.0,  5.6,   7.8,   0.36,  8,   260,  3.0, sides=5, limbs=False)
make_tree("TreeFarB",   78,  9.5,   6.2,   6.4,   0.32,  8,   240,  3.1, sides=5, limbs=False)
make_shrub("ShrubGreen", 5, 0.85, 1.1, "leaf_cards", 560)
make_shrub("ShrubBloom", 8, 0.8, 1.0, "bloom_cards", 520)
make_tuft("GrassLawn", 1, 0.62, 0.17, (0, 1), bend=0.45)
make_tuft("GrassTall", 2, 0.72, 0.36, (2, 3, 2), bend=0.3)
make_tuft("Wildflowers", 3, 0.66, 0.44, (4, 5, 6, 7))
