"""Builds the walk-in ranch house (B191) and exports it as FBX for Unity, with the data the scene builder needs.

Run: python3 -I build_house.py -- <unity_art_dir>       (bpy wheel, or: blender -b --python build_house.py -- ...)
Outputs:
  Models/House.fbx      the house: objects "House" (walls, floors, stairs, rooms), "House_Porch" and
                        "House_Window_<n>" (one per real window, so the repairs code can board them up)
  Models/HouseDoor.fbx  a paneled door leaf, hinge at the origin, leaf along +X, for the front and kitchen doors
  House/interior_materials.json   materials for the inside (ip_*), same format as materials.json
  ../Data/house.json    furniture, lamps, doors, bed, stair ramp and room bounds (Blender model coordinates:
                        x right, y back, z up; the front faces -y)
Exterior material names (house_siding, trim_white, shutter_green, roof_slate) are a contract with the repairs
code, which swaps them for worn versions at run time. Don't use them inside.
Layout: hall with the stairs in the middle; living room with a fireplace on the left (-x), farm kitchen on the
right (+x, toward the barn) with a side door; a mudroom in the one-story wing. Upstairs: your bedroom over
the kitchen, great-grandma Nina's old room and the bathroom on the left.
"""
import bpy, bmesh, json, math, os, sys
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:]
ART = argv[-1]
MODELS = os.path.join(ART, "Models")
DATA = os.path.join(ART, "..", "Data")
os.makedirs(MODELS, exist_ok=True)

# Per-material UV tile size in meters and whether planks run horizontally.
TILE = {"trim_white": (1.2, False), "house_siding": (2.4, True), "roof_slate": (2.0, False), "brick": (1.2, False),
        "foundation": (2.0, False), "glass": (1.0, False), "window_glass": (1.0, False), "shutter_green": (1.0, False),
        "porch_wood": (1.5, True), "metal_dark": (1.0, False), "bark": (1.0, False),
        "ip_floor_old": (2.2, True), "ip_floor_oak": (2.0, True), "ip_tile": (1.4, False), "ip_bath_floor": (1.6, False),
        "ip_wall_cream": (2.5, False), "ip_wall_sage": (2.5, False), "ip_wall_blue": (0.64, False),
        "ip_wall_white": (2.5, False), "ip_wallpaper": (0.64, False), "ip_paper_cream": (0.64, False), "ip_ceiling": (2.5, False), "ip_trim": (1.2, False),
        "ip_stair": (1.2, True), "ip_cabinet": (1.2, False), "ip_cabpanel": (1.0, False), "ip_counter": (1.0, True), "ip_planks": (2.0, True),
        "ip_beadboard": (1.0, False), "ip_rug": (1.2, False), "ip_runner": (0.6, False), "ip_porcelain": (1.0, False),
        "ip_chrome": (1.0, False), "ip_firebox": (1.0, False), "ip_ember": (1.0, False), "ip_lampglass": (1.0, False), "ip_towel": (0.5, False),
        "ip_quilt": (0.7, False), "ip_curtain": (0.5, False), "ip_floor_planks": (2.0, True), "ip_seat": (1.0, False)}
SMOOTH = {"ip_lampglass", "ip_jar", "ip_curtain"}            # round shapes, shaded smooth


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
        if min(size) <= 0.0005:
            return
        r = bmesh.ops.create_cube(self.bm, size=1.0)
        m = (Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(ry, 4, 'Y') @
             Matrix.Rotation(rx, 4, 'X') @ Matrix.Diagonal((*size, 1)))
        bmesh.ops.transform(self.bm, matrix=m, verts=r["verts"])
        idx = self.mi(mat)
        for f in {f for v in r["verts"] for f in v.link_faces}:
            f.material_index = idx

    def span(self, mat, lo, hi):
        """Axis-aligned box from corner lo to corner hi."""
        self.box(mat, [(a + b) / 2 for a, b in zip(lo, hi)], [abs(b - a) for a, b in zip(lo, hi)])

    def beam(self, mat, a, b, w, h):
        a, b = Vector(a), Vector(b)
        d = b - a
        rz = math.atan2(d.y, d.x)
        ry = -math.atan2(d.z, math.hypot(d.x, d.y))
        self.box(mat, (a + b) / 2, (d.length, w, h), rz=rz, ry=ry)

    def poly_prism(self, mat, pts0, pts1):
        """Solid between two matching convex loops (each a list of 3D points, same winding)."""
        idx = self.mi(mat)
        a = [self.bm.verts.new(p) for p in pts0]
        b = [self.bm.verts.new(p) for p in pts1]
        self.bm.faces.new(a[::-1]).material_index = idx
        self.bm.faces.new(b).material_index = idx
        n = len(a)
        for i in range(n):
            j = (i + 1) % n
            self.bm.faces.new((a[i], a[j], b[j], b[i])).material_index = idx

    def cyl(self, mat, c, r0, r1, depth, sides=12, axis='Z'):
        r = bmesh.ops.create_cone(self.bm, cap_ends=True, segments=sides, radius1=r0, radius2=r1, depth=depth)
        rot = {'Z': Matrix.Identity(4), 'X': Matrix.Rotation(math.pi / 2, 4, 'Y'), 'Y': Matrix.Rotation(math.pi / 2, 4, 'X')}[axis]
        bmesh.ops.transform(self.bm, matrix=Matrix.Translation(Vector(c)) @ rot, verts=r["verts"])
        idx = self.mi(mat)
        for f in {f for v in r["verts"] for f in v.link_faces}:
            f.material_index = idx

    def loft(self, mat, rings, closed_bottom=True):
        """Stack of closed rings (lists of 3D points, same count): a tub, a basin. Faces point outward."""
        idx = self.mi(mat)
        vs = [[self.bm.verts.new(p) for p in ring] for ring in rings]
        n = len(rings[0])
        for a, b in zip(vs[:-1], vs[1:]):
            for i in range(n):
                j = (i + 1) % n
                self.bm.faces.new((a[i], a[j], b[j], b[i])).material_index = idx
        if closed_bottom:
            self.bm.faces.new(vs[0][::-1]).material_index = idx

    def decal(self, mat, c, normal, w, h, spin=0.0, flip=False):
        """A see-through decal: a w x h quad at c facing along `normal` ('+x', '-y', '-z', ...), lifted 3 mm off
        the surface, with its own 0..1 UVs (the texture's top edge up, or toward +y on a ceiling)."""
        ax, sg = normal[1], (1 if normal[0] == '+' else -1)
        n = Vector({'x': (sg, 0, 0), 'y': (0, sg, 0), 'z': (0, 0, sg)}[ax])
        up = Vector((0, 0, 1)) if ax != 'z' else Vector((0, 1, 0))
        right = up.cross(n).normalized()
        if spin:
            rot = Matrix.Rotation(spin, 3, n)
            right, up = rot @ right, rot @ up
        if flip:
            right = -right
        o = Vector(c) + n * 0.003
        corners = [o - right * w / 2 - up * h / 2, o + right * w / 2 - up * h / 2, o + right * w / 2 + up * h / 2, o - right * w / 2 + up * h / 2]
        vs = [self.bm.verts.new(p) for p in corners]
        f = self.bm.faces.new(vs)
        f.material_index = self.mi(mat)
        if not hasattr(self, "decals"):
            self.decals = []
        self.decals.append((f, [(0, 0), (1, 0), (1, 1), (0, 1)]))

    def finish(self):
        # Faces keep the winding they were made with: closed boxes and prisms come out right, and the open
        # lofts (tub, basins) must stay two-sided by material, so no global recalculation here.
        keep = self.mats.index("ip_porcelain") if "ip_porcelain" in self.mats else -1
        decal_faces = {f: uvs for f, uvs in getattr(self, "decals", [])}
        bmesh.ops.recalc_face_normals(self.bm, faces=[f for f in self.bm.faces if f.material_index != keep and f not in decal_faces])
        uv = self.bm.loops.layers.uv.new("UVMap")
        for f, uvs in decal_faces.items():
            for l, t in zip(f.loops, uvs):
                l[uv].uv = t
        for f in self.bm.faces:
            if f in decal_faces:
                continue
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
            p.use_smooth = self.mats[p.material_index] in SMOOTH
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
    print("RESULT export", name, "objects", len(objs), "tris", tris)


def clear():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)


bpy.ops.wm.read_factory_settings(use_empty=True)

# ------------------------------------------------------------------ dimensions
HW, HD, HWALL, HR = 10.5, 7.5, 6.2, 9.1          # footprint, wall top and ridge (unchanged from the old house)
hw, hd = HW / 2, HD / 2
T = 0.18                                         # outside wall thickness
ix, iy = hw - T, hd - T                          # inside faces: +-5.07, +-3.57
FL = 0.72                                        # ground floor (porch deck is 0.70)
GC = 3.1                                         # ground floor ceiling
UF = 3.3                                         # upstairs floor
UC = 6.1                                         # upstairs ceiling (attic above)
PT = 0.12                                        # inside wall thickness
HX = 1.1                                         # hall walls at x = +-1.1
WX0, WX1, WD, WWALL, WRIDGE, WY = -hw - 3.6, -hw, 2.6, 3.3, 4.7, 0.4   # one-story wing on -x
WIN_G = (1.65, 2.85)                             # ground window opening (z): level with the doors (it ran past the ceiling, B2367)
WIN_U = (4.0, 5.4)                               # upstairs window opening (z)
WIN_UX = (4.25, 5.55)                            # upstairs windows on the wing end sit above its roof

house = Mesh("House")
porch = Mesh("House_Porch")
windows = []                                     # (Mesh, ...) one per real window


def wall(m, mat, along, c, a0, a1, z0, z1, t, holes=()):
    """A wall with rectangular openings. along='X': runs along x at y=c (normal y); 'Y': along y at x=c.
    holes: (center along the wall, width, bottom z, top z); holes outside a0..a1 are ignored."""
    hs = sorted((h for h in holes if a0 - 1e-6 <= h[0] - h[1] / 2 and h[0] + h[1] / 2 <= a1 + 1e-6 and h[2] < z1 and h[3] > z0),
                key=lambda h: h[0])
    def piece(b0, b1, zz0, zz1):
        if b1 - b0 < 0.002 or zz1 - zz0 < 0.002:
            return
        if along == 'X':
            m.span(mat, (b0, c - t / 2, zz0), (b1, c + t / 2, zz1))
        else:
            m.span(mat, (c - t / 2, b0, zz0), (c + t / 2, b1, zz1))
    # Split the wall into columns at every opening edge; in each column leave out the openings that span it
    # (a window above a window, or a door, share columns).
    cuts = sorted({a0, a1} | {h[0] - h[1] / 2 for h in hs} | {h[0] + h[1] / 2 for h in hs})
    for b0, b1 in zip(cuts[:-1], cuts[1:]):
        mid = (b0 + b1) / 2
        over = sorted((max(z0, h[2]), min(z1, h[3])) for h in hs if h[0] - h[1] / 2 < mid < h[0] + h[1] / 2)
        z = z0
        for zb, zt in over:
            piece(b0, b1, z, zb)
            z = max(z, zt)
        piece(b0, b1, z, z1)


def casing(m, along, c, sgn, hole, floor_z):
    """Inside trim around an opening on the face at c (sgn = direction into the room), and a sill for windows."""
    hc, w, zb, zt = hole
    d = 0.02
    f = c + sgn * (d / 2)
    def bx(a0, a1, z0, z1, depth=d, off=0.0):
        if along == 'X':
            m.span("ip_trim", (a0, f - depth / 2 + sgn * off, z0), (a1, f + depth / 2 + sgn * off, z1))
        else:
            m.span("ip_trim", (f - depth / 2 + sgn * off, a0, z0), (f + depth / 2 + sgn * off, a1, z1))
    k = 0.09
    bx(hc - w / 2 - k, hc - w / 2, max(floor_z, zb - (k if zb > floor_z + 0.01 else 0)), zt + k)
    bx(hc + w / 2, hc + w / 2 + k, max(floor_z, zb - (k if zb > floor_z + 0.01 else 0)), zt + k)
    bx(hc - w / 2 - k - 0.005, hc + w / 2 + k + 0.005, zt, zt + k, depth=d + 0.008)        # head sits proud
    if zb > floor_z + 0.01:                       # window: sill and apron
        bx(hc - w / 2 - 0.06, hc + w / 2 + 0.06, zb - 0.035, zb, depth=0.11, off=0.03)
        bx(hc - w / 2 - 0.02, hc + w / 2 + 0.02, zb - k - 0.04, zb - 0.035)


def lining(mat, along, c, sgn, a0, a1, z0, z1, holes=(), base=True):
    """Plaster (or paper, or planks) on one face of a wall, inside one room, with baseboard and casings."""
    f = c + sgn * 0.01
    wall(house, mat, along, f, a0, a1, z0, z1, 0.02, holes)
    if base:
        wall(house, "ip_trim", along, c + sgn * 0.025, a0, a1, z0, z0 + 0.13, 0.03,
             [h for h in holes if h[2] <= z0 + 0.01])
    for h in holes:
        if a0 - 1e-6 <= h[0] - h[1] / 2 and h[0] + h[1] / 2 <= a1 + 1e-6 and h[2] < z1 and h[3] > z0:
            casing(house, along, f + sgn * 0.01, sgn, h, z0)


def window_unit(c, w, zb, zt, along, sgn, shutters):
    """One real window: glass in the wall's middle, outside trim, a cross muntin and shutters. Its own object."""
    m = Mesh("House_Window_%d" % (len(windows) + 1))
    x, y = c
    h = zt - zb
    z = (zb + zt) / 2
    if along == 'X':                              # wall along x, outside toward sgn*y
        m.box("window_glass", (x, y - sgn * T / 2, z), (w, 0.012, h))
        for dz in (-h / 2, h / 2):
            m.box("trim_white", (x, y + sgn * 0.035, z + dz), (w + 0.25, 0.07, 0.12))
        for dx in (-w / 2, w / 2):
            m.box("trim_white", (x + dx, y + sgn * 0.03, z), (0.12, 0.06, h + 0.24))
        m.box("trim_white", (x, y - sgn * T / 2 + sgn * 0.02, z), (w, 0.03, 0.04))
        m.box("trim_white", (x, y - sgn * T / 2 + sgn * 0.02, z), (0.04, 0.03, h))
        m.box("trim_white", (x, y + sgn * 0.06, zb - 0.06), (w + 0.3, 0.12, 0.05))          # outside sill
        if shutters:
            for dx in (-1, 1):
                m.box("shutter_green", (x + dx * (w / 2 + 0.21), y + sgn * 0.04, z), (0.36, 0.05, h + 0.1))
                for k in range(1, 9):                                                    # louvers
                    m.box("shutter_green", (x + dx * (w / 2 + 0.21), y + sgn * 0.07, zb - 0.05 + k * (h + 0.1) / 9),
                          (0.3, 0.02, 0.025), rx=sgn * 0.5)
    else:
        m.box("window_glass", (x - sgn * T / 2, y, z), (0.012, w, h))
        for dz in (-h / 2, h / 2):
            m.box("trim_white", (x + sgn * 0.035, y, z + dz), (0.07, w + 0.25, 0.12))
        for dy in (-w / 2, w / 2):
            m.box("trim_white", (x + sgn * 0.03, y + dy, z), (0.06, 0.12, h + 0.24))
        m.box("trim_white", (x - sgn * T / 2 + sgn * 0.02, y, z), (0.03, w, 0.04))
        m.box("trim_white", (x - sgn * T / 2 + sgn * 0.02, y, z), (0.03, 0.04, h))
        m.box("trim_white", (x + sgn * 0.06, y, zb - 0.06), (0.12, w + 0.3, 0.05))
        if shutters:
            for dy in (-1, 1):
                m.box("shutter_green", (x + sgn * 0.04, y + dy * (w / 2 + 0.21), z), (0.05, 0.36, h + 0.1))
                for k in range(1, 9):
                    m.box("shutter_green", (x + sgn * 0.07, y + dy * (w / 2 + 0.21), zb - 0.05 + k * (h + 0.1) / 9),
                          (0.02, 0.3, 0.025), ry=-sgn * 0.5)
    windows.append(m)


# ------------------------------------------------------------------ outside walls with real openings
W = 0.95
FRONT_G = [-3.6, -1.9, 1.9, 3.6]
FRONT_U = [-3.6, -1.8, 0.0, 1.8, 3.6]
BACK_G = [0.0, 3.0]                               # the old window at x=-3 is now the fireplace
BACK_U = [0.0, 3.0]                               # the chimney runs up outside at x=-3
FRONT_DOOR = (0.0, 1.1, FL, 2.95)
SIDE_DOOR = (-1.6, 1.0, FL, 2.95)                 # kitchen door on the +x end, toward the barn
WING_OPEN = (WY, 1.6, FL, 2.9)                    # living room into the wing
MUD_DOOR = (-1.4, 1.0, FL, 2.95)                  # the mudroom's own door, on the -x end toward the west paddock (B1929)

front_holes = [FRONT_DOOR] + [(x, W, *WIN_G) for x in FRONT_G] + [(x, W, *WIN_U) for x in FRONT_U]
back_holes = [(x, W, *WIN_G) for x in BACK_G] + [(x, W, *WIN_U) for x in BACK_U]
px_holes = [SIDE_DOOR, (1.6, W, *WIN_G), (-1.6, W, *WIN_U), (1.6, W, *WIN_U)]
nx_holes = [WING_OPEN, (-1.6, W, *WIN_UX), (1.6, W, *WIN_UX)]

wall(house, "house_siding", 'X', -hd + T / 2, -hw, hw, 0.7, HWALL, T, front_holes)
wall(house, "house_siding", 'X', hd - T / 2, -hw, hw, 0.7, HWALL, T, back_holes)
wall(house, "house_siding", 'Y', hw - T / 2, -iy, iy, 0.7, HWALL, T, px_holes)
wall(house, "house_siding", 'Y', -hw + T / 2, -iy, iy, 0.7, HWALL, T, nx_holes)
for x in FRONT_G:
    window_unit((x, -hd), W, *WIN_G, 'X', -1, True)
for x in FRONT_U:
    window_unit((x, -hd), W, *WIN_U, 'X', -1, True)
for x in BACK_G:
    window_unit((x, hd), W, *WIN_G, 'X', 1, False)
for x in BACK_U:
    window_unit((x, hd), W, *WIN_U, 'X', 1, False)
window_unit((hw, 1.6), W, *WIN_G, 'Y', 1, True)
for y in (-1.6, 1.6):
    window_unit((hw, y), W, *WIN_U, 'Y', 1, True)
    window_unit((-hw, y), W, *WIN_UX, 'Y', -1, True)

# gables (attic, closed off by the upstairs ceiling) with a small opaque window each
for x0, x1 in ((hw - T, hw), (-hw, -hw + T)):
    house.poly_prism("house_siding", [(x0, -hd, HWALL), (x0, hd, HWALL), (x0, 0, HR)],
                     [(x1, -hd, HWALL), (x1, hd, HWALL), (x1, 0, HR)])
for sx in (-1, 1):
    x = sx * hw
    house.box("glass", (x + sx * 0.02, 0, 7.2), (0.04, 0.7, 0.9))
    for dz in (-0.45, 0.45):
        house.box("trim_white", (x + sx * 0.05, 0, 7.2 + dz), (0.06, 0.9, 0.12))
    for dy in (-0.35, 0.35):
        house.box("trim_white", (x + sx * 0.05, dy, 7.2), (0.06, 0.12, 1.1))

house.box("foundation", (0, 0, 0.1), (HW + 0.1, HD + 0.1, 1.2))
ov = 0.45
for s in (-1, 1):                                  # main roof: two slabs, ridge along x
    eave_y, eave_z = s * (hd + ov), HWALL - ov * (HR - HWALL) / hd
    a, b = Vector((0, eave_y, eave_z)), Vector((0, 0.0, HR + 0.03))
    d = (b - a).normalized()
    n = Vector((0, -d.z, d.y)) if s < 0 else Vector((0, d.z, -d.y))
    if n.z < 0:
        n = -n
    prof = [a + n * 0.16, b + n * 0.16, b, a]
    house.poly_prism("roof_slate", [(-hw - 0.3, p.y, p.z) for p in prof], [(hw + 0.3, p.y, p.z) for p in prof])
for sx in (-1, 1):
    for sy in (-1, 1):
        house.box("trim_white", (sx * (hw - 0.05), sy * (hd - 0.05), (HWALL + 0.7) / 2), (0.2, 0.2, HWALL - 0.7))
for y in (-hd - 0.02, hd + 0.02):
    house.box("trim_white", (0, y, HWALL - 0.08), (HW + 0.3, 0.06, 0.2))
for x in (-hw - 0.02, hw + 0.02):
    for s in (-1, 1):
        house.beam("trim_white", (x, s * (hd + 0.3), HWALL - 0.12 - 0.3 * (HR - HWALL) / hd), (x, 0, HR - 0.1), 0.06, 0.2)

# outside brick chimney on the back wall, behind the living room fireplace
CHX = -3.0
house.span("brick", (CHX - 0.65, hd, 0.0), (CHX + 0.65, hd + 0.62, 6.0))
house.beam("brick", (CHX, hd + 0.31, 6.0), (CHX, hd + 0.31, 6.6), 1.3, 0.62)            # shoulder
house.span("brick", (CHX - 0.45, hd + 0.06, 6.0), (CHX + 0.45, hd + 0.56, 9.85))
house.span("brick", (CHX - 0.52, hd - 0.01, 9.85), (CHX + 0.52, hd + 0.63, 10.0))      # cap
house.span("metal_dark", (CHX - 0.2, hd + 0.11, 10.0), (CHX + 0.2, hd + 0.51, 10.12))

# kitchen stoop on the +x end: landing and three steps toward the barn
house.span("porch_wood", (hw, -2.35, 0.62), (hw + 1.2, -0.85, 0.7))
house.span("foundation", (hw, -2.3, 0.0), (hw + 1.15, -0.9, 0.62))
for i in range(3):
    zt = 0.52 - i * 0.18
    house.span("porch_wood", (hw + 1.2 + i * 0.3, -2.25, zt - 0.06), (hw + 1.5 + i * 0.3, -0.95, zt))
    house.span("foundation", (hw + 1.2 + i * 0.3, -2.2, -0.2), (hw + 1.5 + i * 0.3, -1.0, zt - 0.06))
house.span("trim_white", (hw + 0.02, -2.2, 2.95), (hw + 0.08, -1.0, 3.07))               # door head trim outside
for y in (-2.2, -1.0):
    house.span("trim_white", (hw + 0.02, y - 0.06, 0.7), (hw + 0.08, y + 0.06, 3.07))

# front door trim outside
house.box("trim_white", (0, -hd - 0.045, 3.05), (1.51, 0.07, 0.16))
for dx in (-0.67, 0.67):
    house.box("trim_white", (dx, -hd - 0.04, 1.9), (0.16, 0.06, 2.4))

# ------------------------------------------------------------------ one-story wing (mudroom)
wy0, wy1 = WY - WD, WY + WD
wall(house, "house_siding", 'X', wy0 + T / 2, WX0, WX1, 0.7, WWALL, T, [((WX0 + WX1) / 2, 0.9, 1.65, 2.95)])
wall(house, "house_siding", 'X', wy1 - T / 2, WX0, WX1, 0.7, WWALL, T)
wall(house, "house_siding", 'Y', WX0 + T / 2, wy0 + T, wy1 - T, 0.7, WWALL, T, [MUD_DOOR, (WY, 0.9, 1.65, 2.95)])
window_unit(((WX0 + WX1) / 2, wy0), 0.9, 1.65, 2.95, 'X', -1, True)
window_unit((WX0, WY), 0.9, 1.65, 2.95, 'Y', -1, True)
house.box("foundation", ((WX0 + WX1) / 2, WY, 0.1), (WX1 - WX0 + 0.1, WD * 2 + 0.1, 1.2))
for s in (-1, 1):
    house.beam("roof_slate", ((WX0 + WX1) / 2 - 0.15, WY + s * (WD + 0.35), WWALL - 0.2), ((WX0 + WX1) / 2 - 0.15, WY, WRIDGE),
               WX1 - WX0 + 0.3, 0.14)
house.poly_prism("house_siding", [(WX0, wy0 + 0.02, WWALL), (WX0, wy1 - 0.02, WWALL), (WX0, WY, WRIDGE - 0.1)],
                 [(WX0 + 0.12, wy0 + 0.02, WWALL), (WX0 + 0.12, wy1 - 0.02, WWALL), (WX0 + 0.12, WY, WRIDGE - 0.1)])
# mudroom stoop on the -x end: landing and three steps, like the kitchen's (B1929)
_dy = MUD_DOOR[0]
house.span("porch_wood", (WX0 - 1.2, _dy - 0.75, 0.62), (WX0, _dy + 0.75, 0.7))
house.span("foundation", (WX0 - 1.15, _dy - 0.7, -0.2), (WX0, _dy + 0.7, 0.62))
for i in range(3):
    zt = 0.52 - i * 0.18
    house.span("porch_wood", (WX0 - 1.5 - i * 0.3, _dy - 0.65, zt - 0.06), (WX0 - 1.2 - i * 0.3, _dy + 0.65, zt))
    house.span("foundation", (WX0 - 1.5 - i * 0.3, _dy - 0.6, -0.2), (WX0 - 1.2 - i * 0.3, _dy + 0.6, zt - 0.06))
house.span("trim_white", (WX0 - 0.08, _dy - 0.6, 2.95), (WX0 - 0.02, _dy + 0.6, 3.07))
for y in (_dy - 0.6, _dy + 0.6):
    house.span("trim_white", (WX0 - 0.08, y - 0.06, 0.7), (WX0 - 0.02, y + 0.06, 3.07))
for sy in (-1, 1):
    house.box("trim_white", (WX0 + 0.05, WY + sy * (WD - 0.05), (WWALL + 0.7) / 2), (0.16, 0.16, WWALL - 0.7))

# ------------------------------------------------------------------ porch (its own object for the repairs code)
py0, py1 = -hd - 2.4, -hd
porch.box("porch_wood", (0, (py0 + py1) / 2, 0.62), (HW - 0.8, 2.4, 0.16))
porch.box("foundation", (0, (py0 + py1) / 2, 0.25), (HW - 0.9, 2.3, 0.6))
_a, _b = Vector((0, py0 - 0.3, 3.15)), Vector((0, py1, 3.55))
_d = (_b - _a).normalized()
_n = Vector((0, -_d.z, _d.y))
if _n.z < 0:
    _n = -_n
_prof = [_a + _n * 0.12, _b + _n * 0.12, _b, _a]
porch.poly_prism("roof_slate", [(-hw + 0.3, p.y, p.z) for p in _prof], [(hw - 0.3, p.y, p.z) for p in _prof])
porch.box("trim_white", (0, py0 - 0.25, 3.05), (HW - 0.6, 0.08, 0.22))
for x in [-4.6, -2.5, -0.85, 0.85, 2.5, 4.6]:
    porch.box("trim_white", (x, py0 + 0.15, 1.85), (0.2, 0.2, 2.4))
for (xa, xb) in ((-4.6, -0.85), (0.85, 4.6)):
    porch.box("trim_white", ((xa + xb) / 2, py0 + 0.15, 1.6), (xb - xa, 0.08, 0.08))
    porch.box("trim_white", ((xa + xb) / 2, py0 + 0.15, 0.8), (xb - xa, 0.06, 0.06))
    n = int((xb - xa) / 0.16)
    for i in range(1, n):
        porch.box("trim_white", (xa + i * (xb - xa) / n, py0 + 0.15, 1.2), (0.04, 0.04, 0.8))
for i in range(3):
    porch.box("porch_wood", (0, py0 - 0.3 - i * 0.3, 0.5 - i * 0.18), (1.6, 0.3, 0.12))
    porch.box("foundation", (0, py0 - 0.3 - i * 0.3, 0.25 - i * 0.12), (1.6, 0.3, 0.5 - i * 0.2))

# ------------------------------------------------------------------ floors and ceilings
# Ground floor boards over the foundation, tile in the kitchen; upstairs slab with the stair hole.
STAIR_X = (0.07, 1.04)
STAIR_Y0, STAIR_Y1 = -1.2, 2.58
# The stair hole starts just before the first step: the upstairs floor is only 3.1 m over the ground floor, so
# any slab over the stairs leaves less than 2 m of headroom and stops the player (B191: "can't go all the way
# up the steps").
HOLE_Y0 = STAIR_Y0 - 0.15
house.span("ip_floor_old", (-ix, -iy, FL - 0.06), (-HX, iy, FL))
house.span("ip_floor_old", (-HX, -iy, FL - 0.06), (HX, iy, FL))
house.span("ip_tile", (HX, -iy, FL - 0.06), (ix, iy, FL))
house.span("ip_floor_planks", (WX0 + T, wy0 + T, FL - 0.06), (WX1, wy1 - T, FL))
house.span("ip_floor_old", (-hw - 0.01, WY - 0.8, FL - 0.06), (-hw + T + 0.01, WY + 0.8, FL + 0.01))   # threshold to the wing, proud of the floors on both sides, or they flicker (B1927)
house.span("ip_floor_old", (-0.55, -hd - 0.01, FL - 0.06), (0.55, -hd + T + 0.01, FL + 0.01))        # front door threshold
house.span("ip_tile", (hw - T - 0.01, -2.1, FL - 0.06), (hw + 0.01, -1.1, FL + 0.01))                 # side door threshold
house.span("ip_floor_planks", (WX0 - 0.01, MUD_DOOR[0] - 0.5, FL - 0.06), (WX0 + T + 0.01, MUD_DOOR[0] + 0.5, FL + 0.01))   # mudroom door threshold


def slab(mat_top, x0, x1, y0, y1):
    house.span("ip_ceiling", (x0, y0, GC), (x1, y1, GC + 0.02))
    house.span(mat_top, (x0, y0, GC + 0.02), (x1, y1, UF))


# upstairs floor in pieces around the stair hole (x 0.05..1.1, y HOLE_Y0..2.58)
slab("ip_floor_oak", -ix, -HX, -iy, 1.0)
slab("ip_floor_oak", -ix, -HX, 1.0, iy)
slab("ip_floor_oak", -HX, STAIR_X[0] - 0.02, -iy, iy)
slab("ip_floor_oak", STAIR_X[0] - 0.02, HX, -iy, HOLE_Y0)
slab("ip_floor_oak", STAIR_X[0] - 0.02, HX, STAIR_Y1, iy)
slab("ip_floor_oak", HX, ix, -iy, iy)
house.span("ip_bath_floor", (-ix, 1.0, UF), (-HX, iy, UF + 0.012))                             # bathroom tile
for (cx0, cx1, cy0_, cy1_) in ((-ix, -HX, -iy, 1.0), (-ix, -HX, 1.0, iy), (-HX, HX, -iy, iy), (HX, ix, -iy, iy)):
    house.span("ip_ceiling", (cx0, cy0_, UC), (cx1, cy1_, UC + 0.04))
# The mudroom's ceiling is white boards on beams, not a flat plate (B1928).
# User, Dec 31, 2026: "Wood across ceiling right above door and window", "Window right up to ceiling". The ceiling sat
# 13 cm over the tops of the door and the windows, and the beams ran into the end wall right over them. The ceiling is
# now 2.54 m above the floor (MUD_CEIL), so there is wall above every opening, and the two beams run across the room
# from side wall to side wall, clear of the end wall's door and window and either side of the ceiling light.
MUD_CEIL = 3.26
house.span("ip_beadboard", (WX0 + T, wy0 + T, MUD_CEIL), (WX1, wy1 - T, MUD_CEIL + 0.04))
for k in (0.32, 0.68):
    xb = WX0 + T + (WX1 - WX0 - T) * k
    house.span("ip_trim", (xb - 0.06, wy0 + T, MUD_CEIL - 0.11), (xb + 0.06, wy1 - T, MUD_CEIL))

# ------------------------------------------------------------------ inside walls
G0, G1, U0, U1 = FL, GC, UF, UC
KITCHEN_DOOR = (-2.3, 1.0, FL, 2.85)
LIVING_OPEN = (-1.0, 1.4, FL, 2.85)
BED_DOOR = (-2.3, 0.9, UF, 5.4)
NINA_DOOR = (-2.3, 0.9, UF, 5.4)
BATH_DOOR = (2.3, 0.8, UF, 5.4)
# cores (trim color shows only in the openings)
wall(house, "ip_trim", 'Y', HX, -iy, iy, G0, G1, PT - 0.02, [KITCHEN_DOOR])
wall(house, "ip_trim", 'Y', -HX, -iy, iy, G0, G1, PT - 0.02, [LIVING_OPEN])
wall(house, "ip_trim", 'Y', HX, -iy, iy, U0, U1, PT - 0.02, [BED_DOOR])
wall(house, "ip_trim", 'Y', -HX, -iy, iy, U0, U1, PT - 0.02, [NINA_DOOR, BATH_DOOR])
wall(house, "ip_trim", 'X', 1.0, -ix, -HX - PT / 2, U0, U1, PT - 0.02)
# the stair side under the treads is closed in with beadboard on the hall side
# (the steps themselves are solid below)

e = PT / 2 - 0.01                                  # lining offset from a partition's center line
# ground floor rooms
lining("ip_paper_cream", 'Y', -HX - e, -1, -iy, iy, G0, G1, [LIVING_OPEN])                   # living, hall wall
lining("ip_paper_cream", 'X', -iy, 1, -ix, -HX - e, G0, G1, [(x, W, *WIN_G) for x in FRONT_G])
lining("ip_paper_cream", 'X', iy, -1, -ix, -HX - e, G0, G1, [(x, W, *WIN_G) for x in BACK_G])
lining("ip_paper_cream", 'Y', -ix, 1, -iy, iy, G0, G1, [WING_OPEN])
lining("ip_wall_cream", 'Y', -HX + e, 1, -iy, iy, G0, G1, [LIVING_OPEN])                    # hall, left
lining("ip_wall_cream", 'Y', HX - e, -1, -iy, iy, G0, G1, [KITCHEN_DOOR])                   # hall, right
lining("ip_wall_cream", 'X', -iy, 1, -HX + e, HX - e, G0, G1, [FRONT_DOOR])
lining("ip_wall_cream", 'X', iy, -1, -HX + e, HX - e, G0, G1, [(0.0, W, *WIN_G)])
lining("ip_wall_sage", 'Y', HX + e, 1, -iy, iy, G0, G1, [KITCHEN_DOOR])                     # kitchen
lining("ip_wall_sage", 'X', -iy, 1, HX + e, ix, G0, G1, [(x, W, *WIN_G) for x in FRONT_G])
lining("ip_wall_sage", 'X', iy, -1, HX + e, ix, G0, G1, [(x, W, *WIN_G) for x in BACK_G])
lining("ip_wall_sage", 'Y', ix, -1, -iy, iy, G0, G1, [SIDE_DOOR, (1.6, W, *WIN_G)])
# wing (mudroom): board walls
wx_in0, wy_in0, wy_in1 = WX0 + T, wy0 + T, wy1 - T
lining("ip_planks", 'X', wy_in0, 1, wx_in0, WX1, G0, MUD_CEIL, [((WX0 + WX1) / 2, 0.9, 1.65, 2.95)])
lining("ip_planks", 'X', wy_in1, -1, wx_in0, WX1, G0, MUD_CEIL)
lining("ip_planks", 'Y', wx_in0, 1, wy_in0, wy_in1, G0, MUD_CEIL, [MUD_DOOR, (WY, 0.9, 1.65, 2.95)])
# The opening from the living room is lined with trim boards on both sides and on top, and the mudroom's side of the house
# wall is boarded like its other walls: before, the outside siding showed in the opening (B1927).
lining("ip_planks", 'Y', -hw, -1, wy_in0, wy_in1, G0, MUD_CEIL, [WING_OPEN])
for y0, y1 in ((WY - 0.8, WY - 0.78), (WY + 0.78, WY + 0.8)):
    house.span("ip_trim", (-hw - 0.021, y0, FL), (-hw + T + 0.021, y1, 2.9))
house.span("ip_trim", (-hw - 0.021, WY - 0.8, 2.88), (-hw + T + 0.021, WY + 0.8, 2.9))
# upstairs rooms
lining("ip_wall_cream", 'Y', -HX + e, 1, -iy, iy, U0, U1, [NINA_DOOR, BATH_DOOR])           # hall
lining("ip_wall_cream", 'Y', HX - e, -1, -iy, iy, U0, U1, [BED_DOOR])
lining("ip_wall_cream", 'X', -iy, 1, -HX + e, HX - e, U0, U1, [(0.0, W, *WIN_U)])
lining("ip_wall_cream", 'X', iy, -1, -HX + e, HX - e, U0, U1, [(0.0, W, *WIN_U)])
lining("ip_wall_blue", 'Y', HX + e, 1, -iy, iy, U0, U1, [BED_DOOR])                         # your bedroom
lining("ip_wall_blue", 'X', -iy, 1, HX + e, ix, U0, U1, [(x, W, *WIN_U) for x in FRONT_U])
lining("ip_wall_blue", 'X', iy, -1, HX + e, ix, U0, U1, [(x, W, *WIN_U) for x in BACK_U])
lining("ip_wall_blue", 'Y', ix, -1, -iy, iy, U0, U1, [(-1.6, W, *WIN_U), (1.6, W, *WIN_U)])
lining("ip_wallpaper", 'Y', -HX - e, -1, -iy, 1.0 - PT / 2, U0, U1, [NINA_DOOR])           # Nina's room
lining("ip_wallpaper", 'X', -iy, 1, -ix, -HX - e, U0, U1, [(x, W, *WIN_U) for x in FRONT_U])
lining("ip_wallpaper", 'Y', -ix, 1, -iy, 1.0 - PT / 2, U0, U1, [(-1.6, W, *WIN_UX)])
lining("ip_wallpaper", 'X', 1.0 - e, -1, -ix, -HX - PT / 2, U0, U1)
lining("ip_wall_white", 'Y', -HX - e, -1, 1.0 + PT / 2, iy, U0, U1, [BATH_DOOR])          # bathroom
lining("ip_wall_white", 'X', iy, -1, -ix, -HX - e, U0, U1)
lining("ip_wall_white", 'Y', -ix, 1, 1.0 + PT / 2, iy, U0, U1, [(1.6, W, *WIN_UX)])
lining("ip_wall_white", 'X', 1.0 + e, 1, -ix, -HX - PT / 2, U0, U1)
# beadboard wainscot in the bathroom, to 1.1 m, with a cap rail
for (along, c, sgn, a0, a1, holes) in (('Y', -HX - e - 0.012, -1, 1.0 + PT / 2, iy, [BATH_DOOR]),
                                       ('X', iy - 0.012, -1, -ix, -HX - e, []),
                                       ('Y', -ix + 0.012, 1, 1.0 + PT / 2, iy, []),
                                       ('X', 1.0 + e + 0.012, 1, -ix, -HX - PT / 2, [])):
    wall(house, "ip_beadboard", along, c + sgn * 0.01, a0, a1, U0, U0 + 1.1, 0.015, holes)
    wall(house, "ip_trim", along, c + sgn * 0.025, a0, a1, U0 + 1.08, U0 + 1.14, 0.04, holes)

# The living room, the hall and the kitchen have the same boards to 0.9 m under a cap rail, with the living room's wall papered above
# (B2276: both rooms were bare painted walls). They stand no prouder than the baseboard, so furniture against a wall clears
# them, and they stop at the door and window trim.
def dado(along, c, sgn, a0, a1, holes, top=0.9):
    hs = [(h[0], h[1] + 0.2, max(G0, h[2] - 0.14), h[3]) for h in holes]
    wall(house, "ip_beadboard", along, c + sgn * 0.026, a0, a1, G0 + 0.13, G0 + top, 0.012, hs)
    wall(house, "ip_trim", along, c + sgn * 0.034, a0, a1, G0 + top, G0 + top + 0.05, 0.03, hs)


dado('Y', -HX - e, -1, -iy, iy, [LIVING_OPEN])
dado('X', -iy, 1, -ix, -HX - e, [(x, W, *WIN_G) for x in FRONT_G])
dado('X', iy, -1, -ix, -HX - e, [])
dado('Y', -ix, 1, -iy, iy, [WING_OPEN])
dado('Y', HX + e, 1, -iy, iy, [KITCHEN_DOOR])
dado('Y', -HX + e, 1, -iy, iy, [LIVING_OPEN])                                                    # the hall, as far as the stairs on the right
dado('Y', HX - e, -1, -iy, STAIR_Y0, [KITCHEN_DOOR])
dado('X', -iy, 1, -HX + e, HX - e, [FRONT_DOOR])
dado('X', iy, -1, -HX + e, STAIR_X[0] - 0.04, [])
dado('X', -iy, 1, HX + e, ix, [(x, W, *WIN_G) for x in FRONT_G])
dado('X', iy, -1, HX + e, ix, [(x, W, *WIN_G) for x in BACK_G])
dado('Y', ix, -1, -iy, iy, [SIDE_DOOR, (1.6, W, *WIN_G)])



def crown(along, c, sgn, a0, a1, zc):
    """Crown molding where a wall meets the ceiling at zc: one slanted face between two small steps (B2367)."""
    prof = ((0.0, -0.115), (0.02, -0.115), (0.024, -0.095), (0.082, -0.024), (0.088, 0.0), (0.0, 0.0))
    at = (lambda a, o, z: (a, c + sgn * (0.018 + o), zc + z)) if along == 'X' else (lambda a, o, z: (c + sgn * (0.018 + o), a, zc + z))
    house.poly_prism("ip_trim", [at(a0, o, z) for o, z in prof], [at(a1, o, z) for o, z in prof])


for z in (GC, UC):
    for (x0, x1, y0, y1) in (((-ix, -HX - e, -iy, iy),) if z == GC else ((-ix, -HX - e, -iy, 1.0 - e), (-ix, -HX - e, 1.0 + e, iy))) + ((HX + e, ix, -iy, iy),):
        crown('X', y0, 1, x0, x1, z)
        crown('X', y1, -1, x0, x1, z)
        crown('Y', x0, 1, y0, y1, z)
        crown('Y', x1, -1, y0, y1, z)
    crown('X', -iy, 1, -HX + e, HX - e, z)                     # the hall, both floors: not across the open stairwell
    crown('X', iy, -1, -HX + e, HX - e, z)
    crown('Y', -HX + e, 1, -iy, iy, z)
    for y0, y1 in (((-iy, HOLE_Y0), (STAIR_Y1, iy)) if z == GC else ((-iy, iy),)):
        crown('Y', HX - e, -1, y0, y1, z)
# the front door's jambs: the leaf is 6 cm narrower than its opening, and daylight stood down both sides of it
for x0, x1 in ((-0.549, -0.533), (0.514, 0.549)):
    house.span("ip_trim", (x0, -hd + 0.03, FL + 0.012), (x1, -iy - 0.002, 2.948))
# a picture rail runs around the living room as well
for (along, c, sgn, a0, a1) in (('X', -iy, 1, -ix, -HX - e), ('X', iy, -1, -ix, -HX - e), ('Y', -ix, 1, -iy, iy)):
    wall(house, "ip_trim", along, c + sgn * 0.03, a0, a1, 2.62, 2.67, 0.03,
         [(WY, 1.6, FL, 2.9)] if along == 'Y' else [])

# ------------------------------------------------------------------ stairs (hall, rising toward the back)
NR = 14
rise = (UF - FL) / NR
run = (STAIR_Y1 - STAIR_Y0) / NR
for i in range(NR):
    y0 = STAIR_Y0 + i * run
    top = FL + (i + 1) * rise
    house.span("ip_stair", (STAIR_X[0], y0 - 0.025, top - 0.04), (STAIR_X[1], y0 + run, top))      # tread with nosing
    house.span("ip_trim", (STAIR_X[0], y0, FL), (STAIR_X[1], y0 + 0.02, top - 0.04))               # riser
    house.span("ip_trim", (STAIR_X[0], y0 + 0.02, FL), (STAIR_X[1], y0 + run, top - 0.04))         # solid under
house.span("ip_beadboard", (STAIR_X[0] - 0.03, STAIR_Y0, FL), (STAIR_X[0], STAIR_Y1, FL + 0.2))     # skirt at the floor
for i in range(NR):                                                                                 # skirt board
    y0 = STAIR_Y0 + i * run
    house.span("ip_trim", (STAIR_X[0] - 0.04, y0, FL + i * rise), (STAIR_X[0] - 0.005, y0 + run, FL + (i + 1) * rise + 0.12))
# handrail with newel posts and balusters on the open (hall) side
rx = STAIR_X[0] - 0.02
house.span("ip_stair", (rx - 0.05, STAIR_Y0 - 0.05, FL), (rx + 0.05, STAIR_Y0 + 0.05, FL + 1.15))
house.beam("ip_stair", (rx, STAIR_Y0, FL + 0.95), (rx, STAIR_Y1, UF + 0.95), 0.06, 0.07)
for i in range(NR):
    for k in (0.25, 0.75):
        y = STAIR_Y0 + (i + k) * run
        zb = FL + (i + 1) * rise
        house.span("ip_trim", (rx - 0.015, y - 0.015, zb), (rx + 0.015, y + 0.015, FL + 0.95 + (y - STAIR_Y0) / run * rise - 0.02))
# upstairs: rail round the hole
house.span("ip_stair", (rx - 0.05, STAIR_Y1 - 0.05, UF), (rx + 0.05, STAIR_Y1 + 0.05, UF + 1.1))
house.span("ip_stair", (rx - 0.05, HOLE_Y0 - 0.05, UF), (rx + 0.05, HOLE_Y0 + 0.05, UF + 1.1))
house.span("ip_stair", (rx - 0.035, HOLE_Y0, UF + 0.92), (rx + 0.035, STAIR_Y1, UF + 0.99))
house.span("ip_stair", (rx, HOLE_Y0 - 0.035, UF + 0.92), (HX - e, HOLE_Y0 + 0.035, UF + 0.99))
yb = HOLE_Y0 + 0.12
while yb < STAIR_Y1 - 0.05:
    house.span("ip_trim", (rx - 0.015, yb - 0.015, UF), (rx + 0.015, yb + 0.015, UF + 0.92))
    yb += 0.14
xb = rx + 0.14
while xb < HX - 0.08:
    house.span("ip_trim", (xb - 0.015, HOLE_Y0 - 0.015, UF), (xb + 0.015, HOLE_Y0 + 0.015, UF + 0.92))
    xb += 0.14
house.span("ip_trim", (rx - 0.01, HOLE_Y0, GC), (rx + 0.01, STAIR_Y1, UF))                         # hole edge facing
house.span("ip_trim", (rx, HOLE_Y0 - 0.01, GC), (HX, HOLE_Y0 + 0.01, UF))

# ------------------------------------------------------------------ fireplace (living room, back wall)
fy = iy                                           # back wall inside face
house.span("brick", (CHX - 0.85, fy - 0.5, FL), (CHX - 0.45, fy, GC))                          # piers
house.span("brick", (CHX + 0.45, fy - 0.5, FL), (CHX + 0.85, fy, GC))
house.span("brick", (CHX - 0.45, fy - 0.5, 1.55), (CHX + 0.45, fy, GC))                        # over the opening
house.span("ip_firebox", (CHX - 0.45, fy - 0.12, FL), (CHX + 0.45, fy, 1.55))                  # firebox back
house.span("ip_firebox", (CHX - 0.46, fy - 0.5, FL), (CHX - 0.44, fy, 1.55))
house.span("ip_firebox", (CHX + 0.44, fy - 0.5, FL), (CHX + 0.46, fy, 1.55))
house.span("foundation", (CHX - 1.05, fy - 1.0, FL), (CHX + 1.05, fy - 0.5, FL + 0.05))       # hearth
house.span("foundation", (CHX - 0.45, fy - 0.5, FL), (CHX + 0.45, fy - 0.12, FL + 0.08))      # firebox floor
house.span("ip_counter", (CHX - 0.98, fy - 0.62, 1.72), (CHX + 0.98, fy, 1.8))                # mantel shelf
house.span("ip_trim", (CHX - 0.92, fy - 0.53, 1.6), (CHX + 0.92, fy - 0.5, 1.72))
for dx in (-0.12, 0.12):                                                                       # logs on the grate
    house.cyl("bark", (CHX + dx, fy - 0.3, FL + 0.17), 0.07, 0.065, 0.6, sides=8, axis='X')
house.cyl("bark", (CHX, fy - 0.3, FL + 0.29), 0.06, 0.055, 0.55, sides=8, axis='X')
house.span("ip_ember", (CHX - 0.25, fy - 0.42, FL + 0.08), (CHX + 0.25, fy - 0.18, FL + 0.12))
for dx in (-0.22, 0.22):
    house.span("metal_dark", (CHX + dx - 0.015, fy - 0.45, FL + 0.08), (CHX + dx + 0.015, fy - 0.15, FL + 0.16))

# ------------------------------------------------------------------ kitchen counters and sink (back wall)
cy0 = iy - 0.62
house.span("ip_cabinet", (1.25, cy0, FL), (4.25, iy - 0.02, FL + 0.62))
for a0, a1 in ((1.25, 2.594), (3.406, 4.25)):
    house.span("ip_cabinet", (a0, cy0, FL + 0.62), (a1, iy - 0.02, FL + 0.84))
# The worktop stops at the sink (B2505: it ran through it, so the basin was filled with wood to its rim).
for a0, a1, b0 in ((1.22, 2.597, cy0 - 0.04), (3.403, 4.28, cy0 - 0.04), (2.597, 3.403, iy - 0.058)):
    house.span("ip_counter", (a0, b0, FL + 0.84), (a1, iy - 0.02, FL + 0.89))
house.span("ip_trim", (1.25, cy0 - 0.005, FL), (4.25, cy0 + 0.005, FL + 0.1))                 # toe kick


def front(a0, a1, z0, z1, rail, knob):
    """A painted cabinet front with its rails proud of a sunk panel, and a round porcelain knob on an iron foot (B2505: the fronts were flat
    peeling planks on a wall of the same planks)."""
    y0, y1 = cy0 - 0.024, cy0 - 0.001
    for lo, hi in (((a0, z0), (a0 + rail, z1)), ((a1 - rail, z0), (a1, z1)), ((a0 + rail, z0), (a1 - rail, z0 + rail)), ((a0 + rail, z1 - rail), (a1 - rail, z1))):
        house.span("ip_cabinet", (lo[0], y0, lo[1]), (hi[0], y1, hi[1]))
    house.span("ip_cabpanel", (a0 + rail - 0.002, y0 + 0.012, z0 + rail - 0.002), (a1 - rail + 0.002, y1, z1 - rail + 0.002))
    house.cyl("metal_dark", (knob[0], y0 - 0.002, knob[1]), 0.013, 0.013, 0.004, sides=12, axis='Y')
    house.cyl("ip_seat", (knob[0], y0 - 0.011, knob[1]), 0.007, 0.007, 0.016, sides=10, axis='Y')
    house.cyl("ip_seat", (knob[0], y0 - 0.021, knob[1]), 0.016, 0.0125, 0.010, sides=14, axis='Y')
    house.cyl("ip_seat", (knob[0], y0 - 0.0285, knob[1]), 0.0125, 0.006, 0.005, sides=14, axis='Y')


for (a0, a1) in ((1.3, 1.93), (1.97, 2.56), (3.44, 4.2)):                                      # a drawer over a pair of doors
    mid = (a0 + a1) / 2
    front(a0, a1, FL + 0.655, FL + 0.81, 0.035, (mid, FL + 0.7325))
    front(a0, mid - 0.002, FL + 0.125, FL + 0.645, 0.055, (mid - 0.029, FL + 0.56))
    front(mid + 0.002, a1, FL + 0.125, FL + 0.645, 0.055, (mid + 0.029, FL + 0.56))
front(2.62, 2.998, FL + 0.125, FL + 0.60, 0.055, (2.97, FL + 0.52))                            # and a pair under the sink
front(3.002, 3.38, FL + 0.125, FL + 0.60, 0.055, (3.03, FL + 0.52))
house.cyl("metal_dark", (4.06, iy - 0.012, FL + 1.66), 0.004, 0.004, 0.024, sides=8, axis='Y')    # a nail for the brass pan
# farmhouse apron sink under the back window
sx0, sx1, sy0, sy1 = 2.6, 3.4, cy0 - 0.03, iy - 0.06
house.span("ip_porcelain", (sx0 + 0.05, sy0 + 0.05, FL + 0.62), (sx1 - 0.05, sy1 - 0.05, FL + 0.66))      # bottom: the five slabs meet, none overlaps
house.span("ip_porcelain", (sx0, sy0, FL + 0.62), (sx1, sy0 + 0.05, FL + 0.9))                  # apron
house.span("ip_porcelain", (sx0, sy1 - 0.05, FL + 0.62), (sx1, sy1, FL + 0.9))
house.span("ip_porcelain", (sx0, sy0 + 0.05, FL + 0.62), (sx0 + 0.05, sy1 - 0.05, FL + 0.9))
house.span("ip_porcelain", (sx1 - 0.05, sy0 + 0.05, FL + 0.62), (sx1, sy1 - 0.05, FL + 0.9))


def pipe(mat, pts, r, sides=10):
    """A round pipe bent along pts."""
    pts, rings, up = [Vector(q) for q in pts], [], None
    for k, q in enumerate(pts):
        d = (pts[min(k + 1, len(pts) - 1)] - pts[max(k - 1, 0)]).normalized()
        up = (up - d * up.dot(d)).normalized() if up else d.orthogonal().normalized()
        sd = d.cross(up)
        rings.append([tuple(q + (up * math.cos(2 * math.pi * i / sides) + sd * math.sin(2 * math.pi * i / sides)) * r) for i in range(sides)])
    house.loft(mat, rings)


FY = sy1 - 0.025                                                                               # a bridge faucet: two posts, a gooseneck, cross handles
for dx in (-0.1, 0.1):
    house.cyl("ip_chrome", (3.0 + dx, FY, FL + 0.905), 0.024, 0.02, 0.012, sides=14)
    pipe("ip_chrome", [(3.0 + dx, FY, FL + 0.9), (3.0 + dx, FY, FL + 0.995)], 0.011)
    house.cyl("ip_chrome", (3.0 + dx, FY, FL + 0.985), 0.016, 0.016, 0.03, sides=12)
    for a, b in ((1, 0), (0, 1)):
        pipe("ip_chrome", [(3.0 + dx - 0.032 * a, FY - 0.022 * b, FL + 1.01), (3.0 + dx + 0.032 * a, FY + 0.022 * b, FL + 1.01)], 0.0055, 8)
    house.cyl("ip_seat", (3.0 + dx, FY, FL + 1.018), 0.010, 0.008, 0.008, sides=10)
pipe("ip_chrome", [(2.9, FY, FL + 0.955), (3.1, FY, FL + 0.955)], 0.010)
pipe("ip_chrome", [(3.0, FY, FL + 0.95), (3.0, FY, FL + 1.10)] + [(3.0, FY - 0.085 + 0.085 * math.cos(t), FL + 1.10 + 0.085 * math.sin(t)) for t in [math.pi * k / 9 for k in range(1, 10)]] + [(3.0, FY - 0.17, FL + 1.06)], 0.0105, 12)
house.cyl("metal_dark", (3.0, sy0 + 0.27, FL + 0.661), 0.03, 0.03, 0.004, sides=16)            # the drain
# open shelf with jars on the partition wall
house.span("ip_counter", (HX + e + 0.02, -0.4, 1.95 + FL - 0.72), (HX + e + 0.28, 0.9, 2.0 + FL - 0.72))
# Stoneware jars with wooden lids, big to small (B2151; they were ten-sided and read as a row of books).
for yj, rj, hj in ((-0.24, 0.072, 0.20), (-0.03, 0.066, 0.17), (0.16, 0.058, 0.145), (0.33, 0.05, 0.12), (0.64, 0.07, 0.10)):
    ring = lambda rr, h: [(HX + e + 0.15 + rr * math.cos(2 * math.pi * k / 20), yj + rr * math.sin(2 * math.pi * k / 20), 2.0 + h) for k in range(20)]
    house.loft("ip_jar", [ring(rj * 0.9, 0), ring(rj, 0.012), ring(rj, hj * 0.8), ring(rj * 0.93, hj * 0.93), ring(rj * 0.8, hj)])
    house.loft("ip_counter", [ring(rj * 0.86, hj), ring(rj * 0.86, hj + 0.014), ring(rj * 0.5, hj + 0.018), ring(rj * 0.18, hj + 0.02), ring(rj * 0.16, hj + 0.03),
                              ring(rj * 0.26, hj + 0.042), ring(rj * 0.18, hj + 0.052), ring(0.001, hj + 0.054)])


def curtains(c, w, zb, zt, along, sgn, sides=(-1, 1), ceil=99.0, bottom=None):
    """A pair of linen curtains drawn open on an iron rod, just inside a window (B2151: every window was a bare white square).
    c, along and sgn as for window_unit: the wall's outside face, and which way is out."""
    x, y = c
    zr = min(zt + 0.06, ceil - 0.05)
    zl = bottom if bottom is not None else zb - 0.05
    if along == 'X':
        at = lambda a, d, z: (x + a, y - sgn * (T + d), z)
    else:
        at = lambda a, d, z: (x - sgn * (T + d), y + a, z)
    half = w / 2 + 0.16
    house.cyl("metal_dark", at(0, 0.095, zr), 0.0075, 0.0075, half * 2, sides=8, axis=along)
    for s in (-1, 1):
        house.cyl("metal_dark", at(s * half, 0.095, zr), 0.014, 0.014, 0.022, sides=10, axis=along)
        b0, b1 = at(s * (half - 0.03) - 0.006, 0.038, zr - 0.006), at(s * (half - 0.03) + 0.006, 0.095, zr + 0.006)
        house.span("metal_dark", [min(p) for p in zip(b0, b1)], [max(p) for p in zip(b0, b1)])
    idx = house.mi("ip_curtain")
    for s in sides:
        outer, inner = w / 2 + 0.125, w / 2 - 0.125
        N, rowz = 20, (zr + 0.018, zr - 0.02, zr - 0.25, (zr + zl) / 2, zl + 0.2, zl)
        rows = []
        for q, zz in enumerate(rowz):
            full = (0.5, 0.45, 0.8, 1.0, 1.05, 1.1)[q]
            row = []
            for k in range(N + 1):
                u = k / N
                a = outer + (inner - outer) * (u if q < 2 else 0.02 + 0.96 * u) * (1.0 if q < 3 else 1.04)
                d = 0.095 + 0.017 * full * math.sin(u * 2 * math.pi * 4.5 + 0.35 * q * (q > 2)) + 0.006 * math.sin(u * 9 + q)
                row.append(house.bm.verts.new(at(s * a, d, zz)))
            rows.append(row)
        for r0, r1 in zip(rows[:-1], rows[1:]):
            for k in range(N):
                house.bm.faces.new((r0[k], r0[k + 1], r1[k + 1], r1[k])).material_index = idx


for x in FRONT_G:
    curtains((x, -hd), W, *WIN_G, 'X', -1, ceil=GC)
for x in FRONT_U:
    curtains((x, -hd), W, *WIN_U, 'X', -1)
curtains((0.0, hd), W, *WIN_G, 'X', 1, sides=(1,), ceil=GC)                                       # the grandfather clock stands on its other side
curtains((3.0, hd), W, *WIN_G, 'X', 1, ceil=GC, bottom=1.98)                                      # short ones over the sink
for x in BACK_U:
    curtains((x, hd), W, *WIN_U, 'X', 1)
curtains((hw, 1.6), W, *WIN_G, 'Y', 1, ceil=GC)
for y in (-1.6, 1.6):
    curtains((hw, y), W, *WIN_U, 'Y', 1)
    curtains((-hw, y), W, *WIN_UX, 'Y', -1)

# ------------------------------------------------------------------ bathroom fixtures
def superellipse(cx, cy, a, b, z, n=24, p=4.0):
    pts = []
    for i in range(n):
        t = 2 * math.pi * i / n
        c, s = math.cos(t), math.sin(t)
        pts.append((cx + a * math.copysign(abs(c) ** (2 / p), c), cy + b * math.copysign(abs(s) ** (2 / p), s), z))
    return pts

# the tub, the pedestal sink and the toilet are models (build_house_fixtures.py), placed in house.json
tcx, tcy, skx, tx = -4.62, 2.42, -2.2, -3.35
# towel bar and towel on the partition wall
house.cyl("ip_chrome", (-1.6, 1.0 + PT / 2 + 0.06, UF + 1.25), 0.012, 0.012, 0.6, sides=8, axis='X')
house.span("ip_towel", (-1.85, 1.0 + PT / 2 + 0.03, UF + 0.75), (-1.35, 1.0 + PT / 2 + 0.09, UF + 1.27))

# ------------------------------------------------------------------ mudroom bits and the hall
def coat_hook(x, y, z, nx, ny):
    """An old cast-iron coat hook on a board whose face is at (x, y) and looks along (nx, ny): a screwed back plate, a long
    arm curving out and up for hats, a short one under it for coats, a ball on each tip. The old pegs were six-sided rods
    as thick as a broom handle that read as black bars floating before the wall (B2151)."""
    sx, sy = -ny, nx
    at = lambda out, side, h: Vector((x + nx * out + sx * side, y + ny * out + sy * side, z + h))
    house.span("metal_dark", [min(a, b) for a, b in zip(at(0.0, -0.011, -0.055), at(0.005, 0.011, 0.045))],
               [max(a, b) for a, b in zip(at(0.0, -0.011, -0.055), at(0.005, 0.011, 0.045))])
    for path, r0 in ((((0.0, 0.012), (0.022, 0.0), (0.045, 0.002), (0.064, 0.018), (0.074, 0.042), (0.077, 0.064)), 0.0062),
                     (((0.0, -0.022), (0.014, -0.040), (0.027, -0.044), (0.038, -0.034), (0.042, -0.018)), 0.0056)):
        rings = []
        for i, (o, h) in enumerate(path):
            a, b = path[max(0, i - 1)], path[min(len(path) - 1, i + 1)]
            to, th = b[0] - a[0], b[1] - a[1]
            n = math.hypot(to, th)
            rr = r0 * (1.15 - 0.35 * i / (len(path) - 1))
            rings.append([at(o + math.cos(t) * rr * -th / n, math.sin(t) * rr, h + math.cos(t) * rr * to / n)
                          for t in (2 * math.pi * k / 8 for k in range(8))])
        house.loft("metal_dark", rings)
        o, h = path[-1]
        ball = [[at(o + math.cos(t) * 0.0095 * math.sin(v), math.sin(t) * 0.0095 * math.sin(v), h - 0.0095 * math.cos(v))
                 for t in (2 * math.pi * k / 8 for k in range(8))] for v in (0.25, 0.9, 1.57, 2.24, 2.9)]
        house.loft("metal_dark", ball)


for k in range(5):                                                                              # coat hooks (wing)
    coat_hook(-8.2 + k * 0.32, wy_in1 - 0.03, FL + 1.7, 0, -1)
house.span("ip_counter", (-8.4, wy_in1 - 0.03, FL + 1.62), (-6.6, wy_in1 - 0.005, FL + 1.78))
# The boots are props of their own (B2505, build_house_things.py).
SHELF = FL + 0.21                                                                               # the bench's lower shelf (its underside of the seat is at 0.54)
house.span("ip_runner", (-0.5, -iy + 0.15, FL), (0.5, -iy + 1.1, FL + 0.012))                    # door mat
# Hall coat pegs, on the wall between the open front door and the living room. The boots' loops above once reused the name
# e (the lining offset), which put this board, and every piece of furniture set by e below, a meter off its wall (B1767).
assert abs(e - (PT / 2 - 0.01)) < 1e-6, "e is the lining offset; don't reuse the name"
for k in range(4):
    coat_hook(-HX + e + 0.03, -2.695 + k * 0.25, FL + 1.68, 1, 0)
house.span("ip_counter", (-HX + e, -2.75, FL + 1.6), (-HX + e + 0.03, -1.89, FL + 1.76))

# ------------------------------------------------------------------ ceiling lights
# Old flush-mount ceiling lights: a thin rim against the ceiling and a shallow frosted glass dome, 11 cm in all.
# The hall's hangs over the way past the stairs, clear of the front door and the steps (B1663: from the porch it hung in the
# middle of the doorway, a deep dark bowl over the bottom of the stairs).
CEILING_LIGHTS = [(-0.62, -1.75, GC), (-3.0, 0.4, GC), (3.0, 2.7, GC), (-7.0, WY, MUD_CEIL), (-0.5, 0.5, UC), (3.1, 0.0, UC),
                  (-3.1, -1.3, UC), (-3.1, 2.3, UC)]
for (x, y, z) in CEILING_LIGHTS:
    house.cyl("metal_dark", (x, y, z - 0.012), 0.185, 0.19, 0.024, sides=24)
    for (h, r0, r1, d) in ((0.034, 0.165, 0.172, 0.022), (0.056, 0.14, 0.165, 0.022), (0.074, 0.095, 0.14, 0.014), (0.085, 0.03, 0.095, 0.008)):
        house.cyl("ip_lampglass", (x, y, z - h), r0, r1, d, sides=24)             # the frosted dome
    house.cyl("metal_dark", (x, y, z - 0.098), 0.012, 0.016, 0.02, sides=8)       # and its knob


def lantern(m, x, y, z, nx, ny):
    """A black iron carriage lantern on a wall that faces (nx, ny) (B1663; B2552: it was a tube between four sticks): a shaped back
    plate, a curled arm, four leaning panes in iron bars, a stepped pan with a drop, and a vented cap with a ball."""
    out, side = Vector((nx, ny, 0)), Vector((-ny, nx, 0))
    P = lambda o, s_, h: Vector((x, y, z + h)) + out * o + side * s_
    plate = [(0.0, -0.165), (0.022, -0.15), (0.03, -0.12), (0.052, -0.095), (0.052, 0.155), (0.03, 0.18), (0.022, 0.21), (0.0, 0.225)]
    ring = plate + [(-a, b) for a, b in plate[-2:0:-1]]
    m.loft("metal_dark", [[P(o, a * k, 0.03 + (b - 0.03) * k) for a, b in ring] for o, k in ((0.0, 1.0), (0.010, 1.0), (0.018, 0.86), (0.018, 0.02))])
    def rod(pts, w):
        for p, q in zip(pts, pts[1:]):
            d = (q - p).normalized() * (w * 0.3)
            m.beam("metal_dark", p - d, q + d, w, w)
    arm = [P(0.010 + 0.14 * math.sin(t), 0, 0.075 + 0.125 * (1 - math.cos(t)) + 0.02 * math.sin(2 * t)) for t in [math.pi / 2 * k / 7 for k in range(8)]]
    rod(arm, 0.014)                                                              # the arm swings out and up, and the lantern hangs from its tip
    rod([P(0.062 + 0.030 * (1 - 0.06 * k) * math.cos(t), 0, 0.168 + 0.030 * (1 - 0.06 * k) * math.sin(t)) for k, t in enumerate([-1.2 + 0.62 * k for k in range(10)])], 0.009)
    rod([P(0.15, 0, 0.20), P(0.15, 0, 0.172)], 0.010)
    c = lambda sx, sy, h: P(0.15 + sx, sy, h)
    sq = lambda w, h: [c(-w, -w, h), c(w, -w, h), c(w, w, h), c(-w, w, h)]
    m.loft("ip_lampglass", [sq(0.040, -0.115), sq(0.060, 0.065)])
    m.loft("metal_dark", [sq(0.012, -0.150), sq(0.030, -0.142), sq(0.034, -0.130), sq(0.050, -0.126), sq(0.050, -0.113), sq(0.038, -0.1125)])     # the pan
    m.loft("metal_dark", [[c(r * math.cos(t), r * math.sin(t), h) for t in [math.tau * k / 8 for k in range(8)]] for r, h in ((0.002, -0.180), (0.011, -0.170), (0.011, -0.160), (0.005, -0.148))])
    m.loft("metal_dark", [sq(0.066, 0.062), sq(0.078, 0.066), sq(0.078, 0.074), sq(0.058, 0.090), sq(0.038, 0.114), sq(0.029, 0.136), sq(0.029, 0.140)])      # the cap
    m.loft("metal_dark", [[c(r * math.cos(t), r * math.sin(t), h) for t in [math.tau * k / 8 for k in range(8)]] for r, h in ((0.022, 0.138), (0.022, 0.150), (0.034, 0.152), (0.030, 0.160), (0.010, 0.168), (0.012, 0.176), (0.004, 0.186))])
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.beam("metal_dark", c(sx * 0.041, sy * 0.041, -0.118), c(sx * 0.0615, sy * 0.0615, 0.068), 0.009, 0.009)
    for a, b in (((-1, -1), (1, -1)), ((1, -1), (1, 1)), ((1, 1), (-1, 1)), ((-1, 1), (-1, -1))):        # a bar across each pane, two thirds up
        m.beam("metal_dark", c(a[0] * 0.0545, a[1] * 0.0545, 0.012), c(b[0] * 0.0545, b[1] * 0.0545, 0.012), 0.006, 0.006)


for s in (-1, 1):                                                                 # beside the front door
    lantern(house, s * 0.875, -hd, FL + 1.72, 0, -1)
lantern(house, hw, -0.78, FL + 1.72, 1, 0)                                        # and the kitchen door
lantern(house, WX0, MUD_DOOR[0] - 0.71, FL + 1.72, -1, 0)                         # and the mudroom door

# ------------------------------------------------------------------ rugs
house.span("ip_rug", (-4.25, -0.15, FL), (-1.75, 2.35, FL + 0.012))                              # living room
house.span("ip_rug", (2.3, -1.7, UF), (3.4, 1.7, UF + 0.012))                                   # bedroom, beside the bed
house.span("ip_rug", (-4.3, -2.9, UF), (-2.0, -0.6, UF + 0.012))                                 # Nina's room
house.span("ip_runner", (-0.95, -3.2, UF), (-0.1, 2.9, UF + 0.012))                              # upstairs hall
house.span("ip_rug", (1.6, -1.25, FL), (3.6, 1.25, FL + 0.012))                                   # under the table


def fringe(x0, x1, y0, y1, z):
    """Knotted warp ends lying on the floor along a rag rug's two short edges (B2505)."""
    k = max(1, round((x1 - x0) / 0.25))
    w = (x1 - x0) / k
    for i in range(k):
        house.decal("ip_fringe", (x0 + (i + 0.5) * w, y1 + 0.029, z + 0.001), "+z", w, 0.064)
        house.decal("ip_fringe", (x0 + (i + 0.5) * w, y0 - 0.029, z + 0.001), "+z", w, 0.064, spin=math.pi)


for r_ in ((-4.25, -1.75, -0.15, 2.35, FL), (2.3, 3.4, -1.7, 1.7, UF), (-4.3, -2.0, -2.9, -0.6, UF), (1.6, 3.6, -1.25, 1.25, FL)):
    fringe(*r_)


# ------------------------------------------------------------------ wear: lived in, just old
# (B191: "a bit more rundown", then "too run down now - it was being lived in"): only light marks of age,
# a faded stain or two, soot over the fireplace, scuffs by the doors, and Nina's wallpaper lifting at a seam.
GZ = (FL + GC) / 2
UZ = (UF + UC) / 2
D = house.decal
D("ip_decal_grime", (CHX, fy - 0.5, 2.0), "-y", 0.9, 0.6)                         # soot over the firebox
D("ip_decal_grime", (0.0, -iy + 0.02, FL + 0.16), "+y", 1.4, 0.3)                   # scuffs by the front door
D("ip_decal_grime", (4.68, iy - 0.02, FL + 1.2), "-y", 0.8, 0.7)                    # behind the stove
D("ip_decal_grime", (ix - 0.02, -1.6, FL + 0.18), "-x", 1.2, 0.32)                  # by the kitchen door
D("ip_decal_grime", (-7.4, wy_in1 - 0.02, FL + 0.3), "-y", 1.6, 0.5)               # mudroom, behind the boots
D("ip_decal_grime", (-3.35, iy - 0.03, UF + 0.2), "-y", 0.9, 0.35)                  # bathroom floor line

# a quilt over the bed (the model's bedding is plain white)
BED = (4.05, 0.0)

shell = house.finish()
porch_ob = porch.finish()
win_obs = [w.finish() for w in windows]

# Unity lights each renderer with at most two lamps, so the inside is split into one object per room
# ("House_Room_<name>"); the outside skin, roof and chimney stay in "House".
OUTSIDE = {"house_siding", "trim_white", "shutter_green", "roof_slate", "glass", "porch_wood"}


def room_of(c, mat):
    x, y, z = c
    if mat in OUTSIDE | {"metal_dark", "ip_lampglass"} and z < 3.6 and (y < -hd + 0.02 or x > hw - 0.005) and abs(x) < hw + 0.5:
        return "Entry"                                 # the walls the porch lamps light: their own object, so those lamps count (B1663)
    if mat in OUTSIDE or mat == "foundation" and z < FL - 0.02 or x > ix + 0.01 or x < WX0 + T - 0.01 \
            or abs(y) > iy + 0.01 and x > WX1 or z > UC + 0.03 or mat == "brick" and y > iy + 0.01:
        return None
    if z < GC + 0.03:
        if x < -hw:
            return "Mudroom"
        return "Living" if x < -HX else "Kitchen" if x > HX else "Hall"
    if x > HX:
        return "Bedroom"
    if x < -HX:
        return "Nina" if y < 1.0 else "Bath"
    return "Upstairs"


def split_rooms(ob):
    me = ob.data
    groups = {}
    for poly in me.polygons:
        g = room_of(tuple(poly.center), me.materials[poly.material_index].name)
        groups.setdefault(g, []).append(poly.index)
    out = []
    for g, faces in groups.items():
        if g is None:
            continue
        keep = set(faces)
        dup = ob.copy()
        dup.data = me.copy()
        dup.name = dup.data.name = "House_Room_" + g
        bpy.context.scene.collection.objects.link(dup)
        bm = bmesh.new()
        bm.from_mesh(dup.data)
        bm.faces.ensure_lookup_table()
        bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.index not in keep], context='FACES')
        bm.to_mesh(dup.data)
        bm.free()
        out.append(dup)
    outside = set(groups.get(None, []))
    bm = bmesh.new()
    bm.from_mesh(me)
    bm.faces.ensure_lookup_table()
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.index not in outside], context='FACES')
    bm.to_mesh(me)
    bm.free()
    print("RESULT rooms", sorted(k for k in groups if k), "outside faces", len(outside))
    return out


rooms = split_rooms(shell)
export([shell, porch_ob] + win_obs + rooms, "House")
clear()

# ------------------------------------------------------------------ door leaf
dm = Mesh("HouseDoor")
DWID, DHT, DTH = 1.04, 2.222, 0.05
RAILS = (0.0, 0.2, 0.96, 1.1, 1.58, 1.7, 2.06, DHT)           # bottom, lock, upper and top rails, from edge to edge
for x0, x1 in ((0.0, 0.13), (DWID - 0.13, DWID)):              # stiles
    dm.span("shutter_green", (x0, -DTH / 2, 0.0), (x1, DTH / 2, DHT))
for z0, z1 in zip(RAILS[::2], RAILS[1::2]):
    dm.span("shutter_green", (0.13, -DTH / 2, z0), (DWID - 0.13, DTH / 2, z1))
MID = DWID / 2
for z0, z1 in ((RAILS[1], RAILS[2]), (RAILS[3], RAILS[4])):
    dm.span("shutter_green", (MID - 0.05, -DTH / 2, z0), (MID + 0.05, DTH / 2, z1))
    for x0, x1 in ((0.13, MID - 0.05), (MID + 0.05, DWID - 0.13)):
        dm.span("shutter_green", (x0, -0.008, z0), (x1, 0.008, z1))                              # the panel, sunk in its frame
        for s in (-1, 1):                                                                        # and its raised middle with slanted edges
            loop = lambda k, y: [(x0 + k, y, z0 + k), (x1 - k, y, z0 + k), (x1 - k, y, z1 - k), (x0 + k, y, z1 - k)][::s]
            dm.poly_prism("shutter_green", loop(0.022, s * 0.007), loop(0.062, s * 0.021))
dm.span("window_glass", (0.13, -0.004, RAILS[5]), (DWID - 0.13, 0.004, RAILS[6]))                 # top lite: real glass, three panes
for x in (DWID / 2 - 0.13, DWID / 2 + 0.13):
    dm.span("shutter_green", (x - 0.011, -0.014, RAILS[5]), (x + 0.011, 0.014, RAILS[6]))
for s in (-1, 1):
    dm.cyl("ip_chrome", (DWID - 0.1, s * (DTH / 2 + 0.03), 1.0), 0.028, 0.03, 0.05, sides=10, axis='Y')
    dm.span("metal_dark", (DWID - 0.13, s * (DTH / 2 + 0.003), 0.92), (DWID - 0.07, s * (DTH / 2 + 0.006), 1.12))
for z in (0.25, 1.95):
    dm.span("metal_dark", (-0.01, -DTH / 2 - 0.004, z - 0.05), (0.04, DTH / 2 + 0.004, z + 0.05))  # hinges
door = dm.finish()
export([door], "HouseDoor")
clear()

# ------------------------------------------------------------------ interior materials (ip_*, window_glass)
def tex(name):
    return "House/Textures/" + name


IP = [
    ("ip_floor_old", tex("old_wooden_floor_01_diff.jpg"), tex("old_wooden_floor_01_nor.jpg"), [0.86, 0.8, 0.74], 0.24),
    ("ip_floor_oak", tex("oak_wood_planks_diff.jpg"), tex("oak_wood_planks_nor.jpg"), [0.82, 0.76, 0.7], 0.26),
    ("ip_tile", tex("interior_tiles_diff.jpg"), tex("interior_tiles_nor.jpg"), [0.9, 0.78, 0.67], 0.26),
    ("ip_bath_floor", tex("marble_01_diff.jpg"), tex("marble_01_nor.jpg"), [0.98, 0.98, 0.96], 0.45),
    ("ip_wall_cream", tex("house_paint_diff.jpg"), tex("plastered_wall_04_nor.jpg"), [0.97, 0.91, 0.8], 0.07),
    ("ip_wall_sage", tex("house_paint_diff.jpg"), tex("plastered_wall_04_nor.jpg"), [0.83, 0.9, 0.76], 0.07),
    ("ip_wall_blue", tex("house_paper_diff.jpg"), "", [0.7, 0.81, 0.95], 0.07),
    ("ip_wall_white", tex("house_paint_diff.jpg"), tex("plastered_wall_04_nor.jpg"), [0.97, 0.96, 0.92], 0.09),
    ("ip_wallpaper", tex("house_paper_diff.jpg"), "", [0.95, 0.84, 0.8], 0.08),   # Nina's room: dusty rose paper
    ("ip_paper_cream", tex("house_paper_diff.jpg"), "", [0.97, 0.91, 0.8], 0.08),
    ("ip_ceiling", tex("house_paint_diff.jpg"), "", [0.96, 0.94, 0.9], 0.05),
    ("ip_trim", tex("house_paint_diff.jpg"), "", [1.0, 0.985, 0.93], 0.26),
    ("ip_stair", tex("stair_planks_diff.jpg"), tex("stair_planks_nor.jpg"), [1.0, 1.0, 1.0], 0.35),
    ("ip_cabinet", tex("house_paint_diff.jpg"), "", [0.34, 0.46, 0.50], 0.3),
    ("ip_cabpanel", tex("beadboard_diff.jpg"), "", [0.33, 0.45, 0.49], 0.3),
    ("ip_counter", tex("oak_wood_planks_diff.jpg"), tex("oak_wood_planks_nor.jpg"), [0.85, 0.72, 0.6], 0.35),
    ("ip_planks", tex("brown_planks_05_diff.jpg"), tex("brown_planks_05_nor.jpg"), [0.96, 0.9, 0.8], 0.1),
    ("ip_floor_planks", tex("old_planks_02_diff.jpg"), tex("old_planks_02_nor.jpg"), [0.95, 0.92, 0.88], 0.1),
    ("ip_beadboard", tex("beadboard_diff.jpg"), "", [0.97, 0.95, 0.9], 0.26),
    ("ip_rug", tex("rag_rug_diff.jpg"), "", [1.0, 0.96, 0.9], 0.02),
    ("ip_runner", tex("quatrefoil_jacquard_fabric_diff.jpg"), tex("quatrefoil_jacquard_fabric_nor.jpg"), [0.66, 0.58, 0.52], 0.05),
    ("ip_towel", tex("fabric_pattern_05_diff.jpg"), "", [0.95, 0.97, 1.0], 0.02),
    ("ip_curtain", tex("linen_diff.jpg"), tex("fabric_pattern_05_nor.jpg"), [1.0, 1.0, 1.0], 0.03),
    ("ip_jar", "", "", [0.86, 0.82, 0.73], 0.5),
    ("ip_porcelain", "", "", [0.9, 0.89, 0.85], 0.75),
    ("ip_seat", "", "", [0.93, 0.92, 0.88], 0.55),
    ("ip_chrome", "", "", [0.8, 0.8, 0.82], 0.85),
    ("ip_firebox", "", "", [0.05, 0.045, 0.04], 0.05),
    ("ip_ember", "", "", [1.0, 0.42, 0.1], 0.1),
    ("ip_lampglass", "", "", [0.97, 0.94, 0.86], 0.6),
    ("ip_milkglass", "", "", [0.93, 0.9, 0.82], 0.55),            # the oil lamps' glass chimneys
]
specs = []
for (name, base, nrm, color, smooth) in IP:
    s = {"name": name, "base": base, "normal": nrm, "metallicGloss": "", "occlusion": "", "color": color,
         "smoothness": smooth, "metallic": 1.0 if name == "ip_chrome" else 0.0,
         "cull": "off" if name in ("ip_porcelain", "ip_curtain") else "back", "alphaClip": 0.0, "instancing": False, "alpha": 1.0}
    if name == "ip_ember":
        s["emission"] = [3.0, 1.1, 0.25]
    if name == "ip_lampglass":
        s["emission"] = [1.6, 1.3, 0.95]
    specs.append(s)
specs.append({"name": "window_glass", "base": "", "normal": "", "metallicGloss": "", "occlusion": "",
              "color": [0.42, 0.48, 0.48], "smoothness": 0.9, "metallic": 0.0, "cull": "back", "alphaClip": 0.0,
              "instancing": False, "alpha": 0.07})   # old glass: a pale tint on all four faces of a pane drew it white in the sun (build 3765)
for (name, img, clip, alpha, cull) in (("ip_decal_grime", "decal_grime.png", 0.0, 0.3, "back"), ("ip_fringe", "rug_fringe.png", 0.45, 1.0, "off")):
    specs.append({"name": name, "base": tex(img), "normal": "", "metallicGloss": "", "occlusion": "",
                  "color": [1.0, 1.0, 1.0], "smoothness": 0.05, "metallic": 0.0, "cull": cull, "alphaClip": clip,
                  "instancing": False, "alpha": alpha})
os.makedirs(os.path.join(ART, "House"), exist_ok=True)
with open(os.path.join(ART, "House", "interior_materials.json"), "w") as f:
    json.dump({"materials": specs}, f, indent=1)

# ------------------------------------------------------------------ house.json
# Furniture: model, position (on the floor or a surface), yaw in degrees (Blender, about z; Poly Haven pieces
# face -y), and whether it blocks walking.
def P(model, x, y, z, yaw=0.0, solid=True, tilt=(0.0, 0.0)):
    """tilt: degrees about the piece's own x then y axes (Blender), before the yaw."""
    return {"model": "H_" + model, "pos": [round(x, 3), round(y, 3), round(z, 3)], "yaw": yaw, "solid": solid,
            "tilt": [tilt[0], tilt[1]]}


_sizes = {i["model"]: i["size"] for i in json.load(open(os.path.join(DATA, "house_props.json")))["items"]} \
    if os.path.exists(os.path.join(DATA, "house_props.json")) else {}


def top(model, z):
    return z + _sizes.get("H_" + model, [0, 0, 0.35])[2]

props = [
    # living room
    P("sofa_02", -3.0, 0.1, FL, 180),
    P("Ottoman_01", -3.0, 1.35, FL, 0),
    P("ArmChair_01", -4.45, 1.75, FL, 131),
    P("Rockingchair_01", -1.75, 1.85, FL, 228),
    P("side_table_01", -4.25, 0.05, FL, 0),
    P("vintage_oil_lamp", -4.25, 0.05, FL + 0.551, 0, False),
    P("wooden_bookshelf_worn", -ix + 0.3, -2.7, FL, 90),
    P("wall_clock", CHX, iy - 0.53, 2.12, 0, False),
    # the mantel (its shelf's top is at 1.8) and the sofa (B2151)
    P("horse_statue_01", CHX - 0.42, iy - 0.57, 1.8, 35, False),
    P("brass_candleholders", CHX + 0.55, iy - 0.57, 1.8, 20, False),
    P("painting_a", -ix + 0.042, -1.25, FL + 1.28, 90, False),
    P("mantel_clock_01", -ix + 0.33, -2.36, FL + 1.278, 90, False),                                    # on the bookshelf, with the books
    P("book_encyclopedia_set_01", -ix + 0.33, -2.98, FL + 1.278, 90, False),
    P("book_encyclopedia_set_01", -ix + 0.33, -2.42, FL + 0.961, 90, False),
    P("book_encyclopedia_set_01", -ix + 0.33, -2.9, FL + 0.393, 90, False),
    P("shelf_books", -ix + 0.3, -2.7, FL, 90, False),                                                   # books, a basket and a photograph (B2505)
    P("hanging_picture_frame_01", -HX - e - 0.030, -2.5, FL + 1.3, -90, False),
    # hall
    P("vintage_grandfather_clock_01", -0.62, iy - 0.24, FL, 0),
    P("hall_coats", -HX + e + 0.03 + 0.077, -2.445, FL + 1.68 + 0.064, 90, False),                       # on the first and third hooks' tips, clear of the living room door
    # kitchen
    P("bread_board", 1.72, iy - 0.34, FL + 0.89, 8, False),
    P("spoon_jug", 2.33, iy - 0.19, FL + 0.89, 150, False),
    P("vintage_electric_kettle", 3.74, iy - 0.25, FL + 0.89, 200, False),
    P("potted_plant_04", 4.13, iy - 0.17, FL + 0.89, 30, False),
    P("dish_towel", 3.2, sy0, FL + 0.902, 0, False),
    P("brass_pan_01", 4.06, iy - 0.006, FL + 1.455, 0, False, tilt=(90.0, 0.0)),
    # The table stands lengthwise in the middle of the room, clear of both doors: 1.0 m from the open side door's leaf,
    # 1.27 m from the door wall and 2.4 m from the hall door's wall (B1970; the user could not get past it twice).
    P("dining_table", 2.6, 0.0, FL, 90),
    P("painted_wooden_chair_01", 1.75, -0.5, FL, 90),
    P("painted_wooden_chair_01", 1.75, 0.5, FL, 90),
    P("painted_wooden_chair_01", 3.45, -0.5, FL, 270),
    P("painted_wooden_chair_01", 3.45, 0.5, FL, 270),
    P("tea_set_01", 2.6, 0.42, FL + 0.8, 90, False),
    P("fruit_bowl", 2.6, -0.45, FL + 0.8, 25, False),
    P("painting_b", ix - 0.042, 0.15, FL + 1.35, 270, False),
    P("lantern_chandelier_01", 2.6, 0.0, GC - 0.88, 0, False),
    P("painted_wooden_cabinet", HX + e + 0.32, 1.55, FL, 90),
    P("electric_stove", 4.68, iy - 0.34, FL, 0),
    P("pot_enamel_01", 4.62, iy - 0.42, FL + 0.859, 15, False),
    # mudroom
    P("painted_wooden_bench", -7.4, wy_in1 - 0.27, FL, 0),
    P("painted_wooden_shelves", -hw - 0.22, -1.3, FL, -90),
    P("work_boots", -7.45, wy_in1 - 0.27, SHELF, 0, False),
    P("rubber_boots", -8.27, wy_in1 - 0.2, FL, 0, False),
    P("mud_coat", -8.2, wy_in1 - 0.03 - 0.077, FL + 1.7 + 0.064, 0, False),                            # beside the bench, so no one sits with a coat on their head
    P("lead_rope", -6.92, wy_in1 - 0.03 - 0.060, FL + 1.7 + 0.03, 0, False),
    # your bedroom
    P("GothicBed_01", BED[0], BED[1], UF, -90),
    P("painted_wooden_nightstand", ix - 0.3, -1.05, UF, -90),
    P("vintage_oil_lamp", ix - 0.3, -1.05, UF + 0.616, 0, False),
    P("vintage_wooden_drawer_01", HX + e + 0.5, 1.6, UF, 90),
    P("ornate_mirror_01", HX + e + 0.03, 1.6, UF + 1.2, 90, False),
    P("painting_b", ix - 0.042, -2.75, UF + 1.3, 270, False),
    P("standing_picture_frame_01", HX + e + 0.30, 1.1, UF + 1.091, 12, False),
    # Nina's room
    P("standing_picture_frame_01", -HX - e - 0.22, -1.1, UF + 1.212, 168, False),
    P("vintage_day_bed", -3.1, 1.0 - PT / 2 - 0.45, UF, 0),
    P("ClassicNightstand_01", -4.6, 0.7, UF, 0),
    P("Rockingchair_01", -4.3, -2.75, UF, 135),
    P("GothicCommode_01", -HX - e - 0.3, -0.75, UF, -90),
    P("hanging_picture_frame_01", -HX - e - 0.030, -0.75, UF + 1.35, -90, False, tilt=(0.0, 2.5)),   # hanging a little crooked
    # bathroom
    P("ornate_mirror_01", skx, iy - 0.02, UF + 1.15, 0, False),
    P("clawfoot_tub", tcx, tcy, UF, 0),
    P("pedestal_sink", skx, iy - 0.22, UF, 0),
    P("toilet", tx, iy - 0.385, UF, 0),
    # lived-in bits: a broom, a basket, a crate by the boots, your suitcase
    P("wooden_crate_01", 4.45, -iy + 0.3, FL, 4),
    P("wooden_broom", 4.95, -iy + 0.22, FL, 0, False, tilt=(13.0, 0.0)),
    P("wicker_basket_02", -5.85, wy_in0 + 0.25, FL, 20),
    P("vintage_suitcase", 3.3, -iy + 0.16, UF, 0),
    P("wooden_crate_01", -6.75, wy_in0 + 0.28, FL, -3),
]

def L(x, y, z, intensity, rng, warm=True, down=True):
    # down: a ceiling bowl light, shining downward only (a spot in Unity, so the ceiling gets no hot spot)
    # The paint throws back three times the light the old gray plaster did, so the lamps are turned down for it (B2151).
    return {"pos": [x, y, z], "intensity": round(intensity * 0.62, 2), "range": rng, "down": down,
            "color": [1.0, 0.82, 0.6] if warm else [1.0, 0.93, 0.84]}

lamps = [
    L(-0.45, -1.75, GC - 0.12, 3.0, 6.0),                 # hall
    L(-3.0, 0.4, GC - 0.2, 2.6, 6.0),                     # living room
    L(2.6, 0.0, GC - 0.6, 3.0, 6.0, down=False),        # kitchen, in the chandelier
    L(3.0, 2.7, GC - 0.2, 1.8, 4.0, False),               # over the sink
    L(-7.0, WY, MUD_CEIL - 0.2, 2.6, 5.5),                    # mudroom
    L(-0.5, 0.5, UC - 0.2, 2.0, 5.0),                     # upstairs hall
    L(3.1, 0.0, UC - 0.2, 2.6, 6.0),                      # your bedroom
    L(-3.1, -1.3, UC - 0.2, 2.2, 5.0),                    # Nina's room
    L(-3.1, 2.3, UC - 0.2, 2.0, 4.0, False),              # bathroom
]
data = {
    "floor": FL, "upstairs": UF,
    "props": props,
    "lamps": lamps,
    "fires": [{"pos": [CHX, iy - 0.3, FL + 0.3]}],
    # Door hinges: position, yaw of the leaf (it runs along +x when yaw is 0), and the swing in Unity degrees.
    "doors": [{"pos": [-0.53, -hd + T / 2, FL], "yaw": 0.0, "open": -95.0},
              {"pos": [hw - T / 2, -1.6 - 0.52, FL], "yaw": 90.0, "open": -95.0},
              {"pos": [WX0 + T / 2, MUD_DOOR[0] - 0.52, FL], "yaw": 90.0, "open": 95.0}],
    # Sleep at the bed; wake standing beside it, facing into the room (yaw as for props: 0 faces -y).
    "bed": {"pos": [BED[0], BED[1], UF], "wake": [BED[0] - 1.45, BED[1] - 0.2, UF], "wakeYaw": -90.0},
    # Smooth slope over the steps for walking (the steps stay visible); a box from a to b, width w.
    # It runs along the step nosings, from the first step's front edge to the top step's.
    "ramps": [{"a": [(STAIR_X[0] + STAIR_X[1]) / 2, STAIR_Y0 - 0.02, FL + rise], "b": [(STAIR_X[0] + STAIR_X[1]) / 2, STAIR_Y1 - run, UF],
               "width": STAIR_X[1] - STAIR_X[0]}],
    # Inside (boxes: min, max). Used to tell when you are indoors.
    "rooms": [{"min": [-ix, -iy, FL - 0.2], "max": [ix, iy, UC]},
              {"min": [WX0 + T, wy0 + T, FL - 0.2], "max": [WX1 + 0.2, wy1 - T, MUD_CEIL]}],
}
with open(os.path.join(DATA, "house.json"), "w") as f:
    json.dump(data, f, indent=1)
print("RESULT house.json props", len(props), "lamps", len(lamps), "windows", len(windows))
